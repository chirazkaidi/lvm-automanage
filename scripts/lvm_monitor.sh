#!/bin/bash
while true; do
  USAGE=$(df /srv/writer | awk 'NR==2 {print $5}' | sed 's/%//')
  
  if [ "$USAGE" -ge 65 ]; then
    echo "alerte stockage : ${USAGE}% utilisé"
  fi
  
  sleep 2   
done

