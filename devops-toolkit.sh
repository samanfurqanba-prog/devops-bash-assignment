#!/bin/bash
# Name: Saman Furqan
# Batch: Batch-2
# Task: Task 15 - Mini DevOps Automation Project

check_health() {
  echo "===== Server Health ====="
  echo "Hostname: $(hostname)"
  echo "Disk Usage:"
  df -h
  echo "Memory Usage:"
  free -h
  echo "Uptime: $(uptime)"
  echo "Top 5 CPU Processes:"
  ps aux --sort=-%cpu | head -n 6
  {
    echo "Hostname: $(hostname)"
    df -h
    free -h
    uptime
    ps aux --sort=-%cpu | head -n 6
  } > health-report.txt
  echo "Report saved in health-report.txt"
}

check_disk() {
  echo "===== Disk Usage ====="
  usage=$(df / | awk 'NR==2 {print $5}' | tr -d '%')
  echo "Disk Usage: $usage%"
  if [ "$usage" -gt 80 ]; then
    echo "WARNING: Disk Usage High"
  else
    echo "Disk Usage Normal"
  fi
}

create_backup() {
  echo "===== Create Backup ====="
  echo "Sample app content" > app.txt
  mkdir -p backup
  filename="backup/app-$(date +%Y-%m-%d_%H-%M-%S).txt"
  cp app.txt "$filename"
  if [ $? -eq 0 ]; then
    echo "Backup Successful: $filename"
  else
    echo "Backup Failed"
  fi
}

check_website() {
  echo "===== Check Website ====="
  read -p "Enter website URL (e.g., https://google.com): " url
  status_code=$(curl -L -o /dev/null -s -w "%{http_code}" "$url")
  if [ "$status_code" -ge 200 ] && [ "$status_code" -le 299 ]; then
    echo "Website is UP"
  else
    echo "Website is DOWN or Unavailable"
  fi
  echo "HTTP Status Code: $status_code"
}

while true; do
  echo ""
  echo "===== DevOps Toolkit ====="
  echo "1. Check Server Health"
  echo "2. Check Disk Usage"
  echo "3. Create Backup"
  echo "4. Check Website"
  echo "5. Exit"
  read -p "Select an option (1-5): " choice

  case $choice in
    1) check_health ;;
    2) check_disk ;;
    3) create_backup ;;
    4) check_website ;;
    5) echo "Exiting... Goodbye!"; break ;;
    *) echo "Invalid selection, please try again" ;;
  esac
done
