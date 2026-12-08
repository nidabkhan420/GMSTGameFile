using UnityEngine;
using Ink.Runtime;
using System.Collections;
using System;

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
        StartCoroutine(WaitForStory());
        // story = dialogueManager.currentStory;
        // story.ObserveVariable("Scandal", OnScandalChanged);
        // int currentScandal = (int)story.variablesState["Scandal"];

        // UpdateSprite(currentScandal);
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

    private void UpdateSprite(int scandal)
    {
        int scandalScaled = (int)scandal/15;
            spriteRenderer.sprite = scandalSprite[scandalScaled];
    }

    private void OnDestroy()
    {
        if (story != null)
        {
            story.RemoveVariableObserver(OnScandalChanged, "Scandal");
        }
    }
}