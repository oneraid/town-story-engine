@echo off
title Town Story Engine - Set Blender D
cd /d %~dp0
set BL=D:\Blender\blender.exe
if exist "%BL%" goto ketemu
echo Tidak ketemu: %BL%
echo Cek lagi alamat Blender kamu, foto pesan ini lalu kirim ke Maren ya.
goto akhir
:ketemu
echo Blender: %BL%
where py >nul 2>nul
if errorlevel 1 goto pakai_python
set PY=py
goto tulis
:pakai_python
set PY=python
:tulis
%PY% -c "import json,sys; p=sys.argv[1]; s=json.load(open('settings.json')); s['blender']=p; json.dump(s, open('settings.json','w'), indent=2); print('settings.json sudah ditulis')" "%BL%"
echo.
echo Cek ulang semuanya...
%PY% setup_check.py
if errorlevel 1 goto gagal
echo.
echo Sekarang bikin video demo...
%PY% make_video.py demo
if errorlevel 1 goto gagal
echo.
echo SELESAI. Video demo ada di folder Project\demo\out.mp4
goto akhir
:gagal
echo Ada langkah yang gagal.
echo Foto tulisan terakhir di jendela ini lalu kirim ke Maren ya.
:akhir
echo.
pause
