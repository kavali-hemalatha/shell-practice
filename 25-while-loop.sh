#!/bin/bash
count=1
# while [ $count -le 10 ]
# do
#   echo "count is $count"
#   ((count++))
# done

while IFS= read -r line; do
  echo "$line"
done < 22-script-1.sh