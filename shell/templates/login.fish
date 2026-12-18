# ANSIBLE-01a26f54-4359-702c-9c0e-19859774fd28

# PATH.
set x "{{ base_dirs_fhs__opt_exe_dir_path }}" && contains $x $fish_user_paths && test -d $x && set -Ua fish_user_paths $x
set x /usr/local/sbin && contains $x $fish_user_paths && test -d $x && set -Ua fish_user_paths $x
set x /usr/local/bin && contains $x $fish_user_paths && test -d $x && set -Ua fish_user_paths $x
set x $HOME/bin && contains $x $fish_user_paths && test -d $x && set -Ua fish_user_paths $x
set x $HOME/.local/bin && contains $x $fish_user_paths && test -d $x && set -Ua fish_user_paths $x

# Less
# -F or --quit-if-one-screen
# -i or --ignore-case
# -M or --LONG-PROMPT
# -R or --RAW-CONTROL-CHARS
# -S or --chop-long-lines
# -W or --HILITE-UNREAD
# -z-4 or --window=-4
# -J or --status-column
# -x4 or --tabs=4
set -gx LESS "-F -i -M -R -S -W -z-4 -J -x4"

# Language.
if ! set -q LANG
  set -gx LANG en_US.UTF-8
end

# Editors.
set -gx EDITOR nano
set -gx VISUAL nano
set -gx PAGER less

# XDG base directories.
set -gx XDG_CACHE_HOME "{{ base_dirs_xdg__cache_dir_path }}"
set -gx XDG_CONFIG_HOME "{{ base_dirs_xdg__config_dir_path }}"
set -gx XDG_DATA_HOME "{{ base_dirs_xdg__data_dir_path }}"
set -gx XDG_EXE_HOME "{{ base_dirs_xdg__exe_dir_path }}"
set -gx XDG_STATE_HOME "{{ base_dirs_xdg__state_dir_path }}"

# This.
set -gx DOT_SHELL_BASH_LOGIN_SCRIPT_PATH "{{ shell__bash_login_script_path }}"
set -gx DOT_SHELL_FISH_LOGIN_SCRIPT_PATH "{{ shell__fish_login_script_path }}"
set -gx DOT_SHELL_ZSH_LOGIN_SCRIPT_PATH "{{ shell__zsh_login_script_path }}"

# Dircolors. And remove background color for directories. Why? When I navigate
# in WSL to mounted Windows drives, the background color for directories can be
# hard to read.
set -l raw (dircolors -b)
set -l colors (string match -r "LS_COLORS='([^']*)'" $raw)[2]
set -gx LS_COLORS "$colors:ow=01;34:"
