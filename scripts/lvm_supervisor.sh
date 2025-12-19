#!/bin/bash

/opt/lvm_monitor.sh &
MONITOR_PID=$!

/opt/lvm_extend.sh &
EXTEND_PID=$!

# Surveillance du monitor
while true; do
  if ! kill -0 $MONITOR_PID 2>/dev/null; then
    echo "Monitor arrêté → arrêt du resize et du superviseur"
    kill $EXTEND_PID 2>/dev/null
    exit 0
  fi
  sleep 2
done

