#!/bin/bash
count=1
# while [ $count -le 10 ]
# do
#   echo "count is $count"
#   ((count++))
# done

while IFS= read -r line; do
  echo "$line"
done < 21-script.sh