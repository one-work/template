#!/bin/sh -e

RAILS_ENV=production bin/rails db:prepare
rm -f tmp/pids/server.pid
bin/rails s -e production -p 3000 --log-to-stdout
