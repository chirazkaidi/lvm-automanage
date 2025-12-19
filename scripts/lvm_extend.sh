#!/bin/bash
while true; do
  USAGE=$(df /srv/writer | awk 'NR==2 {print $5}' | sed 's/%//')
  if [ "$USAGE" -ge 80 ]; then
    echo "extension automatique déclenchée"
    vgextend vg_autostorage /dev/sdd 2>/dev/null
    lvextend -L +500M /dev/vg_autostorage/lv_writer
    resize2fs /dev/vg_autostorage/lv_writer
  fi
  sleep 2
done

