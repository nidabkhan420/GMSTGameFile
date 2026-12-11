using System.Collections.Generic;
using TMPro;
using UnityEngine;
using UnityEngine.EventSystems;
using UnityEngine.SceneManagement;
using UnityEngine.UI;

/// <summary>
/// Turns the existing Pause scene into a clean overlay UI when it is loaded additively.
/// </summary>
public sealed class PauseSceneMenu : MonoBehaviour
{
    [SerializeField] private Sprite buttonBackground;

    [Header("Button Colors")]
    [SerializeField] private Color normalColor = Color.white;
    [SerializeField] private Color highlightedColor = new Color(0.9f, 0.9f, 0.9f, 1f);
    [SerializeField] private Color selectedColor = new Color(0.85f, 0.85f, 0.85f, 1f);
    [SerializeField] private Color pressedColor = new Color(0.75f, 0.75f, 0.75f, 1f);

    [Header("Pause Menu Sound Effects")]
    [SerializeField] private AudioClip buttonHoverSound;
    [SerializeField] private AudioClip buttonPressSound;
    [SerializeField] private AudioClip pauseOpenSound;
    [SerializeField] private AudioClip pauseCloseSound;

    private const string PauseSceneName = "Pause";
    private const string SettingsSceneName = "Settings";
    private const string MainMenuSceneName = "MainMenu";

    private readonly List<Selectable> _menuSelectables = new List<Selectable>();
    private GameObject _defaultSelectedButton;
    private GameObject _lastSelectedButton;

    private void Awake()
    {
        Time.timeScale = 0f;
        PauseManager.paused = true;
        PreparePauseScene();
    }

    private void Start()
    {
        BuildMenu();
        PauseInputRouter.PlaySound(pauseOpenSound);
    }

    private void Update()
    {
        EnsureSelectionExists();
    }

    private void EnsureSelectionExists()
    {
        EventSystem current = EventSystem.current;
        if (current == null)
            return;

        GameObject currentObj = current.currentSelectedGameObject;
        if (IsValidMenuSelectable(currentObj))
        {
            _lastSelectedButton = currentObj;
            return;
        }

        GameObject fallback = GetFallbackSelectable();
        if (fallback != null)
        {
            current.SetSelectedGameObject(fallback);
            _lastSelectedButton = fallback;
        }
    }

    private bool IsValidMenuSelectable(GameObject candidate)
    {
        if (candidate == null || !candidate.activeInHierarchy)
            return false;

        Selectable selectable = candidate.GetComponent<Selectable>();
        if (selectable == null || !selectable.IsInteractable())
            return false;

        return _menuSelectables.Contains(selectable);
    }

    private GameObject GetFallbackSelectable()
    {
        if (IsValidMenuSelectable(_lastSelectedButton))
            return _lastSelectedButton;

        if (IsValidMenuSelectable(_defaultSelectedButton))
            return _defaultSelectedButton;

        foreach (Selectable selectable in _menuSelectables)
        {
            if (selectable != null && selectable.gameObject.activeInHierarchy && selectable.IsInteractable())
                return selectable.gameObject;
        }

        return null;
    }

    private void PreparePauseScene()
    {
        Scene pauseScene = SceneManager.GetSceneByName(PauseSceneName);
        if (!pauseScene.IsValid() || !pauseScene.isLoaded)
            return;

        foreach (GameObject root in pauseScene.GetRootGameObjects())
        {
            if (root == gameObject)
                continue;

            root.SetActive(false);
        }

        EventSystem[] eventSystems = FindObjectsOfType<EventSystem>();
        bool anotherEventSystemExists = false;
        foreach (EventSystem eventSystem in eventSystems)
        {
            if (eventSystem.gameObject != gameObject && eventSystem.isActiveAndEnabled)
            {
                anotherEventSystemExists = true;
                break;
            }
        }

        if (anotherEventSystemExists)
        {
            EventSystem ownEventSystem = GetComponent<EventSystem>();
            if (ownEventSystem != null)
                ownEventSystem.enabled = false;

            BaseInputModule ownInputModule = GetComponent<BaseInputModule>();
            if (ownInputModule != null)
                ownInputModule.enabled = false;
        }
    }

