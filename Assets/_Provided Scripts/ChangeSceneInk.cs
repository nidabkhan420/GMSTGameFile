using System.Collections;
using UnityEngine;
using Ink.Runtime;
using UnityEngine.SceneManagement;

public class ChangeSceneInk : MonoBehaviour
{
    private const int EndSceneTriggerValue = 10;
    private const int EndSceneBuildIndex = 7;

    [Header("Optional Overrides (Leave defaults for End scene)")]
    [SerializeField] private int sceneID = EndSceneBuildIndex;
    [SerializeField] private int scenechangenum = EndSceneTriggerValue;

    private DialogueManager dialogueManager;
    private Story observedStory;
    private bool isObserving;
    private bool sceneChanging;
    private ScreenFader screenFader;

    private int scenechangetrigger = 0;

    private void Start()
    {
        screenFader = FindObjectOfType<ScreenFader>();
        if (screenFader == null)
        {
            Debug.LogWarning("ChangeSceneInk: No ScreenFader found in scene.");
        }

        dialogueManager = FindObjectOfType<DialogueManager>();
        if (dialogueManager == null)
        {
            Debug.LogError("ChangeSceneInk: No DialogueManager found in scene!");
            return;
        }

        TryAttachObserver();
    }

    private void Update()
    {
        if (sceneChanging || dialogueManager == null)
            return;

        if (!isObserving || observedStory != dialogueManager.currentStory)
        {
            TryAttachObserver();
        }

        if (dialogueManager.currentStory == null)
            return;

        Ink.Runtime.Object varObj = dialogueManager.GetVariableState("scenechange");
        if (varObj is Ink.Runtime.IntValue intVal && intVal.value == scenechangenum)
        {
            StartCoroutine(ChangeSceneRoutine());
        }
    }

    private void TryAttachObserver()
    {
        if (dialogueManager == null || dialogueManager.currentStory == null)
            return;

        DetachObserver();
        observedStory = dialogueManager.currentStory;
        observedStory.ObserveVariable("scenechange", OnSceneChanged);
        isObserving = true;
    }

    private void DetachObserver()
    {
        if (isObserving && observedStory != null)
        {
            observedStory.RemoveVariableObserver(OnSceneChanged, "scenechange");
        }
        observedStory = null;
        isObserving = false;
    }

    private void OnSceneChanged(string variableName, object newValue)
    {
        if (sceneChanging)
            return;

        int newScene = System.Convert.ToInt32(newValue);
        Debug.Log("Scene updated: " + newScene);
        if (newScene == scenechangenum)
        {
            StartCoroutine(ChangeSceneRoutine());
        }
    }

    private IEnumerator ChangeSceneRoutine()
    {
        sceneChanging = true;
        DetachObserver();

        if (screenFader != null)
        {
            yield return screenFader.FadeOut(5f);
        }

        GameData gameData = new GameData();
        DialogueManager instance = DialogueManager.GetInstance();
        if (instance != null)
        {
            instance.SaveData(gameData);
        }

        SceneManager.LoadScene(sceneID);
    }

    private void OnDestroy()
    {
        DetachObserver();
    }
}