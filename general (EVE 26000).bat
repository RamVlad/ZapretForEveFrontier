@echo off
chcp 65001 > nul
:: EVE Frontier :26000 desync test — RUN 1 (fake)
:: template: pack "game filter" rule (SIMPLE FAKE line 24) but WITHOUT cutoff
::   (cutoff=n3/n4 would skip the echo-pair segment ~#14 — the freeze point)
:: fake + fake-unknown payloads (stun2 / TLS CH google) — game protocol is "unknown" L7
:: fooling=ts (pack-proven for game TCP), repeats=6, any-protocol=1
:: target: ipset-eve.txt (2 game nodes), TCP 26000 only, both directions
::   (ipset-all.txt восстановлен для D/Y-правил; EVE-IP вынесены отдельно)

set "NO_UPDATE_CHECK=1"
cd /d "%~dp0"
call service.bat status_zapret
call service.bat check_updates
call service.bat load_game_filter
call service.bat load_user_lists
echo:

taskkill /f /im winws.exe >nul 2>&1

set "BIN=%~dp0bin\"
set "LISTS=%~dp0lists\"
cd /d %BIN%

start "zapret: EVE 26000" /min "%BIN%winws.exe" --wf-tcp=26000 --filter-tcp=26000 --ipset="%LISTS%ipset-eve.txt" --ipset-exclude="%LISTS%ipset-exclude.txt" --dpi-desync=fake --dpi-desync-repeats=6 --dpi-desync-any-protocol=1 --dpi-desync-fooling=ts --dpi-desync-fake-unknown="%BIN%stun2.bin" --dpi-desync-fake-unknown="%BIN%tls_clienthello_www_google_com.bin" --new
