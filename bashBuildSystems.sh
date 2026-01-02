#!/bin/bash

usage() {
  >&2 echo "Usage: $0 <project-name>"
  return 0
}

pname=$1
pdir="./${pname}"
tdir=/media/sf_ZC_Dev/bash.bs/templates
#tdir=/var/bash.bs/templates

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

cur="$PWD"
cd $tdir
echo "Please select a build system template:"
select x in *; do
  template="$x"
  break
done


cd $cur
cp -R ${tdir}/$template $pdir
cd $pdir
for x in *; do
  new=$(sed "s,PROJECT_NAME,$pname,g" <<< "$x")
  sed "s,PROJECT_NAME,$pname,g" "$x" < $x > $new
  if [ -e "$new" ]; then
    rm -f "$x"
  fi
done