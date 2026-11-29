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
local YUI_AVATAR_BASE64 = [[/9j/4AAQSkZJRgABAQEAYABgAAD/4QBaRXhpZgAATU0AKgAAAAgABQMBAAUAAAABAAAASgMDAAEAAAABAAAAAFEQAAEAAAABAQAAAFERAAQAAAABAAAOw1ESAAQAAAABAAAOwwAAAAAAAYagAACxj//bAEMABAMDBAMDBAQDBAUEBAUGCgcGBgYGDQkKCAoPDRAQDw0PDhETGBQREhcSDg8VHBUXGRkbGxsQFB0fHRofGBobGv/bAEMBBAUFBgUGDAcHDBoRDxEaGhoaGhoaGhoaGhoaGhoaGhoaGhoaGhoaGhoaGhoaGhoaGhoaGhoaGhoaGhoaGhoaGv/AABEIAIAAgAMBIgACEQEDEQH/xAAfAAABBQEBAQEBAQAAAAAAAAAAAQIDBAUGBwgJCgv/xAC1EAACAQMDAgQDBQUEBAAAAX0BAgMABBEFEiExQQYTUWEHInEUMoGRoQgjQrHBFVLR8CQzYnKCCQoWFxgZGiUmJygpKjQ1Njc4OTpDREVGR0hJSlNUVVZXWFlaY2RlZmdoaWpzdHV2d3h5eoOEhYaHiImKkpOUlZaXmJmaoqOkpaanqKmqsrO0tba3uLm6wsPExcbHyMnK0tPU1dbX2Nna4eLj5OXm5+jp6vHy8/T19vf4+fr/xAAfAQADAQEBAQEBAQEBAAAAAAAAAQIDBAUGBwgJCgv/xAC1EQACAQIEBAMEBwUEBAABAncAAQIDEQQFITEGEkFRB2FxEyIygQgUQpGhscEJIzNS8BVictEKFiQ04SXxFxgZGiYnKCkqNTY3ODk6Q0RFRkdISUpTVFVWV1hZWmNkZWZnaGlqc3R1dnd4eXqCg4SFhoeIiYqSk5SVlpeYmZqio6Slpqeoqaqys7S1tre4ubrCw8TFxsfIycrS09TV1tfY2dri4+Tl5ufo6ery8/T19vf4+fr/2gAMAwEAAhEDEQA/APMfjXI9j4yimjA23VnFuJ/2WYVxkc2VI6YxXc/H+Mi80O4x1ikjP4FT/WvPElUoMHkqCKwrI6qL3RpLISCfpSh8sv0NVo2LEHoMdK6PwbaQ3vibTYrqISRNIdyMMg4Unn8a5LHW3bUx9kjRblHGetc/4rgZok3Z2gfL9c/4V9a3HiGXRNPuLmR4ltreIuwNvG2FUZ6ba4DUPHC/EK50yytvDul33hvU1kW5uzYpDPEVJB2kYII4Oe+a3gknc5ZyurHzvpohEcaseQR+P+cCvc/hLEia8sUqtI6w/NkZGMD/AOKFeCC3cXc0UeT5bsBz1AbFez+BtX1ay1SC9uYmhtbjNvC8duSNwVMgkHrhR245rSq3bQmhbm1NT4uaDHa6lc3FtEqRBEuGBGBgna/67SfrXi085gnYxOuxucZzX0h428P3fiT7KZlZYpIJAJFBcZOMErxkZHT39q8a8VfDbVPD2li+udskEZG9l7Djn6VnSqK1mzatSle6RreF/EF1cxoskaxryqupPzDH9elereHfFWrfZVaFpHVGKfK2Tx7V4xoLCK1hVR8ob5D+HNeg+E7ox2zqAWVrluSfpWMkpTaKi3GCZ6fZ/EC+Q7XkIYdQ3BH4V2nhzxpfX0mEc4HXB6Vz3hnRNL1/TtTGrQhhGUKSqdskfB+6w/l0rU8P6db+H7LyYnklcsWaWXG5iemcccDjisKkOVnRSnzncal40ddNlillKzlCFPetDSrsy6bZNM/75oULcdTtrzLUQ+o3UMKcvK4Qfia9EjcRCNYzhUG0fQCrpdWY4i2iPkP4924fSNKnUYEd2Uz/ALyf/Y147aPnyx6rivcvjTD53g6du8FzDID6c4/9mrwPTpN0aEjkNivRqbHHS+I3IjwM9T+ld78OdGub7VF1C3EZh0+RWn3uFbDZA2jv715/DJgrgADmvaPhtY/ZfCF7qTsQbi/jhXI6gFRx+JNcLdmdySe52txGs8LxSAMrDBBHBFcpJ4BsTrulatAzwPpqssUUZCoc5OSAPc/Wuh1Nbx7KT+zSouQRtLEAYzz+laVtpuoppKXl/CIh5YLscLuJ6lQeSM+laKVjl5W+h8u6DbRz+IpFkXLK7hhjqCxwfzxX1boGi2SWiSmBEY/MwXoW+lfI+sxywSXF3b5RssRjsQa+iPBniuTXPDNoJJTa37wBWIGQH6ZH41Fe+kjqwrUW4tHpFreWrItrE5NwjkIFXIGex/rXG/FaWKbwPrKBEyISMjpmqiafrN9M0Ms0oDnHmxPyB6r02/rXJ/Fy9GjaTaaBbFgs3zOCxbIB7k9STzWMYe8rHdX9ynvuea6dKLe0tIuAQnP5V3/gtTdwoFHW5bPt0rzWObLRY9OK9H+GJnu5ltbZC8j3TAAenUn6CtlrK55s3aKSPaPCSTWi30bgiOSVSDnrgH/Gtm7l2g5p1pAtnbhB1Hf1NZmqXOxT6ms5PmZvTXJGxs+ELc3mpS3bgmO2Xav++f8AAZ/OuvlOD6c/0NY+gW50vTYomGJXy8v+8f8ADgfhWhJMCwPqT/I1rFWRxVJc0rnzp8ULX7V4O1tVGSttvH/ASD/Svm7T/ltV6Z3mvq3xRAt3ouoRDkS2kij8UNfKOnj9yw9GrsqfCY0viNaFsyAepr6s8NeCdVl+G+jWNjahpmkiuJcnAAMgdiSfRa+V9Oha5vraAZ3TSrGAOvJxX3XomuLFZRaPdSmCyVQpdOowMc+vSvOqOzR6UDEvL3R/AirKUg1S7K5V5B8qN/sqeD9TXHJe63411R7lo5ZIBk5A2xRD3Y8fh+ldX4lsdO0yc3EOlzatJKuUkcBgPcDOBWDFLr+tRx2jrNa2Q+YLjaB9T60ovqEu35Hg/ijwjdaPLJpt75MsolI328m9HVuRg9//AK1dt8P9GZNOS1nwuG+RiO/fBr1nXPBkceoGR4klCKg2suRwoqSw8O2ZYC0tghIyFAoqu65R0kr8yMKRdR0uDaJoTCo/1hBLD2xXjvj3TNS8QyPqFnDJdR2JIl2glyD1YD0GBn6+1fRl3oD3Ufk3DYjfg4HzY+tavh/wbaW8sPkROkUfQBv51lBuLubT95WPjLwh4X1XxfqkFjods1xKTiRuiRD1Zuwr6q8M+ALH4a6UtvCTc6hcZe6uWHJJ/hUdlHp+Jr1MaLZaN9mks7WK3Vosv5cYXcwZuTjqfeuR8U3yXMkjqeFGBVVJu9kZ04K12YM12GJxTNHszqWprLKM29sQx/2n7D+tY8t20jpFAN00jBUUdya7fT7VNOtYbdTuYcu395j1NOmr6szrS5VZGt0HFQliHHPXP8qh87BPOeaa0vzLj3/lXUcB5HaS/b/D+nTdfPs4yfxQZr5PiHkT3cX9yVlGT6EivqHwTK83gnR/M6xwLHn1A4H6Yr5n1mL7N4k1qHj93dyj8N5rslrEiGkjufhTpi6v4z0tZBlIH+0MD32DP88V9QrgnJB96+aPgtcLH4pyDg/Y5Nv1yP6V9IWdyLiPPO4cHNeVV+LU9OHw6HS6RbNNG0jjKAYjVuRn1qXw/PPe3LWNym+SOZl2+nPH6YqxCFgs028KF4rQ8BqnnXt+i5kmmKqzdAAME/U4NRGHPKxpKXs4XOk1LSIbq6nymRuI+orK/sgWDgqoGDkMByK7VbVSgx26c9PbP+NR3NmJ49uwq2MZIyP0zW9SjJu6OanWilZnMQ2UUoeRlG4n5R6VdtYfLI3dBS6foOow3M/2t4Tbl8xbWJO3HcY9c1vppynA5C9zjH86yVKpLoaurCPU53xC7DR1kwRhnUH2zn+prw/WdSKCUluBnJzX0ZrtgtxpkkAGFKYBH8Poa+OvGGvFNct9Fi4lac/aD/dUZ4+pI/KtJ0nzIyhWXKzvPBdvHdCfUZeZUfy4weiDAJP1OcV2JPzjJ5rifBDeXpc4ByBcHp/uiupExDDJzWqio6I5pScndl1ge2PzpmcyKM44POfamrPn6VGXzIDngZ/lQJaniHwtvP7Q+H1i3QwvJF+RB/rXhXji3Ft4615cYDTlx/wIA/1r174D3YuvBV5COfIuyRz/AHkX/CvMfitD9m8d3x/56wxP/wCOgf0rtexiviLfwqdk8V2ZBwGilX/x0/4V9I6NKwBz618y/DCdU8UWRJ7SD/x019I6dKOMGvMrL3z1KLvE9AlvcaOhXqEI/Krfg7W0h0yxicjc8YYnpnPJrBju0/sWZGxuQMwJ9K4fwx4gMml2zRvuCZUMO654opXTuFazikfStt4hjZAuRipl1qJHysoX8a8StvEDgDaxOa1I9buiPkkjJPqRXcmec0ewLrwYYE4P41KmrxqNzOGP1rySLWb9eT5TD6g0S+I5VG1/lOO1NsR6pea5G6EFh0r4Z8STpJ8UtWnRt0barMgOc45I/pXvmr+Kxpum3V9cSfu7aJpDk4zgcD8TgfjXynp+oSX+rC4nbMs100jH/aZiT/OpvcpI+i/A0udOuxkHFwen+6K6xZhlQVI/GuE8APmwvAeMTj/0GuyjPIJqGhl7d6cU1Hy4BPY/yqIS9s0K22QfQ/yqWM+ZP2c7siy1+2J4DQuB/wB9j/CuY+NqFPG0L9pbJP0ZhWl+z/KI9d1qEH/W2itj6OP/AIqm/Ha3267os+Mbrd0P4Pn+tdhgcX4T1P8AsrWrK5bhI5xv/wB08H+dfS1lelSu05B5Br5SjGC2Oma9S8MfEuGwshBrUcrmFMRvEASwA4BBPX3rhqwctUd9Kajoz2HxP4mXQ/DOp3Ur4JgMcYz1duABXM/Cu6GqaWgDBjGNhHuvHbpxivG/Gvjq88VSorJ9msoj+6hDZ5P8THuf5V6F8D52+x3UsULKyXWGkSToCowCD0/rV06fLHUzq1OaWh9B6ZpsJCnbz6ZDD9QDW4unQFeNPaX3EOf5NWBZSzswLRPt7MFrqtOsp70KLa2uy/8A0zLD+VapGDdxkWhwPjOkynPfySMfrUVz4cjGWW1ni9vMUfzzXRnw1qMKBrkPAv8A08XYUfq1Ubi3tAdk1xBO3TZbHzmP4jj9aGhHg/x4kbS/CtnbW7+Sbq9UOqybiyqpPOOOuDXhOgPtu4c9VuP8K+pfjR4Qn1/wZcf2baus+nut0sI+Z3VQdwIHfaWIA9K+WNFXbeIACc3K4/So2NY6n0X8PJd1nfdgJUP5rXbrcFcAY59hXDeBFWG1vlPO50Jx9DXYI28A5xUsktibLcgc+1PEg3jjjB4/CqYOD1/SnhsOOQQAf5VIz5Q+Bcgi8btGT/rrKRfrgA/0re+PsPl/2FPhSRLKnPf7prj/AIRP9l8e6Yc/61ZIzn3Rq7348QGbRdNkAyY7w8/VD/hXac54uijLVLglCR6VGgIJJ9KdztP0rBnUirLnpX0L8DNLEPhiW6k3qJrpy5XhlAACt7qcHPavBtM059W1e1sVO3znClgM7Vxkn8ga+pdBVdB8lLYNHAI1VAmMoMY47EHuD1olNRsmJQcrtHdWNtOu5rKW6+Xlja3GMe5Q1px3t667ZdS1KRc/dedx+gasWynhu2V7eRY5UORJbkjb9U6r+HFdDHf3pQB547n/AGkVC/8AIN+tNGbJ7HTLmdg8OnG4/wBoh8n6kj+tdNpts6kpI0ULAfNFaL5kg+rZIX8xXOwurnN5elf9iWCaTH4Ela2rd7N0CzXN3dxjpDFH5SfrgD8jTA1reNGm8uEhXHG2MiTyx356Fj3PQV8vfGL4Wp4S8Qya5oUYXRru6SaWBR/x6ux5A9UJ6emcV9GyeJ7W3QwQiLYvS1tTlc/9NJO/0H5Vh3066o//ABMIo7oXDjfE65RlH8OPTHFYTmk1FHTRpSkzyPwVc+Yl9gggMmPyNdjC54ya56x8O/8ACM6zrFmJA8DOksDAdUOcD6jkfhW3Edyjkj605KzsYNNOzLm7FODgkfQ1FjAxmmIDvxnjBqQSPkDwBI1v410OTjAu1BP1OP617B8arcP4QaQdYbuI/nkf1ryfw3FBbalazgl5Y7iNlGOgyMn9K9m+K8ZufBOrcZKBJB+Diu0wPnXbnBHdaVT171HE5ZI8nkDFTrgA54x3rF7nStjrfhrY7vEEs7fdFuQPU5IHH5V70FfyI1YbwB8rA9q8g+E5MxvhhQgkRVJ6k4JI/WvareIsgWLCyf3T0b8PX9fY1bgqkbM9XDUVOnqZzSNDKGUlW7EcEVs2Gs3JAU3cq++8msudOSsybHB6Hofx7fQ4qNIlDEL5iMOeoP8AhXLKjOPwsp4drzO1hvbiMF11O6fP8JlJFLJqDzDFxNJIPRnJH5VzNrG2cvM5Q9AFGf51c3qrARxtIR/fJP6DFSqNV6MFQd9joLScztttULY646D8a2LW6jtkzvEszDhuwHt7e/foK5SJ7maHfKwitQQN83EYPoEX759v0rQtk3Sbd8xYkE7hmRz6kDhR6L274rspUIwd+p6FKgoa9SPxGMvDcrnvGT685/xqlatuVc1q6qVuNOOzASJ1PynI9MA9+p9qyITjp0rOqvfPDxceWszQblfwqNch/bBoV88Uw8SDHXBrE5D/2Q==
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
        local value2 = lookup[char2]
        local value3 = char3 == 61 and 0 or lookup[char3]
        local value4 = char4 == 61 and 0 or lookup[char4]
        local paddedThird = char3 == 61
        local paddedFourth = char4 == 61
        if value1 == nil or value2 == nil or value3 == nil or value4 == nil
            or (paddedThird and not paddedFourth)
            or ((paddedThird or paddedFourth) and index + 3 ~= #compact) then
            error("Invalid bundled avatar data")
        end

        local firstByte = value1 * 4 + math.floor(value2 / 16)
        local secondByte = (value2 % 16) * 16 + math.floor(value3 / 4)
        local thirdByte = (value3 % 4) * 64 + value4
        outputIndex += 1
        if paddedThird then
            output[outputIndex] = string.char(firstByte)
        elseif paddedFourth then
            output[outputIndex] = string.char(firstByte, secondByte)
        else
            output[outputIndex] = string.char(firstByte, secondByte, thirdByte)
        end
    end

    return table.concat(output)
end

local function installYuiAvatar()
    if type(writefile) ~= "function" then
        return false
    end

    if type(YUI_AVATAR_BASE64) == "string" and YUI_AVATAR_BASE64:match("%S") then
        local decodeOk, imageBytes = pcall(decodeYuiAvatarBase64, YUI_AVATAR_BASE64)
        if decodeOk and type(imageBytes) == "string" and #imageBytes > 0 then
            local writeOk = pcall(writefile, YUI_AVATAR_FILE, imageBytes)
            if writeOk then
                return true
            end
        end
    end

    if type(isfile) == "function" then
        local existsOk, exists = pcall(isfile, YUI_AVATAR_FILE)
        if existsOk and exists then
            return true
        end
    end

    return false
end

pcall(installYuiAvatar)

----------------------------------------------------------------
-- Universal Executor & Service Bridge
----------------------------------------------------------------
local Env = (type(getgenv) == "function" and getgenv()) or _G
for _, oldKey in ipairs({
    "YuiHubPlainUI", "YuiHubEA", "__YUI_HUB_CLEANUP"
}) do
    if Env[oldKey] then
        pcall(Env[oldKey])
        Env[oldKey] = nil
    end
end
Env.__YUI_HUB_LOADED = true
Env.__YUI_WT_NAMECALL_HANDLER = nil
Env.__YUI_WT_INDEX_HANDLER = nil
Env.__YUI_WT_NC_PLANNER = nil
Env.__YUI_WT_INDEX_PLANNER = nil
Env.__YUI_WT_LIVE_REFS = nil
Env.__YUI_WT_LIVE_REFS_V10 = nil
Env.__YUI_WT_LIVE_REFS_V11 = nil
Env.__YUI_AC_HANDLER = nil
Env.__YUI_ROCKET_HANDLER = nil

if Env.sneeky_silent_aim == nil then Env.sneeky_silent_aim = true end
if Env.sneeky_fov_size == nil then Env.sneeky_fov_size = 140 end
if Env.sneeky_wallcheck == nil then Env.sneeky_wallcheck = true end
if Env.sneeky_wallbang == nil then Env.sneeky_wallbang = false end
if Env.sneeky_fov_toggle == nil then Env.sneeky_fov_toggle = true end
if Env.sneeky_esp == nil then Env.sneeky_esp = true end
if Env.sneeky_vehicle_esp == nil then Env.sneeky_vehicle_esp = true end
if Env.sneeky_vehicle_esp_cat_colors == nil then Env.sneeky_vehicle_esp_cat_colors = false end

local cloneref = (type(cloneref) == "function" and cloneref)
    or (type(clonereference) == "function" and clonereference)
    or function(inst) return inst end

local clonefunction = (type(clonefunction) == "function" and clonefunction)
    or function(f) return f end

local newcclosure = (type(newcclosure) == "function" and newcclosure)
    or clonefunction

local hookfunction = (type(hookfunction) == "function" and hookfunction)
    or (type(replaceclosure) == "function" and replaceclosure)
    or nil

local checkcaller = (type(checkcaller) == "function" and checkcaller)
    or function() return false end

local getnamecallmethod = (type(getnamecallmethod) == "function" and getnamecallmethod)
    or nil

local setnamecallmethod = (type(setnamecallmethod) == "function" and setnamecallmethod)
    or nil

local hookmetamethod = (type(hookmetamethod) == "function" and hookmetamethod)
    or nil

local getrawmetatable = (type(getrawmetatable) == "function" and getrawmetatable)
    or (debug and type(debug.getmetatable) == "function" and debug.getmetatable)
    or nil

local setreadonly = (type(setreadonly) == "function" and setreadonly)
    or (make_writeable and function(t, ro) if ro and make_readonly then make_readonly(t) elseif not ro then make_writeable(t) end end)
    or nil

local getUpvaluesFn = (type(getupvalues) == "function" and getupvalues)
    or (debug and type(debug.getupvalues) == "function" and debug.getupvalues)
    or nil

local setUpvalueFn = (type(setupvalue) == "function" and setupvalue)
    or (debug and type(debug.setupvalue) == "function" and debug.setupvalue)
    or nil

local getConstantsFn = (type(getconstants) == "function" and getconstants)
    or (debug and type(debug.getconstants) == "function" and debug.getconstants)
    or nil

local isLClosureFn = (type(islclosure) == "function" and islclosure)
    or (debug and type(debug.info) == "function" and function(fn)
        local ok, srcStr = pcall(debug.info, fn, "s")
        return ok and srcStr ~= "[C]"
    end)
    or nil

local isOurClosureFn = (type(isexecutorclosure) == "function" and isexecutorclosure)
    or (type(is_synapse_function) == "function" and is_synapse_function)
    or (type(isourclosure) == "function" and isourclosure)
    or nil

local function safeHookMetamethod(obj, method, fn)
    if hookmetamethod then
        local ok, orig = pcall(hookmetamethod, obj, method, newcclosure(fn))
        if ok and type(orig) == "function" then
            return orig
        end
    end
    if getrawmetatable and hookfunction then
        local okMt, mt = pcall(getrawmetatable, obj)
        if okMt and type(mt) == "table" and type(mt[method]) == "function" then
            if setreadonly then pcall(setreadonly, mt, false) end
            local okH, orig = pcall(hookfunction, mt[method], newcclosure(fn))
            if setreadonly then pcall(setreadonly, mt, true) end
            if okH and type(orig) == "function" then
                return orig
            end
        end
    end
    return nil
end

local function SafeService(name)
    local ok, svc = pcall(function() return cloneref(game:GetService(name)) end)
    return (ok and svc) or game:GetService(name)
end

local Services = {
    Players           = SafeService("Players"),
    UIS               = SafeService("UserInputService"),
    TweenService      = SafeService("TweenService"),
    RunService        = SafeService("RunService"),
    Lighting          = SafeService("Lighting"),
    Stats             = SafeService("Stats"),
    HttpService       = SafeService("HttpService"),
    Marketplace       = SafeService("MarketplaceService"),
    ReplicatedStorage = SafeService("ReplicatedStorage"),
    GuiService        = SafeService("GuiService"),
    TextChatService   = SafeService("TextChatService"),
}

local Players           = Services.Players
local UIS               = Services.UIS
local TweenService      = Services.TweenService
local RunService        = Services.RunService
local Lighting          = Services.Lighting
local Stats             = Services.Stats
local HttpService       = Services.HttpService
local ReplicatedStorage = Services.ReplicatedStorage
local GuiService        = Services.GuiService
local TextChatService   = Services.TextChatService
local Player            = Players.LocalPlayer or Players.PlayerAdded:Wait()

local M = {
    clock  = os.clock,
    floor  = math.floor,
    ceil   = math.ceil,
    min    = math.min,
    max    = math.max,
    clamp  = math.clamp,
    abs    = math.abs,
    sin    = math.sin,
    cos    = math.cos,
    pi     = math.pi,
    sqrt   = math.sqrt,
    log10  = math.log10,
    huge   = math.huge,
    fmtStr = string.format,
}

local function parseFovInput(rawText)
    if type(rawText) == "number" then
        if rawText ~= rawText or rawText < 0 then return nil end
        return rawText
    end
    if type(rawText) ~= "string" then return nil end
    local trimmed = rawText:match("^%s*(.-)%s*$"):lower()
    if trimmed == "" then return nil end
    if trimmed == "inf" or trimmed == "infinite" or trimmed == "infinity" or trimmed == "math.huge" then
        return math.huge
    end
    local num = tonumber(trimmed)
    if num and num == num and num >= 0 then
        return num
    end
    return nil
end

local function formatFovValue(val)
    if type(val) ~= "number" or val ~= val then
        return "140"
    end
    if val == math.huge or val >= 1e9 then
        return "inf"
    end
    return tostring(M.floor(val * 100 + 0.5) / 100)
end

----------------------------------------------------------------
-- Core State & UI Runtime
----------------------------------------------------------------
local Core = {}
local GameInfo = {
    placeId     = game.PlaceId,
    gameId      = game.GameId,
    jobId       = game.JobId,
    creatorType = tostring(game.CreatorType.Name),
    creatorId   = game.CreatorId,
    gameName    = "Fetching Place Info...",
    creatorName = "Unknown",
    fetched     = false,
}

local OriginalState = {
    GlobalShadows = Lighting.GlobalShadows,
    FogStart = Lighting.FogStart,
    FogEnd = Lighting.FogEnd,
    Brightness = Lighting.Brightness,
    ClockTime = Lighting.ClockTime,
    OutdoorAmbient = Lighting.OutdoorAmbient,
    Ambient = Lighting.Ambient,
    EnvironmentDiffuseScale = Lighting.EnvironmentDiffuseScale,
    EnvironmentSpecularScale = Lighting.EnvironmentSpecularScale,
    QualityLevel = Enum.QualityLevel.Automatic,
    SavedQualityLevel = Enum.SavedQualitySetting.Automatic,
    FramerateCap = 60,
    VSync = true,
    IncomingReplicationLag = 0,
    AllowSleep = true,
    PhysicsEnvironmentalThrottle = nil,
    InterpolationThrottling = nil,
    EagerBulkExecution = nil,
    WaterWaveSize = 0.15,
    WaterWaveSpeed = 10,
    WaterReflectance = 1,
    WaterTransparency = 0.3,
    Decoration = true,
    Atmospheres = {},
    Clouds = {},
    ModifiedFFlags = {},
    WalkSpeed = 16,
    Captured = false,
}

local DefaultConfig = {
    KorbloxRight     = false,
    Headless         = false,
    HideNameEnabled  = false,
    HideNameAlias    = "ANONYMOUS",

    GunFireRateEnabled    = false,
    GunFireRateSafeDmg    = true,
    GunFireRateValue      = 1200,
    GunBulletSpeedEnabled = false,
    GunBulletSpeedValue   = 5000,
    GunRangeEnabled       = false,
    GunRangeValue         = math.huge,
    GunNoRecoil           = false,
    GunNoSpread           = false,
    GunNoDrop             = false,
    GunNoOverheat         = false,
    GunInfAmmo            = false,

    VehicleESPSkipOwn     = true,

    ScriptZeroLag    = true,
    AIPerfMode       = false,
    FPSBoost         = false,
    Disable3DRender  = false,
    RemoveFog        = false,
    PingBoost        = false,
    FPSCap           = 120,
    CycleJump        = 1,
    CycleRate        = 100,

    FlyEnabled       = false,
    FlySpeed         = 80,
    WalkOnWater      = false,
    WalkSpeedEnabled = false,
    WalkSpeedValue   = 100,

    Active           = true,
    Minimized        = false,
}

local Config = {}
for k, v in pairs(DefaultConfig) do Config[k] = v end

local Runtime = {
    Gen               = 1,
    conns             = {},
    combatConns       = {},
    UI                = {},
    Pages             = {},
    TabButtons        = {},
    RGBLightningItems = {},
    activeTabName     = "Main",
    MeowSounds        = {},
    SoundContainer    = nil,
    FovDraw           = nil,
    ESP               = {
        Gui       = nil,
        Entries   = {},
        Conn      = nil,
        LeaveConn = nil,
    },
    VehicleESP        = {
        Folder   = nil,
        Pool     = {},
        Tracked  = {},
        Conns    = {},
        CamConn  = nil,
        StepConn = nil,
    },
    HookStatus        = "Pending...",
}

do
    local function getStealthParent()
        if type(gethui) == "function" then
            local ok, hui = pcall(gethui)
            if ok and hui then return hui end
        end
        if type(get_hidden_gui) == "function" then
            local ok, hui = pcall(get_hidden_gui)
            if ok and hui then return hui end
        end
        local okCore, core = pcall(function() return SafeService("CoreGui") end)
        if okCore and core then return core:FindFirstChild("RobloxGui") or core end
        return Player:WaitForChild("PlayerGui")
    end

    Core.StealthRoot = getStealthParent()
    Core.IsInPlayerGui = (Core.StealthRoot == Player:FindFirstChildOfClass("PlayerGui"))

    function Core.getDisplayOrder(coreOrder, playerGuiOrder)
        if Core.IsInPlayerGui then
            return playerGuiOrder
        end
        return coreOrder
    end

    function Core.randomGuidName()
        local ok, id = pcall(function() return HttpService:GenerateGUID(false):sub(1, 12) end)
        return (ok and ("AX_" .. id)) or ("AX_" .. tostring(math.random(100000, 999999)))
    end

    function Core.protectGui(gui)
        pcall(function()
            if syn and syn.protect_gui and not gethui then
                syn.protect_gui(gui)
            elseif type(protect_gui) == "function" and not gethui then
                protect_gui(gui)
            end
        end)
        gui.Name = Core.randomGuidName()
        gui.Parent = Core.StealthRoot
        return gui
    end

    function Core.detectExecutor()
        if type(identifyexecutor) == "function" then
            local ok, name, ver = pcall(identifyexecutor)
            if ok and name then
                return tostring(name) .. (ver and (" " .. tostring(ver)) or "")
            end
        end
        if type(getexecutorname) == "function" then
            local ok, name = pcall(getexecutorname)
            if ok and name then
                return tostring(name)
            end
        end
        return "Universal Executor"
    end
    Core.ExecutorName = Core.detectExecutor()

    function Core.track(c)
        if c then
            Runtime.conns[#Runtime.conns + 1] = c
        end
        return c
    end

    function Core.trackCombat(c)
        if c then
            Runtime.combatConns[#Runtime.combatConns + 1] = c
        end
        return c
    end

    function Core.fetchGameMetadata()
        if GameInfo.fetched then return end
        local ok, info = pcall(function()
            return Services.Marketplace:GetProductInfo(game.PlaceId)
        end)
        if ok and type(info) == "table" then
            GameInfo.fetched = true
            if info.Name and info.Name ~= "" then
                GameInfo.gameName = tostring(info.Name)
            end
            if type(info.Creator) == "table" and info.Creator.Name then
                GameInfo.creatorName = tostring(info.Creator.Name)
            end
        else
            GameInfo.gameName = "Place #" .. tostring(game.PlaceId)
        end
    end

    function Core.makeWindowDraggable(frame, dragZones, trackGlobalConnFn)
        local wDrag, wInput, wStart, wPos = false, nil, nil, nil
        local cList = {}
        for _, z in ipairs(dragZones) do
            local c0 = z.InputBegan:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                    wDrag = true
                    wInput = input
                    wStart = Vector2.new(input.Position.X, input.Position.Y)
                    wPos = frame.Position
                end
            end)
            cList[#cList + 1] = c0
        end
        local c1 = UIS.InputChanged:Connect(function(input)
            if not wDrag or not frame.Parent then return end
            if input == wInput or input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
                local d = Vector2.new(input.Position.X, input.Position.Y) - wStart
                frame.Position = UDim2.new(wPos.X.Scale, wPos.X.Offset + d.X, wPos.Y.Scale, wPos.Y.Offset + d.Y)
            end
        end)
        local c2 = UIS.InputEnded:Connect(function(input)
            if wDrag and (input == wInput or input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
                wDrag = false
                wInput = nil
            end
        end)
        if trackGlobalConnFn then
            for _, c in ipairs(cList) do trackGlobalConnFn(c) end
            trackGlobalConnFn(c1)
            trackGlobalConnFn(c2)
        end
        return c1, c2
    end

    function OriginalState.saveFFlag(flagName)
        if OriginalState.ModifiedFFlags[flagName] ~= nil then return end
        local known, cur = false, nil
        local gff = (Env and Env.getfflag) or (getfenv and getfenv().getfflag)
        if type(gff) == "function" then
            local ok, val = pcall(gff, flagName)
            local s = (ok and val ~= nil) and tostring(val) or ""
            if s ~= "" then
                known = true
                cur = s
            end
        end
        OriginalState.ModifiedFFlags[flagName] = {known = known, orig = cur}
    end

    function OriginalState.captureOnce()
        if OriginalState.Captured then return end
        OriginalState.Captured = true
        pcall(function() OriginalState.QualityLevel = settings().Rendering.QualityLevel end)
        pcall(function()
            local ugs = UserSettings():GetService("UserGameSettings")
            OriginalState.SavedQualityLevel = ugs.SavedQualityLevel
            OriginalState.FramerateCap = ugs.FramerateCap
            OriginalState.VSync = ugs.VSync
        end)
        pcall(function() OriginalState.IncomingReplicationLag = settings().Network.IncomingReplicationLag end)
        pcall(function() OriginalState.AllowSleep = settings().Physics.AllowSleep end)
        pcall(function() OriginalState.PhysicsEnvironmentalThrottle = settings().Physics.PhysicsEnvironmentalThrottle end)
        pcall(function() OriginalState.InterpolationThrottling = workspace.InterpolationThrottling end)
        pcall(function() OriginalState.EagerBulkExecution = settings().Rendering.EagerBulkExecution end)
        pcall(function()
            local terrain = workspace:FindFirstChildOfClass("Terrain")
            if terrain then
                OriginalState.WaterWaveSize = terrain.WaterWaveSize
                OriginalState.WaterWaveSpeed = terrain.WaterWaveSpeed
                OriginalState.WaterReflectance = terrain.WaterReflectance
                OriginalState.WaterTransparency = terrain.WaterTransparency
                pcall(function() OriginalState.Decoration = terrain.Decoration end)
            end
        end)
        for _, child in ipairs(Lighting:GetChildren()) do
            if child:IsA("Atmosphere") then
                OriginalState.Atmospheres[child] = {Density = child.Density, Haze = child.Haze, Offset = child.Offset, Glare = child.Glare}
            end
        end
    end
    OriginalState.captureOnce()

    local SuffixMap = {}
    local SuffixPairs = {
        {"K",3},{"M",6},{"B",9},{"T",12},{"Qa",15},{"Qi",18},{"Sx",21},{"Sp",24},{"Oc",27},
        {"No",30},{"Dc",33},{"Ud",36},{"Dd",39},{"Td",42},{"Qad",45},{"Qid",48},{"Sxd",51},
        {"Spd",54},{"Ocd",57},{"Nod",60},{"Vg",63},{"Ce",303}
    }
    for _, p in ipairs(SuffixPairs) do SuffixMap[p[1]:lower()] = p[2] end
    local Suffixes = {"","K","M","B","T","Qa","Qi","Sx","Sp","Oc","No","Dc","Ud","Dd","Td","Qad","Qid","Sxd","Spd","Ocd","Nod","Vg"}

    function Core.parseSmartInput(rawInput)
        local trimmed = tostring(rawInput or "0"):gsub("^%s+", ""):gsub("%s+$", "")
        local lowTrim = trimmed:lower()
        local hadOpenTag = false
        if lowTrim:sub(-6) == "[open]" then
            local before = trimmed:sub(1, #trimmed - 6):gsub("%s+$", "")
            if before ~= "" then
                trimmed = before
                hadOpenTag = true
            end
        end
        if trimmed:match("^[%+%-]?[%d,]*%.?%d+[a-zA-Z%%]*%s*%b()$") then
            trimmed = trimmed:gsub("%s*%b()$", "")
        end
        local clean = trimmed:gsub("%s+", ""):gsub(",", "")
        if clean == "" then clean = "0" end
        local low = clean:lower()

        if low == "nan" then
            return {num = 0 / 0, isNaN = true, isInf = false, isPercent = false, pct = 0, opensLimit = false}
        end
        if low == "inf" or low == "infinite" or low == "infinity" then
            return {num = M.huge, isNaN = false, isInf = true, isPercent = false, pct = 100, opensLimit = true}
        end
        local pctNum = low:match("^([%+%-]?%d*%.?%d+)%%$")
        if pctNum then
            local p = M.max(0, tonumber(pctNum) or 0)
            local openL = (p >= 100) or hadOpenTag
            return {num = p, isNaN = false, isInf = openL, isPercent = true, pct = p, opensLimit = openL}
        end
        local numPart, sufPart = clean:match("^([%+%-]?%d*%.?%d+)([a-zA-Z]*)$")
        if not numPart then
            return {num = 0, isNaN = false, isInf = false, isPercent = false, pct = 0, opensLimit = false, invalid = true}
        end
        local exp = (sufPart ~= "" and SuffixMap[sufPart:lower()]) or 0
        local val = M.max(0, tonumber(numPart) or 0) * (10 ^ exp)
        local openL = (val == M.huge) or hadOpenTag
        return {num = val, isNaN = false, isInf = (val == M.huge), isPercent = false, pct = 0, opensLimit = openL}
    end

    function Core.fmt(n)
        n = tonumber(n) or 0
        if n ~= n then return "NaN" end
        if n == M.huge then return "Inf" end
        local sign = n < 0 and "-" or ""
        n = M.abs(n)
        if n < 1000 then
            return (n % 1 == 0) and (sign .. tostring(n)) or M.fmtStr("%s%.2f", sign, n)
        end
        local i = M.min(M.floor(M.log10(n) / 3), #Suffixes - 1)
        local v = n / (10 ^ (i * 3))
        if v >= 999.995 and i < #Suffixes - 1 then i += 1; v = n / (10 ^ (i * 3)) end
        return M.fmtStr("%s%.2f%s", sign, v, Suffixes[i + 1])
    end

    function Core.fmtCompact(n)
        n = tonumber(n) or 0
        if n ~= n or n <= 0 then return "0" end
        if n == M.huge then return "Inf" end
        if n < 1000 then
            if n >= 100 or n % 1 == 0 then return tostring(M.floor(n + 0.5)) end
            if n >= 10 then return M.fmtStr("%.1f", n):gsub("%.0$", "") end
            return M.fmtStr("%.2f", n):gsub("0+$", ""):gsub("%.$", "")
        end
        local i = M.min(M.floor(M.log10(n) / 3), #Suffixes - 1)
        local v = n / (10 ^ (i * 3))
        if v >= 999.95 and i < #Suffixes - 1 then i += 1; v = n / (10 ^ (i * 3)) end
        local numStr = (v >= 100) and M.fmtStr("%.0f", v) or M.fmtStr("%.1f", v):gsub("%.0$", "")
        return numStr .. Suffixes[i + 1]
    end

    -- Soft Sakura Meow SFX (optional local wav if writefile + getcustomasset exist)
    Runtime.SoundContainer = Instance.new("ScreenGui")
    Runtime.SoundContainer.ResetOnSpawn = false
    Core.protectGui(Runtime.SoundContainer)

    local function buildMeowWav(pitchShift)
        local RATE, DUR = 11025, 0.36
        local N = M.floor(RATE * DUR)
        local function smooth(t) return t * t * (3 - 2 * t) end
        local function pitch(t)
            if t < 0.28 then return (470 * pitchShift) + ((950 - 470) * pitchShift) * smooth(t / 0.28) end
            return (950 * pitchShift) + ((520 - 950) * pitchShift) * smooth((t - 0.28) / 0.72)
        end
        local p1, p2, pcm, peak = 0, 0, table.create(N), 0
        for i = 0, N - 1 do
            local f0 = pitch((i / RATE) / DUR)
            p1 += 2 * math.pi * f0 / RATE
            p2 += 2 * math.pi * (f0 * 1.498) / RATE
            local s = (M.sin(p1) * 0.72 + M.sin(p2) * 0.28) * (M.sin(math.pi * (i / N)) ^ 0.45)
            pcm[i + 1] = s
            if M.abs(s) > peak then peak = M.abs(s) end
        end
        local gain = peak > 0 and (0.90 / peak) or 1
        local bytes = table.create(N)
        for i = 1, N do
            local v = M.floor(M.clamp(pcm[i] * gain, -1, 1) * 32767)
            if v < 0 then v += 65536 end
            bytes[i] = string.char(v % 256, M.floor(v / 256))
        end
        local data = table.concat(bytes)
        local function le32(n) return string.char(n % 256, M.floor(n / 256) % 256, M.floor(n / 65536) % 256, M.floor(n / 16777216) % 256) end
        local function le16(n) return string.char(n % 256, M.floor(n / 256) % 256) end
        return "RIFF" .. le32(36 + #data) .. "WAVEfmt " .. le32(16) .. le16(1) .. le16(1) .. le32(RATE)
            .. le32(RATE * 2) .. le16(2) .. le16(16) .. "data" .. le32(#data) .. data
    end

    task.spawn(function()
        pcall(function()
            local getAsset = (type(getcustomasset) == "function" and getcustomasset)
                or (type(getsynasset) == "function" and getsynasset)
                or nil
            if type(writefile) == "function" and getAsset then
                for _, f in ipairs({
                    {name = "yui_sakura_meow1.wav", shift = 1.00},
                    {name = "yui_sakura_meow2.wav", shift = 1.09},
                }) do
                    if type(isfile) ~= "function" or not isfile(f.name) then
                        pcall(writefile, f.name, buildMeowWav(f.shift))
                    end
                    if type(isfile) ~= "function" or isfile(f.name) then
                        local okA, asset = pcall(getAsset, f.name)
                        if okA and asset then
                            local s = Instance.new("Sound")
                            s.Name = Core.randomGuidName()
                            s.SoundId = asset
                            s.Volume = 0.75
                            s.Parent = Runtime.SoundContainer
                            table.insert(Runtime.MeowSounds, s)
                        end
                    end
                end
            end
        end)
    end)

    function Core.playMeowSFX()
        if #Runtime.MeowSounds > 0 then
            local s = Runtime.MeowSounds[math.random(1, #Runtime.MeowSounds)]
            pcall(function()
                s.TimePosition = 0
                s:Play()
            end)
        end
    end
end

----------------------------------------------------------------
-- Theme & Cyber-Sakura UI Construction Primitives
----------------------------------------------------------------
local Theme = {
    Bg           = Color3.fromRGB(11, 9, 17),
    BgGlass      = Color3.fromRGB(17, 13, 26),
    Header       = Color3.fromRGB(32, 16, 44),
    HeaderAccent = Color3.fromRGB(255, 92, 162),
    SakuraPink   = Color3.fromRGB(255, 138, 194),
    SakuraSoft   = Color3.fromRGB(255, 182, 217),
    CyberCyan    = Color3.fromRGB(92, 242, 214),
    TabBar       = Color3.fromRGB(16, 12, 24),
    TabPill      = Color3.fromRGB(235, 68, 138),
    Panel        = Color3.fromRGB(15, 11, 23),
    Card         = Color3.fromRGB(24, 18, 36),
    SwitchOff    = Color3.fromRGB(44, 34, 62),
    SwitchOn     = Color3.fromRGB(240, 72, 145),
    Green        = Color3.fromRGB(88, 245, 158),
    Red          = Color3.fromRGB(242, 74, 96),
    ThreatRed    = Color3.fromRGB(255, 36, 66),
    Yellow       = Color3.fromRGB(255, 210, 92),
    Text         = Color3.fromRGB(248, 244, 255),
    Muted        = Color3.fromRGB(166, 152, 188),
    Stroke       = Color3.fromRGB(84, 52, 118),
}

local UILib = {}
do
    local RGBSeq = ColorSequence.new({
        ColorSequenceKeypoint.new(0.00, Color3.fromRGB(255, 45, 95)),
        ColorSequenceKeypoint.new(0.17, Color3.fromRGB(255, 220, 40)),
        ColorSequenceKeypoint.new(0.33, Color3.fromRGB(55, 255, 135)),
        ColorSequenceKeypoint.new(0.50, Color3.fromRGB(45, 245, 255)),
        ColorSequenceKeypoint.new(0.67, Color3.fromRGB(95, 115, 255)),
        ColorSequenceKeypoint.new(0.83, Color3.fromRGB(245, 65, 255)),
        ColorSequenceKeypoint.new(1.00, Color3.fromRGB(255, 45, 95)),
    })

    function UILib.new(class, props, parent)
        local inst = Instance.new(class)
        for k, v in pairs(props) do
            inst[k] = v
        end
        if parent then
            inst.Parent = parent
        end
        return inst
    end

    function UILib.corner(p, r)
        return UILib.new("UICorner", {CornerRadius = r or UDim.new(0, 8)}, p)
    end

    function UILib.stroke(p, col, th, tr)
        return UILib.new("UIStroke", {Color = col or Theme.Stroke, Thickness = th or 1, Transparency = tr or 0}, p)
    end

    function UILib.gradient(p, c1, c2, rot)
        return UILib.new("UIGradient", {Color = ColorSequence.new(c1, c2), Rotation = rot or 0}, p)
    end

    function UILib.attachRGBLightning(targetInst, thickness, baseTransparency, activeTransparency, phaseOffset, pageTag)
        local st = UILib.new("UIStroke", {
            Color = Color3.new(1, 1, 1),
            Thickness = thickness or 1.4,
            Transparency = baseTransparency or 0.28,
            ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        }, targetInst)
        local grad = UILib.new("UIGradient", {Color = RGBSeq, Rotation = (phaseOffset or 0) % 360}, st)
        local item = {
            stroke      = st,
            grad        = grad,
            baseTrans   = baseTransparency or 0.28,
            activeTrans = activeTransparency or 0.02,
            isActive    = false,
            phase       = phaseOffset or 0,
            pageTag     = pageTag,
        }
        Runtime.RGBLightningItems[#Runtime.RGBLightningItems + 1] = item
        return item
    end

    function UILib.attachPressSpring(btn)
        local sc = UILib.new("UIScale", {Scale = 1}, btn)
        btn.MouseButton1Down:Connect(function()
            TweenService:Create(sc, TweenInfo.new(0.09, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Scale = 0.94}):Play()
        end)
        local function restore()
            TweenService:Create(sc, TweenInfo.new(0.18, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Scale = 1}):Play()
        end
        btn.MouseButton1Up:Connect(restore)
        btn.MouseLeave:Connect(restore)
    end

    -- Floating Circular Avatar Toggle Button (Uses YUI_AVATAR_BASE64 -> yui_avatar.jpg)
    function UILib.createOpenButton(UI)
        UI.OpenButton = UILib.new("TextButton", {
            Size = UDim2.fromOffset(52, 52),
            Position = UDim2.new(0, 16, 0.38, 0),
            BackgroundColor3 = Theme.BgGlass,
            Text = "",
            AutoButtonColor = false,
            ClipsDescendants = true,
        }, UI.ToggleGui)
        UILib.corner(UI.OpenButton, UDim.new(1, 0))
        UILib.attachRGBLightning(UI.OpenButton, 2.4, 0.08, 0.0, 0, "_ALWAYS").isActive = true
        UILib.attachPressSpring(UI.OpenButton)

        local AvatarMask = UILib.new("Frame", {
            Size = UDim2.new(1, -4, 1, -4),
            Position = UDim2.fromOffset(2, 2),
            BackgroundTransparency = 1,
            ClipsDescendants = true,
        }, UI.OpenButton)
        UILib.corner(AvatarMask, UDim.new(1, 0))

        UI.Avatar = UILib.new("ImageLabel", {
            Size = UDim2.new(1, 0, 1, 0),
            BackgroundTransparency = 1,
            ScaleType = Enum.ScaleType.Crop,
            Image = "",
        }, AvatarMask)
        UILib.corner(UI.Avatar, UDim.new(1, 0))

        local loadedCustom = false
        pcall(function()
            local getAsset = (type(getcustomasset) == "function" and getcustomasset)
                or (type(getsynasset) == "function" and getsynasset)
                or nil
            if getAsset and (type(isfile) ~= "function" or isfile(YUI_AVATAR_FILE)) then
                local id = getAsset(YUI_AVATAR_FILE)
                if type(id) == "string" and id ~= "" then
                    UI.Avatar.Image = id
                    loadedCustom = true
                end
            end
        end)

        if not loadedCustom then
            local FallbackLbl = UILib.new("TextLabel", {
                Size = UDim2.new(1, 0, 1, 0),
                BackgroundTransparency = 1,
                Text = "YUI\n♡",
                TextColor3 = Theme.SakuraSoft,
                Font = Enum.Font.GothamBold,
                TextSize = 11,
            }, AvatarMask)
            UI.FallbackAvatarText = FallbackLbl
        end

        local lastToggleT = 0
        local function triggerHubToggle()
            local now = M.clock()
            if (now - lastToggleT) < 0.08 then return end
            lastToggleT = now
            Core.playMeowSFX()
            if UI.Main then
                local vis = not UI.Main.Visible
                UI.Main.Visible = vis
                if vis and UI.MainScale then
                    local baseS = UI.BaseWindowScale or 1
                    UI.MainScale.Scale = baseS * 0.90
                    TweenService:Create(UI.MainScale, TweenInfo.new(0.24, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Scale = baseS}):Play()
                end
            end
        end

        local function isBracketToggleKey(input)
            if input.KeyCode == Enum.KeyCode.LeftBracket then
                return true
            end
            if input.UserInputType == Enum.UserInputType.Keyboard then
                local okS, keyStr = pcall(UIS.GetStringForKeyCode, UIS, input.KeyCode)
                if okS and (keyStr == "{" or keyStr == "[") then
                    return true
                end
            end
            return false
        end

        Core.track(UIS.InputBegan:Connect(function(input)
            if not (Config.Active and UI.Main and UI.Main.Parent) then return end
            if UIS:GetFocusedTextBox() ~= nil then return end
            if isBracketToggleKey(input) then
                triggerHubToggle()
            end
        end))

        local dragging, activeInput, dragStartPos, buttonStartPos, moved = false, nil, nil, nil, false
        UI.OpenButton.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                dragging = true
                activeInput = input
                dragStartPos = Vector2.new(input.Position.X, input.Position.Y)
                buttonStartPos = UI.OpenButton.Position
                moved = false
            end
        end)
        Core.track(UIS.InputChanged:Connect(function(input)
            if not dragging then return end
            if input == activeInput or input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
                local d = Vector2.new(input.Position.X, input.Position.Y) - dragStartPos
                if d.Magnitude > 14 then
                    moved = true
                end
                if moved then
                    UI.OpenButton.Position = UDim2.new(
                        buttonStartPos.X.Scale,
                        buttonStartPos.X.Offset + d.X,
                        buttonStartPos.Y.Scale,
                        buttonStartPos.Y.Offset + d.Y
                    )
                end
            end
        end))
        Core.track(UIS.InputEnded:Connect(function(input)
            if dragging and (input == activeInput or input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
                dragging = false
                activeInput = nil
                if not moved then
                    triggerHubToggle()
                end
            end
        end))
    end

    function UILib.startPetalPool(UI, myGen, fullW, fullH)
        local petalPool = {}
        local emojis = {"🌸", "💮", "✨", "🐾", "💖"}
        for idx = 1, 5 do
            petalPool[idx] = UILib.new("TextLabel", {
                Size = UDim2.fromOffset(22, 22),
                BackgroundTransparency = 1,
                Text = emojis[((idx - 1) % #emojis) + 1],
                TextSize = 18,
                TextTransparency = 1,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Visible = false,
                ZIndex = 26,
            }, UI.VFXLayer)
        end
        task.spawn(function()
            local pIdx = 1
            while Config.Active and myGen == Runtime.Gen and UI.Main and UI.Main.Parent do
                if UI.Main.Visible and not Config.Minimized and not Config.FPSBoost and not Config.Disable3DRender and not Config.ScriptZeroLag then
                    local petal = petalPool[pIdx]
                    pIdx = (pIdx % #petalPool) + 1
                    local side = math.random(1, 4)
                    local sx = (side <= 2) and math.random(0, fullW) or ((side == 3) and -8 or fullW + 8)
                    local sy = (side >= 3) and math.random(0, fullH) or ((side == 1) and -8 or fullH + 8)
                    petal.Position = UDim2.fromOffset(sx, sy)
                    petal.TextTransparency = 0.14
                    petal.Rotation = 0
                    petal.Visible = true
                    TweenService:Create(petal, TweenInfo.new(2.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                        Position = UDim2.fromOffset(sx + math.random(-55, 55), sy + ((side == 1) and 75 or -75)),
                        TextTransparency = 1,
                        Rotation = math.random(-140, 140),
                    }):Play()
                    task.wait(0.75)
                else
                    task.wait(1.25)
                end
            end
        end)
    end

    function UILib.startRGBLoop(UI, myGen, mainStrokeGrad, statusLED)
        task.spawn(function()
            local t = 0
            while Config.Active and myGen == Runtime.Gen and UI.Main and UI.Main.Parent do
                local vis = UI.Main.Visible
                local mainVis = vis and not Config.Minimized
                local waitDt = Config.ScriptZeroLag and (mainVis and 0.12 or (vis and 0.45 or 0.50)) or (mainVis and 0.055 or (vis and 0.09 or 0.14))
                t += waitDt
                if vis or not Config.ScriptZeroLag then
                    local baseRot = (t * 165) % 360
                    if vis then
                        mainStrokeGrad.Rotation = (baseRot * 0.85) % 360
                        statusLED.BackgroundTransparency = 0.16 + M.abs(M.sin(t * 2.8)) * 0.48
                    end
                    local activeTab = Runtime.activeTabName
                    local pulseGlow = 0.5 + 0.5 * M.sin(t * 5.0)
                    for i = 1, #Runtime.RGBLightningItems do
                        local item = Runtime.RGBLightningItems[i]
                        if item.stroke and item.stroke.Parent then
                            local isAlways = (item.pageTag == "_ALWAYS")
                            if isAlways or (mainVis and item.pageTag == activeTab) then
                                item.grad.Rotation = (baseRot + item.phase) % 360
                                item.stroke.Transparency = item.isActive
                                    and (item.activeTrans + (1 - pulseGlow) * 0.14)
                                    or item.baseTrans
                            end
                        end
                    end
                end
                task.wait(waitDt)
            end
        end)
    end

    function UILib.createMainChrome(UI, myGen, fullW, fullH, minH, tabCount)
        UI.ToggleGui = UILib.new("ScreenGui", {ResetOnSpawn = false, DisplayOrder = Core.getDisplayOrder(5, 55), IgnoreGuiInset = true})
        Core.protectGui(UI.ToggleGui)
        UI.GUI = UILib.new("ScreenGui", {
            ResetOnSpawn = false,
            DisplayOrder = Core.getDisplayOrder(4, 45),
            IgnoreGuiInset = true,
            ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
        })
        Core.protectGui(UI.GUI)

        UILib.createOpenButton(UI)

        UI.Main = UILib.new("Frame", {
            Size = UDim2.fromOffset(fullW, fullH),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            BackgroundColor3 = Theme.Bg,
            BackgroundTransparency = 0.04,
            BorderSizePixel = 0,
            Visible = true,
            Active = true,
        }, UI.GUI)
        UILib.corner(UI.Main, UDim.new(0, 12))
        UILib.gradient(UI.Main, Color3.fromRGB(16, 12, 26), Color3.fromRGB(9, 7, 15), 135)
        local mainStrokeGrad = UILib.gradient(UILib.stroke(UI.Main, Theme.SakuraPink, 1.8), Theme.SakuraPink, Theme.CyberCyan, 0)

        local vp = (workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize) or Vector2.new(1280, 720)
        UI.BaseWindowScale = M.min(vp.X, vp.Y) < 540 and M.clamp(M.min(vp.X, vp.Y) / 498, 0.72, 1) or 1
        UI.MainScale = UILib.new("UIScale", {Scale = UI.BaseWindowScale * 0.92}, UI.Main)
        TweenService:Create(UI.MainScale, TweenInfo.new(0.28, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Scale = UI.BaseWindowScale}):Play()

        local CyberAccentLine = UILib.new("Frame", {
            Size = UDim2.new(1, -24, 0, 1),
            Position = UDim2.fromOffset(12, 34),
            BackgroundColor3 = Theme.CyberCyan,
            BackgroundTransparency = 0.55,
            BorderSizePixel = 0,
            ZIndex = 6,
        }, UI.Main)
        UILib.gradient(CyberAccentLine, Theme.SakuraPink, Theme.CyberCyan, 0)

        UI.VFXLayer = UILib.new("Frame", {
            Size = UDim2.new(1, 60, 1, 60),
            Position = UDim2.fromOffset(-30, -30),
            BackgroundTransparency = 1,
            ClipsDescendants = false,
            ZIndex = 25,
        }, UI.Main)
        UILib.startPetalPool(UI, myGen, fullW, fullH)

        local Header = UILib.new("Frame", {
            Size = UDim2.new(1, 0, 0, 34),
            BackgroundColor3 = Theme.Header,
            BorderSizePixel = 0,
            ZIndex = 5,
        }, UI.Main)
        UILib.corner(Header, UDim.new(0, 12))
        UILib.gradient(Header, Color3.fromRGB(46, 18, 60), Color3.fromRGB(20, 14, 34), 0)

        local StatusLED = UILib.new("Frame", {
            Size = UDim2.fromOffset(8, 8),
            Position = UDim2.fromOffset(10, 13),
            BackgroundColor3 = Theme.CyberCyan,
            BorderSizePixel = 0,
            ZIndex = 7,
        }, Header)
        UILib.corner(StatusLED, UDim.new(1, 0))

        local dispName = (Player.DisplayName and Player.DisplayName ~= "") and Player.DisplayName or Player.Name
        UILib.new("TextLabel", {
            Size = UDim2.new(1, -145, 1, 0),
            Position = UDim2.fromOffset(23, 0),
            BackgroundTransparency = 1,
            Text = "🌸 Yui Hub  |  WELCOME " .. dispName,
            TextColor3 = Theme.Text,
            Font = Enum.Font.GothamBold,
            TextSize = 11,
            TextXAlignment = Enum.TextXAlignment.Left,
            ZIndex = 6,
        }, Header)

        UILib.new("TextLabel", {
            Size = UDim2.fromOffset(78, 14),
            Position = UDim2.new(1, -138, 0.5, -7),
            BackgroundTransparency = 1,
            Text = "EARLY ACCESS",
            TextColor3 = Theme.CyberCyan,
            Font = Enum.Font.GothamBold,
            TextSize = 8,
            TextXAlignment = Enum.TextXAlignment.Right,
            ZIndex = 6,
        }, Header)

        local MinBtn = UILib.new("TextButton", {
            Size = UDim2.fromOffset(24, 20),
            Position = UDim2.new(1, -56, 0.5, -10),
            BackgroundColor3 = Color3.fromRGB(64, 28, 82),
            Text = "—",
            TextColor3 = Theme.Text,
            Font = Enum.Font.GothamBold,
            TextSize = 10,
            ZIndex = 7,
        }, Header)
        UILib.corner(MinBtn, UDim.new(0, 6))
        UILib.stroke(MinBtn, Theme.SakuraPink, 1, 0.5)
        UILib.attachPressSpring(MinBtn)

        local CloseBtn = UILib.new("TextButton", {
            Size = UDim2.fromOffset(24, 20),
            Position = UDim2.new(1, -28, 0.5, -10),
            BackgroundColor3 = Color3.fromRGB(165, 28, 68),
            Text = "X",
            TextColor3 = Theme.Text,
            Font = Enum.Font.GothamBold,
            TextSize = 10,
            ZIndex = 7,
        }, Header)
        UILib.corner(CloseBtn, UDim.new(0, 6))
        UILib.attachPressSpring(CloseBtn)
        CloseBtn.MouseButton1Click:Connect(function()
            Core.playMeowSFX()
            UI.Main.Visible = false
        end)

        UILib.startRGBLoop(UI, myGen, mainStrokeGrad, StatusLED)

        local edge = 14
        Core.makeWindowDraggable(UI.Main, {
            Header,
            UILib.new("Frame", {Size = UDim2.new(1, 12, 0, edge), Position = UDim2.fromOffset(-6, -6), BackgroundTransparency = 1, Active = true, ZIndex = 6}, UI.Main),
            UILib.new("Frame", {Size = UDim2.new(1, 12, 0, edge), Position = UDim2.new(0, -6, 1, -edge + 6), BackgroundTransparency = 1, Active = true, ZIndex = 15}, UI.Main),
            UILib.new("Frame", {Size = UDim2.new(0, edge, 1, 12), Position = UDim2.fromOffset(-6, -6), BackgroundTransparency = 1, Active = true, ZIndex = 15}, UI.Main),
            UILib.new("Frame", {Size = UDim2.new(0, edge, 1, 12), Position = UDim2.new(1, -edge + 6, 0, -6), BackgroundTransparency = 1, Active = true, ZIndex = 15}, UI.Main),
        }, Core.track)

        UI.TabBar = UILib.new("Frame", {
            Size = UDim2.new(1, -16, 0, 28),
            Position = UDim2.fromOffset(8, 39),
            BackgroundColor3 = Theme.TabBar,
            BorderSizePixel = 0,
            ZIndex = 2,
        }, UI.Main)
        UILib.corner(UI.TabBar, UDim.new(0, 7))
        UILib.stroke(UI.TabBar, Theme.Stroke, 1, 0.35)

        local ActiveTabPill = UILib.new("Frame", {
            Size = UDim2.new(1 / tabCount, -4, 1, -4),
            Position = UDim2.fromOffset(2, 2),
            BackgroundColor3 = Theme.TabPill,
            BorderSizePixel = 0,
            ZIndex = 3,
        }, UI.TabBar)
        UILib.corner(ActiveTabPill, UDim.new(0, 5))
        UILib.gradient(ActiveTabPill, Theme.HeaderAccent, Color3.fromRGB(168, 48, 128), 45)

        local TabBtnHolder = UILib.new("Frame", {
            Size = UDim2.new(1, 0, 1, 0),
            BackgroundTransparency = 1,
            ZIndex = 4,
        }, UI.TabBar)
        UILib.new("UIListLayout", {FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 0)}, TabBtnHolder)

        UI.Content = UILib.new("Frame", {
            Size = UDim2.new(1, -16, 1, -78),
            Position = UDim2.fromOffset(8, 71),
            BackgroundColor3 = Theme.Panel,
            BorderSizePixel = 0,
            ZIndex = 2,
        }, UI.Main)
        UILib.corner(UI.Content, UDim.new(0, 9))
        UILib.stroke(UI.Content, Theme.Stroke, 1, 0.4)

        MinBtn.MouseButton1Click:Connect(function()
            Core.playMeowSFX()
            Config.Minimized = not Config.Minimized
            MinBtn.Text = Config.Minimized and "+" or "—"
            if Config.Minimized then
                UI.TabBar.Visible = false
                UI.Content.Visible = false
                CyberAccentLine.Visible = false
                if UI.KillConfirmTab then UI.KillConfirmTab.Visible = false end
                TweenService:Create(UI.Main, TweenInfo.new(0.22, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Size = UDim2.fromOffset(fullW, minH)}):Play()
            else
                TweenService:Create(UI.Main, TweenInfo.new(0.24, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Size = UDim2.fromOffset(fullW, fullH)}):Play()
                task.delay(0.10, function()
                    if not Config.Minimized and UI.TabBar and UI.Content then
                        UI.TabBar.Visible = true
                        UI.Content.Visible = true
                        CyberAccentLine.Visible = true
                    end
                end)
            end
        end)

        return ActiveTabPill, TabBtnHolder
    end

    function UILib.createTabPages(UI, Pages, TabButtons, TabNames, TabBtnHolder, ActiveTabPill)
        local function switchTab(tabName)
            Runtime.activeTabName = tabName
            for idx, name in ipairs(TabNames) do
                if name == tabName then
                    TweenService:Create(ActiveTabPill, TweenInfo.new(0.22, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                        Position = UDim2.new((idx - 1) / #TabNames, 2, 0, 2)
                    }):Play()
                    break
                end
            end
            for name, page in pairs(Pages) do
                local isTarget = (name == tabName)
                page.Visible = isTarget
                if isTarget then
                    page.CanvasPosition = Vector2.new(0, 0)
                end
            end
            for name, btn in pairs(TabButtons) do
                TweenService:Create(btn, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    TextColor3 = (name == tabName) and Theme.Text or Theme.Muted
                }):Play()
            end
        end

        for _, tName in ipairs(TabNames) do
            local btn = UILib.new("TextButton", {
                Size = UDim2.new(1 / #TabNames, 0, 1, 0),
                BackgroundTransparency = 1,
                Text = tName,
                TextColor3 = Theme.Muted,
                Font = Enum.Font.GothamBold,
                TextSize = (#TabNames >= 7) and 8 or 9,
                ZIndex = 5,
            }, TabBtnHolder)
            TabButtons[tName] = btn

            local page = UILib.new("ScrollingFrame", {
                Name = tName .. "Page",
                Size = UDim2.new(1, -12, 1, -10),
                Position = UDim2.fromOffset(6, 5),
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                ScrollBarThickness = 3,
                ScrollBarImageColor3 = Theme.SakuraPink,
                AutomaticCanvasSize = Enum.AutomaticSize.Y,
                CanvasSize = UDim2.new(),
                Visible = false,
                ZIndex = 3,
            }, UI.Content)
            UILib.new("UIPadding", {
                PaddingLeft   = UDim.new(0, 4),
                PaddingRight  = UDim.new(0, 4),
                PaddingTop    = UDim.new(0, 4),
                PaddingBottom = UDim.new(0, 4),
            }, page)
            UILib.new("UIListLayout", {Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder}, page)
            Pages[tName] = page

            btn.MouseButton1Click:Connect(function()
                Core.playMeowSFX()
                switchTab(tName)
            end)
        end
        return switchTab
    end
end

----------------------------------------------------------------
-- NEURAL AI SCANNER v5 [UNIVERSAL] — Any-Game Engine & Staff Audit
----------------------------------------------------------------
local ThreatScanner = {
    playerCache = {},
    engineProfile = {
        combatType = "Detecting...",
        hasActiveCast = false,
        hasFastCast = false,
        hasACS = false,
        hasGunSystem = false,
        benchUs = 0,
    },
}

do
    local THREAT_KW = {
        "co-owner", "co owner", "coowner", "game owner", "owner", "founder", "game creator",
        "administrator", "admin", "moderator", "head admin", "head mod", "staff",
        "lead developer", "game developer",
    }

    local WEAPON_TOOL_KW = {
        "flash", "bang", "flashbang", "grenade", "frag", "smoke", "molotov", "c4", "mine",
        "claymore", "rifle", "pistol", "sniper", "shotgun", "smg", "lmg", "rpg", "launcher",
        "missile", "rocket", "gun", "carbine", "ak", "m4", "ar", "glock", "deagle", "mp5",
        "uzi", "knife", "sword", "blade", "melee", "medkit", "bandage", "heal", "armor",
        "vest", "helmet", "shield", "binoculars", "drone", "parachute", "repair", "blowtorch",
        "wrench", "stinger", "javelin", "nuke", "airstrike", "ammo", "turret",
    }

    local ADMIN_TOOL_EXACT = {
        ["btools"]             = true,
        ["building tools"]     = true,
        ["f3x"]                = true,
        ["f3x building tools"] = true,
        ["admin panel"]        = true,
        ["admin tool"]         = true,
        ["admin tools"]        = true,
        ["ban hammer"]         = true,
        ["banhammer"]          = true,
        ["hd admin"]           = true,
        ["adonis"]             = true,
    }

    local function isAdminOnlyTool(item)
        if not item or not item:IsA("Tool") then return false end
        local tn = item.Name:lower():gsub("^%s+", ""):gsub("%s+$", "")
        for _, wkw in ipairs(WEAPON_TOOL_KW) do
            if tn:find(wkw, 1, true) then
                return false
            end
        end
        if item:FindFirstChild("ACS_Modulo") or item:FindFirstChild("GunScript") or item:FindFirstChild("Ammo")
            or item:GetAttribute("Ammo") ~= nil or item:GetAttribute("Damage") ~= nil then
            return false
        end
        return ADMIN_TOOL_EXACT[tn] == true
    end

    local function matchStaffKw(str)
        if not str or str == "" then return nil end
        local low = str:lower()
        for _, kw in ipairs(THREAT_KW) do
            if low:find("%f[%a]" .. kw:gsub("%-", "%%-") .. "%f[%A]") then
                return kw:upper()
            end
        end
        return nil
    end

    function ThreatScanner.detectUniversalEngine()
        local ep = ThreatScanner.engineProfile
        local bfs = ReplicatedStorage:FindFirstChild("BulletFireSystem")
        local fcr = (bfs and bfs:FindFirstChild("FastCastRedux")) or ReplicatedStorage:FindFirstChild("FastCastRedux", true)
        local acMod = fcr and fcr:FindFirstChild("ActiveCast")
        local acsEngine = ReplicatedStorage:FindFirstChild("ACS_Engine") or workspace:FindFirstChild("ACS_WorkSpace", true)
        local gunSys = ReplicatedStorage:FindFirstChild("WeaponsSystem") or ReplicatedStorage:FindFirstChild("GunSystem") or ReplicatedStorage:FindFirstChild("Remotes")

        ep.hasActiveCast = (acMod ~= nil)
        ep.hasFastCast = (fcr ~= nil)
        ep.hasACS = (acsEngine ~= nil)
        ep.hasGunSystem = (gunSys ~= nil)

        if ep.hasActiveCast then
            ep.combatType = "War Tycoon — FastCastRedux / ActiveCast (Head-Only + Wallbang)"
        elseif ep.hasACS then
            ep.combatType = "ACS Engine (Universal Raycast / Visuals)"
        elseif ep.hasFastCast then
            ep.combatType = "FastCast Generic (FOV + Visuals)"
        elseif ep.hasGunSystem then
            ep.combatType = "Custom Gun/Weapon System (Universal)"
        else
            ep.combatType = "Universal Roblox Experience (ESP / Perf / Visuals)"
        end
        return ep
    end

    function ThreatScanner.inspectPlayer(plr, forceFresh)
        if not plr or plr == Player or plr.UserId == Player.UserId or plr.Name == Player.Name then
            return nil
        end
        local uid = plr.UserId
        local cached = (not forceFresh) and ThreatScanner.playerCache[uid] or nil
        if cached and (M.clock() - cached.t < 45) then
            return cached.res
        end

        local reasons, severity = {}, "HIGH"

        if game.CreatorType == Enum.CreatorType.User and game.CreatorId > 0 and uid == game.CreatorId then
            reasons[#reasons + 1] = "Game Owner (CreatorId Match)"
            severity = "CRITICAL"
        end

        -- Instant non-yielding local checks (Attributes, Leaderstats, Overhead Tags, Tools, Team, Name)
        pcall(function()
            for attrName, attrVal in pairs(plr:GetAttributes()) do
                local kLow = tostring(attrName):lower()
                if (kLow:find("admin") or kLow:find("staff") or kLow:find("owner") or kLow:find("mod") or kLow:find("dev") or kLow:find("tester"))
                    and (attrVal == true or (type(attrVal) == "number" and attrVal > 0)) then
                    reasons[#reasons + 1] = M.fmtStr("Attr Flag: %s=%s", tostring(attrName), tostring(attrVal))
                elseif type(attrVal) == "string" and matchStaffKw(attrVal) then
                    reasons[#reasons + 1] = M.fmtStr("Attr Role: %s", attrVal)
                end
            end
        end)

        pcall(function()
            for _, box in ipairs({plr, plr:FindFirstChild("leaderstats"), plr:FindFirstChild("Data"), plr:FindFirstChild("Stats")}) do
                if box then
                    for _, c in ipairs(box:GetChildren()) do
                        if c:IsA("ValueBase") then
                            local cn = c.Name:lower()
                            if (cn:find("admin") or cn:find("staff") or cn:find("mod") or cn:find("dev") or cn:find("tester") or cn:find("owner"))
                                and (c.Value == true or (type(c.Value) == "number" and c.Value > 0)) then
                                reasons[#reasons + 1] = "ValueObj: " .. c.Name
                            elseif type(c.Value) == "string" and (cn:find("rank") or cn:find("role") or cn:find("tag") or cn:find("title")) and matchStaffKw(c.Value) then
                                reasons[#reasons + 1] = "Rank Tag: " .. c.Value
                            end
                        end
                    end
                end
            end
        end)

        pcall(function()
            local pGui = plr:FindFirstChildOfClass("PlayerGui")
            if pGui then
                for _, g in ipairs(pGui:GetChildren()) do
                    local gl = g.Name:lower()
                    if gl:find("adonis") or gl:find("hdadmin") or gl:find("kohl") or gl:find("cmdr") or gl:find("adminpanel") then
                        reasons[#reasons + 1] = "Admin Panel GUI: " .. g.Name
                        severity = "CRITICAL"
                    end
                end
            end
        end)

        if plr.Character then
            local head = plr.Character:FindFirstChild("Head")
            if head then
                local espGui = Runtime.ESP and Runtime.ESP.Gui
                for _, bb in ipairs(head:GetChildren()) do
                    if bb:IsA("BillboardGui") and (not espGui or not bb:IsDescendantOf(espGui)) then
                        for _, d in ipairs(bb:GetDescendants()) do
                            if d:IsA("TextLabel") and d.Text ~= "" then
                                local dLow = d.Text:lower()
                                if not (dLow:find("health:", 1, true) or dLow:find("studs:", 1, true)) and matchStaffKw(d.Text) then
                                    reasons[#reasons + 1] = "Overhead Tag: " .. d.Text:sub(1, 24)
                                    break
                                end
                            end
                        end
                    end
                end
            end
        end

        for _, box in ipairs({plr:FindFirstChildOfClass("Backpack"), plr.Character}) do
            if box then
                for _, item in ipairs(box:GetChildren()) do
                    if isAdminOnlyTool(item) then
                        reasons[#reasons + 1] = "Admin Tool: " .. item.Name
                    end
                end
            end
        end

        pcall(function()
            if plr.Team and plr.Team.Name ~= "" then
                local tKw = matchStaffKw(plr.Team.Name)
                if tKw then
                    reasons[#reasons + 1] = "Staff Team: " .. plr.Team.Name
                end
            end
        end)

        for _, nStr in ipairs({plr.Name, plr.DisplayName}) do
            if nStr and (nStr:find("%[") or nStr:find("_")) then
                local kw = matchStaffKw(nStr)
                if kw then
                    reasons[#reasons + 1] = M.fmtStr("Name Tag [%s]", kw)
                    break
                end
            end
        end

        -- Parallel timeout-guarded Roblox Staff, Creator Group & Owner Friend checks
        local netDone = 0
        local checkCreatorFriend = (game.CreatorType == Enum.CreatorType.User and game.CreatorId > 0 and uid ~= game.CreatorId)
        local netTotal = 1 + ((game.CreatorType == Enum.CreatorType.Group and game.CreatorId > 0) and 1 or 0) + (checkCreatorFriend and 1 or 0)

        task.spawn(function()
            local okRbx, isRbxAdmin = pcall(plr.IsInGroup, plr, 1200769)
            if okRbx and isRbxAdmin then
                reasons[#reasons + 1] = "Roblox Official Staff/Admin"
                severity = "CRITICAL"
            end
            netDone += 1
        end)

        if game.CreatorType == Enum.CreatorType.Group and game.CreatorId > 0 then
            task.spawn(function()
                local okRank, rank = pcall(plr.GetRankInGroup, plr, game.CreatorId)
                local okRole, role = pcall(plr.GetRoleInGroup, plr, game.CreatorId)
                if okRole and type(role) == "string" and role ~= "" then
                    if matchStaffKw(role) then
                        reasons[#reasons + 1] = M.fmtStr("Group Role: %s (Rank %d)", role, tonumber(rank) or 0)
                        severity = "CRITICAL"
                    elseif okRank and type(rank) == "number" and rank >= 150 then
                        reasons[#reasons + 1] = M.fmtStr("High Group Rank: %s (%d)", role, rank)
                        severity = "CRITICAL"
                    end
                end
                netDone += 1
            end)
        end

        if checkCreatorFriend then
            task.spawn(function()
                local okFr, isFriend = pcall(plr.IsFriendsWith, plr, game.CreatorId)
                if okFr and isFriend then
                    reasons[#reasons + 1] = "Friend of Game Owner"
                end
                netDone += 1
            end)
        end

        local waitT0 = M.clock()
        while netDone < netTotal and (M.clock() - waitT0) < 1.15 do
            task.wait(0.03)
        end

        local res = nil
        if #reasons > 0 then
            res = {
                player      = plr,
                username    = plr.Name,
                displayName = plr.DisplayName,
                userId      = uid,
                severity    = severity,
                reasons     = reasons,
            }
        end
        ThreatScanner.playerCache[uid] = {res = res, t = M.clock()}
        return res
    end

    function ThreatScanner.auditServerParallel(forceFresh, maxWaitSec)
        local otherPlayers = {}
        for _, plr in ipairs(Players:GetPlayers()) do
            if plr ~= Player and plr.UserId ~= Player.UserId and plr.Name ~= Player.Name then
                otherPlayers[#otherPlayers + 1] = plr
            end
        end
        local threats = {}
        local doneCount = 0
        local total = #otherPlayers
        for _, plr in ipairs(otherPlayers) do
            task.spawn(function()
                local okI, t = pcall(ThreatScanner.inspectPlayer, plr, forceFresh)
                if okI and t then
                    threats[#threats + 1] = t
                end
                doneCount += 1
            end)
        end
        local t0 = M.clock()
        local cap = maxWaitSec or 1.45
        while doneCount < total and (M.clock() - t0) < cap do
            task.wait(0.03)
        end
        return threats, otherPlayers
    end

    function ThreatScanner.runLoadingScanner(onProceed, onAbort)
        local LoadGui = UILib.new("ScreenGui", {ResetOnSpawn = false, DisplayOrder = 500, IgnoreGuiInset = true})
        Core.protectGui(LoadGui)

        local Backdrop = UILib.new("Frame", {
            Size = UDim2.new(1, 0, 1, 0),
            BackgroundColor3 = Color3.fromRGB(7, 5, 12),
            BackgroundTransparency = 0.08,
        }, LoadGui)
        UILib.gradient(Backdrop, Color3.fromRGB(20, 10, 32), Color3.fromRGB(6, 4, 11), 45)

        local Card = UILib.new("Frame", {
            Size = UDim2.fromOffset(524, 392),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            BackgroundColor3 = Theme.Bg,
            BorderSizePixel = 0,
            Active = true,
        }, Backdrop)
        UILib.corner(Card, UDim.new(0, 12))
        local cardStroke = UILib.stroke(Card, Theme.SakuraPink, 1.8)
        local strokeGrad = UILib.gradient(cardStroke, Theme.SakuraPink, Theme.CyberCyan, 0)

        local vp = (workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize) or Vector2.new(1280, 720)
        local minDim = M.min(vp.X, vp.Y)
        local baseScale = minDim < 580 and M.clamp(minDim / 550, 0.72, 1) or 1
        local cardScale = UILib.new("UIScale", {Scale = baseScale * 0.92}, Card)
        TweenService:Create(cardScale, TweenInfo.new(0.24, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Scale = baseScale}):Play()

        local TopHeader = UILib.new("Frame", {
            Size = UDim2.new(1, 0, 0, 36),
            BackgroundColor3 = Theme.Header,
            BorderSizePixel = 0,
            Active = true,
        }, Card)
        UILib.corner(TopHeader, UDim.new(0, 12))
        UILib.gradient(TopHeader, Color3.fromRGB(52, 18, 68), Color3.fromRGB(20, 14, 36), 0)

        UILib.new("TextLabel", {
            Size = UDim2.new(1, -124, 1, 0),
            Position = UDim2.fromOffset(12, 0),
            BackgroundTransparency = 1,
            Text = "🌸 Yui Hub  |  NEURAL AI SCANNER v5 [UNIVERSAL]",
            TextColor3 = Theme.Text,
            Font = Enum.Font.GothamBold,
            TextSize = 10,
            TextXAlignment = Enum.TextXAlignment.Left,
        }, TopHeader)

        local RiskPill = UILib.new("TextLabel", {
            Size = UDim2.fromOffset(106, 20),
            Position = UDim2.new(1, -114, 0.5, -10),
            BackgroundColor3 = Color3.fromRGB(26, 20, 42),
            Text = "🔍 AUDITING...",
            TextColor3 = Theme.CyberCyan,
            Font = Enum.Font.GothamBold,
            TextSize = 8,
        }, TopHeader)
        UILib.corner(RiskPill, UDim.new(1, 0))
        local riskStroke = UILib.stroke(RiskPill, Theme.CyberCyan, 1, 0.25)

        local dragConns = {}
        local edge = 14
        local cD1, cD2 = Core.makeWindowDraggable(Card, {
            TopHeader,
            UILib.new("Frame", {Size = UDim2.new(1, 12, 0, edge), Position = UDim2.fromOffset(-6, -6), BackgroundTransparency = 1, Active = true, ZIndex = 12}, Card),
            UILib.new("Frame", {Size = UDim2.new(1, 12, 0, edge), Position = UDim2.new(0, -6, 1, -edge + 6), BackgroundTransparency = 1, Active = true, ZIndex = 12}, Card),
            UILib.new("Frame", {Size = UDim2.new(0, edge, 1, 12), Position = UDim2.fromOffset(-6, -6), BackgroundTransparency = 1, Active = true, ZIndex = 12}, Card),
            UILib.new("Frame", {Size = UDim2.new(0, edge, 1, 12), Position = UDim2.new(1, -edge + 6, 0, -6), BackgroundTransparency = 1, Active = true, ZIndex = 12}, Card),
        })
        dragConns[1], dragConns[2] = cD1, cD2

        local MetricStrip = UILib.new("Frame", {
            Size = UDim2.new(1, -20, 0, 22),
            Position = UDim2.fromOffset(10, 40),
            BackgroundColor3 = Theme.Card,
            BorderSizePixel = 0,
        }, Card)
        UILib.corner(MetricStrip, UDim.new(0, 6))
        UILib.stroke(MetricStrip, Theme.Stroke, 1, 0.45)

        local MetricLabel = UILib.new("TextLabel", {
            Size = UDim2.new(1, -12, 1, 0),
            Position = UDim2.fromOffset(6, 0),
            BackgroundTransparency = 1,
            Text = M.fmtStr("VM: %s  |  PlaceId: %d  |  Players: %d  |  Score: --%%", Core.ExecutorName, game.PlaceId, #Players:GetPlayers()),
            TextColor3 = Theme.SakuraSoft,
            Font = Enum.Font.GothamSemibold,
            TextSize = 8,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd,
        }, MetricStrip)

        local StatusText = UILib.new("TextLabel", {
            Size = UDim2.new(1, -20, 0, 15),
            Position = UDim2.fromOffset(10, 65),
            BackgroundTransparency = 1,
            Text = "[AI-v4] Scanning current game metadata & auditing server staff...",
            TextColor3 = Theme.CyberCyan,
            Font = Enum.Font.GothamMedium,
            TextSize = 9,
            TextXAlignment = Enum.TextXAlignment.Left,
        }, Card)

        local BarBg = UILib.new("Frame", {
            Size = UDim2.new(1, -20, 0, 7),
            Position = UDim2.fromOffset(10, 82),
            BackgroundColor3 = Color3.fromRGB(16, 12, 26),
            BorderSizePixel = 0,
        }, Card)
        UILib.corner(BarBg, UDim.new(1, 0))
        UILib.stroke(BarBg, Theme.Stroke, 1)

        local BarFill = UILib.new("Frame", {
            Size = UDim2.new(0, 0, 1, 0),
            BackgroundColor3 = Theme.SakuraPink,
            BorderSizePixel = 0,
        }, BarBg)
        UILib.corner(BarFill, UDim.new(1, 0))
        UILib.gradient(BarFill, Theme.SakuraPink, Theme.CyberCyan, 0)

        local ScanTabBar = UILib.new("Frame", {
            Size = UDim2.new(1, -20, 0, 24),
            Position = UDim2.fromOffset(10, 94),
            BackgroundTransparency = 1,
        }, Card)
        UILib.new("UIListLayout", {FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 3)}, ScanTabBar)

        local ScanListFrame = UILib.new("ScrollingFrame", {
            Size = UDim2.new(1, -20, 0, 222),
            Position = UDim2.fromOffset(10, 122),
            BackgroundColor3 = Theme.Panel,
            BorderSizePixel = 0,
            ScrollBarThickness = 3,
            ScrollBarImageColor3 = Theme.SakuraPink,
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
            CanvasSize = UDim2.new(),
        }, Card)
        UILib.corner(ScanListFrame, UDim.new(0, 8))
        UILib.stroke(ScanListFrame, Theme.Stroke, 1)
        UILib.new("UIPadding", {PaddingTop = UDim.new(0, 5), PaddingBottom = UDim.new(0, 5), PaddingLeft = UDim.new(0, 5), PaddingRight = UDim.new(0, 5)}, ScanListFrame)
        UILib.new("UIListLayout", {Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder}, ScanListFrame)

        local ScanCategories = {
            {key = "ALL",        label = "All (0)",      w = 0.140},
            {key = "PERFECT",    label = "✅ Perf (0)",  w = 0.165},
            {key = "PARTIAL",    label = "⚡ Part (0)",  w = 0.165},
            {key = "RESTRICTED", label = "⚠️ Rest (0)",  w = 0.165},
            {key = "ERROR",      label = "❌ Err (0)",   w = 0.125},
            {key = "THREAT",     label = "🛡️ Threats",   w = 0.240},
        }
        local scanTabBtns, allScanRows, detectedThreats, activeFilter = {}, {}, {}, "ALL"
        local threatGlowStroke, safeRowFrame = nil, nil

        local function applyScanFilter(filterKey)
            activeFilter = filterKey
            local hasThreat = #detectedThreats > 0
            for k, btn in pairs(scanTabBtns) do
                if k == "THREAT" and hasThreat then
                    btn.BackgroundColor3 = (filterKey == "THREAT") and Theme.ThreatRed or Color3.fromRGB(130, 16, 36)
                    btn.TextColor3 = Theme.Text
                else
                    btn.BackgroundColor3 = (k == filterKey) and Theme.TabPill or Theme.Card
                    btn.TextColor3 = (k == filterKey) and Theme.Text or Theme.Muted
                end
            end
            for _, r in ipairs(allScanRows) do
                if filterKey == "THREAT" then
                    r.frame.Visible = (r.cat == "THREAT")
                elseif filterKey == "ALL" then
                    r.frame.Visible = (r.cat ~= "THREAT") or hasThreat
                else
                    r.frame.Visible = (r.cat == filterKey)
                end
            end
        end

        for _, sc in ipairs(ScanCategories) do
            local b = UILib.new("TextButton", {
                Size = UDim2.new(sc.w, -3, 1, 0),
                BackgroundColor3 = (sc.key == "ALL") and Theme.TabPill or Theme.Card,
                Text = sc.label,
                TextColor3 = (sc.key == "ALL") and Theme.Text or Theme.Muted,
                Font = Enum.Font.GothamBold,
                TextSize = 8,
                ZIndex = 3,
            }, ScanTabBar)
            UILib.corner(b, UDim.new(0, 5))
            if sc.key == "THREAT" then
                threatGlowStroke = UILib.stroke(b, Theme.ThreatRed, 1.5, 0.96)
            end
            scanTabBtns[sc.key] = b
            b.MouseButton1Click:Connect(function()
                Core.playMeowSFX()
                applyScanFilter(sc.key)
            end)
        end

        local RescanBtn = UILib.new("TextButton", {
            Size = UDim2.fromOffset(78, 30),
            Position = UDim2.new(1, -242, 1, -38),
            BackgroundColor3 = Color3.fromRGB(36, 24, 54),
            Text = "🔄 Re-Scan",
            TextColor3 = Theme.CyberCyan,
            Font = Enum.Font.GothamBold,
            TextSize = 9,
            Active = false,
            AutoButtonColor = false,
        }, Card)
        UILib.corner(RescanBtn, UDim.new(0, 7))
        UILib.stroke(RescanBtn, Theme.CyberCyan, 1, 0.45)
        UILib.attachPressSpring(RescanBtn)

        local ProceedBtn = UILib.new("TextButton", {
            Size = UDim2.fromOffset(148, 30),
            Position = UDim2.new(1, -158, 1, -38),
            BackgroundColor3 = Color3.fromRGB(40, 30, 56),
            Text = "⏳ SCANNING...",
            TextColor3 = Theme.Muted,
            Font = Enum.Font.GothamBold,
            TextSize = 10,
            Active = false,
            AutoButtonColor = false,
        }, Card)
        UILib.corner(ProceedBtn, UDim.new(0, 7))
        local proceedStroke = UILib.stroke(ProceedBtn, Theme.Stroke, 1.2)
        UILib.attachPressSpring(ProceedBtn)

        local SummaryLabel = UILib.new("TextLabel", {
            Size = UDim2.new(1, -258, 0, 32),
            Position = UDim2.fromOffset(10, 353),
            BackgroundTransparency = 1,
            Text = "Scanning game identity & server staff presence...",
            TextColor3 = Theme.Muted,
            Font = Enum.Font.GothamMedium,
            TextSize = 8,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextWrapped = true,
        }, Card)

        local counts = {PERFECT = 0, PARTIAL = 0, RESTRICTED = 0, ERROR = 0}
        local function updateCounters()
            local total = counts.PERFECT + counts.PARTIAL + counts.RESTRICTED + counts.ERROR
            scanTabBtns["ALL"].Text        = M.fmtStr("All (%d)", total)
            scanTabBtns["PERFECT"].Text    = M.fmtStr("✅ Perf (%d)", counts.PERFECT)
            scanTabBtns["PARTIAL"].Text    = M.fmtStr("⚡ Part (%d)", counts.PARTIAL)
            scanTabBtns["RESTRICTED"].Text = M.fmtStr("⚠️ Rest (%d)", counts.RESTRICTED)
            scanTabBtns["ERROR"].Text      = M.fmtStr("❌ Err (%d)", counts.ERROR)
            scanTabBtns["THREAT"].Text     = (#detectedThreats > 0) and M.fmtStr("🚨 Threats (%d)", #detectedThreats) or "🛡️ Threats (0)"
        end

        local function addRow(cat, title, detail, idx, customColor, customBadge)
            if cat ~= "THREAT" then
                counts[cat] = (counts[cat] or 0) + 1
            end
            updateCounters()

            local col = customColor or Theme.Green
            local badge = customBadge or "OPTIMAL"
            if not customColor then
                if cat == "PARTIAL" then
                    col = Theme.Yellow
                    badge = "PARTIAL"
                elseif cat == "RESTRICTED" then
                    col = Color3.fromRGB(255, 140, 60)
                    badge = "ALERT"
                elseif cat == "ERROR" then
                    col = Theme.Red
                    badge = "OFFLINE"
                elseif cat == "THREAT" then
                    col = Theme.ThreatRed
                    badge = "THREAT"
                end
            end

            local row = UILib.new("Frame", {
                Size = UDim2.new(1, -4, 0, 36),
                BackgroundColor3 = (cat == "THREAT" and col == Theme.ThreatRed) and Color3.fromRGB(48, 12, 22) or Theme.Card,
                BorderSizePixel = 0,
                LayoutOrder = idx,
                Visible = (activeFilter == "ALL" and (cat ~= "THREAT" or #detectedThreats > 0)) or (activeFilter == cat),
            }, ScanListFrame)
            UILib.corner(row, UDim.new(0, 5))
            UILib.stroke(row, col, 1, 0.38)

            UILib.new("TextLabel", {
                Size = UDim2.new(1, -96, 0, 14),
                Position = UDim2.fromOffset(8, 3),
                BackgroundTransparency = 1,
                Text = title,
                TextColor3 = Theme.Text,
                Font = Enum.Font.GothamBold,
                TextSize = 9,
                TextXAlignment = Enum.TextXAlignment.Left,
            }, row)

            UILib.new("TextLabel", {
                Size = UDim2.fromOffset(86, 14),
                Position = UDim2.new(1, -90, 0, 3),
                BackgroundTransparency = 1,
                Text = badge,
                TextColor3 = col,
                Font = Enum.Font.GothamBold,
                TextSize = 8,
                TextXAlignment = Enum.TextXAlignment.Right,
            }, row)

            UILib.new("TextLabel", {
                Size = UDim2.new(1, -16, 0, 14),
                Position = UDim2.fromOffset(8, 18),
                BackgroundTransparency = 1,
                Text = "└─ " .. detail,
                TextColor3 = Theme.Muted,
                Font = Enum.Font.GothamMedium,
                TextSize = 8,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextTruncate = Enum.TextTruncate.AtEnd,
            }, row)

            table.insert(allScanRows, {cat = cat, frame = row})
            ScanListFrame.CanvasPosition = Vector2.new(0, 9999)
            return row
        end

        local scanSpin, threatJoinConn = true, nil
        local function stopScannerCleanup()
            scanSpin = false
            if threatJoinConn then
                pcall(function() threatJoinConn:Disconnect() end)
                threatJoinConn = nil
            end
            for _, c in ipairs(dragConns) do
                pcall(function() c:Disconnect() end)
            end
        end

        local function updateRiskPill()
            if #detectedThreats > 0 then
                RiskPill.Text = M.fmtStr("🚨 %d THREAT(S)", #detectedThreats)
                RiskPill.TextColor3 = Theme.ThreatRed
                riskStroke.Color = Theme.ThreatRed
                cardStroke.Color = Theme.ThreatRed
            else
                RiskPill.Text = "🛡️ SAFE SERVER"
                RiskPill.TextColor3 = Theme.Green
                riskStroke.Color = Theme.Green
            end
        end

        local function showThreatWarningModal()
            local WarnOverlay = UILib.new("Frame", {
                Size = UDim2.new(1, 0, 1, 0),
                BackgroundColor3 = Color3.fromRGB(6, 3, 10),
                BackgroundTransparency = 0.14,
                Active = true,
                ZIndex = 60,
            }, Backdrop)

            local WarnCard = UILib.new("Frame", {
                Size = UDim2.fromOffset(370, 192),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                BackgroundColor3 = Theme.BgGlass,
                BorderSizePixel = 0,
                ZIndex = 61,
            }, WarnOverlay)
            UILib.corner(WarnCard, UDim.new(0, 12))
            UILib.stroke(WarnCard, Theme.ThreatRed, 2.0)

            UILib.new("TextLabel", {
                Size = UDim2.new(1, -24, 0, 28),
                Position = UDim2.fromOffset(12, 14),
                BackgroundTransparency = 1,
                Text = "are you sure?",
                TextColor3 = Theme.ThreatRed,
                Font = Enum.Font.GothamBold,
                TextSize = 18,
                ZIndex = 62,
            }, WarnCard)

            UILib.new("TextLabel", {
                Size = UDim2.new(1, -28, 0, 76),
                Position = UDim2.fromOffset(14, 48),
                BackgroundTransparency = 1,
                Text = "you're gonna get banned if not becarefull\n\ndon't blame me if you get banned and don't drag me into your problem",
                TextColor3 = Theme.Text,
                Font = Enum.Font.GothamSemibold,
                TextSize = 11,
                TextWrapped = true,
                ZIndex = 62,
            }, WarnCard)

            local ClosedLeftBtn = UILib.new("TextButton", {
                Size = UDim2.fromOffset(146, 34),
                Position = UDim2.new(0, 16, 1, -46),
                BackgroundColor3 = Color3.fromRGB(48, 34, 62),
                Text = "closed",
                TextColor3 = Theme.Text,
                Font = Enum.Font.GothamBold,
                TextSize = 12,
                ZIndex = 62,
            }, WarnCard)
            UILib.corner(ClosedLeftBtn, UDim.new(0, 7))
            UILib.stroke(ClosedLeftBtn, Theme.Stroke, 1.2)
            UILib.attachPressSpring(ClosedLeftBtn)

            local ProceedRightBtn = UILib.new("TextButton", {
                Size = UDim2.fromOffset(162, 34),
                Position = UDim2.new(1, -178, 1, -46),
                BackgroundColor3 = Theme.ThreatRed,
                Text = "Good Luck gng🥀",
                TextColor3 = Theme.Text,
                Font = Enum.Font.GothamBold,
                TextSize = 12,
                ZIndex = 62,
            }, WarnCard)
            UILib.corner(ProceedRightBtn, UDim.new(0, 7))
            UILib.attachPressSpring(ProceedRightBtn)

            ProceedRightBtn.MouseButton1Click:Connect(function()
                Core.playMeowSFX()
                stopScannerCleanup()
                pcall(function() LoadGui:Destroy() end)
                if onProceed then
                    local okP, errP = xpcall(onProceed, debug.traceback)
                    if not okP then warn("[YuiHub] Launch error: " .. tostring(errP)) end
                end
            end)

            ClosedLeftBtn.MouseButton1Click:Connect(function()
                Core.playMeowSFX()
                WarnCard.Visible = false

                local GoodChoiceCard = UILib.new("Frame", {
                    Size = UDim2.fromOffset(270, 134),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(0.5, 0.5),
                    BackgroundColor3 = Theme.BgGlass,
                    BorderSizePixel = 0,
                    ZIndex = 63,
                }, WarnOverlay)
                UILib.corner(GoodChoiceCard, UDim.new(0, 12))
                UILib.stroke(GoodChoiceCard, Theme.Green, 1.8)

                UILib.new("TextLabel", {
                    Size = UDim2.new(1, -20, 0, 54),
                    Position = UDim2.fromOffset(10, 16),
                    BackgroundTransparency = 1,
                    Text = "Good Choice👍",
                    TextColor3 = Theme.Text,
                    Font = Enum.Font.GothamBold,
                    TextSize = 18,
                    ZIndex = 64,
                }, GoodChoiceCard)

                local OkBtn = UILib.new("TextButton", {
                    Size = UDim2.fromOffset(130, 34),
                    Position = UDim2.new(0.5, -65, 1, -46),
                    BackgroundColor3 = Theme.Green,
                    Text = "OK",
                    TextColor3 = Color3.fromRGB(10, 18, 14),
                    Font = Enum.Font.GothamBold,
                    TextSize = 13,
                    ZIndex = 64,
                }, GoodChoiceCard)
                UILib.corner(OkBtn, UDim.new(0, 7))
                UILib.attachPressSpring(OkBtn)

                OkBtn.MouseButton1Click:Connect(function()
                    Core.playMeowSFX()
                    stopScannerCleanup()
                    pcall(function() LoadGui:Destroy() end)
                    if onAbort then onAbort() end
                end)
            end)
        end

        task.spawn(function()
            local pulseT = 0
            while scanSpin and LoadGui.Parent do
                strokeGrad.Rotation = (strokeGrad.Rotation + 4) % 360
                pulseT += 0.08
                if #detectedThreats > 0 and threatGlowStroke and threatGlowStroke.Parent then
                    local pulse = 0.5 + 0.5 * M.sin(pulseT * 4.2)
                    threatGlowStroke.Transparency = 0.04 + (1 - pulse) * 0.25
                    local tBtn = scanTabBtns["THREAT"]
                    if tBtn and activeFilter ~= "THREAT" then
                        tBtn.BackgroundColor3 = Color3.fromRGB(M.floor(115 + pulse * 95), 14, 34)
                    end
                end
                task.wait(0.08)
            end
        end)

        local function refreshThreatRows(forceFresh)
            for i = #allScanRows, 1, -1 do
                if allScanRows[i].cat == "THREAT" then
                    pcall(function() allScanRows[i].frame:Destroy() end)
                    table.remove(allScanRows, i)
                end
            end
            safeRowFrame = nil
            local threats, allPlayers = ThreatScanner.auditServerParallel(forceFresh, 1.35)
            detectedThreats = threats
            updateCounters()
            updateRiskPill()
            if #detectedThreats > 0 then
                for ti, tInfo in ipairs(detectedThreats) do
                    addRow(
                        "THREAT",
                        M.fmtStr("🚨 %s (@%s) [ID: %d]", tInfo.displayName, tInfo.username, tInfo.userId),
                        table.concat(tInfo.reasons, " | "),
                        200 + ti,
                        Theme.ThreatRed,
                        tInfo.severity
                    )
                end
            else
                safeRowFrame = addRow(
                    "THREAT",
                    M.fmtStr("✅ Server Clean (%d/%d Players Audited)", #allPlayers, #allPlayers),
                    "0 Owners, Admins, Mods, Devs, Staff or Testers detected in this server",
                    200,
                    Theme.Green,
                    "SAFE"
                )
            end
            applyScanFilter(activeFilter)
            return #allPlayers
        end

        task.spawn(function()
            local ping, memMb, benchUs = 0, 0, 0
            local metaDone, engineDone, threatDone = false, false, false
            local playerCount = #Players:GetPlayers()
            local ep = ThreatScanner.engineProfile

            task.spawn(function()
                local t0 = M.clock()
                local acc = 0
                for k = 1, 30000 do acc += (k % 7) end
                benchUs = M.floor((M.clock() - t0) * 1000000)
                ep.benchUs = benchUs
                pcall(function() ping = math.round(Stats.Network.ServerStatsItem["Data Ping"]:GetValue()) end)
                pcall(function() memMb = M.floor(Stats:GetTotalMemoryUsageMb() + 0.5) end)
            end)

            task.spawn(function()
                Core.fetchGameMetadata()
                metaDone = true
            end)

            task.spawn(function()
                pcall(ThreatScanner.detectUniversalEngine)
                engineDone = true
            end)

            task.spawn(function()
                playerCount = refreshThreatRows(false)
                threatDone = true
            end)

            local syncT0 = M.clock()
            while not (metaDone and engineDone and threatDone) and (M.clock() - syncT0) < 1.55 do
                task.wait(0.04)
            end

            threatJoinConn = Players.PlayerAdded:Connect(function(newPlr)
                if not LoadGui.Parent or not newPlr or newPlr == Player or newPlr.UserId == Player.UserId then return end
                task.spawn(function()
                    local t = ThreatScanner.inspectPlayer(newPlr, true)
                    if t and LoadGui.Parent then
                        detectedThreats[#detectedThreats + 1] = t
                        if safeRowFrame then safeRowFrame.Visible = false end
                        addRow(
                            "THREAT",
                            M.fmtStr("🚨 %s (@%s) [ID: %d]", t.displayName, t.username, t.userId),
                            table.concat(t.reasons, " | "),
                            200 + #detectedThreats,
                            Theme.ThreatRed,
                            t.severity
                        )
                        updateRiskPill()
                        applyScanFilter(activeFilter)
                        if ProceedBtn.Active then
                            ProceedBtn.Text = "⚠️ LAUNCH ANYWAY"
                            ProceedBtn.BackgroundColor3 = Theme.ThreatRed
                            proceedStroke.Color = Theme.Yellow
                        end
                    end
                end)
            end)

            local scanMs = M.floor((M.clock() - syncT0) * 1000)
            local jobPreview = (type(game.JobId) == "string" and #game.JobId >= 8) and game.JobId:sub(1, 8) or "Local"
            local hasAvatarFile = (type(isfile) == "function" and isfile(YUI_AVATAR_FILE))
            local hasHook = (type(hookfunction) == "function")
            local hasReq = (type(require) == "function")
            local hasDraw = (Drawing ~= nil or DrawingImmediate ~= nil)
            local hasFpsCap = (setfpscap ~= nil or set_fps_cap ~= nil or setfps ~= nil or setfflag ~= nil)
            local ok3d, has3dVal = pcall(function() return RunService.Set3dRenderingEnabled ~= nil end)
            local has3dToggle = (ok3d and has3dVal == true)

            local steps = {
                {
                    "[1/10] Identifying Game & Experience Metadata...",
                    GameInfo.fetched and "PERFECT" or "PARTIAL",
                    "Universal Game Identity",
                    M.fmtStr("%s | PlaceId: %d | GameId: %d", GameInfo.gameName, GameInfo.placeId, GameInfo.gameId),
                },
                {
                    "[2/10] Verifying Game Creator & Group Registry...",
                    (GameInfo.creatorId > 0) and "PERFECT" or "PARTIAL",
                    "Creator & Ownership Check",
                    M.fmtStr("Creator: %s | Type: %s | ID: %d", GameInfo.creatorName, GameInfo.creatorType, GameInfo.creatorId),
                },
                {
                    "[3/10] Benchmarking Executor VM & Hook API...",
                    (hasHook and hasReq) and "PERFECT" or "PARTIAL",
                    "Executor VM & Capability Matrix",
                    M.fmtStr("%s (%d µs) | hook=%s req=%s draw=%s fps=%s 3d=%s", Core.ExecutorName, benchUs, tostring(hasHook), tostring(hasReq), tostring(hasDraw), tostring(hasFpsCap), tostring(has3dToggle)),
                },
                {
                    "[4/10] Checking Server Instance, Latency & Memory...",
                    "PERFECT",
                    "Server & Network Telemetry",
                    M.fmtStr("Job: %s... | Ping: %dms | Mem: %dMB | Scan: %dms", jobPreview, ping, memMb, scanMs),
                },
                {
                    "[5/10] Fingerprinting Game Combat & Physics Engine...",
                    ep.hasActiveCast and "PERFECT" or "PARTIAL",
                    "Combat Architecture Detection",
                    ep.combatType,
                },
                {
                    "[6/10] Arming Closest-Player Silent Aim, FOV & Wallbang...",
                    (ep.hasActiveCast and hasHook) and "PERFECT" or "PARTIAL",
                    "Silent Aim + Wallcheck + Wallbang",
                    M.fmtStr("Closest-in-FOV Head-Only | Wallbang=%s | ActiveCast=%s", tostring(Env.sneeky_wallbang), tostring(ep.hasActiveCast)),
                },
                {
                    "[7/10] Initializing Zero-Lag ESP & Client Visuals...",
                    "PERFECT",
                    "Dirty-Checked ESP & Avatar Visuals",
                    M.fmtStr("20Hz dirty-checked ESP | Korblox & Headless | Avatar=%s", tostring(hasAvatarFile)),
                },
                {
                    "[8/10] Calibrating Universal Potato GFX & AI Perf v2...",
                    "PERFECT",
                    "Reversible Potato GFX + AI Perf v2",
                    "Reversible Material/Mesh/SurfaceAppearance vault + Zero-GFX Neural Governor",
                },
                {
                    "[9/10] Auditing Active Players, Admins & Friend Links...",
                    (#detectedThreats > 0) and "RESTRICTED" or "PERFECT",
                    "Universal Staff & Admin Scan",
                    M.fmtStr("Audited %d/%d player(s) (Adonis/HD/GroupRank/OwnerFriends)", playerCount, #Players:GetPlayers()),
                },
                {
                    "[10/10] Finalizing Universal Threat Assessment...",
                    (#detectedThreats > 0) and "RESTRICTED" or "PERFECT",
                    "Server Security Verdict",
                    (#detectedThreats > 0)
                        and M.fmtStr("ALERT: %d Staff/Admin/Owner threat(s) found! Check Threats tab", #detectedThreats)
                        or M.fmtStr("Clean Server: 0 Threats across %d player(s)", playerCount),
                },
            }

            local stepWait = 0.075
            for i, st in ipairs(steps) do
                if not LoadGui.Parent then return end
                StatusText.Text = st[1]
                TweenService:Create(BarFill, TweenInfo.new(stepWait * 0.9, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Size = UDim2.new(i / #steps, 0, 1, 0)}):Play()
                addRow(st[2], st[3], st[4], i)
                local scorePct = M.floor(((counts.PERFECT + counts.PARTIAL * 0.65) / M.max(1, i)) * 100)
                MetricLabel.Text = M.fmtStr(
                    "Game: %s  |  Ping: %dms  |  Players: %d  |  Score: %d%%",
                    GameInfo.gameName,
                    ping,
                    #Players:GetPlayers(),
                    scorePct
                )
                task.wait(stepWait)
            end

            local finalScore = M.floor(((counts.PERFECT + counts.PARTIAL * 0.65) / #steps) * 100)
            MetricLabel.Text = M.fmtStr(
                "Game: %s  |  Ping: %dms  |  Players: %d  |  Score: %d%%",
                GameInfo.gameName,
                ping,
                #Players:GetPlayers(),
                finalScore
            )

            if #detectedThreats > 0 then
                StatusText.Text = M.fmtStr("🚨 [THREAT DETECTED] %d Staff/Admin/Owner in server! Check Threats tab!", #detectedThreats)
                StatusText.TextColor3 = Theme.ThreatRed
                SummaryLabel.Text = M.fmtStr("⚠️ %d Threat(s) detected. Launching carries ban risk.", #detectedThreats)
                SummaryLabel.TextColor3 = Theme.ThreatRed
                ProceedBtn.Text = "⚠️ LAUNCH ANYWAY"
                ProceedBtn.BackgroundColor3 = Theme.ThreatRed
                proceedStroke.Color = Theme.Yellow
            else
                StatusText.Text = M.fmtStr("[AI-v5 READY] ✅ %d Optimal | ⚡ %d Partial | Score %d%% | 0 Threats", counts.PERFECT, counts.PARTIAL, finalScore)
                StatusText.TextColor3 = Theme.Green
                SummaryLabel.Text = "10/10 Universal AI checks passed (0 threats). Tap LAUNCH HUB."
                SummaryLabel.TextColor3 = Theme.CyberCyan
                ProceedBtn.Text = "🌸 LAUNCH HUB"
                ProceedBtn.BackgroundColor3 = Theme.TabPill
                proceedStroke.Color = Theme.CyberCyan
            end

            ProceedBtn.Active = true
            ProceedBtn.AutoButtonColor = true
            ProceedBtn.TextColor3 = Theme.Text
            RescanBtn.Active = true
            RescanBtn.AutoButtonColor = true

            local rescanning = false
            RescanBtn.MouseButton1Click:Connect(function()
                if rescanning or not LoadGui.Parent then return end
                rescanning = true
                Core.playMeowSFX()
                RescanBtn.Text = "⏳ ..."
                StatusText.Text = "[AI-v5] Re-scanning script engine, game & server players..."
                StatusText.TextColor3 = Theme.CyberCyan
                task.spawn(function()
                    Core.fetchGameMetadata()
                    pcall(ThreatScanner.detectUniversalEngine)
                    local nPlr = refreshThreatRows(true)
                    if LoadGui.Parent then
                        if #detectedThreats > 0 then
                            StatusText.Text = M.fmtStr("🚨 [RE-SCAN] %d Threat(s) found across %d player(s)!", #detectedThreats, nPlr)
                            StatusText.TextColor3 = Theme.ThreatRed
                            ProceedBtn.Text = "⚠️ LAUNCH ANYWAY"
                            ProceedBtn.BackgroundColor3 = Theme.ThreatRed
                            proceedStroke.Color = Theme.Yellow
                        else
                            StatusText.Text = M.fmtStr("✅ [RE-SCAN CLEAN] 0 Threats across %d player(s) | %s", nPlr, GameInfo.gameName)
                            StatusText.TextColor3 = Theme.Green
                            ProceedBtn.Text = "🌸 LAUNCH HUB"
                            ProceedBtn.BackgroundColor3 = Theme.TabPill
                            proceedStroke.Color = Theme.CyberCyan
                        end
                        RescanBtn.Text = "🔄 Re-Scan"
                    end
                    rescanning = false
                end)
            end)

            local proceeded = false
            ProceedBtn.MouseButton1Click:Connect(function()
                if proceeded then return end
                proceeded = true
                Core.playMeowSFX()
                if #detectedThreats > 0 then
                    showThreatWarningModal()
                else
                    stopScannerCleanup()
                    pcall(function() LoadGui:Destroy() end)
                    if onProceed then
                        local okP, errP = xpcall(onProceed, debug.traceback)
                        if not okP then warn("[YuiHub] Launch error: " .. tostring(errP)) end
                    end
                end
            end)
        end)
    end
end

----------------------------------------------------------------
-- Sneeky War Tycoon Silent Aim, Closest-Player FOV, Wallcheck, Wallbang & ESP
----------------------------------------------------------------
local PlayerCache = {}
local playerCacheLoopStarted = false
local lastCombatDt = 1 / 60
local GunMods = {}
local RemoteNameCache = setmetatable({}, {__mode = "k"})
local function getSafeInstName(inst)
    if typeof(inst) ~= "Instance" then return nil end
    local cached = RemoteNameCache[inst]
    if cached ~= nil then
        return cached ~= false and cached or nil
    end
    local ok, n = pcall(function() return inst.Name end)
    if ok and type(n) == "string" then
        RemoteNameCache[inst] = n
        return n
    end
    RemoteNameCache[inst] = false
    return nil
end

local function isPlayerShielded(plr, char, hum)
    if not (char and char.Parent) then return false end
    if char:FindFirstChildOfClass("ForceField") then
        return true
    end
    local okRec, ff = pcall(char.FindFirstChildWhichIsA, char, "ForceField", true)
    if okRec and ff and not ff:FindFirstAncestorOfClass("Tool") then
        return true
    end
    if hum and (hum.MaxHealth == math.huge or hum.Health == math.huge or hum.MaxHealth >= 1e8 or hum.Health >= 1e8) then
        return true
    end
    if char:GetAttribute("ForceField") == true or char:GetAttribute("SpawnProtection") == true
        or char:GetAttribute("Invincible") == true or char:GetAttribute("GodMode") == true then
        return true
    end
    return false
end

local ActiveShieldParts = {}
local shieldRp = RaycastParams.new()
shieldRp.FilterType = Enum.RaycastFilterType.Include
shieldRp.IgnoreWater = true

local function isActiveBaseShieldBarrier(inst)
    if not (inst and inst:IsA("BasePart") and inst.Parent) then
        return false
    end
    if inst.Transparency >= 0.92 then
        return false
    end
    local sz = inst.Size
    if M.max(sz.X, sz.Y, sz.Z) < 22 then
        return false
    end
    if inst.Material == Enum.Material.ForceField then
        return true
    end
    if inst.Name:lower():find("shield", 1, true) and inst.CanCollide and inst.Transparency > 0.05 then
        return true
    end
    return false
end

local function refreshEnemyBaseShields()
    local nextList = {}
    local tycRoot = workspace:FindFirstChild("Tycoon")
    local tycoons = (tycRoot and tycRoot:FindFirstChild("Tycoons")) or workspace:FindFirstChild("Tycoons")
    if tycoons then
        for _, tycoon in ipairs(tycoons:GetChildren()) do
            local ownerVal = tycoon:FindFirstChild("Owner")
            local isMine = (ownerVal and ownerVal:IsA("ObjectValue") and ownerVal.Value == Player)
            if not isMine then
                local po = tycoon:FindFirstChild("PurchasedObjects")
                if po then
                    local bs = po:FindFirstChild("Base Shield") or po:FindFirstChild("BaseShield")
                    if bs then
                        for _, d in ipairs(bs:GetDescendants()) do
                            if isActiveBaseShieldBarrier(d) then
                                nextList[#nextList + 1] = d
                            end
                        end
                    end
                end
            end
        end
    end
    ActiveShieldParts = nextList
end

local function refreshPlayerCacheEntry(plr)
    if not plr or not plr.Parent then
        PlayerCache[plr] = nil
        return nil
    end
    local char = plr.Character
    local entry = PlayerCache[plr]
    if not entry then
        entry = {}
        PlayerCache[plr] = entry
    end
    if char and char.Parent then
        local sameChar = (entry.char == char)
        if not sameChar then
            entry.lastTrackPos = nil
            entry.obsVel = nil
            entry.lastStreamReq = nil
        end
        if not (sameChar and entry.hum and entry.hum.Parent == char) then
            entry.hum = char:FindFirstChildOfClass("Humanoid")
        end
        if not (sameChar and entry.head and entry.head.Parent == char) then
            entry.head = char:FindFirstChild("Head")
        end
        if not (sameChar and entry.root and entry.root.Parent == char) then
            entry.root = char:FindFirstChild("HumanoidRootPart") or char.PrimaryPart
        end
        if not (sameChar and entry.primary and entry.primary.Parent == char) then
            entry.primary = char.PrimaryPart or entry.root
        end
        entry.ff = isPlayerShielded(plr, char, entry.hum) or nil
        entry.char = char
        entry.targetPart = entry.head
    else
        entry.char = char
        entry.hum = nil
        entry.head = nil
        entry.root = nil
        entry.primary = nil
        entry.ff = nil
        entry.targetPart = nil
        entry.lastTrackPos = nil
        entry.obsVel = nil
        entry.lastStreamReq = nil
    end
    return entry
end

local function bindCharCacheSignals(plr, newChar)
    if not newChar then return end
    local childAddConn, childRemConn, attrConn
    childAddConn = Core.trackCombat(newChar.ChildAdded:Connect(function(child)
        if child and (child:IsA("ForceField") or child:IsA("Humanoid") or child.Name == "Head" or child.Name == "HumanoidRootPart") then
            refreshPlayerCacheEntry(plr)
        end
    end))
    childRemConn = Core.trackCombat(newChar.ChildRemoved:Connect(function(child)
        if child and (child:IsA("ForceField") or child:IsA("Humanoid") or child.Name == "Head" or child.Name == "HumanoidRootPart") then
            refreshPlayerCacheEntry(plr)
        end
    end))
    attrConn = Core.trackCombat(newChar.AttributeChanged:Connect(function()
        refreshPlayerCacheEntry(plr)
    end))
    Core.trackCombat(newChar.AncestryChanged:Connect(function(_, parent)
        if not parent then
            if childAddConn then pcall(function() childAddConn:Disconnect() end) end
            if childRemConn then pcall(function() childRemConn:Disconnect() end) end
            if attrConn then pcall(function() attrConn:Disconnect() end) end
        end
    end))
end

local function hookPlayerCache(plr)
    refreshPlayerCacheEntry(plr)
    if plr.Character then
        bindCharCacheSignals(plr, plr.Character)
    end
    Core.trackCombat(plr.CharacterAdded:Connect(function(newChar)
        refreshPlayerCacheEntry(plr)
        bindCharCacheSignals(plr, newChar)
    end))
    Core.trackCombat(plr.CharacterRemoving:Connect(function()
        local entry = PlayerCache[plr]
        if entry then
            entry.char = nil
            entry.hum = nil
            entry.head = nil
            entry.root = nil
            entry.primary = nil
            entry.ff = nil
            entry.targetPart = nil
            entry.lastTrackPos = nil
            entry.obsVel = nil
            entry.lastStreamReq = nil
        end
    end))
end

local function initPlayerCache()
    for k in pairs(PlayerCache) do
        PlayerCache[k] = nil
    end
    ActiveShieldParts = {}
    for _, existingPlr in ipairs(Players:GetPlayers()) do
        hookPlayerCache(existingPlr)
    end
    refreshEnemyBaseShields()
    Core.trackCombat(Players.PlayerAdded:Connect(hookPlayerCache))
    Core.trackCombat(Players.PlayerRemoving:Connect(function(leavingPlr)
        PlayerCache[leavingPlr] = nil
    end))
    local cacheGen = Runtime.Gen
    playerCacheLoopStarted = true
    task.spawn(function()
        while cacheGen == Runtime.Gen and Config.Active and playerCacheLoopStarted do
            for _, plr in ipairs(Players:GetPlayers()) do
                refreshPlayerCacheEntry(plr)
            end
            refreshEnemyBaseShields()
            task.wait(0.65)
        end
    end)
end

local function getPredictedPartPos(part, entry, dtLead)
    if not (part and part.Parent) then
        return Vector3.zero
    end
    local basePos = part.Position
    local asmVel = part.AssemblyLinearVelocity
    local hum = entry and entry.hum
    local seat = hum and hum.SeatPart
    if seat and seat:IsA("BasePart") then
        local seatVel = seat.AssemblyLinearVelocity
        if asmVel.Magnitude < 1.5 and seatVel.Magnitude > asmVel.Magnitude then
            asmVel = seatVel
        end
    end
    local okArp, arp = pcall(function() return part.AssemblyRootPart end)
    if okArp and arp and arp ~= part and arp:IsA("BasePart") then
        asmVel = asmVel + arp.AssemblyAngularVelocity:Cross(basePos - arp.Position)
    end

    local obsVel = (entry and entry.obsVel) or Vector3.zero
    local vel
    if obsVel.Magnitude > 1.5 and asmVel.Magnitude < obsVel.Magnitude * 0.35 then
        vel = obsVel
    elseif asmVel.Magnitude > 1.5 and obsVel.Magnitude > 1.5 then
        vel = asmVel * 0.55 + obsVel * 0.45
    else
        vel = (asmVel.Magnitude >= obsVel.Magnitude) and asmVel or obsVel
    end
    return basePos + vel * M.clamp(dtLead or lastCombatDt, 0, 0.06)
end

local function solveBallisticIntercept(origin, targetPart, entry, projSpeed, gravityVec, forwardAccel)
    local targetPos = (targetPart and targetPart.Parent) and targetPart.Position or Vector3.zero
    local vel = Vector3.zero
    if targetPart and targetPart.Parent then
        local pred = getPredictedPartPos(targetPart, entry, 1)
        vel = pred - targetPos
    end
    local speed = tonumber(projSpeed) or 600
    if speed <= 1 then speed = 600 end
    local fwdAcc = M.max(0, tonumber(forwardAccel) or 0)
    local grav = (typeof(gravityVec) == "Vector3") and gravityVec or Vector3.zero
    local rel = targetPos - origin
    local relDist = rel.Magnitude
    if relDist < 0.001 then
        return Vector3.new(0, 0, -1), targetPos
    end

    local t
    if fwdAcc > 1 then
        t = M.clamp((-speed + M.sqrt(speed * speed + 2 * fwdAcc * relDist)) / fwdAcc, 0.001, 15)
    else
        t = M.clamp(relDist / speed, 0.001, 15)
    end

    for _ = 1, 12 do
        local q = rel + vel * t - grav * (0.5 * t * t)
        local qLen = q.Magnitude
        if qLen < 0.001 then break end
        local travelDist = speed * t + 0.5 * fwdAcc * t * t
        local err = qLen - travelDist
        if M.abs(err) < 0.05 then
            return q / qLen, origin + q
        end
        local deriv = q:Dot(vel - grav * t) / qLen - (speed + fwdAcc * t)
        if M.abs(deriv) < 0.001 then break end
        local nextT = t - err / deriv
        if nextT <= 0 or nextT > 15 then break end
        t = nextT
    end

    local q = rel + vel * t - grav * (0.5 * t * t)
    if q.Magnitude > 0.001 then
        return q.Unit, origin + q
    end
    local fallbackPred = targetPos + vel * M.clamp(relDist / speed, 0.01, 0.45)
    return (fallbackPred - origin).Unit, fallbackPred
end

local function worldToScreenInf(cam, worldPos)
    local p = cam:WorldToViewportPoint(worldPos)
    if p.Z <= 0 then
        return p, false
    end
    local vp = cam.ViewportSize
    return p, (p.X >= 0 and p.X <= vp.X and p.Y >= 0 and p.Y <= vp.Y)
end

local VEHICLE_CONTAINER_NAMES = {
    ["Boat Workspace"]       = true,
    ["Ship Workspace"]       = true,
    ["Naval Workspace"]      = true,
    ["Submarine Workspace"]  = true,
    ["Tank Workspace"]       = true,
    ["Vehicle Workspace"]    = true,
    ["Helicopter Workspace"] = true,
    ["Heli Workspace"]       = true,
    ["Hovercraft Workspace"] = true,
    ["Plane Workspace"]      = true,
    ["Jet Workspace"]        = true,
    ["Aircraft Workspace"]   = true,
    ["Gunship Workspace"]    = true,
    ["Drone Workspace"]      = true,
    ["Turret Workspace"]     = true,
    ["ACS_WorkSpace"]        = true,
    ["Game Systems"]         = true,
    ["Vehicles"]             = true,
}

local STOP_CONTAINER_NAMES = {
    ["Workspace"]        = true,
    ["PurchasedObjects"] = true,
    ["Tycoons"]          = true,
}
for k, v in pairs(VEHICLE_CONTAINER_NAMES) do
    STOP_CONTAINER_NAMES[k] = v
end

local function isVehicleWorkspaceContainer(inst)
    if not inst then return false end
    local n = inst.Name
    if VEHICLE_CONTAINER_NAMES[n] then
        return n ~= "ACS_WorkSpace" and n ~= "Game Systems"
    end
    local nl = n:lower()
    if nl:find("acs", 1, true) or nl:find("fire", 1, true) or nl:find("fx", 1, true)
        or nl:find("sound", 1, true) or nl:find("debris", 1, true) or nl:find("projectile", 1, true) then
        return false
    end
    local hasVehKw = nl:find("heli", 1, true) or nl:find("plane", 1, true) or nl:find("jet", 1, true)
        or nl:find("aircraft", 1, true) or nl:find("boat", 1, true) or nl:find("ship", 1, true)
        or nl:find("sub", 1, true) or nl:find("naval", 1, true) or nl:find("tank", 1, true)
        or nl:find("veh", 1, true) or nl:find("hover", 1, true) or nl:find("gunship", 1, true)
        or nl:find("drone", 1, true)
    if hasVehKw then
        if nl:find("workspace", 1, true) or (inst.Parent and inst.Parent.Name == "Game Systems") then
            return true
        end
    end
    return false
end

local function getVehicleModelFromPart(part, charToSkip)
    if not part or not part:IsA("Instance") then
        return nil
    end
    local cur = part
    local bestModel = nil
    while cur and cur ~= workspace do
        if cur:IsA("Model") and cur ~= charToSkip then
            if STOP_CONTAINER_NAMES[cur.Name] or isVehicleWorkspaceContainer(cur) then
                break
            end
            bestModel = cur
            local p = cur.Parent
            if p == workspace or (p and (STOP_CONTAINER_NAMES[p.Name] or isVehicleWorkspaceContainer(p))) then
                return cur
            end
        elseif STOP_CONTAINER_NAMES[cur.Name] or isVehicleWorkspaceContainer(cur) then
            break
        end
        cur = cur.Parent
    end
    return bestModel
end

local function getLocalVehicleAndSeat()
    local myEntry = PlayerCache[Player]
    local char = Player.Character
    local hum = (myEntry and myEntry.hum and myEntry.hum.Parent == char and myEntry.hum)
        or (char and char:FindFirstChildOfClass("Humanoid"))
    local seat = hum and hum.SeatPart
    if seat and seat:IsA("BasePart") then
        local myVeh = getVehicleModelFromPart(seat, char)
        return myVeh, seat
    end
    -- Fallback for custom seat/weld rigs where Humanoid.SeatPart is unset
    local root = (myEntry and myEntry.root and myEntry.root.Parent == char and myEntry.root)
        or (char and char:FindFirstChild("HumanoidRootPart"))
    if root then
        local okW, rootPart = pcall(root.GetRootPart, root)
        if okW and rootPart and rootPart ~= root and not rootPart:IsDescendantOf(char) then
            local myVeh = getVehicleModelFromPart(rootPart, char)
            if myVeh then
                return myVeh, rootPart
            end
        end
    end
    return nil, nil
end

local function getLocalVehicleClass(myVeh, mySeat)
    if not (myVeh and myVeh.Parent) then
        return nil, false
    end
    local pName = (myVeh.Parent and myVeh.Parent.Name or ""):lower()
    local mName = myVeh.Name:lower()
    local sName = (mySeat and mySeat.Name or ""):lower()
    local isGunnerSeat = sName:find("gunner", 1, true) ~= nil
        or sName:find("turret", 1, true) ~= nil
        or sName:find("copilot", 1, true) ~= nil
        or sName:find("weapon", 1, true) ~= nil

    if pName:find("heli", 1, true) or pName:find("plane", 1, true) or pName:find("jet", 1, true)
        or pName:find("aircraft", 1, true) or pName:find("gunship", 1, true) or pName:find("drone", 1, true)
        or mName:find("heli", 1, true) or mName:find("apache", 1, true) or mName:find("viper", 1, true)
        or mName:find("chinook", 1, true) or mName:find("hind", 1, true) or mName:find("blackhawk", 1, true)
        or mName:find("littlebird", 1, true) or mName:find("huey", 1, true) or mName:find("mi-", 1, true)
        or mName:find("ka-", 1, true) or mName:find("ah-", 1, true) or mName:find("uh-", 1, true)
        or mName:find("jet", 1, true) or mName:find("plane", 1, true) or mName:find("f-14", 1, true)
        or mName:find("f-15", 1, true) or mName:find("f-16", 1, true) or mName:find("f-22", 1, true)
        or mName:find("f-35", 1, true) or mName:find("su-", 1, true) or mName:find("mig", 1, true)
        or mName:find("a-10", 1, true) or mName:find("harrier", 1, true) or mName:find("bomber", 1, true)
        or mName:find("eurofighter", 1, true) or mName:find("gripen", 1, true) or mName:find("spitfire", 1, true)
        or mName:find("mustang", 1, true) or mName:find("stuka", 1, true) or mName:find("zero", 1, true)
        or mName:find("p-51", 1, true) or mName:find("b-2", 1, true) or mName:find("ac-130", 1, true) then
        return "Aircraft", isGunnerSeat
    end

    if pName:find("sub", 1, true) or pName:find("boat", 1, true) or pName:find("ship", 1, true)
        or pName:find("naval", 1, true) or mName:find("sub", 1, true) or mName:find("ship", 1, true)
        or mName:find("boat", 1, true) or mName:find("destroyer", 1, true) or mName:find("zumwalt", 1, true)
        or mName:find("u-boat", 1, true) or mName:find("patrol", 1, true) or mName:find("corvette", 1, true)
        or mName:find("frigate", 1, true) or mName:find("carrier", 1, true) then
        return "Naval", isGunnerSeat
    end

    return "Ground", isGunnerSeat
end

local LauncherToolCache = setmetatable({}, {__mode = "k"})

local function classifyToolAsLauncher(tool)
    if not (tool and tool:IsA("Tool")) then
        return false, false
    end
    local cached = LauncherToolCache[tool]
    if cached ~= nil then
        return cached.isLauncher, cached.isGuided
    end
    local ln = tool.Name:lower()
    if ln:find("stinger", 1, true) or ln:find("javelin", 1, true) or ln:find("igla", 1, true)
        or ln:find("fgm", 1, true) or ln:find("fim", 1, true) or ln:find("strela", 1, true)
        or ln:find("lock", 1, true) then
        LauncherToolCache[tool] = {isLauncher = true, isGuided = true}
        return true, true
    end
    if ln:find("rpg", 1, true) or ln:find("panzer", 1, true) or ln:find("carl", 1, true)
        or ln:find("smaw", 1, true) or ln:find("at4", 1, true) or ln:find("at-4", 1, true)
        or ln:find("bazooka", 1, true) or ln:find("law", 1, true) or ln:find("m72", 1, true)
        or ln:find("m202", 1, true) or ln:find("m320", 1, true) or ln:find("m79", 1, true)
        or ln:find("milkor", 1, true) or ln:find("rocket", 1, true) or ln:find("missile", 1, true)
        or ln:find("launcher", 1, true) or tool:FindFirstChild("RocketSystem") then
        LauncherToolCache[tool] = {isLauncher = true, isGuided = false}
        return true, false
    end
    for _, d in ipairs(tool:GetDescendants()) do
        if d:IsA("ModuleScript") then
            local dn = d.Name:lower()
            if dn == "settings" or dn == "config" or dn:find("rocket", 1, true) then
                local okR, tbl = pcall(require, d)
                if okR and type(tbl) == "table" then
                    if rawget(tbl, "RocketAmount") ~= nil or rawget(tbl, "ExpName") ~= nil
                        or rawget(tbl, "RocketSpeed") ~= nil or rawget(tbl, "ExpRadius") ~= nil then
                        local guided = (rawget(tbl, "LockOnRange") ~= nil or rawget(tbl, "LockTime") ~= nil or rawget(tbl, "LockOn") == true)
                        LauncherToolCache[tool] = {isLauncher = true, isGuided = guided}
                        return true, guided
                    end
                end
            end
        end
    end
    LauncherToolCache[tool] = {isLauncher = false, isGuided = false}
    return false, false
end

local function isLocalUsingLauncher()
    local char = Player.Character
    if not char then return false end
    for _, ch in ipairs(char:GetChildren()) do
        if ch:IsA("Tool") then
            local isL = classifyToolAsLauncher(ch)
            if isL then return true end
        end
    end
    return false
end

local cachedTycoonTurrets = {}
local lastTycoonTurretScan = -100

local function isTurretOrCramModelName(nl)
    if nl:find("door", 1, true) or nl:find("hatch", 1, true) or nl:find("camera", 1, true)
        or nl:find("shield", 1, true) or nl:find("panel", 1, true) or nl:find("start", 1, true) then
        return false
    end
    return nl:find("cram", 1, true) ~= nil or nl:find("c-ram", 1, true) ~= nil
        or nl:find("ciws", 1, true) ~= nil or nl:find("phalanx", 1, true) ~= nil
        or nl:find("turret", 1, true) ~= nil or nl:find("artillery", 1, true) ~= nil
        or nl:find("anti-air", 1, true) ~= nil or nl:find("antiair", 1, true) ~= nil
        or nl:find("aa gun", 1, true) ~= nil or nl:find("aagun", 1, true) ~= nil
        or nl:find("cannon", 1, true) ~= nil or nl:find("bunker gun", 1, true) ~= nil
        or nl:find("patriot", 1, true) ~= nil or nl:find("flak", 1, true) ~= nil
        or nl:find("sam ", 1, true) ~= nil or nl == "sam"
end

local function extractRocketBallisticsFromRoot(root)
    if not (root and root.Parent) then return nil end
    local mod = root:FindFirstChild("RocketSettings") or root:FindFirstChild("RocketSettings", true)
    if not (mod and mod:IsA("ModuleScript")) then
        for _, d in ipairs(root:GetDescendants()) do
            if d:IsA("ModuleScript") then
                local dn = d.Name:lower()
                if dn == "rocketsettings" or dn == "missilesettings" or dn == "settings" then
                    local okR, tbl = pcall(require, d)
                    if okR and type(tbl) == "table" and (rawget(tbl, "velocity") ~= nil or rawget(tbl, "RocketSpeed") ~= nil or rawget(tbl, "RocketAmount") ~= nil or rawget(tbl, "ExpName") ~= nil) then
                        local v = tonumber(tbl.velocity) or tonumber(tbl.Velocity) or tonumber(tbl.RocketSpeed) or 300
                        local acc = tonumber(tbl.Acceleration) or tonumber(tbl.acceleration) or 0
                        local g = (typeof(tbl.gravity) == "Vector3" and tbl.gravity)
                            or (typeof(tbl.Gravity) == "Vector3" and tbl.Gravity)
                            or Vector3.new(0, -20, 0)
                        if Config.GunNoDrop then g = Vector3.zero end
                        return v, acc, g
                    end
                end
            end
        end
        return nil
    end
    local okR, tbl = pcall(require, mod)
    if okR and type(tbl) == "table" then
        local v = tonumber(tbl.velocity) or tonumber(tbl.Velocity) or tonumber(tbl.RocketSpeed) or 300
        local acc = tonumber(tbl.Acceleration) or tonumber(tbl.acceleration) or 0
        local g = (typeof(tbl.gravity) == "Vector3" and tbl.gravity)
            or (typeof(tbl.Gravity) == "Vector3" and tbl.Gravity)
            or Vector3.new(0, -20, 0)
        if Config.GunNoDrop then g = Vector3.zero end
        return v, acc, g
    end
    return nil
end

local function readEquippedLauncherBallistics()
    local char = Player.Character
    if char then
        for _, ch in ipairs(char:GetChildren()) do
            if ch:IsA("Tool") and classifyToolAsLauncher(ch) then
                local v, acc, g = extractRocketBallisticsFromRoot(ch)
                if v then return v, acc, g end
            end
        end
    end
    return 300, 300, (Config.GunNoDrop and Vector3.zero or Vector3.new(0, -20, 0))
end

local function readVehicleRocketBallistics(weaponInst, myVeh)
    if typeof(weaponInst) == "Instance" then
        local v, acc, g = extractRocketBallisticsFromRoot(weaponInst)
        if v then return v, acc, g end
    end
    if typeof(myVeh) == "Instance" then
        local v, acc, g = extractRocketBallisticsFromRoot(myVeh)
        if v then return v, acc, g end
    end
    return 450, 300, (Config.GunNoDrop and Vector3.zero or Vector3.new(0, -20, 0))
end

local function getLocalTycoonModel()
    local tycRoot = workspace:FindFirstChild("Tycoon")
    local tycoons = (tycRoot and tycRoot:FindFirstChild("Tycoons")) or workspace:FindFirstChild("Tycoons")
    if not tycoons then return nil end
    local teamName = Player.Team and Player.Team.Name or nil
    for _, tycoon in ipairs(tycoons:GetChildren()) do
        local ownerVal = tycoon:FindFirstChild("Owner")
        if ownerVal then
            if ownerVal:IsA("ObjectValue") and ownerVal.Value == Player then
                return tycoon
            elseif ownerVal:IsA("StringValue") and (ownerVal.Value == Player.Name or ownerVal.Value == Player.DisplayName) then
                return tycoon
            elseif ownerVal:IsA("IntValue") and ownerVal.Value == Player.UserId then
                return tycoon
            end
        end
        if teamName and tycoon.Name == teamName then
            return tycoon
        end
    end
    return nil
end

local function getLocalTycoonTurrets(forceFresh)
    local now = M.clock()
    if (not forceFresh) and (now - lastTycoonTurretScan) < 2.0 then
        return cachedTycoonTurrets
    end
    lastTycoonTurretScan = now
    local found = {}
    local seen = {}
    local myTycoon = getLocalTycoonModel()
    if myTycoon then
        local scanContainers = {}
        local po = myTycoon:FindFirstChild("PurchasedObjects")
        if po then scanContainers[#scanContainers + 1] = po end
        scanContainers[#scanContainers + 1] = myTycoon
        for _, box in ipairs(scanContainers) do
            for _, ch in ipairs(box:GetChildren()) do
                if (ch:IsA("Model") or ch:IsA("Folder")) and not seen[ch] then
                    local nl = ch.Name:lower()
                    if isTurretOrCramModelName(nl) then
                        seen[ch] = true
                        found[#found + 1] = ch
                    elseif box == po then
                        -- Also catch purchased objects that contain a turret/CRAM Settings module or Overheat value
                        for _, sub in ipairs(ch:GetDescendants()) do
                            if sub:IsA("ModuleScript") then
                                local sn = sub.Name:lower()
                                if sn == "settings" or sn:find("turret", 1, true) or sn:find("cram", 1, true) then
                                    seen[ch] = true
                                    found[#found + 1] = ch
                                    break
                                end
                            elseif (sub:IsA("NumberValue") or sub:IsA("IntValue")) and sub.Name:lower():find("overheat", 1, true) then
                                seen[ch] = true
                                found[#found + 1] = ch
                                break
                            end
                        end
                    end
                end
            end
        end
    end
    cachedTycoonTurrets = found
    return found
end

local function isPointOverHubWindow(x, y)
    local UI = Runtime.UI
    local frame = UI and UI.Main
    if not (frame and frame.Visible and not Config.Minimized) then
        return false
    end
    local pos = frame.AbsolutePosition
    local sz = frame.AbsoluteSize
    return x >= pos.X and x <= (pos.X + sz.X) and y >= (pos.Y - 36) and y <= (pos.Y + sz.Y + 36)
end

local function isNearCenterOrCursor(cam, x, y)
    local center1 = Vector2.zero
    local vp = cam.ViewportSize
    local center2 = Vector2.new(vp.X * 0.5, vp.Y * 0.5)
    local mouseLoc = UIS:GetMouseLocation()
    if UIS.TouchEnabled or UIS.MouseBehavior == Enum.MouseBehavior.LockCenter then
        center1 = center2
    else
        center1 = mouseLoc
    end
    local inset = Vector2.zero
    pcall(function()
        if GuiService then
            inset = GuiService:GetGuiInset()
        end
    end)
    local center3 = mouseLoc - inset
    for _, c in ipairs({center1, center2, mouseLoc, center3}) do
        local dx, dy = x - c.X, y - c.Y
        if (dx * dx + dy * dy) <= 7225 then
            return true
        end
    end
    return false
end

local function isWindowOrPassPart(inst, inEnemyVeh)
    if not inst or not inst:IsA("BasePart") then
        return false
    end
    if inst:IsA("Seat") or inst:IsA("VehicleSeat") then
        return true
    end
    if isActiveBaseShieldBarrier(inst) then
        return false
    end
    if inst.Material == Enum.Material.ForceField then
        return true
    end
    local p = inst.Parent
    if p and (p:IsA("Accessory") or p:IsA("Tool")) then
        return true
    end
    if inst:GetAttribute("BulletPassthrough") == true then
        return true
    end
    local n = inst.Name:lower()
    if n:find("window", 1, true) or n:find("glass", 1, true) or n:find("windshield", 1, true) or n:find("windscreen", 1, true) or n:find("canopy", 1, true) or n:find("visor", 1, true) then
        return true
    end
    if inst.Material == Enum.Material.Glass then
        return true
    end
    local tr = inst.Transparency
    if tr >= 0.15 and tr <= 0.95 then
        if inst.Material ~= Enum.Material.Neon and (inEnemyVeh or inst.Material == Enum.Material.SmoothPlastic or inst.Material == Enum.Material.Plastic or not inst.CanCollide or M.min(inst.Size.X, inst.Size.Y, inst.Size.Z) <= 2.5) then
            return true
        end
    end
    if not inst.CanCollide and tr > 0.95 then
        if n:find("hitbox", 1, true) or n:find("armor", 1, true) or n:find("hull", 1, true) or n:find("shield", 1, true) then
            return false
        end
        return not inEnemyVeh
    end
    return false
end

do
    local vaults = Env.__YUI_GUNMODS_VAULTS
    if type(vaults) ~= "table" then
        vaults = {
            TableVault     = setmetatable({}, {__mode = "k"}),
            ValueVault     = setmetatable({}, {__mode = "k"}),
            AttrVault      = setmetatable({}, {__mode = "k"}),
            AmmoTableVault = setmetatable({}, {__mode = "k"}),
            AmmoValueVault = setmetatable({}, {__mode = "k"}),
            AmmoAttrVault  = setmetatable({}, {__mode = "k"}),
        }
        Env.__YUI_GUNMODS_VAULTS = vaults
    end
    local TableVault     = vaults.TableVault
    local ValueVault     = vaults.ValueVault
    local AttrVault      = vaults.AttrVault
    local AmmoTableVault = vaults.AmmoTableVault
    local AmmoValueVault = vaults.AmmoValueVault
    local AmmoAttrVault  = vaults.AmmoAttrVault

    local WeaponTablesSet = setmetatable({}, {__mode = "k"})
    local WeaponTablesList = {} -- entries: {tbl = t, isVehicle = bool, wKind = string}
    local ScannedModules = setmetatable({}, {__mode = "k"})
    local rsScanDone = false
    local watcherConns = {}
    local lastGcScanT = -100
    local gunModOpGen = 0

    local AMMO_KEY_SET = {
        ammo = true, currentammo = true, maxammo = true, ammoamount = true,
        mag = true, magsize = true, magcapacity = true, magazine = true,
        clip = true, clipsize = true, bcount = true,
        bullets = true, bulletcount = true, rounds = true, maxrounds = true, currentrounds = true,
        shots = true, maxshots = true, charges = true, uses = true,
        ammoingun = true, ammoinmagazine = true, ammoinmag = true, ammoinclip = true,
        currentmag = true, magammo = true, maxmag = true, storedammo = true,
        reserveammo = true, spareammo = true, ammostorage = true, storageammo = true,
        ammopool = true, poolammo = true, remainingammo = true, ammoremaining = true,
        launcherammo = true, turretammo = true, cannonammo = true,
        rocketammo = true, missileammo = true,
        rockets = true, rocketsleft = true, rocketcount = true, rocketamount = true, maxrockets = true,
        missiles = true, missilesleft = true, missilecount = true, missileamount = true, maxmissiles = true,
        torpedoes = true, torpedoesleft = true, torpedocount = true, torpedoamount = true, maxtorpedoes = true,
        bombs = true, bombsleft = true, bombcount = true, bombamount = true, maxbombs = true,
        ammoleft = true, roundsleft = true, bulletsleft = true, shotsleft = true,
        shells = true, shellcount = true,
        salvosize = true, maxsalvo = true, salvocount = true, barragecount = true,
        capacity = true,
    }

    local INF_BOOL_KEY_SET = {
        infiniteammo = true, infammo = true, unlimitedammo = true,
    }

    local OVERHEAT_CAP_KEY_SET = {
        overheatcount = true, overheatmax = true, overheatlimit = true,
        bulletstilloverheat = true, overheatshots = true, overheatcap = true,
        maxoverheat = true, maxheat = true,
    }

    local OVERHEAT_ZERO_KEY_SET = {
        heat = true, currentheat = true, overheat = true,
        overheated = true, isoverheated = true,
        heatpershot = true, heatperbullet = true, overheatpershot = true,
        overheatperbullet = true, overheatincrement = true, overheatrate = true,
        heatrate = true, heatgain = true,
    }

    local OVERHEAT_COOL_KEY_SET = {
        cooldowntime = true, depletedelay = true, overheattime = true,
        overheatduration = true, overheatcooldown = true, cooltime = true,
        cooldownduration = true,
    }

    local RELOAD_KEY_SET = {
        reloadtime = true, reloaddelay = true, reloadcooldown = true,
        timetoreload = true, reloadduration = true,
        rocketreload = true, rocketreloadtime = true,
        missilereload = true, missilereloadtime = true,
        torpedoreload = true,
    }

    local RPM_KEY_SET = {
        rpm = true, roundsperminute = true, fireraterpm = true,
    }

    local SPS_KEY_SET = {
        shotspersecond = true,
    }

    local RATE_KEY_SET = {
        firerate = true, shootrate = true, rateoffire = true, rof = true,
        turretfirerate = true, cannonfirerate = true, rocketfirerate = true,
        cyclerate = true,
    }

    local DELAY_KEY_SET = {
        firecooldown = true, shootcooldown = true, firedelay = true,
        shotdelay = true, shootdelay = true, firetime = true, shoottime = true,
        timebetweenshots = true, delaybetweenshots = true, fireinterval = true,
        bolttime = true, chambertime = true, cycletime = true,
        shotcooldown = true, attackcooldown = true,
        rocketcooldown = true, rocketdelay = true, missilecooldown = true, missiledelay = true,
        cannoncooldown = true, cannondelay = true, turretcooldown = true, turretdelay = true,
        minigundelay = true, torpedocooldown = true, torpedodelay = true,
        bombcooldown = true, bombdelay = true,
        barragecooldown = true, salvocooldown = true,
        burstcooldown = true, burstdelay = true,
    }

    local SPEED_KEY_SET = {
        bulletspeed = true, bulletvelocity = true, velocity = true, muzzlevelocity = true,
        projectilespeed = true, projectilevelocity = true,
        rocketspeed = true, rocketvelocity = true, missilespeed = true, missilevelocity = true,
        torpedospeed = true, shellspeed = true, cannonspeed = true, turretspeed = true,
        bspeed = true,
    }

    local RANGE_KEY_SET = {
        range = true, maxrange = true, maxdistance = true, bulletdistance = true,
        distance = true, rocketrange = true, missilerange = true, torpedorange = true,
    }

    local DROP_KEY_SET = {
        bulletdrop = true, drop = true, gravity = true, bulletgravity = true,
        projectilegravity = true, rocketgravity = true, dropmultiplier = true,
        bdrop = true,
    }

    local RECOIL_KEY_SET = {
        recoil = true, vrecoil = true, hrecoil = true, recoilpower = true,
        recoilup = true, recoilside = true, recoilleft = true, recoilright = true,
        recoilmin = true, recoilmax = true, camrecoil = true, camerarecoil = true,
        camshake = true, camerashake = true, recoilshake = true, kickback = true,
        gunkick = true, viewkick = true, gunrecoil = true, aimrecoil = true,
        hiprecoil = true, verticalrecoil = true, horizontalrecoil = true,
        rotationalrecoil = true, canrecoil = true, recoilenabled = true,
        rotinfluence = true, posinfluence = true, magnitude = true, roughness = true,
    }

    local SPREAD_KEY_SET = {
        spread = true, minspread = true, maxspread = true, aimspread = true,
        hipspread = true, bspread = true, bulletspread = true, crouchspread = true,
        movespread = true, walkspread = true, jumpspread = true, hipfirespread = true,
        adsspread = true, firespread = true, shotspread = true, spreadangle = true,
        spreadmin = true, spreadmax = true, dispersion = true, inaccuracy = true,
        aimsway = true, gunsway = true,
    }

    local function isHandheldServerValidated()
        return ReplicatedStorage:FindFirstChild("BulletFireSystem") ~= nil
    end

    function GunMods.getFireRates()
        if not Config.GunFireRateEnabled then
            return nil, nil, nil
        end
        local raw = tonumber(Config.GunFireRateValue)
        if raw == nil or raw ~= raw then raw = 1200 end
        local rpm, sps, delay
        if raw == M.huge or raw >= 60000 or raw <= 0 then
            delay = 0.005
            sps = 1 / delay
            rpm = 60 / delay
        elseif raw < 1 then
            delay = M.max(0.005, raw)
            sps = 1 / delay
            rpm = 60 / delay
        else
            rpm = M.min(raw, 60 / 0.005)
            sps = rpm / 60
            delay = M.max(0.005, 60 / rpm)
        end
        return rpm, sps, delay
    end

    function GunMods.getEffSpeed()
        if not Config.GunBulletSpeedEnabled then
            return nil
        end
        local raw = tonumber(Config.GunBulletSpeedValue)
        if raw == nil or raw ~= raw then raw = 5000 end
        if raw == M.huge or raw >= 95000 then
            return 95000
        end
        return M.max(1, raw)
    end

    function GunMods.getEffRange()
        if not Config.GunRangeEnabled then
            return nil
        end
        local raw = tonumber(Config.GunRangeValue)
        if raw == nil or raw ~= raw then raw = M.huge end
        if raw == M.huge or raw >= 1e6 then
            return 1e6
        end
        return M.max(1, raw)
    end

    local function cloneValue(v)
        if type(v) ~= "table" then return v end
        local c = {}
        for k, sub in pairs(v) do
            c[k] = sub
        end
        return c
    end

    local function isSafeTable(tbl)
        if type(tbl) ~= "table" then return false end
        if tbl == Config or tbl == DefaultConfig or tbl == Env or tbl == Runtime
            or tbl == OriginalState or tbl == Core or tbl == GunMods
            or tbl == TableVault or tbl == ValueVault or tbl == AttrVault
            or tbl == AmmoTableVault or tbl == AmmoValueVault or tbl == AmmoAttrVault then
            return false
        end
        if table and table.isfrozen and table.isfrozen(tbl) then
            if setreadonly then
                pcall(setreadonly, tbl, false)
            end
            if table.isfrozen(tbl) then
                return false
            end
        end
        if getrawmetatable then
            local okM, mt = pcall(getrawmetatable, tbl)
            if okM and type(mt) == "table" and (type(rawget(mt, "__newindex")) == "function" or type(rawget(mt, "__index")) == "function") then
                return false
            end
        end
        return true
    end

    local function isPureNumericOrVecTable(tbl, depth)
        if depth > 3 or not isSafeTable(tbl) then return false end
        local seen = false
        for _, v in pairs(tbl) do
            local t = typeof(v)
            if t == "number" or t == "Vector2" or t == "Vector3" then
                seen = true
            elseif t == "table" then
                if not isPureNumericOrVecTable(v, depth + 1) then
                    return false
                end
                seen = true
            else
                return false
            end
        end
        return seen
    end

    local function isChassisTable(tbl)
        local c = 0
        for _, k in ipairs({"MaxSteer", "Horsepower", "Torque", "WheelRadius", "Suspension", "GearRatios", "Throttle", "FinalDrive", "PitchSpeed", "RollSpeed", "YawSpeed", "Lift", "HoverPower", "RotorSpeed", "StallSpeed"}) do
            if rawget(tbl, k) ~= nil then c += 1 end
        end
        return c >= 2
    end

    local function isRocketConfigTable(tbl)
        if type(tbl) ~= "table" then return false end
        return rawget(tbl, "RocketAmount") ~= nil or rawget(tbl, "ExpName") ~= nil
            or rawget(tbl, "ExplosionSettings") ~= nil or rawget(tbl, "RocketSpeed") ~= nil
            or rawget(tbl, "MissileSpeed") ~= nil or rawget(tbl, "TorpedoSpeed") ~= nil
    end

    -- Recursive weapon config table detector (handles nested Helicopter/Plane/Ship/Submarine weapon modules)
    local function looksLikeWeaponConfigTable(tbl, depth, visited, minHits)
        depth = depth or 0
        minHits = minHits or 2
        if depth > 4 or not isSafeTable(tbl) or isChassisTable(tbl) then return false end
        visited = visited or {}
        if visited[tbl] then return false end
        visited[tbl] = true

        local hits = 0
        local count = 0
        for k, v in pairs(tbl) do
            count += 1
            if count > 180 then break end
            if type(k) == "string" then
                local kl = k:lower():gsub("_", "")
                if type(v) == "number" or type(v) == "boolean" or typeof(v) == "Vector3" then
                    if RATE_KEY_SET[kl] or RPM_KEY_SET[kl] or DELAY_KEY_SET[kl]
                        or SPREAD_KEY_SET[kl] or SPEED_KEY_SET[kl] or DROP_KEY_SET[kl]
                        or OVERHEAT_CAP_KEY_SET[kl] or OVERHEAT_ZERO_KEY_SET[kl]
                        or kl == "rocketamount" or kl == "reloadtime" or kl == "magsize" or kl == "clipsize" then
                        hits += 1
                        if hits >= minHits then return true end
                    end
                elseif type(v) == "table" and depth < 4 then
                    if not kl:find("sound", 1, true) and not kl:find("anim", 1, true)
                        and not kl:find("color", 1, true) and not kl:find("camera", 1, true) then
                        if looksLikeWeaponConfigTable(v, depth + 1, visited, minHits) then
                            return true
                        end
                    end
                end
            end
        end
        return false
    end

    local PURE_CONFIG_MOD_NAMES = {
        settings = true, acs_settings = true, config = true, configuration = true,
        weaponstats = true, gunstats = true, stats = true, variaveis = true,
        turretsettings = true, rocketsettings = true, missilesettings = true,
        torpedosettings = true, weaponsettings = true, gunsettings = true,
        cannonsettings = true, bombsettings = true, planesettings = true,
        helisettings = true, boatsettings = true, shipsettings = true,
        submarinesettings = true, weapons = true, turrets = true,
    }

    local function isWeaponConfigModuleName(inst, inVehicleTree)
        if not (inst and inst:IsA("ModuleScript")) then return false end
        local nl = inst.Name:lower()
        if nl:find("handler", 1, true) or nl:find("controller", 1, true)
            or nl:find("client", 1, true) or nl:find("server", 1, true)
            or nl:find("system", 1, true) or nl:find("redux", 1, true)
            or nl:find("sound", 1, true) or nl:find("fx", 1, true)
            or nl:find("anim", 1, true) or nl:find("chassis", 1, true)
            or nl:find("flight", 1, true) or nl:find("physics", 1, true)
            or nl:find("camera", 1, true) or nl:find("gui", 1, true)
            or nl:find("gamepass", 1, true) or nl:find("shop", 1, true)
            or nl:find("purchase", 1, true) or nl:find("product", 1, true)
            or nl:find("market", 1, true) then
            return false
        end
        if inVehicleTree then
            return true
        end
        if PURE_CONFIG_MOD_NAMES[nl] then
            return true
        end
        if nl:find("settings", 1, true) or nl:find("config", 1, true) or nl:find("weapon", 1, true)
            or nl:find("turret", 1, true) or nl:find("rocket", 1, true) or nl:find("missile", 1, true)
            or nl:find("torpedo", 1, true) or nl:find("cannon", 1, true)
            or nl:find("cram", 1, true) or nl:find("c-ram", 1, true) or nl:find("ciws", 1, true)
            or nl:find("phalanx", 1, true) or nl:find("artillery", 1, true) then
            return true
        end
        local p1 = inst.Parent
        local p2 = p1 and p1.Parent
        for _, anc in ipairs({p1, p2}) do
            if anc then
                local an = anc.Name:lower()
                if an == "configurations" or an == "settings" or an == "weapons" or an == "turrets" then
                    if inst:FindFirstAncestorOfClass("Tool") or anc == ReplicatedStorage:FindFirstChild("Configurations")
                        or (p2 and p2.Name == "Configurations") then
                        return true
                    end
                    local par = anc.Parent
                    while par and par ~= game do
                        if par:IsA("Tool") or par:IsA("Model") then
                            return true
                        end
                        par = par.Parent
                    end
                end
            end
        end
        return false
    end

    local function isVehicleRelatedInstance(inst)
        if not inst then return false end
        local ancTool = inst:FindFirstAncestorOfClass("Tool")
        if ancTool then
            local isL = classifyToolAsLauncher(ancTool)
            return isL == true
        end
        local cur = inst
        local sawLauncherName = false
        while cur and cur ~= game do
            local nl = cur.Name:lower()
            if nl:find("rpg", 1, true) or nl:find("rocket", 1, true) or nl:find("stinger", 1, true)
                or nl:find("javelin", 1, true) or nl:find("panzer", 1, true) or nl:find("smaw", 1, true)
                or nl:find("at4", 1, true) or nl:find("bazooka", 1, true) or nl:find("launcher", 1, true) then
                sawLauncherName = true
            end
            if nl == "acs_guns" or nl == "guns" or nl == "tools" then
                return sawLauncherName
            end
            if nl:find("heli", 1, true) or nl:find("plane", 1, true) or nl:find("jet", 1, true)
                or nl:find("ship", 1, true) or nl:find("boat", 1, true) or nl:find("submarine", 1, true)
                or nl:find("tank", 1, true) or nl:find("turret", 1, true) or nl:find("gunship", 1, true)
                or nl:find("hover", 1, true) or nl:find("vehicle", 1, true) or nl:find("rocketsystem", 1, true)
                or nl:find("missile", 1, true) or nl:find("torpedo", 1, true) or nl == "game systems"
                or nl:find("cram", 1, true) or nl:find("c-ram", 1, true) or nl:find("ciws", 1, true)
                or nl:find("phalanx", 1, true) or nl:find("artillery", 1, true)
                or nl:find("antiair", 1, true) or nl:find("anti-air", 1, true)
                or nl == "purchasedobjects" then
                return true
            end
            cur = cur.Parent
        end
        return false
    end

    local function isTableVehicleShaped(tbl, depth, visited)
        depth = depth or 0
        if depth > 2 or type(tbl) ~= "table" then return false end
        visited = visited or {}
        if visited[tbl] then return false end
        visited[tbl] = true
        for k, v in pairs(tbl) do
            if type(k) == "string" then
                local kl = k:lower():gsub("_", "")
                if kl == "rocketspeed" or kl == "missilespeed" or kl == "torpedospeed"
                    or kl == "rocketamount" or kl == "missileamount" or kl == "bombamount"
                    or kl == "torpedoamount" or kl == "overheatcount" or kl == "overheatincrement"
                    or kl == "turretfirerate" or kl == "rocketcooldown" or kl == "barragecooldown"
                    or kl == "salvocooldown" or kl == "overheatlimit" or kl == "overheattime"
                    or kl == "overheatduration" or kl == "bulletstilloverheat" or kl == "expname"
                    or kl == "helicoptersdamage" or kl == "helicopterdamage" or kl == "planedamage"
                    or kl == "depletedelay" or kl == "wireguided" or kl == "bulletsize"
                    or kl == "utilitysettings" or kl == "ignorevehicle" or kl == "sequential"
                    or kl == "gunlist" or kl == "baseshield" or kl == "tracercolor" or kl == "bulletflarecolor" then
                    return true
                elseif type(v) == "table" and depth < 2 then
                    if kl == "damagesettings" and (rawget(v, "Tank") ~= nil or rawget(v, "Plane") ~= nil or rawget(v, "Helicopter") ~= nil or rawget(v, "Vehicle") ~= nil or rawget(v, "BaseShield") ~= nil or rawget(v, "Generic") ~= nil) then
                        return true
                    end
                    if isTableVehicleShaped(v, depth + 1, visited) then
                        return true
                    end
                end
            end
        end
        return false
    end

    -- Distinguish Explosive Cannons / Rockets (strict War Tycoon server validation on FireRate & BulletSpeed)
    -- from Non-Explosive Vehicle MGs (Coax MG, Miniguns -> safe at high RPM & speed) and Handheld Guns.
    local function classifyWeaponKind(tbl, isVehicleCtx)
        if type(tbl) == "table" then
            if isRocketConfigTable(tbl) or rawget(tbl, "WireGuided") ~= nil or rawget(tbl, "ReloadTime") ~= nil and rawget(tbl, "velocity") ~= nil then
                return "rocket"
            end
            if rawget(tbl, "BulletSize") ~= nil or rawget(tbl, "ExplosionRadius") ~= nil or rawget(tbl, "ExpRadius") ~= nil
                or rawget(tbl, "SplashDamage") ~= nil or rawget(tbl, "Sequential") ~= nil then
                return "explosive_turret"
            end
            local ds = rawget(tbl, "DamageSettings")
            if type(ds) == "table" then
                if rawget(ds, "BaseShield") ~= nil or rawget(ds, "Structure") ~= nil
                    or (tonumber(rawget(ds, "Tank")) or 0) >= 20
                    or (tonumber(rawget(ds, "Generic")) or 0) >= 25 then
                    return "explosive_turret"
                end
            end
            if isVehicleCtx or isTableVehicleShaped(tbl, 0) then
                return "mg_turret"
            end
        elseif isVehicleCtx then
            return "explosive_turret"
        end
        return "handheld"
    end

    local function isWarTycoonServerValidated()
        return Config.GunFireRateSafeDmg and isHandheldServerValidated()
    end

    local function allowUnsafeAmmoMutation()
        if not Config.GunInfAmmo then return false end
        return not isWarTycoonServerValidated()
    end

    local function classifyModKey(rawKey, isVehicleCtx)
        if type(rawKey) ~= "string" or rawKey == "" then return nil, nil end
        local kl = rawKey:lower():gsub("_", "")
        if kl:find("accuracy", 1, true) or kl:find("recovery", 1, true) or kl:find("decay", 1, true)
            or kl:find("damp", 1, true) or kl:find("sound", 1, true) or kl:find("audio", 1, true)
            or kl:find("anim", 1, true) or kl:find("cost", 1, true) or kl:find("price", 1, true)
            or kl:find("walkspeed", 1, true) or kl:find("jumppower", 1, true) or kl:find("lockon", 1, true)
            or kl:find("maxspeed", 1, true) or kl:find("turnspeed", 1, true) or kl:find("flyspeed", 1, true)
            or kl:find("gamepass", 1, true) or kl:find("passid", 1, true) or kl:find("productid", 1, true)
            or kl:find("robux", 1, true) or kl:find("purchase", 1, true) or kl:find("shop", 1, true) then
            return nil, nil
        end
        if RPM_KEY_SET[kl] then
            return "firerate", "rpm"
        elseif SPS_KEY_SET[kl] then
            return "firerate", "sps"
        elseif RATE_KEY_SET[kl] then
            return "firerate", "rate"
        elseif DELAY_KEY_SET[kl] then
            return "firerate", "delay"
        elseif OVERHEAT_CAP_KEY_SET[kl] then
            return "overheat", "cap"
        elseif OVERHEAT_ZERO_KEY_SET[kl] then
            return "overheat", "zero"
        elseif OVERHEAT_COOL_KEY_SET[kl] then
            return "overheat", "cool"
        elseif INF_BOOL_KEY_SET[kl] then
            return "ammo", "inf_bool"
        elseif RELOAD_KEY_SET[kl] then
            return "ammo", "reload"
        elseif SPEED_KEY_SET[kl] then
            return "speed", "speed"
        elseif RANGE_KEY_SET[kl] then
            return "range", "range"
        elseif DROP_KEY_SET[kl] then
            return "drop", "zero"
        elseif RECOIL_KEY_SET[kl] then
            return "recoil", (kl == "canrecoil" or kl == "recoilenabled") and "bool" or "zero"
        elseif SPREAD_KEY_SET[kl] then
            return "spread", "zero"
        end
        return nil, nil
    end

    local function computeModdedValue(cat, mode, origVal, isVehicleCtx, wKind)
        local t = typeof(origVal)
        local serverSafe = isWarTycoonServerValidated()
        wKind = wKind or (isVehicleCtx and "explosive_turret" or "handheld")

        if cat == "firerate" then
            if not Config.GunFireRateEnabled then return nil end
            if t ~= "number" or origVal ~= origVal or origVal <= 0 then return nil end
            local _, _, desiredDelay = GunMods.getFireRates()
            local origDelay, unitKind
            if mode == "delay" then
                origDelay = origVal
                unitKind = "delay"
            elseif mode == "sps" then
                origDelay = 1 / origVal
                unitKind = "sps"
            elseif mode == "rpm" then
                origDelay = 60 / origVal
                unitKind = "rpm"
            else
                if origVal < 1 then
                    origDelay = origVal
                    unitKind = "delay"
                else
                    origDelay = 60 / origVal
                    unitKind = "rpm"
                end
            end

            -- Per-weapon-class server-safe FireRate ceilings (prevents 0-damage on Explosive Cannons & Guns while
            -- keeping MGs/Miniguns blazing fast):
            --   mg_turret        -> up to 4.0x RPM (floor 0.02s = 3000 RPM)
            --   explosive_turret -> up to 1.22x RPM (preserves 100% explosive shell damage & impacts!)
            --   rocket           -> up to 1.25x RPM
            --   handheld         -> up to 1.08x RPM
            -- Safe Guard OFF -> full raw uncapped user Fire Rate value.
            local effDelay = desiredDelay
            if serverSafe and desiredDelay < origDelay then
                local minSafeDelay
                if wKind == "mg_turret" then
                    minSafeDelay = M.max(origDelay / 4.0, 0.02)
                elseif wKind == "explosive_turret" then
                    minSafeDelay = M.max(origDelay / 1.22, 0.05)
                elseif wKind == "rocket" then
                    minSafeDelay = M.max(origDelay / 1.25, 0.08)
                else
                    minSafeDelay = M.max(origDelay / 1.08, 0.05)
                end
                effDelay = M.max(desiredDelay, minSafeDelay)
            end
            if unitKind == "delay" then
                return effDelay
            elseif unitKind == "sps" then
                return 1 / effDelay
            else
                return 60 / effDelay
            end
        elseif cat == "speed" then
            if not Config.GunBulletSpeedEnabled or t ~= "number" or origVal <= 0 then return nil end
            local eff = GunMods.getEffSpeed()
            if not eff then return nil end
            -- Explosive cannons & handheld guns strictly validate travel time on War Tycoon servers!
            if serverSafe then
                local maxMult = (wKind == "mg_turret") and 2.5 or ((wKind == "rocket") and 1.20 or 1.12)
                return M.min(M.max(origVal, eff), origVal * maxMult)
            end
            return M.max(origVal, eff)
        elseif cat == "range" then
            if not Config.GunRangeEnabled or t ~= "number" or origVal <= 0 then return nil end
            local eff = GunMods.getEffRange()
            if not eff then return nil end
            if serverSafe then
                return M.min(M.max(origVal, eff), M.max(origVal * 3.0, 10000))
            end
            return M.max(origVal, eff)
        elseif cat == "drop" then
            if not Config.GunNoDrop then return nil end
            if t == "number" then return 0
            elseif t == "Vector3" then return Vector3.zero end
        elseif cat == "overheat" then
            if not Config.GunNoOverheat then return nil end
            if mode == "cap" then
                if t == "number" and origVal > 0 then return 99999 end
            elseif mode == "zero" then
                if t == "number" then return 0.001
                elseif t == "boolean" then return false end
            elseif mode == "cool" then
                if t == "number" and origVal > 0 then return 0.05 end
            end
        elseif cat == "ammo" then
            if not allowUnsafeAmmoMutation() then return nil end
            if mode == "inf_bool" then
                if t == "boolean" then return true end
            elseif mode == "reload" then
                if t == "number" and origVal > 0 then
                    return 0.05
                end
            end
        elseif cat == "recoil" then
            if not Config.GunNoRecoil then return nil end
            if t == "number" then return 0
            elseif t == "boolean" and mode == "bool" then return false
            elseif t == "Vector2" then return Vector2.zero
            elseif t == "Vector3" then return Vector3.zero
            elseif t == "table" and isPureNumericOrVecTable(origVal, 0) then return "__RECURSE__" end
        elseif cat == "spread" then
            if not Config.GunNoSpread then return nil end
            if t == "number" then return 0
            elseif t == "Vector2" then return Vector2.zero
            elseif t == "Vector3" then return Vector3.zero
            elseif t == "table" and isPureNumericOrVecTable(origVal, 0) then return "__RECURSE__" end
        end
        return nil
    end

    local function patchTableSubZero(tbl, cat, depth)
        if depth > 3 or not isPureNumericOrVecTable(tbl, depth) then return end
        local bv = TableVault[tbl]
        for k, v in pairs(tbl) do
            local kt = typeof(v)
            if kt == "number" and v ~= 0 then
                if not bv then bv = {}; TableVault[tbl] = bv end
                if not bv[k] then bv[k] = {cat = cat, orig = v} end
                pcall(function() tbl[k] = 0 end)
            elseif kt == "Vector2" and v ~= Vector2.zero then
                if not bv then bv = {}; TableVault[tbl] = bv end
                if not bv[k] then bv[k] = {cat = cat, orig = v} end
                pcall(function() tbl[k] = Vector2.zero end)
            elseif kt == "Vector3" and v ~= Vector3.zero then
                if not bv then bv = {}; TableVault[tbl] = bv end
                if not bv[k] then bv[k] = {cat = cat, orig = v} end
                pcall(function() tbl[k] = Vector3.zero end)
            elseif kt == "table" then
                patchTableSubZero(v, cat, depth + 1)
            end
        end
    end

    local function patchTable(tbl, isVehicleCtx, depth, visited, parentWKind)
        if depth > 4 or not isSafeTable(tbl) or isChassisTable(tbl) then return end
        visited = visited or {}
        if visited[tbl] then return end
        visited[tbl] = true

        local wKind = classifyWeaponKind(tbl, isVehicleCtx)
        if wKind == "handheld" and parentWKind and parentWKind ~= "handheld" then
            wKind = parentWKind
        end
        local allowAmmoHere = allowUnsafeAmmoMutation()

        for k, v in pairs(tbl) do
            if type(k) == "string" and type(v) ~= "function" then
                local kl = k:lower():gsub("_", "")
                if isVehicleCtx and Config.GunBulletSpeedEnabled and kl == "acceleration" and type(v) == "number" and v > 0 and isRocketConfigTable(tbl) then
                    local eff = GunMods.getEffSpeed()
                    if eff then
                        local bv = TableVault[tbl]
                        local savedOrig = (bv and bv[k] and bv[k].orig ~= nil) and bv[k].orig or v
                        local newVal = isWarTycoonServerValidated() and M.min(M.max(savedOrig, eff), savedOrig * 1.20) or M.max(savedOrig, eff)
                        if v ~= newVal then
                            if not bv then bv = {}; TableVault[tbl] = bv end
                            if not bv[k] then bv[k] = {cat = "speed", orig = savedOrig} end
                            pcall(function() tbl[k] = newVal end)
                        end
                    end
                elseif allowAmmoHere and AMMO_KEY_SET[kl] and type(v) == "number" and v >= 0 then
                    local av = AmmoTableVault[tbl]
                    if not av then av = {}; AmmoTableVault[tbl] = av end
                    if av[k] == nil then av[k] = v end
                    if v ~= 99999 then
                        pcall(function() tbl[k] = 99999 end)
                    end
                else
                    local cat, mode = classifyModKey(k, isVehicleCtx)
                    if cat then
                        local bv = TableVault[tbl]
                        local savedOrig = (bv and bv[k] and bv[k].orig ~= nil) and bv[k].orig or v
                        local newVal = computeModdedValue(cat, mode, savedOrig, isVehicleCtx, wKind)
                        if newVal == "__RECURSE__" then
                            patchTableSubZero(v, cat, depth + 1)
                        elseif newVal ~= nil and v ~= newVal then
                            if not bv then bv = {}; TableVault[tbl] = bv end
                            if not bv[k] then bv[k] = {cat = cat, orig = cloneValue(v)} end
                            pcall(function() tbl[k] = newVal end)
                        end
                    elseif type(v) == "table" and isSafeTable(v) and not isChassisTable(v) then
                        if not kl:find("sound", 1, true) and not kl:find("anim", 1, true)
                            and not kl:find("color", 1, true) and not kl:find("camera", 1, true) then
                            patchTable(v, isVehicleCtx, depth + 1, visited, wKind)
                        end
                    end
                end
            end
        end
    end

    local function registerAndPatchTable(tbl, isVehicleCtx)
        if not (type(tbl) == "table" and isSafeTable(tbl) and not isChassisTable(tbl)) then
            return
        end
        local existing = WeaponTablesSet[tbl]
        local wKind = classifyWeaponKind(tbl, isVehicleCtx)
        if not existing then
            local rec = {tbl = tbl, isVehicle = isVehicleCtx, wKind = wKind}
            WeaponTablesSet[tbl] = rec
            WeaponTablesList[#WeaponTablesList + 1] = rec
        else
            if isVehicleCtx and not existing.isVehicle then
                existing.isVehicle = true
            end
            existing.wKind = wKind
        end
        patchTable(tbl, isVehicleCtx or (existing and existing.isVehicle), 0, nil, wKind)
    end

    local gcScanning = false
    local function scanGcWeaponTables(forceNow, myOpGen)
        if gcScanning or type(getgc) ~= "function" then return end
        local now = M.clock()
        if (not forceNow) and (now - lastGcScanT) < 2.0 then return end
        lastGcScanT = now
        gcScanning = true
        local okG, gcList = pcall(getgc, true)
        if okG and type(gcList) == "table" then
            local total = #gcList
            local checked = 0
            -- Iterate backwards so newly spawned Plane/Heli/Tank/Vehicle weapon tables are patched first!
            for i = total, 1, -1 do
                if not Config.Active or (myOpGen and myOpGen ~= gunModOpGen) then break end
                local obj = gcList[i]
                if type(obj) == "table" and not WeaponTablesSet[obj] and looksLikeWeaponConfigTable(obj, 0) then
                    local isVeh = isTableVehicleShaped(obj, 0)
                    registerAndPatchTable(obj, isVeh)
                end
                checked += 1
                if checked % 12000 == 0 then
                    task.wait()
                end
                if checked >= 120000 then break end
            end
        end
        gcScanning = false
    end

    local function patchInstanceTree(root, isVehicleCtx, applyAmmo)
        if not (root and root.Parent) then return end
        local allowAmmo = applyAmmo and allowUnsafeAmmoMutation()

        local function processInst(inst)
            local okA, attrs = pcall(inst.GetAttributes, inst)
            if okA and type(attrs) == "table" then
                for attrName, attrVal in pairs(attrs) do
                    local kl = tostring(attrName):lower():gsub("_", "")
                    if allowAmmo and AMMO_KEY_SET[kl] and type(attrVal) == "number" then
                        local av = AmmoAttrVault[inst]
                        if not av then av = {}; AmmoAttrVault[inst] = av end
                        if av[attrName] == nil then av[attrName] = attrVal end
                        if attrVal ~= 99999 then
                            pcall(inst.SetAttribute, inst, attrName, 99999)
                        end
                    else
                        local cat, mode = classifyModKey(tostring(attrName), isVehicleCtx)
                        if cat then
                            local av = AttrVault[inst]
                            local savedOrig = (av and av[attrName] and av[attrName].orig ~= nil) and av[attrName].orig or attrVal
                            local newVal = computeModdedValue(cat, mode, savedOrig, isVehicleCtx)
                            if newVal ~= nil and newVal ~= "__RECURSE__" and attrVal ~= newVal then
                                if not av then av = {}; AttrVault[inst] = av end
                                if not av[attrName] then av[attrName] = {cat = cat, orig = attrVal} end
                                pcall(inst.SetAttribute, inst, attrName, newVal)
                            end
                        end
                    end
                end
            end

            if inst:IsA("IntValue") or inst:IsA("NumberValue") or inst:IsA("BoolValue") or inst:IsA("Vector3Value") or inst:IsA("StringValue") then
                local kl = inst.Name:lower():gsub("_", "")
                if allowAmmo and AMMO_KEY_SET[kl] and (inst:IsA("IntValue") or inst:IsA("NumberValue")) then
                    if AmmoValueVault[inst] == nil then
                        AmmoValueVault[inst] = inst.Value
                    end
                    if inst.Value ~= 99999 then
                        pcall(function() inst.Value = 99999 end)
                    end
                else
                    local cat, mode = classifyModKey(inst.Name, isVehicleCtx)
                    if cat then
                        local rec = ValueVault[inst]
                        local savedOrig = (rec and rec.orig ~= nil) and rec.orig or inst.Value
                        local newVal = computeModdedValue(cat, mode, savedOrig, isVehicleCtx)
                        if newVal ~= nil and newVal ~= "__RECURSE__" then
                            local okType = (inst:IsA("BoolValue") and type(newVal) == "boolean")
                                or ((inst:IsA("IntValue") or inst:IsA("NumberValue")) and type(newVal) == "number")
                                or (inst:IsA("Vector3Value") and typeof(newVal) == "Vector3")
                                or (inst:IsA("StringValue") and type(newVal) == "string")
                            if okType and inst.Value ~= newVal then
                                if not rec then
                                    ValueVault[inst] = {cat = cat, orig = savedOrig}
                                end
                                pcall(function() inst.Value = inst:IsA("IntValue") and M.floor(newVal + 0.5) or newVal end)
                            end
                        end
                    end
                end
            elseif inst:IsA("ModuleScript") and isWeaponConfigModuleName(inst, isVehicleCtx) then
                ScannedModules[inst] = true
                local okR, tbl = pcall(require, inst)
                if okR and type(tbl) == "table" and not isChassisTable(tbl) then
                    if (not isVehicleCtx) or looksLikeWeaponConfigTable(tbl, 0, nil, 1) then
                        local vehMod = isVehicleCtx or isVehicleRelatedInstance(inst) or isTableVehicleShaped(tbl, 0)
                        registerAndPatchTable(tbl, vehMod)
                    end
                end
            end
        end

        processInst(root)
        for _, d in ipairs(root:GetDescendants()) do
            processInst(d)
        end
    end

    local function discoverRsWeaponModulesAsync()
        if rsScanDone then return end
        rsScanDone = true
        task.spawn(function()
            local roots = {}
            for _, name in ipairs({
                "Configurations", "RocketSystem", "TurretSystem", "BulletFireSystem",
                "PlaneSystem", "HeliSystem", "HelicopterSystem", "TankSystem",
                "VehicleSystem", "ShipSystem", "BoatSystem", "SubmarineSystem",
                "ACS_Engine", "WeaponsSystem"
            }) do
                local f = ReplicatedStorage:FindFirstChild(name)
                if f then roots[#roots + 1] = f end
            end
            if #roots == 0 then
                roots[1] = ReplicatedStorage
            end
            local count = 0
            for _, root in ipairs(roots) do
                for _, inst in ipairs(root:GetDescendants()) do
                    if not Config.Active then return end
                    count += 1
                    if inst:IsA("ModuleScript") and not ScannedModules[inst] and isWeaponConfigModuleName(inst) then
                        ScannedModules[inst] = true
                        local okR, tbl = pcall(require, inst)
                        if okR and type(tbl) == "table" and not isChassisTable(tbl) then
                            local vehMod = isVehicleRelatedInstance(inst) or isTableVehicleShaped(tbl, 0)
                            registerAndPatchTable(tbl, vehMod)
                        end
                    end
                    if count % 180 == 0 then
                        task.wait()
                    end
                end
            end
        end)
    end

    function GunMods.hasAnyTableMod()
        return Config.GunFireRateEnabled or Config.GunNoOverheat
            or Config.GunBulletSpeedEnabled or Config.GunRangeEnabled
            or Config.GunNoRecoil or Config.GunNoSpread or Config.GunNoDrop
    end

    function GunMods.hasAnyMod()
        return GunMods.hasAnyTableMod() or Config.GunInfAmmo
    end

    function GunMods.stepAmmo()
        if not (Config.Active and (Config.GunNoOverheat or allowUnsafeAmmoMutation())) then return end
        local doAmmo = allowUnsafeAmmoMutation()
        if doAmmo then
            local char = Player.Character
            if char then
                for _, ch in ipairs(char:GetChildren()) do
                    if ch:IsA("Tool") then
                        patchInstanceTree(ch, classifyToolAsLauncher(ch), true)
                    end
                end
            end
            local bp = Player:FindFirstChildOfClass("Backpack")
            if bp then
                for _, ch in ipairs(bp:GetChildren()) do
                    if ch:IsA("Tool") then
                        patchInstanceTree(ch, classifyToolAsLauncher(ch), true)
                    end
                end
            end
        end
        local myVeh = getLocalVehicleAndSeat()
        if myVeh and myVeh.Parent then
            patchInstanceTree(myVeh, true, doAmmo)
        end
        for _, turretModel in ipairs(getLocalTycoonTurrets(false)) do
            if turretModel and turretModel.Parent then
                patchInstanceTree(turretModel, true, doAmmo)
            end
        end
        for _, entry in ipairs(WeaponTablesList) do
            if entry.isVehicle or doAmmo then
                patchTable(entry.tbl, entry.isVehicle, 0)
            end
        end
    end

    function GunMods.restoreAmmo()
        for tbl, keys in pairs(AmmoTableVault) do
            if isSafeTable(tbl) then
                for k, orig in pairs(keys) do
                    pcall(function() tbl[k] = orig end)
                end
            end
            AmmoTableVault[tbl] = nil
        end
        for valObj, orig in pairs(AmmoValueVault) do
            pcall(function()
                if valObj and valObj.Parent then
                    valObj.Value = orig
                end
            end)
            AmmoValueVault[valObj] = nil
        end
        for inst, attrs in pairs(AmmoAttrVault) do
            if inst and inst.Parent then
                for attrName, orig in pairs(attrs) do
                    pcall(inst.SetAttribute, inst, attrName, orig)
                end
            end
            AmmoAttrVault[inst] = nil
        end
        GunMods.restoreCategory("ammo")
    end

    function GunMods.restoreCategory(cat)
        gunModOpGen += 1
        for tbl, keys in pairs(TableVault) do
            if isSafeTable(tbl) then
                for k, rec in pairs(keys) do
                    if rec.cat == cat then
                        pcall(function() tbl[k] = rec.orig end)
                        keys[k] = nil
                    end
                end
            else
                TableVault[tbl] = nil
            end
        end
        for valObj, rec in pairs(ValueVault) do
            if rec.cat == cat then
                pcall(function()
                    if valObj and valObj.Parent then
                        valObj.Value = rec.orig
                    end
                end)
                ValueVault[valObj] = nil
            end
        end
        for inst, attrs in pairs(AttrVault) do
            if inst and inst.Parent then
                for attrName, rec in pairs(attrs) do
                    if rec.cat == cat then
                        pcall(inst.SetAttribute, inst, attrName, rec.orig)
                        attrs[attrName] = nil
                    end
                end
            else
                AttrVault[inst] = nil
            end
        end
    end

    local VEHICLE_WS_LIST = {
        "Plane Workspace", "Helicopter Workspace", "Tank Workspace", "Vehicle Workspace",
        "Boat Workspace", "Submarine Workspace", "Hovercraft Workspace", "Gunship Workspace",
        "Drone Workspace", "Jet Workspace", "Ship Workspace", "Heli Workspace",
    }

    local function patchAllSpawnedVehiclesAsync(myOpGen)
        task.spawn(function()
            local gs = workspace:FindFirstChild("Game Systems")
            local roots = {}
            if gs then
                for _, folderName in ipairs(VEHICLE_WS_LIST) do
                    local f = gs:FindFirstChild(folderName)
                    if f then roots[#roots + 1] = f end
                end
            end
            for _, folderName in ipairs(VEHICLE_WS_LIST) do
                local f = workspace:FindFirstChild(folderName)
                if f then roots[#roots + 1] = f end
            end
            local patched = 0
            for _, folder in ipairs(roots) do
                for _, vehModel in ipairs(folder:GetChildren()) do
                    if not (Config.Active and GunMods.hasAnyMod()) or (myOpGen and myOpGen ~= gunModOpGen) then return end
                    if vehModel:IsA("Model") then
                        patchInstanceTree(vehModel, true, Config.GunInfAmmo)
                        patched += 1
                        if patched % 4 == 0 then
                            task.wait()
                        end
                    end
                end
            end
        end)
    end

    function GunMods.applyAll(forceGc)
        if not Config.Active or not GunMods.hasAnyMod() then return end
        gunModOpGen += 1
        local myOpGen = gunModOpGen
        local char = Player.Character
        if char then
            for _, ch in ipairs(char:GetChildren()) do
                if ch:IsA("Tool") then
                    local isLauncher = classifyToolAsLauncher(ch)
                    patchInstanceTree(ch, isLauncher, Config.GunInfAmmo)
                end
            end
        end
        local bp = Player:FindFirstChildOfClass("Backpack")
        if bp then
            for _, ch in ipairs(bp:GetChildren()) do
                if ch:IsA("Tool") then
                    local isLauncher = classifyToolAsLauncher(ch)
                    patchInstanceTree(ch, isLauncher, Config.GunInfAmmo)
                end
            end
        end
        local myVeh = getLocalVehicleAndSeat()
        if myVeh and myVeh.Parent then
            patchInstanceTree(myVeh, true, Config.GunInfAmmo)
        end
        -- Also patch any vehicle/turret interface modules cloned into PlayerGui on seat entry
        local pGui = Player:FindFirstChildOfClass("PlayerGui")
        if pGui then
            for _, g in ipairs(pGui:GetChildren()) do
                local gl = g.Name:lower()
                if gl:find("turret", 1, true) or gl:find("plane", 1, true) or gl:find("heli", 1, true)
                    or gl:find("tank", 1, true) or gl:find("boat", 1, true) or gl:find("ship", 1, true)
                    or gl:find("sub", 1, true) or gl:find("vehicle", 1, true) or gl:find("cram", 1, true)
                    or gl:find("rocket", 1, true) or gl:find("gunship", 1, true) then
                    patchInstanceTree(g, true, Config.GunInfAmmo)
                end
            end
        end
        for _, turretModel in ipairs(getLocalTycoonTurrets(true)) do
            if turretModel and turretModel.Parent then
                patchInstanceTree(turretModel, true, Config.GunInfAmmo)
            end
        end
        for _, entry in ipairs(WeaponTablesList) do
            patchTable(entry.tbl, entry.isVehicle, 0)
        end
        patchAllSpawnedVehiclesAsync(myOpGen)
        discoverRsWeaponModulesAsync()
        task.spawn(scanGcWeaponTables, forceGc == true, myOpGen)
    end

    function GunMods.restoreAll()
        for _, cat in ipairs({"firerate", "overheat", "speed", "range", "recoil", "spread", "drop"}) do
            GunMods.restoreCategory(cat)
        end
        GunMods.restoreAmmo()
    end

    local function serializeTableBrief(tbl, depth, maxItems, visited)
        depth = depth or 0
        visited = visited or {}
        if type(tbl) ~= "table" or visited[tbl] or depth > 2 then return "{...}" end
        visited[tbl] = true
        local parts = {}
        local n = 0
        for k, v in pairs(tbl) do
            if type(v) ~= "function" then
                n += 1
                if n > (maxItems or 25) then
                    parts[#parts + 1] = "..."
                    break
                end
                if type(v) == "table" then
                    if depth < 2 then
                        parts[#parts + 1] = tostring(k) .. "=" .. serializeTableBrief(v, depth + 1, 14, visited)
                    else
                        parts[#parts + 1] = tostring(k) .. "={tbl}"
                    end
                else
                    parts[#parts + 1] = tostring(k) .. "=" .. tostring(v)
                end
            end
        end
        return "{" .. table.concat(parts, ", ") .. "}"
    end

    function GunMods.buildDiagnosticDump()
        local out = {"=== YUI HUB WAR TYCOON DIAGNOSTIC DUMP v14 ==="}
        local function addLine(s) out[#out + 1] = s end

        local gs = workspace:FindFirstChild("Game Systems")
        if gs then
            local folders = {}
            for _, ch in ipairs(gs:GetChildren()) do
                folders[#folders + 1] = ch.Name .. "(" .. tostring(#ch:GetChildren()) .. ")"
            end
            addLine("Game Systems: " .. table.concat(folders, ", "))
        end

        local char = Player.Character
        local tool = char and char:FindFirstChildOfClass("Tool")
        if tool then
            addLine("Equipped Tool: " .. tool:GetFullName())
            local tAttrs = {}
            for k, v in pairs(tool:GetAttributes()) do
                tAttrs[#tAttrs + 1] = tostring(k) .. "=" .. tostring(v)
            end
            if #tAttrs > 0 then addLine("  Tool Attrs: " .. table.concat(tAttrs, ", ")) end
            for _, d in ipairs(tool:GetDescendants()) do
                if d:IsA("ValueBase") then
                    addLine("  Val: " .. d.Name .. " = " .. tostring(d.Value))
                elseif d:IsA("ModuleScript") then
                    local okR, tbl = pcall(require, d)
                    if okR and type(tbl) == "table" then
                        addLine("  Mod " .. d.Name .. ": " .. serializeTableBrief(tbl, 0, 30))
                    end
                elseif d:IsA("RemoteEvent") or d:IsA("RemoteFunction") then
                    addLine("  Tool Remote: " .. d.Name .. " (" .. d.ClassName .. ")")
                end
            end
            local cfgRoot = ReplicatedStorage:FindFirstChild("Configurations")
            if cfgRoot then
                local match = cfgRoot:FindFirstChild(tool.Name, true)
                if match then
                    addLine("  RS Config Match: " .. match:GetFullName() .. " (" .. match.ClassName .. ")")
                    if match:IsA("ModuleScript") then
                        local okR, tbl = pcall(require, match)
                        if okR and type(tbl) == "table" then
                            addLine("  RS Mod Keys: " .. serializeTableBrief(tbl, 0, 35))
                        end
                    end
                end
            end
        else
            addLine("Equipped Tool: NONE")
        end

        local myVeh, mySeat = getLocalVehicleAndSeat()
        if myVeh then
            local vClass, isGunner = getLocalVehicleClass(myVeh, mySeat)
            addLine("Current Vehicle: " .. myVeh:GetFullName() .. " | Class: " .. tostring(vClass) .. " | Gunner: " .. tostring(isGunner) .. " | Seat: " .. (mySeat and mySeat.Name or "nil"))
            local modCount, valCount = 0, 0
            for _, d in ipairs(myVeh:GetDescendants()) do
                if d:IsA("ModuleScript") and modCount < 12 then
                    modCount += 1
                    local okR, tbl = pcall(require, d)
                    if okR and type(tbl) == "table" then
                        addLine("  VehMod " .. d.Name .. ": " .. serializeTableBrief(tbl, 0, 22))
                    end
                elseif d:IsA("ValueBase") and valCount < 15 then
                    local vn = d.Name:lower()
                    if vn:find("ammo", 1, true) or vn:find("heat", 1, true) or vn:find("cool", 1, true)
                        or vn:find("rocket", 1, true) or vn:find("missile", 1, true) or vn:find("fire", 1, true) then
                        valCount += 1
                        addLine("  VehVal " .. d.Parent.Name .. "." .. d.Name .. " = " .. tostring(d.Value))
                    end
                elseif d:IsA("RemoteEvent") or d:IsA("RemoteFunction") then
                    addLine("  VehRemote: " .. d.Name .. " (" .. d.ClassName .. ")")
                end
            end
        else
            addLine("Current Vehicle: NONE")
        end

        local tycTurrets = getLocalTycoonTurrets(true)
        if #tycTurrets > 0 then
            addLine("Tycoon CRAM/Turrets (" .. tostring(#tycTurrets) .. "):")
            for ti = 1, M.min(#tycTurrets, 6) do
                local tm = tycTurrets[ti]
                addLine("  Turret: " .. tm:GetFullName())
                for _, d in ipairs(tm:GetDescendants()) do
                    if d:IsA("ModuleScript") then
                        local okR, tbl = pcall(require, d)
                        if okR and type(tbl) == "table" then
                            addLine("    Mod " .. d.Name .. ": " .. serializeTableBrief(tbl, 0, 20))
                        end
                    elseif d:IsA("ValueBase") then
                        local vn = d.Name:lower()
                        if vn:find("heat", 1, true) or vn:find("ammo", 1, true) or vn:find("cool", 1, true) or vn:find("fire", 1, true) then
                            addLine("    Val " .. d.Name .. " = " .. tostring(d.Value))
                        end
                    end
                end
            end
        end

        local recent = Env.__YUI_RECENT_REMOTES
        if type(recent) == "table" and #recent > 0 then
            addLine("Recent Fired Remotes (" .. tostring(#recent) .. "):")
            for i = 1, #recent do
                addLine("  " .. tostring(recent[i]))
            end
        end

        addLine(M.fmtStr("Executor APIs: getgc=%s getupvalues=%s setupvalue=%s getconnections=%s hookfunction=%s",
            tostring(type(getgc) == "function"), tostring(getUpvaluesFn ~= nil), tostring(setUpvalueFn ~= nil),
            tostring(type(getconnections) == "function"), tostring(type(hookfunction) == "function")))
        addLine(M.fmtStr("Rocket Silent Aim Hooks: upvalueClosures=%d, tableFields=%d, moduleFns=%d, bindableFns=%d, redirects=%d",
            RocketProxyStats.upvalueClosures, RocketProxyStats.tableFields, RocketProxyStats.moduleFns, RocketProxyStats.bindableFns, RocketProxyStats.redirects))
        local rsRocket = ReplicatedStorage:FindFirstChild("RocketSystem")
        if rsRocket then
            local mods = {}
            for _, d in ipairs(rsRocket:GetDescendants()) do
                if d:IsA("ModuleScript") then
                    mods[#mods + 1] = d.Name
                end
            end
            if #mods > 0 then
                addLine("RocketSystem Modules: " .. table.concat(mods, ", "))
            end
            local frb = rsRocket:FindFirstChild("FireRocketBindable", true)
            if frb and frb:IsA("BindableEvent") and type(getconnections) == "function" then
                local okC, conns = pcall(getconnections, frb.Event)
                addLine("FireRocketBindable Conns: " .. tostring(okC and type(conns) == "table" and #conns or 0))
            end
        end
        local remCount = 0
        for _, nsName in ipairs({"BulletFireSystem", "RocketSystem", "TurretSystem", "ACS_Engine"}) do
            local ns = ReplicatedStorage:FindFirstChild(nsName)
            if ns then
                for _, d in ipairs(ns:GetDescendants()) do
                    if (d:IsA("RemoteEvent") or d:IsA("RemoteFunction") or d:IsA("BindableEvent") or d:IsA("BindableFunction")) and remCount < 45 then
                        remCount += 1
                        addLine("RS " .. d.ClassName .. ": " .. d:GetFullName())
                    end
                end
            end
        end

        local text = table.concat(out, "\n")
        if type(setclipboard) == "function" then
            pcall(setclipboard, text)
        elseif type(toclipboard) == "function" then
            pcall(toclipboard, text)
        end
        print(text)
        return text
    end

    function GunMods.clearWatchers()
        for i = #watcherConns, 1, -1 do
            pcall(function() watcherConns[i]:Disconnect() end)
            watcherConns[i] = nil
        end
    end

    function GunMods.initWatchers()
        GunMods.clearWatchers()
        local function watchBox(box)
            if not box then return end
            watcherConns[#watcherConns + 1] = Core.trackCombat(box.ChildAdded:Connect(function(ch)
                if Config.Active and ch and (ch:IsA("Tool") or ch:IsA("Humanoid")) and GunMods.hasAnyMod() then
                    task.defer(GunMods.applyAll)
                end
            end))
        end
        watchBox(Player.Character)
        watchBox(Player:FindFirstChildOfClass("Backpack"))
        local gs = workspace:FindFirstChild("Game Systems")
        if gs then
            for _, folderName in ipairs(VEHICLE_WS_LIST) do
                local vf = gs:FindFirstChild(folderName)
                if vf then
                    watcherConns[#watcherConns + 1] = Core.trackCombat(vf.ChildAdded:Connect(function(vehModel)
                        if Config.Active and vehModel and vehModel:IsA("Model") and GunMods.hasAnyMod() then
                            task.delay(0.25, function()
                                if Config.Active and vehModel.Parent and GunMods.hasAnyMod() then
                                    patchInstanceTree(vehModel, true, Config.GunInfAmmo)
                                end
                            end)
                        end
                    end))
                end
            end
        end
        local pGui = Player:FindFirstChildOfClass("PlayerGui")
        if pGui then
            watcherConns[#watcherConns + 1] = Core.trackCombat(pGui.ChildAdded:Connect(function(g)
                if Config.Active and g and GunMods.hasAnyMod() then
                    local gl = g.Name:lower()
                    if gl:find("turret", 1, true) or gl:find("plane", 1, true) or gl:find("heli", 1, true)
                        or gl:find("tank", 1, true) or gl:find("boat", 1, true) or gl:find("ship", 1, true)
                        or gl:find("sub", 1, true) or gl:find("vehicle", 1, true) or gl:find("cram", 1, true)
                        or gl:find("rocket", 1, true) or gl:find("gunship", 1, true) then
                        task.defer(function()
                            if Config.Active and g.Parent and GunMods.hasAnyMod() then
                                patchInstanceTree(g, true, Config.GunInfAmmo)
                            end
                        end)
                    end
                end
            end))
        end
        local myTycoon = getLocalTycoonModel()
        local myPO = myTycoon and myTycoon:FindFirstChild("PurchasedObjects")
        if myPO then
            watcherConns[#watcherConns + 1] = Core.trackCombat(myPO.ChildAdded:Connect(function(ch)
                if Config.Active and ch and isTurretOrCramModelName(ch.Name:lower()) and GunMods.hasAnyMod() then
                    task.delay(0.5, GunMods.applyAll)
                end
            end))
        end
        watcherConns[#watcherConns + 1] = Core.trackCombat(Player.CharacterAdded:Connect(function(newChar)
            watchBox(newChar)
            task.defer(function()
                watchBox(Player:FindFirstChildOfClass("Backpack"))
                if Config.Active and GunMods.hasAnyMod() then
                    GunMods.applyAll()
                end
            end)
        end))
        local lastAmmoTick, lastVehSeen = 0, nil
        watcherConns[#watcherConns + 1] = Core.trackCombat(RunService.Heartbeat:Connect(function()
            if not Config.Active or not GunMods.hasAnyMod() then return end
            local now = M.clock()
            if (now - lastAmmoTick) >= 0.20 then
                lastAmmoTick = now
                local curVeh = getLocalVehicleAndSeat()
                if curVeh ~= lastVehSeen then
                    lastVehSeen = curVeh
                    if curVeh then
                        task.defer(GunMods.applyAll, true)
                        task.delay(0.45, GunMods.applyAll, true)
                    end
                end
                if Config.GunInfAmmo or Config.GunNoOverheat then
                    GunMods.stepAmmo()
                end
            end
        end))
    end
end
local rp = RaycastParams.new()
rp.FilterType = Enum.RaycastFilterType.Exclude
rp.IgnoreWater = true

local MAX_RAY_SEG = 14500
local cachedFilterList = {}
local lastFilterRefresh = -100
local cachedTargetPart, cachedTargetPos, cachedTargetPlayer, cachedTargetChar, cachedTargetMode, cachedTargetVeh, cachedTargetT, cachedTargetOrigin = nil, nil, nil, nil, nil, nil, -100, nil

local function raycastInfinite(origin, targetPos, params)
    local delta = targetPos - origin
    local totalDist = delta.Magnitude
    local refs = Env.__YUI_WT_LIVE_REFS_V11
    if refs then refs.internalRay = true end
    local res = nil
    if totalDist <= MAX_RAY_SEG then
        res = workspace:Raycast(origin, delta, params)
    else
        local unit = delta / totalDist
        local curOrigin = origin
        local remaining = totalDist
        for _ = 1, 20 do
            if remaining <= 0.05 then break end
            local segLen = M.min(remaining, MAX_RAY_SEG)
            local hit = workspace:Raycast(curOrigin, unit * segLen, params)
            if hit then
                res = hit
                break
            end
            curOrigin = curOrigin + unit * segLen
            remaining -= segLen
        end
    end
    if refs then refs.internalRay = false end
    return res
end

local function refreshRayFilter(char)
    local myVeh = getLocalVehicleAndSeat()
    local now = M.clock()
    if (now - lastFilterRefresh) >= 2.0 or #cachedFilterList == 0 then
        lastFilterRefresh = now
        local cam = workspace.CurrentCamera
        local list = {char, myVeh or char, cam or char}
        local lps = workspace:FindFirstChild("LocalPartStorage")
        if lps then
            list[#list + 1] = lps
        end
        local gs = workspace:FindFirstChild("Game Systems")
        if gs then
            for _, childName in ipairs({
                "ACS_WorkSpace",
                "FireDamage",
            }) do
                local sub = gs:FindFirstChild(childName)
                if sub then
                    list[#list + 1] = sub
                end
            end
        end
        cachedFilterList = list
    else
        cachedFilterList[1] = char
        cachedFilterList[2] = myVeh or char
        cachedFilterList[3] = workspace.CurrentCamera or char
    end
    rp.FilterDescendantsInstances = cachedFilterList
end

local function isHitOnSeatedVehicle(hitInst, targetChar, enemyVeh)
    if not (hitInst and hitInst:IsA("BasePart")) then
        return false
    end
    if enemyVeh and hitInst:IsDescendantOf(enemyVeh) then
        return true
    end
    if not targetChar then return false end
    local tHum = targetChar:FindFirstChildOfClass("Humanoid")
    local tSeat = tHum and tHum.SeatPart
    if tSeat and tSeat:IsA("BasePart") then
        if hitInst == tSeat then
            return true
        end
        local okH, hitRoot = pcall(hitInst.GetRootPart, hitInst)
        local okS, seatRoot = pcall(tSeat.GetRootPart, tSeat)
        if okH and okS and hitRoot and seatRoot and hitRoot == seatRoot then
            return true
        end
    end
    return false
end

local function evaluateEnemyExposure(origin, aimPart, targetChar, entry, allowMapWallbang)
    local localChar = Player.Character
    if not (localChar and aimPart) then
        return false, nil, nil, nil
    end

    local targetPos = aimPart.Position
    local dirVec = targetPos - origin
    local dist = dirVec.Magnitude
    if dist <= 0.05 then
        return true, aimPart, "HEAD", nil
    end
    local unitDir = dirVec / dist

    if #ActiveShieldParts > 0 then
        local validShields = {}
        for i = 1, #ActiveShieldParts do
            local sp = ActiveShieldParts[i]
            if isActiveBaseShieldBarrier(sp) then
                validShields[#validShields + 1] = sp
            end
        end
        if #validShields > 0 then
            shieldRp.FilterDescendantsInstances = validShields
            local sHit = raycastInfinite(origin, targetPos, shieldRp)
            if sHit and isActiveBaseShieldBarrier(sHit.Instance) and (not targetChar or not sHit.Instance:IsDescendantOf(targetChar)) then
                return false, nil, nil, nil
            end
        end
    end

    local hum = entry and entry.hum
    local seat = hum and hum.SeatPart
    local enemyVeh = nil
    if seat and seat:IsA("BasePart") then
        enemyVeh = getVehicleModelFromPart(seat, targetChar)
    elseif targetChar and targetChar.Parent and targetChar.Parent ~= workspace then
        enemyVeh = getVehicleModelFromPart(targetChar.Parent, targetChar)
    end

    if enemyVeh then
        if allowMapWallbang then
            local vehOnlyParams = RaycastParams.new()
            vehOnlyParams.FilterType = Enum.RaycastFilterType.Include
            vehOnlyParams.FilterDescendantsInstances = targetChar and {enemyVeh, targetChar} or {enemyVeh}
            vehOnlyParams.IgnoreWater = true

            local curOrigin = origin
            for _ = 1, 12 do
                if (targetPos - curOrigin):Dot(unitDir) <= 0.1 then
                    return true, aimPart, "HEAD", enemyVeh
                end
                local hit = raycastInfinite(curOrigin, targetPos, vehOnlyParams)
                if not hit or (targetChar and hit.Instance:IsDescendantOf(targetChar)) then
                    return true, aimPart, "HEAD", enemyVeh
                end
                if isWindowOrPassPart(hit.Instance, true) then
                    curOrigin = hit.Position + unitDir * 0.12
                else
                    return true, hit.Instance, "VEHICLE", enemyVeh
                end
            end
            return true, aimPart, "HEAD", enemyVeh
        else
            refreshRayFilter(localChar)
            local curOrigin = origin
            for _ = 1, 12 do
                if (targetPos - curOrigin):Dot(unitDir) <= 0.1 then
                    return true, aimPart, "HEAD", enemyVeh
                end
                local hit = raycastInfinite(curOrigin, targetPos, rp)
                if not hit or (targetChar and hit.Instance:IsDescendantOf(targetChar)) then
                    return true, aimPart, "HEAD", enemyVeh
                end
                if isActiveBaseShieldBarrier(hit.Instance) then
                    return false, nil, nil, nil
                end
                local inVeh = isHitOnSeatedVehicle(hit.Instance, targetChar, enemyVeh)
                if isWindowOrPassPart(hit.Instance, inVeh) then
                    curOrigin = hit.Position + unitDir * 0.12
                elseif inVeh then
                    return true, hit.Instance, "VEHICLE", enemyVeh
                else
                    if Env.sneeky_wallcheck then
                        return false, nil, nil, nil
                    end
                    -- Wallcheck OFF & Wallbang OFF behind map wall: check whether vehicle has enclosed armor
                    local vehOnlyParams = RaycastParams.new()
                    vehOnlyParams.FilterType = Enum.RaycastFilterType.Include
                    vehOnlyParams.FilterDescendantsInstances = targetChar and {enemyVeh, targetChar} or {enemyVeh}
                    vehOnlyParams.IgnoreWater = true
                    local vehOrigin = origin
                    for _ = 1, 10 do
                        if (targetPos - vehOrigin):Dot(unitDir) <= 0.1 then
                            return true, aimPart, "HEAD_BLOCKED", enemyVeh
                        end
                        local vHit = raycastInfinite(vehOrigin, targetPos, vehOnlyParams)
                        if not vHit or (targetChar and vHit.Instance:IsDescendantOf(targetChar)) then
                            return true, aimPart, "HEAD_BLOCKED", enemyVeh
                        end
                        if isWindowOrPassPart(vHit.Instance, true) then
                            vehOrigin = vHit.Position + unitDir * 0.12
                        else
                            return true, vHit.Instance, "VEHICLE_BLOCKED", enemyVeh
                        end
                    end
                    return true, aimPart, "HEAD_BLOCKED", enemyVeh
                end
            end
            return true, aimPart, "HEAD", enemyVeh
        end
    end

    if allowMapWallbang then
        return true, aimPart, "HEAD", nil
    end

    refreshRayFilter(localChar)
    local curOrigin = origin
    for _ = 1, 8 do
        if (targetPos - curOrigin):Dot(unitDir) <= 0.1 then
            return true, aimPart, "HEAD", nil
        end
        local hit = raycastInfinite(curOrigin, targetPos, rp)
        if not hit or (targetChar and hit.Instance:IsDescendantOf(targetChar)) then
            return true, aimPart, "HEAD", nil
        end
        if isActiveBaseShieldBarrier(hit.Instance) then
            return false, nil, nil, nil
        end
        if isWindowOrPassPart(hit.Instance, false) then
            curOrigin = hit.Position + unitDir * 0.12
        else
            if Env.sneeky_wallcheck then
                return false, nil, nil, nil
            end
            return true, aimPart, "HEAD_BLOCKED", nil
        end
    end
    return true, aimPart, "HEAD", nil
end

local function isVisible(part, origin)
    local okVis = evaluateEnemyExposure(origin, part, part and part.Parent, nil, false)
    return okVis
end

local function isWorldPosVisible(worldPos, targetChar, origin)
    local char = Player.Character
    if not (char and worldPos) then
        return false, nil
    end

    refreshRayFilter(char)

    local result = raycastInfinite(origin, worldPos, rp)
    if not result then
        return true, nil
    end

    if targetChar and (result.Instance:IsDescendantOf(targetChar) or isHitOnSeatedVehicle(result.Instance, targetChar, nil)) then
        return true, result.Instance
    end

    return false, result.Instance
end

local lastVpX, lastVpY, cachedCenterVec = -1, -1, Vector2.new(0, 0)
local function getAimScreenCenter(cam)
    if UIS.TouchEnabled or UIS.MouseBehavior == Enum.MouseBehavior.LockCenter then
        local vp = cam.ViewportSize
        if vp.X ~= lastVpX or vp.Y ~= lastVpY then
            lastVpX = vp.X
            lastVpY = vp.Y
            cachedCenterVec = Vector2.new(vp.X * 0.5, vp.Y * 0.5)
        end
        return cachedCenterVec
    end
    return UIS:GetMouseLocation()
end

local function getTarget(origin, forceFresh)
    if not Config.Active or not Env.sneeky_silent_aim then
        return nil, nil, nil, nil, nil, nil
    end

    local cam = workspace.CurrentCamera
    if not cam then
        return nil, nil, nil, nil, nil, nil
    end
    local camPos = cam.CFrame.Position
    origin = origin or camPos

    local doWallcheck = (Env.sneeky_wallcheck and not Env.sneeky_wallbang)
    local now = M.clock()
    if not forceFresh and cachedTargetOrigin and (origin - cachedTargetOrigin).Magnitude < 2.0 and (now - cachedTargetT) < 0.016 then
        if not cachedTargetPart and not cachedTargetPos then
            return nil, nil, nil, nil, nil, nil
        end
        local ce = cachedTargetPlayer and PlayerCache[cachedTargetPlayer]
        if (not cachedTargetPart or cachedTargetPart.Parent) and (not ce or ((not ce.ff) and (not ce.hum or ce.hum.Health > 0))) then
            return cachedTargetPart, cachedTargetPos, cachedTargetChar, cachedTargetPlayer, cachedTargetMode, cachedTargetVeh
        end
    end

    local refPos = getAimScreenCenter(cam)
    local refPosX, refPosY = refPos.X, refPos.Y
    local fovRadius = tonumber(Env.sneeky_fov_size) or 140
    local fovRadiusSq = (fovRadius == math.huge) and math.huge or (fovRadius * fovRadius)
    local myEntry = PlayerCache[Player]
    local myRoot = myEntry and (myEntry.root or myEntry.head)
    local playerRefPos = (myRoot and myRoot.Position) or origin

    local cPart = nil
    local cPos = nil
    local cPlr = nil
    local cChar = nil
    local cMode = nil
    local cVeh = nil
    local cEntry = nil
    local bestWorldDist = math.huge
    local bestScreenDistSq = fovRadiusSq
    local streamFallbackEntry, streamFallbackPos = nil, nil

    for plr, entry in pairs(PlayerCache) do
        if plr == Player then continue end

        local char = entry.char
        if not char or not char.Parent or entry.ff then continue end

        local hum = entry.hum
        if hum and hum.Health <= 0 then continue end
        if isPlayerShielded(plr, char, hum) then
            entry.ff = true
            continue
        end

        local aimPart = (entry.head and entry.head.Parent) and entry.head or char:FindFirstChild("Head")
        if not aimPart then
            aimPart = (entry.root and entry.root.Parent) and entry.root or (entry.primary and entry.primary.Parent and entry.primary) or char.PrimaryPart
        end

        local aimWorldPos = nil
        local isPivotOnly = false
        if aimPart and aimPart.Parent then
            aimWorldPos = aimPart.Position
        else
            local okPiv, pivCF = pcall(char.GetPivot, char)
            if okPiv and pivCF then
                aimWorldPos = pivCF.Position
                isPivotOnly = true
            end
        end
        if not aimWorldPos then continue end

        local pos, onScreen = worldToScreenInf(cam, aimWorldPos)
        if not onScreen then continue end

        local dx = pos.X - refPosX
        local dy = pos.Y - refPosY
        local screenDistSq = dx * dx + dy * dy
        if screenDistSq > fovRadiusSq then continue end

        if isPivotOnly and forceFresh then
            if not streamFallbackPos then
                streamFallbackEntry = entry
                streamFallbackPos = aimWorldPos
            end
            continue
        end

        local worldDist = (aimWorldPos - playerRefPos).Magnitude
        if worldDist > (bestWorldDist + 6) then continue end

        local resolvedPart = aimPart
        local resolvedMode = "HEAD"
        local resolvedVeh = nil
        if aimPart and aimPart.Parent then
            local okExp, expPart, expMode, expVeh = evaluateEnemyExposure(origin, aimPart, char, entry, Env.sneeky_wallbang)
            if not okExp then
                continue
            end
            resolvedPart = expPart or aimPart
            resolvedMode = expMode or "HEAD"
            resolvedVeh = expVeh
        elseif doWallcheck and not isWorldPosVisible(aimWorldPos, char, origin) then
            continue
        end

        if worldDist < (bestWorldDist - 6) or (M.abs(worldDist - bestWorldDist) <= 6 and screenDistSq < bestScreenDistSq) then
            cPart = resolvedPart
            cPos = isPivotOnly and aimWorldPos or nil
            cPlr = plr
            cChar = char
            cMode = resolvedMode
            cVeh = resolvedVeh
            cEntry = entry
            bestWorldDist = worldDist
            bestScreenDistSq = screenDistSq
        end
    end

    local streamEntry = (cEntry and not (cEntry.head and cEntry.head.Parent)) and cEntry or (not cPart and streamFallbackEntry) or nil
    if streamEntry and (now - (streamEntry.lastStreamReq or 0)) >= 1.5 then
        streamEntry.lastStreamReq = now
        local reqPos = (cPart and cPart.Position) or cPos or streamFallbackPos
        if reqPos then
            task.spawn(function() pcall(Player.RequestStreamAroundAsync, Player, reqPos, 1) end)
        end
    end

    if not forceFresh then
        cachedTargetPart = cPart
        cachedTargetPos = cPos
        cachedTargetPlayer = cPlr
        cachedTargetChar = cChar
        cachedTargetMode = cMode
        cachedTargetVeh = cVeh
        cachedTargetOrigin = origin
        cachedTargetT = now
    end
    return cPart, cPos, cChar, cPlr, cMode, cVeh
end

Env.__YUI_SILENT_GET_TARGET = getTarget

local DrawLib = {}
DrawLib.__index = DrawLib

function DrawLib.new(sFOV, tFunc, mCenter)
    local self = setmetatable({}, DrawLib)
    self.size = tonumber(sFOV) or 140
    self.func = tFunc
    self.on = false
    self.center = mCenter and true or false
    self.lastRadius = -1
    self.lastGreen = nil
    self.lastPosX = -1
    self.lastPosY = -1
    self.lastFromX = -1
    self.lastFromY = -1
    self.lastToX = -1
    self.lastToY = -1

    self.p = Instance.new("ScreenGui")
    self.p.ResetOnSpawn = false
    self.p.IgnoreGuiInset = true
    self.p.DisplayOrder = Core.getDisplayOrder(1, 40)
    Core.protectGui(self.p)

    do
        self.fov = Instance.new("Frame", self.p)
        self.fov.Name = Core.randomGuidName()
        self.fov.AnchorPoint = Vector2.new(0.5, 0.5)
        local r = M.clamp(self.size == math.huge and 9999 or self.size, 0, 9999)
        self.fov.Size = UDim2.fromOffset(r * 2, r * 2)
        self.fov.Position = UDim2.fromOffset(0, 0)
        self.fov.BackgroundTransparency = 1
        self.fov.ZIndex = 8
        self.fov.Visible = self.on

        local corner = Instance.new("UICorner", self.fov)
        corner.Name = Core.randomGuidName()
        corner.CornerRadius = UDim.new(1, 0)

        local stroke = Instance.new("UIStroke", self.fov)
        stroke.Name = Core.randomGuidName()
        stroke.Color = Color3.new(1, 0, 0)
        stroke.Thickness = 1.6
        stroke.LineJoinMode = Enum.LineJoinMode.Round
        stroke.Transparency = 0
        self.fovStroke = stroke
    end

    do
        self.line = Instance.new("Frame", self.p)
        self.line.Name = Core.randomGuidName()
        self.line.AnchorPoint = Vector2.new(0.5, 0.5)
        self.line.BorderSizePixel = 0
        self.line.Size = UDim2.fromOffset(0, 2)
        self.line.Position = UDim2.fromOffset(0, 0)
        self.line.BackgroundColor3 = Color3.new(0, 1, 0)
        self.line.BackgroundTransparency = 0.15
        self.line.ZIndex = 9
        self.line.Visible = false
    end

    local function cSet(isGreen)
        if self.lastGreen == isGreen then return end
        self.lastGreen = isGreen
        local colour = isGreen and Color3.new(0, 1, 0) or Color3.new(1, 0, 0)
        if self.fovStroke then
            self.fovStroke.Color = colour
        end
        if self.line then
            self.line.BackgroundColor3 = colour
        end
    end

    self.connection = RunService.RenderStepped:Connect(function()
        local cam = workspace.CurrentCamera
        if self.on and Config.Active and cam and self.p and self.p.Parent then
            local pos = getAimScreenCenter(cam)
            local renderRadius = M.clamp(self.size == math.huge and 9999 or self.size, 0, 9999)

            if self.fov then
                if self.lastPosX ~= pos.X or self.lastPosY ~= pos.Y then
                    self.lastPosX = pos.X
                    self.lastPosY = pos.Y
                    self.fov.Position = UDim2.fromOffset(pos.X, pos.Y)
                end
                if self.lastRadius ~= renderRadius then
                    self.lastRadius = renderRadius
                    self.fov.Size = UDim2.fromOffset(renderRadius * 2, renderRadius * 2)
                end
                if not self.fov.Visible then self.fov.Visible = true end
            end

            if self.line then
                local c, cpos = self.func(cam.CFrame.Position)
                if c or cpos then
                    local worldPos = cpos or (c.ClassName == "Model" and c:GetPivot().Position or c.Position)
                    local p3d, onScreen = worldToScreenInf(cam, worldPos)
                    if onScreen then
                        if (not self.line.Visible)
                            or M.abs(p3d.X - self.lastToX) >= 0.5 or M.abs(p3d.Y - self.lastToY) >= 0.5
                            or M.abs(pos.X - self.lastFromX) >= 0.5 or M.abs(pos.Y - self.lastFromY) >= 0.5 then
                            self.lastFromX = pos.X
                            self.lastFromY = pos.Y
                            self.lastToX = p3d.X
                            self.lastToY = p3d.Y
                            local p = Vector2.new(p3d.X, p3d.Y)
                            local npos = (pos + p) * 0.5
                            local l = (pos - p).Magnitude
                            local a = math.atan2(p.Y - pos.Y, p.X - pos.X)

                            self.line.Position = UDim2.fromOffset(npos.X, npos.Y)
                            self.line.Size = UDim2.fromOffset(l, 2)
                            self.line.Rotation = math.deg(a)
                        end
                        if not self.line.Visible then self.line.Visible = true end
                        cSet(true)
                        return
                    end
                end
                if self.line.Visible then self.line.Visible = false end
                cSet(false)
            end
        else
            if self.fov and self.fov.Visible then self.fov.Visible = false end
            if self.line and self.line.Visible then self.line.Visible = false end
            cSet(false)
        end
    end)

    return self
end

function DrawLib:set(sFOV)
    self.size = tonumber(sFOV) or 140
end

function DrawLib:start()
    self.lastGreen = nil
    self.lastToX = -1
    self.on = true
end

function DrawLib:stop()
    self.on = false
end

function DrawLib:terminate()
    self.on = nil
    if self.connection then
        pcall(function() self.connection:Disconnect() end)
        self.connection = nil
    end
    if self.p then
        pcall(function() self.p:Destroy() end)
        self.p = nil
        self.fov = nil
        self.fovStroke = nil
        self.line = nil
    end
end

local ActiveHomingCasts = {}
local VehicleAimState = {
    active = false,
    inVehicle = false,
    aimPos = Vector3.zero,
    targetPart = nil,
    targetEntry = nil,
    origin = Vector3.zero,
    myVeh = nil,
}
local cachedMuzzleVeh, cachedMuzzlePart, cachedMuzzleT = nil, nil, -100

local function resolveVehicleMuzzlePos(myVeh, camPos)
    if not (myVeh and myVeh.Parent) then
        return camPos
    end
    local now = M.clock()
    if cachedMuzzleVeh ~= myVeh or (now - cachedMuzzleT) >= 0.5 then
        cachedMuzzleVeh = myVeh
        cachedMuzzleT = now
        cachedMuzzlePart = nil
        local bestScore = -1
        for _, d in ipairs(myVeh:GetDescendants()) do
            if d:IsA("BasePart") then
                local ln = d.Name:lower()
                if not ln:find("smoke", 1, true) and not ln:find("exhaust", 1, true) then
                    if ln:find("firepoint", 1, true) or ln:find("muzzle", 1, true) or ln:find("gunpoint", 1, true) then
                        cachedMuzzlePart = d
                        bestScore = 4
                        break
                    elseif bestScore < 3 and (ln:find("rocketpoint", 1, true) or ln:find("missilepoint", 1, true) or ln:find("torpedopoint", 1, true)) then
                        cachedMuzzlePart = d
                        bestScore = 3
                    elseif bestScore < 2 and (ln:find("barrel", 1, true) or ln:find("cannon", 1, true) or ln:find("minigun", 1, true)) then
                        cachedMuzzlePart = d
                        bestScore = 2
                    elseif bestScore < 1 and ln:find("turret", 1, true) then
                        cachedMuzzlePart = d
                        bestScore = 1
                    end
                end
            end
        end
    end
    if cachedMuzzlePart and cachedMuzzlePart.Parent then
        return cachedMuzzlePart.Position
    end
    return camPos
end

local function classifyLocalLauncher()
    local char = Player.Character
    if not char then return false, false end
    for _, ch in ipairs(char:GetChildren()) do
        if ch:IsA("Tool") then
            local isL, isG = classifyToolAsLauncher(ch)
            if isL then
                return true, isG
            end
        end
    end
    return false, false
end

local function resolveLauncherMuzzlePos(camPos)
    local char = Player.Character
    if char then
        for _, ch in ipairs(char:GetChildren()) do
            if ch:IsA("Tool") then
                for _, d in ipairs(ch:GetDescendants()) do
                    if d:IsA("BasePart") then
                        local ln = d.Name:lower()
                        if ln:find("firepoint", 1, true) or ln:find("muzzle", 1, true) or ln == "barrel" then
                            return d.Position
                        end
                    end
                end
                local h = ch:FindFirstChild("Handle")
                if h and h:IsA("BasePart") then
                    return h.Position
                end
            end
        end
    end
    return camPos
end

local LiveHookRefs = Env.__YUI_WT_LIVE_REFS_V11
if type(LiveHookRefs) ~= "table" then
    LiveHookRefs = {}
end
if LiveHookRefs.clientRocketEvents == nil then LiveHookRefs.clientRocketEvents = setmetatable({}, {__mode = "k"}) end
if LiveHookRefs.purchaseOpen == nil then LiveHookRefs.purchaseOpen = false end
if LiveHookRefs.active == nil then LiveHookRefs.active = false end
if LiveHookRefs.silentAim == nil then LiveHookRefs.silentAim = false end
if LiveHookRefs.vehActive == nil then LiveHookRefs.vehActive = false end
if LiveHookRefs.allowMouseAim == nil then LiveHookRefs.allowMouseAim = false end
if LiveHookRefs.inVehicle == nil then LiveHookRefs.inVehicle = false end
if LiveHookRefs.hasRocketTarget == nil then LiveHookRefs.hasRocketTarget = false end
if LiveHookRefs.isGuided == nil then LiveHookRefs.isGuided = false end
if LiveHookRefs.internalRay == nil then LiveHookRefs.internalRay = false end
if LiveHookRefs.camPos == nil then LiveHookRefs.camPos = Vector3.zero end
if LiveHookRefs.camLook == nil then LiveHookRefs.camLook = Vector3.new(0, 0, -1) end
if LiveHookRefs.vehCenter == nil then LiveHookRefs.vehCenter = Vector3.zero end
if LiveHookRefs.vehRadius == nil then LiveHookRefs.vehRadius = 40 end
if LiveHookRefs.vehLook == nil then LiveHookRefs.vehLook = Vector3.new(0, 0, -1) end
if LiveHookRefs.aimPos == nil then LiveHookRefs.aimPos = Vector3.zero end
if LiveHookRefs.rocketOrigin == nil then LiveHookRefs.rocketOrigin = Vector3.zero end
if LiveHookRefs.rocketAimDir == nil then LiveHookRefs.rocketAimDir = Vector3.new(0, 0, -1) end
if LiveHookRefs.rocketAimPt == nil then LiveHookRefs.rocketAimPt = Vector3.zero end
if LiveHookRefs.rocketRemotes == nil then LiveHookRefs.rocketRemotes = setmetatable({}, {__mode = "k"}) end
if LiveHookRefs.lastRefRefresh == nil then LiveHookRefs.lastRefRefresh = -100 end
if LiveHookRefs.scX == nil then LiveHookRefs.scX = 0 end
if LiveHookRefs.scY == nil then LiveHookRefs.scY = 0 end
if LiveHookRefs.vpX == nil then LiveHookRefs.vpX = 0 end
if LiveHookRefs.vpY == nil then LiveHookRefs.vpY = 0 end
if LiveHookRefs.mrX == nil then LiveHookRefs.mrX = 0 end
if LiveHookRefs.mrY == nil then LiveHookRefs.mrY = 0 end
if LiveHookRefs.miX == nil then LiveHookRefs.miX = 0 end
if LiveHookRefs.miY == nil then LiveHookRefs.miY = 0 end
Env.__YUI_WT_LIVE_REFS = nil
Env.__YUI_WT_LIVE_REFS_V10 = nil
Env.__YUI_WT_LIVE_REFS_V11 = LiveHookRefs
Env.__YUI_RECENT_REMOTES = Env.__YUI_RECENT_REMOTES or {}

local cachedCoreGuiRef = nil
local lastPurchaseCheckT = -100
local cachedPurchaseOpen = false

local function isPurchasePromptOpen()
    local now = M.clock()
    if (now - lastPurchaseCheckT) < 0.20 then
        return cachedPurchaseOpen
    end
    lastPurchaseCheckT = now
    local openNow = false
    pcall(function()
        if GuiService and GuiService.MenuIsOpen then
            openNow = true
            return
        end
        if not cachedCoreGuiRef then
            cachedCoreGuiRef = SafeService("CoreGui")
        end
        local pp = cachedCoreGuiRef and (cachedCoreGuiRef:FindFirstChild("PurchasePrompt") or cachedCoreGuiRef:FindFirstChild("PurchasePromptApp"))
        if pp then
            if pp:IsA("ScreenGui") and not pp.Enabled then
                return
            end
            for _, d in ipairs(pp:GetDescendants()) do
                if (d:IsA("TextButton") or d:IsA("ImageButton")) and d.Visible then
                    local sz = d.AbsoluteSize
                    if sz.X > 10 and sz.Y > 10 then
                        openNow = true
                        return
                    end
                end
            end
        end
    end)
    cachedPurchaseOpen = openNow
    return openNow
end

local function isPureRocketLaunchRemoteName(nl)
    if nl:find("hit", 1, true) or nl:find("damage", 1, true) or nl:find("impact", 1, true)
        or nl:find("explode", 1, true) or nl:find("effect", 1, true) or nl:find("visual", 1, true)
        or nl:find("sound", 1, true) or nl:find("replicate", 1, true) or nl:find("reload", 1, true)
        or nl:find("flare", 1, true) or nl:find("smoke", 1, true) or nl:find("client", 1, true) then
        return false
    end
    return nl:find("firerocket", 1, true) or nl:find("firemissile", 1, true)
        or nl:find("firetorpedo", 1, true) or nl:find("launchrocket", 1, true)
        or nl:find("launchmissile", 1, true) or nl:find("launchtorpedo", 1, true)
end

local function refreshCombatRemotes(myVeh)
    local map = setmetatable({}, {__mode = "k"})
    local clientMap = setmetatable({}, {__mode = "k"})
    local rs = ReplicatedStorage:FindFirstChild("RocketSystem")
    if rs then
        local ev = rs:FindFirstChild("Events")
        LiveHookRefs.fireRocketRemote = (ev and ev:FindFirstChild("FireRocket")) or rs:FindFirstChild("FireRocket", true) or nil
        LiveHookRefs.fireRocketClient = (ev and ev:FindFirstChild("FireRocketClient")) or rs:FindFirstChild("FireRocketClient") or rs:FindFirstChild("FireRocketClient", true) or nil
        LiveHookRefs.wirePosRemote = (ev and ev:FindFirstChild("WirePos")) or rs:FindFirstChild("WirePos", true) or nil
        if LiveHookRefs.fireRocketRemote then
            map[LiveHookRefs.fireRocketRemote] = true
        end
        if LiveHookRefs.fireRocketClient then
            clientMap[LiveHookRefs.fireRocketClient] = true
        end
        for _, d in ipairs(rs:GetDescendants()) do
            local dnl = d.Name:lower()
            if (d:IsA("BindableEvent") or d:IsA("RemoteEvent")) and (dnl:find("firerocketclient", 1, true) or dnl:find("rocketclient", 1, true)) then
                clientMap[d] = true
            elseif (d:IsA("RemoteEvent") or d:IsA("RemoteFunction")) and isPureRocketLaunchRemoteName(dnl) then
                map[d] = true
            end
        end
    else
        LiveHookRefs.fireRocketRemote = nil
        LiveHookRefs.fireRocketClient = nil
        LiveHookRefs.wirePosRemote = nil
    end
    if myVeh and myVeh.Parent then
        for _, d in ipairs(myVeh:GetDescendants()) do
            if (d:IsA("RemoteEvent") or d:IsA("RemoteFunction")) and isPureRocketLaunchRemoteName(d.Name:lower()) then
                map[d] = true
            end
        end
    end
    LiveHookRefs.rocketRemotes = map
    LiveHookRefs.clientRocketEvents = clientMap
    LiveHookRefs.lastVehForRemotes = myVeh
end

local function updateVehicleAimState()
    local now = M.clock()
    local curVehQuick = getLocalVehicleAndSeat()
    if (now - (LiveHookRefs.lastRefRefresh or -100)) >= 2.0 or curVehQuick ~= LiveHookRefs.lastVehForRemotes then
        LiveHookRefs.lastRefRefresh = now
        refreshCombatRemotes(curVehQuick)
        if not LiveHookRefs.localMouse then
            pcall(function() LiveHookRefs.localMouse = Player:GetMouse() end)
        end
    end

    local cam = workspace.CurrentCamera
    local mouseLoc = UIS:GetMouseLocation()
    local inset = Vector2.zero
    pcall(function()
        if GuiService then
            inset = GuiService:GetGuiInset()
        end
    end)

    LiveHookRefs.active = (Config.Active == true)
    LiveHookRefs.silentAim = (Env.sneeky_silent_aim == true)
    LiveHookRefs.cam = cam
    LiveHookRefs.camPos = (cam and cam.CFrame.Position) or Vector3.zero
    LiveHookRefs.camLook = (cam and cam.CFrame.LookVector) or Vector3.new(0, 0, -1)
    LiveHookRefs.mrX = mouseLoc.X
    LiveHookRefs.mrY = mouseLoc.Y
    LiveHookRefs.miX = mouseLoc.X - inset.X
    LiveHookRefs.miY = mouseLoc.Y - inset.Y
    LiveHookRefs.overHub = isPointOverHubWindow(mouseLoc.X, mouseLoc.Y)
    LiveHookRefs.textBoxFocused = (UIS:GetFocusedTextBox() ~= nil)
    LiveHookRefs.purchaseOpen = isPurchasePromptOpen()
    if cam then
        local vp = cam.ViewportSize
        local sc = getAimScreenCenter(cam)
        LiveHookRefs.vpX = vp.X * 0.5
        LiveHookRefs.vpY = vp.Y * 0.5
        LiveHookRefs.scX = sc.X
        LiveHookRefs.scY = sc.Y
    end

    if not (Config.Active and Env.sneeky_silent_aim and cam) then
        VehicleAimState.active = false
        VehicleAimState.inVehicle = false
        LiveHookRefs.vehActive = false
        LiveHookRefs.allowMouseAim = false
        LiveHookRefs.inVehicle = false
        LiveHookRefs.hasRocketTarget = false
        LiveHookRefs.targetPart = nil
        return
    end

    local myVeh, mySeat = getLocalVehicleAndSeat()
    local vehClass, isGunnerSeat = getLocalVehicleClass(myVeh, mySeat)
    local usingLauncher, isGuided = false, false
    if not myVeh then
        usingLauncher, isGuided = classifyLocalLauncher()
    end
    LiveHookRefs.isGuided = isGuided
    LiveHookRefs.inVehicle = (myVeh ~= nil)
    LiveHookRefs.myVeh = myVeh
    LiveHookRefs.vehClass = vehClass
    if myVeh and myVeh.Parent then
        local okBB, bbCF, bbSz = pcall(myVeh.GetBoundingBox, myVeh)
        if okBB and bbCF and bbSz then
            LiveHookRefs.vehCenter = bbCF.Position
            LiveHookRefs.vehRadius = M.max(bbSz.X, bbSz.Y, bbSz.Z) * 0.5 + 15
            LiveHookRefs.vehLook = (mySeat and mySeat:IsA("BasePart")) and mySeat.CFrame.LookVector or bbCF.LookVector
        else
            local okP, vCF = pcall(myVeh.GetPivot, myVeh)
            LiveHookRefs.vehCenter = (okP and vCF and vCF.Position) or LiveHookRefs.camPos
            LiveHookRefs.vehRadius = 80
            LiveHookRefs.vehLook = (mySeat and mySeat:IsA("BasePart")) and mySeat.CFrame.LookVector or LiveHookRefs.camLook
        end
    else
        LiveHookRefs.vehCenter = LiveHookRefs.camPos
        LiveHookRefs.vehRadius = 25
        LiveHookRefs.vehLook = LiveHookRefs.camLook
    end

    if not (myVeh or usingLauncher) then
        VehicleAimState.active = false
        VehicleAimState.inVehicle = false
        LiveHookRefs.vehActive = false
        LiveHookRefs.allowMouseAim = false
        LiveHookRefs.hasRocketTarget = false
        LiveHookRefs.targetPart = nil
        return
    end

    local camPos = cam.CFrame.Position
    local originPos = myVeh and resolveVehicleMuzzlePos(myVeh, camPos) or resolveLauncherMuzzlePos(camPos)
    local getter = Env.__YUI_SILENT_GET_TARGET
    if not getter then
        VehicleAimState.active = false
        LiveHookRefs.vehActive = false
        LiveHookRefs.allowMouseAim = false
        LiveHookRefs.hasRocketTarget = false
        LiveHookRefs.targetPart = nil
        return
    end

    local cPart, _, _, cPlr, cMode = getter(originPos, false)
    local blockedByCover = (cMode == "HEAD_BLOCKED" or cMode == "VEHICLE_BLOCKED")
        and Env.sneeky_wallcheck and not Env.sneeky_wallbang
    if not (cPart and cPart.Parent) or blockedByCover then
        VehicleAimState.active = false
        LiveHookRefs.vehActive = false
        LiveHookRefs.allowMouseAim = false
        LiveHookRefs.hasRocketTarget = false
        LiveHookRefs.targetPart = nil
        return
    end

    local entry = cPlr and PlayerCache[cPlr] or nil
    local myVel = Vector3.zero
    if mySeat and mySeat:IsA("BasePart") then
        myVel = mySeat.AssemblyLinearVelocity
    end

    local dist = (cPart.Position - originPos).Magnitude
    local leadT = M.clamp(dist / 1400, 0.012, 0.35)
    local predPos = getPredictedPartPos(cPart, entry, leadT) - (myVel * M.clamp(leadT * 0.2, 0, 0.06))
    local rSpd, rAcc, rGrav
    if not myVeh then
        rSpd, rAcc, rGrav = readEquippedLauncherBallistics()
    else
        rSpd, rAcc, rGrav = readVehicleRocketBallistics(nil, myVeh)
    end
    if Config.GunBulletSpeedEnabled then
        local effS = GunMods.getEffSpeed()
        if effS then rSpd = M.max(rSpd, effS) end
    end
    local aimDir, aimWorldPt = solveBallisticIntercept(originPos, cPart, entry, rSpd, rGrav, rAcc)

    local vehOrUnguided = (myVeh ~= nil) or (usingLauncher and not isGuided)
    -- Pilot seats in Helicopters/Planes steer flight with Mouse/ViewportPointToRay; only hijack mouse aiming for
    -- Ground vehicles/Tanks, Naval vessels, Aircraft gunner/turret seats, and unguided hand launchers.
    local allowMouseAim = vehOrUnguided and (vehClass ~= "Aircraft" or isGunnerSeat)

    VehicleAimState.active = vehOrUnguided
    VehicleAimState.inVehicle = (myVeh ~= nil)
    VehicleAimState.aimPos = (myVeh ~= nil) and predPos or aimWorldPt
    VehicleAimState.targetPart = cPart
    VehicleAimState.targetEntry = entry
    VehicleAimState.origin = originPos
    VehicleAimState.myVeh = myVeh

    LiveHookRefs.hasRocketTarget = true
    LiveHookRefs.rocketOrigin = originPos
    LiveHookRefs.rocketAimDir = aimDir
    LiveHookRefs.rocketAimPt = aimWorldPt
    LiveHookRefs.vehActive = vehOrUnguided
    LiveHookRefs.allowMouseAim = allowMouseAim
    LiveHookRefs.aimPos = VehicleAimState.aimPos
    LiveHookRefs.targetPart = cPart
    LiveHookRefs.targetEntry = entry
end
local function disconnectPostConns(item)
    if item.postHbConn then
        pcall(function() item.postHbConn:Disconnect() end)
        item.postHbConn = nil
    end
    if item.postRsConn then
        pcall(function() item.postRsConn:Disconnect() end)
        item.postRsConn = nil
    end
end

local function removeHomingItem(targetItem)
    for i = #ActiveHomingCasts, 1, -1 do
        if ActiveHomingCasts[i] == targetItem then
            table.remove(ActiveHomingCasts, i)
        end
    end
    disconnectPostConns(targetItem)
end

local function clearActiveHomingCasts()
    VehicleAimState.active = false
    for i = #ActiveHomingCasts, 1, -1 do
        disconnectPostConns(ActiveHomingCasts[i])
        ActiveHomingCasts[i] = nil
    end
end

local function reaimCastEntry(item, dt)
    if not (Config.Active and Env.sneeky_silent_aim) then
        return false
    end
    local c = item.target
    local maxLife = item.legitSpeed and 6.0 or 3.5
    if not (c and c.Parent) or (M.clock() - item.born) > maxLife then
        return false
    end
    local entry = item.entry
    if item.mode ~= "VEHICLE" and entry and entry.hum and entry.hum.Health <= 0 then
        return false
    end

    local okRun, keepAlive = pcall(function()
        local cast = item.cast
        local st = type(cast) == "table" and cast.StateInfo
        local ri = type(cast) == "table" and cast.RayInfo
        if type(st) ~= "table" or type(ri) ~= "table" then
            return false
        end
        if not c.CanQuery then
            c.CanQuery = true
        end
        ri.MaxDistance = 9e9
        if item.useWhitelist then
            ri.Parameters = item.params
            ri.CanPierceCallback = item.pierce
        end

        local safeDt = M.clamp(tonumber(dt) or lastCombatDt, 0.008, 0.1)
        local totalRuntime = tonumber(st.TotalRuntime) or 0
        local livePos = c.Position
        local trajs = st.Trajectories

        if totalRuntime == 0 then
            local t1 = type(trajs) == "table" and trajs[1]
            local curOrigin = (type(t1) == "table" and typeof(t1.Origin) == "Vector3") and t1.Origin or item.origin
            local vec = livePos - curOrigin
            local d = vec.Magnitude
            if d > 0.001 then
                local speed
                if item.legitSpeed then
                    speed = item.speed or 1800
                else
                    local stepDist = (d <= 14000) and M.clamp(d + 250, 500, 14500) or 14000
                    speed = stepDist / safeDt
                end
                local newVel = (vec / d) * speed
                if type(t1) == "table" then
                    t1.InitialVelocity = newVel
                    t1.Acceleration = Vector3.zero
                else
                    pcall(cast.SetAcceleration, cast, Vector3.zero)
                    pcall(cast.SetVelocity, cast, newVel)
                end
            end
        else
            local okP, curPos = pcall(cast.GetPosition, cast)
            local lastT = type(trajs) == "table" and trajs[#trajs]
            if not okP or typeof(curPos) ~= "Vector3" then
                if type(lastT) == "table" and typeof(lastT.Origin) == "Vector3" then
                    local segElapsed = M.max(0, totalRuntime - (tonumber(lastT.StartTime) or 0))
                    local iv = typeof(lastT.InitialVelocity) == "Vector3" and lastT.InitialVelocity or Vector3.zero
                    local acc = typeof(lastT.Acceleration) == "Vector3" and lastT.Acceleration or Vector3.zero
                    curPos = lastT.Origin + iv * segElapsed + acc * (0.5 * segElapsed * segElapsed)
                end
            end
            if typeof(curPos) == "Vector3" then
                local vec = livePos - curPos
                local d = vec.Magnitude
                if d > 0.001 then
                    local desiredDir = vec / d
                    if item.legitSpeed then
                        -- Smooth homing at legit weapon speed (prevents server 0-damage travel-time rejection
                        -- and avoids FastCast trajectory segment spam)
                        local speed = item.speed or 1800
                        if type(lastT) == "table" and typeof(lastT.Acceleration) == "Vector3" and lastT.Acceleration.Magnitude > 0.01 then
                            pcall(cast.SetAcceleration, cast, Vector3.zero)
                        end
                        local curIv = (type(lastT) == "table" and typeof(lastT.InitialVelocity) == "Vector3") and lastT.InitialVelocity or nil
                        local needSteer = (not curIv) or (curIv.Magnitude < 1) or (curIv.Unit:Dot(desiredDir) < 0.9998)
                        if needSteer then
                            pcall(cast.SetVelocity, cast, desiredDir * speed)
                        end
                    else
                        local stepDist = (d <= 14000) and M.clamp(d + 250, 500, 14500) or 14000
                        local newVel = desiredDir * (stepDist / safeDt)
                        if type(lastT) == "table" and typeof(lastT.Acceleration) == "Vector3" and lastT.Acceleration.Magnitude > 0.01 then
                            pcall(cast.SetAcceleration, cast, Vector3.zero)
                        end
                        pcall(cast.SetVelocity, cast, newVel)
                    end
                end
            end
        end
        return true
    end)

    return okRun and keepAlive
end

local function stepAllHomingCasts(dt)
    local n = #ActiveHomingCasts
    if n == 0 then return end
    for i = n, 1, -1 do
        local item = ActiveHomingCasts[i]
        if not item or not reaimCastEntry(item, dt) then
            if item then
                disconnectPostConns(item)
            end
            table.remove(ActiveHomingCasts, i)
        end
    end
end

local function startHomingAndVelocityLoops()
    clearActiveHomingCasts()
    Core.trackCombat(RunService.RenderStepped:Connect(function()
        updateVehicleAimState()
    end))
    Core.trackCombat(RunService.Heartbeat:Connect(function(dt)
        if not Config.Active then return end
        lastCombatDt = M.clamp(dt or (1 / 60), 0.001, 0.1)
        for plr, entry in pairs(PlayerCache) do
            if plr ~= Player and entry.char and entry.char.Parent then
                local trackPart = (entry.head and entry.head.Parent) and entry.head or (entry.root and entry.root.Parent and entry.root)
                if trackPart then
                    local posNow = trackPart.Position
                    local prev = entry.lastTrackPos
                    if prev and dt and dt > 0.0001 and dt < 0.25 then
                        local rawVel = (posNow - prev) / dt
                        if rawVel.Magnitude < 2500 then
                            if entry.obsVel then
                                entry.obsVel = entry.obsVel:Lerp(rawVel, 0.65)
                            else
                                entry.obsVel = rawVel
                            end
                        else
                            entry.obsVel = nil
                        end
                    end
                    entry.lastTrackPos = posNow
                else
                    entry.lastTrackPos = nil
                    entry.obsVel = nil
                end
            end
        end
        stepAllHomingCasts(dt)
    end))
end
local function isLocalShotOrigin(origin)
    if typeof(origin) ~= "Vector3" then return false end
    local myEntry = PlayerCache[Player]
    local myRoot = myEntry and (myEntry.root or myEntry.head)
    local myHead = myEntry and myEntry.head
    local cam = workspace.CurrentCamera
    local camPos = cam and cam.CFrame.Position
    local myVeh = getLocalVehicleAndSeat()

    local nearLocal = false
    if myRoot and myRoot.Parent and (origin - myRoot.Position).Magnitude <= 35 then
        nearLocal = true
    elseif myHead and myHead.Parent and (origin - myHead.Position).Magnitude <= 35 then
        nearLocal = true
    elseif camPos and (origin - camPos).Magnitude <= 45 then
        nearLocal = true
    elseif myVeh and myVeh.Parent then
        local _, mySeat = getLocalVehicleAndSeat()
        local velPad = (mySeat and mySeat:IsA("BasePart")) and (mySeat.AssemblyLinearVelocity.Magnitude * 0.35) or 0
        local okBB, bbCF, bbSz = pcall(myVeh.GetBoundingBox, myVeh)
        if okBB and bbCF and bbSz then
            local rel = bbCF:PointToObjectSpace(origin)
            local pad = 150 + velPad
            if M.abs(rel.X) <= (bbSz.X * 0.5 + pad)
                and M.abs(rel.Y) <= (bbSz.Y * 0.5 + pad)
                and M.abs(rel.Z) <= (bbSz.Z * 0.5 + pad) then
                nearLocal = true
            end
        end
        if not nearLocal then
            local okP, vCF = pcall(myVeh.GetPivot, myVeh)
            if okP and vCF and (origin - vCF.Position).Magnitude <= (520 + velPad) then
                nearLocal = true
            end
        end
    end
    if not nearLocal then
        for _, tm in ipairs(getLocalTycoonTurrets(false)) do
            if tm and tm.Parent then
                local okP, tCF = pcall(tm.GetPivot, tm)
                if okP and tCF and (origin - tCF.Position).Magnitude <= 120 then
                    nearLocal = true
                    break
                end
            end
        end
    end
    if not nearLocal then
        return false
    end

    local localRef = (myHead and myHead.Position) or (myRoot and myRoot.Position) or camPos
    if localRef and not myVeh then
        local myDist = (origin - localRef).Magnitude
        for plr, entry in pairs(PlayerCache) do
            if plr ~= Player then
                local ePart = (entry.root and entry.root.Parent and entry.root) or (entry.head and entry.head.Parent and entry.head)
                if ePart then
                    local eDist = (origin - ePart.Position).Magnitude
                    if eDist <= 8 and eDist < myDist then
                        return false
                    end
                end
            end
        end
    end
    return true
end

local RocketProxyStats = {
    moduleFns = 0,
    bindableFns = 0,
    upvalueClosures = 0,
    tableFields = 0,
    redirects = 0,
}

local function restoreRocketUpvalueProxies()
    local backups = Env.__YUI_ROCKET_UPVAL_BACKUPS
    if type(backups) == "table" and setUpvalueFn then
        for i = #backups, 1, -1 do
            local rec = backups[i]
            if rec and rec.fn and rec.idx and rec.orig ~= nil then
                pcall(setUpvalueFn, rec.fn, rec.idx, rec.orig)
            end
            backups[i] = nil
        end
    end
    local tblBackups = Env.__YUI_ROCKET_TBL_BACKUPS
    if type(tblBackups) == "table" then
        for i = #tblBackups, 1, -1 do
            local rec = tblBackups[i]
            if rec and type(rec.tbl) == "table" and rec.key ~= nil then
                pcall(function() rec.tbl[rec.key] = rec.orig end)
            end
            tblBackups[i] = nil
        end
    end
end

local function setupWarTycoonVehicleAimHooks()
    -- GAMEPASS-SAFE ARCHITECTURE (v13):
    -- ZERO hookmetamethod(game, "__namecall") and ZERO hookmetamethod(game, "__index")!
    -- Roblox MarketplaceService:PromptGamePassPurchase & CoreGui.PurchasePrompt stay 100% untouched.
    -- Manual Rockets (RPG, Panzerfaust, Helicopter/Plane/Tank/Ship/Sub rockets & Wire-Guided Missiles)
    -- are redirected via:
    --   (1) Pure-Lua upvalue proxies ONLY on FireRocket / WirePos / FireRocketBindable (zero game metatable hooks!)
    --   (2) hookfunction on RocketSystem ModuleScripts (FireRocketClient, RocketFire, etc.)
    --   (3) hookfunction on FireRocketBindable.Event listeners via getconnections
    Env.__YUI_WT_LIVE_REFS = nil
    Env.__YUI_WT_LIVE_REFS_V10 = nil
    Env.__YUI_WT_LIVE_REFS_V11 = LiveHookRefs
    refreshCombatRemotes(getLocalVehicleAndSeat())

    local function resolveLiveRocketTarget(originPos)
        local tPart = LiveHookRefs.targetPart
        local tEntry = LiveHookRefs.targetEntry
        if tPart and tPart.Parent then
            local hum = tEntry and tEntry.hum
            if (not hum) or hum.Health > 0 then
                return tPart, tEntry
            end
        end
        local getter = Env.__YUI_SILENT_GET_TARGET
        if getter then
            local okG, cPart, _, _, cPlr, cMode = pcall(getter, originPos or LiveHookRefs.camPos, true)
            local blocked = (cMode == "HEAD_BLOCKED" or cMode == "VEHICLE_BLOCKED")
                and Env.sneeky_wallcheck and not Env.sneeky_wallbang
            if okG and cPart and cPart.Parent and not blocked then
                return cPart, (cPlr and PlayerCache[cPlr] or nil)
            end
        end
        return nil, nil
    end

    local function isPosNearLocalCraft(pos)
        if typeof(pos) ~= "Vector3" then return false end
        if (pos - LiveHookRefs.camPos).Magnitude <= 95 then return true end
        if LiveHookRefs.inVehicle and (pos - LiveHookRefs.vehCenter).Magnitude <= (LiveHookRefs.vehRadius + 95) then return true end
        local myEntry = PlayerCache[Player]
        local myRoot = myEntry and (myEntry.root or myEntry.head)
        if myRoot and myRoot.Parent and (pos - myRoot.Position).Magnitude <= 70 then return true end
        return false
    end

    local function isRealEnemyLockTarget(argInst, weaponArg)
        if typeof(argInst) ~= "Instance" then return false end
        if weaponArg and rawequal(argInst, weaponArg) then return false end
        if not argInst:IsDescendantOf(workspace) then return false end
        if argInst:IsA("Tool") then return false end
        local char = Player.Character
        if char and (rawequal(argInst, char) or argInst:IsDescendantOf(char)) then return false end
        local myVeh = LiveHookRefs.myVeh
        if myVeh and (rawequal(argInst, myVeh) or argInst:IsDescendantOf(myVeh)) then return false end
        local model = argInst:IsA("Model") and argInst or argInst:FindFirstAncestorOfClass("Model")
        if model then
            if Players:GetPlayerFromCharacter(model) then return true end
            local p = model.Parent
            if p and isVehicleWorkspaceContainer(p) then return true end
        end
        return false
    end

    local function extractSpawnOrigin(args, nArgs)
        for i = 1, M.min(nArgs, 7) do
            local vi = args[i]
            if typeof(vi) == "Instance" and vi:IsDescendantOf(workspace) then
                if vi:IsA("BasePart") and isPosNearLocalCraft(vi.Position) then
                    return vi.Position
                elseif vi:IsA("Model") then
                    local okP, cf = pcall(vi.GetPivot, vi)
                    if okP and cf and isPosNearLocalCraft(cf.Position) then
                        return cf.Position
                    end
                end
            end
        end
        if LiveHookRefs.inVehicle and LiveHookRefs.myVeh and LiveHookRefs.myVeh.Parent then
            return resolveVehicleMuzzlePos(LiveHookRefs.myVeh, LiveHookRefs.camPos)
        end
        return resolveLauncherMuzzlePos(LiveHookRefs.camPos)
    end

    local function redirectRocketArgList(args, nArgs)
        if not (Config.Active and Env.sneeky_silent_aim) or LiveHookRefs.purchaseOpen then
            return false
        end
        if nArgs < 1 or nArgs > 14 then
            return false
        end

        -- Reject ONLY if an explicit Player argument belongs to another player
        for i = 1, nArgs do
            local vi = args[i]
            if typeof(vi) == "Instance" and vi:IsA("Player") then
                if not rawequal(vi, Player) then
                    return false
                end
                break
            end
        end

        -- Skip guided missiles that already have a real enemy workspace lock target
        for i = 1, M.min(nArgs, 7) do
            if isRealEnemyLockTarget(args[i], args[2]) then
                return false
            end
        end

        local cfgTbl = nil
        for i = 1, M.min(nArgs, 6) do
            local a = args[i]
            if type(a) == "table" and (rawget(a, "velocity") ~= nil or rawget(a, "Velocity") ~= nil or rawget(a, "RocketSpeed") ~= nil or rawget(a, "gravity") ~= nil or rawget(a, "RocketAmount") ~= nil) then
                cfgTbl = a
                break
            end
        end

        -- Shape A: Data-table launch call (e.g. {Origin = ..., Direction = ..., TargetPosition = ...})
        if nArgs <= 3 then
            for i = 1, nArgs do
                local tbl = args[i]
                if type(tbl) == "table" then
                    local hasDir = typeof(rawget(tbl, "Direction")) == "Vector3" or typeof(rawget(tbl, "direction")) == "Vector3" or typeof(rawget(tbl, "Dir")) == "Vector3"
                    local hasTarget = typeof(rawget(tbl, "TargetPosition")) == "Vector3" or typeof(rawget(tbl, "TargetPos")) == "Vector3"
                    if hasDir or hasTarget then
                        local orig = (typeof(rawget(tbl, "Origin")) == "Vector3" and rawget(tbl, "Origin"))
                            or (typeof(rawget(tbl, "origin")) == "Vector3" and rawget(tbl, "origin"))
                            or (typeof(rawget(tbl, "Position")) == "Vector3" and rawget(tbl, "Position"))
                            or extractSpawnOrigin(args, nArgs)
                        local tPart, tEntry = resolveLiveRocketTarget(orig)
                        if tPart then
                            local rSpd, rAcc, rGrav
                            if not LiveHookRefs.inVehicle then
                                rSpd, rAcc, rGrav = readEquippedLauncherBallistics()
                            else
                                rSpd, rAcc, rGrav = readVehicleRocketBallistics(nil, LiveHookRefs.myVeh)
                            end
                            local unitAim, aimPt = solveBallisticIntercept(orig, tPart, tEntry, rSpd, rGrav, rAcc)
                            local cloned = {}
                            for k, v in pairs(tbl) do cloned[k] = v end
                            if typeof(cloned.Direction) == "Vector3" then cloned.Direction = unitAim * (cloned.Direction.Magnitude > 0.01 and cloned.Direction.Magnitude or 1) end
                            if typeof(cloned.direction) == "Vector3" then cloned.direction = unitAim * (cloned.direction.Magnitude > 0.01 and cloned.direction.Magnitude or 1) end
                            if typeof(cloned.Dir) == "Vector3" then cloned.Dir = unitAim * (cloned.Dir.Magnitude > 0.01 and cloned.Dir.Magnitude or 1) end
                            if typeof(cloned.TargetPosition) == "Vector3" then cloned.TargetPosition = aimPt end
                            if typeof(cloned.TargetPos) == "Vector3" then cloned.TargetPos = aimPt end
                            args[i] = cloned
                            RocketProxyStats.redirects += 1
                            return true
                        end
                    end
                end
            end
        end

        -- Shape B: Positional Vector3 / CFrame arguments
        local vecIndices = {}
        local cfIdx = nil
        for i = 1, M.min(nArgs, 7) do
            local tv = typeof(args[i])
            if tv == "Vector3" then
                vecIndices[#vecIndices + 1] = i
            elseif tv == "CFrame" and not cfIdx then
                cfIdx = i
            end
        end

        local dirIdx, posIdx, targetPosIdx = nil, nil, nil
        if #vecIndices == 1 then
            local idx = vecIndices[1]
            local m = args[idx].Magnitude
            if m > 0.01 and m <= 2.5 then
                dirIdx = idx
            elseif m > 2.5 and not isPosNearLocalCraft(args[idx]) then
                targetPosIdx = idx
            end
        elseif #vecIndices >= 2 then
            local i1, i2 = vecIndices[1], vecIndices[2]
            local m1, m2 = args[i1].Magnitude, args[i2].Magnitude
            if m1 <= 2.5 and m2 > 2.5 then
                dirIdx = i1
                if isPosNearLocalCraft(args[i2]) then posIdx = i2 else targetPosIdx = i2 end
            elseif m2 <= 2.5 and m1 > 2.5 then
                dirIdx = i2
                if isPosNearLocalCraft(args[i1]) then posIdx = i1 else targetPosIdx = i1 end
            elseif isPosNearLocalCraft(args[i1]) then
                posIdx, dirIdx = i1, i2
            else
                dirIdx, targetPosIdx = i1, i2
            end
            for vi = 3, #vecIndices do
                local idx = vecIndices[vi]
                if not isPosNearLocalCraft(args[idx]) and args[idx].Magnitude > 2.5 then
                    targetPosIdx = idx
                end
            end
        end

        if not (dirIdx or targetPosIdx or cfIdx) then
            return false
        end

        local orig = (posIdx and args[posIdx])
            or (cfIdx and isPosNearLocalCraft(args[cfIdx].Position) and args[cfIdx].Position)
            or extractSpawnOrigin(args, nArgs)

        local tPart, tEntry = resolveLiveRocketTarget(orig)
        if not tPart then
            return false
        end

        local projVel, projAcc, projGrav
        if cfgTbl then
            projVel = tonumber(cfgTbl.velocity) or tonumber(cfgTbl.Velocity) or tonumber(cfgTbl.RocketSpeed) or 300
            projAcc = tonumber(cfgTbl.Acceleration) or tonumber(cfgTbl.acceleration) or 0
            projGrav = (typeof(cfgTbl.gravity) == "Vector3" and cfgTbl.gravity)
                or (typeof(cfgTbl.Gravity) == "Vector3" and cfgTbl.Gravity)
                or Vector3.new(0, -20, 0)
            if Config.GunNoDrop then projGrav = Vector3.zero end
        elseif not LiveHookRefs.inVehicle then
            projVel, projAcc, projGrav = readEquippedLauncherBallistics()
        else
            local weaponHint = (typeof(args[2]) == "Instance" and args[2]) or (typeof(args[3]) == "Instance" and args[3]) or nil
            projVel, projAcc, projGrav = readVehicleRocketBallistics(weaponHint, LiveHookRefs.myVeh)
        end

        local unitAim, aimPt = solveBallisticIntercept(orig, tPart, tEntry, projVel, projGrav, projAcc)
        if dirIdx then
            local dirMag = args[dirIdx].Magnitude
            args[dirIdx] = unitAim * (dirMag > 0.01 and dirMag or 1)
        end
        if targetPosIdx then
            args[targetPosIdx] = aimPt
        end
        if cfIdx and not dirIdx and not targetPosIdx then
            args[cfIdx] = CFrame.lookAt(args[cfIdx].Position, aimPt)
        end

        LiveHookRefs.rocketOrigin = orig
        LiveHookRefs.rocketAimPt = aimPt
        LiveHookRefs.rocketAimDir = unitAim
        RocketProxyStats.redirects += 1
        return true
    end

    Env.__YUI_ROCKET_HANDLER = function(oldFn, ...)
        local nArgs = select("#", ...)
        if nArgs >= 1 and nArgs <= 14 then
            local args = {...}
            if redirectRocketArgList(args, nArgs) then
                return oldFn(table.unpack(args, 1, nArgs))
            end
        end
        return oldFn(...)
    end

    -- Pure-Lua Remote/Bindable Proxy Factory (intercepts :InvokeServer / :FireServer / :Fire with ZERO game.__namecall!)
    local function makeRemoteProxy(realInst, methodName, isWirePos)
        local methodWrapper = function(_, ...)
            if isWirePos then
                if Config.Active and Env.sneeky_silent_aim and not LiveHookRefs.purchaseOpen then
                    local nArgs = select("#", ...)
                    if nArgs >= 1 and nArgs <= 6 then
                        local args = {...}
                        local tPart, tEntry = resolveLiveRocketTarget(LiveHookRefs.camPos)
                        if tPart then
                            local aimPt = getPredictedPartPos(tPart, tEntry, 0.05)
                            for i = 1, nArgs do
                                if typeof(args[i]) == "Vector3" and args[i].Magnitude > 5 then
                                    args[i] = aimPt
                                    RocketProxyStats.redirects += 1
                                    return realInst[methodName](realInst, table.unpack(args, 1, nArgs))
                                end
                            end
                        end
                    end
                end
                return realInst[methodName](realInst, ...)
            end

            local nArgs = select("#", ...)
            if nArgs >= 1 and nArgs <= 14 then
                local args = {...}
                if redirectRocketArgList(args, nArgs) then
                    return realInst[methodName](realInst, table.unpack(args, 1, nArgs))
                end
            end
            return realInst[methodName](realInst, ...)
        end

        return setmetatable({}, {
            __index = function(_, k)
                if k == methodName then
                    return methodWrapper
                end
                local okV, val = pcall(function() return realInst[k] end)
                if not okV then return nil end
                if type(val) == "function" then
                    return function(_, ...)
                        return val(realInst, ...)
                    end
                end
                return val
            end,
            __newindex = function(_, k, v)
                pcall(function() realInst[k] = v end)
            end,
            __tostring = function()
                return tostring(realInst)
            end,
        })
    end

    Env.__YUI_ROCKET_UPVAL_BACKUPS = Env.__YUI_ROCKET_UPVAL_BACKUPS or {}
    Env.__YUI_ROCKET_TBL_BACKUPS = Env.__YUI_ROCKET_TBL_BACKUPS or {}
    Env.__YUI_ROCKET_PROXIED_FNS = Env.__YUI_ROCKET_PROXIED_FNS or setmetatable({}, {__mode = "k"})
    Env.__YUI_ROCKET_PROXIED_TBLS = Env.__YUI_ROCKET_PROXIED_TBLS or setmetatable({}, {__mode = "k"})
    local upvalBackups = Env.__YUI_ROCKET_UPVAL_BACKUPS
    local tblBackups = Env.__YUI_ROCKET_TBL_BACKUPS
    local proxiedFns = Env.__YUI_ROCKET_PROXIED_FNS
    local proxiedTbls = Env.__YUI_ROCKET_PROXIED_TBLS

    local function makeFolderProxy(realFolder, childOverrides)
        return setmetatable({}, {
            __index = function(_, k)
                local ov = childOverrides[k]
                if ov ~= nil then return ov end
                if k == "FindFirstChild" or k == "WaitForChild" then
                    return function(_, childName, ...)
                        local cov = childOverrides[childName]
                        if cov ~= nil then return cov end
                        return realFolder[k](realFolder, childName, ...)
                    end
                end
                local okV, val = pcall(function() return realFolder[k] end)
                if not okV then return nil end
                if type(val) == "function" then
                    return function(_, ...) return val(realFolder, ...) end
                end
                return val
            end,
            __newindex = function(_, k, v)
                pcall(function() realFolder[k] = v end)
            end,
            __tostring = function() return tostring(realFolder) end,
        })
    end

    local function patchRocketRemoteUpvalues()
        if not (type(getgc) == "function" and getUpvaluesFn and setUpvalueFn) then
            return 0
        end
        local rsRocket = ReplicatedStorage:FindFirstChild("RocketSystem")
        if not rsRocket then return 0 end
        local evFolder = rsRocket:FindFirstChild("Events")
        local fireRocketRem = (evFolder and evFolder:FindFirstChild("FireRocket")) or rsRocket:FindFirstChild("FireRocket", true)
        local wirePosRem = (evFolder and evFolder:FindFirstChild("WirePos")) or rsRocket:FindFirstChild("WirePos", true)
        local fireBindable = (evFolder and evFolder:FindFirstChild("FireRocketBindable")) or rsRocket:FindFirstChild("FireRocketBindable", true)
        if not (fireRocketRem or wirePosRem or fireBindable) then return 0 end

        Env.__YUI_ROCKET_PROXY_MAP = Env.__YUI_ROCKET_PROXY_MAP or setmetatable({}, {__mode = "k"})
        local proxyMap = Env.__YUI_ROCKET_PROXY_MAP
        if fireRocketRem and not proxyMap[fireRocketRem] then
            proxyMap[fireRocketRem] = makeRemoteProxy(fireRocketRem, fireRocketRem:IsA("RemoteFunction") and "InvokeServer" or "FireServer", false)
        end
        if wirePosRem and not proxyMap[wirePosRem] then
            proxyMap[wirePosRem] = makeRemoteProxy(wirePosRem, "FireServer", true)
        end
        if fireBindable and not proxyMap[fireBindable] then
            proxyMap[fireBindable] = makeRemoteProxy(fireBindable, "Fire", false)
        end
        if evFolder and not proxyMap[evFolder] then
            proxyMap[evFolder] = makeFolderProxy(evFolder, {
                FireRocket = fireRocketRem and proxyMap[fireRocketRem] or nil,
                WirePos = wirePosRem and proxyMap[wirePosRem] or nil,
                FireRocketBindable = fireBindable and proxyMap[fireBindable] or nil,
            })
        end
        if rsRocket and not proxyMap[rsRocket] then
            proxyMap[rsRocket] = makeFolderProxy(rsRocket, {
                Events = evFolder and proxyMap[evFolder] or nil,
                FireRocket = fireRocketRem and proxyMap[fireRocketRem] or nil,
                WirePos = wirePosRem and proxyMap[wirePosRem] or nil,
                FireRocketBindable = fireBindable and proxyMap[fireBindable] or nil,
            })
        end

        local function isSafeUserTable(t)
            if type(t) ~= "table" then return false end
            if t == Env or t == Config or t == DefaultConfig or t == Runtime or t == Core
                or t == LiveHookRefs or t == proxyMap or t == upvalBackups or t == tblBackups
                or t == proxiedFns or t == proxiedTbls then
                return false
            end
            if table and table.isfrozen and table.isfrozen(t) then return false end
            return true
        end

        local okG, gcFuncs = pcall(getgc, false)
        if not (okG and type(gcFuncs) == "table") then return 0 end

        local newlyProxied = 0
        for i = #gcFuncs, 1, -1 do
            local fn = gcFuncs[i]
            if type(fn) == "function" and not proxiedFns[fn] then
                local isLua = (not isLClosureFn) or isLClosureFn(fn)
                local isMine = isOurClosureFn and isOurClosureFn(fn)
                if isLua and not isMine then
                    local okU, upvs = pcall(getUpvaluesFn, fn)
                    if okU and type(upvs) == "table" then
                        local touched = false
                        for idx, val in pairs(upvs) do
                            local tv = typeof(val)
                            if tv == "Instance" then
                                local replacement = nil
                                if (fireRocketRem and rawequal(val, fireRocketRem))
                                    or (wirePosRem and rawequal(val, wirePosRem))
                                    or (fireBindable and rawequal(val, fireBindable)) then
                                    replacement = proxyMap[val]
                                elseif (evFolder and rawequal(val, evFolder)) or (rsRocket and rawequal(val, rsRocket)) then
                                    local unsafeApi = false
                                    if getConstantsFn then
                                        local okC, consts = pcall(getConstantsFn, fn)
                                        if okC and type(consts) == "table" then
                                            for _, c in pairs(consts) do
                                                if c == "Clone" or c == "Destroy" then
                                                    unsafeApi = true
                                                    break
                                                end
                                            end
                                        end
                                    end
                                    if not unsafeApi then
                                        replacement = proxyMap[val]
                                    end
                                end
                                if replacement then
                                    local okS = pcall(setUpvalueFn, fn, idx, replacement)
                                    if okS then
                                        upvalBackups[#upvalBackups + 1] = {fn = fn, idx = idx, orig = val}
                                        touched = true
                                    end
                                end
                            elseif tv == "table" and isSafeUserTable(val) and not proxiedTbls[val] then
                                local tblTouched = false
                                for tk, tv2 in pairs(val) do
                                    if typeof(tv2) == "Instance" then
                                        if (fireRocketRem and rawequal(tv2, fireRocketRem))
                                            or (wirePosRem and rawequal(tv2, wirePosRem))
                                            or (fireBindable and rawequal(tv2, fireBindable)) then
                                            local okW = pcall(function() val[tk] = proxyMap[tv2] end)
                                            if okW then
                                                tblBackups[#tblBackups + 1] = {tbl = val, key = tk, orig = tv2}
                                                RocketProxyStats.tableFields += 1
                                                tblTouched = true
                                            end
                                        end
                                    end
                                end
                                if tblTouched then
                                    proxiedTbls[val] = true
                                    touched = true
                                end
                            end
                        end
                        if touched then
                            proxiedFns[fn] = true
                            newlyProxied += 1
                            RocketProxyStats.upvalueClosures += 1
                        end
                    end
                end
            end
        end
        return newlyProxied
    end

    Env.__YUI_HOOKED_ROCKET_FNS = Env.__YUI_HOOKED_ROCKET_FNS or setmetatable({}, {__mode = "k"})
    local hookedFns = Env.__YUI_HOOKED_ROCKET_FNS

    local function wrapRocketFn(fn, kind)
        if type(hookfunction) ~= "function" or type(fn) ~= "function" or hookedFns[fn] then return false end
        hookedFns[fn] = true
        local okH, oldOrErr = pcall(function()
            local old
            old = clonefunction(hookfunction(fn, newcclosure(function(...)
                local h = Env.__YUI_ROCKET_HANDLER
                if h then
                    return h(old, ...)
                end
                return old(...)
            end)))
            return old
        end)
        if okH and oldOrErr then
            if kind == "bindable" then
                RocketProxyStats.bindableFns += 1
            else
                RocketProxyStats.moduleFns += 1
            end
            return true
        end
        return false
    end

    local function hookRocketModulesAndBindables()
        local rsRocket = ReplicatedStorage:FindFirstChild("RocketSystem")
        if not rsRocket then return end

        if type(getconnections) == "function" then
            for _, d in ipairs(rsRocket:GetDescendants()) do
                if d:IsA("BindableEvent") then
                    local dn = d.Name:lower()
                    if dn:find("firerocket", 1, true) or dn:find("rocket", 1, true) then
                        local okC, conns = pcall(getconnections, d.Event)
                        if okC and type(conns) == "table" then
                            for _, conn in ipairs(conns) do
                                local fn = conn and conn.Function
                                if type(fn) == "function" then
                                    wrapRocketFn(fn, "bindable")
                                end
                            end
                        end
                    end
                end
            end
        end

        for _, d in ipairs(rsRocket:GetDescendants()) do
            if d:IsA("ModuleScript") then
                local dn = d.Name:lower()
                if not (dn:find("settings", 1, true) or dn:find("config", 1, true) or dn:find("sound", 1, true) or dn:find("fx", 1, true) or dn:find("shake", 1, true)) then
                    local okR, modVal = pcall(require, d)
                    if okR and type(modVal) == "table" then
                        for k, v in pairs(modVal) do
                            if type(k) == "string" and type(v) == "function" then
                                local kl = k:lower()
                                if kl:find("fire", 1, true) or kl:find("launch", 1, true) or kl:find("shoot", 1, true)
                                    or kl:find("rocket", 1, true) or kl:find("cast", 1, true) or kl:find("spawn", 1, true)
                                    or kl:find("create", 1, true) or kl == "new" then
                                    wrapRocketFn(v, "module")
                                end
                            end
                        end
                    elseif okR and type(modVal) == "function" then
                        wrapRocketFn(modVal, "module")
                    end
                end
            end
        end
    end

    pcall(hookRocketModulesAndBindables)
    pcall(patchRocketRemoteUpvalues)

    -- Watch for newly equipped RPG/Launchers, newly entered Vehicles, and newly cloned Turret GUIs
    local myGen = Runtime.Gen
    local lastProxyScanT = M.clock()
    local function triggerProxyScanSoon()
        local now = M.clock()
        if (now - lastProxyScanT) < 0.25 then return end
        lastProxyScanT = now
        for _, delaySec in ipairs({0.05, 0.35, 1.0}) do
            task.delay(delaySec, function()
                if Config.Active and myGen == Runtime.Gen then
                    pcall(hookRocketModulesAndBindables)
                    pcall(patchRocketRemoteUpvalues)
                end
            end)
        end
    end

    local function bindCharRocketWatch(ch)
        if not ch then return end
        Core.trackCombat(ch.ChildAdded:Connect(function(child)
            if child and child:IsA("Tool") then
                triggerProxyScanSoon()
            end
        end))
        local hum = ch:FindFirstChildOfClass("Humanoid")
        if hum then
            Core.trackCombat(hum.Seated:Connect(function(active)
                if active then
                    triggerProxyScanSoon()
                end
            end))
        end
    end
    bindCharRocketWatch(Player.Character)
    Core.trackCombat(Player.CharacterAdded:Connect(function(newChar)
        bindCharRocketWatch(newChar)
        triggerProxyScanSoon()
    end))
    local pGui = Player:FindFirstChildOfClass("PlayerGui")
    if pGui then
        Core.trackCombat(pGui.ChildAdded:Connect(function(g)
            if g then
                local gl = g.Name:lower()
                if gl:find("turret", 1, true) or gl:find("heli", 1, true) or gl:find("plane", 1, true)
                    or gl:find("tank", 1, true) or gl:find("rocket", 1, true) or gl:find("vehicle", 1, true)
                    or gl:find("boat", 1, true) or gl:find("ship", 1, true) or gl:find("sub", 1, true) then
                    triggerProxyScanSoon()
                end
            end
        end))
    end
    task.spawn(function()
        while Config.Active and myGen == Runtime.Gen do
            task.wait(3.0)
            if Config.Active and Env.sneeky_silent_aim and myGen == Runtime.Gen then
                pcall(patchRocketRemoteUpvalues)
            end
        end
    end)

    return (RocketProxyStats.upvalueClosures + RocketProxyStats.moduleFns + RocketProxyStats.bindableFns) > 0
end
local function setupWarTycoonBulletHook()
    local inAcHandler = false
    Env.__YUI_AC_HANDLER = function(oldFn, caster, origin, direction, velocity, castDataPacket, ...)
        if inAcHandler or not isLocalShotOrigin(origin) then
            return oldFn(caster, origin, direction, velocity, castDataPacket, ...)
        end
        inAcHandler = true

        local myVeh, mySeat = getLocalVehicleAndSeat()
        local vehClass = getLocalVehicleClass(myVeh, mySeat)
        local isAircraftOrNaval = (vehClass == "Aircraft" or vehClass == "Naval")

        local origSpeed = (type(velocity) == "number" and velocity > 1 and velocity)
            or (typeof(velocity) == "Vector3" and velocity.Magnitude > 1 and velocity.Magnitude)
            or 1800

        local effSpeed = GunMods.getEffSpeed and GunMods.getEffSpeed() or nil
        local effRange = GunMods.getEffRange and GunMods.getEffRange() or nil
        local noDrop = Config.Active and Config.GunNoDrop
        local estDt = M.clamp(lastCombatDt, 0.012, 0.06)
        local maxRayVel = 13500 / M.max(estDt, 0.016)
        local safeEffSpeed = effSpeed and M.clamp(effSpeed, 1, maxRayVel) or nil

        local getter = Env.__YUI_SILENT_GET_TARGET
        local okG, c, _, cChar, cPlr, cMode, cVeh = false, nil, nil, nil, nil, nil, nil
        if Config.Active and Env.sneeky_silent_aim and getter then
            okG, c, _, cChar, cPlr, cMode, cVeh = pcall(getter, origin, true)
            if not okG then c = nil end
        end

        if c and c.Parent then
            if not c.CanQuery then
                pcall(function() c.CanQuery = true end)
            end

            local targetEntry = cPlr and PlayerCache[cPlr] or nil
            local origDirMag = (typeof(direction) == "Vector3" and direction.Magnitude > 0.001) and direction.Magnitude or 1000
            local unitDir, calcVel, useLegitSpeed

            local serverSafe = Config.GunFireRateSafeDmg and (ReplicatedStorage:FindFirstChild("BulletFireSystem") ~= nil)
            if serverSafe or isAircraftOrNaval then
                -- Server-Safe Legit-Speed Ballistic Homing (ALL Guns, Tanks, Vehicles, Helis, Planes, Jets, Ships, Subs, CRAM):
                -- Uses origSpeed (already safely scaled by GunMods if BulletSpeed is ON — ZERO double-multiply!)
                -- so War Tycoon's server NEVER rejects hits (0 dmg) while Heartbeat homing locks onto target!
                useLegitSpeed = true
                calcVel = (not serverSafe and safeEffSpeed) and M.max(origSpeed, safeEffSpeed) or origSpeed
                local interceptDir = solveBallisticIntercept(origin, c, targetEntry, calcVel, Vector3.zero)
                unitDir = interceptDir
            else
                useLegitSpeed = false
                local aimPos = getPredictedPartPos(c, targetEntry, estDt)
                local dirVec = aimPos - origin
                local dist = dirVec.Magnitude
                unitDir = dist > 0.001 and (dirVec / dist) or (typeof(direction) == "Vector3" and direction.Magnitude > 0.001 and direction.Unit or Vector3.new(0, 0, -1))
                local stepDist = (dist <= 14000) and M.clamp(dist + 250, 500, 14500) or 14000
                calcVel = M.min(maxRayVel, safeEffSpeed and M.max(safeEffSpeed, stepDist / estDt) or (stepDist / estDt))
            end

            local castDir = unitDir * origDirMag
            local initVel = (type(velocity) == "number") and calcVel or (unitDir * calcVel)

            local useWhitelist = (cMode == "HEAD" or cMode == "VEHICLE")
            local targetParams, pierceFn = nil, nil
            if cMode == "VEHICLE" then
                targetParams = RaycastParams.new()
                targetParams.FilterType = Enum.RaycastFilterType.Include
                targetParams.FilterDescendantsInstances = {cVeh or c}
                targetParams.IgnoreWater = true
                targetParams.RespectCanCollide = false

                pierceFn = function(_, rayResult)
                    local hitInst = rayResult and rayResult.Instance
                    if hitInst and cChar and hitInst:IsDescendantOf(cChar) then
                        return true
                    end
                    return false
                end
            elseif cMode == "HEAD" then
                targetParams = RaycastParams.new()
                targetParams.FilterType = Enum.RaycastFilterType.Include
                targetParams.FilterDescendantsInstances = {c}
                targetParams.IgnoreWater = true
                targetParams.RespectCanCollide = false

                pierceFn = function(_, rayResult)
                    return not (rayResult and rayResult.Instance == c)
                end
            end

            local hasOrigParams, origParams = false, nil
            local hasOrigPierce, origPierce = false, nil
            local hasOrigMaxDist, origMaxDist = false, nil
            local hasOrigAccel, origAccel = false, nil
            if type(castDataPacket) == "table" then
                hasOrigMaxDist, origMaxDist = pcall(function() return castDataPacket.MaxDistance end)
                hasOrigAccel, origAccel = pcall(function() return castDataPacket.Acceleration end)
                if useWhitelist then
                    hasOrigParams, origParams = pcall(function() return castDataPacket.RaycastParams end)
                    hasOrigPierce, origPierce = pcall(function() return castDataPacket.CanPierceFunction end)
                end
                pcall(function()
                    if hasOrigMaxDist then castDataPacket.MaxDistance = 9e9 end
                    if hasOrigAccel then castDataPacket.Acceleration = Vector3.zero end
                    if useWhitelist then
                        if hasOrigParams then castDataPacket.RaycastParams = targetParams end
                        if hasOrigPierce then castDataPacket.CanPierceFunction = pierceFn end
                    end
                end)
            end

            local okCast, castObj = pcall(oldFn, caster, origin, castDir, initVel, castDataPacket, ...)

            if type(castDataPacket) == "table" then
                pcall(function()
                    if hasOrigMaxDist then castDataPacket.MaxDistance = origMaxDist end
                    if hasOrigAccel then castDataPacket.Acceleration = origAccel end
                    if useWhitelist then
                        if hasOrigParams then castDataPacket.RaycastParams = origParams end
                        if hasOrigPierce then castDataPacket.CanPierceFunction = origPierce end
                    end
                end)
            end

            inAcHandler = false
            if okCast and type(castObj) == "table" then
                pcall(function()
                    if type(castObj.RayInfo) == "table" then
                        castObj.RayInfo.MaxDistance = 9e9
                        if useWhitelist then
                            castObj.RayInfo.Parameters = targetParams
                            castObj.RayInfo.CanPierceCallback = pierceFn
                        end
                    end
                    if type(castObj.SetAcceleration) == "function" then
                        castObj:SetAcceleration(Vector3.zero)
                    end
                    local st = castObj.StateInfo
                    if type(st) == "table" and type(st.Trajectories) == "table" and type(st.Trajectories[1]) == "table" then
                        st.Trajectories[1].Acceleration = Vector3.zero
                    end
                end)

                local item = {
                    cast = castObj,
                    target = c,
                    entry = targetEntry,
                    mode = cMode,
                    origin = origin,
                    useWhitelist = useWhitelist,
                    params = targetParams,
                    pierce = pierceFn,
                    legitSpeed = useLegitSpeed,
                    speed = calcVel,
                    born = M.clock(),
                }
                ActiveHomingCasts[#ActiveHomingCasts + 1] = item
                return castObj
            end
            return oldFn(caster, origin, castDir, initVel, castDataPacket, ...)
        end

        -- Non-Silent-Aim Bullet Speed / Range / No Drop overrides:
        -- When Server-Safe Damage Guard is ON and on-foot in War Tycoon, skip mutating ActiveCast velocity/drop
        -- so handheld guns NEVER drop server damage!
        -- Allow full ActiveCast Bullet Speed / Range / No Drop on Vehicles, Planes, Helicopters, Ships, Subs & CRAM
        local isCramOrTurretShot = false
        if myVeh == nil then
            for _, tm in ipairs(getLocalTycoonTurrets(false)) do
                if tm and tm.Parent then
                    local okP, tCF = pcall(tm.GetPivot, tm)
                    if okP and tCF and (origin - tCF.Position).Magnitude <= 120 then
                        isCramOrTurretShot = true
                        break
                    end
                end
            end
        end
        local serverSafe = Config.GunFireRateSafeDmg and (ReplicatedStorage:FindFirstChild("BulletFireSystem") ~= nil)
        -- Under Safe Guard ON, GunMods ALREADY scales Settings.BulletSpeed safely per weapon class (no double-multiply!).
        -- Only override raw ActiveCast velocity when Safe Guard is OFF.
        local rawCastSpeed = (not serverSafe) and safeEffSpeed or nil
        if Config.Active and (rawCastSpeed or effRange or noDrop) then
            local hasOrigMaxDist, origMaxDist = false, nil
            local hasOrigAccel, origAccel = false, nil
            local safeCastRange = effRange
            if type(castDataPacket) == "table" then
                if effRange then
                    hasOrigMaxDist, origMaxDist = pcall(function() return castDataPacket.MaxDistance end)
                    if serverSafe and hasOrigMaxDist and type(origMaxDist) == "number" and origMaxDist > 0 then
                        safeCastRange = M.min(M.max(origMaxDist, effRange), M.max(origMaxDist * 3.0, 10000))
                    end
                    pcall(function() if hasOrigMaxDist then castDataPacket.MaxDistance = safeCastRange end end)
                end
                if noDrop then
                    hasOrigAccel, origAccel = pcall(function() return castDataPacket.Acceleration end)
                    pcall(function() if hasOrigAccel then castDataPacket.Acceleration = Vector3.zero end end)
                end
            end
            local launchVel = velocity
            if rawCastSpeed then
                local dirUnit = (typeof(direction) == "Vector3" and direction.Magnitude > 0.001 and direction.Unit)
                    or (typeof(velocity) == "Vector3" and velocity.Magnitude > 0.001 and velocity.Unit)
                    or Vector3.new(0, 0, -1)
                local finalSpeed = M.max(origSpeed, rawCastSpeed)
                launchVel = (type(velocity) == "number") and finalSpeed or (dirUnit * finalSpeed)
            end
            local okCast, castObj = pcall(oldFn, caster, origin, direction, launchVel, castDataPacket, ...)
            if type(castDataPacket) == "table" then
                pcall(function()
                    if effRange and hasOrigMaxDist then castDataPacket.MaxDistance = origMaxDist end
                    if noDrop and hasOrigAccel then castDataPacket.Acceleration = origAccel end
                end)
            end
            inAcHandler = false
            if okCast then
                if type(castObj) == "table" then
                    pcall(function()
                        if safeCastRange and type(castObj.RayInfo) == "table" then
                            castObj.RayInfo.MaxDistance = safeCastRange
                        end
                        if noDrop then
                            local st = castObj.StateInfo
                            if type(st) == "table" and type(st.Trajectories) == "table" and type(st.Trajectories[1]) == "table" then
                                st.Trajectories[1].Acceleration = Vector3.zero
                            end
                        end
                    end)
                end
                return castObj
            end
            return oldFn(caster, origin, direction, launchVel, castDataPacket, ...)
        end

        inAcHandler = false
        return oldFn(caster, origin, direction, velocity, castDataPacket, ...)
    end

    pcall(setupWarTycoonVehicleAimHooks)

    if not (type(hookfunction) == "function" and type(require) == "function") then
        Runtime.HookStatus = "Executor missing hookfunction/require"
        return false, Runtime.HookStatus
    end

    Env.__YUI_HOOKED_AC_MODS = Env.__YUI_HOOKED_AC_MODS or setmetatable({}, {__mode = "k"})
    local hookedMods = Env.__YUI_HOOKED_AC_MODS

    local function hookSingleActiveCastModule(acMod)
        if not (acMod and acMod:IsA("ModuleScript")) then return false end
        if hookedMods[acMod] then return true end
        local okReq, ac = pcall(require, acMod)
        if not okReq or type(ac) ~= "table" or type(rawget(ac, "new")) ~= "function" then
            return false
        end
        hookedMods[acMod] = true
        local old
        old = clonefunction(hookfunction(rawget(ac, "new"), newcclosure(function(caster, origin, direction, velocity, castDataPacket, ...)
            local handler = Env.__YUI_AC_HANDLER
            if handler then
                return handler(old, caster, origin, direction, velocity, castDataPacket, ...)
            end
            return old(caster, origin, direction, velocity, castDataPacket, ...)
        end)))
        return true
    end

    local bfs = ReplicatedStorage:FindFirstChild("BulletFireSystem") or ReplicatedStorage:WaitForChild("BulletFireSystem", 8)
    local fcr = bfs and (bfs:FindFirstChild("FastCastRedux") or bfs:WaitForChild("FastCastRedux", 5))
    local acMod = fcr and (fcr:FindFirstChild("ActiveCast") or fcr:WaitForChild("ActiveCast", 5))
    local primaryOk = acMod and hookSingleActiveCastModule(acMod)

    task.spawn(function()
        local scanRoots = {ReplicatedStorage}
        local okRf, rf = pcall(function() return SafeService("ReplicatedFirst") end)
        if okRf and rf then scanRoots[#scanRoots + 1] = rf end
        local ps = Player:FindFirstChildOfClass("PlayerScripts")
        if ps then scanRoots[#scanRoots + 1] = ps end
        for _, root in ipairs(scanRoots) do
            for _, inst in ipairs(root:GetDescendants()) do
                if inst:IsA("ModuleScript") and inst.Name == "ActiveCast" then
                    hookSingleActiveCastModule(inst)
                end
            end
        end
    end)

    Core.trackCombat(ReplicatedStorage.DescendantAdded:Connect(function(inst)
        if inst:IsA("ModuleScript") and inst.Name == "ActiveCast" then
            task.defer(hookSingleActiveCastModule, inst)
        end
    end))

    if primaryOk or Env.__YUI_WT_HOOKED then
        Env.__YUI_WT_HOOKED = true
        Runtime.HookStatus = "ActiveCast + RocketSystem Hooked (Zero __namecall · Gamepass-Safe)"
        return true
    end
    Runtime.HookStatus = "Vehicle Turret/Rocket Hook Active (No FastCast ActiveCast found)"
    return false, Runtime.HookStatus
end
----------------------------------------------------------------
-- Video-Style Player ESP (Billboard-Only Dirty-Checked Zero-Lag)
----------------------------------------------------------------
local ESPModule = {}

function ESPModule.ensureGui()
    if Runtime.ESP.Gui and Runtime.ESP.Gui.Parent then
        return Runtime.ESP.Gui
    end
    local gui = Instance.new("ScreenGui")
    gui.ResetOnSpawn = false
    gui.IgnoreGuiInset = true
    gui.DisplayOrder = Core.getDisplayOrder(1, 35)
    Core.protectGui(gui)
    Runtime.ESP.Gui = gui
    return gui
end

function ESPModule.removeEntry(plr)
    local entry = Runtime.ESP.Entries[plr]
    if entry then
        if entry.billboard then pcall(function() entry.billboard:Destroy() end) end
        if entry.streamAtt then pcall(function() entry.streamAtt:Destroy() end) end
        Runtime.ESP.Entries[plr] = nil
    end
end

function ESPModule.getOrCreateEntry(plr)
    local entry = Runtime.ESP.Entries[plr]
    local espGui = ESPModule.ensureGui()
    if entry and entry.billboard and entry.billboard.Parent then
        return entry
    end
    ESPModule.removeEntry(plr)

    local bb = Instance.new("BillboardGui")
    bb.Name = Core.randomGuidName()
    bb.AlwaysOnTop = true
    bb.MaxDistance = math.huge
    bb.Size = UDim2.fromOffset(320, 26)
    bb.StudsOffset = Vector3.new(0, 2.5, 0)
    bb.ResetOnSpawn = false
    bb.Enabled = false
    bb.Parent = espGui

    local lbl = Instance.new("TextLabel")
    lbl.Name = Core.randomGuidName()
    lbl.Size = UDim2.new(1, 0, 1, 0)
    lbl.BackgroundTransparency = 1
    lbl.Font = Enum.Font.SourceSansSemibold
    lbl.TextSize = 18
    lbl.TextColor3 = Color3.fromRGB(255, 255, 255)
    lbl.TextStrokeTransparency = 0
    lbl.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    lbl.TextWrapped = false
    lbl.Text = ""
    lbl.Parent = bb

    entry = {
        billboard   = bb,
        label       = lbl,
        streamAtt   = nil,
        lastName    = nil,
        lastHp      = nil,
        lastStuds   = nil,
        lastAdornee = nil,
        lastEnabled = false,
    }
    Runtime.ESP.Entries[plr] = entry
    return entry
end

function ESPModule.start()
    ESPModule.stop()
    ESPModule.ensureGui()

    Runtime.ESP.LeaveConn = Core.trackCombat(Players.PlayerRemoving:Connect(function(leavingPlr)
        ESPModule.removeEntry(leavingPlr)
    end))

    local espAcc = 1.0
    Runtime.ESP.Conn = Core.trackCombat(RunService.Heartbeat:Connect(function(dt)
        if not Config.Active or not Env.sneeky_esp then
            for _, entry in pairs(Runtime.ESP.Entries) do
                if entry.lastEnabled then
                    entry.lastEnabled = false
                    if entry.billboard then entry.billboard.Enabled = false end
                end
            end
            return
        end

        espAcc += (dt or 0.016)
        local stepInterval = (Config.ScriptZeroLag or Config.AIPerfMode) and 0.10 or 0.06
        if espAcc < stepInterval then return end
        espAcc = 0

        local myEntry = PlayerCache[Player]
        local myRoot = myEntry and (myEntry.root or myEntry.head)
        local cam = workspace.CurrentCamera
        local refOrigin = (myRoot and myRoot.Position) or (cam and cam.CFrame.Position)
        local terrainInst = workspace:FindFirstChildOfClass("Terrain") or workspace

        for _, plr in ipairs(Players:GetPlayers()) do
            if plr ~= Player and plr.Parent then
                local pEntry = PlayerCache[plr]
                if not pEntry or pEntry.char ~= plr.Character or (plr.Character and not pEntry.head and not pEntry.root) then
                    pEntry = refreshPlayerCacheEntry(plr)
                end

                local entry = ESPModule.getOrCreateEntry(plr)
                local char = pEntry and pEntry.char
                local hum = pEntry and pEntry.hum
                local adornee = pEntry and (pEntry.head or pEntry.root or (char and char.PrimaryPart))
                local alive = char and char.Parent and (not hum or hum.Health > 0)

                if alive then
                    local worldPos = nil
                    if adornee and adornee.Parent then
                        worldPos = adornee.Position
                    else
                        local okPiv, pivCF = pcall(char.GetPivot, char)
                        if okPiv and pivCF then
                            worldPos = pivCF.Position
                            if not (entry.streamAtt and entry.streamAtt.Parent) then
                                local att = Instance.new("Attachment")
                                att.Name = Core.randomGuidName()
                                att.Parent = terrainInst
                                entry.streamAtt = att
                            end
                            entry.streamAtt.WorldPosition = worldPos
                            adornee = entry.streamAtt
                        end
                    end

                    if adornee and worldPos then
                        local hp = hum and M.floor(hum.Health + 0.5) or (entry.lastHp or 100)
                        local studs = refOrigin and M.floor((worldPos - refOrigin).Magnitude + 0.5) or 0
                        local plrName = plr.Name

                        if entry.lastHp ~= hp or entry.lastStuds ~= studs or entry.lastName ~= plrName then
                            entry.lastName = plrName
                            entry.lastHp = hp
                            entry.lastStuds = studs
                            entry.label.Text = M.fmtStr("Name: %s | Health: %s | Studs: %d", plrName, tostring(hp), studs)
                        end
                        if entry.lastAdornee ~= adornee then
                            entry.lastAdornee = adornee
                            entry.billboard.Adornee = adornee
                        end
                        if not entry.lastEnabled then
                            entry.lastEnabled = true
                            entry.billboard.Enabled = true
                        end
                    elseif entry.lastEnabled then
                        entry.lastEnabled = false
                        entry.billboard.Enabled = false
                    end
                elseif entry.lastEnabled then
                    entry.lastEnabled = false
                    entry.billboard.Enabled = false
                end
            end
        end

        for stalePlr in pairs(Runtime.ESP.Entries) do
            if not stalePlr or not stalePlr.Parent then
                ESPModule.removeEntry(stalePlr)
            end
        end
    end))
end

function ESPModule.stop()
    if Runtime.ESP.Conn then
        pcall(function() Runtime.ESP.Conn:Disconnect() end)
        Runtime.ESP.Conn = nil
    end
    if Runtime.ESP.LeaveConn then
        pcall(function() Runtime.ESP.LeaveConn:Disconnect() end)
        Runtime.ESP.LeaveConn = nil
    end
    for plr in pairs(Runtime.ESP.Entries) do
        ESPModule.removeEntry(plr)
    end
    if Runtime.ESP.Gui then
        pcall(function() Runtime.ESP.Gui:Destroy() end)
        Runtime.ESP.Gui = nil
    end
end

function ESPModule.refresh()
    ESPModule.stop()
    for _, plr in ipairs(Players:GetPlayers()) do
        refreshPlayerCacheEntry(plr)
    end
    ESPModule.start()
end

----------------------------------------------------------------
-- Kill-Cam Style Full-Vehicle ESP (Native AlwaysOnTop Highlight, No Labels)
----------------------------------------------------------------
local VehicleESPModule = {}
do
    local MAX_HIGHLIGHTS = 30 -- Stay under Roblox's 31-Highlight renderer cap
    local KILLCAM_FILL    = Color3.fromRGB(255, 42, 42)
    local KILLCAM_OUTLINE = Color3.fromRGB(255, 220, 220)

    local CATEGORY_COLORS = {
        Submarine  = {fill = Color3.fromRGB(70, 145, 255),  outline = Color3.fromRGB(165, 220, 255)},
        Ship       = {fill = Color3.fromRGB(45, 210, 235),  outline = Color3.fromRGB(180, 250, 255)},
        Plane      = {fill = Color3.fromRGB(255, 165, 45),  outline = Color3.fromRGB(255, 230, 160)},
        Helicopter = {fill = Color3.fromRGB(255, 85, 195),  outline = Color3.fromRGB(255, 195, 235)},
        Tank       = {fill = Color3.fromRGB(255, 55, 55),   outline = Color3.fromRGB(255, 185, 185)},
        Vehicle    = {fill = Color3.fromRGB(120, 240, 120), outline = Color3.fromRGB(210, 255, 210)},
        Other      = {fill = Color3.fromRGB(255, 215, 75),  outline = Color3.fromRGB(255, 245, 195)},
    }

    local function classifyVehicleFolder(folderName)
        local nl = tostring(folderName or ""):lower()
        if nl:find("sub", 1, true) then return "Submarine" end
        if nl:find("boat", 1, true) or nl:find("ship", 1, true) or nl:find("naval", 1, true) then return "Ship" end
        if nl:find("plane", 1, true) or nl:find("jet", 1, true) or nl:find("aircraft", 1, true) then return "Plane" end
        if nl:find("heli", 1, true) or nl:find("gunship", 1, true) or nl:find("drone", 1, true) then return "Helicopter" end
        if nl:find("tank", 1, true) then return "Tank" end
        if nl:find("veh", 1, true) or nl:find("hover", 1, true) then return "Vehicle" end
        return "Other"
    end

    local function isVehicleAlive(model)
        if not (model and model.Parent and model:IsA("Model")) then return false end
        local hpAttr = model:GetAttribute("Health")
        if type(hpAttr) == "number" and hpAttr <= 0 then return false end
        local hpVal = model:FindFirstChild("Health")
        if hpVal and (hpVal:IsA("NumberValue") or hpVal:IsA("IntValue")) and hpVal.Value <= 0 then
            return false
        end
        local hum = model:FindFirstChildOfClass("Humanoid")
        if hum and hum.Health <= 0 then return false end
        return true
    end

    local function ensureFolder()
        local ves = Runtime.VehicleESP
        if ves.Folder and ves.Folder.Parent == workspace then
            return ves.Folder
        end
        if ves.Folder then
            pcall(function() ves.Folder.Parent = workspace end)
            if ves.Folder.Parent == workspace then
                return ves.Folder
            end
        end
        local f = Instance.new("Folder")
        f.Name = Core.randomGuidName()
        f.Parent = workspace
        ves.Folder = f
        return f
    end

    local function getPoolHighlight(index)
        local ves = Runtime.VehicleESP
        local hl = ves.Pool[index]
        local folder = ensureFolder()
        if hl and hl.Parent then
            if hl.Parent ~= folder then
                pcall(function() hl.Parent = folder end)
            end
            return hl
        end
        hl = Instance.new("Highlight")
        hl.Name = Core.randomGuidName()
        hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
        hl.FillTransparency = 0.52
        hl.OutlineTransparency = 0.0
        hl.FillColor = KILLCAM_FILL
        hl.OutlineColor = KILLCAM_OUTLINE
        hl.Enabled = false
        hl.Adornee = nil
        hl.Parent = folder
        ves.Pool[index] = hl
        return hl
    end

    local function refineVehicleCategory(model, folderCat)
        local ml = model.Name:lower()
        if ml:find("sub", 1, true) or ml:find("u-boat", 1, true) or ml:find("typhoon", 1, true) then return "Submarine" end
        if folderCat and folderCat ~= "Other" then return folderCat end
        if ml:find("heli", 1, true) or ml:find("apache", 1, true) or ml:find("chinook", 1, true) or ml:find("viper", 1, true) or ml:find("hind", 1, true) then return "Helicopter" end
        if ml:find("jet", 1, true) or ml:find("f-", 1, true) or ml:find("su-", 1, true) or ml:find("mig", 1, true) or ml:find("plane", 1, true) or ml:find("bomber", 1, true) or ml:find("harrier", 1, true) then return "Plane" end
        if ml:find("ship", 1, true) or ml:find("boat", 1, true) or ml:find("destroyer", 1, true) or ml:find("carrier", 1, true) or ml:find("zumwalt", 1, true) or ml:find("patrol", 1, true) then return "Ship" end
        if ml:find("tank", 1, true) or ml:find("abrams", 1, true) or ml:find("leopard", 1, true) or ml:find("t-90", 1, true) or ml:find("maus", 1, true) then return "Tank" end
        return folderCat or "Vehicle"
    end

    local function registerVehicleModel(model, cat)
        if not (model and model:IsA("Model")) then return end
        Runtime.VehicleESP.Tracked[model] = refineVehicleCategory(model, cat)
    end

    local function bindContainer(container, inheritedCat)
        if not (container and container.Parent) then return end
        local ves = Runtime.VehicleESP
        local cat = inheritedCat or classifyVehicleFolder(container.Name)
        local function handleChild(child)
            if not child then return end
            if child:IsA("Model") then
                registerVehicleModel(child, cat)
            elseif child:IsA("Folder") then
                bindContainer(child, cat)
            end
        end
        for _, child in ipairs(container:GetChildren()) do
            handleChild(child)
        end
        ves.Conns[#ves.Conns + 1] = container.ChildAdded:Connect(handleChild)
        ves.Conns[#ves.Conns + 1] = container.ChildRemoved:Connect(function(child)
            if child then
                ves.Tracked[child] = nil
            end
        end)
    end

    local function scanVehicleContainers()
        local bound = {}
        local function tryBind(inst)
            if inst and not bound[inst] and isVehicleWorkspaceContainer(inst) then
                bound[inst] = true
                bindContainer(inst)
            end
        end
        local function looksLikeVehicleFolderInGS(inst)
            if not (inst and (inst:IsA("Folder") or inst:IsA("Model"))) then return false end
            if isVehicleWorkspaceContainer(inst) then return true end
            local nl = inst.Name:lower()
            if nl:find("acs", 1, true) or nl:find("fire", 1, true) or nl:find("debris", 1, true)
                or nl:find("crate", 1, true) or nl:find("map", 1, true) or nl:find("collectible", 1, true)
                or nl:find("airdrop", 1, true) or nl:find("airstrike", 1, true) or nl:find("parachute", 1, true)
                or nl:find("warehouse", 1, true) or nl:find("capture", 1, true) or nl:find("hoop", 1, true)
                or nl:find("gas", 1, true) or nl:find("swim", 1, true) or nl:find("nuke", 1, true)
                or nl:find("camera", 1, true) or nl:find("cache", 1, true) or nl:find("operation", 1, true)
                or nl:find("explosive", 1, true) or nl:find("obstacle", 1, true) or nl:find("tutorial", 1, true) then
                return false
            end
            for _, ch in ipairs(inst:GetChildren()) do
                if ch:IsA("Model") and (ch:FindFirstChildWhichIsA("VehicleSeat", true) or ch:FindFirstChild("Health") or ch:GetAttribute("Health") ~= nil) then
                    return true
                end
            end
            return false
        end
        local gs = workspace:FindFirstChild("Game Systems")
        if gs then
            for _, ch in ipairs(gs:GetChildren()) do
                if looksLikeVehicleFolderInGS(ch) and not bound[ch] then
                    bound[ch] = true
                    bindContainer(ch)
                end
            end
            Runtime.VehicleESP.Conns[#Runtime.VehicleESP.Conns + 1] = gs.ChildAdded:Connect(function(ch)
                if looksLikeVehicleFolderInGS(ch) and not bound[ch] then
                    bound[ch] = true
                    bindContainer(ch)
                end
            end)
        end
        for _, ch in ipairs(workspace:GetChildren()) do
            tryBind(ch)
        end
        Runtime.VehicleESP.Conns[#Runtime.VehicleESP.Conns + 1] = workspace.ChildAdded:Connect(tryBind)
    end

    function VehicleESPModule.start()
        VehicleESPModule.stop()
        ensureFolder()
        scanVehicleContainers()

        Runtime.VehicleESP.CamConn = workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function()
            ensureFolder()
        end)

        local acc = 1.0
        Runtime.VehicleESP.StepConn = RunService.Heartbeat:Connect(function(dt)
            local ves = Runtime.VehicleESP
            if not Config.Active or not Env.sneeky_vehicle_esp then
                for i = 1, #ves.Pool do
                    local hl = ves.Pool[i]
                    if hl and hl.Enabled then
                        hl.Enabled = false
                        hl.Adornee = nil
                    end
                end
                return
            end

            acc += (dt or 0.016)
            local interval = (Config.ScriptZeroLag or Config.AIPerfMode) and 0.16 or 0.10
            if acc < interval then return end
            acc = 0

            local cam = workspace.CurrentCamera
            local originPos = (cam and cam.CFrame.Position) or Vector3.zero
            local myVeh = Config.VehicleESPSkipOwn and getLocalVehicleAndSeat() or nil
            local candidates = {}

            for model, cat in pairs(ves.Tracked) do
                if not (model and model.Parent) then
                    ves.Tracked[model] = nil
                elseif model ~= myVeh and isVehicleAlive(model) then
                    local okP, cf = pcall(model.GetPivot, model)
                    if okP and cf then
                        local d = (cf.Position - originPos).Magnitude
                        candidates[#candidates + 1] = {model = model, cat = cat, dist = d}
                    end
                end
            end

            if #candidates > MAX_HIGHLIGHTS then
                table.sort(candidates, function(a, b) return a.dist < b.dist end)
            end

            local useCatColors = (Env.sneeky_vehicle_esp_cat_colors == true)
            local used = M.min(#candidates, MAX_HIGHLIGHTS)
            for i = 1, used do
                local item = candidates[i]
                local hl = getPoolHighlight(i)
                local col = useCatColors and (CATEGORY_COLORS[item.cat] or CATEGORY_COLORS.Other) or nil
                local fillC = col and col.fill or KILLCAM_FILL
                local outC = col and col.outline or KILLCAM_OUTLINE
                if hl.Adornee ~= item.model then hl.Adornee = item.model end
                if hl.FillColor ~= fillC then hl.FillColor = fillC end
                if hl.OutlineColor ~= outC then hl.OutlineColor = outC end
                if not hl.Enabled then hl.Enabled = true end
            end

            for i = used + 1, #ves.Pool do
                local hl = ves.Pool[i]
                if hl and hl.Enabled then
                    hl.Enabled = false
                    hl.Adornee = nil
                end
            end
        end)
    end

    function VehicleESPModule.stop()
        local ves = Runtime.VehicleESP
        if ves.StepConn then pcall(function() ves.StepConn:Disconnect() end); ves.StepConn = nil end
        if ves.CamConn then pcall(function() ves.CamConn:Disconnect() end); ves.CamConn = nil end
        for i = #ves.Conns, 1, -1 do
            pcall(function() ves.Conns[i]:Disconnect() end)
            ves.Conns[i] = nil
        end
        for i = #ves.Pool, 1, -1 do
            pcall(function() ves.Pool[i]:Destroy() end)
            ves.Pool[i] = nil
        end
        ves.Tracked = {}
        if ves.Folder then
            pcall(function() ves.Folder:Destroy() end)
            ves.Folder = nil
        end
    end

    function VehicleESPModule.refresh()
        VehicleESPModule.stop()
        VehicleESPModule.start()
    end
end

----------------------------------------------------------------
-- Visuals (Korblox Right Leg & Headless Head)
----------------------------------------------------------------
local Visuals = {}
do
    local KORB = {Stump = "rbxassetid://902942096", Tex = "rbxassetid://902843398", Limbs = {"RightUpperLeg","RightLowerLeg","RightFoot","Right Leg"}}
    local KorbloxPart, KorbloxUpper = nil, nil
    local HeadlessBackup = setmetatable({}, {__mode = "k"})
    local KorbloxBackup = setmetatable({}, {__mode = "k"})

    function Visuals.applyKorblox(char)
        if not char then return end
        local hum = char:FindFirstChildOfClass("Humanoid")
        local upper = char:FindFirstChild("RightUpperLeg") or char:FindFirstChild("Right Leg")
        if not (hum and upper and upper:IsA("BasePart")) then return end
        for _, ln in ipairs(KORB.Limbs) do
            local limb = char:FindFirstChild(ln)
            if limb and limb:IsA("BasePart") then
                if not KorbloxBackup[limb] then KorbloxBackup[limb] = {t = limb.Transparency, ltm = limb.LocalTransparencyModifier} end
                if limb.LocalTransparencyModifier ~= 1 then limb.LocalTransparencyModifier = 1 end
                for _, d in ipairs(limb:GetDescendants()) do
                    if d:IsA("Decal") or d:IsA("Texture") then
                        if not KorbloxBackup[d] then KorbloxBackup[d] = {t = d.Transparency} end
                        if d.Transparency ~= 1 then d.Transparency = 1 end
                    end
                end
            end
        end
        local cam = workspace.CurrentCamera
        if not cam then return end
        if not KorbloxPart or not KorbloxPart.Parent or KorbloxUpper ~= upper then
            if KorbloxPart then pcall(function() KorbloxPart:Destroy() end) end
            KorbloxUpper = upper
            local stump = Instance.new("Part")
            stump.Name = Core.randomGuidName(); stump.Size = Vector3.new(0.5, 0.5, 0.5)
            stump.CanCollide = false; stump.CanTouch = false; stump.CanQuery = false; stump.Massless = true
            stump.Color = Color3.fromRGB(58, 62, 78); stump.Material = Enum.Material.SmoothPlastic; stump.CFrame = upper.CFrame
            local sm = Instance.new("SpecialMesh", stump)
            sm.MeshType = Enum.MeshType.FileMesh; sm.MeshId = KORB.Stump; sm.TextureId = KORB.Tex; sm.Scale = Vector3.new(1.05, 1.05, 1.05)
            local weld = Instance.new("Weld", stump)
            weld.Part0 = upper; weld.Part1 = stump
            weld.C0 = CFrame.new(0, (hum.RigType == Enum.HumanoidRigType.R15) and ((upper.Size.Y * 0.5) - 0.35) or 0.35, 0)
            stump.Parent = cam; KorbloxPart = stump
        end
    end

    function Visuals.removeKorblox(char)
        if KorbloxPart then pcall(function() KorbloxPart:Destroy() end); KorbloxPart = nil end
        KorbloxUpper = nil; char = char or Player.Character
        if not char then return end
        for _, ln in ipairs(KORB.Limbs) do
            local limb = char:FindFirstChild(ln)
            if limb and limb:IsA("BasePart") then
                local b = KorbloxBackup[limb]
                pcall(function() limb.LocalTransparencyModifier = (b and b.ltm) or 0; limb.Transparency = (b and b.t) or 0 end)
                KorbloxBackup[limb] = nil
                for _, d in ipairs(limb:GetDescendants()) do
                    if (d:IsA("Decal") or d:IsA("Texture")) and KorbloxBackup[d] then
                        pcall(function() d.Transparency = KorbloxBackup[d].t end); KorbloxBackup[d] = nil
                    end
                end
            end
        end
    end

    function Visuals.applyHeadless(char)
        local head = char and char:FindFirstChild("Head")
        if not (head and head:IsA("BasePart")) then return end
        if not HeadlessBackup[head] then
            HeadlessBackup[head] = {ltm = head.LocalTransparencyModifier, decals = {}}
            for _, d in ipairs(head:GetDescendants()) do
                if d:IsA("Decal") or d:IsA("Texture") then HeadlessBackup[head].decals[d] = d.Transparency end
            end
        end
        if head.LocalTransparencyModifier ~= 1 then head.LocalTransparencyModifier = 1 end
        for _, d in ipairs(head:GetDescendants()) do
            if (d:IsA("Decal") or d:IsA("Texture")) and d.Transparency ~= 1 then d.Transparency = 1 end
        end
    end

    function Visuals.removeHeadless(char)
        local head = char and char:FindFirstChild("Head")
        if not head then return end
        local b = HeadlessBackup[head]
        pcall(function()
            head.LocalTransparencyModifier = (b and b.ltm) or 0
            if b then
                for d, t in pairs(b.decals) do if d and d.Parent then d.Transparency = t end end
            else
                for _, d in ipairs(head:GetDescendants()) do if d:IsA("Decal") or d:IsA("Texture") then d.Transparency = 0 end end
            end
        end)
        HeadlessBackup[head] = nil
    end

    local SpoofedNameLabels = setmetatable({}, {__mode = "k"})
    local GuardedWrite = setmetatable({}, {__mode = "k"})
    local OrigHumDisplayNames = setmetatable({}, {__mode = "k"})
    local hideNameConns = {}
    local prevTextChatCb = nil
    local textChatHooked = false

    local function isProtectedOwnUi(inst)
        if not inst then return true end
        local p = inst
        for _ = 1, 8 do
            if not p then break end
            if p:GetAttribute("YuiKeepRealName") == true then return true end
            if Runtime.ESP and Runtime.ESP.Gui and p == Runtime.ESP.Gui then return true end
            p = p.Parent
        end
        return false
    end

    local function writeGuarded(lbl, txt)
        if not (lbl and lbl.Parent) or lbl.Text == txt then return end
        GuardedWrite[lbl] = true
        pcall(function() lbl.Text = txt end)
        GuardedWrite[lbl] = nil
    end

    function Visuals.replaceNameOnly(txt, alias)
        if type(txt) ~= "string" or txt == "" then return nil end
        local uName, dName = Player.Name, Player.DisplayName
        local updated, changed = txt, false
        if uName and uName ~= "" then
            local atPat = "@" .. uName:gsub("(%W)", "%%%1")
            if updated:find(atPat) then
                updated = updated:gsub(atPat, "@" .. alias)
                changed = true
            end
        end
        if dName and dName ~= "" and dName ~= uName and updated:find(dName, 1, true) then
            updated = updated:gsub(dName:gsub("(%W)", "%%%1"), alias)
            changed = true
        end
        if uName and uName ~= "" and updated:find(uName, 1, true) then
            updated = updated:gsub(uName:gsub("(%W)", "%%%1"), alias)
            changed = true
        end
        local otherAlias = (alias == "ANONYMOUS") and "アノニマス" or "ANONYMOUS"
        if updated:find(otherAlias, 1, true) then
            updated = updated:gsub(otherAlias:gsub("(%W)", "%%%1"), alias)
            changed = true
        end
        return changed and updated or nil
    end

    function Visuals.bindHideName(lbl)
        if not Config.HideNameEnabled or not (lbl and (lbl:IsA("TextLabel") or lbl:IsA("TextButton"))) or isProtectedOwnUi(lbl) then
            return
        end
        local curTxt = lbl.Text or ""
        if curTxt == "" or curTxt:match("^%s*%[.-%]%s*$") then return end
        local alias = Config.HideNameAlias or "ANONYMOUS"
        local entry = SpoofedNameLabels[lbl]
        if not entry then
            local patched = Visuals.replaceNameOnly(curTxt, alias)
            if not patched then return end
            entry = {origText = curTxt, conn = nil}
            SpoofedNameLabels[lbl] = entry
            writeGuarded(lbl, patched)
            entry.conn = lbl:GetPropertyChangedSignal("Text"):Connect(function()
                if GuardedWrite[lbl] or not Config.HideNameEnabled then return end
                local latest = lbl.Text or ""
                entry.origText = latest
                local rep = Visuals.replaceNameOnly(latest, Config.HideNameAlias or "ANONYMOUS")
                if rep then writeGuarded(lbl, rep) end
            end)
        else
            local patched = Visuals.replaceNameOnly(entry.origText, alias)
            if patched then writeGuarded(lbl, patched) end
        end
    end

    local function applyHumHideName(char)
        if not (Config.HideNameEnabled and char and char.Parent) then return end
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hum then
            if OrigHumDisplayNames[hum] == nil then
                OrigHumDisplayNames[hum] = hum.DisplayName
            end
            local alias = Config.HideNameAlias or "ANONYMOUS"
            if hum.DisplayName ~= alias then
                pcall(function() hum.DisplayName = alias end)
            end
        end
    end

    local function ensureHideNameWatchers()
        if not textChatHooked then
            pcall(function()
                if TextChatService then
                    textChatHooked = true
                    prevTextChatCb = TextChatService.OnIncomingMessage
                    TextChatService.OnIncomingMessage = function(message)
                        local props = Instance.new("TextChatMessageProperties")
                        if prevTextChatCb then
                            local okC, res = pcall(prevTextChatCb, message)
                            if okC and res then props = res end
                        end
                        if Config.Active and Config.HideNameEnabled and message then
                            local alias = Config.HideNameAlias or "ANONYMOUS"
                            local isSelf = (message.TextSource and message.TextSource.UserId == Player.UserId)
                            local curPrefix = (props.PrefixText ~= "" and props.PrefixText) or message.PrefixText or ""
                            if isSelf or Visuals.replaceNameOnly(curPrefix, alias) then
                                local maskedP = Visuals.replaceNameOnly(curPrefix, alias)
                                if maskedP then props.PrefixText = maskedP end
                            end
                            local curText = (props.Text ~= "" and props.Text) or message.Text or ""
                            local maskedT = Visuals.replaceNameOnly(curText, alias)
                            if maskedT then props.Text = maskedT end
                        end
                        return props
                    end
                end
            end)
        end
        if #hideNameConns == 0 then
            local function trackHideConn(c)
                if c then hideNameConns[#hideNameConns + 1] = c end
            end
            local pGui = Player:FindFirstChildOfClass("PlayerGui")
            if pGui then
                trackHideConn(pGui.DescendantAdded:Connect(function(d)
                    if Config.Active and Config.HideNameEnabled and (d:IsA("TextLabel") or d:IsA("TextButton")) then
                        Visuals.bindHideName(d)
                    end
                end))
            end
            pcall(function()
                local cg = SafeService("CoreGui")
                for _, sub in ipairs({"PlayerList", "ExperienceChat", "TopBarApp", "RobloxGui"}) do
                    local f = cg and cg:FindFirstChild(sub)
                    if f then
                        trackHideConn(f.DescendantAdded:Connect(function(d)
                            if Config.Active and Config.HideNameEnabled and (d:IsA("TextLabel") or d:IsA("TextButton")) then
                                Visuals.bindHideName(d)
                            end
                        end))
                    end
                end
            end)
            trackHideConn(workspace.DescendantAdded:Connect(function(d)
                if Config.Active and Config.HideNameEnabled and (d:IsA("TextLabel") or d:IsA("TextButton")) then
                    if d:FindFirstAncestorOfClass("BillboardGui") or d:FindFirstAncestorOfClass("SurfaceGui") then
                        Visuals.bindHideName(d)
                    end
                end
            end))
        end
    end

    function Visuals.refreshHideNames()
        if not Config.HideNameEnabled then return end
        ensureHideNameWatchers()
        applyHumHideName(Player.Character)
        for lbl, entry in pairs(SpoofedNameLabels) do
            if lbl and lbl.Parent then
                local patched = Visuals.replaceNameOnly(entry.origText, Config.HideNameAlias or "ANONYMOUS")
                if patched then writeGuarded(lbl, patched) end
            else
                if entry.conn then pcall(function() entry.conn:Disconnect() end) end
                SpoofedNameLabels[lbl] = nil
            end
        end
        for _, root in ipairs({Player:FindFirstChildOfClass("PlayerGui"), Player.Character, Runtime.UI and Runtime.UI.GUI}) do
            if root then
                for _, d in ipairs(root:GetDescendants()) do
                    if d:IsA("TextLabel") or d:IsA("TextButton") then
                        Visuals.bindHideName(d)
                    end
                end
            end
        end
        pcall(function()
            local cg = SafeService("CoreGui")
            for _, sub in ipairs({"PlayerList", "ExperienceChat", "TopBarApp", "RobloxGui"}) do
                local f = cg and cg:FindFirstChild(sub)
                if f then
                    for _, d in ipairs(f:GetDescendants()) do
                        if d:IsA("TextLabel") or d:IsA("TextButton") then
                            Visuals.bindHideName(d)
                        end
                    end
                end
            end
        end)
        task.spawn(function()
            for _, containerName in ipairs({"Tycoon", "Tycoons", "Leaderboards"}) do
                local container = workspace:FindFirstChild(containerName)
                if container then
                    local wsDesc = container:GetDescendants()
                    for idx, d in ipairs(wsDesc) do
                        if not (Config.Active and Config.HideNameEnabled) then return end
                        if (d:IsA("TextLabel") or d:IsA("TextButton")) and (d:FindFirstAncestorOfClass("BillboardGui") or d:FindFirstAncestorOfClass("SurfaceGui")) then
                            Visuals.bindHideName(d)
                        end
                        if idx % 800 == 0 then
                            task.wait()
                        end
                    end
                end
            end
        end)
    end

    function Visuals.restoreHiddenNames()
        for i = #hideNameConns, 1, -1 do
            pcall(function() hideNameConns[i]:Disconnect() end)
            hideNameConns[i] = nil
        end
        for hum, origDisp in pairs(OrigHumDisplayNames) do
            pcall(function()
                if hum and hum.Parent then
                    hum.DisplayName = origDisp
                end
            end)
            OrigHumDisplayNames[hum] = nil
        end
        for lbl, entry in pairs(SpoofedNameLabels) do
            if entry.conn then pcall(function() entry.conn:Disconnect() end) end
            pcall(function()
                if lbl and lbl.Parent then
                    writeGuarded(lbl, entry.origText)
                end
            end)
            SpoofedNameLabels[lbl] = nil
        end
    end
end

----------------------------------------------------------------
-- Misc Character Physics (Fly, Walk Speed & Walk on Water)
----------------------------------------------------------------
local CharPhysics = {
    bodyVel = nil, bodyGyro = nil, waterPlatform = nil, waterPartsBackup = {},
    waterPartConn = nil, lastVoxelCheck = 0, walkSpeedConns = {}, trackedHum = nil,
}

do
    function CharPhysics.destroyFly()
        if CharPhysics.bodyVel then pcall(function() CharPhysics.bodyVel:Destroy() end); CharPhysics.bodyVel = nil end
        if CharPhysics.bodyGyro then pcall(function() CharPhysics.bodyGyro:Destroy() end); CharPhysics.bodyGyro = nil end
        local hum = Player.Character and Player.Character:FindFirstChildOfClass("Humanoid")
        if hum then pcall(function() hum.PlatformStand = false end) end
    end

    function CharPhysics.stepFly()
        local char = Player.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if not (Config.Active and Config.FlyEnabled and root and hum and hum.Health > 0) then
            if CharPhysics.bodyVel or CharPhysics.bodyGyro then CharPhysics.destroyFly() end
            return
        end
        hum.PlatformStand = true
        local bv = CharPhysics.bodyVel
        if not (bv and bv.Parent == root) then
            if bv then pcall(function() bv:Destroy() end) end
            bv = Instance.new("BodyVelocity"); bv.Name = Core.randomGuidName()
            bv.MaxForce = Vector3.new(9e9, 9e9, 9e9); bv.P = 12500; bv.Velocity = Vector3.zero; bv.Parent = root
            CharPhysics.bodyVel = bv
        end
        local bg = CharPhysics.bodyGyro
        if not (bg and bg.Parent == root) then
            if bg then pcall(function() bg:Destroy() end) end
            bg = Instance.new("BodyGyro"); bg.Name = Core.randomGuidName()
            bg.MaxTorque = Vector3.new(9e9, 9e9, 9e9); bg.P = 25000; bg.D = 500; bg.CFrame = root.CFrame; bg.Parent = root
            CharPhysics.bodyGyro = bg
        end
        local cam = workspace.CurrentCamera
        local camCF = cam and cam.CFrame or root.CFrame
        bg.CFrame = CFrame.new(root.Position, root.Position + camCF.LookVector)
        local rawSpd = tonumber(Config.FlySpeed) or 80
        local speed = (rawSpd == M.huge) and 2500 or M.max(0, rawSpd)
        local moveDir = hum.MoveDirection
        local vertical = 0
        if hum.Jump or UIS:IsKeyDown(Enum.KeyCode.Space) or UIS:IsKeyDown(Enum.KeyCode.E) then vertical += 1 end
        if UIS:IsKeyDown(Enum.KeyCode.LeftShift) or UIS:IsKeyDown(Enum.KeyCode.LeftControl) or UIS:IsKeyDown(Enum.KeyCode.Q) then vertical -= 1 end
        local wishVec = Vector3.zero
        if moveDir.Magnitude > 0.01 then
            local flatLook = Vector3.new(camCF.LookVector.X, 0, camCF.LookVector.Z)
            local flatRight = Vector3.new(camCF.RightVector.X, 0, camCF.RightVector.Z)
            if flatLook.Magnitude > 0.01 and flatRight.Magnitude > 0.01 then
                wishVec = (camCF.LookVector * moveDir:Dot(flatLook.Unit)) + (camCF.RightVector * moveDir:Dot(flatRight.Unit))
            else wishVec = moveDir end
        end
        if vertical ~= 0 then wishVec += Vector3.new(0, vertical, 0) end
        bv.Velocity = (wishVec.Magnitude > 0.01) and (wishVec.Unit * speed) or Vector3.zero
    end

    local function isWaterPart(inst)
        if not inst:IsA("BasePart") then return false end
        local n = inst.Name:lower()
        return n:find("water") or n:find("ocean") or n:find("sea") or n:find("lake") or n:find("river")
    end

    function CharPhysics.setWalkOnWater(on)
        if CharPhysics.waterPartConn then CharPhysics.waterPartConn:Disconnect(); CharPhysics.waterPartConn = nil end
        if on then
            for _, inst in ipairs(workspace:GetDescendants()) do
                if isWaterPart(inst) then
                    if CharPhysics.waterPartsBackup[inst] == nil then CharPhysics.waterPartsBackup[inst] = inst.CanCollide end
                    inst.CanCollide = true
                end
            end
            CharPhysics.waterPartConn = workspace.DescendantAdded:Connect(function(inst)
                if Config.WalkOnWater and isWaterPart(inst) then
                    if CharPhysics.waterPartsBackup[inst] == nil then CharPhysics.waterPartsBackup[inst] = inst.CanCollide end
                    inst.CanCollide = true
                end
            end)
        else
            if CharPhysics.waterPlatform then pcall(function() CharPhysics.waterPlatform:Destroy() end); CharPhysics.waterPlatform = nil end
            for part, origCollide in pairs(CharPhysics.waterPartsBackup) do
                pcall(function() if part and part.Parent then part.CanCollide = origCollide end end)
                CharPhysics.waterPartsBackup[part] = nil
            end
        end
    end

    function CharPhysics.stepWalkOnWater()
        if not (Config.Active and Config.WalkOnWater) then return end
        local char = Player.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if not (root and hum) then return end
        local now = M.clock()
        if now - CharPhysics.lastVoxelCheck < 0.06 then return end
        CharPhysics.lastVoxelCheck = now
        local terrain = workspace:FindFirstChildOfClass("Terrain")
        if not terrain then return end
        local hipOffset = (hum.HipHeight > 0 and hum.HipHeight or 2.0) + (root.Size.Y * 0.5)
        local feetY = root.Position.Y - hipOffset
        local samplePos = Vector3.new(root.Position.X, feetY - 1.5, root.Position.Z)
        local ok, materials = pcall(function()
            local minV = Vector3.new(M.floor((samplePos.X - 4) / 4) * 4, M.floor((samplePos.Y - 4) / 4) * 4, M.floor((samplePos.Z - 4) / 4) * 4)
            return terrain:ReadVoxels(Region3.new(minV, minV + Vector3.new(8, 12, 8)), 4)
        end)
        local foundWaterY = nil
        if ok and materials then
            local sz = materials.Size
            local baseY = M.floor((samplePos.Y - 4) / 4) * 4
            for x = 1, sz.X do for y = sz.Y, 1, -1 do for z = 1, sz.Z do
                if materials[x][y][z] == Enum.Material.Water then
                    local topY = baseY + (y * 4)
                    if not foundWaterY or topY > foundWaterY then foundWaterY = topY end
                end
            end end end
        end
        if foundWaterY then
            local plat = CharPhysics.waterPlatform
            if not (plat and plat.Parent) then
                plat = Instance.new("Part"); plat.Name = Core.randomGuidName()
                plat.Size = Vector3.new(18, 1, 18); plat.Anchored = true; plat.CanCollide = true; plat.Transparency = 1
                plat.Parent = workspace; CharPhysics.waterPlatform = plat
            end
            plat.CFrame = CFrame.new(root.Position.X, foundWaterY - 0.5, root.Position.Z)
            if feetY < foundWaterY - 0.3 then
                root.CFrame = CFrame.new(root.Position.X, foundWaterY + hipOffset + 0.15, root.Position.Z) * (root.CFrame - root.Position)
            end
        elseif CharPhysics.waterPlatform then
            CharPhysics.waterPlatform.CFrame = CFrame.new(0, -99999, 0)
        end
    end

    CharPhysics.cachedTargetSpd = 100

    function CharPhysics.getTargetWalkSpeed()
        local raw = tonumber(Config.WalkSpeedValue)
        local spd
        if raw == nil or raw ~= raw then
            spd = 100
        elseif raw == M.huge or raw >= 10000 then
            spd = 2500
        else
            spd = M.max(0, raw)
        end
        CharPhysics.cachedTargetSpd = spd
        return spd
    end

    function CharPhysics.clearWalkSpeedWatchers()
        for i = #CharPhysics.walkSpeedConns, 1, -1 do
            pcall(function() CharPhysics.walkSpeedConns[i]:Disconnect() end)
            CharPhysics.walkSpeedConns[i] = nil
        end
        CharPhysics.trackedHum = nil
    end

    function CharPhysics.applyWalkSpeed()
        local myEntry = PlayerCache and PlayerCache[Player]
        local char = Player.Character
        local hum = (myEntry and myEntry.hum) or (char and char:FindFirstChildOfClass("Humanoid"))
        if not hum then return end
        if not (Config.Active and Config.WalkSpeedEnabled) then
            CharPhysics.clearWalkSpeedWatchers()
            pcall(function() hum.WalkSpeed = OriginalState.WalkSpeed or 16 end)
            return
        end
        local targetSpd = CharPhysics.getTargetWalkSpeed()
        if CharPhysics.trackedHum ~= hum then
            CharPhysics.clearWalkSpeedWatchers()
            CharPhysics.trackedHum = hum
            local function enforceNow()
                if Config.Active and Config.WalkSpeedEnabled and hum and hum.Parent then
                    local spd = CharPhysics.cachedTargetSpd
                    if hum.WalkSpeed ~= spd then
                        hum.WalkSpeed = spd
                    end
                end
            end
            CharPhysics.walkSpeedConns[#CharPhysics.walkSpeedConns + 1] = hum:GetPropertyChangedSignal("WalkSpeed"):Connect(enforceNow)
            CharPhysics.walkSpeedConns[#CharPhysics.walkSpeedConns + 1] = hum.StateChanged:Connect(function()
                enforceNow()
                task.defer(enforceNow)
            end)
            CharPhysics.walkSpeedConns[#CharPhysics.walkSpeedConns + 1] = hum.Jumping:Connect(function()
                enforceNow()
                task.defer(enforceNow)
            end)
        end
        if hum.WalkSpeed ~= targetSpd then
            hum.WalkSpeed = targetSpd
        end
    end

    function CharPhysics.stepWalkSpeed()
        if not (Config.Active and Config.WalkSpeedEnabled) then return end
        local hum = CharPhysics.trackedHum
        if hum and hum.Parent then
            local spd = CharPhysics.cachedTargetSpd
            if hum.WalkSpeed ~= spd then
                hum.WalkSpeed = spd
            end
            return
        end
        CharPhysics.applyWalkSpeed()
    end
end

----------------------------------------------------------------
-- Performance Telemetry & Optimizer Engine (from Perf Stats)
----------------------------------------------------------------
local Telemetry = {
    liveRawFPS = 60, smoothFPS = 60, livePing = 0, smoothPing = 0, baselinePing = 65,
    liveFrameMs = 16.6, smoothFrameMs = 16.6,
}

local Perf = {
    aiGcSteppedKb = 0,
    aiSchedulerMode = "Zero-Freeze",
    realCyclesThisSec = 0,
    actualCyclesPerSec = 0,
    lastCycleMeasureTime = M.clock(),
    lastLuaWorkMs = 0,
    activeWorkers = 2,
    frameBudgetSec = 0.0016,
    baselineFPS = 60,
    low1PctFps = 60,
    low01PctFps = 60,
    peakFps = 60,
    minWindowFps = 60,
    min01WindowFps = 60,
    frameStabilityPct = 100,
    heapVelKbps = 0,
    windowResetT = M.clock(),
    frameDropCount = 0,
    pingJitterMs = 0,
    lastRawPing = 0,
    netRecvKbps = 0,
    netSendKbps = 0,
    totalMemMb = 0,
    luaHeapMb = 0,
    frameProtectActive = false,
    potatoGen = 0,
}

do
    local fogConn, potatoConn, pingBoostConn, aiPerfConn = nil, nil, nil, nil
    local potatoBackup = {}
    local potatoVault = nil
    local lastAppliedFFlagCap = nil
    local blackRenderGui = nil

    local function ensurePotatoVault()
        if potatoVault and potatoVault.Parent then
            return potatoVault
        end
        local vault = Instance.new("Folder")
        vault.Name = Core.randomGuidName()
        vault.Parent = Core.StealthRoot
        potatoVault = vault
        return vault
    end

    function Perf.setDisable3DRender(on)
        local wantOff = (on == true) and Config.Active
        if wantOff then
            if not (blackRenderGui and blackRenderGui.Parent) then
                blackRenderGui = UILib.new("ScreenGui", {
                    ResetOnSpawn = false,
                    DisplayOrder = Core.getDisplayOrder(2, 40),
                    IgnoreGuiInset = true,
                    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
                })
                Core.protectGui(blackRenderGui)
                UILib.new("Frame", {
                    Size = UDim2.new(1, 0, 1, 0),
                    Position = UDim2.new(0, 0, 0, 0),
                    BackgroundColor3 = Color3.fromRGB(0, 0, 0),
                    BackgroundTransparency = 0,
                    BorderSizePixel = 0,
                    Active = false,
                    ZIndex = 1,
                }, blackRenderGui)
            else
                blackRenderGui.Enabled = true
            end
        else
            if blackRenderGui then
                pcall(function() blackRenderGui:Destroy() end)
                blackRenderGui = nil
            end
        end
        pcall(function()
            if RunService.Set3dRenderingEnabled then
                RunService:Set3dRenderingEnabled(not wantOff)
            end
        end)
    end

    function Perf.setScriptZeroLag(on)
        Perf.aiSchedulerMode = Config.AIPerfMode and Perf.aiSchedulerMode or (on and "Zero-Freeze" or "Standard")
        pcall(function()
            if on then
                workspace.InterpolationThrottling = Enum.InterpolationThrottlingMode.Enabled
            elseif not Config.AIPerfMode and OriginalState.InterpolationThrottling ~= nil then
                workspace.InterpolationThrottling = OriginalState.InterpolationThrottling
            end
        end)
    end

    function Perf.purgeMemory()
        local beforeKb = collectgarbage("count")
        task.spawn(function()
            for _ = 1, 8 do
                pcall(collectgarbage, "step", 64)
                task.wait(0.015)
            end
            local afterKb = collectgarbage("count")
            local freed = M.max(0, M.floor(beforeKb - afterKb))
            Perf.aiGcSteppedKb += freed
            Perf.luaHeapMb = afterKb / 1024
        end)
    end

    function Perf.resetBaseline()
        Perf.baselineFPS = M.max(15, Telemetry.liveRawFPS)
        Perf.low1PctFps = Telemetry.liveRawFPS
        Perf.low01PctFps = Telemetry.liveRawFPS
        Perf.peakFps = Telemetry.liveRawFPS
        Perf.minWindowFps = Telemetry.liveRawFPS
        Perf.min01WindowFps = Telemetry.liveRawFPS
        Perf.frameStabilityPct = 100
        Perf.heapVelKbps = 0
        Perf.windowResetT = M.clock()
        Perf.frameDropCount = 0
        Perf.pingJitterMs = 0
        Perf.aiGcSteppedKb = 0
        if Telemetry.livePing > 0 then
            Telemetry.baselinePing = Telemetry.livePing
        end
    end

    function Perf.applyFPSCap(val, isRestore)
        local cap = tonumber(val)
        if cap == nil then cap = 120 end
        local restoreMode = (isRestore == true)
        local unlockMode = (cap <= 0)
        local execCap = unlockMode and (restoreMode and 0 or 999) or M.clamp(M.floor(cap), 1, 1000)

        if restoreMode then
            lastAppliedFFlagCap = nil
            if setfflag then
                for flagName, rec in pairs(OriginalState.ModifiedFFlags) do
                    if rec.known and rec.orig ~= nil and rec.orig ~= "" then
                        pcall(setfflag, flagName, rec.orig)
                    elseif flagName:sub(1, 5) == "FFlag" then
                        pcall(setfflag, flagName, "True")
                    elseif flagName:find("TargetFps") then
                        pcall(setfflag, flagName, tostring(execCap))
                    end
                end
            end
            if setfpscap then pcall(setfpscap, execCap) end
            if set_fps_cap then pcall(set_fps_cap, execCap) end
            if setfps then pcall(setfps, execCap) end
            if unlockfps and unlockMode then pcall(unlockfps) end
            pcall(function()
                local ugs = UserSettings():GetService("UserGameSettings")
                pcall(function() ugs.FramerateCap = execCap end)
                pcall(function() ugs.VSync = OriginalState.VSync end)
            end)
            return
        end

        local fflagTarget = tostring(execCap)
        if setfflag and lastAppliedFFlagCap ~= fflagTarget then
            lastAppliedFFlagCap = fflagTarget
            OriginalState.saveFFlag("FFlagTaskSchedulerLimitTargetFpsTo2402")
            OriginalState.saveFFlag("TaskSchedulerTargetFps")
            OriginalState.saveFFlag("DFIntTaskSchedulerTargetFps")
            pcall(setfflag, "FFlagTaskSchedulerLimitTargetFpsTo2402", "False")
            pcall(setfflag, "TaskSchedulerTargetFps", fflagTarget)
            pcall(setfflag, "DFIntTaskSchedulerTargetFps", fflagTarget)
        end
        if setfpscap then pcall(setfpscap, execCap) end
        if set_fps_cap then pcall(set_fps_cap, execCap) end
        if setfps then pcall(setfps, execCap) end
        if unlockfps and unlockMode then pcall(unlockfps) end
        pcall(function()
            local ugs = UserSettings():GetService("UserGameSettings")
            pcall(function() ugs.FramerateCap = execCap end)
            if unlockMode or execCap > 60 then pcall(function() ugs.VSync = false end) end
        end)
    end

    function Perf.setRemoveFog(on)
        if fogConn then fogConn:Disconnect(); fogConn = nil end
        if on then
            pcall(function()
                Lighting.FogStart = 9e9; Lighting.FogEnd = 9e9
                for _, ch in ipairs(Lighting:GetChildren()) do
                    if ch:IsA("Atmosphere") then
                        if not OriginalState.Atmospheres[ch] then
                            OriginalState.Atmospheres[ch] = {Density = ch.Density, Haze = ch.Haze, Offset = ch.Offset, Glare = ch.Glare}
                        end
                        ch.Density = 0; ch.Haze = 0
                    end
                end
            end)
            fogConn = Lighting.Changed:Connect(function(prop)
                if Config.RemoveFog and (prop == "FogEnd" or prop == "FogStart") then
                    pcall(function() Lighting.FogStart = 9e9; Lighting.FogEnd = 9e9 end)
                end
            end)
        elseif not Config.FPSBoost then
            pcall(function()
                Lighting.FogStart = OriginalState.FogStart; Lighting.FogEnd = OriginalState.FogEnd
                for atmo, d in pairs(OriginalState.Atmospheres) do
                    if atmo and atmo.Parent then atmo.Density = d.Density; atmo.Haze = d.Haze; atmo.Offset = d.Offset; atmo.Glare = d.Glare end
                end
            end)
        end
    end

    local function isCharacterDescendant(inst)
        local model = inst:FindFirstAncestorOfClass("Model")
        if model and model:FindFirstChildOfClass("Humanoid") then
            return true
        end
        return false
    end

    local function makePotato(inst)
        if not (inst and inst.Parent) then return end
        if inst:IsA("SurfaceAppearance") then
            if isCharacterDescendant(inst) then return end
            if not potatoBackup[inst] then
                potatoBackup[inst] = {kind = "parent", parent = inst.Parent}
            end
            inst.Parent = ensurePotatoVault()
            return
        end

        if inst:IsA("BasePart") then
            if isCharacterDescendant(inst) then return end
            if not potatoBackup[inst] then
                local rec = {
                    kind = "part",
                    m = inst.Material,
                    r = inst.Reflectance,
                    s = inst.CastShadow,
                }
                pcall(function() rec.mv = inst.MaterialVariant end)
                if inst:IsA("MeshPart") then
                    rec.texId = inst.TextureID
                end
                potatoBackup[inst] = rec
            end
            if inst.Material ~= Enum.Material.SmoothPlastic then inst.Material = Enum.Material.SmoothPlastic end
            pcall(function() if inst.MaterialVariant ~= "" then inst.MaterialVariant = "" end end)
            if inst.Reflectance ~= 0 then inst.Reflectance = 0 end
            if inst.CastShadow then inst.CastShadow = false end
            if inst:IsA("MeshPart") and inst.TextureID ~= "" then
                inst.TextureID = ""
            end
            return
        end

        if inst:IsA("SpecialMesh") then
            if isCharacterDescendant(inst) then return end
            if not potatoBackup[inst] then
                potatoBackup[inst] = {kind = "smesh", texId = inst.TextureId}
            end
            if inst.TextureId ~= "" then inst.TextureId = "" end
            return
        end

        if inst:IsA("Decal") or inst:IsA("Texture") then
            if isCharacterDescendant(inst) then return end
            if not potatoBackup[inst] then
                potatoBackup[inst] = {kind = "tex", t = inst.Transparency}
            end
            if inst.Transparency ~= 1 then inst.Transparency = 1 end
            return
        end

        if inst:IsA("ParticleEmitter") or inst:IsA("Trail") or inst:IsA("Smoke") or inst:IsA("Fire")
            or inst:IsA("Sparkles") or inst:IsA("Beam") or inst:IsA("PostEffect")
            or inst:IsA("PointLight") or inst:IsA("SpotLight") or inst:IsA("SurfaceLight")
            or inst:IsA("Clouds") then
            if isCharacterDescendant(inst) then return end
            if not potatoBackup[inst] then
                potatoBackup[inst] = {kind = "enabled", e = inst.Enabled}
            end
            if inst.Enabled then inst.Enabled = false end
        end
    end

    function Perf.setFPSBoost(on)
        Perf.potatoGen += 1
        local myPGen = Perf.potatoGen
        if on then
            OriginalState.captureOnce()
            pcall(function()
                Lighting.GlobalShadows = false; Lighting.FogStart = 9e9; Lighting.FogEnd = 9e9
                Lighting.EnvironmentDiffuseScale = 0; Lighting.EnvironmentSpecularScale = 0
                for _, ch in ipairs(Lighting:GetChildren()) do
                    if ch:IsA("Atmosphere") then
                        if not OriginalState.Atmospheres[ch] then
                            OriginalState.Atmospheres[ch] = {Density = ch.Density, Haze = ch.Haze, Offset = ch.Offset, Glare = ch.Glare}
                        end
                        ch.Density = 0; ch.Haze = 0
                    end
                end
                local terrain = workspace:FindFirstChildOfClass("Terrain")
                if terrain then
                    terrain.WaterWaveSize = 0; terrain.WaterWaveSpeed = 0; terrain.WaterReflectance = 0; terrain.WaterTransparency = 0
                    pcall(function() terrain.Decoration = false end)
                end
            end)
            if potatoConn then potatoConn:Disconnect() end
            potatoConn = workspace.DescendantAdded:Connect(function(i)
                if Config.FPSBoost then
                    pcall(makePotato, i)
                end
            end)
            task.spawn(function()
                local sliceT0 = M.clock()
                local desc = workspace:GetDescendants()
                for idx = 1, #desc do
                    if not Config.FPSBoost or myPGen ~= Perf.potatoGen then return end
                    pcall(makePotato, desc[idx])
                    if (idx % 24 == 0) and (M.clock() - sliceT0 >= 0.0014) then
                        task.wait()
                        sliceT0 = M.clock()
                    end
                end
                for _, i in ipairs(Lighting:GetDescendants()) do
                    if not Config.FPSBoost or myPGen ~= Perf.potatoGen then return end
                    pcall(makePotato, i)
                end
                local cam = workspace.CurrentCamera
                if cam then
                    for _, i in ipairs(cam:GetDescendants()) do
                        if not Config.FPSBoost or myPGen ~= Perf.potatoGen then return end
                        pcall(makePotato, i)
                    end
                end
            end)
        else
            if potatoConn then potatoConn:Disconnect(); potatoConn = nil end
            pcall(function()
                Lighting.GlobalShadows = OriginalState.GlobalShadows; Lighting.Brightness = OriginalState.Brightness
                Lighting.OutdoorAmbient = OriginalState.OutdoorAmbient; Lighting.Ambient = OriginalState.Ambient
                Lighting.EnvironmentDiffuseScale = OriginalState.EnvironmentDiffuseScale
                Lighting.EnvironmentSpecularScale = OriginalState.EnvironmentSpecularScale
                if not Config.RemoveFog then
                    Lighting.FogStart = OriginalState.FogStart; Lighting.FogEnd = OriginalState.FogEnd
                    for atmo, d in pairs(OriginalState.Atmospheres) do
                        if atmo and atmo.Parent then atmo.Density = d.Density; atmo.Haze = d.Haze; atmo.Offset = d.Offset; atmo.Glare = d.Glare end
                    end
                end
                local terrain = workspace:FindFirstChildOfClass("Terrain")
                if terrain then
                    terrain.WaterWaveSize = OriginalState.WaterWaveSize; terrain.WaterWaveSpeed = OriginalState.WaterWaveSpeed
                    terrain.WaterReflectance = OriginalState.WaterReflectance; terrain.WaterTransparency = OriginalState.WaterTransparency
                    pcall(function() terrain.Decoration = OriginalState.Decoration end)
                end
            end)
            task.spawn(function()
                local sliceT0, n = M.clock(), 0
                for inst, orig in pairs(potatoBackup) do
                    if myPGen ~= Perf.potatoGen then return end
                    pcall(function()
                        if inst then
                            if orig.kind == "parent" then
                                if orig.parent and orig.parent.Parent then
                                    inst.Parent = orig.parent
                                end
                            elseif inst.Parent then
                                if orig.kind == "part" or orig.m ~= nil then
                                    inst.Material = orig.m
                                    pcall(function() if orig.mv ~= nil then inst.MaterialVariant = orig.mv end end)
                                    inst.Reflectance = orig.r
                                    inst.CastShadow = orig.s
                                    if orig.texId ~= nil and inst:IsA("MeshPart") then
                                        inst.TextureID = orig.texId
                                    end
                                elseif orig.kind == "smesh" then
                                    if inst:IsA("SpecialMesh") and orig.texId ~= nil then
                                        inst.TextureId = orig.texId
                                    end
                                elseif orig.kind == "tex" or orig.t ~= nil then
                                    inst.Transparency = orig.t
                                elseif orig.kind == "enabled" or orig.e ~= nil then
                                    inst.Enabled = orig.e
                                end
                            end
                        end
                    end)
                    potatoBackup[inst] = nil
                    n += 1
                    if (n % 24 == 0) and (M.clock() - sliceT0 >= 0.0014) then
                        task.wait()
                        sliceT0 = M.clock()
                    end
                end
            end)
        end
    end

    function Perf.setPingBoost(on)
        if pingBoostConn then pingBoostConn:Disconnect(); pingBoostConn = nil end
        if on then
            pcall(function()
                settings().Network.IncomingReplicationLag = 0
                settings().Physics.AllowSleep = false
                local root = Player.Character and Player.Character:FindFirstChild("HumanoidRootPart")
                if root then Player.ReplicationFocus = root end
            end)
            local lastPingTick = M.clock()
            pingBoostConn = RunService.Heartbeat:Connect(function()
                if not Config.Active or not Config.PingBoost then return end
                local now = M.clock()
                if now - lastPingTick < 0.25 then return end
                lastPingTick = now
                pcall(function()
                    local root = Player.Character and Player.Character:FindFirstChild("HumanoidRootPart")
                    if root then Player.ReplicationFocus = root end
                    settings().Network.IncomingReplicationLag = 0
                end)
            end)
        else
            pcall(function()
                if not Config.AIPerfMode then
                    Player.ReplicationFocus = nil
                    settings().Network.IncomingReplicationLag = OriginalState.IncomingReplicationLag
                end
                settings().Physics.AllowSleep = Config.AIPerfMode and true or OriginalState.AllowSleep
            end)
        end
    end

    function Perf.setAIPerfMode(on)
        if aiPerfConn then aiPerfConn:Disconnect(); aiPerfConn = nil end
        if on then
            Perf.aiSchedulerMode = "LOCKED-MAX"
            Perf.applyCycleSettings()
            pcall(function()
                settings().Physics.AllowSleep = true
                settings().Network.IncomingReplicationLag = 0
                pcall(function() settings().Physics.PhysicsEnvironmentalThrottle = Enum.EnviromentalPhysicsThrottle.DefaultAuto end)
                pcall(function() workspace.InterpolationThrottling = Enum.InterpolationThrottlingMode.Enabled end)
                local root = Player.Character and Player.Character:FindFirstChild("HumanoidRootPart")
                if root then Player.ReplicationFocus = root end
                collectgarbage("setpause", 130)
                collectgarbage("setstepmul", 130)
            end)
            local lastHeapKb = collectgarbage("count")
            local lastAudit = M.clock()
            local lastFocusRoot = nil
            local recoveryHold = 0
            aiPerfConn = RunService.Heartbeat:Connect(function(dt)
                if not Config.Active or not Config.AIPerfMode then return end
                local now = M.clock()
                local elapsed = now - lastAudit
                if elapsed < 0.35 then return end
                lastAudit = now

                local curHeapKb = collectgarbage("count")
                local heapDelta = curHeapKb - lastHeapKb
                Perf.heapVelKbps = M.floor((heapDelta / M.max(0.05, elapsed)) + 0.5)
                lastHeapKb = curHeapKb
                Perf.luaHeapMb = curHeapKb / 1024

                if dt > 0.022 or Telemetry.liveFrameMs > 22 then
                    Perf.frameProtectActive = true
                    Perf.aiSchedulerMode = "FRAME-GUARD"
                    recoveryHold = 2
                    pcall(collectgarbage, "setpause", 240)
                elseif recoveryHold > 0 then
                    recoveryHold -= 1
                    Perf.frameProtectActive = true
                    Perf.aiSchedulerMode = "RECOVERY"
                elseif heapDelta > 280 and dt < 0.0145 then
                    Perf.frameProtectActive = false
                    local stepUnits = M.clamp(M.floor(heapDelta * 0.10), 6, 24)
                    if pcall(collectgarbage, "step", stepUnits) then
                        Perf.aiGcSteppedKb += stepUnits
                    end
                    pcall(collectgarbage, "setpause", 135)
                    Perf.aiSchedulerMode = "MICRO-GC"
                elseif Perf.pingJitterMs > 28 and not Config.PingBoost then
                    Perf.frameProtectActive = false
                    pcall(function() settings().Network.IncomingReplicationLag = 0 end)
                    Perf.aiSchedulerMode = "NET-FOCUS"
                else
                    Perf.frameProtectActive = false
                    pcall(collectgarbage, "setpause", 145)
                    Perf.aiSchedulerMode = "LOCKED-MAX"
                end

                local root = Player.Character and Player.Character:FindFirstChild("HumanoidRootPart")
                if root and root ~= lastFocusRoot then
                    lastFocusRoot = root
                    pcall(function() Player.ReplicationFocus = root end)
                end
            end)
        else
            Perf.frameProtectActive = false
            Perf.heapVelKbps = 0
            Perf.aiSchedulerMode = Config.ScriptZeroLag and "Zero-Freeze" or "Standard"
            pcall(function()
                if not Config.PingBoost then
                    Player.ReplicationFocus = nil
                    settings().Network.IncomingReplicationLag = OriginalState.IncomingReplicationLag
                end
                settings().Physics.AllowSleep = Config.PingBoost and false or OriginalState.AllowSleep
                collectgarbage("setpause", 200)
                collectgarbage("setstepmul", 200)
            end)
            Perf.applyCycleSettings()
        end
    end

    function Perf.applyCycleSettings()
        local jump = M.clamp(M.floor(tonumber(Config.CycleJump) or 1), 1, 100)
        local cRate = M.clamp(M.floor(tonumber(Config.CycleRate) or 100), 50, 1000)
        local rateRatio = cRate / 100
        Perf.frameBudgetSec = M.clamp(0.0016 * rateRatio, 0.0007, 0.0085)
        Perf.activeWorkers = M.clamp(M.floor(rateRatio * 1.5 + 0.5), 1, 12)
        if jump > 1 or Config.AIPerfMode then
            local baseCap = tonumber(Config.FPSCap)
            local targetCap = (Config.AIPerfMode or (baseCap ~= nil and baseCap <= 0)) and 999 or M.min(999, 60 * jump)
            local fflagTarget = tostring(targetCap)
            if setfflag and lastAppliedFFlagCap ~= fflagTarget then
                lastAppliedFFlagCap = fflagTarget
                OriginalState.saveFFlag("FFlagTaskSchedulerLimitTargetFpsTo2402")
                OriginalState.saveFFlag("TaskSchedulerTargetFps")
                OriginalState.saveFFlag("DFIntTaskSchedulerTargetFps")
                pcall(setfflag, "FFlagTaskSchedulerLimitTargetFpsTo2402", "False")
                pcall(setfflag, "TaskSchedulerTargetFps", fflagTarget)
                pcall(setfflag, "DFIntTaskSchedulerTargetFps", fflagTarget)
            end
            if setfpscap then pcall(setfpscap, targetCap) end
            if set_fps_cap then pcall(set_fps_cap, targetCap) end
            if setfps then pcall(setfps, targetCap) end
            if unlockfps and targetCap >= 240 then pcall(unlockfps) end
            pcall(function()
                local ugs = UserSettings():GetService("UserGameSettings")
                pcall(function() ugs.FramerateCap = targetCap end)
                pcall(function() ugs.VSync = false end)
                if not Config.PingBoost then pcall(function() settings().Physics.AllowSleep = true end) end
                pcall(function() workspace.InterpolationThrottling = Enum.InterpolationThrottlingMode.Enabled end)
            end)
        else
            Perf.applyFPSCap(Config.FPSCap, false)
        end
    end
end

local function startPerfAndCharLoops()
    local myGen = Runtime.Gen
    local pingStatItem = nil
    pcall(function() pingStatItem = Stats.Network.ServerStatsItem["Data Ping"] end)

    local function sampleLivePerfTelemetry()
        if pingStatItem then
            local okP, rawP = pcall(pingStatItem.GetValue, pingStatItem)
            if okP and type(rawP) == "number" then
                if Perf.lastRawPing > 0 then
                    local diff = M.abs(rawP - Perf.lastRawPing)
                    Perf.pingJitterMs = M.floor(Perf.pingJitterMs * 0.6 + diff * 0.4 + 0.5)
                end
                Perf.lastRawPing = rawP
                Telemetry.smoothPing += (rawP - Telemetry.smoothPing) * 0.35
                Telemetry.livePing = M.max(0, M.floor(Telemetry.smoothPing + 0.5))
                Telemetry.baselinePing += (Telemetry.livePing - Telemetry.baselinePing) * 0.15
            end
        end
        local okR, recv = pcall(function() return Stats.DataReceiveKbps end)
        if okR and type(recv) == "number" then Perf.netRecvKbps = recv end
        local okS, sent = pcall(function() return Stats.DataSendKbps end)
        if okS and type(sent) == "number" then Perf.netSendKbps = sent end
        local okM, mem = pcall(Stats.GetTotalMemoryUsageMb, Stats)
        if okM and type(mem) == "number" then Perf.totalMemMb = M.floor(mem + 0.5) end
        Perf.luaHeapMb = collectgarbage("count") / 1024
    end

    task.spawn(function()
        while myGen == Runtime.Gen and Config.Active do
            local UI = Runtime.UI
            local hudVisible = UI and UI.Main and UI.Main.Visible and not Config.Minimized and Runtime.activeTabName == "Performance"
            if hudVisible or Config.AIPerfMode then
                sampleLivePerfTelemetry()
                task.wait(0.65)
            else
                task.wait(1.0)
            end
        end
    end)

    local lastHudRefresh, lastFpsEnforce = 0, 0
    Core.trackCombat(RunService.RenderStepped:Connect(function(renderDt)
        if myGen ~= Runtime.Gen or not Config.Active then return end
        local workT0 = M.clock()
        local now = workT0
        Perf.realCyclesThisSec += 1

        local jumpActive = (tonumber(Config.CycleJump) or 1) > 1 or Config.AIPerfMode
        if jumpActive and type(getfpscap) == "function" and (now - lastFpsEnforce >= 10.0) then
            lastFpsEnforce = now
            local okCap, curCap = pcall(getfpscap)
            if okCap and type(curCap) == "number" and curCap > 0 and curCap < 120 then
                task.spawn(Perf.applyCycleSettings)
            end
        end

        if Config.FlyEnabled or CharPhysics.bodyVel then CharPhysics.stepFly() end
        if Config.WalkSpeedEnabled then CharPhysics.stepWalkSpeed() end

        if renderDt > 0 and renderDt < 0.5 then
            local instFPS, instMs = 1 / renderDt, renderDt * 1000
            local alpha = M.clamp(renderDt * 8, 0.06, 0.35)
            Telemetry.smoothFPS += (instFPS - Telemetry.smoothFPS) * alpha
            Telemetry.smoothFrameMs += (instMs - Telemetry.smoothFrameMs) * alpha
            Telemetry.liveRawFPS = M.max(1, M.floor(Telemetry.smoothFPS + 0.5))
            Telemetry.liveFrameMs = Telemetry.smoothFrameMs
            if instFPS < Perf.minWindowFps then Perf.minWindowFps = M.max(1, M.floor(instFPS + 0.5)) end
            if instFPS < Perf.min01WindowFps then Perf.min01WindowFps = M.max(1, M.floor(instFPS + 0.5)) end
            if Telemetry.liveRawFPS > Perf.peakFps then Perf.peakFps = Telemetry.liveRawFPS end
            if instMs > 38 then Perf.frameDropCount += 1 end
            if (now - Perf.windowResetT) >= 3.0 then
                Perf.low1PctFps = M.floor(Perf.low1PctFps * 0.4 + Perf.minWindowFps * 0.6 + 0.5)
                Perf.low01PctFps = M.floor(Perf.low01PctFps * 0.5 + Perf.min01WindowFps * 0.5 + 0.5)
                Perf.frameStabilityPct = M.clamp(M.floor((Perf.low1PctFps / M.max(1, Telemetry.liveRawFPS)) * 100 + 0.5), 1, 100)
                Perf.minWindowFps = Telemetry.liveRawFPS
                Perf.min01WindowFps = Telemetry.liveRawFPS
                Perf.windowResetT = now
            end
            if not jumpActive then
                Perf.baselineFPS += (Telemetry.liveRawFPS - Perf.baselineFPS) * 0.05
            end
        end

        if now - Perf.lastCycleMeasureTime >= 1.0 then
            local el = now - Perf.lastCycleMeasureTime
            Perf.actualCyclesPerSec = M.floor((Perf.realCyclesThisSec / el) + 0.5)
            Perf.realCyclesThisSec = 0; Perf.lastCycleMeasureTime = now
        end

        local UI = Runtime.UI
        local hudInterval = (Config.ScriptZeroLag or jumpActive) and 0.36 or 0.28
        if UI.Main and UI.Main.Visible and not Config.Minimized and Runtime.activeTabName == "Performance" and (now - lastHudRefresh >= hudInterval) then
            lastHudRefresh = now
            local activeJump = M.clamp(M.floor(tonumber(Config.CycleJump) or 1), 1, 100)
            local capVal = tonumber(Config.FPSCap) or 120
            local cRate = M.clamp(M.floor(tonumber(Config.CycleRate) or 100), 50, 1000)
            local fpsJumpDelta = M.max(0, M.floor((Telemetry.liveRawFPS - Perf.baselineFPS) + 0.5))
            local capStr = (capVal <= 0 or activeJump > 1 or Config.AIPerfMode) and "UNCAP" or tostring(capVal)
            local aiState = Config.AIPerfMode and Perf.aiSchedulerMode or (Config.ScriptZeroLag and "Zero-Freeze" or "OFF")

            if UI.miscFpsLine then
                UI.miscFpsLine.Text = M.fmtStr("FPS: %d (1%%: %d · 0.1%%: %d · Peak: %d) | Stab: %d%% | +%d",
                    Telemetry.liveRawFPS, Perf.low1PctFps, Perf.low01PctFps, Perf.peakFps, Perf.frameStabilityPct, fpsJumpDelta)
                UI.miscFpsLine.TextColor3 = (Telemetry.liveRawFPS >= 50) and Theme.Green or ((Telemetry.liveRawFPS >= 30) and Theme.Yellow or Theme.Red)
            end
            if UI.miscPingLine then
                UI.miscPingLine.Text = M.fmtStr("Ping: %d ms (±%d ms)%s | Frame: %.1f ms | Drops: %d",
                    Telemetry.livePing, Perf.pingJitterMs, Config.PingBoost and " [BOOST]" or "", Telemetry.liveFrameMs, Perf.frameDropCount)
            end
            if UI.miscNetLine then
                local netState = (Telemetry.livePing > 180) and "HIGH PING" or ((Perf.pingJitterMs > 35) and "JITTER" or "OPTIMAL")
                UI.miscNetLine.Text = M.fmtStr("Net I/O: ↓ %.1f KB/s · ↑ %.1f KB/s | %s (%s/s)",
                    Perf.netRecvKbps, Perf.netSendKbps, netState, Core.fmtCompact(Perf.actualCyclesPerSec))
                UI.miscNetLine.TextColor3 = (netState == "OPTIMAL") and Theme.CyberCyan or Theme.Yellow
            end
            if UI.miscMemLine then
                UI.miscMemLine.Text = M.fmtStr("Mem: %d MB | Heap: %.2f MB (%+d KB/s) | GC: +%s KB",
                    Perf.totalMemMb, Perf.luaHeapMb, Perf.heapVelKbps, Core.fmtCompact(Perf.aiGcSteppedKb))
            end
            if UI.miscHwLine then
                UI.miscHwLine.Text = M.fmtStr("Slice: %.2f/%.1fms | Rate: %d%% (%dW) | Cap: %s | AI: %s",
                    Perf.lastLuaWorkMs, Perf.frameBudgetSec * 1000, cRate, Perf.activeWorkers, capStr, aiState)
            end
        end
        Perf.lastLuaWorkMs = (M.clock() - workT0) * 1000
    end))

    local visAcc, hideSweepAcc = 0, 0
    Core.trackCombat(RunService.Stepped:Connect(function()
        if myGen ~= Runtime.Gen or not Config.Active then return end
        if Config.WalkSpeedEnabled then CharPhysics.stepWalkSpeed() end
    end))

    local function onMoveKeyEvent(input)
        if myGen ~= Runtime.Gen or not (Config.Active and Config.WalkSpeedEnabled) then return end
        local kc = input.KeyCode
        if kc == Enum.KeyCode.LeftShift or kc == Enum.KeyCode.RightShift or kc == Enum.KeyCode.LeftControl or kc == Enum.KeyCode.Space then
            CharPhysics.stepWalkSpeed()
            task.defer(CharPhysics.stepWalkSpeed)
        end
    end
    Core.trackCombat(UIS.InputBegan:Connect(onMoveKeyEvent))
    Core.trackCombat(UIS.InputEnded:Connect(onMoveKeyEvent))

    Core.trackCombat(RunService.Heartbeat:Connect(function(dt)
        if myGen ~= Runtime.Gen or not Config.Active then return end
        Perf.realCyclesThisSec += 1
        local activeJump = M.clamp(M.floor(tonumber(Config.CycleJump) or 1), 1, 100)
        if activeJump > 1 then
            Perf.realCyclesThisSec += M.min(activeJump - 1, 20)
        end

        if Config.WalkOnWater then
            CharPhysics.stepWalkOnWater()
        end
        if Config.WalkSpeedEnabled then
            CharPhysics.stepWalkSpeed()
        end

        if Config.KorbloxRight or Config.Headless then
            visAcc += dt
            if visAcc >= 0.55 then
                visAcc = 0
                local ch = Player.Character
                if ch then
                    if Config.KorbloxRight then Visuals.applyKorblox(ch) end
                    if Config.Headless then Visuals.applyHeadless(ch) end
                end
            end
        elseif visAcc ~= 0 then
            visAcc = 0
        end

        if Config.HideNameEnabled then
            hideSweepAcc += dt
            if hideSweepAcc >= 10.0 then
                hideSweepAcc = 0
                task.spawn(Visuals.refreshHideNames)
            end
        elseif hideSweepAcc ~= 0 then
            hideSweepAcc = 0
        end
    end))

    Core.trackCombat(Player.CharacterAdded:Connect(function(newChar)
        CharPhysics.bodyVel = nil
        CharPhysics.bodyGyro = nil
        CharPhysics.trackedHum = nil
        if myGen ~= Runtime.Gen or not Config.Active then return end
        task.defer(function()
            if Config.Active and myGen == Runtime.Gen then
                if Config.WalkSpeedEnabled then CharPhysics.applyWalkSpeed() end
                if Config.KorbloxRight then Visuals.applyKorblox(newChar) end
                if Config.Headless then Visuals.applyHeadless(newChar) end
                if Config.HideNameEnabled then Visuals.refreshHideNames() end
            end
        end)
        if newChar then
            Core.trackCombat(newChar.ChildAdded:Connect(function(child)
                if myGen == Runtime.Gen and Config.Active and Config.WalkSpeedEnabled and child and child:IsA("Humanoid") then
                    task.defer(CharPhysics.applyWalkSpeed)
                end
            end))
        end
    end))
end

local function startCombatAndVisualSystems()
    initPlayerCache()
    startHomingAndVelocityLoops()
    GunMods.initWatchers()
    if GunMods.hasAnyMod() or Config.GunInfAmmo then
        task.defer(GunMods.applyAll)
    end
    if Config.HideNameEnabled then
        task.defer(Visuals.refreshHideNames)
    end
    if not Runtime.FovDraw then
        Runtime.FovDraw = DrawLib.new(tonumber(Env.sneeky_fov_size) or 140, getTarget, true)
    else
        Runtime.FovDraw:set(tonumber(Env.sneeky_fov_size) or 140)
    end
    if Env.sneeky_fov_toggle then
        Runtime.FovDraw:start()
    else
        Runtime.FovDraw:stop()
    end

    ESPModule.start()
    VehicleESPModule.start()
    startPerfAndCharLoops()
    task.spawn(setupWarTycoonBulletHook)
end

local function stopCombatAndVisualSystems()
    playerCacheLoopStarted = false
    GunMods.clearWatchers()
    clearActiveHomingCasts()
    for _, c in ipairs(Runtime.combatConns) do
        pcall(function() c:Disconnect() end)
    end
    Runtime.combatConns = {}
    if Runtime.FovDraw then
        pcall(function() Runtime.FovDraw:terminate() end)
        Runtime.FovDraw = nil
    end
    ESPModule.stop()
    VehicleESPModule.stop()
end

local function resetAllFeaturesToNormal()
    for k, v in pairs(DefaultConfig) do Config[k] = v end
    Perf.frameBudgetSec = 0.0016
    Perf.activeWorkers = 2
    Perf.aiSchedulerMode = "Standard"
    pcall(restoreRocketUpvalueProxies)
    pcall(GunMods.restoreAll)
    pcall(Visuals.restoreHiddenNames)
    pcall(CharPhysics.destroyFly)
    pcall(CharPhysics.setWalkOnWater, false)
    pcall(CharPhysics.applyWalkSpeed)
    pcall(Perf.setDisable3DRender, false)
    pcall(Perf.setFPSBoost, false)
    pcall(Perf.setRemoveFog, false)
    pcall(Perf.setPingBoost, false)
    pcall(Perf.setAIPerfMode, false)
    Perf.frameProtectActive = false
    pcall(Visuals.removeKorblox, Player.Character)
    pcall(function() if Player.Character then Visuals.removeHeadless(Player.Character) end end)

    pcall(function()
        Lighting.GlobalShadows = OriginalState.GlobalShadows; Lighting.FogStart = OriginalState.FogStart
        Lighting.FogEnd = OriginalState.FogEnd; Lighting.Brightness = OriginalState.Brightness
        Lighting.ClockTime = OriginalState.ClockTime; Lighting.OutdoorAmbient = OriginalState.OutdoorAmbient
        Lighting.Ambient = OriginalState.Ambient; Lighting.EnvironmentDiffuseScale = OriginalState.EnvironmentDiffuseScale
        Lighting.EnvironmentSpecularScale = OriginalState.EnvironmentSpecularScale
        for atmo, d in pairs(OriginalState.Atmospheres) do
            if atmo and atmo.Parent then atmo.Density = d.Density; atmo.Haze = d.Haze; atmo.Offset = d.Offset; atmo.Glare = d.Glare end
        end
        settings().Rendering.QualityLevel = OriginalState.QualityLevel
        if OriginalState.EagerBulkExecution ~= nil then
            pcall(function() settings().Rendering.EagerBulkExecution = OriginalState.EagerBulkExecution end)
        end
        local ugs = UserSettings():GetService("UserGameSettings")
        ugs.SavedQualityLevel = OriginalState.SavedQualityLevel
        ugs.FramerateCap = OriginalState.FramerateCap
        pcall(function() ugs.VSync = OriginalState.VSync end)
        settings().Network.IncomingReplicationLag = OriginalState.IncomingReplicationLag
        settings().Physics.AllowSleep = OriginalState.AllowSleep
        if OriginalState.PhysicsEnvironmentalThrottle ~= nil then
            pcall(function() settings().Physics.PhysicsEnvironmentalThrottle = OriginalState.PhysicsEnvironmentalThrottle end)
        end
        if OriginalState.InterpolationThrottling ~= nil then
            pcall(function() workspace.InterpolationThrottling = OriginalState.InterpolationThrottling end)
        end
    end)
    pcall(Perf.applyFPSCap, OriginalState.FramerateCap, true)
end

----------------------------------------------------------------
-- Yui Hub UI (Main, Esp, Visual, Performance, Misc, Settings)
----------------------------------------------------------------
local function buildPlainHubUI(onRefresh, onKill)
    Runtime.UI = {}
    Runtime.Pages = {}
    Runtime.TabButtons = {}
    Runtime.RGBLightningItems = {}

    local UI = Runtime.UI
    local Pages = Runtime.Pages
    local TabButtons = Runtime.TabButtons
    local myGen = Runtime.Gen

    local TabNames = {"Main", "Esp", "Gun Mods", "Visual", "Performance", "Misc", "Settings"}
    local ActiveTabPill, TabBtnHolder = UILib.createMainChrome(UI, myGen, 478, 340, 34, #TabNames)
    local switchTab = UILib.createTabPages(UI, Pages, TabButtons, TabNames, TabBtnHolder, ActiveTabPill)
    switchTab("Main")

    local syncHooks = {}
    local function notifySync(key)
        local list = syncHooks[key]
        if list then
            for _, fn in ipairs(list) do
                pcall(fn)
            end
        end
    end
    local function registerSync(key, fn)
        syncHooks[key] = syncHooks[key] or {}
        table.insert(syncHooks[key], fn)
    end

    local orderCounter = 0
    local function nextOrder()
        orderCounter += 1
        return orderCounter
    end

    local function createStatusLabel(parent, text, color, isHeader, fontSize)
        return UILib.new("TextLabel", {
            Size = UDim2.new(1, -4, 0, 15),
            BackgroundTransparency = 1,
            Text = text,
            TextColor3 = color or Theme.Text,
            Font = isHeader and Enum.Font.GothamBold or Enum.Font.GothamMedium,
            TextSize = fontSize or 10,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Top,
            TextWrapped = true,
            AutomaticSize = Enum.AutomaticSize.Y,
            ClipsDescendants = true,
            LayoutOrder = nextOrder(),
            ZIndex = 4,
        }, parent)
    end

    local function createPerfToggle(parent, pageTag, labelText, key, onToggle, descText)
        local ord = nextOrder()
        local hasDesc = (descText ~= nil and descText ~= "")
        local rowH = hasDesc and 36 or 26
        local row = UILib.new("TextButton", {
            Size = UDim2.new(1, -6, 0, rowH),
            BackgroundColor3 = Theme.Card,
            BorderSizePixel = 0,
            Text = "",
            AutoButtonColor = false,
            LayoutOrder = ord,
            ZIndex = 4,
        }, parent)
        UILib.corner(row, UDim.new(0, 6))
        local rowRgb = UILib.attachRGBLightning(row, 1.35, 0.36, 0.04, ord * 37, pageTag)
        rowRgb.isActive = (Config[key] == true)

        UILib.new("TextLabel", {
            Size = UDim2.new(1, -54, 0, hasDesc and 17 or rowH),
            Position = UDim2.fromOffset(9, hasDesc and 3 or 0),
            BackgroundTransparency = 1,
            Text = labelText,
            TextColor3 = Theme.Text,
            Font = Enum.Font.GothamSemibold,
            TextSize = 9,
            TextXAlignment = Enum.TextXAlignment.Left,
            ZIndex = 5,
        }, row)
        if hasDesc then
            UILib.new("TextLabel", {
                Size = UDim2.new(1, -54, 0, 13),
                Position = UDim2.fromOffset(9, 19),
                BackgroundTransparency = 1,
                Text = descText,
                TextColor3 = Theme.Muted,
                Font = Enum.Font.GothamMedium,
                TextSize = 8,
                TextXAlignment = Enum.TextXAlignment.Left,
                ZIndex = 5,
            }, row)
        end

        local pill = UILib.new("Frame", {
            Size = UDim2.fromOffset(34, 16),
            Position = UDim2.new(1, -41, 0.5, -8),
            BackgroundColor3 = Config[key] and Theme.SwitchOn or Theme.SwitchOff,
            BorderSizePixel = 0,
            ZIndex = 5,
        }, row)
        UILib.corner(pill, UDim.new(1, 0))
        local pillRgb = UILib.attachRGBLightning(pill, 1.15, 0.42, 0.0, ord * 53, pageTag)
        pillRgb.isActive = (Config[key] == true)
        local knob = UILib.new("Frame", {
            Size = UDim2.fromOffset(12, 12),
            Position = Config[key] and UDim2.fromOffset(20, 2) or UDim2.fromOffset(2, 2),
            BackgroundColor3 = Theme.Text,
            BorderSizePixel = 0,
            ZIndex = 6,
        }, pill)
        UILib.corner(knob, UDim.new(1, 0))

        local function set(state)
            Config[key] = state
            rowRgb.isActive = state
            pillRgb.isActive = state
            TweenService:Create(pill, TweenInfo.new(0.18, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                BackgroundColor3 = state and Theme.SwitchOn or Theme.SwitchOff
            }):Play()
            TweenService:Create(knob, TweenInfo.new(0.20, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                Position = state and UDim2.fromOffset(20, 2) or UDim2.fromOffset(2, 2)
            }):Play()
            if onToggle then onToggle(state) end
        end
        row.MouseButton1Click:Connect(function()
            Core.playMeowSFX()
            set(not Config[key])
        end)
    end

    local function createPerfNumberInput(parent, labelText, key, minV, maxV, allowInf, onChange)
        local row = UILib.new("Frame", {
            Size = UDim2.new(1, -6, 0, 26),
            BackgroundColor3 = Theme.Card,
            BorderSizePixel = 0,
            LayoutOrder = nextOrder(),
            ZIndex = 4,
        }, parent)
        UILib.corner(row, UDim.new(0, 6))
        UILib.stroke(row, Theme.Stroke, 1, 0.55)
        UILib.new("TextLabel", {
            Size = UDim2.new(1, -104, 1, 0),
            Position = UDim2.fromOffset(9, 0),
            BackgroundTransparency = 1,
            Text = labelText,
            TextColor3 = Theme.Text,
            Font = Enum.Font.GothamSemibold,
            TextSize = 9,
            TextXAlignment = Enum.TextXAlignment.Left,
            ZIndex = 5,
        }, row)
        local initDisp = (Config[key] == M.huge) and "Inf" or tostring(Config[key])
        local input = UILib.new("TextBox", {
            Size = UDim2.fromOffset(90, 18),
            Position = UDim2.new(1, -96, 0.5, -9),
            BackgroundColor3 = Theme.Bg,
            Text = initDisp,
            TextColor3 = Theme.CyberCyan,
            Font = Enum.Font.GothamBold,
            TextSize = 9,
            ClearTextOnFocus = false,
            ZIndex = 5,
        }, row)
        UILib.corner(input, UDim.new(0, 5))
        local inStroke = UILib.stroke(input, Theme.Stroke, 1)
        input.Focused:Connect(function()
            TweenService:Create(inStroke, TweenInfo.new(0.15), {Color = Theme.CyberCyan}):Play()
        end)
        input.FocusLost:Connect(function()
            TweenService:Create(inStroke, TweenInfo.new(0.15), {Color = Theme.Stroke}):Play()
            Core.playMeowSFX()
            local parsed = Core.parseSmartInput(input.Text)
            if allowInf and parsed.isInf then
                Config[key] = M.huge
                input.Text = "Inf"
            else
                local n = parsed.num
                if minV ~= nil then n = M.max(minV, n) end
                if maxV ~= nil and not allowInf then n = M.min(maxV, n) end
                Config[key] = n
                if n >= 10000000 then
                    input.Text = Core.fmt(n)
                elseif n % 1 == 0 then
                    input.Text = tostring(M.floor(n))
                else
                    input.Text = M.fmtStr("%.2f", n):gsub("0+$", ""):gsub("%.$", "")
                end
            end
            if onChange then task.spawn(onChange, Config[key], parsed) end
        end)
        return input
    end

    local function addStatusCard(parent, order, title, subtitle, accentCol)
        local card = UILib.new("Frame", {
            Size = UDim2.new(1, -6, 0, 42),
            BackgroundColor3 = Theme.Card,
            BorderSizePixel = 0,
            LayoutOrder = order,
            ZIndex = 4,
        }, parent)
        UILib.corner(card, UDim.new(0, 7))
        UILib.stroke(card, accentCol or Theme.Stroke, 1, 0.4)

        local titleLbl = UILib.new("TextLabel", {
            Size = UDim2.new(1, -18, 0, 17),
            Position = UDim2.fromOffset(9, 4),
            BackgroundTransparency = 1,
            Text = title,
            TextColor3 = Theme.Text,
            Font = Enum.Font.GothamBold,
            TextSize = 10,
            TextXAlignment = Enum.TextXAlignment.Left,
            ZIndex = 5,
        }, card)

        local subLbl = UILib.new("TextLabel", {
            Size = UDim2.new(1, -18, 0, 15),
            Position = UDim2.fromOffset(9, 22),
            BackgroundTransparency = 1,
            Text = subtitle,
            TextColor3 = accentCol or Theme.Muted,
            Font = Enum.Font.GothamMedium,
            TextSize = 8,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd,
            ZIndex = 5,
        }, card)

        return card, titleLbl, subLbl
    end

    local function addToggleCard(parent, order, title, subtitle, syncKey, getVal, setVal, pageTag, phaseOffset)
        local card = UILib.new("Frame", {
            Size = UDim2.new(1, -6, 0, 44),
            BackgroundColor3 = Theme.Card,
            BorderSizePixel = 0,
            LayoutOrder = order,
            ZIndex = 4,
        }, parent)
        UILib.corner(card, UDim.new(0, 7))
        local rgbItem = UILib.attachRGBLightning(card, 1.35, 0.55, 0.05, phaseOffset or (order * 45), pageTag)

        UILib.new("TextLabel", {
            Size = UDim2.new(1, -90, 0, 16),
            Position = UDim2.fromOffset(9, 5),
            BackgroundTransparency = 1,
            Text = title,
            TextColor3 = Theme.Text,
            Font = Enum.Font.GothamBold,
            TextSize = 10,
            TextXAlignment = Enum.TextXAlignment.Left,
            ZIndex = 5,
        }, card)

        UILib.new("TextLabel", {
            Size = UDim2.new(1, -90, 0, 16),
            Position = UDim2.fromOffset(9, 23),
            BackgroundTransparency = 1,
            Text = subtitle,
            TextColor3 = Theme.Muted,
            Font = Enum.Font.GothamMedium,
            TextSize = 8,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd,
            ZIndex = 5,
        }, card)

        local pillBtn = UILib.new("TextButton", {
            Size = UDim2.fromOffset(66, 24),
            Position = UDim2.new(1, -74, 0.5, -12),
            BackgroundColor3 = Theme.SwitchOff,
            Text = "OFF",
            TextColor3 = Theme.Text,
            Font = Enum.Font.GothamBold,
            TextSize = 9,
            ZIndex = 6,
        }, card)
        UILib.corner(pillBtn, UDim.new(1, 0))
        UILib.attachPressSpring(pillBtn)

        local function refreshVisual()
            local state = getVal() and true or false
            rgbItem.isActive = state
            pillBtn.Text = state and "ON" or "OFF"
            TweenService:Create(pillBtn, TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                BackgroundColor3 = state and Theme.SwitchOn or Theme.SwitchOff
            }):Play()
        end

        refreshVisual()
        if syncKey then
            registerSync(syncKey, refreshVisual)
        end

        pillBtn.MouseButton1Click:Connect(function()
            Core.playMeowSFX()
            setVal(not getVal())
            if syncKey then
                notifySync(syncKey)
            else
                refreshVisual()
            end
        end)

        return card, refreshVisual
    end

    local function addInputCard(parent, order, title, subtitle, syncKey, getText, placeholder, onApply, pageTag, phaseOffset)
        local card = UILib.new("Frame", {
            Size = UDim2.new(1, -6, 0, 44),
            BackgroundColor3 = Theme.Card,
            BorderSizePixel = 0,
            LayoutOrder = order,
            ZIndex = 4,
        }, parent)
        UILib.corner(card, UDim.new(0, 7))
        local rgbItem = UILib.attachRGBLightning(card, 1.35, 0.45, 0.08, phaseOffset or (order * 45), pageTag)
        rgbItem.isActive = true

        UILib.new("TextLabel", {
            Size = UDim2.new(1, -110, 0, 16),
            Position = UDim2.fromOffset(9, 5),
            BackgroundTransparency = 1,
            Text = title,
            TextColor3 = Theme.Text,
            Font = Enum.Font.GothamBold,
            TextSize = 10,
            TextXAlignment = Enum.TextXAlignment.Left,
            ZIndex = 5,
        }, card)

        UILib.new("TextLabel", {
            Size = UDim2.new(1, -110, 0, 16),
            Position = UDim2.fromOffset(9, 23),
            BackgroundTransparency = 1,
            Text = subtitle,
            TextColor3 = Theme.Muted,
            Font = Enum.Font.GothamMedium,
            TextSize = 8,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd,
            ZIndex = 5,
        }, card)

        local box = UILib.new("TextBox", {
            Size = UDim2.fromOffset(86, 24),
            Position = UDim2.new(1, -94, 0.5, -12),
            BackgroundColor3 = Color3.fromRGB(16, 12, 26),
            Text = getText(),
            PlaceholderText = placeholder or "0 - inf",
            PlaceholderColor3 = Theme.Muted,
            TextColor3 = Theme.CyberCyan,
            Font = Enum.Font.GothamBold,
            TextSize = 10,
            ClearTextOnFocus = false,
            ZIndex = 6,
        }, card)
        UILib.corner(box, UDim.new(0, 6))
        UILib.stroke(box, Theme.CyberCyan, 1, 0.45)

        local function refreshBox()
            box.Text = getText()
        end
        if syncKey then
            registerSync(syncKey, refreshBox)
        end

        box.FocusLost:Connect(function()
            local okApplied = onApply(box.Text)
            if okApplied then
                Core.playMeowSFX()
                if syncKey then
                    notifySync(syncKey)
                else
                    refreshBox()
                end
            else
                refreshBox()
            end
        end)

        return card, box
    end

    -- Main Tab (Silent Aim, FOV Circle & Tracer, FOV Size 0-inf Default 140, Wallcheck, Wallbang)
    local _, _, hookSubLbl = addStatusCard(
        Pages["Main"],
        1,
        "🎯 Universal Combat & Wallbang Suite",
        Runtime.HookStatus,
        Theme.CyberCyan
    )
    task.spawn(function()
        task.wait(0.35)
        if hookSubLbl and hookSubLbl.Parent then
            hookSubLbl.Text = Runtime.HookStatus
        end
    end)

    addToggleCard(
        Pages["Main"],
        2,
        "🎯 Silent Aim (Closest Player in FOV)",
        "100% Moving/Vehicle/Plane/Heli/Ship Headshot • Inf Range",
        "sneeky_silent_aim",
        function() return Env.sneeky_silent_aim end,
        function(v) Env.sneeky_silent_aim = v end,
        "Main",
        25
    )

    addToggleCard(
        Pages["Main"],
        3,
        "⭕ FOV Circle & Tracer (Red / Green)",
        "Green when enemy in FOV (Inf range) • Red when no enemy",
        "sneeky_fov_toggle",
        function() return Env.sneeky_fov_toggle end,
        function(v)
            Env.sneeky_fov_toggle = v
            if Runtime.FovDraw then
                if v then Runtime.FovDraw:start() else Runtime.FovDraw:stop() end
            end
        end,
        "Main",
        70
    )

    addInputCard(
        Pages["Main"],
        4,
        "📏 FOV Radius (0 - inf)",
        "Default 140 (War Tycoon Sniper Scope) — type 0..inf",
        "sneeky_fov_size",
        function() return formatFovValue(Env.sneeky_fov_size) end,
        "140 or inf",
        function(raw)
            local parsed = parseFovInput(raw)
            if parsed ~= nil then
                Env.sneeky_fov_size = parsed
                if Runtime.FovDraw then
                    Runtime.FovDraw:set(parsed)
                end
                return true
            end
            return false
        end,
        "Main",
        115
    )

    addToggleCard(
        Pages["Main"],
        5,
        "🧱 Wallcheck (Cover Detection)",
        "ON: Ignores enemies behind walls (Inf range) • OFF: Through walls",
        "sneeky_wallcheck",
        function() return Env.sneeky_wallcheck end,
        function(v) Env.sneeky_wallcheck = v end,
        "Main",
        160
    )

    addToggleCard(
        Pages["Main"],
        6,
        "💥 Wallbang (Ignore Walls / Any Material)",
        "Head-only pierce through all walls, armor & materials (Inf range)",
        "sneeky_wallbang",
        function() return Env.sneeky_wallbang end,
        function(v) Env.sneeky_wallbang = v end,
        "Main",
        205
    )

    -- Esp Tab (Player ESP + Kill-Cam Full-Vehicle Highlight ESP)
    addStatusCard(
        Pages["Esp"],
        1,
        "👁️ Player & Vehicle ESP Suite",
        "Players (Name/HP/Studs) • Full-Body Kill-Cam Highlight for All Vehicles",
        Theme.CyberCyan
    )

    addToggleCard(
        Pages["Esp"],
        2,
        "👁️ Player ESP (Name | Health | Studs)",
        "Shows Name, Health, Studs (Inf Range + Stream-Proof)",
        "sneeky_esp",
        function() return Env.sneeky_esp end,
        function(v) Env.sneeky_esp = v end,
        "Esp",
        40
    )

    addToggleCard(
        Pages["Esp"],
        3,
        "🚁 Vehicle ESP (Sub/Plane/Jet/Ship/Tank/Heli/Car)",
        "Full-vehicle AlwaysOnTop Highlight (game kill-cam style, no name labels)",
        "sneeky_vehicle_esp",
        function() return Env.sneeky_vehicle_esp end,
        function(v) Env.sneeky_vehicle_esp = v end,
        "Esp",
        85
    )

    addToggleCard(
        Pages["Esp"],
        4,
        "🎨 Vehicle ESP Category Colors",
        "OFF: Kill-Cam Red (game style) • ON: Color per Sub/Ship/Plane/Heli/Tank",
        "sneeky_vehicle_esp_cat_colors",
        function() return Env.sneeky_vehicle_esp_cat_colors end,
        function(v) Env.sneeky_vehicle_esp_cat_colors = v end,
        "Esp",
        130
    )

    addToggleCard(
        Pages["Esp"],
        5,
        "🛡️ Skip Own Occupied Vehicle",
        "Hides highlight on the vehicle you are currently driving/piloting",
        "VehicleESPSkipOwn",
        function() return Config.VehicleESPSkipOwn end,
        function(v) Config.VehicleESPSkipOwn = v end,
        "Esp",
        175
    )

    local EspRefreshBtn = UILib.new("TextButton", {
        Size = UDim2.new(1, -6, 0, 30),
        BackgroundColor3 = Color3.fromRGB(36, 24, 54),
        Text = "🔄 Refresh Entire ESP (Rebuild Players & All Vehicles)",
        TextColor3 = Theme.CyberCyan,
        Font = Enum.Font.GothamBold,
        TextSize = 10,
        LayoutOrder = 6,
        ZIndex = 4,
    }, Pages["Esp"])
    UILib.corner(EspRefreshBtn, UDim.new(0, 7))
    UILib.stroke(EspRefreshBtn, Theme.CyberCyan, 1)
    UILib.attachPressSpring(EspRefreshBtn)

    EspRefreshBtn.MouseButton1Click:Connect(function()
        Core.playMeowSFX()
        ESPModule.refresh()
        VehicleESPModule.refresh()
        EspRefreshBtn.Text = "✅ Player & Vehicle ESP Rebuilt!"
        task.delay(0.9, function()
            if EspRefreshBtn and EspRefreshBtn.Parent then
                EspRefreshBtn.Text = "🔄 Refresh Entire ESP (Rebuild Players & All Vehicles)"
            end
        end)
    end)

    -- Gun Mods Tab (Fire Rate, Safe Damage Clamp, Bullet Speed, Range, No Recoil/Spread/Drop, Inf Ammo)
    do
        local G = Pages["Gun Mods"]
        addStatusCard(
            G,
            1,
            "🔫 Gun, Heli, Jet, Ship & Sub Mods",
            "Fire Rate · Safe Damage · Speed · Range · No Recoil/Spread/Drop · Inf Ammo",
            Theme.CyberCyan
        )

        addToggleCard(
            G, 2,
            "🔥 Fire Rate Override (All Guns / Vehicles / Aircraft / Ships)",
            "Guard ON: 4x MGs · 1.22x Explosive Cannons (real dmg) • OFF: Raw RPM",
            "GunFireRateEnabled",
            function() return Config.GunFireRateEnabled end,
            function(v)
                Config.GunFireRateEnabled = v
                if v then task.spawn(GunMods.applyAll, true) else task.spawn(GunMods.restoreCategory, "firerate") end
            end,
            "Gun Mods", 25
        )
        addToggleCard(
            G, 3,
            "🛡️ Server-Safe Damage Guard (Anti-Zero-Dmg)",
            "KEEP ON: Prevents 0-damage on Explosive Cannons, Tanks, Helis, Jets & Guns",
            "GunFireRateSafeDmg",
            function() return Config.GunFireRateSafeDmg end,
            function(v)
                Config.GunFireRateSafeDmg = v
                task.spawn(function()
                    GunMods.restoreAll()
                    if GunMods.hasAnyMod() then
                        GunMods.applyAll(true)
                    end
                end)
            end,
            "Gun Mods", 45
        )
        addInputCard(
            G, 4,
            "⚡ Fire Rate Value (0 - inf)",
            "Type RPM/rate (e.g. 1200 or inf)",
            "GunFireRateValue",
            function() return formatFovValue(Config.GunFireRateValue) end,
            "1200 or inf",
            function(raw)
                local parsed = parseFovInput(raw)
                if parsed ~= nil then
                    Config.GunFireRateValue = parsed
                    if Config.GunFireRateEnabled then task.spawn(GunMods.applyAll, true) end
                    return true
                end
                return false
            end,
            "Gun Mods", 65
        )

        addToggleCard(
            G, 5,
            "❄️ No Overheat (Tanks / Vehicles / Helis / Planes / Ships / CRAM)",
            "Stops turret overheating & cooldown lock (100% real damage)",
            "GunNoOverheat",
            function() return Config.GunNoOverheat end,
            function(v)
                Config.GunNoOverheat = v
                if v then task.spawn(GunMods.applyAll, true) else task.spawn(GunMods.restoreCategory, "overheat") end
            end,
            "Gun Mods", 85
        )

        addToggleCard(
            G, 6,
            "🚀 Bullet Speed Override (Guns / Missiles / Cannons)",
            "Guard ON: 2.5x MGs · 1.12x Explosive/Guns (real dmg) • OFF: Raw Speed",
            "GunBulletSpeedEnabled",
            function() return Config.GunBulletSpeedEnabled end,
            function(v)
                Config.GunBulletSpeedEnabled = v
                if v then task.spawn(GunMods.applyAll, true) else task.spawn(GunMods.restoreCategory, "speed") end
            end,
            "Gun Mods", 105
        )
        addInputCard(
            G, 7,
            "💨 Bullet Speed Value (0 - inf)",
            "Type projectile speed (e.g. 5000 or inf)",
            "GunBulletSpeedValue",
            function() return formatFovValue(Config.GunBulletSpeedValue) end,
            "5000 or inf",
            function(raw)
                local parsed = parseFovInput(raw)
                if parsed ~= nil then
                    Config.GunBulletSpeedValue = parsed
                    if Config.GunBulletSpeedEnabled then task.spawn(GunMods.applyAll, true) end
                    return true
                end
                return false
            end,
            "Gun Mods", 145
        )

        addToggleCard(
            G, 8,
            "📡 Range Override (Bullets / Missiles / Cannons)",
            "Extends max distance & projectile travel range",
            "GunRangeEnabled",
            function() return Config.GunRangeEnabled end,
            function(v)
                Config.GunRangeEnabled = v
                if v then task.spawn(GunMods.applyAll) else task.spawn(GunMods.restoreCategory, "range") end
            end,
            "Gun Mods", 185
        )
        addInputCard(
            G, 9,
            "📏 Weapon Range (0 - inf)",
            "Type max range (e.g. 10000 or inf)",
            "GunRangeValue",
            function() return formatFovValue(Config.GunRangeValue) end,
            "inf",
            function(raw)
                local parsed = parseFovInput(raw)
                if parsed ~= nil then
                    Config.GunRangeValue = parsed
                    if Config.GunRangeEnabled then task.spawn(GunMods.applyAll) end
                    return true
                end
                return false
            end,
            "Gun Mods", 225
        )

        addToggleCard(
            G, 10,
            "🎯 No Recoil (Zero Kick & Cam Shake)",
            "Removes camera kick, gun recoil & screen shake",
            "GunNoRecoil",
            function() return Config.GunNoRecoil end,
            function(v)
                Config.GunNoRecoil = v
                if v then task.spawn(GunMods.applyAll) else task.spawn(GunMods.restoreCategory, "recoil") end
            end,
            "Gun Mods", 265
        )

        addToggleCard(
            G, 11,
            "💠 No Spread (Laser Accuracy)",
            "Eliminates hipfire/ADS bullet spread & bloom",
            "GunNoSpread",
            function() return Config.GunNoSpread end,
            function(v)
                Config.GunNoSpread = v
                if v then task.spawn(GunMods.applyAll) else task.spawn(GunMods.restoreCategory, "spread") end
            end,
            "Gun Mods", 305
        )

        addToggleCard(
            G, 12,
            "🪶 No Bullet Drop (Flat Trajectory)",
            "Zeroes bullet/shell/rocket gravity drop",
            "GunNoDrop",
            function() return Config.GunNoDrop end,
            function(v)
                Config.GunNoDrop = v
                if v then task.spawn(GunMods.applyAll) else task.spawn(GunMods.restoreCategory, "drop") end
            end,
            "Gun Mods", 345
        )

        addToggleCard(
            G, 13,
            "♾️ Inf Ammo (Raw Mode Only — Guard OFF)",
            "War Tycoon server-counts ammo; Safe Guard keeps real ammo so shots never deal 0 dmg",
            "GunInfAmmo",
            function() return Config.GunInfAmmo end,
            function(v)
                Config.GunInfAmmo = v
                if v then task.spawn(GunMods.applyAll) else task.spawn(GunMods.restoreAmmo) end
            end,
            "Gun Mods", 425
        )

        local DumpBtn = UILib.new("TextButton", {
            Size = UDim2.new(1, -6, 0, 30),
            BackgroundColor3 = Color3.fromRGB(36, 24, 54),
            Text = "📋 Copy Live Gun & Vehicle Dump (For Exact Fixes)",
            TextColor3 = Theme.CyberCyan,
            Font = Enum.Font.GothamBold,
            TextSize = 10,
            LayoutOrder = 14,
            ZIndex = 4,
        }, G)
        UILib.corner(DumpBtn, UDim.new(0, 7))
        UILib.stroke(DumpBtn, Theme.CyberCyan, 1)
        UILib.attachPressSpring(DumpBtn)
        DumpBtn.MouseButton1Click:Connect(function()
            Core.playMeowSFX()
            pcall(GunMods.buildDiagnosticDump)
            DumpBtn.Text = "✅ Copied to Clipboard & Printed to Console!"
            task.delay(1.2, function()
                if DumpBtn and DumpBtn.Parent then
                    DumpBtn.Text = "📋 Copy Live Gun & Vehicle Dump (For Exact Fixes)"
                end
            end)
        end)
    end

    -- Visual Tab (Korblox Right Leg & Headless Head Only)
    createStatusLabel(Pages["Visual"], "Client Avatar Visuals (Korblox & Headless)", Theme.CyberCyan, false, 9)
    createPerfToggle(Pages["Visual"], "Visual", "Korblox Right Leg", "KorbloxRight", function(on)
        if on then
            if Player.Character then Visuals.applyKorblox(Player.Character) end
        else
            Visuals.removeKorblox(Player.Character)
        end
    end)
    createPerfToggle(Pages["Visual"], "Visual", "Headless Head", "Headless", function(on)
        if on then
            if Player.Character then Visuals.applyHeadless(Player.Character) end
        else
            if Player.Character then Visuals.removeHeadless(Player.Character) end
        end
    end)

    -- Performance Tab (All controls & live telemetry from Perf Stats)
    do
        local P = Pages["Performance"]
        UI.miscFpsLine  = createStatusLabel(P, "FPS: 60 (1% Low: 60 · Peak: 60) | Jump: 1x (+0 FPS)", Theme.Green, true, 9)
        UI.miscPingLine = createStatusLabel(P, "Ping: 0 ms (±0 ms) | Frame: 16.6 ms | Drops: 0", Theme.Text, false, 9)
        UI.miscNetLine  = createStatusLabel(P, "Net I/O: ↓ 0.0 KB/s · ↑ 0.0 KB/s | Status: OPTIMAL", Theme.CyberCyan, false, 9)
        UI.miscMemLine  = createStatusLabel(P, "Memory: -- MB Total | Lua Heap: -- MB | GC: +0 KB", Theme.Text, false, 9)
        UI.miscHwLine   = createStatusLabel(P, "Slice: 0.1ms / 1.6ms | Cycle: 100% (2W) | Cap: 120 | AI: Zero-Freeze", Theme.Yellow, false, 8)

        local actRow = UILib.new("Frame", {
            Size = UDim2.new(1, -6, 0, 22),
            BackgroundTransparency = 1,
            LayoutOrder = nextOrder(),
            ZIndex = 4,
        }, P)
        local purgeBtn = UILib.new("TextButton", {
            Size = UDim2.new(0.5, -3, 1, 0),
            Position = UDim2.fromOffset(0, 0),
            BackgroundColor3 = Color3.fromRGB(46, 26, 72),
            Text = "🧹 Purge Lua Memory",
            TextColor3 = Theme.CyberCyan,
            Font = Enum.Font.GothamBold,
            TextSize = 8,
            ZIndex = 5,
        }, actRow)
        UILib.corner(purgeBtn, UDim.new(0, 5))
        UILib.stroke(purgeBtn, Theme.CyberCyan, 1, 0.45)
        UILib.attachPressSpring(purgeBtn)

        local rstBtn = UILib.new("TextButton", {
            Size = UDim2.new(0.5, -3, 1, 0),
            Position = UDim2.new(0.5, 3, 0, 0),
            BackgroundColor3 = Color3.fromRGB(58, 26, 48),
            Text = "🔄 Reset Perf Stats",
            TextColor3 = Theme.SakuraSoft,
            Font = Enum.Font.GothamBold,
            TextSize = 8,
            ZIndex = 5,
        }, actRow)
        UILib.corner(rstBtn, UDim.new(0, 5))
        UILib.stroke(rstBtn, Theme.SakuraPink, 1, 0.45)
        UILib.attachPressSpring(rstBtn)

        purgeBtn.MouseButton1Click:Connect(function()
            Core.playMeowSFX()
            Perf.purgeMemory()
        end)
        rstBtn.MouseButton1Click:Connect(function()
            Core.playMeowSFX()
            Perf.resetBaseline()
        end)

        createPerfToggle(P, "Performance", "⚡ Zero-Freeze Script Optimizer (Auto Anti-Lag)", "ScriptZeroLag", Perf.setScriptZeroLag,
            "hard frame-slice guard + pauses heavy UI VFX & background scans under load")
        createPerfToggle(P, "Performance", "🧠 AI Performance Mode v2 (Zero-GFX Governor)", "AIPerfMode", Perf.setAIPerfMode,
            "5-stage neural governor: micro-GC, frame-guard, jitter control (no gfx change)")
        createPerfToggle(P, "Performance", "🥔 Universal Potato Graphics (Reversible)", "FPSBoost", Perf.setFPSBoost,
            "strips materials/textures/shadows/VFX on any game; restores original GFX when OFF")
        createPerfToggle(P, "Performance", "🖥️ Disable 3D Rendering (OLED Black Battery Saver)", "Disable3DRender", Perf.setDisable3DRender,
            "pure pitch-black screen + 3D off for max AFK FPS & battery health")
        createPerfToggle(P, "Performance", "🌫️ Remove Fog & Atmosphere", "RemoveFog", Perf.setRemoveFog)
        createPerfToggle(P, "Performance", "📡 Ping Booster (Replication Focus & 0ms Lag)", "PingBoost", Perf.setPingBoost)
        createPerfNumberInput(P, "FPS Cap (0 = Unlocked | Max: 1000)", "FPSCap", 0, 1000, false, function(v)
            Perf.applyFPSCap(v, false)
        end)
        createPerfNumberInput(P, "Cycle Jump / FPS Jump (1x - 100x Real Uncap)", "CycleJump", 1, 100, false, Perf.applyCycleSettings)
        createPerfNumberInput(P, "Cycle Rate (CPU Slice & Workers: 50% - 1000%)", "CycleRate", 50, 1000, false, Perf.applyCycleSettings)
    end

    -- Misc Tab (Fly, Walk Speed & Walk on Water)
    do
        local P = Pages["Misc"]
        createStatusLabel(P, "Character Physics & Movement Overrides", Theme.CyberCyan, false, 9)
        createPerfToggle(P, "Misc", "Fly (3D Camera Flight · Space/Shift)", "FlyEnabled", function(on)
            if not on then CharPhysics.destroyFly() end
        end)
        createPerfNumberInput(P, "Fly Speed (0 to Inf | Default: 80)", "FlySpeed", 0, nil, true)
        createPerfToggle(P, "Misc", "Walk Speed (Persistent · Works With Shift/Run & Jump)", "WalkSpeedEnabled", function()
            CharPhysics.applyWalkSpeed()
        end)
        createPerfNumberInput(P, "Walk Speed Value (0 to Inf | Default: 100)", "WalkSpeedValue", 0, nil, true, function()
            if Config.WalkSpeedEnabled then CharPhysics.applyWalkSpeed() end
        end)
        createPerfToggle(P, "Misc", "Walk on Water (Terrain & Ocean Surface)", "WalkOnWater", CharPhysics.setWalkOnWater)
    end

    -- Settings Tab (UI Lifecycle Controls: Integrated Refresh + Rescan Restart, Kill Switch)
    addStatusCard(
        Pages["Settings"],
        1,
        "🛡️ AI Game & Staff Scanner",
        M.fmtStr("Game: %s  |  Players: %d  |  VM: %s", GameInfo.gameName, #Players:GetPlayers(), Core.ExecutorName),
        Theme.CyberCyan
    )

    local RefreshBtn = UILib.new("TextButton", {
        Size = UDim2.new(1, -6, 0, 30),
        BackgroundColor3 = Color3.fromRGB(48, 28, 74),
        Text = "🔄 Refresh & Rescan Script (Full Error Recovery Restart)",
        TextColor3 = Theme.Text,
        Font = Enum.Font.GothamBold,
        TextSize = 10,
        LayoutOrder = 4,
        ZIndex = 4,
    }, Pages["Settings"])
    UILib.corner(RefreshBtn, UDim.new(0, 7))
    UILib.stroke(RefreshBtn, Theme.SakuraPink, 1)
    UILib.attachPressSpring(RefreshBtn)

    do
        local realName = (Player.DisplayName and Player.DisplayName ~= "") and Player.DisplayName or Player.Name
        local drawerOpen = false
        local HideBtn = UILib.new("TextButton", {
            Size = UDim2.new(1, -6, 0, 28),
            BackgroundColor3 = Theme.Card,
            Text = Config.HideNameEnabled and ("🎭 Hide Name: " .. Config.HideNameAlias .. "  v") or "🎭 Hide Name: OFF (Click to Choose)  v",
            TextColor3 = Config.HideNameEnabled and Theme.SakuraPink or Theme.Text,
            Font = Enum.Font.GothamBold,
            TextSize = 10,
            LayoutOrder = 2,
            ZIndex = 4,
        }, Pages["Settings"])
        UILib.corner(HideBtn, UDim.new(0, 7))
        local hideRgb = UILib.attachRGBLightning(HideBtn, 1.35, 0.36, 0.04, 180, "Settings")
        hideRgb.isActive = (Config.HideNameEnabled == true)
        UILib.attachPressSpring(HideBtn)

        local Drawer = UILib.new("Frame", {
            Size = UDim2.new(1, -6, 0, 28),
            BackgroundColor3 = Theme.BgGlass,
            BorderSizePixel = 0,
            Visible = false,
            LayoutOrder = 3,
            ZIndex = 4,
        }, Pages["Settings"])
        UILib.corner(Drawer, UDim.new(0, 6))
        UILib.stroke(Drawer, Theme.SakuraPink, 1, 0.45)
        UILib.new("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            Padding = UDim.new(0, 4),
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Center,
        }, Drawer)
        UILib.new("UIPadding", {PaddingLeft = UDim.new(0, 4), PaddingRight = UDim.new(0, 4)}, Drawer)

        local BtnEn = UILib.new("TextButton", {
            Size = UDim2.new(0.32, -2, 0, 20),
            BackgroundColor3 = Color3.fromRGB(48, 28, 74),
            Text = "ANONYMOUS",
            TextColor3 = Theme.Text,
            Font = Enum.Font.GothamBold,
            TextSize = 8,
            ZIndex = 5,
        }, Drawer)
        UILib.corner(BtnEn, UDim.new(0, 5))
        UILib.attachPressSpring(BtnEn)

        local BtnJp = UILib.new("TextButton", {
            Size = UDim2.new(0.32, -2, 0, 20),
            BackgroundColor3 = Color3.fromRGB(48, 28, 74),
            Text = "アノニマス",
            TextColor3 = Theme.Text,
            Font = Enum.Font.GothamBold,
            TextSize = 8,
            ZIndex = 5,
        }, Drawer)
        UILib.corner(BtnJp, UDim.new(0, 5))
        UILib.attachPressSpring(BtnJp)

        local BtnReal = UILib.new("TextButton", {
            Size = UDim2.new(0.36, -2, 0, 20),
            BackgroundColor3 = Color3.fromRGB(28, 52, 64),
            Text = realName,
            TextColor3 = Theme.CyberCyan,
            Font = Enum.Font.GothamBold,
            TextSize = 8,
            TextTruncate = Enum.TextTruncate.AtEnd,
            ZIndex = 5,
        }, Drawer)
        BtnReal:SetAttribute("YuiKeepRealName", true)
        UILib.corner(BtnReal, UDim.new(0, 5))
        UILib.attachPressSpring(BtnReal)

        local function refreshHideUi()
            hideRgb.isActive = (Config.HideNameEnabled == true)
            if Config.HideNameEnabled then
                HideBtn.Text = M.fmtStr("🎭 Hide Name: %s  %s", Config.HideNameAlias, drawerOpen and "^" or "v")
                HideBtn.TextColor3 = Theme.SakuraPink
                BtnEn.BackgroundColor3 = (Config.HideNameAlias == "ANONYMOUS") and Theme.TabPill or Color3.fromRGB(48, 28, 74)
                BtnJp.BackgroundColor3 = (Config.HideNameAlias == "アノニマス") and Theme.TabPill or Color3.fromRGB(48, 28, 74)
                BtnReal.BackgroundColor3 = Color3.fromRGB(28, 52, 64)
            else
                HideBtn.Text = M.fmtStr("🎭 Hide Name: %s (Original)  %s", realName, drawerOpen and "^" or "v")
                HideBtn.TextColor3 = Theme.Text
                BtnEn.BackgroundColor3 = Color3.fromRGB(48, 28, 74)
                BtnJp.BackgroundColor3 = Color3.fromRGB(48, 28, 74)
                BtnReal.BackgroundColor3 = Theme.TabPill
            end
        end
        HideBtn.MouseButton1Click:Connect(function()
            Core.playMeowSFX()
            drawerOpen = not drawerOpen
            Drawer.Visible = drawerOpen
            refreshHideUi()
        end)
        BtnEn.MouseButton1Click:Connect(function()
            Core.playMeowSFX()
            Config.HideNameEnabled = true
            Config.HideNameAlias = "ANONYMOUS"
            refreshHideUi()
            Visuals.refreshHideNames()
        end)
        BtnJp.MouseButton1Click:Connect(function()
            Core.playMeowSFX()
            Config.HideNameEnabled = true
            Config.HideNameAlias = "アノニマス"
            refreshHideUi()
            Visuals.refreshHideNames()
        end)
        BtnReal.MouseButton1Click:Connect(function()
            Core.playMeowSFX()
            Config.HideNameEnabled = false
            Visuals.restoreHiddenNames()
            refreshHideUi()
        end)
    end

    local KillBtn = UILib.new("TextButton", {
        Size = UDim2.new(1, -6, 0, 30),
        BackgroundColor3 = Theme.Red,
        Text = "💀 Kill Switch (Close & Unload UI)",
        TextColor3 = Theme.Text,
        Font = Enum.Font.GothamBold,
        TextSize = 10,
        LayoutOrder = 5,
        ZIndex = 4,
    }, Pages["Settings"])
    UILib.corner(KillBtn, UDim.new(0, 7))
    UILib.attachPressSpring(KillBtn)

    UI.KillConfirmTab = UILib.new("Frame", {
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundColor3 = Color3.fromRGB(9, 7, 15),
        BackgroundTransparency = 0.05,
        Visible = false,
        Active = true,
        ZIndex = 50,
    }, UI.Main)
    UILib.corner(UI.KillConfirmTab, UDim.new(0, 12))

    local ConfirmCard = UILib.new("Frame", {
        Size = UDim2.fromOffset(278, 146),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        BackgroundColor3 = Theme.BgGlass,
        BorderSizePixel = 0,
        ZIndex = 51,
    }, UI.KillConfirmTab)
    UILib.corner(ConfirmCard, UDim.new(0, 10))
    UILib.stroke(ConfirmCard, Theme.SakuraPink, 1.8)

    UILib.new("TextLabel", {
        Size = UDim2.new(1, -16, 0, 60),
        Position = UDim2.fromOffset(8, 12),
        BackgroundTransparency = 1,
        Text = "are you sure?😭",
        TextColor3 = Theme.Text,
        Font = Enum.Font.GothamBold,
        TextSize = 19,
        ZIndex = 52,
    }, ConfirmCard)

    local NoBtn = UILib.new("TextButton", {
        Size = UDim2.fromOffset(112, 34),
        Position = UDim2.new(0, 14, 1, -44),
        BackgroundColor3 = Theme.Card,
        Text = "no🙂‍↔️",
        TextColor3 = Theme.Text,
        Font = Enum.Font.GothamBold,
        TextSize = 13,
        ZIndex = 52,
    }, ConfirmCard)
    UILib.corner(NoBtn, UDim.new(0, 7))
    UILib.stroke(NoBtn, Theme.Stroke, 1.2)
    UILib.attachPressSpring(NoBtn)

    local YesBtn = UILib.new("TextButton", {
        Size = UDim2.fromOffset(112, 34),
        Position = UDim2.new(1, -126, 1, -44),
        BackgroundColor3 = Theme.Red,
        Text = "yes🙂‍↕️",
        TextColor3 = Theme.Text,
        Font = Enum.Font.GothamBold,
        TextSize = 13,
        ZIndex = 52,
    }, ConfirmCard)
    UILib.corner(YesBtn, UDim.new(0, 7))
    UILib.attachPressSpring(YesBtn)

    RefreshBtn.MouseButton1Click:Connect(function()
        Core.playMeowSFX()
        task.spawn(onRefresh)
    end)

    KillBtn.MouseButton1Click:Connect(function()
        Core.playMeowSFX()
        UI.KillConfirmTab.Visible = true
    end)

    NoBtn.MouseButton1Click:Connect(function()
        Core.playMeowSFX()
        UI.KillConfirmTab.Visible = false
    end)

    YesBtn.MouseButton1Click:Connect(function()
        Core.playMeowSFX()
        UI.KillConfirmTab.Visible = false
        task.spawn(onKill)
    end)

    Perf.applyFPSCap(Config.FPSCap)
    Perf.applyCycleSettings()
    Perf.setScriptZeroLag(Config.ScriptZeroLag)
end

----------------------------------------------------------------
-- Lifecycle & Cleanup
----------------------------------------------------------------
local function teardownUIOnly()
    Runtime.Gen += 1
    for _, c in ipairs(Runtime.conns) do
        pcall(function() c:Disconnect() end)
    end
    Runtime.conns = {}
    Runtime.RGBLightningItems = {}
    if Runtime.UI.ToggleGui then pcall(function() Runtime.UI.ToggleGui:Destroy() end) end
    if Runtime.UI.GUI then pcall(function() Runtime.UI.GUI:Destroy() end) end
    Runtime.UI = {}
    Runtime.Pages = {}
    Runtime.TabButtons = {}
end

local hardRefresh, destroyAll

hardRefresh = function()
    pcall(resetAllFeaturesToNormal)
    pcall(stopCombatAndVisualSystems)
    pcall(teardownUIOnly)
    ThreatScanner.playerCache = {}
    Config.Active = true
    Config.Minimized = false
    ThreatScanner.runLoadingScanner(function()
        startCombatAndVisualSystems()
        buildPlainHubUI(hardRefresh, destroyAll)
    end, destroyAll)
end

destroyAll = function()
    Config.Active = false
    Env.__YUI_HUB_LOADED = false
    Env.__YUI_SILENT_GET_TARGET = nil
    Env.__YUI_WT_NAMECALL_HANDLER = nil
    Env.__YUI_WT_INDEX_HANDLER = nil
    Env.__YUI_WT_NC_PLANNER = nil
    Env.__YUI_WT_INDEX_PLANNER = nil
    Env.__YUI_WT_LIVE_REFS = nil
    Env.__YUI_WT_LIVE_REFS_V10 = nil
    Env.__YUI_WT_LIVE_REFS_V11 = nil
    Env.__YUI_AC_HANDLER = nil
    Env.__YUI_ROCKET_HANDLER = nil
    resetAllFeaturesToNormal()
    stopCombatAndVisualSystems()
    teardownUIOnly()
    if Runtime.SoundContainer then
        pcall(function() Runtime.SoundContainer:Destroy() end)
    end
    Runtime.MeowSounds = {}
    Env.YuiHubPlainUI = nil
    Env.__YUI_HUB_CLEANUP = nil
end

Env.YuiHubPlainUI = destroyAll
Env.__YUI_HUB_CLEANUP = destroyAll

-- Run AI Game & Staff Scanner FIRST, then open Yui Hub UI and start Silent Aim + FOV + Wallcheck + ESP + Perf + Visuals
ThreatScanner.runLoadingScanner(function()
    startCombatAndVisualSystems()
    buildPlainHubUI(hardRefresh, destroyAll)
end, destroyAll)
