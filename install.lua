-- wget run https://raw.githubusercontent.com/Bluescreen-yt/pckg-cct/refs/heads/main/install.lua

local pckgCode
local Branch = "basic_install_functions"

local files = {}

for _, file in ipairs(
            {
                "main",
                "const",
                "config",
                "pckg_info_parser",
                "registry",
                "run",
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

    local loaded = load(content)()
    print("returned table? "..(type(loaded)=="table"))
    files[file] = loaded
    print("saved to: files."..file)
end



local pckg = files["main"]

pckg.install_from_pckg_url("https://raw.githubusercontent.com/Bluescreen-yt/pckg-cct/refs/heads/"..Branch.."/data/pckg.json")