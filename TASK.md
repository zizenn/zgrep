# Task Sheet: zgrep — Multi-Threaded Regex & Substring File Searcher
Build a command-line file search tool in C (similar to ripgrep or grep -rn) that recursively searches directories using a thread pool and prints coloured matches with line numbers.

## Expected Behaviour

    CLI invocation: zgrep [options] <pattern> [path] (defaults to current directory . if [path] is omitted).

    Required flags:

        -i: Case-insensitive matching.

        -n: Prefix each matching line with <filepath>:<line_number>:.

        -v: Invert match (print lines that do not match).

        -c: Print only the count of matching lines per file instead of the lines themselves.

        -j <num>: Number of worker threads to spawn (defaults to available CPU cores).

    Directory traversal: Recursively walk directories while skipping hidden files/directories (starting with .) and binary files (files containing a NUL byte \0 in the first 512 bytes).

    Output: Highlight the matched substring on each line using ANSI escape codes when stdout is a TTY, and disable colour automatically when output is piped to a file or another command.

## Constraints

    Language & standard: C11 (-std=c11 -Wall -Wextra -pedantic).

    Libraries: Only the C standard library and POSIX APIs (<pthread.h>, <dirent.h>, <sys/stat.h>, <regex.h>, <unistd.h>). No external libraries.

    Thread safety: Output lines from different worker threads must never interleave mid-line on stdout.

    Memory discipline: Must pass valgrind --leak-check=full or AddressSanitizer (-fsanitize=address,undefined) with zero leaks and zero undefined behaviour, including when searching empty files, huge lines (> 64 KB), or unreadable directories.

    No fixed line-length limit: Do not assume lines fit inside a static char buf[1024]; handle arbitrarily long lines cleanly
