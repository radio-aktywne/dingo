let streams = {}

let streams.main =
  begin
    phase = ref("startup")

    def transition() =
      destination = if inputs.live.playable() then "live" else "playlist" end

      if
        phase() == "transition"
      then
        if destination == "playlist" then inputs.playlist.skip() end

        phase := destination
        false
      elsif
        phase() != "startup" and phase() != destination
      then
        phase := "transition"
        true
      else
        phase := destination
        false
      end
    end

    metadata.map(
      utils.metadata.timing,
      mksafe(
        fallback(
          track_sensitive=false,
          transitions=[
            fun (_, destination) ->
              begin
                inputs.fallback.skip()
                destination
              end
          ],
          [
            switch(
              track_sensitive=fun () ->
                phase() == "transition" or not inputs.live.interruptible(),
              [
                (fun () -> transition(), inputs.transition),
                (fun () -> inputs.live.playable(), inputs.live),
                (fun () -> not inputs.live.playable(), inputs.playlist)
              ]
            ),
            inputs.fallback
          ]
        )
      )
    )
  end
