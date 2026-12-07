#!/usr/bin/env bash
# Custom Nagios Disk Usage Plugin (Practical 08)
# Exit codes: 0=OK, 1=WARNING, 2=CRITICAL, 3=UNKNOWN

set -u

WARN=80
CRIT=90
MOUNT="/"

while getopts "w:c:p:h" opt; do
  case "$opt" in
    w) WARN="$OPTARG" ;;
    c) CRIT="$OPTARG" ;;
    p) MOUNT="$OPTARG" ;;
    h)
      echo "Usage: $0 [-w warn_pct] [-c crit_pct] [-p mount_path]"
      exit 3
      ;;
    *)
      echo "UNKNOWN: Invalid option"
      exit 3
      ;;
  esac
done

if ! [[ "$WARN" =~ ^[0-9]+$ && "$CRIT" =~ ^[0-9]+$ ]] || [ "$WARN" -ge "$CRIT" ]; then
  echo "UNKNOWN: Warning ($WARN) and Critical ($CRIT) must be integers with warn < crit"
  exit 3
fi

if [ ! -e "$MOUNT" ]; then
  echo "UNKNOWN: Mount path '$MOUNT' does not exist"
  exit 3
fi

USAGE=$(df -P "$MOUNT" | awk 'NR==2 {gsub("%", "", $5); print $5}')

if ! [[ "$USAGE" =~ ^[0-9]+$ ]]; then
  echo "UNKNOWN: Unable to parse disk usage for $MOUNT"
  exit 3
fi

PERFDATA="disk_usage=${USAGE}%;${WARN};${CRIT};0;100"

if [ "$USAGE" -ge "$CRIT" ]; then
  echo "CRITICAL: Disk usage on $MOUNT is ${USAGE}% (threshold: ${CRIT}%) | $PERFDATA"
  exit 2
elif [ "$USAGE" -ge "$WARN" ]; then
  echo "WARNING: Disk usage on $MOUNT is ${USAGE}% (threshold: ${WARN}%) | $PERFDATA"
  exit 1
else
  echo "OK: Disk usage on $MOUNT is ${USAGE}% | $PERFDATA"
  exit 0
fi
