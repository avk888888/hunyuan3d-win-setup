@echo off
set ROOT=C:\AI\HY3D2\Hunyuan3D2_WinPortable
set PYTHON=%ROOT%\python_standalone\python.exe

echo ========================================
echo   Hunyuan3D Texture Generation Build
echo ========================================
echo.

:: Use MSVC 14.29 (VS 2019) instead of VS 2026, since CUDA 12.9 only supports up to VS 2022
echo [1/4] Setting up build environment...
set MSVC_DIR=C:\Program Files (x86)\Microsoft Visual Studio\18\BuildTools\VC\Tools\MSVC\14.29.30133
set WIN_KITS=C:\Program Files (x86)\Windows Kits\10
set WIN_SDK_VER=10.0.26100.0
set CUDA_PATH=C:\Program Files\NVIDIA GPU Computing Toolkit\CUDA\v12.9

:: Set include paths manually (stddef.h, stdio.h, etc.)
set INCLUDE=%MSVC_DIR%\include
set INCLUDE=%INCLUDE%;%MSVC_DIR%\atlmfc\include
set INCLUDE=%INCLUDE%;%WIN_KITS%\Include\%WIN_SDK_VER%\ucrt
set INCLUDE=%INCLUDE%;%WIN_KITS%\Include\%WIN_SDK_VER%\shared
set INCLUDE=%INCLUDE%;%WIN_KITS%\Include\%WIN_SDK_VER%\um
set INCLUDE=%INCLUDE%;%WIN_KITS%\Include\%WIN_SDK_VER%\winrt
set INCLUDE=%INCLUDE%;%CUDA_PATH%\include

:: Set lib paths
set LIB=%MSVC_DIR%\lib\x64
set LIB=%LIB%;%MSVC_DIR%\atlmfc\lib\x64
set LIB=%LIB%;%WIN_KITS%\Lib\%WIN_SDK_VER%\ucrt\x64
set LIB=%LIB%;%WIN_KITS%\Lib\%WIN_SDK_VER%\um\x64
set LIB=%LIB%;%CUDA_PATH%\lib\x64

:: Set PATH
set PATH=%MSVC_DIR%\bin\Hostx64\x64;%CUDA_PATH%\bin;%WIN_KITS%\bin\%WIN_SDK_VER%\x64;%PATH%

:: Set critical PyTorch CUDA extension vars
set DISTUTILS_USE_SDK=1
set MSSdk=1
set TORCH_CUDA_ARCH_LIST=8.9

echo VS 2019-compatible MSVC: %MSVC_DIR%
echo CUDA: %CUDA_PATH%
echo SDK: %WIN_KITS% (%WIN_SDK_VER%)
echo.

:: Build custom_rasterizer
echo [2/4] Building custom_rasterizer...
cd /d "%ROOT%\Hunyuan3D-2\hy3dgen\texgen\custom_rasterizer"
%PYTHON% setup.py build_ext --inplace
if %errorlevel% neq 0 (
    echo Retrying with -allow-unsupported-compiler flag...
    set CUDA_NVCC_FLAGS=-allow-unsupported-compiler
    %PYTHON% setup.py build_ext --inplace
    if %errorlevel% neq 0 (
        echo ERROR: custom_rasterizer build failed!
        pause
        exit /b %errorlevel%
    )
)
echo custom_rasterizer build complete!
echo.

:: Build differentiable_renderer
echo [3/4] Building differentiable_renderer...
cd /d "%ROOT%\Hunyuan3D-2\hy3dgen\texgen\differentiable_renderer"
%PYTHON% setup.py build_ext --inplace
if %errorlevel% neq 0 (
    set CUDA_NVCC_FLAGS=-allow-unsupported-compiler
    %PYTHON% setup.py build_ext --inplace
)
echo differentiable_renderer build complete!
echo.

:: Copy .pyd files
echo [4/4] Copying compiled .pyd files...
for /r "%ROOT%\Hunyuan3D-2\hy3dgen\texgen" %%i in (*.pyd) do (
    copy "%%i" "%%~dpi.." /y
    echo Copied: %%~nxi
)
echo.

cd /d "%ROOT%"
echo ========================================
echo   All texture generation deps built!
echo ========================================
echo.
echo Now use start_mini_tex.bat to launch with textures.
echo.
pause
