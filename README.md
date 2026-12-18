# 4ELETROCINE Streaming

Projeto de terminal inspirado no **streaming-pt**, de marmelo. Mantém a ideia do menu de TV e rádio e consulta o serviço público de assinatura da IOL novamente quando CNN Portugal, TVI ou TVI Internacional são selecionados.

## Requisitos

- Ubuntu (pode ser usado pelo WSL no Windows)
- Bash
- MPV
- wget
- grep, sed e coreutils

## Instalar no Windows com WSL (Ubuntu)

1. Instale o WSL e a distribuição Ubuntu pela Microsoft Store.
2. Abra o aplicativo **Ubuntu**.
3. Execute:

```bash
sudo apt update
sudo apt install -y mpv wget
```

4. Baixe este repositório como ZIP no GitHub e extraia-o dentro do Ubuntu, ou clone o repositório:

```bash
git clone URL_DO_SEU_REPOSITORIO
cd 4eletrocine-streaming
chmod +x tv.sh radio.sh
```

5. Para abrir o menu de TV:

```bash
./tv.sh
```

6. Para abrir o menu de rádio:

```bash
./radio.sh
```

## Renovação dinâmica IOL

Ao selecionar CNN Portugal, TVI ou TVI Internacional, o script consulta `https://services.iol.pt/matrix?userId=` e monta a URL HLS com a assinatura retornada. A consulta ocorre novamente a cada seleção do canal; o endereço assinado não é armazenado no GitHub.

A IOL pode alterar o endpoint, exigir outros parâmetros ou deixar de fornecer a assinatura. Portanto, não há garantia de disponibilidade permanente. O script não contorna DRM nem inclui chaves de descriptografia.

## Observações sobre os canais

- Os endereços de transmissão são mantidos conforme a lista de origem e podem mudar ou ficar indisponíveis sem aviso.
- RTP 1 e RTP 2 aparecem no menu, mas não são reproduzidos por esta versão porque a versão de origem incluía parâmetros/chaves de descriptografia DRM. Esta adaptação não incorpora nem distribui essas chaves.
- O funcionamento dos canais RTP dinâmicos depende da estrutura atual da página RTP Play.

## Créditos e licença

Este projeto é uma adaptação do repositório [marmelo/streaming-pt](https://github.com/marmelo/streaming-pt). O aviso de licença original foi preservado em `LICENSE`. Os streams são de terceiros; cada emissora/provedor controla sua disponibilidade e condições de uso.
