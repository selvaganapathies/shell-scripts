#!/bin/bash

#####################################
# Author : Selvaganapathi
# Date: 01.06.2026
#
# Track the AWS resources
#
# Version : 1.0
####################################

# AWS S3
# AWS EC2
# AWS LAMBDA
# AWS IAM USERS


#AWS S3
echo "-----AWS S3 Bucket list saved successfully-----"
aws s3 ls > reports/s3_report.txt

#AWS EC2
echo "-----AWS EC2 Instances list saved successfully------"
aws ec2 describe-instances --query "Reservations[*].Instances[*].{Name:Tags[?Key=='Name'].Value | [0], ID:InstanceId, State:State.Name}" --output json > reports/ec2_report.txt


#AWS LAMBDA
echo "-----AWS LAMBDA list saved successfully------"
aws lambda list-functions > reports/lambda_report.txt

#AWS IAM USERS
echo "-----AWS IAM USERS list saved successfully------"
aws iam list-users > reports/IAM_report.txt
