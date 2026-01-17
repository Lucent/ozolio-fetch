#!/bin/bash

TARGET_MINUTE=${1:-0}
NOW=$(date +%s)
CURRENT_MINUTE=$(date +%M)
CURRENT_HOUR=$(date +%H)
if (( CURRENT_MINUTE < TARGET_MINUTE )); then
  # Same hour
  NEXT_TRIGGER=$(date -d "$CURRENT_HOUR:$TARGET_MINUTE" +%s)
else
  # Next hour
  NEXT_HOUR=$(( (NOW / 3600 + 1) * 3600 ))
  NEXT_TRIGGER=$(( NEXT_HOUR + TARGET_MINUTE * 60 ))
fi

SLEEP_SECONDS=$(( NEXT_TRIGGER - NOW ))

echo "Sleeping for $SLEEP_SECONDS seconds until next :$TARGET_MINUTE..."
sleep $SLEEP_SECONDS

# Launch both in background (or screen, if preferred)
screen -dmS wall ./record_now.sh WALL
screen -dmS people ./record_now.sh PEOPLE
