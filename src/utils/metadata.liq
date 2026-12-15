let utils.metadata = {}

def utils.metadata.prepare(type) =
  fun (md) ->
    begin
      md = list.map(fun (m) -> (string.lowercase(fst(m)), snd(m)), md)

      kept =
        list.filter(fun (m) -> list.mem(fst(m), type.keys) and snd(m) != "", md)

      missing =
        list.filter(
          fun (d) ->
            not list.assoc.mem(fst(d), kept) and list.assoc.mem(snd(d), kept),
          type.defaults
        )

      defaults = list.map(fun (d) -> (fst(d), kept[snd(d)]), missing)

      list.flatten(
        [kept, defaults, [(constants.metadata.keys.type, type.name)]]
      )
    end
end

def utils.metadata.timing(md) =
  keys = constants.metadata.keys
  start = time()

  null.case(
    utils.parse.ofloat(md[keys.duration]),
    fun () -> [],
    fun (seconds) ->
      [
        (keys.start, utils.time.format(start)),
        (keys.end, utils.time.format(start + seconds))
      ]
  )
end
