#!/bin/bash
########################################################
#Author: Nagaraju Thota
#Date: 09-05-2026
#version:v1
#List the AWS resources
########################################################
#S3
#EC2
#Lambda
#IAM Users
#########################################################
set -ex

#list s3 buckets
echo "list the all s3 Buckets"
aws s3 ls

# list ec2 instances
echo "list the all ec2 instances ids & names"
aws ec2 describe-instances | jq -r '.Reservations[].Instances[] |
[.InstanceId, (.Tags[]? | select(.Key=="Name") | .Value)] | @tsv'

#list lambda functions
echo "list all the lambda functions"
aws lambda list-functions

#list i am users 
echo "list all the IAM users"
aws iam list-users | jq -r '.Users[] | [.UserName, .UserId] | @tsv'



#end message
echo "list the all resources successfully"
