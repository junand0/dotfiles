-- Ghostty 활성화 시 입력 소스를 영문(ABC)으로 전환
local M = {}

M.watcher = hs.application.watcher.new(function(_, event, app)
  if event == hs.application.watcher.activated and app:bundleID() == "com.mitchellh.ghostty" then
    hs.execute("/opt/homebrew/bin/macism com.apple.keylayout.ABC")
  end
end)
M.watcher:start()

return M
