@echo off
cd /d "C:\AI\HY3D2\Hunyuan3D2_WinPortable\Hunyuan3D-2"
set PATH=..\MinGit\cmd;..\python_standalone\Scripts;%PATH%
set PYTHONPYCACHEPREFIX=..\pycache
set HF_HUB_CACHE=..\HuggingFaceHub
set HY3DGEN_MODELS=..\HuggingFaceHub
set HF_HUB_ENABLE_HF_TRANSFER=1
set HF_HUB_DISABLE_SYMLINKS_WARNING=1
..\python_standalone\python.exe -s gradio_app.py --mini --disable_tex --profile 4
pause
