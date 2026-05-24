#!/bin/bash
# Called by webhook, which is called by gitea when a new commit is pushed to main
#
# Pull the latest code from the repository
cd /opt/taskpony/
git pull
systemctl restart taskpony

#
