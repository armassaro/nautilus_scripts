#!/bin/bash

NAUTILUS_SCRIPTS_HEADER="################
nautilus_scripts
################"
CYAN=$'\e[36m'
RESET=$'\e[0m'
BOLD=$'\e[1m'

check_deps() {
    deps=()

    # Verifica as dependências passadas por argumento
    for cmd in "$@"
    do
        command -v "$cmd" > /dev/null || deps+=("$cmd")
    done

    if [[ "${#deps[@]}" == 0 ]]
    then
        _print "-> Tudo em dia! Todas as dependências foram identificadas!"
    else
        _print "-> As seguintes dependências não foram encontradas: ${deps[*]}. Para instalá-las, rode:
        
        sudo dnf install ${deps[*]}"
    fi
}

_print() { 
echo "
${CYAN}${NAUTILUS_SCRIPTS_HEADER}${RESET}

$1
"
}