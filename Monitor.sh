!#/bin/bash

#####################################################
#####################################################
# Author : Selvaganapathi
# Date : 29.05.2026
#
# Check the node health
#
# Version : 1.0
# ##################################################
# #################################################

set -x #debug mode
set -e #Exist when the script there is an error
set -o pipefail
#set -exo pipefail - shorthand

df -hTx tmpfs

free -h 

nproc
