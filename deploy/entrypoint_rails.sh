#!/bin/sh -e

/usr/bin/envd > /rails/log/envd.log 2>&1 &

npm run build -- --sourcemap --watch > log/js.log 2>&1 &
npm run build:css -- --embed-sources --watch > log/css.log 2>&1 &

bin/rails s -b 0.0.0.0
