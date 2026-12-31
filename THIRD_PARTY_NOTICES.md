# Third-party notices

This project is a community Simplified Chinese localization (derivative work) of the Vodka Continued in-game overlay, distributed under GPL-3.0-or-later (see `LICENSE`).

## VODKA / Vodka Continued

- Upstream projects: VODKA and its Vodka Continued branch (GPL-3.0-or-later).
- The patches under `v1.1.4/` and `v1.1.5/` apply to upstream tags `vodka-continued-1.1.4` / `vodka-continued-1.1.5`; upstream copyright belongs to skuza, the Vodka Continued branch maintainer, and their contributors.

## Fonts

- **Noto Sans SC** subset (`NotoSansSC.ttf`, embedded in the v1.1.4 / v1.1.5 patches and binaries): SIL Open Font License 1.1, from [google/fonts](https://github.com/google/fonts/tree/main/ofl/notosanssc).
- **Archivo** (`web/fonts/` in the upstream project): SIL Open Font License 1.1, from the upstream repository.

## Build tools

`build.sh` uses Git, Rust / Cargo, MSVC Build Tools, Windows SDK (`dxc.exe`) and PowerShell; these are not distributed with this repository. Python scripts under `tools/` optionally use `fonttools`, as noted in `tools/README.md`.

## 致谢 / Acknowledgements

感谢 VODKA 作者 skuza、Vodka Continued 分支维护者及 VODKA 项目贡献者。Thanks to skuza, the Vodka Continued branch maintainer and contributors for the upstream overlay and source.