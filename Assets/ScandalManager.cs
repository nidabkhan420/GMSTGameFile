using UnityEngine;
using Ink.Runtime;
using System.Collections;
using System;
using UnityEngine.SceneManagement;

public class ScandalManager : MonoBehaviour
{
    [Header("References")]
    public DialogueManager dialogueManager;
    private Story story;

    [Header("Sprites")]
    public SpriteRenderer spriteRenderer;
    public Sprite[] scandalSprite;
    private bool isObserving = false;

    private void Start()
    {
        // SceneManager.sceneLoaded += OnSceneLoaded;
        if (dialogueManager.currentStory != null)
        {
            StartCoroutine(WaitForStory());
        }
        // story = dialogueManager.currentStory;
        // story.ObserveVariable("Scandal", OnScandalChanged);
        // int currentScandal = (int)story.variablesState["Scandal"];

        // UpdateSprite(currentScandal);
    }

    public void ConnectToStory(Story newStory)
    {
        if (isObserving && story != null)
        {
            story.RemoveVariableObserver(OnScandalChanged, "Scandal");
            isObserving = false;
        }

        story = newStory;

        if (story == null)
            return;

        story.ObserveVariable("Scandal", OnScandalChanged);
        isObserving = true;

        int currentScandal = Convert.ToInt32(
            story.variablesState["Scandal"]
        );

        UpdateSprite(currentScandal);

        Debug.Log("ScandalManager connected to new story, Scandal: " + currentScandal);
    }

    private void OnEnable()
    {
        SceneManager.sceneLoaded += OnSceneLoaded;
    }

    private void OnDisable()
    {
        SceneManager.sceneLoaded -= OnSceneLoaded;
    }

    private void OnSceneLoaded(Scene scene, LoadSceneMode mode)
    {
        // StartCoroutine(WaitForStory());
    }

    private IEnumerator WaitForStory()
    {
        while (dialogueManager.currentStory == null)
        {
            yield return null;
        }

        story = dialogueManager.currentStory;
        story.ObserveVariable("Scandal", OnScandalChanged);
        isObserving = true;
        // int currentScandal = (int)story.variablesState["Scandal"];
        int currentScandal = Convert.ToInt32(story.variablesState["Scandal"]);
        UpdateSprite(currentScandal);
        Debug.Log("ScandalManager connected");
    }

    private void OnScandalChanged(string variableName, object newValue)
    {
        //int scandal = (int)newValue;
        int scandal = Convert.ToInt32(newValue);
        Debug.Log("Scandal updated: " + scandal);
        UpdateSprite(scandal);
    }

    // private void UpdateSprite(int scandal)
    // {
    //     int scandalScaled = (int)scandal / 15;
    //     spriteRenderer.sprite = scandalSprite[scandalScaled];
    // }

    private void UpdateSprite(int scandal)
    {
        if (scandalSprite == null || scandalSprite.Length == 0)
            return;

        int scandalScaled = scandal / 15;

        scandalScaled = Mathf.Clamp(
            scandalScaled,
            0,
            scandalSprite.Length - 1
        );

        spriteRenderer.sprite = scandalSprite[scandalScaled];
    }

    private void OnDestroy()
    {
        if (isObserving && story != null)
        {
            story.RemoveVariableObserver(OnScandalChanged, "Scandal");
        }
    }
}