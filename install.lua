-- wget run https://raw.githubusercontent.com/Bluescreen-yt/pckg-cct/refs/heads/main/install.lua

local pckgCode
local Branch = "error_handling"

local files = {}

for _, file in ipairs( -- download modules and main.lua
            {
                "main",
                "const",
                "config",
                "pckg_info_parser",
                "registry",
                -- "run", not needed
                "tools",
                "utils",
            }) do
    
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
    print("saved to: files."..file)
end

files.utils.config = files.config
for name, code in pairs(files) do -- inject modules into main
    if not (name == "main") then
        files["main"][name] = code
    end
end


local pckg = files["main"]


pckg.install_from_pckg_url("https://raw.githubusercontent.com/Bluescreen-yt/pckg-cct/refs/heads/"..Branch.."/pckg.pckg")