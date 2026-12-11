using System;
using System.Collections;
using System.Collections.Generic;
using Ink.Runtime;
using UnityEngine;
using UnityEngine.SceneManagement;
using UnityEngine.UI;

public class ScandalManager : MonoBehaviour
{
    [Header("References")]
    public DialogueManager dialogueManager;
    private Story story;

    [Header("Sprites")]
    public Image image;
    // public SpriteRenderer spriteRenderer;
    public Sprite[] scandalSprite;
    private bool isObserving = false;

    private static readonly HashSet<string> HiddenScenes = new HashSet<string>
    {
        "End",
        "Credits",
        "MainMenu",
        "Settings",
        "Intro"
    };

    private bool isHiddenInScene = false;
    private int latestScandal = 0;

    private void Start()
    {
        EvaluateSceneVisibility(SceneManager.GetActiveScene().name);

        if (dialogueManager != null && dialogueManager.currentStory != null)
        {
            StartCoroutine(WaitForStory());
        }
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

        latestScandal = currentScandal;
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
        EvaluateSceneVisibility(scene.name);
    }

    private void EvaluateSceneVisibility(string sceneName)
    {
        isHiddenInScene = HiddenScenes.Contains(sceneName);

        if (isHiddenInScene)
        {
            StopAllCoroutines();
            // if (spriteRenderer != null)
            //     spriteRenderer.enabled = false;

            if (image != null) 
                this.transform.parent.parent.GetComponent<Canvas>().enabled = false;
                
        }
        else
        {
            // if (spriteRenderer != null)
            //     spriteRenderer.enabled = true;

            if (image != null) 
                this.transform.parent.parent.GetComponent<Canvas>().enabled = true;


            UpdateSprite(latestScandal);

            if (!isObserving && dialogueManager != null)
            {
                if (dialogueManager.currentStory != null)
                    ConnectToStory(dialogueManager.currentStory);
                else
                    StartCoroutine(WaitForStory());
            }
        }
    }

    private IEnumerator WaitForStory()
    {
        while (dialogueManager == null || dialogueManager.currentStory == null)
        {
            yield return null;
        }

        ConnectToStory(dialogueManager.currentStory);
    }

    private void OnScandalChanged(string variableName, object newValue)
    {
        int scandal = Convert.ToInt32(newValue);
        latestScandal = scandal;
        Debug.Log("Scandal updated: " + scandal);
        UpdateSprite(scandal);
    }

    private void UpdateSprite(int scandal)
    {
        if (isHiddenInScene)
            return;

        // if (spriteRenderer == null || scandalSprite == null || scandalSprite.Length == 0)
        //     return;

        if (image == null || scandalSprite == null || scandalSprite.Length == 0)
            return;

        int scandalScaled = scandal / 15;

        scandalScaled = Mathf.Clamp(
            scandalScaled,
            0,
            scandalSprite.Length - 1
        );

        // spriteRenderer.sprite = scandalSprite[scandalScaled];

        image.sprite = scandalSprite[scandalScaled];
    }

    private void OnDestroy()
    {
        if (isObserving && story != null)
        {
            story.RemoveVariableObserver(OnScandalChanged, "Scandal");
        }
    }
}