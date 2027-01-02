#!/bin/sh -e

/usr/bin/envd > /rails/log/envd.log 2>&1 &

#npm run build -- --sourcemap --watch &
#npm run build:css -- --embed-sources --watch &

bin/rails -b 0.0.0.0
