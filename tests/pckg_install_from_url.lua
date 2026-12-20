local pckg = require("/app/pckg/main")
pckg.require_modules()

pckg.install_from_pckg_url("https://raw.githubusercontent.com/Bluescreen-yt/pckg-cct/refs/heads/main/tests/example_package.json")

if not fs.exists("/etc/pckg/installed/pckg") then
    error("PCKG DID NOT INSTALL CORRECTLY! /etc/pckg/installed/pckg  is missing")
end
for _, file in ipairs(
        { 
            "main.lua",
            "semver.lua",
            "config.lua",
            "const.lua",
            "pckg_info_parser.lua",
            "registry.lua",
            "run.lua",
        }) do


    if not fs.exists("/app/pckg/"..file) then
        error("PCKG DID NOT INSTALL CORRECTLY! (from url) /etc/pckg/"..file.." is missing")
    end
end

print("installing from url is alright")