#!/usr/bin/env ash

cp -R /etc/nut-template/* /etc/nut
cp -f $UPSMON_CONF_PATH /etc/nut/upsmon.conf

if [ "$NOTIFY_INIT_CMD" != "" ]; then
  eval "$NOTIFY_INIT_CMD"
fi

/usr/sbin/upsmon -F "$@"