using UnityEngine;
using UnityEngine.InputSystem;

public class MenuSecret : MonoBehaviour
{
    private static bool cheat = false;
    private string code = "lupin";
    private string currentInput = "";
    [SerializeField] private GameObject button;
    private DialogueManager dialogueManager;

    private void OnEnable()
    {
        if (Keyboard.current != null)
            Keyboard.current.onTextInput += OnTextInput;
    }

    private void OnDisable()
    {
        if (Keyboard.current != null)
            Keyboard.current.onTextInput -= OnTextInput;
    }

    public void Start()
    {
        int scenenum = UnityEngine.SceneManagement.SceneManager.GetActiveScene().buildIndex;
        if (scenenum != 0 && scenenum != 11 && scenenum != 3)
        {
            cheat = false;
        }
        if (scenenum == 3 && cheat)
        {
            dialogueManager = FindObjectOfType<DialogueManager>();
            // dialogueManager.currentStory.variablesState["scenechange"] = 0;
            dialogueManager.currentStory.variablesState["Scandal"] = 15;
            cheat = false;
        }
    }

    private void OnTextInput(char c)
    {
        if (!char.IsLetterOrDigit(c)) return;

        if (UnityEngine.SceneManagement.SceneManager.GetActiveScene().buildIndex != 0) return;

        currentInput += char.ToLower(c);

        if (currentInput.Length > code.Length)
        {
            currentInput = currentInput.Substring(currentInput.Length - code.Length);
        }

        if (currentInput == code.ToLower())
        {
            ActivateSecret();
            currentInput = "";
        }
    }

    private void ActivateSecret()
    {
        if (button != null)
        {
            button.SetActive(true);
        }
    }

    public void setCheat(bool cheatBool)
    {
        cheat = cheatBool;
    }
}
