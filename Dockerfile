FROM ubuntu:focal
RUN apt-get update && apt-get install -y --no-install-recommends \
    libarchive13 \
    libarchive-tools
COPY smoke.sh /smoke.sh
CMD ["sh", "/smoke.sh"]
