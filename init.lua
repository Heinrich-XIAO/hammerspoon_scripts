local wf = hs.window.filter.new()

local list = { "Zen", "Discord", "Terminal", "Spotify", "Slack" }

-- turn the list into a lookup table for faster checks
local allowed = {}
for _, name in ipairs(list) do
    allowed[name] = true
end

wf:subscribe(hs.window.filter.windowFocused, function(win)
    local appName = win:application():name()
    print(appName)

    if allowed[appName] then
        win:maximize()
    end
end)
