#!/bin/bash
# Attendance Management System - Start Script

echo "Installing dependencies..."
pip install -r requirements.txt

echo "Starting Attendance App on http://0.0.0.0:5000 ..."
echo "Default login → admin / admin123"
gunicorn app:app -c gunicorn.conf.py
