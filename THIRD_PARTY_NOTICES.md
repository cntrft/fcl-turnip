# Сторонние компоненты / Third-party notices

Лицензия MIT проекта распространяется на собственный код плагина и автоматизацию.
Библиотека Mesa Turnip поставляется без изменений и сохраняет свои лицензии.
В APK см. assets/licenses/mesa.txt и upstream-meta.json.

## Mesa Turnip (libvulkan_freedreno.so)

The original plugin and automation are licensed under MIT (LICENSE).
The native driver retains its own copyrights and licensing terms.
The APK includes the unmodified ARM64 library from the StevenMXZ Standard or OneUI archive.

- Binary distribution: https://github.com/StevenMXZ/Adreno-Tools-Drivers/releases
- Mesa source: https://gitlab.freedesktop.org/mesa/mesa
- Licensing guide: https://docs.mesa3d.org/license.html
- Turnip source: https://gitlab.freedesktop.org/mesa/mesa/-/tree/main/src/freedreno/vulkan

See upstream-meta.json for the distributor's build metadata and mesa.txt for the
reported source revision, license texts, exceptions and source notices. This is
a broad collection from the source tree. Individual file terms apply only to
their respective components. It is not a definitive list of linked objects.

For 27.0.0-R4 Standard and OneUI the reported Mesa revision is
da3f9ea9b11fc3cf1967a4893a6a78d284652d52. Turnip sources predominantly
carry MIT notices. The kernel interface header msm_kgsl.h carries
GPL-2.0 WITH Linux-syscall-note. See the included exception.

The StevenMXZ repository lists GPL-3.0. Its build scripts are not included
in the plugin. The release archive does not provide a separate license
declaration for the binary. Consult the distributor for details of any
additional patches and linked dependencies before further redistribution.

## Fold Craft Launcher

Plugin format: https://github.com/FCL-Team/FCLDriverPlugin
The launcher is installed separately. This is an independent community project.
