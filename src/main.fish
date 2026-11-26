#!/usr/bin/env fish

source ./src/js_regex.fish;
source ./src/table_utils.fish;
source ./src/var_registering.fish;

# Create the variable register
set -g var_register (mktemp);
touch $var_register;

set -l contents (cat program.shark);
set -l lines (string split ";" $contents);

for line in $lines
    set -l is_let_command (js_regex "$line" "let [a-zA-Z_]+ = .+");
    echo is_let_command;
end

rm $var_register;