    private void BuildMenu()
    {
        _menuSelectables.Clear();
        _defaultSelectedButton = null;
        _lastSelectedButton = null;

        GameObject canvasObject = new GameObject("Pause Menu Canvas", typeof(RectTransform), typeof(Canvas), typeof(CanvasScaler), typeof(GraphicRaycaster));
        canvasObject.transform.SetParent(transform, false);

        Canvas canvas = canvasObject.GetComponent<Canvas>();
        canvas.renderMode = RenderMode.ScreenSpaceOverlay;
        canvas.overrideSorting = true;
        canvas.sortingOrder = 100;

        CanvasScaler scaler = canvasObject.GetComponent<CanvasScaler>();
        scaler.uiScaleMode = CanvasScaler.ScaleMode.ScaleWithScreenSize;
        scaler.referenceResolution = new Vector2(1920f, 1080f);
        scaler.matchWidthOrHeight = 0.5f;

        GameObject backdrop = new GameObject("Dim Background", typeof(RectTransform), typeof(Image));
        backdrop.transform.SetParent(canvasObject.transform, false);
        StretchToParent(backdrop.GetComponent<RectTransform>());
        backdrop.GetComponent<Image>().color = new Color(0.06f, 0.08f, 0.1f, 0.72f);

        GameObject titleObject = new GameObject("Paused Title", typeof(RectTransform), typeof(TextMeshProUGUI));
        titleObject.transform.SetParent(backdrop.transform, false);
        RectTransform titleRect = titleObject.GetComponent<RectTransform>();
        titleRect.anchorMin = new Vector2(0.5f, 0.5f);
        titleRect.anchorMax = new Vector2(0.5f, 0.5f);
        titleRect.pivot = new Vector2(0.5f, 0.5f);
        titleRect.anchoredPosition = new Vector2(0f, 290f);
        titleRect.sizeDelta = new Vector2(700f, 80f);

        TextMeshProUGUI title = titleObject.GetComponent<TextMeshProUGUI>();
        title.text = "PAUSED";
        title.font = TMP_Settings.defaultFontAsset;
        title.fontSize = 52f;
        title.fontStyle = FontStyles.Bold;
        title.alignment = TextAlignmentOptions.Center;
        title.color = new Color(0.97f, 0.94f, 0.82f);
        title.raycastTarget = false;

        GameObject buttonList = new GameObject("Pause Menu Buttons", typeof(RectTransform), typeof(VerticalLayoutGroup), typeof(ContentSizeFitter));
        buttonList.transform.SetParent(backdrop.transform, false);
        RectTransform listRect = buttonList.GetComponent<RectTransform>();
        listRect.anchorMin = new Vector2(0.5f, 0.5f);
        listRect.anchorMax = new Vector2(0.5f, 0.5f);
        listRect.pivot = new Vector2(0.5f, 0.5f);
        listRect.anchoredPosition = new Vector2(0f, -35f);
        listRect.sizeDelta = new Vector2(460f, 0f);

        VerticalLayoutGroup layout = buttonList.GetComponent<VerticalLayoutGroup>();
        layout.spacing = 10f;
        layout.childAlignment = TextAnchor.MiddleCenter;
        layout.childControlWidth = true;
        layout.childControlHeight = false;
        layout.childForceExpandWidth = true;
        layout.childForceExpandHeight = false;

        ContentSizeFitter fitter = buttonList.GetComponent<ContentSizeFitter>();
        fitter.horizontalFit = ContentSizeFitter.FitMode.Unconstrained;
        fitter.verticalFit = ContentSizeFitter.FitMode.PreferredSize;

        Button resumeButton = null;
        string[] labels = { "Resume", /*"Save", "Load Save", "Settings", */"Quit to Main Menu" };
        foreach (string label in labels)
        {
            Button button = CreateButton(buttonList.transform, label);
            _menuSelectables.Add(button);

            if (label == "Resume")
            {
                resumeButton = button;
                button.onClick.AddListener(ResumeGame);
            }
            // else if (label == "Save")
            // {

            // }
            // else if (label == "Load Save")
            // {

            // }
            // else if (label == "Settings")
            // {
            //     button.onClick.AddListener(OpenSettings);
            // }
            else if (label == "Quit to Main Menu")
            {
                button.onClick.AddListener(OpenMenu);
            }
        }

        if (resumeButton != null)
        {
            _defaultSelectedButton = resumeButton.gameObject;
            _lastSelectedButton = resumeButton.gameObject;
            EventSystem eventSystem = EventSystem.current;
            if (eventSystem != null)
                eventSystem.SetSelectedGameObject(_defaultSelectedButton);
        }
    }

