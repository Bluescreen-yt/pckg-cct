-- wget run https://raw.githubusercontent.com/Bluescreen-yt/Package-manager-CC-T/refs/heads/main/install.lua

local pckgCode
local Branch = "main"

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

    local http_req = http.get("https://raw.githubusercontent.com/Bluescreen-yt/Package-manager-CC-T/refs/heads/"..Branch.."/"..file..".lua")
    local content = http_req.readAll()
    http_req.close()

    files[file] = load(content)
end



local pckg = files.main

pckg.install_from_pckg_url("https://raw.githubusercontent.com/Bluescreen-yt/pckg-cct/refs/heads/basic_install_functions/tests/example_package.json")