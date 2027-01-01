# Streaming platform
Learning project: VOD, linear and cDVR over HLS.

## Done
- VOD packaging with three qualities (ABR)

## Run
1. Put a video at media/source/test.mp4
2. ./package.sh media/source/test.mp4 abr
3. python3 -m http.server 8000
4. Open http://localhost:8000/abr.html