    private Button CreateButton(Transform parent, string label)
    {
        GameObject buttonObject = new GameObject(label + " Button", typeof(RectTransform), typeof(Image), typeof(Button), typeof(LayoutElement));
        buttonObject.transform.SetParent(parent, false);

        Image image = buttonObject.GetComponent<Image>();
        image.sprite = buttonBackground;
        image.type = Image.Type.Simple;
        image.preserveAspect = false;
        image.color = Color.white; // Keep white so Button ColorBlock controls the tint cleanly

        Button button = buttonObject.GetComponent<Button>();
        button.targetGraphic = image;
        button.transition = Selectable.Transition.ColorTint;

        ColorBlock colors = button.colors;
        colors.normalColor = normalColor;
        colors.highlightedColor = highlightedColor;
        colors.selectedColor = selectedColor;
        colors.pressedColor = pressedColor;
        colors.colorMultiplier = 1f;
        button.colors = colors;

        button.navigation = new Navigation { mode = Navigation.Mode.Automatic };
        button.onClick.AddListener(() => PauseInputRouter.PlaySound(buttonPressSound));

        SelectSoundEmitter selectSound = buttonObject.AddComponent<SelectSoundEmitter>();
        selectSound.clip = buttonHoverSound;

        EventTrigger eventTrigger = buttonObject.AddComponent<EventTrigger>();
        EventTrigger.Entry pointerEnter = new EventTrigger.Entry
        {
            eventID = EventTriggerType.PointerEnter
        };
        pointerEnter.callback.AddListener(_ => PauseInputRouter.PlaySound(buttonHoverSound));
        eventTrigger.triggers.Add(pointerEnter);

        LayoutElement layoutElement = buttonObject.GetComponent<LayoutElement>();
        layoutElement.preferredHeight = 68f;
        layoutElement.minHeight = 68f;

        GameObject labelObject = new GameObject("Label", typeof(RectTransform), typeof(TextMeshProUGUI));
        labelObject.transform.SetParent(buttonObject.transform, false);
        StretchToParent(labelObject.GetComponent<RectTransform>());

        TextMeshProUGUI text = labelObject.GetComponent<TextMeshProUGUI>();
        text.text = label;
        text.font = TMP_Settings.defaultFontAsset;
        text.fontSize = 29f;
        text.fontStyle = FontStyles.Bold;
        text.alignment = TextAlignmentOptions.Center;
        text.color = new Color(0.12f, 0.12f, 0.1f);
        text.raycastTarget = false;

        return button;
    }

    private void ResumeGame()
    {
        PauseInputRouter.PlaySound(pauseCloseSound);
        Time.timeScale = 1f;
        PauseManager.paused = false;

        if (SceneManager.GetSceneByName(PauseSceneName).isLoaded)
            SceneManager.UnloadSceneAsync(PauseSceneName);
    }

    private void OpenSettings()
    {
        ClosePersistentDialogue();
        PauseInputRouter.PlaySound(pauseCloseSound);
        Time.timeScale = 1f;
        PauseManager.paused = false;
        SceneManager.LoadScene(SettingsSceneName, LoadSceneMode.Single);
    }

    private void OpenMenu()
    {
        ClosePersistentDialogue();
        PauseInputRouter.PlaySound(pauseCloseSound);
        Time.timeScale = 1f;
        PauseManager.paused = false;
        SceneManager.LoadScene(MainMenuSceneName, LoadSceneMode.Single);
    }

    private static void ClosePersistentDialogue()
    {
        // Replace DialogueManager with your actual dialogue controller class
        DialogueManager dialogue = FindObjectOfType<DialogueManager>();
        if (dialogue != null)
            dialogue.CloseDialogueForSceneChange();
    }

    private static void StretchToParent(RectTransform rectTransform)
    {
        rectTransform.anchorMin = Vector2.zero;
        rectTransform.anchorMax = Vector2.one;
        rectTransform.offsetMin = Vector2.zero;
        rectTransform.offsetMax = Vector2.zero;
    }

    private sealed class SelectSoundEmitter : MonoBehaviour, ISelectHandler
    {
        public AudioClip clip;

        public void OnSelect(BaseEventData eventData)
        {
            if (clip != null)
                PauseInputRouter.PlaySound(clip);
        }
    }
}