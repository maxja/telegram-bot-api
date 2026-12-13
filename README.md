# Telegram Bot API Container

Containerized build of the official [Telegram Bot API server](https://github.com/tdlib/telegram-bot-api) from [TDLib](https://github.com/tdlib/td).

The upstream server is pinned as a git submodule and compiled into a fully static binary. The final image is based on `scratch` and contains nothing but the executable.

Published on Docker Hub: [maxja/telegram-bot-api](https://hub.docker.com/r/maxja/telegram-bot-api)

## Requirements

- Docker or Podman
- `api_id` and `api_hash` from <https://my.telegram.org>

## Build

```sh
git submodule update --init --recursive
docker build -t maxja/telegram-bot-api:latest .
```

The build compiles TDLib and the Bot API server statically with GCC. No runtime image layers are involved.

## Run

```sh
docker run -d --name telegram-bot-api \
  -p 8081:8081 \
  maxja/telegram-bot-api:latest \
  --api-id=<your-api-id> --api-hash=<your-api-hash> --local
```

`--local` enables local server mode, including file downloads without a bot token. Environment variables `TELEGRAM_API_ID` and `TELEGRAM_API_HASH` are supported as an alternative to the flags.

Verify the server is up:

```sh
curl http://localhost:8081/bot<token>/getMe
```

## Updating the upstream version

```sh
git submodule update --remote telegram-bot-api
git add telegram-bot-api
git commit -m "chore(submodule): bump telegram-bot-api"
git submodule update --init --recursive
docker build -t maxja/telegram-bot-api:latest .
```

The nested `td` submodule is resolved to the revision pinned by upstream, keeping TDLib and the Bot API server compatible.
