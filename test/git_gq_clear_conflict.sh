#!/bin/bash

echo "* Test git gq clear-conflict"
echo "---------------------------------------"
echo

GIT_GQ="$1"

source util.sh

SRCDIR="tmp_git_gq_add_2"
TMPDIR="tmp_git_gq_clear_conflict"

cp -a $SRCDIR $TMPDIR

cd $TMPDIR || exit 1

echo
echo "\$ git gq applied"
$GIT_GQ applied | filter_linestart_hash
echo
echo "\$ git gq unapplied"
$GIT_GQ unapplied | filter_linestart_hash

echo
echo "# Insert at line 1 of README.txt"
sed -i "1iThis is a new first line" "README.txt"
echo "\$ git gq new README-insert-line-1"
$GIT_GQ new README-insert-line-1 | filter_squarebracket_hash

echo
echo "# Append line to README.txt"
echo "This is a new last line" >> "README.txt"
echo "\$ git gq new README-append-last-line"
$GIT_GQ new README-append-last-line | filter_squarebracket_hash

echo
echo "Content of README.txt now:"
echo "----------"
cat README.txt
echo "----------"

echo
echo "\$ git gq pop"
$GIT_GQ pop | filter_git_head_hash

echo
echo "\$ git gq pop"
$GIT_GQ pop | filter_git_head_hash

echo
echo "\$ git gq applied"
$GIT_GQ applied | filter_linestart_hash
echo
echo "\$ git gq unapplied"
$GIT_GQ unapplied | filter_linestart_hash

echo
echo "# Invert order of patches"
SF=".gqpatches/default/series"
tac "$SF" > "$SF.new" && rm -f "$SF" && mv "$SF.new" "$SF"

echo
echo "\$ git gq applied"
$GIT_GQ applied | filter_linestart_hash
echo
echo "\$ git gq unapplied"
$GIT_GQ unapplied | filter_linestart_hash

echo
echo "At the next 'push' we expect a conflict."
echo "\$ git gq push"
$GIT_GQ push 2>&1 | filter_git_head_hash

echo
echo "---------------------------------------------"
echo "Resolve the conflict outside of git-gq:"
echo "# Take change from reject file and apply to file README.txt."
grep '^+' README.txt.rej | sed -e 's/^.//' >> README.txt
rm README.txt.rej

echo
echo "\$ git add README.txt"
git add README.txt

echo
echo "\$ git am --continue"
git am --continue

echo
echo "---------------------------------------------"
echo "Test if 'git gq new' fails due to an unresolved conflict."

echo
echo "More changes" >> README.txt
echo "\$git gq new more-changes"
$GIT_GQ new more-changes 2>&1 | filter_squarebracket_hash

echo
echo "---------------------------------------------"
echo "Now run 'clear-conflict' command."
echo "\$git gq clear-conflict"
$GIT_GQ clear-conflict 2>&1 

echo
echo "Try 'git gq new' again."
echo "\$git gq new more-changes"
$GIT_GQ new more-changes 2>&1 | filter_squarebracket_hash

exit 0
