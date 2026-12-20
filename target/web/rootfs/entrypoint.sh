#!/bin/sh
set -e

# Preserve an externally provided APP_SECRET; otherwise generate 256 bits of CSPRNG entropy.
if [ -z "${APP_SECRET}" ]; then
	APP_SECRET="$(head -c 32 /dev/urandom | od -An -tx1 | tr -d ' \n')"
	export APP_SECRET
fi

[ "$#" -gt 0 ] && exec "$@"

if [ -r /.banner.sh ]; then
	/.banner.sh
fi

if [ "${SKIP_INIT}" != "true" ]; then
	/usr/local/lib/init.sh
fi

exec frankenphp run --config /etc/frankenphp/Caddyfile --adapter caddyfile
