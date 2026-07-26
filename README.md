# Hunyuan3D Windows Setup

在 Windows 上本地運行 **Tencent Hunyuan3D 2.0/2.1** AI 3D 模型生成工具的一鍵安裝腳本。

## 功能

- ✅ **Image-to-3D** — 從單張圖片生成 3D 模型
- ✅ **Text-to-3D** — 從文字描述生成 3D 模型（需額外開啟）
- ✅ **PBR 材質生成** — 彩色材質貼圖
- ✅ **mmgp 記憶體優化** — 支援 6-12GB VRAM 顯示卡
- ✅ **Web UI** — Gradio 圖形介面

## 系統需求

| 項目 | 最低需求 | 建議 |
|------|---------|------|
| GPU | NVIDIA, 6GB+ VRAM | RTX 4070 SUPER (12GB) |
| 系統 | Windows 10/11 | Windows 11 |
| 驅動 | NVIDIA ≥ 576.57 | 最新 Game Ready |
| 儲存 | 30GB+ | SSD |
| 記憶體 | 24GB RAM | 32GB+ |

## 快速安裝

### 1. 下載 WinPortable 套件

從 [Releases 頁面](https://github.com/YanWenKun/Hunyuan3D-2-WinPortable/releases) 下載 CUDA 12.9 版本：

| 檔案 | 大小 |
|------|------|
| `Hunyuan3D2_WinPortable_cu129.7z.001` | ~2.0 GB |
| `Hunyuan3D2_WinPortable_cu129.7z.002` | ~1.3 GB |

使用 [7-Zip](https://www.7-zip.org/) 解壓 `.001` 檔案（會自動合併 `.002`）。

解壓至短路徑，例如 `C:\AI\HY3D2`。

### 2. 啟用材質生成（選用，但建議）

雙擊 `scripts/build_tex_deps.bat`，它會自動：

1. 設定 MSVC 14.29 編譯環境
2. 設定 CUDA 12.9 路徑
3. 編譯 `custom_rasterizer`（CUDA 擴充套件）
4. 編譯 `differentiable_renderer`（C++ 擴充套件）

**必要條件**（腳本不會自動安裝）：

- [CUDA Toolkit 12.9](https://developer.nvidia.com/cuda-12-9-1-download-archive)
- [Visual Studio Build Tools 2022](https://aka.ms/vs/17/release/vs_BuildTools.exe)
  - 安裝時勾選 **「Desktop development with C++」**

### 3. 啟動

雙擊 `scripts/start_mini_tex.bat`，瀏覽器打開 `http://localhost:8080`。

## 腳本說明

| 腳本 | 用途 |
|------|------|
| `scripts/start_mini.bat` | 啟動（不含材質，低 VRAM） |
| `scripts/start_mini_tex.bat` | 啟動（含材質生成） |
| `scripts/build_tex_deps.bat` | 編譯 CUDA/C++ 材質套件 |
| `scripts/launcher_config.json` | Hunyuan3D Launcher 設定檔 |

## 技術細節

### 修復記錄

本專案修復了以下問題，讓 Hunyuan3D 能在 Windows 上正常啟用材質生成：

| 問題 | 原因 | 修復 |
|------|------|------|
| `ModuleNotFoundError: No module named 'custom_rasterizer'` | Python import 路徑未包含編譯好的 `.pyd` | 在 `gradio_app.py` 加入 `sys.path` |
| `DLL load failed` | `.pyd` 找不到 PyTorch/CUDA DLL | 加入 `os.add_dll_directory()` |
| `fatal error C1083: stddef.h not found` | VS 2026 太新，Windows SDK 路徑未正確設定 | 使用 MSVC 14.29 + 手動設定 SDK 路徑 |
| `unsupported Microsoft Visual Studio version` | CUDA 12.9 不支援 VS 2026 | 改用 MSVC 14.29 (VS 2019) |
| `LNK1158: cannot run rc.exe` | Windows SDK bin 目錄不在 PATH 中 | 加入 `rc.exe` 路徑 |

### 顯示卡相容性

| GPU 架構 | 支援 | 說明 |
|---------|------|------|
| Ada Lovelace (RTX 40 系列) | ✅ | 12GB VRAM 足夠 |
| Ampere (RTX 30 系列) | ✅ | 需 mmgp profile 4-5 |
| Turing (RTX 20 系列) | ✅ | 需 mmgp profile 5 |
| Blackwell (RTX 50 系列) | ✅ | 使用 CUDA 12.9 版 |

CUDA 12.9 版支援 Ada Lovelace、Ampere、Turing、Blackwell。
若使用舊卡（Pascal/Volta），需改用 CUDA 12.6 版。

## 授權

- Hunyuan3D：[Tencent Hunyuan Non-Commercial License](https://github.com/Tencent-Hunyuan/Hunyuan3D-2)
- WinPortable 套件：[GPL-3.0](https://github.com/YanWenKun/Hunyuan3D-2-WinPortable)
- 本倉庫腳本：[MIT](LICENSE)
