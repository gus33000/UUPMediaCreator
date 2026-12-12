# Windows — Ubuntu / Debian

Versión Windows de este repo.

- Proyecto .NET (Windows): `src/Applications/Playground/Playground.csproj`, `src/Applications/UUPDownload/UUPDownload.csproj`, `src/Applications/UUPMediaConverter/UUPMediaConverter.csproj`, `src/Applications/UUPSort/UUPSort.csproj`, `src/Cabinet/Cabinet.csproj`, `src/CompDB/UnifiedUpdatePlatform.Services.Composition.Database.csproj`, `src/Microsoft.StoreServices.DisplayCatalog/Microsoft.StoreServices.DisplayCatalog.csproj`, `src/TempManager/UnifiedUpdatePlatform.Services.Temp.csproj`, `src/UnifiedUpdatePlatform.Common.Messaging/UnifiedUpdatePlatform.Common.Messaging.csproj`, `src/UnifiedUpdatePlatform.Imaging/UnifiedUpdatePlatform.Services.Imaging.csproj`, `src/UnifiedUpdatePlatform.Media.Creator/UnifiedUpdatePlatform.Media.Creator.csproj`, `src/UnifiedUpdatePlatform.Media.Creator.Planning/UnifiedUpdatePlatform.Media.Creator.Planning.csproj`, `src/UnifiedUpdatePlatform.Services.WindowsUpdate/UnifiedUpdatePlatform.Services.WindowsUpdate.csproj`, `src/UnifiedUpdatePlatform.Services.WindowsUpdate.Downloads/UnifiedUpdatePlatform.Services.WindowsUpdate.Downloads.csproj`, `src/VirtualHardDiskLib/VirtualHardDiskLib.csproj`, `src/Windows.Internal.Flighting/Windows.Internal.Flighting.csproj`, `thirdparty/Microsoft.Dism/Microsoft.Dism.csproj`, `thirdparty/Microsoft.Wim/Microsoft.Wim.csproj`, `thirdparty/Privileges/Privileges.csproj`
- Lanzador/es en raíz: `publish.cmd`, `publish_linux_x64.cmd`, `publish_win_arm64.cmd`, `publish_win_legacy.cmd`, `publish_win_x64.cmd`, `publish_win_x86.cmd`

Uso:

```powershell
 powershell -ExecutionPolicy Bypass -File windows\uupmediacreator-lin.ps1 --list
 windows\uupmediacreator-lin.cmd
```

El lanzador detecta .exe publicado, proyecto .NET, lanzador PowerShell/CMD de la raíz, Python, Java o shell vía WSL (ver PLATAFORMAS.md).
