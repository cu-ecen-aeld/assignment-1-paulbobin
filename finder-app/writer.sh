#!/bin/bash
# check ing for parameters

if [ -z "$1" ] || [ -z "$2" ]
then
  echo "Error: missing parameters"
  echo "How to Use: writer.sh  <writefile> <writestr>"
  exit 1
fi

writefile=$1
writestr=$2

mkdir -p "$(dirname "$writefile")"
echo "$writestr" > "$writefile"

# check if file was created
if [ $? -ne 0 ]
then
  echo "Error: could not create file $writefile"
  exit 1
fi
