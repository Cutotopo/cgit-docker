# cgit-docker
A super simple Debian-based cgit docker image ideal for read-only setups.

## How to use
To use this image, mount a `cgitrc` file at `/etc/cgitrc` and your git repos somewhere in the container, then change your configuration accordingly.

This image does not support easy HTTPS configuration and assumes an SSL-terminating reverse proxy is in front of it at all times if not for local-only use.

A reverse proxy can also be used to remap `/cgit` to whatever path you want to use, just use `/cgit` as the proxy backend and change `virtual-root` in your `cgitrc` to reflect it.