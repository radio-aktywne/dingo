let constants.metadata.types = {}

let constants.metadata.types.jingle = {}

let constants.metadata.types.jingle.defaults = []

let constants.metadata.types.jingle.keys = [constants.metadata.keys.duration]

let constants.metadata.types.jingle.name = "jingle"

let constants.metadata.types.show = {}

let constants.metadata.types.show.defaults =
  [(constants.metadata.keys.title, constants.metadata.keys.show.name)]

let constants.metadata.types.show.keys =
  [
    constants.metadata.keys.end,
    constants.metadata.keys.event.id,
    constants.metadata.keys.event.type,
    constants.metadata.keys.show.id,
    constants.metadata.keys.show.name,
    constants.metadata.keys.start,
    constants.metadata.keys.title
  ]

let constants.metadata.types.show.name = "show"

let constants.metadata.types.song = {}

let constants.metadata.types.song.defaults = []

let constants.metadata.types.song.keys =
  [
    constants.metadata.keys.album,
    constants.metadata.keys.artist,
    constants.metadata.keys.cover,
    constants.metadata.keys.duration,
    constants.metadata.keys.title
  ]

let constants.metadata.types.song.name = "song"
