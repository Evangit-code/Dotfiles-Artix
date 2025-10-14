# =========================
# Configuración básica Zsh
# =========================

# Habilitar autocorrección
setopt correct

# Permitir cambiar de directorio directamente
setopt autocd

# Evitar duplicados en el historial
setopt hist_ignore_dups

# =========================
# Colores Nord
# =========================
autoload -Uz colors && colors

# =========================
# Prompt compacto Nord con !
# =========================
PROMPT='%F{cyan}[%n@%m]%f%F{blue}[%~]%f ! '

# =========================
# Alias útiles
# =========================
alias ll='ls -lah --color=auto'
alias la='ls -A --color=auto'

# =========================
# Autocompletado con TAB
# =========================
autoload -Uz compinit
compinit

# =========================
# Sugerencias de comandos
# =========================
# Instala zsh-autosuggestions antes:
# git clone https://github.com/zsh-users/zsh-autosuggestions ~/.zsh/zsh-autosuggestions
# Autosuggestions color por defecto
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=8'
source ~/.zsh/zsh-autosuggestions/zsh-autosuggestions.zsh

# =========================
# Funciones que describen lo que hiciste (ignoran flags y por argumento)
# =========================

# cp
cp() {
    command cp "$@" && {
        if [[ $# -ge 2 ]]; then
            dest="${!#}"
            for src in "${@:1:$#-1}"; do
                [[ "$src" != -* ]] && print -P "%F{green}Copiaste \"$src\" a \"$dest\"%f"
            done
        fi
    }
}

# mv
mv() {
    command mv "$@" && {
        if [[ $# -ge 2 ]]; then
            dest="${!#}"
            for src in "${@:1:$#-1}"; do
                [[ "$src" != -* ]] && print -P "%F{yellow}Moviste \"$src\" a \"$dest\"%f"
            done
        fi
    }
}

# rm
rm() {
    command rm "$@" && {
        for f in "$@"; do
            [[ "$f" != -* ]] && print -P "%F{red}Borraste: \"$f\"%f"
        done
    }
}

# mkdir
mkdir() {
    command mkdir "$@" && {
        for d in "$@"; do
            [[ "$d" != -* ]] && print -P "%F{cyan}Creaste directorio: \"$d\"%f"
        done
    }
}

# touch
touch() {
    command touch "$@" && {
        for f in "$@"; do
            [[ "$f" != -* ]] && print -P "%F{magenta}Creaste archivo: \"$f\"%f"
        done
    }
}

# =========================
# Historial
# =========================
HISTFILE=~/.zsh_history
HISTSIZE=5000
SAVEHIST=5000
setopt append_history

# =========================
# Recargar configuración
# =========================
alias reload='source ~/.zshrc'
clear
