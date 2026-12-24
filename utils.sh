#!/bin/bash

NAUTILUS_SCRIPTS_HEADER="################
nautilus_scripts
################"
CYAN=$'\e[36m'
RESET=$'\e[0m'
BOLD=$'\e[1m'

check_deps() {
    PACKAGE_MANAGER=$(get_std_package_manager)
    deps=()

    # Verifica as dependências listadas
    while read -r line
    do  
        # Serve pra pular os comentários, mas é meio frágil
        if [[ "${line:0:1}" == "#" ]]
        then
            continue
        fi

        IFS="|" read -r cmd dnf_pkg apt_pkg pacman_pkg zypper_pkg <<< "$line"

        case "$PACKAGE_MANAGER" in
            dnf)
                command -v "$cmd" > /dev/null || deps+=("$dnf_pkg")
            ;;
            apt)
                command -v "$cmd" > /dev/null || deps+=("$apt_pkg")
            ;;
            pacman)
                command -v "$cmd" > /dev/null || deps+=("$pacman_pkg")
            ;;
            zypper)
                command -v "$cmd" > /dev/null || deps+=("$zypper_pkg")
            ;;
            *)
                echo "Gerenciador de pacotes não encontrado!"
                exit 1
            ;;
        esac
    done < "dependencies"

    if [[ "${#deps[@]}" == 0 ]]
    then
        _print "-> Tudo em dia! Todas as dependências foram identificadas!"
    else
        _print "-> As seguintes dependências não foram encontradas: ${deps[*]}. Para instalá-las, rode:
        
        sudo $PACKAGE_MANAGER install ${deps[*]}"
    fi
}

get_std_package_manager() { 
    PACKAGE_MANAGER=$(command -v dnf apt pacman zypper)
    PACKAGE_MANAGER="${PACKAGE_MANAGER:9}"

    printf "%s" "$PACKAGE_MANAGER"
}

_print() { 
echo "
${CYAN}${NAUTILUS_SCRIPTS_HEADER}${RESET}

$1
"
}