#!/bin/bash
# O seguinte script é reservado para a cópia das pastas do repositório para a pasta reservada para scripts do Nautilus

set -euo pipefail

source utils.sh

msg="O nautilus_scripts é um repositório no Github que reserva um conjunto de vários scripts simples porém bastante úteis programados em linguagem Bash  destinados as mais variadas funções, como conversão local de documentos, renomeação em massa, funções de organização e outras funções, aproveitando a facilidade e rapidez que uma linguagem com baixa abstração e própria para scripting pode oferecer.

Repositório mantido por: armassaro

Link para o repositório: https://github.com/armassaro/nautilus_scripts

${BOLD}Atenção! Wayland necessário para as funções de cópia para área de transferência.${RESET}

Para rodar o script de cópia de arquivos, copie e cole o seguinte:
./installer.sh -i

Uso:
    ./installer.sh [opção]

    -i      realiza a cópia de todos os arquivos do repositório para a pasta do usuário
    -iS     realiza a cópia dos arquivos selecionados no arquivo de preferências do usuário
    -e      exclui os arquivos do nautilus_scripts na pasta local do usuário
"


# Se não for passado nenhum argumento ao script de instalação, mostra mensagem de ajuda
if (( "$#" == 0 ))
then
    _print "$msg"
    exit 0
fi
case "${1:-}" in 
    -i)
        check_deps wl-copy
        destino="$HOME/.local/share/nautilus/scripts"
        mkdir -p "$destino"

        for dir in */
        do
            chmod +x *
            cp -r "$dir" "$destino/"
        done

        # O Nautilus só lista scripts com permissão de execução
        find "$destino" -type f -exec chmod +x {} +

        echo "-> Tudo certo! Todos os scripts foram copiados com sucesso!"
    ;;
    -iS)
        source settings

        destino="$HOME/.local/share/nautilus/scripts"
        mkdir -p "$destino"

        for dir in "${CATEGORIAS[@]}"
        do
            if [[ -d "$dir" ]]
            then
                cp -r "$dir" "$destino/"
            fi
        done

        find "$destino" -type f -exec chmod +x {} +

        echo "-> Tudo certo! Apenas os scripts selecionados em 'settings' foram copiados!"
    ;;
    *)
        echo "$msg"
    ;;
esac