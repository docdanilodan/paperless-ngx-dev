@echo off
cd /d "%~dp0compose"
echo ============================================
echo  Paperless-ngx - Avvio locale con Docker
echo ============================================
echo Richiede Docker Desktop installato e avviato.
echo.
echo Scarico/aggiorno le immagini Docker...
docker compose -f docker-compose.sqlite.yml pull
echo.
echo Avvio dei container in background...
docker compose -f docker-compose.sqlite.yml up -d
echo.
echo ============================================
echo Fatto. Apri il browser su http://localhost:8000
echo Al primo avvio crea un utente amministratore con:
echo   docker compose -f docker-compose.sqlite.yml exec webserver createsuperuser
echo Per fermare l'app: docker compose -f docker-compose.sqlite.yml down
echo ============================================
pause
