# Export cover art like any other metadata
settings.encoder.metadata.cover := []

# Export only metadata that is part of the stream contract
settings.encoder.metadata.export :=
  [
    constants.metadata.keys.album,
    constants.metadata.keys.artist,
    constants.metadata.keys.cover,
    constants.metadata.keys.end,
    constants.metadata.keys.event.id,
    constants.metadata.keys.event.type,
    constants.metadata.keys.show.id,
    constants.metadata.keys.show.name,
    constants.metadata.keys.start,
    constants.metadata.keys.title,
    constants.metadata.keys.type
  ]
