@echo off
title Town Story Engine - Setup dan Demo
cd /d %~dp0
echo ============================================
echo  Town Story Engine - Setup + Video Demo
echo ============================================
echo.
where py >nul 2>nul
if errorlevel 1 goto pakai_python
set PY=py
goto cek_selesai
:pakai_python
where python >nul 2>nul
if errorlevel 1 goto no_python
set PY=python
:cek_selesai
echo Python ketemu.
echo.
echo Langkah 1 dari 2: cek komputer dan install yang kurang...
echo Ini bisa 10-20 menit kalau Blender dan FFmpeg belum ada.
%PY% setup_check.py --fix
if errorlevel 1 goto gagal
echo.
echo Langkah 2 dari 2: bikin video demo...
%PY% make_video.py demo
if errorlevel 1 goto gagal
echo.
echo SELESAI. Video demo ada di folder Project\demo\out.mp4
goto akhir
:no_python
echo Python belum terinstall.
echo Install dulu dari https://www.python.org/downloads/
echo Pas install, centang Add python to PATH. Habis itu klik bat ini lagi.
goto akhir
:gagal
echo Ada langkah yang gagal.
echo Foto tulisan terakhir di jendela ini lalu kirim ke Maren ya.
:akhir
echo.
pause
