#!/bin/bash

# O seguinte script é reservado para a cópia das pastas do repositório para a pasta reservada para scripts do Nautilus

# Se não for passado nenhum argumento ao script de instalação, mostra mensagem de ajuda
if (( "$#" == 0 ))
then
    msg="################\n
    nautilus_scripts\n
    ################\n
    \n
    O nautilus_scripts é um repositório no Github que reserva um conjunto de vários scripts simples porém bastante úteis programados em linguagem Bash 
    e destinados as mais variadas funções, como conversão local de documentos, renomeação em massa, funções de organização e outras funções, aproveitando
    da facilidade e rapidez que uma linguagem com baixa abstração e própria para scripting pode oferecer.\n
    \n
    Repositório mantido por: armassaro\n
    \n
    Link para o repositório: [AINDA VOU COLOCAR]\n
    \n
    Para rodar o script de cópia de arquivos, copie e cole o seguinte:\n
    ./installer.sh -i\n"
    printf "%s" "$msg"
fi

for dir in *
do
    if [[ -d "$dir" ]]
    then
        cp -r "$dir" "$HOME/.local/share/nautilus/scripts"
    fi
done