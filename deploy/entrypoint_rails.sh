#!/bin/sh -e

/usr/bin/envd > /rails/log/envd.log 2>&1 &

bin/rails s -e production --log-to-stdout
