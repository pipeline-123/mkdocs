#!/usr/bin/env bash

FILE="email.txt"

if [ ! -f "$FILE" ]; then
  echo "Error: $FILE not found!"
  exit 1
fi

echo ""
echo "###########################################"
echo "#  HERE ARE ATTACHED TEAM MEMBERS EMAILS  #"
echo "###########################################"
sleep 1

count=1

while IFS=',' read -r name email
do
  echo "$count) $name : $email"
  ((count++))
  sleep 3   # <-- sleep 3 seconds between each email
done < "$FILE"

sleep 1

echo ""
echo "##################"
echo "#   END OF FILE  #"
echo "##################"
