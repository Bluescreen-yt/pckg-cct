local pckg = require("/app/pckg/main")
pckg.require_modules()


-- TEST CODE
local file = fs.open('/tests/example_package.json', "r")
local content = textutils.unserialiseJSON(file.readAll())
file.close()
local parsed = pckg.pckg_info_parser.parse_pckg(content)
pckg.install_from_pckg(parsed)
if not fs.exists("/etc/pckg/installed/pckg") then
    error("PCKG DID NOT INSTALL CORRECTLY! /etc/pckg/installed/pckg is missing")
end

for _, file in ipairs(
        { 
            "main.lua",
            "config.lua",
            "const.lua",
            "pckg_info_parser.lua",
            "registry.lua",
            "run.lua",
        }) do


    if not fs.exists("/app/pckg/"..file) then
        error("PCKG DID NOT INSTALL CORRECTLY! /etc/pckg/"..file.." is missing")
    end
end

print("installing from file is alright")