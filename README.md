# qengine-glimmer

QEngine 2.7.1 + Muse Glimmer 1.5 INT4 disk-cache overlay (`libqglimmer.so` + patched `server/`).
Container image: `ghcr.io/chibifire/qengine-glimmer:2.7.1` (public).

```bash
podman run -d --name qengine --device /dev/nvidia0 --ipc=host \
  -p 127.0.0.1:8135:8080 -v ~/models:/app/models:ro \
  -e QE_MODEL=/app/models/Muse-Glimmer-1.5-30B-Uncensored-Heretic-INT4 \
  ghcr.io/chibifire/qengine-glimmer:2.7.1 --max-ctx 1M --disk-cache /kv-cache --disk-cache-gb 100
```

Source: V-Sekai-fire/QEngine branch `dev/glimmer-disk-cache-and-lora`.
Weights: chibifire/Muse-Glimmer-1.5-30B-Uncensored-Heretic-INT4-QEngine (Hugging Face).
