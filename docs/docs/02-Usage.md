---
slug: /usage
title: Usage
---

## Ping

You can check the status of the service
by sending a `GET` request to the `/ping` endpoint.
The service should respond with a `204 No Content` status code.

For example, you can use `curl` to do that:

```sh
curl --request GET http://localhost:10101/ping
```

## Sending live audio

You can send live audio using the
[`SRT`](https://www.haivision.com/products/srt-secure-reliable-transport)
protocol.

You can use any audio codec and container,
but we recommend using [`Opus`](https://opus-codec.org) and
[`Ogg`](https://www.xiph.org/ogg) respectively.
They are free and open source, focused on quality and efficiency,
and support embedding metadata into the stream.

You can choose how live audio starts using the `dingo_start` parameter in the
[`SRT` stream ID](https://github.com/Haivision/srt/blob/master/docs/features/access-control.md):

- `hard` to interrupt current track and start playing new audio immediately (default)
- `soft` to buffer new audio while waiting for the current track to finish

For example, you can use [`ffmpeg`](https://ffmpeg.org)
to send live audio with a soft start:

```sh
ffmpeg \
    -re \
    -f lavfi \
    -i sine \
    -c libopus \
    -f ogg \
    -ar 48000 \
    -b:a 256k \
    -metadata show_name=test \
    -srt_streamid '#!::dingo_start=soft' \
    srt://127.0.0.1:10100
```

## Metadata

The service embeds metadata into the output stream.
It reads field names regardless of their case,
always writes them in lowercase and leaves out empty fields.

For tracks from playlists and the fallback track,
the service keeps these fields from the track:

- `artist`: artist of the track
- `title`: title of the track
- `album`: album of the track
- `metadata_block_picture`: cover art of the track

It also adds these fields:

- `type`: `song`
- `start`: time when the track started playing
- `end`: time when the track will stop playing

For live audio, the service keeps these fields from the incoming stream:

- `show_id`: ID of the show
- `show_name`: name of the show
- `event_id`: ID of the event
- `event_type`: type of the event
- `start`: time when the event starts
- `end`: time when the event ends
- `title`: title of what is currently on air (`show_name` by default)

It also adds this field:

- `type`: `show`

For transition jingles, the service adds these fields:

- `type`: `jingle`
- `start`: time when the jingle started playing
- `end`: time when the jingle will stop playing

Times are in [`ISO 8601`](https://en.wikipedia.org/wiki/ISO_8601) format in UTC.

## Managing playlists

You can manage the currently used playlist using the `/playlist` endpoint.
You can use the following HTTP methods:

- `GET` to retrieve the current playlist
- `PUT` to update the current playlist
- `DELETE` to remove the current playlist

For example, to change the playlist to use a different one,
you can use [`curl`](https://curl.se)
to send a `PUT` request to the `/playlist` endpoint:

```sh
curl \
    --request PUT \
    --header "Content-Type: application/json" \
    --data '{"id": "123e4567-e89b-12d3-a456-426614174000"}' \
    http://localhost:10101/playlist
```

## OpenAPI

You can view the [`OpenAPI`](https://www.openapis.org)
documentation made with [`Scalar`](https://scalar.com)
by navigating to the `/openapi` endpoint in your browser.

You can also download the specification in YAML format
by sending a `GET` request to the `/openapi/openapi.yaml` endpoint.

For example, you can use `curl` to do that:

```sh
curl --request GET http://localhost:10101/openapi/openapi.yaml
```
