# Plataformas y espejo — Ubuntu / Debian

Este repo forma parte del conjunto de repos de **BENDER35 (GitHub) / BENDER_5000 (GitLab)** con espejo **bidireccional automático** y versiones para **Windows**, **Android (APK)** y **Termux**.

## Espejo bidireccional GitHub <-> GitLab

| Dirección | Mecanismo | Archivo / ajuste |
|---|---|---|
| GitHub → GitLab | GitHub Action en cada push y cada 6 h + manual | `.github/workflows/mirror-to-gitlab.yml`, `scripts/mirror.sh --to gitlab` |
| GitLab → GitHub | *Push mirror* nativo de GitLab (Settings → Repository → Mirroring) + respaldo programado | `remote_mirrors` del proyecto + `.github/workflows/mirror-pull-gitlab.yml` |

Secretos/variables necesarios (solo nombres, nunca en el repo): en GitHub `GITLAB_SSH_KEY_B64` (deploy key SSH de GitLab con push, preferido por no caducar) o `GITLAB_TOKEN`/`GITLAB_MIRROR_TOKEN`; en GitLab `GH_TOKEN` / `GITHUB_TOKEN`. Los scripts no usan `--force`: si una rama divergió, el espejo avisa y no sobrescribe (resuélvelo con una fusión manual y vuelve a empujar).

Verificación sin escribir nada:

```bash
bash scripts/mirror.sh --to gitlab --verify
bash scripts/mirror.sh --to github --verify
```

## Windows

- Lanzador: `windows/uupmediacreator-lin.cmd` o `powershell -ExecutionPolicy Bypass -File windows\uupmediacreator-lin.ps1`
- Prueba de detección: `windows\uupmediacreator-lin.ps1 --list`
- Detectado en este repo: Shell `package_release.sh`; .NET: ['src/Applications/Playground/Playground.csproj', 'src/Applications/UUPDownload/UUPDownload.csproj', 'src/Applications/UUPMediaConverter/UUPMediaConverter.csproj', 'src/Applications/UUPSort/UUPSort.csproj', 'src/Cabinet/Cabinet.csproj', 'src/CompDB/UnifiedUpdatePlatform.Services.Composition.Database.csproj', 'src/Microsoft.StoreServices.DisplayCatalog/Microsoft.StoreServices.DisplayCatalog.csproj', 'src/TempManager/UnifiedUpdatePlatform.Services.Temp.csproj', 'src/UnifiedUpdatePlatform.Common.Messaging/UnifiedUpdatePlatform.Common.Messaging.csproj', 'src/UnifiedUpdatePlatform.Imaging/UnifiedUpdatePlatform.Services.Imaging.csproj', 'src/UnifiedUpdatePlatform.Media.Creator/UnifiedUpdatePlatform.Media.Creator.csproj', 'src/UnifiedUpdatePlatform.Media.Creator.Planning/UnifiedUpdatePlatform.Media.Creator.Planning.csproj', 'src/UnifiedUpdatePlatform.Services.WindowsUpdate/UnifiedUpdatePlatform.Services.WindowsUpdate.csproj', 'src/UnifiedUpdatePlatform.Services.WindowsUpdate.Downloads/UnifiedUpdatePlatform.Services.WindowsUpdate.Downloads.csproj', 'src/VirtualHardDiskLib/VirtualHardDiskLib.csproj', 'src/Windows.Internal.Flighting/Windows.Internal.Flighting.csproj', 'thirdparty/Microsoft.Dism/Microsoft.Dism.csproj', 'thirdparty/Microsoft.Wim/Microsoft.Wim.csproj', 'thirdparty/Privileges/Privileges.csproj']; lanzadores raíz: ['publish.cmd', 'publish_linux_x64.cmd', 'publish_win_arm64.cmd', 'publish_win_legacy.cmd', 'publish_win_x64.cmd', 'publish_win_x86.cmd']; Python: —.

## Android (APK) + Termux

- APK incluido: `android/uupmediacreator-lin.apk` (compilable con `bash android/build.sh`; requiere Android SDK build-tools 35.0.0, platform android-35 y JDK 21).
- La app es una WebView local con puente a Termux: pulsa «Ejecutar en Termux» (Termux desde F-Droid) para clonar/actualizar el repo y lanzar el programa.
- CLI Termux: `bash termux/uupmediacreator-lin.sh --install` · `--list` · `--run 1` [argumentos].

## Enlaces

- GitHub: https://github.com/BENDER35/UUPMediaCreator-lin
- GitLab: https://gitlab.com/BENDER_5000/UUPMediaCreator-lin
