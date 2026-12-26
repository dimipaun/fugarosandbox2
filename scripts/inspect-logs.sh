#!/bin/sh
eval "tail -n 100 $1 | grep $2"
