#!/bin/bash
while true; do
  dd if=/dev/zero of=/srv/writer/data_$(date +%s) bs=5M count=1
  sleep 2
done
