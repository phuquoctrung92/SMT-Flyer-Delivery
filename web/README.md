# Ocr sample API Docker

## Setup

1. Install Docker
1. Install Git bash
1. Clone source code

```
$ git clone https://petabit.backlog.jp/git/ETA/ocr-sample-api.git
```

## Change .env

Update .env.example file as necessary.

```bash
HTTP_PORT=80 (can change)
PHPMYADMIN_PORT=8080 (can change)
```

## start

```bash
./dev.sh
# press Ctrl + C to stop
```

_Only at the first time, it will take around 10 minutes to build docker images._

## stop

```
./dev.sh stop
```

## rebuild docker image

```
./dev.sh build
```

## enter php docker

```
docker-compose exec app bash
```

## URL

-   API: http://localhost
-   phpMyAdmin: http://localhost:8080
