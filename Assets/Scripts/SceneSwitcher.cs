using UnityEngine;
using UnityEngine.SceneManagement;

public class SceneSwitcher : MonoBehaviour
{
    public void LoadSceneByName(string sceneName)
    {
        if (sceneName == "MainMenu" && PauseSceneMenu.ReturnFromSettingsToPause())
            return;

        SceneManager.LoadScene(sceneName);
    }
}
