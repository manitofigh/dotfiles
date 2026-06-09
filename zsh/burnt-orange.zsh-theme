burnt_orange_prompt_path() {
  local display_path="${(%):-%~}"
  local parent="${display_path:h}"
  local current="${display_path:t}"

  if [[ "$display_path" == "/" ]]; then
    print -nr -- "%B%F{#dedbd4}/%f%b"
    return
  fi

  if [[ "$parent" != "." ]]; then
    if [[ "$parent" == "/" ]]; then
      print -nr -- "%F{#dedbd4}/%f"
    else
      print -nr -- "%F{#dedbd4}${parent//\%/%%}/%f"
    fi
  fi

  print -nr -- "%B%F{#dedbd4}${current//\%/%%}%f%b"
}

PROMPT=$'%F{179}%n%f%F{245}@%f%F{179}%m%f %(?.%F{70}✓%f.%F{203}×%f) $(burnt_orange_prompt_path)$(git_prompt_info)\n%B%F{202}>%f%b '

ZSH_THEME_GIT_PROMPT_PREFIX=" %F{214}("
ZSH_THEME_GIT_PROMPT_SUFFIX="%f"
ZSH_THEME_GIT_PROMPT_DIRTY="%F{214})%F{203}x"
ZSH_THEME_GIT_PROMPT_CLEAN="%F{214})"
