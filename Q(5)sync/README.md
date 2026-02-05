Directory Setup
Two directories dirA and dirB were created manually with sample files to test directory comparison.
# mkdir dirA dirB
This command creates the two directories that will be compared.
# echo "This file exists only in A" > dirA/fileA.txt
# echo "This file exists only in B" > dirB/fileB.txt
These commands create files that exist in only one of the directories.
# echo "Same content" > dirA/common1.txt
# echo "Same content" > dirB/common1.tx
These files have the same name and identical content.
# echo "Content in A" > dirA/common2.txt
# echo "Content in B" > dirB/common2.txt
These files have the same name but different content.
# ./sync.sh
Output:
Only in dirA:
fileA.txt

Only in dirB:
fileB.txt

Common files content check:
common2.txt: Different


