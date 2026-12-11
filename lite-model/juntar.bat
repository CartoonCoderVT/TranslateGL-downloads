@echo off
rem Junta as 12 partes do modelo Lite num arquivo so e confere o SHA-256.
cd /d "%~dp0"
echo Juntando as 12 partes (1,1 GB). Aguarde...
copy /b "Index-Translate-2B.IQ4_XS-e4-imat.gguf.part00"+"Index-Translate-2B.IQ4_XS-e4-imat.gguf.part01"+"Index-Translate-2B.IQ4_XS-e4-imat.gguf.part02"+"Index-Translate-2B.IQ4_XS-e4-imat.gguf.part03"+"Index-Translate-2B.IQ4_XS-e4-imat.gguf.part04"+"Index-Translate-2B.IQ4_XS-e4-imat.gguf.part05"+"Index-Translate-2B.IQ4_XS-e4-imat.gguf.part06"+"Index-Translate-2B.IQ4_XS-e4-imat.gguf.part07"+"Index-Translate-2B.IQ4_XS-e4-imat.gguf.part08"+"Index-Translate-2B.IQ4_XS-e4-imat.gguf.part09"+"Index-Translate-2B.IQ4_XS-e4-imat.gguf.part10"+"Index-Translate-2B.IQ4_XS-e4-imat.gguf.part11" "Index-Translate-2B.IQ4_XS-e4-imat.gguf" >nul
if errorlevel 1 (
  echo ERRO: nao consegui juntar as partes. Confira se as 12 partes estao nesta pasta.
  pause
  exit /b 1
)
echo Conferindo o SHA-256...
powershell -NoProfile -Command "$h=(Get-FileHash -Algorithm SHA256 'Index-Translate-2B.IQ4_XS-e4-imat.gguf').Hash.ToLower(); if ($h -eq '5b2464fd5cf64bccc2063917cfe5ca328c2232f4732fa5c5db511db02e4af89e') { Write-Host 'OK: arquivo correto. Agora siga o passo 3 do README.' } else { Write-Host ('ERRO: SHA-256 diferente: ' + $h); exit 1 }"
pause
