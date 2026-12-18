-- wget run https://raw.githubusercontent.com/Bluescreen-yt/pckg-cct/refs/heads/main/install.lua

local pckgCode
local Branch = "error_handling"

local files = {}


local files_names = {
                "main",
                "const",
                "config",
                "pckg_info_parser",
                "registry",
                -- "run", not needed
                "tools",
                "utils",
            }

local idx = 0
for _, file in ipairs(files_names) do -- download modules and main.lua
    idx=idx+1
    
    local file_url = "https://raw.githubusercontent.com/Bluescreen-yt/pckg-cct/refs/heads/"..Branch.."/src/"..file..".lua"
    print("requesting file: "..file.." from: "..file_url)
    local http_req = http.get(file_url)

    if not http_req then
        print("FAILED TO REQUEST")
        return
    end
    local content = http_req.readAll()
    http_req.close()

    local globals = setmetatable({require=function()end}, {__index=_G}) -- SOMEHOW works gotta change later.
    globals.shell = {}
    globals.shell.setAlias = shell.setAlias

    local loaded = load(content, file, "t", globals)()
    print("returned table? "..tostring(type(loaded)=="table"))
    files[file] = loaded

    -- progressbar
    local cur_x, cur_y = term.getCursorPos()
    local width, height = term.getSize()
    term.setCursorPos(0, height)
    local precentage = idx/#files_names
    local fill = math.floor((width-2)*precentage)
    local empty = (width-2)-fill
    term.write("["..string.rep("#", fill)..string.rep(" ", empty).."]")
    term.setCursorPos(cur_x, cur_y)
end

-- clear progressbar
local cur_x, cur_y = term.getCursorPos()
local width, height = term.getSize()
term.setCursorPos(0, height)
term.write(string.rep(" ", width))
term.setCursorPos(cur_x, cur_y)

for name, code in pairs(files) do -- inject modules into main
    if not (name == "main") then
        files["main"][name] = code
    end
end

local pckg = files["main"]
pckg.modules_self_inject()
pckg.check_modules()

pckg.install_from_pckg_url("https://raw.githubusercontent.com/Bluescreen-yt/pckg-cct/refs/heads/"..Branch.."/pckg.pckg")