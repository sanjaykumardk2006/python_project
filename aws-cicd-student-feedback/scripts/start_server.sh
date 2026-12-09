#!/bin/bash
cd /home/ec2-user/app
pip3 install flask --quiet
pkill -f "python3 app.py" || true
sleep 1
setsid nohup python3 app.py > /home/ec2-user/app/app.log 2>&1 < /dev/null &
sleep 2
