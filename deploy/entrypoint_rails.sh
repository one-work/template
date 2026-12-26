#!/bin/sh -e

/usr/bin/envd > /rails/log/envd.log 2>&1 &

RAILS_ENV=production bin/rails db:prepare
bin/rails s -e production -p 3000 > /rails/log/production.log 2>&1 &

opencode serve --hostname 0.0.0.0 --print-logs > /rails/log/opencode.log 2>&1 &
