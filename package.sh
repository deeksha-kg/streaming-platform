#!/usr/bin/env bash
# Usage: ./package.sh <input-video> <name>
set -euo pipefail
out="media/vod/$2"
mkdir -p "$out"/{720p,480p,360p}

ffmpeg -i "$1" \
  -filter_complex "[0:v]split=3[a][b][c];[a]scale=1280:720[v1];[b]scale=854:480[v2];[c]scale=640:360[v3]" \
  -map "[v1]" -map 0:a -map "[v2]" -map 0:a -map "[v3]" -map 0:a \
  -c:v libx264 -pix_fmt yuv420p -c:a aac \
  -b:v:0 2800k -maxrate:v:0 3000k -bufsize:v:0 6000k \
  -b:v:1 1400k -maxrate:v:1 1500k -bufsize:v:1 3000k \
  -b:v:2 800k -maxrate:v:2 900k -bufsize:v:2 1800k \
  -g 180 -keyint_min 180 -sc_threshold 0 \
  -f hls -hls_time 6 -hls_playlist_type vod \
  -var_stream_map "v:0,a:0,name:720p v:1,a:1,name:480p v:2,a:2,name:360p" \
  -master_pl_name master.m3u8 \
  -hls_segment_filename "$out/%v/seg_%03d.ts" \
  "$out/%v/index.m3u8"
