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

### Alterado
- `installer.sh`: o tratamento de opções passou de `if/elif` para `case`, com a mensagem de ajuda como caso padrão.
- `installer.sh`: a mensagem de ajuda foi movida para a variável `msg`, definida antes da verificação de argumentos.
- `README.md`: a tabela de recursos agora marca **Contagem de arquivos** como *Feito* e **Organizar arquivos por extensão** como *Fazendo*.

### Corrigido
- `installer.sh`: o teste de opções usava aritmética `(( ))` com texto, o que causava "variável não associada" com `set -u`. Passou a usar comparação de texto.
- Script de organização: a categoria de músicas reutilizava as extensões de documentos e nunca recebia arquivos.
- Script de organização: os arrays guardavam a extensão em vez do nome do arquivo.
- Script de organização: o teste de quantidade usava `${!array[@]}` (índices) em vez de `${#array[@]}`, o que impedia a movimentação.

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
