# Modelo Lite do TranslateGL para Android: guardado aqui em 12 partes

Este ramo (`claude/lite-model-parts`) guarda o arquivo do tradutor com IA "Lite" que o app Android baixa nos
celulares com menos memória. O GitHub não aceita arquivos acima de 100 MB dentro do código, então o arquivo de
1,1 GB está dividido em 12 partes de até 90 MB. Juntas, elas formam exatamente o arquivo original.

| Arquivo final | Tamanho | SHA-256 |
|---|---|---|
| `Index-Translate-2B.IQ4_XS-e4-imat.gguf` | 1.097.366.208 bytes | `5b2464fd5cf64bccc2063917cfe5ca328c2232f4732fa5c5db511db02e4af89e` |

O app já está programado para baixar o modelo deste endereço:

```
https://github.com/CartoonCoderVT/TranslateGL-downloads/releases/download/models-lite-1/Index-Translate-2B.IQ4_XS-e4-imat.gguf
```

Esse link só passa a funcionar depois do passo 3 abaixo. Faça os passos no seu PC; levam uns 15 minutos, quase
tudo esperando download e upload.

## 1. Baixar as partes para o PC

Escolha um dos dois jeitos.

- **Pelo navegador:** abra `https://github.com/CartoonCoderVT/TranslateGL-downloads/tree/claude/lite-model-parts`,
  clique em **Code → Download ZIP** e descompacte o ZIP. As partes ficam na pasta `lite-model`.
- **Com o Git** (no Git Bash ou no PowerShell):

  ```
  git clone --depth 1 --branch claude/lite-model-parts https://github.com/CartoonCoderVT/TranslateGL-downloads TranslateGL-lite
  ```

## 2. Juntar as partes

Na pasta `lite-model`, dê dois cliques em **`juntar.bat`**. Ele cria o arquivo
`Index-Translate-2B.IQ4_XS-e4-imat.gguf` e confere o SHA-256. Tem de aparecer **"OK: arquivo correto"**.

No Git Bash, WSL ou Linux, o equivalente é `sh juntar.sh`.

Guarde uma cópia desse arquivo fora do PC também (HD externo ou nuvem): é o seu backup.

## 3. Publicar a Release (no navegador, conectado à sua conta do GitHub)

1. Abra `https://github.com/CartoonCoderVT/TranslateGL-downloads/releases/new`.
2. **Choose a tag:** digite `models-lite-1` e clique em **Create new tag: models-lite-1 on publish**. O alvo
   (**Target**) é `main`.
3. **Release title:** `TranslateGL Lite translation model (Android) · models-lite-1`
4. **Descrição:** copie o texto de `RELEASE-TEXT.md` desta pasta.
5. **Anexos** (arraste para a área "Attach binaries"):
   - `Index-Translate-2B.IQ4_XS-e4-imat.gguf` (o arquivo juntado no passo 2, **com esse nome exato**);
   - `NOTICE.md`;
   - `LICENSE-Apache-2.0.txt`;
   - `Index-Translate-2B.IQ4_XS-e4-imat.gguf.sha256`.

   Espere o upload de 1,1 GB terminar (a barra some) antes de publicar.
6. **Desmarque "Set as the latest release".** Assim esta Release não passa a ser tratada como a versão mais recente
   do app do Windows.
7. Clique em **Publish release**.

A licença do modelo original (Apache 2.0) exige que o arquivo modificado vá junto com a licença e um aviso das
mudanças: é para isso que servem `NOTICE.md` e `LICENSE-Apache-2.0.txt`.

## 4. Conferir o link

Abra o endereço do topo deste README numa aba anônima (sem estar conectado). O download de 1,1 GB tem de começar
sozinho. Se aparecer "404", confira o nome da tag (`models-lite-1`) e o nome do arquivo.

## 5. Apagar este ramo

Depois que o link funcionar, apague este ramo para o repositório ficar leve: em
`https://github.com/CartoonCoderVT/TranslateGL-downloads/branches`, clique na lixeira ao lado de
`claude/lite-model-parts`. Só apague depois de ter o arquivo juntado e conferido no seu PC e publicado na Release.

## Origem e licença

Index-Translate-2B, da IndexTeam (bilibili), licença Apache 2.0:
`https://huggingface.co/IndexTeam/Index-Translate-2B-GGUF`. A CartoonCoderGL só mudou a quantização (IQ4_XS com
matriz de importância, llama.cpp b13000); não houve treino. Detalhes em `NOTICE.md`.
