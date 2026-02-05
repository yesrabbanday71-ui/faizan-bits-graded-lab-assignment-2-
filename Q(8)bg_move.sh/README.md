# mkdir test_dir
This command creates the directory whose files will be moved.
# echo "File one" > test_dir/file1.txt
# echo "File two" > test_dir/file2.txt
# echo "File three" > test_dir/file3.txt
These commands create sample files inside the directory.
# nano bgg_move.sh
creates file named bg_move.sh using nano text editor
# chmod +x bg_move.sh
This command grants execute permission to the script.
# ./bg_move.sh test_dir
Output:
Moved file2.txt with PID 178284
Moved file3.txt with PID 178286
Moved file.txt with PID 178288
All background jobs completed.




