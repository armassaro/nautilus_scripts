# Changelog

Todas as mudanças relevantes deste projeto são documentadas neste arquivo.

O formato segue o [Keep a Changelog](https://keepachangelog.com/pt-BR/1.1.0/).

## [Não lançado]

### Adicionado
- Script **Organizar arquivos por extensão** (`Organização/`), que separa os arquivos selecionados em pastas por tipo:
  - Imagens: `jpg jpeg png bmp gif webp tif tiff svg heic heif ico raw cr2 nef`
  - Documentos: `odt docx doc pdf rtf txt md odp pptx ppt key`
  - Planilhas: `xlsx xls ods csv tsv`
  - Músicas: `mp3 flac wav ogg oga opus m4a aac wma aiff`
- A comparação de extensões não diferencia maiúsculas de minúsculas (ex.: `FOTO.JPG`).
- Pastas de destino só são criadas e usadas quando há ao menos um arquivo da categoria.
- Arquivo `CHANGELOG.md`.
- Script **Excluir imagens duplicadas** (`Organização/`), que detecta imagens duplicadas entre os arquivos selecionados e exclui as repetidas:
  - A detecção usa o hash MD5 (`md5sum`) de cada imagem, guardado em um array associativo para checagem rápida de repetições.
  - Extensões consideradas: `jpg jpeg png bmp gif webp tif tiff svg heic heif ico raw cr2 nef`, sem diferenciar maiúsculas de minúsculas.
  - Ao final, exibe uma notificação (`notify-send`) com a quantidade de imagens excluídas.
- Script de organização: nova categoria **Desconhecidos**, que recebe os arquivos com extensões não reconhecidas.
- `installer.sh`: mensagens de conclusão ao final das opções `-i` e `-iS`.

### Alterado
- `installer.sh`: o tratamento de opções passou de `if/elif` para `case`, com a mensagem de ajuda como caso padrão.
- `installer.sh`: a mensagem de ajuda foi movida para a variável `msg`, definida antes da verificação de argumentos.
- `README.md`: a tabela de recursos agora marca **Contagem de arquivos** como *Feito* e **Organizar arquivos por extensão** como *Fazendo*.
- `README.md`: o recurso **Excluir imagens duplicadas** passou de *Fazendo* para *Feito*.
- `installer.sh`: as opções `-i` e `-iS` agora criam a pasta de destino se ela não existir, copiam as pastas para dentro dela e aplicam permissão de execução aos scripts copiados.

- `utils.sh`: as mensagens de `check_deps` agora começam com `->`.

### Corrigido
- Script de organização: `mkdir` passou a usar `-p`, evitando falha quando a pasta de destino já existe.
- `utils.sh`: `check_deps` não imprime mais o caminho dos comandos encontrados (`command -v` redirecionado para `/dev/null`).
- `installer.sh`: o teste de opções usava aritmética `(( ))` com texto, o que causava "variável não associada" com `set -u`. Passou a usar comparação de texto.
- Script de organização: a categoria de músicas reutilizava as extensões de documentos e nunca recebia arquivos.
- Script de organização: os arrays guardavam a extensão em vez do nome do arquivo.
- Script de organização: o teste de quantidade usava `${!array[@]}` (índices) em vez de `${#array[@]}`, o que impedia a movimentação.
- `installer.sh`: o padrão `[[ -d ]] && cp` podia encerrar o script com erro sob `set -e`, e a cópia podia falhar quando a pasta de destino não existia, deixando os arquivos sem serem copiados.

## [0.2.0] - 2026-12-19

### Adicionado
- Início da configuração por arquivo (`settings`) para escolher categorias e scripts a incluir na instalação.
- Opção `-iS` no `installer.sh`, que copia apenas as categorias listadas em `settings`.

## [0.1.1] - 2026-12-18

### Adicionado
- `installer.sh`, que copia as pastas do repositório para `~/.local/share/nautilus/scripts` (opção `-i`).
- Script **Contagem de arquivos** (`Organização/`), que conta os arquivos e pastas selecionados.

## [0.1.0] - 2026-11-30

### Adicionado
- Primeiro commit do repositório.
- `README.md` com a lista de recursos planejados para o conjunto de scripts.
