#!/bin/bash

while IFS=',' read -r email username password; do
  if [[ "$email" == "email" ]]; then continue; fi  # Skip header

  echo "Creating: $email $username $password"
  ../bin/mmctl user create --local \
    --email "$email" \
    --username "$username" \
    --password "$password"

done < users.csv
