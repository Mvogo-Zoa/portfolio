#!/bin/bash


cd /home/mvogo/portfolio || exit 1
LOG=/home/mvogo/cron-push.log

for i in 1 2 3; do
    echo "--- Tentative $i : $(date) ---" >> "$LOG"

    git add .
    git commit -m "Mise a jour site" >> "$LOG" 2>&1 || true
    git push origin master >> "$LOG" 2>&1

    if [ $? -eq 0 ]; then
        echo "Push reussi." >> "$LOG"
        exit 0
    else
        echo "Echec de la tentative $i." >> "$LOG"
        if [ $i -lt 3 ]; then
            echo "Nouvelle tentative dans 2 minutes." >> "$LOG"
            sleep 120
        fi
    fi
done

echo "Echec apres 3 tentatives. Abandon." >> "$LOG"
exit 1
