#!/usr/bin/env bash
# 4ELETROCINE Streaming - rádios portuguesas
PLAYER="${PLAYER:-mpv}"
TITLES=("Antena1" "Antena2" "Antena3" "Cidade FM" "Comercial" "Kiss FM" "M80" "Mega Hits" "MEO Music" "Nova Era" "Observador" "Orbital" "Oxigénio" "Radar" "Rádio Clube de Lamego" "Rádio Douro Nacional" "Renascença" "RFM" "RUC" "Smooth" "TSF")
STREAMS=(
  "https://streaming-live.rtp.pt/liveradio/antena180a/playlist.m3u8"
  "https://streaming-live.rtp.pt/liveradio/antena280a/playlist.m3u8"
  "https://streaming-live.rtp.pt/liveradio/antena380a/playlist.m3u8"
  "https://stream-hls.bauermedia.pt/cidade.aac/playlist.m3u8"
  "https://stream-hls.bauermedia.pt/comercial.aac/playlist.m3u8"
  "https://nl.digitalrm.pt:8024/stream"
  "https://stream-hls.bauermedia.pt/m80.aac/playlist.m3u8"
  "https://28553.live.streamtheworld.com/MEGA_HITSAAC.aac"
  "http://centova.radios.pt/proxy/495"
  "http://centova.radios.pt:9478"
  "https://playerservices.streamtheworld.com/api/livestream-redirect/OBSERVADORAAC.aac?dist=web-popup&devicename=aac"
  "http://centova.radios.pt:8401"
  "https://proic1.evspt.com/oxigenio_aac"
  "https://proic1.evspt.com/radar_aac"
  "https://stream.zeno.fm/9prct7k8h0hvv"
  "https://sp0.redeaudio.com/9796/stream"
  "https://28933.live.streamtheworld.com/RADIO_RENASCENCAAAC.aac"
  "https://22353.live.streamtheworld.com/RFMAAC.aac"
  "https://stream.ruc.pt/high"
  "https://stream-hls.bauermedia.pt/smooth.aac/playlist.m3u8"
  "http://tsfdirecto.tsf.pt/tsfdirecto.aac"
)
command -v "$PLAYER" >/dev/null 2>&1 || { echo "MPV não está instalado."; exit 1; }
while true; do
  clear; echo "4ELETROCINE - RÁDIOS PORTUGUESAS"; echo "--------------------------------"
  for i in "${!TITLES[@]}"; do printf '%2d. %s\n' "$((i+1))" "${TITLES[i]}"; done
  echo; read -r -p "Escolha a rádio (1-${#TITLES[@]}) ou X para sair: " choice
  [[ "$choice" =~ ^[xX]$ ]] && exit 0
  if [[ "$choice" =~ ^[0-9]+$ ]] && (( choice >= 1 && choice <= ${#TITLES[@]} )); then
    "$PLAYER" "${STREAMS[choice-1]}"
  else echo "Seleção inválida."; sleep 1; fi
done
