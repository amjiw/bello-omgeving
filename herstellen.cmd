@echo off
rem Herstellen: als de omgeving blijft haperen, ook na bijwerken.cmd.
rem 1. haalt de nieuwste versie op, 2. bewaart je hele werkmap in een map backup_<datum>,
rem 3. maakt de werkmap schoon en zet je eigen werk terug (mijn_code.py en bestanden die je zelf
rem    hebt gemaakt), 4. start opnieuw: alle cursusbestanden komen vers uit de nieuwe versie.
rem Je Pico-projecten (Velxio) en de AI-modellen blijven staan.
cd /d "%~dp0"
echo.
echo  HERSTELLEN VAN DE BELLO-OMGEVING
echo  ================================
echo  Je eigen werk (mijn_code.py en bestanden die je zelf hebt gemaakt) wordt eerst
echo  bewaard in een map backup_^<datum^> hier naast dit bestand, en daarna teruggezet.
echo  Alle andere bestanden in de werkmap worden vervangen door de originelen.
echo.
set OK=
set /p OK=Typ JA en druk op Enter om door te gaan: 
if /i not "%OK%"=="JA" (
  echo Afgebroken. Er is niets veranderd.
  pause
  exit /b 0
)
if not exist .env copy .env.example .env >nul
for /f %%d in ('powershell -NoProfile -Command "Get-Date -Format yyyyMMdd_HHmm"') do set STEMPEL=%%d
set BACKUP=backup_%STEMPEL%
if not exist "%BACKUP%" mkdir "%BACKUP%"

echo.
echo [1/4] Nieuwste versie ophalen...
curl -fsSL -o docker-compose.nieuw https://raw.githubusercontent.com/amjiw/bello-omgeving/main/docker-compose.yml
if exist docker-compose.nieuw (
  move /y docker-compose.nieuw docker-compose.yml >nul
) else (
  echo   geen verbinding met GitHub, ik gebruik de huidige docker-compose.yml
)
docker compose --profile pico pull
if errorlevel 1 echo   Ophalen mislukt (internet?). Ik ga verder met de versie die er al is.
docker compose --profile pico down

echo.
echo [2/4] Je werk bewaren in de map %BACKUP% ...
docker compose run --rm --no-deps --entrypoint /opt/container/herstel.sh -v "%~dp0%BACKUP%:/backup" max bewaar
if errorlevel 1 goto mislukt
if not exist "%BACKUP%\controllers\max_student\mijn_code.py" goto mislukt

echo.
echo [3/4] Werkmap schoonmaken en je eigen bestanden terugzetten...
docker compose run --rm --no-deps --entrypoint /opt/container/herstel.sh -v "%~dp0%BACKUP%:/backup" max herstel
if errorlevel 1 (
  echo.
  echo Terugzetten ging mis. Je werk staat veilig in de map %BACKUP%.
  echo Draai diagnose.cmd en stuur de zip naar de docent.
  pause
  exit /b 1
)

echo.
echo [4/4] Opnieuw starten...
docker compose --profile pico up -d --force-recreate
docker image prune -f >nul
echo.
echo Klaar. Open http://localhost:8000
echo Je back-up blijft staan in de map %BACKUP% (mag je weggooien als alles werkt).
start "" http://localhost:8000
pause
exit /b 0

:mislukt
echo.
echo Je werk kon niet bewaard worden, dus ik heb NIETS gewist.
echo Start de omgeving weer met starten.cmd, draai diagnose.cmd en stuur de zip naar de docent.
pause
exit /b 1
