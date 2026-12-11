using System.Collections;
using UnityEngine;
using Ink.Runtime;
using UnityEngine.SceneManagement;

public class ChangeSceneInk : MonoBehaviour
{
    [Header("Scene ID")]
    [SerializeField] private int sceneID;

    [Header("Number Used in Ink Script")]
    [SerializeField] private int scenechangenum;

    private DialogueManager dialogueManager;

    private bool sceneChanging = false;
    private ScreenFader screenFader;

    private int scenechangetrigger = 0;

    private void Start()
    {
        screenFader = FindObjectOfType<ScreenFader>(); // Find the ScreenFader in the scene
        if (screenFader == null)
        {
            Debug.LogError("ChangeSceneInk: No ScreenFader found in scene!");
        }
        dialogueManager = FindObjectOfType<DialogueManager>();
        if (dialogueManager == null)
        {
            Debug.LogError("ChangeSceneInk: No DialogueManager found in scene!");
        } else
        {
            Debug.Log("ChangeSceneInk: DialogueManager connected");
            dialogueManager.currentStory.ObserveVariable("scenechange", OnSceneChanged);
        }
    }

    private void Update()
    {
        if (sceneChanging) return;
        // int scenechangetrigger = ((Ink.Runtime.IntValue)DialogueManager
        //     .GetInstance()
        //     .GetVariableState("scenechange")).value;
        if (dialogueManager==null)
        {
            dialogueManager = FindObjectOfType<DialogueManager>();
        }
        scenechangetrigger = ((Ink.Runtime.IntValue)dialogueManager.GetVariableState("scenechange")).value;
        //Debug.Log(scenechangetrigger);
        
        if (scenechangetrigger == scenechangenum)
        {
            StartCoroutine(ChangeSceneRoutine());
        }
    }

    private void OnSceneChanged(string variableName, object newValue)
    {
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

        // Start fade-out immediately, with a duration of 2 seconds
        if (screenFader != null)
        {
            yield return screenFader.FadeOut(5f); // Override with 5 seconds
        }

        // Save game data before changing scenes
        GameData gameData = new GameData();
        DialogueManager.GetInstance().SaveData(gameData);

        SceneManager.LoadScene(sceneID);
    }
}
