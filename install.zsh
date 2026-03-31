#!/usr/bin/env zsh

rm -f ~/.zshrc
cat > ~/.zshrc << 'EOF'
autoload -Uz colors && colors
setopt prompt_subst PROMPT_SUBST
PS1='%F{196}┌─[%F{202}%n%F{226}@%F{046}%m%F{033}]%F{093}[%F{196}%~%F{093}]
%F{196}└─%F{046}$%f '
precmd() {
  local cols=${COLUMNS:-80}
  local colors=(196 202 226 46 33 93 201)
  local line=""
  for i in {1..$cols}; do
    line+="%F{${colors[$((($i % 7) + 1))]}}▄"
  done
  echo -ne "\r${line}%f\n"
}
LS_COLORS="di=1;33:ex=1;32:fi=36:ln=35:pi=31:so=34:bd=33:cd=33:or=31:mi=31"
export LS_COLORS
export CLICOLOR=1
export TERM=xterm-256color
alias ls="ls --color=auto"
alias grep="grep --color=auto"
alias less="less -R"
zstyle ':completion:*' list-colors ${(s.:.)LS_COLORS}
HISTORY_RAINBOW() {
  fc -l 1 | while read line; do
    echo -e "\033[38;5;$((RANDOM % 206 + 50))m$line\033[0m"
  done
}
alias hist="HISTORY_RAINBOW"
rainbow() {
  local str="${*:-🌈 RAINBOW MODE 🌈}"
  for (( i=1; i<=${#str}; i++ )); do
    printf "\033[38;5;$((RANDOM % 206 + 50))m%s" "${str[$i]}"
  done
  printf "\033[0m\n"
}
alias r="rainbow"
bindkey '^[[A' up-line-or-search
bindkey '^[[B' down-line-or-search
setopt HIST_IGNORE_DUPS
HISTSIZE=10000
SAVEHIST=10000
clear
for i in {0..15}; do
  for j in {0..15}; do
    printf "\033[48;5;%dm  " $((i*16+j))
  done
  printf "\033[0m\n"
done
printf "\n"
for i in {0..255}; do
  printf "\033[38;5;${i}m█"
  if (( (i+1) % 32 == 0 )); then
    printf "\033[0m\n"
  fi
done
printf "\033[0m\n\n"
RPROMPT='%F{196}➤%F{202}➤%F{226}➤%F{046}➤%F{033}➤%F{093}➤%F{201}➤%f'
rainbow_prompt() {
  local colors=(196 202 226 46 33 93 201)
  local rand1=$((RANDOM % 7 + 1))
  local rand2=$((RANDOM % 7 + 1))
  local rand3=$((RANDOM % 7 + 1))
  local rand4=$((RANDOM % 7 + 1))
  PS1="%F{${colors[$rand1]}}┌─[%F{${colors[$rand2]}}%n%F{${colors[$rand3]}}@%F{${colors[$rand4]}}%m%F{${colors[$rand1]}}]%F{${colors[$rand2]}}[%F{${colors[$rand3]}}%~%F{${colors[$rand2]}}]
%F{${colors[$rand1]}}└─%F{${colors[$rand4]}}$%f "
}
rainbow_prompt
add-zsh-hook precmd() { rainbow_prompt; }
autoload -Uz add-zsh-hook
add-zsh-hook precmd rainbow_prompt
for i in {1..3}; do
  for j in {1..80}; do
    printf "\033[38;5;$((RANDOM % 256))m█"
  done
  printf "\033[0m\n"
done
echo ""
rainbow "Welcome to Rainbow ZSH"
EOF
source ~/.zshrc
