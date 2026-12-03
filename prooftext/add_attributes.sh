#!/bin/sh
# Put the attributes ATTRIBUTES (e.g. 'translation="direct"') on every
# ExtractText and ExtractText_partial command at the start of a line (after
# Time) of the files FILE...; changes the files in place, nothing with an
# empty ATTRIBUTES.  For the scripts that regenerate the examples with
# switches set (measure_all.sh, make_variant.sh), in a copy of the files.
#   usage: sh add_attributes.sh ATTRIBUTES FILE...
attrs=$1; shift
[ -n "$attrs" ] || exit 0
sed -i 's/^\(Time \)\{0,1\}ExtractText/\1#['"$attrs"'] ExtractText/' "$@"
