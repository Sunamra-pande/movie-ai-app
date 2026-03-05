# Movie Taste Intelligence (Postgres Ready)

This app now supports both SQLite and PostgreSQL using SQLAlchemy.
Best production setup: Render + Postgres.

## 1) Local run
```powershell
cd C:\Users\lenov\OneDrive\Documents\codex
& "C:\Users\lenov\AppData\Local\Programs\Python\Python313\python.exe" -m pip install -r requirements.txt
& "C:\Users\lenov\AppData\Local\Programs\Python\Python313\python.exe" app.py
```
Open: `http://127.0.0.1:5000`

## 2) Production setup (best)
Use these env vars on server:
- `FLASK_SECRET_KEY` = long random secret
- `DATABASE_URL` = Postgres URL from provider
- `OMDB_API_KEY` = optional

The app auto-detects Postgres URL and uses `postgresql+psycopg` driver.

## 3) Migrate your existing local SQLite data to Postgres
1. Set Postgres URL in environment:
```powershell
$env:DATABASE_URL="postgresql://USER:PASSWORD@HOST:5432/DBNAME"
```
2. Run migration:
```powershell
python migrate_sqlite_to_postgres.py
```
Optional source path:
```powershell
$env:SQLITE_SOURCE="data/movie_preferences.db"
python migrate_sqlite_to_postgres.py
```

Notes:
- Migrated users get default password `pass123` (except admin).
- Ask users to change password after first login.

## 4) Render deploy
- Build command: `pip install -r requirements.txt`
- Start command: `gunicorn app:app`
- Add env vars above
- Share Render URL

## 5) Backup
```powershell
python backup_db.py
```
