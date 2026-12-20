local pckg = require("main")
pckg.require_modules()
local args = { ... }

local function progressbar(percentage, prefix, sufix)
    sufix = sufix or ""
    prefix = prefix or ""

    local term_width, _ = term.getSize()

    term_width = term_width-#sufix-#prefix-2
    local filled = string.rep("#", math.floor(term_width*percentage))
    local empty = string.rep(" ", term_width-#filled)
    local progressbar = "["..filled..empty.."]"

    return prefix..progressbar..sufix
end

local function parse_string_to_pckg(content)
    local parsed = textutils.unserialiseJSON(content)
    if not parsed then
        print("error parsing json")
        return
    end
    parsed = pckg.pckg_info_parser.parse_pckg(parsed)
    if not parsed then
        print("error parsing pckg")
        return
    end

    return parsed
end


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
    print("pckg info (package) - will show info about package")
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

    if #pckgs==0 then
        print("please enter id / url / file of packages to remove")
        return nil, "nothing to remove"
    end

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

local function info(...) -- app/pckg/run info tests/example_package.json
    local pckgs = ...

    if #pckgs==0 then
        print("please enter id / url / file of packages to print info about")
        return nil, "nothing to do"
    end

    for _, package in ipairs(pckgs) do
        local package_pckg
        
        if pckg.registry.check_if_installed(package) then
            package_pckg = pckg.registry.get_installed_by_id(package)
        else
        if fs.exists(package) then
                local file = fs.open(package, "r")
                local content = file.readAll()
                file.close()

                package_pckg = parse_string_to_pckg(content)
            else
                local http_request = http.get(package)
                if not http_request then print("pckg's package discovery design is still worked on.") print("the pckg does NOT support installing by pckg_id yet.") print("please provide pckg file or url link to one.") return end
                local content = http_request.readAll()
                http_request.close()

                package_pckg = parse_string_to_pckg(content)
            end

            if not package_pckg then
                return
            end
        end
        

        
        print("id: ", package_pckg.id)
        print("author: ", package_pckg.author)
        print("version: ", package_pckg.version)
        print("license: ", package_pckg.license)
        print("type: ", package_pckg.type)
        print("description: ", package_pckg.description)
        -- "aliases: ", table.concat(package_pckg.aliases, ", ") -- might add later

        print()
    end
end


local function install(...)
    local pckgs = ...
    local args = {}
    local total_files = 0

    if #pckgs==0 then
        print("please enter id / url / file of packages to install")
        return nil, "nothing to install"
    end

    function args._on_file_finished(current, total) --app/pckg/run install tests/example_package.json
    
        local sufix = " "..current.." / "..total.." "
        local prefix = " Downloading... "
        local percentage = current/total
        total_files = total

        print(progressbar(percentage, prefix, sufix))
    end

    function args._on_file_written(idx)
    
        local sufix = " "..idx.." / "..total_files.." "
        local prefix = " Installing... "
        local percentage = idx/total_files

        print(progressbar(percentage, prefix, sufix))
    end

    local reboot_required = false
    for _, package in ipairs(pckgs) do
        local package_pckg
        if fs.exists(package) then
            local file = fs.open(package, "r")
            local content = file.readAll()
            file.close()

            local parsed = parse_string_to_pckg(content)
            if not parsed then
                return
            end

            package_pckg=pckg.install_from_pckg(parsed, args)
        else
            local http_request = http.get(package)
            if not http_request then print("pckg's package discovery design is still worked on.") print("the pckg does NOT support installing by pckg_id yet.") print("please provide pckg file or url link to one.") return end
            http_request.close()

            package_pckg=pckg.install_from_pckg_url(package, args)
        end
        if package_pckg then
            if package_pckg.note then
                print()
                print(package_pckg.note)
            end
            reboot_required = reboot_required or package_pckg.reboot_required or false
        end
    end

    if reboot_required then
        print("Reboot is highly recomended. reboot now?")
        local answer = read()
        answer = string.lower(answer)
        if answer=="yes" or answer=="y" then
            print("rebooting..")
            os.reboot()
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
        info=info,
        list=list
    }
    local cmd = commands[args[1]] or function()
        if args[1] then
            print("command '"..args[1].."' not found. please run pckg help for list of commands")
            return
        end
        commands.manual()
    end
    local cmd_args = {table.unpack(args, 2, #args)}

    cmd(cmd_args)

end



parse_command()
