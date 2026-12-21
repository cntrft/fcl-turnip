# FCL Turnip

[![Plugin code license: MIT](https://img.shields.io/badge/plugin_code-MIT-blue.svg)](LICENSE)

[Русский](#русский) · [English](#english)  
[**Standard**](https://github.com/cntrft/fcl-turnip/releases?q=Standard) · [**Samsung OneUI**](https://github.com/cntrft/fcl-turnip/releases?q=OneUI) · [Все версии / All releases](https://github.com/cntrft/fcl-turnip/releases)

<!-- drivers:start -->
| Драйвер / Driver | Версия / Version | Скачать / Download |
| --- | --- | --- |
| Standard | [27.0.0-R4](https://github.com/cntrft/fcl-turnip/releases/tag/standard-27.0.0-R4-873547897-notices) | [APK](https://github.com/cntrft/fcl-turnip/releases/download/standard-27.0.0-R4-873547897-notices/FCL-Turnip-27.0.0-R4-Standard.apk) |
| OneUI | [27.0.0-R4](https://github.com/cntrft/fcl-turnip/releases/tag/oneui-27.0.0-R4-873547998-notices) | [APK](https://github.com/cntrft/fcl-turnip/releases/download/oneui-27.0.0-R4-873547998-notices/FCL-Turnip-27.0.0-R4-OneUI.apk) |
<!-- drivers:end -->

## Русский

**FCL Turnip** — плагин с Vulkan-драйвером для Minecraft Java Edition на Android. Оба варианта APK используют формат плагинов для [Fold Craft Launcher (FCL)](https://github.com/FCL-Team/FoldCraftLauncher) и [Zalith Launcher](https://github.com/ZalithLauncher/ZalithLauncher2). Плагин содержит сборку Mesa Turnip от [StevenMXZ](https://github.com/StevenMXZ/Adreno-Tools-Drivers/releases).

### Какой APK выбрать

- **[Standard](https://github.com/cntrft/fcl-turnip/releases?q=Standard)** — обычный Turnip для совместимых устройств с Adreno. Имя исходного архива без суффикса. В игре пока не проверен.
- **[OneUI](https://github.com/cntrft/fcl-turnip/releases?q=OneUI)** — вариант для Samsung с One UI.

Версии обновляются независимо. Можно установить оба APK и переключаться между ними в лаунчере.

Если с системным драйвером или встроенным Turnip игра вылетает, появляются графические ошибки или проседает FPS, можно попробовать другую версию драйвера на тех же настройках. Результат зависит от устройства и игры. Прирост FPS не гарантирован.

Плагин работает внутри выбранного лаунчера. Системный драйвер остаётся на месте, root-права не нужны.

### Совместимость

- **Устройство** — Android с 64-битным процессором ARM и совместимым GPU Qualcomm Adreno. Для Mali и Xclipse этот APK не подходит.
- **Лаунчер** — нужна версия с поддержкой плагинов драйверов FCL. Игра должна использовать Vulkan. Установка APK сама по себе не переключает OpenGL на Vulkan.
- **FCL — проверено в игре** — на Galaxy S23 Ultra (Adreno 740) с FCL 1.3.5.3 и Turnip 27.0.0-R4 OneUI игра запустилась без видимых графических артефактов. Другие устройства и версии могут вести себя иначе.
- **Zalith Launcher** поддерживает формат плагинов FCL. В Zalith драйвер появился в списке и доступен для выбора. Запуск Minecraft с ним в Zalith не проверяли.

### Установка

1. Открой самый свежий выпуск с нужным вариантом в заголовке. В разделе **Assets** скачай файл с окончанием `-Standard.apk` или `-OneUI.apk`. Архивы **Source code** содержат исходники.
2. Установи APK на телефон. Перезапусти выбранный лаунчер.
3. В FCL открой **Настройки версии → Драйвер** для нужной версии Minecraft. В Zalith найди **Драйвер Vulkan** и отключи **Использовать системный драйвер Vulkan**, если этот параметр включён.
4. Выбери **Turnip … Standard (StevenMXZ)** / **Turnip … OneUI (StevenMXZ)**. Убедись, что игра настроена на Vulkan, и запусти её.

Если при открытии иконки плагина появляется только подсказка, всё в порядке. Драйвер выбирается в самом лаунчере.

### Обновление и откат

Новые APK появляются в [Releases](https://github.com/cntrft/fcl-turnip/releases). Скачай нужную версию, установи её и выбери в лаунчере. На телефоне обновления устанавливаются вручную.

Разные версии можно держать рядом. Если игра перестала запускаться, открой настройки драйвера в лаунчере и выбери предыдущий или системный драйвер. Ненужный плагин можно удалить в настройках приложений Android.

<details>
<summary>Как собираются и проверяются APK</summary>

Раз в сутки в 06:17 UTC GitHub Actions ищет среди 100 последних релизов StevenMXZ последние архивы Standard и OneUI по отдельности. Черновики и предварительные релизы пропускаются. Если архив уже опубликован, повторной сборки не будет.

Сборка проверяет SHA-256 архива по данным GitHub, метаданные, архитектуру AArch64, подпись APK и побайтовое совпадение библиотеки с оригиналом. Автоматические проверки не включают запуск Minecraft.

У каждого исходного архива свой идентификатор пакета. Для каждой сборки создаётся временный ключ подписи. Если устанавливаешь заново собранный APK с тем же идентификатором, сначала удали старую копию плагина.

Для локальной сборки контрольной версии 27.0.0-R4 OneUI запусти `bash build.sh`. Нужны Android SDK 35, Build Tools 35.0.0, JDK, Python 3, jq, binutils, zip, unzip и curl.

</details>

## English

**FCL Turnip** is a Vulkan driver plugin for Minecraft Java Edition on Android. Each APK uses the driver plugin format supported by [Fold Craft Launcher (FCL)](https://github.com/FCL-Team/FoldCraftLauncher) and [Zalith Launcher](https://github.com/ZalithLauncher/ZalithLauncher2). The plugin packages [StevenMXZ’s](https://github.com/StevenMXZ/Adreno-Tools-Drivers/releases) builds of Mesa Turnip.

### Which APK should I download?

- **[Standard](https://github.com/cntrft/fcl-turnip/releases?q=Standard)** uses the regular Turnip archive without a variant suffix for compatible Adreno devices. Not yet tested in game.
- **[OneUI](https://github.com/cntrft/fcl-turnip/releases?q=OneUI)** is for Samsung devices running One UI.

The variants update independently. You can install both and switch between them in the launcher.

If you experience crashes, rendering glitches or frame drops with the system driver or FCL’s built-in Turnip, you can try another driver with the same game settings. Performance varies by device and game version. Higher FPS is not guaranteed.

The plugin works inside the selected launcher. Your system driver stays in place. No root access is required.

### Compatibility

- **Device** — Android with a 64-bit ARM processor and a compatible Qualcomm Adreno GPU. This APK does not support Mali or Xclipse GPUs.
- **Launcher** — use a version that supports FCL driver plugins. The game must use Vulkan. Installing the APK alone does not switch the game from OpenGL to Vulkan.
- **FCL — tested in game** — Minecraft launched without visible rendering artifacts on a Galaxy S23 Ultra (Adreno 740) with FCL 1.3.5.3 and Turnip 27.0.0-R4 OneUI. Results may vary on other devices and versions.
- **Zalith Launcher** supports the FCL driver plugin format. The driver appeared in Zalith’s list and was selectable. We have not tested Minecraft with this driver in Zalith.

### Installation

1. Open the newest release with your variant in its title. Under **Assets**, download the file ending in `-Standard.apk` or `-OneUI.apk`. The **Source code** archives are for developers.
2. Install the APK on your phone. Restart your launcher.
3. In FCL, open **Version Settings → Driver** for the Minecraft version you want to play. In Zalith, look for **Vulkan Driver** and turn off **Use system Vulkan driver** if enabled.
4. Select **Turnip … Standard (StevenMXZ)** / **Turnip … OneUI (StevenMXZ)**. Make sure your game is configured to use Vulkan, then launch it.

Opening the plugin icon only shows a short tip. This is expected. Select the driver in your launcher.

### Updates and rollback

New APKs appear under [Releases](https://github.com/cntrft/fcl-turnip/releases). Download the version you want, install it and select it in your launcher. Updates on your phone are manual.

You can keep multiple versions installed side by side. If the game stops launching, open your launcher’s driver settings and select an earlier version or the system driver. You can uninstall unused plugins in Android’s app settings.

<details>
<summary>How APKs are built and verified</summary>

Once a day at 06:17 UTC, GitHub Actions checks StevenMXZ’s 100 most recent releases for the newest Standard and OneUI archives separately. It skips drafts and prereleases. Archives already published here are skipped.

The build checks the archive’s SHA-256 against GitHub’s digest, validates metadata and AArch64 architecture, verifies the APK signature and compares the packaged library byte for byte with the original. Automated checks do not launch Minecraft.

Each upstream archive gets its own Android package ID. Each build uses a temporary signing key. To install a rebuilt APK with the same package ID, uninstall the previous copy of that plugin first.

Run `bash build.sh` to build the 27.0.0-R4 OneUI reference version locally. Requirements include Android SDK 35, Build Tools 35.0.0, JDK, Python 3, jq, binutils, zip, unzip and curl.

</details>

---

## Лицензия / License

[MIT](LICENSE) распространяется на код плагина и автоматизацию сборки. У драйвера Mesa Turnip свои условия. См. [уведомления о сторонних компонентах](THIRD_PARTY_NOTICES.md). В новых APK тексты лицензий и сведения об исходниках находятся в `assets/licenses/`.

[MIT](LICENSE) covers the plugin code and build automation. Mesa Turnip retains its own terms. See [third-party notices](THIRD_PARTY_NOTICES.md). New APKs include license texts and source information under `assets/licenses/`.

**Авторы и исходники / Credits and sources**

- [cntrft](https://github.com/cntrft) — идея проекта и тестирование на устройстве / project concept and on-device testing
- [ChatGPT](https://chatgpt.com/) (OpenAI) — разработка плагина FCL и автоматизация сборки и публикации / FCL plugin development and release automation
- [Mesa Turnip](https://gitlab.freedesktop.org/mesa/mesa) — драйвер Vulkan / Vulkan driver
- [StevenMXZ](https://github.com/StevenMXZ/Adreno-Tools-Drivers) — сборки Turnip / Turnip builds
- [FCL Team](https://github.com/FCL-Team/FCLDriverPlugin) — формат плагина / plugin format
- [Zalith Launcher](https://github.com/ZalithLauncher/ZalithLauncher2/blob/3eadf0feb7c445c30893d06c9e8be268983d5d40/ZalithLauncher/src/main/java/com/movtery/zalithlauncher/game/plugin/driver/DriverPluginManager.kt) — поддержка плагинов / plugin support

Независимый проект сообщества. / Unofficial community project.
