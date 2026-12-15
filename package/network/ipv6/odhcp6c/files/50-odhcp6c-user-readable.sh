#!/bin/sh

. /lib/functions.sh

group_exists odhcp6c || exit 0

for f in /etc/odhcp6c.user /etc/odhcp6c.user.d/*; do
	[ -f "$f" ] && chgrp odhcp6c "$f" && chmod g+r "$f"
done

exit 0
