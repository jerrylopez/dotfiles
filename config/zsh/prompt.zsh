# Older shells exported the hostname as the right prompt.
unset RPROMPT

PROMPT=$'\n'
prompt_arrow='->'
if [[ $TERM != linux && -z $PROMPT_NO_GLYPHS ]]
then
  PROMPT+=$'%F{#f2a272}\ue5fe%f '
  prompt_arrow=$' \U000f17a9'
fi

# Keep the first and last two components of deep paths.
PROMPT+=$'%F{#8b8d98}%(4~|%-1~/.../%2~|%~)%f\n'
PROMPT+="%F{#f2a272}${prompt_arrow}%f "
unset prompt_arrow

precmd() {
  title "zsh" "%m" "%55<...<%~"
}
