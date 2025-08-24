local dfpwm = require("cc.audio.dfpwm")
local speaker = peripheral.find("speaker")

local decoder = dfpwm.make_decoder()
local i = 0

local function play()
    for chunk in io.lines("./audio.dfpwm", 16 * 1024) do
        local buffer = decoder(chunk)
        print(i)
        i=i+1
        while not speaker.playAudio(buffer) do
            os.pullEvent("speaker_audio_empty")
        end
    end
end

local function red()
    repeat
        os.sleep(0.1)
    until rs.getInput("top") == false
    print("stop")
    i = 0
    speaker.stop()
end

while true do
      os.pullEvent("redstone")
      -- print(rs.getInput("top"))
      if (rs.getInput("top") == true) then
          parallel.waitForAny(play,red)
      end
end
