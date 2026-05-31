#!/bin/bash

#########################################
#########################################
# Author : Selvaganapathi
# Date : 30.05.2025
#
# This script going to get the nodes health status
#
# Version : 1.0
# #######################################
# #######################################

set -e # error exist
set -o pipefail

SSH_KEY="/home/ec2-user/shell-scripts/id_rsa"
REMOTE_USER="root"
REMOTE_HOST="192.168.0.28"
OUTPUT_FILE="/home/ec2-user/jenkins_server_health.log"
DATE=$(date '+%Y-%m-%d %H:%M:%S')

echo "===== Health Check Report : $DATE ====="


ssh -i "$SSH_KEY" -o StrictHostKeyChecking=no "$REMOTE_USER@$REMOTE_HOST" 'bash -s' << 'EOF' | tee -a "$OUTPUT_FILE"

echo ""
echo "-----Memory Utilization-----"
free -h

echo ""
echo "-----Disk Utilization-----"
df -hTx tmpfs

echo ""
echo "-----Processor count-----"
nproc

echo ""
echo "-----Uptime of the server-----"
uptime 

echo ""
echo "-----Process Information-----"
ps -aux

echo ""
echo "-----Remote server health check is done, File saved to $OUTPUT_FILE-----"
EOF

#Send these commands to the remote server via SSH, execute them there, and bring the output back to my terminal and save it to a file.
