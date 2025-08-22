#!/bin/bash

# check arguments
if [ -z "$1" ] || [ -z "$2" ]; then
  echo "Error: missing arguments"
  echo "Usage: finder.sh <filesdir> <searchstr>"
  exit 1
fi

filesdir=$1
searchstr=$2

# check if directory exists
if [ ! -d "$filesdir" ]; then
  echo "Error: $filesdir is not a directory"
  exit 1
fi

# count number of files
numfiles=$(find "$filesdir" -type f | wc -l)

# count number of matching lines
numlines=$(grep -r "$searchstr" "$filesdir" | wc -l)

echo "The number of files are $numfiles and the number of matching lines are $numlines"
exit 0
