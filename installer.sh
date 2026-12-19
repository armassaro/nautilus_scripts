#!/bin/bash

set -euo pipefail

make_files_dict() { 
    for _ in *
    do
        if [[ -d "$_" ]]
        then
            
        fi
    done
}

# O seguinte script é reservado para a cópia das pastas do repositório para a pasta reservada para scripts do Nautilus

# Se não for passado nenhum argumento ao script de instalação, mostra mensagem de ajuda
if (( "$#" == 0 ))
then
    msg="
    ################
    nautilus_scripts
    ################
    
    O nautilus_scripts é um repositório no Github que reserva um conjunto de vários scripts simples porém bastante úteis programados em linguagem Bash  destinados as mais variadas funções, como conversão local de documentos, renomeação em massa, funções de organização e outras funções, aproveitando a facilidade e rapidez que uma linguagem com baixa abstração e própria para scripting pode oferecer.
    
    Repositório mantido por: armassaro
    
    Link para o repositório: [AINDA VOU COLOCAR]
    
    Para rodar o script de cópia de arquivos, copie e cole o seguinte:
    ./installer.sh -i

    Uso:
        ./installer.sh [opção]

        -i      realiza a cópia de todos os arquivos do repositório para a pasta do usuário
        -iS     realiza a cópia dos arquivos selecionados no arquivo de preferências do usuário
        -e      exclui os arquivos do nautilus_scripts na pasta local do usuário
    "
    echo "$msg"
fi

# Parte para identificação dos parâmetros utilizados
if (( "$1" == "-i" ))
then
    for dir in *
    do
        if [[ -d "$dir" ]]
        then
            cp -r "$dir" "$HOME/.local/share/nautilus/scripts"
        fi
    done

elif (( "$1" == "-iS" ))
then
    source settings

    for dir in "${CATEGORIAS[@]}"
    do
        if [[ -d "$dir" ]]
        then
            cp -r "$dir" "$HOME/.local/share/nautilus/scripts"
        fi
    done
fi