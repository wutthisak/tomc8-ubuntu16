#!/bin/bash

mkdir -p /opt/tomcat/webapps

# ลบ symlink เก่า
rm -rf /opt/tomcat/webapps/*

# map ทุก folder ใน /opt/apps เป็น context path
for d in /opt/apps/*; do
  if [ -d "$d" ]; then
    name=$(basename "$d")
    ln -s "$d" "/opt/tomcat/webapps/$name"
  fi
done

exec /opt/tomcat/bin/catalina.sh run
