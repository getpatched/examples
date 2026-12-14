FROM ubuntu:focal
ADD --checksum=sha256:f71baa49a963191c163a846104c6e269c94be66dbec4b7c71391c91c27bd6a06 https://repo.getpatched.dev/pool/main/l/libarchive/libarchive13_3.4.0-2ubuntu1.5+getpatched1_amd64.deb /tmp/libarchive13_3.4.0-2ubuntu1.5+getpatched1_amd64.deb
RUN apt-get update && apt-get install -y --no-install-recommends \
    /tmp/libarchive13_3.4.0-2ubuntu1.5+getpatched1_amd64.deb \
    libarchive-tools
COPY smoke.sh /smoke.sh
CMD ["sh", "/smoke.sh"]
