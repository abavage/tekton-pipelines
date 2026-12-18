#!/bin/bash

RETRIES=300
SLEEP_BETWEEN_RETRIES=1
RETRY_COUNT=0

while [[ $RETRY_COUNT -lt $RETRIES ]]; do
  #RUNNING_SNAPSHOTS=$(oc get snapshot -o json  | jq -r '.items[].status.state'  | uniq)
  #RUNNING_BACKUP=$(oc get backup -o json | jq -r '.items[].status.state'  | uniq)
  SNAPS_BACKUPS=$(oc get backup,snapshot -o json -n andrew | jq -r '.items[].status.state' | uniq) 

  #if [[ "$RUNNING_SNAPSHOTS" != "Completed" || "$RUNNING_BACKUP" != "Completed" ]]; then
  if [[ "$SNAPS_BACKUPS" != "Completed" ]]; then
    RETRY_COUNT=$((RETRY_COUNT + 1))
    echo "Waiting for the current snapshot and backup to complete (Attempt $RETRY_COUNT/$RETRIES). Waiting $SLEEP_BETWEEN_RETRIES seconds"

  # Check hit the maximum number of retries
    if [[ $RETRY_COUNT -eq $RETRIES ]]; then
      echo "Error: Maximum retries ($RETRIES) reached. Exiting."
      exit 1
    fi

    sleep "$SLEEP_BETWEEN_RETRIES"
  else
    echo "Current snapshot and backup have completed."
    break
  fi
done
