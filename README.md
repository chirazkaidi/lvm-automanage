


## Fonctionnement
- lvm_writer.sh : génère des fichiers pour simuler une charge disque
- lvm_monitor.sh : surveille l’occupation de /srv/writer
- lvm_extend.sh : étend automatiquement le volume LVM
- lvm_supervisor.sh : lie monitor et extend par PID
```bash
sudo /opt/lvm_supervisor.sh
sudo pkill -f lvm_monitor.sh
ps aux | grep lvm_
