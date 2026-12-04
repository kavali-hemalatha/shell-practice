#!/bin/bash

set -e # Exit immediately if a command exits with a non-zero status

trap 'echo "An error occurred in $LINENO, command: $BASH_COMMAND"' ERR

echo "Hello, World!"
echo "This script will exit if any command fails."
echo "Now, let's run a command that will fail."
# This command will fail because 'nonexistent_command' does not exist
nonexistent_command