local pckg = require("main")
pckg.require_modules()
local args = { ... }

local function manual()
    print("================================")
    print()
    print("Welcome to simple manual for new pckg v"..pckg.version.." users")
    print()
    -- print("please remamber to run 'pckg sunc' first")
    print()
    -- print("pckg help (command) - will display information about specific pckg command")
    -- print("pckg help - will display all avalible command")
    -- print("pckg install (package) - will install package")
    -- print("pckg install (source name)/(package) - will install package from specific source")
    -- print("pckg sync - will sync the registry with sources ( can take a while depending on internet )")
    print()
    print("you can check source code on github: https://github.com/Bluescreen-yt/pckg-cct")
    print()
    print("================================")
end


local function remove(...)
    local pckgs = ...
    local found_all = true
    local err = ""

    for package in pckgs do
        if not pckg.remove_from_pckg(package) then
            print("Package: '"..package.."' not found!")
        end
    end
end


local function doctor(...)
    local pckgs = ...
    local found_all = true
    local err = ""

    for package in pckgs do
        if not pckg.remove_from_pckg(package) then
            print("Package: '"..package.."' not found!")
        end
    end
end




local function parse_command()
    -- PLACEHOLDER ( FOR TESTS )
    local commands = {
        manual=function(...) manual() end,
        remove=remove,
        doctor=doctor
    }

    local cmd = commands[args[2]] or commands["manual"]
    local cmd_args = {table.unpack(args, 3, #args)}

    cmd(cmd_args)

end



parse_command()