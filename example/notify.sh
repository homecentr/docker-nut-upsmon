#!/usr/bin/env ash

case "$NOTIFYTYPE" in
    "NOCOMM")
      METRIC_VALUE="0" ;;
    "COMMBAD")
      METRIC_VALUE="0" ;;
    "COMMOK")
      METRIC_VALUE="1" ;;
esac

BODY="upsmon_status{ups=\"$UPSNAME\"} $METRIC_VALUE"

echo "$BODY" | gzip | curl -s -H 'Content-Encoding: gzip' --data-binary @- http://ups_metrics:9091/metrics/job/upsmon

echo "Metric updated: $BODY"
