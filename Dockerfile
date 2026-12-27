FROM ghcr.io/bpx03/qengine:2.7.1
LABEL org.opencontainers.image.title="QEngine Glimmer (custom)"
LABEL org.opencontainers.image.description="QEngine 2.7.1 + Muse Glimmer 1.5 INT4 disk-cache overlay (libqglimmer + patched server), 1M context, disk cache"
LABEL org.opencontainers.image.source="https://github.com/V-Sekai-fire/QEngine"
LABEL org.opencontainers.image.ref.name="dev/glimmer-disk-cache-and-lora"
COPY server/ /app/server/
COPY libqglimmer.so /app/build_glimmer/libqglimmer.so
