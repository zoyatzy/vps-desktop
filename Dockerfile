# Image desktop untuk egg "VPS Desktop (XFCE + noVNC)".
# Paket dipasang di image, bukan di tahap instalasi, karena paket instalasi tidak ikut ke container runtime.
# Build & push ke registry Anda, lalu ganti nama image di egg (docker_images).
FROM ghcr.io/parkervcp/yolks:debian

USER root
RUN apt-get update \
 && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
      xfce4 xfce4-terminal dbus-x11 tigervnc-standalone-server tigervnc-common \
      novnc websockify xterm fonts-dejavu-core \
 && apt-get clean && rm -rf /var/lib/apt/lists/*

USER container
ENV USER=container HOME=/home/container
WORKDIR /home/container
