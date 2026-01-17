#!/bin/bash

CAMERA=$1

WALL="https://use01-smr05-relay.ozolio.com:443/hls-live/_definst_/relay01.jelad5e.fd0.sm1.av2.mt0.at0.as0.dv0.sh2.rt26299.rc0.edge.basic.stream/playlist.m3u8"
PEOPLE="https://use01-smr05-relay.ozolio.com:443/hls-live/_definst_/relay01.guqxd6d.fd0.sm1.av2.mt0.at0.as0.dv0.sh2.rt26299.rc0.edge.basic.stream/playlist.m3u8"

URL=${!CAMERA}

ffmpeg -i "$URL" \
-map 0:v:0 \
-c copy \
-f segment \
-segment_time 3600 \
-reset_timestamps 1 \
-strftime 1 \
-segment_format mp4 \
"${CAMERA}_%Y-%m-%d_%H-%M-%S.mp4"
