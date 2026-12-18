#!/usr/bin/env bash
# 4ELETROCINE Streaming - baseado no projeto streaming-pt de marmelo
# Requer Bash, MPV, wget, grep, sed e coreutils.

PLAYER="${PLAYER:-mpv}"
USER_AGENT="4ELETROCINE-Streaming/1.0"

TITLES=(
  "RTP 1" "RTP 2" "SIC" "TVI" "RTP 3" "SIC Notícias" "CNN Portugal"
  "Euronews" "ARTV" "RTP Memória" "RTP Madeira" "RTP Açores" "RTP África"
  "RTP Internacional" "TVI Internacional" "TVI África" "TVI Ficção"
  "TVI Reality" "Porto Canal" "Kuriakos TV"
)

STREAMS=(
  "__drm_unavailable" \
  "__drm_unavailable" \
  "https://d1zx6l1dn8vaj5.cloudfront.net/out/v1/b89cc37caa6d418eb423cf092a2ef970/index.m3u8" \
  "__tvi" \
  "http://streaming-live.rtp.pt/liverepeater/rtpnHD.smil/playlist.m3u8" \
  "https://d277k9d1h9dro4.cloudfront.net/out/v1/293e7c3464824cbd8818ab8e49dc5fe9/index.m3u8" \
  "__cnnportugal" \
  "https://euronews-live-por-pt.fast.rakuten.tv/v1/manifest/0547f18649bd788bec7b67b746e47670f558b6b2/production-LiveChannel-6572/7392d4f0-7e24-4dbe-8482-f165e712eeed/5.m3u8" \
  "https://playout175.livextend.cloud/livenlin4/2liveartvpub2/playlist.m3u8" \
  "__rtp rtpmemoria" "__rtp rtpmadeira" "__rtp rtpacores" "__rtp rtpafrica" \
  "__rtp rtpinternacional" "__tviint" \
  "https://video-auth4.iol.pt/live_tvi_africa/live_tvi_africa/edge_servers/tviafrica-480p/playlist.m3u8" \
  "https://video-auth1.iol.pt/live_tvi_ficcao/live_tvi_ficcao/edge_servers/tvificcao-720p/playlist.m3u8" \
  "https://video-auth4.iol.pt/live_tvi_reality/live_tvi_reality/edge_servers/tvireality-720_passthrough/playlist.m3u8" \
  "https://pull-live-156-1.global.ssl.fastly.net/pc5865dc25400thmb-ea6bf03b14fa318f7133/pc1-jhrgyuoqe5865db-68tkgb14fa318f7133f03.smil/playlist.m3u8" \
  "https://w1.manasat.com/ktv/ktv.smil/playlist.m3u8"
)

# Extrai uma URL HLS publicada na página oficial da RTP Play.
__rtp() {
  local channel="$1" page raw
  page="https://www.rtp.pt/play/direto/${channel}"
  raw="$(wget -q -O - "$page" | grep -oE 'https[^" ]+m3u8[^" ]*' | head -n 1)"
  [[ -n "$raw" ]] || return 1
  printf '%s\n' "$raw" | sed 's/\\u0026/\&/g; s/\\\//\//g'
}

# A IOL fornece uma assinatura temporária; ela é solicitada novamente
# sempre que o usuário seleciona um desses canais.
__iol_stream() {
  local channel="$1" token
  token="$(wget -q -O - 'https://services.iol.pt/matrix?userId=')" || return 1
  [[ -n "$token" ]] || return 1
  printf 'https://video-auth6.iol.pt/%s/%s/playlist.m3u8?wmsAuthSign=%s\n' "$channel" "$channel" "$token"
}
__cnnportugal() { __iol_stream "live_cnn"; }
__tvi() { __iol_stream "live_tvi"; }
__tviint() { __iol_stream "live_tvi_internacional"; }
__drm_unavailable() { return 2; }

play_channel() {
  local index="$1" spec url
  spec="${STREAMS[index]}"
  case "$spec" in
    "__cnnportugal") url="$(__cnnportugal)" ;;
    "__tvi") url="$(__tvi)" ;;
    "__tviint") url="$(__tviint)" ;;
    "__rtp "*) url="$(__rtp "${spec#'__rtp '}")" ;;
    "__drm_unavailable")
      echo "Este canal usa uma transmissão protegida por DRM. O projeto não inclui chaves de descriptografia."; return 1 ;;
    *) url="$spec" ;;
  esac
  if [[ -z "$url" ]]; then
    echo "Não foi possível obter o endereço atualizado deste canal. Tente novamente mais tarde."
    return 1
  fi
  echo "Abrindo ${TITLES[index]}..."
  "$PLAYER" --user-agent="$USER_AGENT" "$url"
}

command -v "$PLAYER" >/dev/null 2>&1 || { echo "MPV não está instalado. Consulte o README.md."; exit 1; }
command -v wget >/dev/null 2>&1 || { echo "wget não está instalado."; exit 1; }

while true; do
  clear
  echo "4ELETROCINE - TV PORTUGAL"
  echo "-------------------------"
  for i in "${!TITLES[@]}"; do printf '%2d. %s\n' "$((i+1))" "${TITLES[i]}"; done
  echo
  read -r -p "Escolha o canal (1-${#TITLES[@]}) ou X para sair: " choice
  [[ "$choice" =~ ^[xX]$ ]] && exit 0
  if [[ "$choice" =~ ^[0-9]+$ ]] && (( choice >= 1 && choice <= ${#TITLES[@]} )); then
    play_channel "$((choice-1))"
  else
    echo "Seleção inválida."; sleep 1
  fi
done
