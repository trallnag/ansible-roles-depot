#!/usr/bin/zsh

# ANSIBLE-01a26f58-b834-7c5f-b25b-62d7b7acbe0b

# Wrapper for compiling files.
compile() {
  for file in $@; do
    if [[ -s $file && ( ! -s $file.zwc || $file -nt $file.zwc) ]]; then
      zcompile $file
    fi
  done
}

compile ${XDG_CACHE_HOME:-$HOME/.cache}/zsh/zcompdump
