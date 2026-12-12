local pckg = require("/app/pckg/main")
pckg.require_modules()
errors = {}
local function append_error(...)
    local error = ...
    table.insert(errors, table.concat(error, " "))
end


-- TEST CODE
local file = fs.open('/tests/example_package.json', "r")
local content = textutils.unserialiseJSON(file.readAll())
file.close()
local parsed = pckg.pckg_info_parser.parse_pckg(content)
pckg.install_from_pckg(parsed)
if not fs.exists("/etc/pckg/pckg") then
    append_error("PCKG DID NOT INSTALL CORRECTLY! /etc/pckg/pckg is missing")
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
        append_error("PCKG DID NOT INSTALL CORRECTLY! /etc/pckg/"..file.." is missing")
    end
end

fs.delete('/etc')
pckg.install_from_pckg_url("https://raw.githubusercontent.com/Bluescreen-yt/pckg-cct/refs/heads/main/tests/example_package.json")

if not fs.exists("/etc/pckg/pckg") then
    append_error("PCKG DID NOT INSTALL CORRECTLY! (from url) /etc/pckg/pckg is missing")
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
        append_error("PCKG DID NOT INSTALL CORRECTLY! (from url) /etc/pckg/"..file.." is missing")
    end
end

print()
print()
print("TOTAL ERRORS: "..#errors)
for _, err in ipairs(errors) do
    print(err)
end
if #errors==0 then
    print("pckg install is alright!")
end