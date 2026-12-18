#!/usr/bin/env bash

RETRIES=60
SLEEP_BETWEEN_RETRIES=5
RETRY_COUNT=0

while [[ $RETRY_COUNT -lt $RETRIES ]]; do
  #PHASES=$(oc get pods -n andrew -o json | jq -r '.items[].status.phase' | sort -u) || PHASES=""
  READY=$(oc get pods -n andrew -o json | jq -r '.items[].status.containerStatuses[].ready' | sort -u)

  if [[ "$READY" == "true" ]]; then
    echo "All pods in andrew are Running."
    oc get pods -n andrew
    exit 0
  fi

  RETRY_COUNT=$((RETRY_COUNT + 1))
  echo "Not all pods Running yet (attempt $RETRY_COUNT/$RETRIES). Waiting ${SLEEP_BETWEEN_RETRIES}s"

  if [[ $RETRY_COUNT -eq $RETRIES ]]; then
    echo "Error: Timed out waiting for pods in andrew"
    oc get pods -n andrew|| true
    exit 1
  fi

  sleep "$SLEEP_BETWEEN_RETRIES"
done


#      RETRIES=60
#      SLEEP_BETWEEN_RETRIES=5
#      RETRY_COUNT=0
#
#      while [[ $RETRY_COUNT -lt $RETRIES ]]; do
#        PHASES=$(oc get pods -n $(params.application-namespace) -o json | jq -r '.items[].status.phase' | sort -u) || PHASES=""
#
#        if [[ "$PHASES" == "Running" ]]; then
#          echo "All pods in $(params.application-namespace) are Running."
#          oc get pods -n $(params.application-namespace)
#          exit 0
#        fi
#
#        RETRY_COUNT=$((RETRY_COUNT + 1))
#        echo "Not all pods Running yet (phases: ${PHASES//$'\n'/, } — attempt $RETRY_COUNT/$RETRIES). Waiting ${SLEEP_BETWEEN_RETRIES}s"
#
#        if [[ $RETRY_COUNT -eq $RETRIES ]]; then
#          echo "Error: Timed out waiting for pods in $(params.application-namespace)."
#          oc get pods -n $(params.application-namespace) || true
#          exit 1
#        fi
#
#        sleep "$SLEEP_BETWEEN_RETRIES"
#      done
