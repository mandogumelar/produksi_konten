@echo off
chcp 65001 >nul
setlocal EnableDelayedExpansion

:LOOP
cls
echo ====================================================
echo   GENERATOR VO SANTAI (id-ID-GadisNeural)
echo ====================================================
echo.
set /p "TEKS_VO=Masukkan teks VO (atau ketik EXIT untuk keluar): "

if /i "%TEKS_VO%"=="EXIT" goto SELESAI
if "%TEKS_VO%"=="" (
    echo [!] Teks tidak boleh kosong.
    pause
    goto LOOP
)

echo.
set /p "NAMA_FILE=Nama file output [default: vo_santai.mp3]: "
if "%NAMA_FILE%"=="" set "NAMA_FILE=vo_santai.mp3"
if /i not "%NAMA_FILE:~-4%"==".mp3" set "NAMA_FILE=%NAMA_FILE%.mp3"

echo.
echo [INFO] Generating "%NAMA_FILE%"...
python -m edge_tts --voice id-ID-GadisNeural --pitch="+3Hz" --rate="+4%%" --text "!TEKS_VO!" --write-media "!NAMA_FILE!"

if %errorlevel% equ 0 (
    echo [OK] Berhasil disimpan ke: %CD%\!NAMA_FILE!
) else (
    echo [ERROR] Gagal membuat VO. Pastikan edge-tts terpasang dan folder ini bisa ditulis.
)

echo.
choice /c LN /m "Buat teks VO lagi? [L = Loop lagi, N = Selesai]"
if errorlevel 2 goto SELESAI
goto LOOP

:SELESAI
echo.
echo Selesai. Menutup skrip...
endlocal
exit /b 0