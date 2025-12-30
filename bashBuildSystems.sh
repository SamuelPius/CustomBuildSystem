#!/bin/bash

pname=$1
pdir="./${pname}"
tdir=/var/bash.bs/templates

if [ -z "$pname" ]; then
  usage
  exit 1
elif ! [ -d "$tdir" ]; then
  >&2 echo "Unable to find template dir: $tdir"
  exit 2
elif [ -d "$pdir" ]; then
  >&2 echo "Project dir already exits: $pdir"
  exit 3
fi
