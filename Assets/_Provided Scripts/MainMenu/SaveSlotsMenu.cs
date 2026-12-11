using System.Collections;
using System.Collections.Generic;
using UnityEngine;
using UnityEngine.SceneManagement;
using UnityEngine.UI;

public class SaveSlotsMenu : Menu
{
    [Header("Menu Navigation")]
    [SerializeField] private MainMenu mainMenu;
    [SerializeField] private GameObject menuRoot; // Optional: assign if SaveSlotsMenu is not on the root panel

    [Header("Menu Buttons")]
    [SerializeField] private Button backButton;

    [Header("Confirmation Popup")]
    [SerializeField] private ConfirmationPopupMenu confirmationPopupMenu;

    private SaveSlot[] saveSlots;

    private bool isLoadingGame = false;

    private GameObject MenuTarget => menuRoot != null ? menuRoot : this.gameObject;

    private void Awake()
    {
        saveSlots = this.GetComponentsInChildren<SaveSlot>(true);
    }

    private void OnEnable()
    {
        if (backButton != null)
            backButton.onClick.AddListener(OnBackClicked);
    }

    private void OnDisable()
    {
        if (backButton != null)
            backButton.onClick.RemoveListener(OnBackClicked);
    }

    public void OnSaveSlotClicked(SaveSlot saveSlot)
    {
        // disable all buttons
        DisableMenuButtons();

        // case - loading game
        if (isLoadingGame)
        {
            DataPersistenceManager.instance.ChangeSelectedProfileId(saveSlot.GetProfileId());
            SaveGameAndLoadScene();
        }
        // case - new game, but the save slot has data
        else if (saveSlot.hasData)
        {
            confirmationPopupMenu.ActivateMenu(
                "Starting a New Game with this slot will override the currently saved data. Are you sure?",
                // function to execute if we select 'yes'
                () => {
                    DataPersistenceManager.instance.ChangeSelectedProfileId(saveSlot.GetProfileId());
                    DataPersistenceManager.instance.NewGame();
                    SaveGameAndLoadScene();
                },
                // function to execute if we select 'cancel'
                () => {
                    this.ActivateMenu(isLoadingGame);
                }
            );
        }
        // case - new game, and the save slot has no data
        else
        {
            DataPersistenceManager.instance.ChangeSelectedProfileId(saveSlot.GetProfileId());
            DataPersistenceManager.instance.NewGame();
            SaveGameAndLoadNewGame();
        }
    }

    private void SaveGameAndLoadScene()
    {
        // save the game anytime before loading a new scene
        DataPersistenceManager.instance.SaveGame();

        // get the saved scene name
        string sceneName = DataPersistenceManager.instance.GetSavedSceneName();

        // if the scene name is empty, use a default scene
        if (string.IsNullOrEmpty(sceneName))
        {
            Debug.LogWarning("Saved scene name is empty. Loading default scene 'Intro'.");
            sceneName = "Intro"; // New Scene for start of game
        }

        // check if the scene is in the build settings
        int sceneBuildIndex = SceneUtility.GetBuildIndexByScenePath(sceneName);
        if (sceneBuildIndex == -1)
        {
            Debug.LogError($"Scene '{sceneName}' is not in Build Settings!");
            ActivateMenu(isLoadingGame); // Re-enable the menu
            return;
        }

        Debug.Log($"Loading scene: {sceneName} (Build Index: {sceneBuildIndex})");

        // load the scene asynchronously
        SceneManager.LoadSceneAsync(sceneName);
    }

    private void SaveGameAndLoadNewGame()
    {
        DataPersistenceManager.instance.SaveGame();
        SceneManager.LoadSceneAsync("Intro");
    }

    public void OnClearClicked(SaveSlot saveSlot)
    {
        DisableMenuButtons();

        confirmationPopupMenu.ActivateMenu(
            "Are you sure you want to delete this saved data?",
            // function to execute if we select 'yes'
            () => {
                DataPersistenceManager.instance.DeleteProfileData(saveSlot.GetProfileId());
                ActivateMenu(isLoadingGame);
            },
            // function to execute if we select 'cancel'
            () => {
                ActivateMenu(isLoadingGame);
            }
        );
    }

    public void OnBackClicked()
    {
        this.DeactivateMenu();

        if (mainMenu != null)
            mainMenu.ActivateMenu();
        else
            Debug.LogWarning("SaveSlotsMenu: mainMenu reference is not assigned.");
    }

    public void ActivateMenu(bool isLoadingGame)
    {
        // set this menu to be active
        MenuTarget.SetActive(true);
        if (MenuTarget != this.gameObject)
            this.gameObject.SetActive(true);

        // set mode
        this.isLoadingGame = isLoadingGame;

        // load all of the profiles that exist
        Dictionary<string, GameData> profilesGameData = DataPersistenceManager.instance.GetAllProfilesGameData();

        // ensure the back button is enabled when we activate the menu
        if (backButton != null)
            backButton.interactable = true;

        // loop through each save slot in the UI and set the content appropriately
        GameObject firstSelected = backButton != null ? backButton.gameObject : null;
        foreach (SaveSlot saveSlot in saveSlots)
        {
            GameData profileData = null;
            profilesGameData.TryGetValue(saveSlot.GetProfileId(), out profileData);
            saveSlot.SetData(profileData);
            if (profileData == null && isLoadingGame)
            {
                saveSlot.SetInteractable(false);
            }
            else
            {
                saveSlot.SetInteractable(true);
                if (firstSelected == null || (backButton != null && firstSelected.Equals(backButton.gameObject)))
                {
                    firstSelected = saveSlot.gameObject;
                }
            }
        }

        // set the first selected button
        if (firstSelected != null)
        {
            Button firstSelectedButton = firstSelected.GetComponent<Button>();
            this.SetFirstSelected(firstSelectedButton);
        }
    }

    public void DeactivateMenu()
    {
        if (MenuTarget != this.gameObject)
            this.gameObject.SetActive(false);

        MenuTarget.SetActive(false);
    }

    private void DisableMenuButtons()
    {
        foreach (SaveSlot saveSlot in saveSlots)
        {
            saveSlot.SetInteractable(false);
        }
        if (backButton != null)
            backButton.interactable = false;
    }
}