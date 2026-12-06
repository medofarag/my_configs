#!/bin/bash
cp -r $(cat backup_list.txt) ~/my_configs

cd ~/my_configs/
git add .
git commit -m "done"
git push origin main
