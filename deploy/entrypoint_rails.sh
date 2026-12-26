#!/bin/sh -e

RAILS_ENV=production bin/rails db:prepare
rm -f tmp/pids/server.pid
bin/rails s -e production -p 3000 --log-to-stdout > /rails/log/production.log &
opencode serve --hostname 0.0.0.0 > /rails/log/opencode.log &

exec /usr/bin/envd
