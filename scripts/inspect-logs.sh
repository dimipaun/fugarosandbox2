#!/bin/sh
# Dev convenience, trusted machine only: $1 and $2 are interpolated into the command line verbatim.
eval "tail -n 200 $1 | grep $2"
