# nautilus_scripts
O `nautilus_scripts` é um repositório que possui um conjunto de scripts úteis para utilização em variadas ocasiões, indo desde ações específicas como a conversão de tipos entre arquivos, como também a execução de ações em lote de forma facilitada, local, sem limites, gratuita e automatizada.
O repositório `nautilus_scripts` traz scripts escritos apenas em linguagem Bash, a fim de extrair o melhor potencial nas ações automatizadas, mesmo em máquinas com menos poder computacional. 

## Recursos
Os recursos esperados para o conjunto de scripts são listados abaixo: 

| Recurso | Descrição | Implementação |
| --- | --- | --- |
| **(Conversão)** Conversão de imagens | Conversão de várias imagens em lote de diferentes formatos para um único formato de saída | A fazer | 
| **(Conversão)** Slides para .pdf | Conversão de um ou mais arquivos de slides para .pdf | A fazer |
| **(Conversão)** Vídeo para áudio | Conversão de um ou mais vídeos para o formato escolhido pelo usuário (.mp3, .aac) | A fazer | 
| **(Conversão)** Arquivos de texto para .pdf | Conversão de um ou mais arquivos de texto como .odt, .docx e .doc para .pdf | A fazer |
| **(Conversão)** Arquivos Markdown para .pdf | Conversão de arquivos Markdown para .pdf | A fazer |
| **(Conversão)** Converter .pdf para imagens | Converte todas as páginas presentes em um ou mais documentos .pdf para arquivos de imagens | A fazer |
| **(Vídeo)** Diminuir qualidade do vídeo | Diminuição intencional da qualidade do vídeo, para diminuir o espaço que um ou mais vídeos ocupam | A fazer |
| **(Vídeo)** Extrair faixa de áudio | Extração da faixa de áudio de um arquivo de vídeo, sem exclui-lo | A fazer |
| **(Vídeo)** Cortar um trecho do vídeo | Cortar o trecho de um vídeo de forma rápida, com a possibilidade de preservar ou não o arquivo | A fazer |
| **(Vídeo)** Normalizar volume de áudio | Normaliza o volume de áudio de um ou mais vídeos selecionados, fazendo com que o volume do áudio fique estável | A fazer |
| **(Imagens)** Redimensionar imagens | Redimensiona uma ou mais imagens selecionadas para as dimensões que o usuário der | A fazer |
| **(Imagens)** Comprimir imagens | Comprime uma ou mais imagens selecionadas para economizar memória | A fazer |
| **(Imagens)** Juntar imagens para .pdf | Compila uma ou mais imagens selecionadas para um único documento .pdf resultante | A fazer |
| **(Imagens)** Reconhecer texto | Utiliza de OCR para fazer o reconhecimento textual de uma ou mais imagens e envia para um arquivo .txt | A fazer |
| **(Imagens)** Reconhecer texto e compilar para .pdf | Utiliza de OCR para fazer o reconhecimento textual de uma ou mais imagens e envia para um arquivo .pdf contendo todas as imagens selecionadas | A fazer |
| **(PDF)** Juntar vários .pdf para um só | Compila um ou mais documentos .pdf para um único documento .pdf resultante | A fazer |
| **(PDF)** Extrair imagens de documentos .pdf | Extrai todas as imagens em um ou mais documentos .pdf e coloca numa pasta | A fazer |
| **(PDF)** Reconhecer texto de documentos .pdf | Utiliza de uma ferramenta de OCR para reconhecer o texto presente nos documentos .pdf e retorna os documentos com texto pesquisável | A fazer |
| **(Organização)** Contagem de arquivos | Conta os arquivos e pastas selecionados | Feito |
| **(Organização)** Organizar arquivos por extensão | Examina os arquivos selecionados e os separa por pastas conforme a extensão dos mesmos | Fazendo |
| **(Organização)** Move para uma pasta arquivos específicos usando RegEx | Move para uma nova pasta todos os arquivos com base numa expressão RegEx | A fazer |
| **(Organização)** Criar atalho symlink | Cria atalhos symlink de um ou mais arquivos para um diretório da escolha do usuário | A fazer |
| **(Organização)** Excluir imagens duplicadas | Detecta imagens duplicadas a partir de hash e as exclui, produzindo um arquivo de log para indicar quais arquivos foram excluídos e quem eram os originais | A fazer |
| **(Utilidades)** Calcular e copiar hash MD5 | Calcula e copia a hash MD5 de um documento | A fazer |
| **(Utilidades)** Calcular e copiar hash SHA256 | Calcula e copia a hash SHA256 de um documento | A fazer |
| **(Utilidades)** Calcular hashes MD5 | Calcula as hashes MD5 de um ou mais documentos e exporta em formato .json | A fazer |
| **(Utilidades)** Calcular hashes SHA256 | Calcula as hashes SHA256 de um ou mais documentos e exporta em formato .json | A fazer |
| **(Utilidades)** Calcular hashes MD5 e SHA256 | Calcula as hashes MD5 e SHA256 de um ou mais documentos e exporta em formato .json | A fazer |
| **(Utilidades)** Copiar caminho absoluto de um arquivo | Copia para a área de transferência o caminho absoluto até um arquivo | A fazer |

## Possíveis melhorias na infraestrutura do projeto
Ainda, pretendo realizar as seguintes melhorias na infraestrutura do projeto: 
- Processamento em paralelo de vários arquivos com xargs -P ou parallel, respeitando o número de núcleos
- Biblioteca compartilhada (lib/common.sh) com funções de notificação, checagem de dependência, tratamento de nomes com espaços e logs, que todos os scripts importam
Por se tratarem de recursos mais avançados, possivelmente eles serão implementados posteriormente. 