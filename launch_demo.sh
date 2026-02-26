#!/bin/sh

./zappy_server -p 1234 -x 10 -y 10 -n team1 team2 -c 5 -f 100 &
sleep 1
./zappy_gui -h 127.0.0.1 -p 1234 &
sleep 1
./zappy_ai -p 1234 -n team1 &
./zappy_ai -p 1234 -n team2
