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
    print("pckg manual - will show this message")
    print("pckg install (package) - will install package")
    print("pckg remove (package) - will remove package")
    -- print("pckg doctor - will check for any dangerous stuff, like dependcy missmatch, unused packages, etc")
    print("pckg list - will display all installed packages")
    -- print("pckg install (source name)/(package) - will install package from specific source")
    -- print("pckg sync - will sync the registry with sources ( can take a while depending on internet )")
    print()
    print("you can check source code on github: https://github.com/Bluescreen-yt/pckg-cct")
    print()
    print("================================")
end


local function remove(...)
    local pckgs = ...

    for _, package in ipairs(pckgs) do
        if not pckg.remove_from_pckg_id(package) then
            print("Package: '"..package.."' not found!")
        end
    end
end


local function list(...)
    for _, package in ipairs(pckg.registry.list_installed_packages()) do
        local package_data = pckg.registry.get_installed_by_id(package)
        print(package, package_data.version)
    end
end


local function install(...)
    local pckgs = ...

    for _, package in ipairs(pckgs) do
        if fs.exists(package) then
            local file = fs.open(package, "r")
            local content = file.readAll()
            file.close()
            local parsed = pckg.pckg_info_parser.parse_pckg(textutils.unserialiseJSON(content))
            pckg.install_from_pckg(parsed)
        else
            local http_request = http.get(package)
            if not http_request then print("pckg's package discovery design is still worked on.") print("the pckg does NOT support installing by pckg_id yet.") print("please provide pckg file or url link to one.") return end
            pckg.install_from_pckg_url(package)
        end
    end
end




local function parse_command()
    if not pckg.modules_loaded then
        print("ERROR LOADING MODULES")
        return nil, "failed to load modules"
    end
    -- PLACEHOLDER ( FOR TESTS )
    local commands = {
        manual=function(...) manual() end,
        remove=remove,
        install=install,
        list=list
    }
    local cmd = commands[args[1]] or commands["manual"]
    local cmd_args = {table.unpack(args, 2, #args)}

    cmd(cmd_args)

end



parse_command()
