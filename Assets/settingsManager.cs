using System.Collections;
using UnityEngine;
using UnityEngine.SceneManagement;

public class settingsManager : MonoBehaviour
{
    public GameObject settingsPanel;
    public Animator animator;
    
    public void exitSettings() {
        animator.Play("settingsExit");
        StartCoroutine(ExitDelay(1.6f));
    }

    void Start()
    {
        animator.Play("settingsTransition");
    }

    private IEnumerator ExitDelay(float waitTime)
    {
        yield return new WaitForSeconds(waitTime);
        SceneManager.LoadScene("MainMenu");
    }
}
