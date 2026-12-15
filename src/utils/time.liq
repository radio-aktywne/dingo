let utils.time = {}

def utils.time.format(value) =
  string.replace(
    pattern="\\+0000$",
    fun (_) -> "Z",
    time.string(time=value, "%Y-%m-%dT%H:%M:%S%z")
  )
end
