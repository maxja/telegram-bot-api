FROM docker.io/library/gcc:15 as builder

RUN set -ex; \
  apt-get update; \
  apt-get install -y --no-install-recommends \
  libc-dev \
  libssl-dev \
  zlib1g-dev \
  libzstd-dev \
  cmake \
  ninja-build \
  gperf;

COPY . /tmp/telegram

WORKDIR /tmp/telegram/build

RUN mkdir -p /tmp/telegram/empty-tmp && \
  cmake -G "Ninja" ".."; \
  cmake --build . --config Release --target telegram-bot-api

FROM scratch

COPY --from=0 /tmp/telegram/empty-tmp /tmp
COPY --from=0 /tmp/telegram/build/telegram-bot-api/telegram-bot-api /

ENTRYPOINT [ "/telegram-bot-api" ]
