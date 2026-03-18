start CommandCenter.exe
start AWCCStartupOrchestrator.exe
timeout /t 4 /nobreak
start ThermalControls.exe
start ThermalController.exe
timeout /t 10 /nobreak
start AWCCServiceController.exe
start AWCCApplicationWatcher64.exe
timeout /t 3 /nobreak
start AlienwareAlienFXTester.exe
start AlienwareAlienFXEditor.exe
start AlienwareAlienFXController.exe
timeout /t 5 /nobreak
start AlienFusion.exe
start AlienFusionController.exe
start AlienFXGUI.exe