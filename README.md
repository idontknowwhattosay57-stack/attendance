# Attendance Management System

A Flask + SQLite + Bootstrap 5 attendance tracker.

## Default Login
- **Username:** admin  
- **Password:** admin123

---

## Run Locally

```bash
pip install -r requirements.txt
python app.py        # dev server on http://localhost:5000
# OR
bash start.sh        # production server via gunicorn
```

---

## Deploy to Railway (recommended — free tier)

1. Go to https://railway.app and sign in with GitHub
2. Click **New Project → Deploy from GitHub repo**
3. Push this folder to a GitHub repo and connect it
4. Railway auto-detects the `Procfile` and deploys

---

## Deploy to Render (free tier)

1. Go to https://render.com → **New Web Service**
2. Connect your GitHub repo
3. Set:
   - **Build command:** `pip install -r requirements.txt`
   - **Start command:** `gunicorn app:app -c gunicorn.conf.py`
4. Click **Deploy**

---

## Deploy to a VPS / Server

```bash
git clone <your-repo> && cd attendance-app
pip install -r requirements.txt
# Run in background with screen or systemd:
screen -S attendance
bash start.sh
```

To expose publicly, put Nginx in front:
```nginx
server {
    listen 80;
    server_name yourdomain.com;
    location / {
        proxy_pass http://127.0.0.1:5000;
    }
}
```

---

## Notes
- SQLite database file: `attendance.db` (auto-created on first run)
- Change `app.secret_key` in `app.py` before going live
