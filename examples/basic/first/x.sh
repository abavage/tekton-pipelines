STATUS=$(oc get amr andrew -o json -n andrew | jq -r '.spec.desiredState, .status.state' | uniq)
      
      if [[ "$STATUS" != Established ]]; then
         echo Application Mirror Releationship is not in an Established State, exiting here.
         exit 1
      else
         echo Application Mirror Releationship is in an Established State.
      fi
