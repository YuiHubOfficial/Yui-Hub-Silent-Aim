--[[
    🌸🐾💖 Yui Hub    |    WELCOME <Roblox display name> (UI Shell + Neural AI Game & Staff Scanner + War Tycoon Suite) 💖🐾🌸
    Architecture:
      - Local Base64 Avatar Installer -> yui_avatar.jpg (Circular Draggable Toggle Button)
      - Neural AI Scanner v4 [TURBO]: Audits Game Info, Environment & Server Staff/Admin Threats First
      - Sneeky War Tycoon Silent Aim + Dynamic Red/Green FOV (0-inf, default 140) + Wallcheck + FastCast Bullet Redirect
      - Video-Style Player ESP (Name | Health | Studs + Team Highlight)
]]
if not game:IsLoaded() then
    pcall(function()
        game.Loaded:Wait()
    end)
end
----------------------------------------------------------------
-- Local Yui avatar asset installer
-- Writes the bundled JPG into the executor workspace when writefile is available.
-- No network request or upload is performed.
----------------------------------------------------------------
local YUI_AVATAR_FILE = "yui_avatar.jpg"
local YUI_AVATAR_BASE64 = [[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
]]
local function decodeYuiAvatarBase64(encoded)
    local alphabet = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
    local lookup = {}
    for index = 1, #alphabet do
        lookup[string.byte(alphabet, index)] = index - 1
    end
    local compact = string.gsub(encoded, "%s", "")
    if compact == "" then
        return nil
    end
    if #compact % 4 ~= 0 then
        error("Invalid bundled avatar data length")
    end
    local output = table.create(math.floor(#compact / 4))
    local outputIndex = 0
    for index = 1, #compact, 4 do
        local char1, char2 = string.byte(compact, index, index + 1)
        local char3, char4 = string.byte(compact, index + 2, index + 3)
        if not char1 or not char2 or not char3 or not char4 or char1 == 61 or char2 == 61 then
            error("Invalid bundled avatar data")
        end
        local value1 = lookup[char1]
