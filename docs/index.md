---
layout: default
title: Hunyuan3D Windows Setup
---

# Hunyuan3D Windows Setup

> 在 Windows 上本地運行 Hunyuan3D AI 3D 模型生成工具

## 快速開始

### 下載

從 [Hunyuan3D-2-WinPortable Releases](https://github.com/YanWenKun/Hunyuan3D-2-WinPortable/releases) 下載 `Hunyuan3D2_WinPortable_cu129.7z.001` 和 `.002`，解壓到 `C:\\AI\\HY3D2`。

### 安裝必要工具

| 工具 | 下載連結 | 用途 |
|------|---------|------|
| CUDA Toolkit 12.9 | [NVIDIA 官網](https://developer.nvidia.com/cuda-12-9-1-download-archive) | CUDA 編譯 |
| VS Build Tools 2022 | [Microsoft](https://aka.ms/vs/17/release/vs_BuildTools.exe) | C++ 編譯 |
| 7-Zip | [7-zip.org](https://www.7-zip.org/) | 解壓縮 |

VS Build Tools 安裝時需勾選 **「Desktop development with C++」**。

### 編譯材質套件

```batch
C:\AI\HY3D2\Hunyuan3D2_WinPortable\scripts\build_tex_deps.bat
```

### 啟動

```batch
C:\AI\HY3D2\Hunyuan3D2_WinPortable\scripts\start_mini_tex.bat
```

開啟瀏覽器 → [http://localhost:8080](http://localhost:8080)

## 腳本

- [`start_mini.bat`](scripts/start_mini.bat) — 不含材質，最低 VRAM
- [`start_mini_tex.bat`](scripts/start_mini_tex.bat) — 含材質生成
- [`build_tex_deps.bat`](scripts/build_tex_deps.bat) — 編譯 CUDA/C++ 套件
- [`launcher_config.json`](scripts/launcher_config.json) — 設定檔

## 系統需求

| 項目 | 需求 |
|------|------|
| GPU | NVIDIA 6GB+ VRAM |
| 驅動 | ≥ 576.57 |
| 儲存 | 30GB+ |
| 系統 | Windows 10/11 |

## VRAM 參考

| 顯示卡 | VRAM | 形狀生成 | 材質生成 |
|--------|------|---------|---------|
| RTX 4070 SUPER | 12GB | ✅ | ✅ |
| RTX 4060 | 8GB | ✅ | ⚠️ 需 profile 5 |
| RTX 3060 | 12GB | ✅ | ⚠️ 需 profile 5 |
| RTX 2060 | 6GB | ⚠️ 需 profile 5 | ❌ |

## 常見問題

**Q: 為什麼模型是灰白色的？**  
A: 需編譯材質套件後重新啟動（不加 `--disable_tex`）。

**Q: 編譯失敗 `LNK1158: cannot run rc.exe`**  
A: 需在 PATH 中加入 Windows SDK 的 bin 目錄，或使用 `build_tex_deps.bat`。

**Q: 啟動後 port 8080 被佔用**  
A: 關閉舊的命令列視窗再重開。

## 相關連結

- [Hunyuan3D-2 原始碼](https://github.com/Tencent-Hunyuan/Hunyuan3D-2)
- [WinPortable 套件](https://github.com/YanWenKun/Hunyuan3D-2-WinPortable)
- [HuggingFace 模型](https://huggingface.co/tencent/Hunyuan3D-2mini)
