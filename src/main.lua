local pckg = {} --- pckg

-- info about pckg
pckg.version = "0.0.1" --- pckg version
pckg.modules = ({"config", "utils", "const", "pckg_info_parser", "registry", "semver"})
pckg.modules_loaded = false



function pckg.require_modules(base_path)
    base_path = base_path or "/app/pckg"
    
    for _, file in ipairs(pckg.modules) do
        if pckg.utils then pckg.utils.print_verbal("requiring module: "..file) end -- print verbal if pckg.utils

        if fs.exists(base_path.."/"..file..".lua") then -- check if module exists
            local succes, result = pcall(require, base_path.."/"..file)

            if succes then
                pckg[file] = result


                if file=="utils" and pckg.config then pckg.utils.config = pckg.config end -- add config to utils


                if pckg.utils then pckg.utils.print_success("success") end -- print success if pckg.utils
            else
                if pckg.utils then pckg.utils.print_error_code(pckg.const.error_codes.module_contains_errors) end -- print error if pckg.utils
                return nil, "module contains errors"
            end
        else
            if pckg.utils then pckg.utils.print_error_code(pckg.const.error_codes.module_not_found) else print("ERROR: MODULE NOT FOUND ".. file) end
            return nil, "module not found"
        end
    end

    pckg.modules_self_inject()
    pckg.check_modules()
    
    if pckg.utils then pckg.utils.print_success("done!") end
    return true
end




function pckg.modules_self_inject()
    for _, file in ipairs(pckg.modules) do
        for _, injection in ipairs(pckg.modules) do
            if injection~=file then
                pckg[file][injection] = pckg[injection] -- injects every module into another module. ( not sure how to explain that)
            end
        end
    end
end




function pckg.check_modules()
    pckg.modules_loaded = false
    
    pckg.utils.print_verbal("checking modules... ")
    for _, file in ipairs(pckg.modules) do
        pckg.utils.print_verbal("checking module: "..file)
        if pckg[file] then
            pckg.utils.print_success("found! "..file)
        else
            pckg.utils.print_error(file.." was not found.")
            return false, file
        end
    end

    pckg.modules_loaded = true
    return true
end



function pckg._pre_func_module_check(msg)
    if not msg then
        if pckg.const then
            msg = pckg.const.error_codes.missing_modules
        else
            msg = "PCKG CONST MODULE MISSING"
        end
    end
    if not pckg.modules_loaded then -- check if all module loaded
        if pckg.utils then pckg.utils.print_error_code(msg) else print("ERROR CODE!!! - "..msg) end -- print error code
        return false
    end
    return true
end



--- applied aliases from pckg file
function pckg.apply_aliases_from_pckg(package)
    if not pckg._pre_func_module_check() then return end
    if not (package and type(package)=="table") then pckg.utils.print_error("package is missing") return end -- check if package is valid

    pckg.utils.print_verbal("applying aliases")
    for alias, file in pairs(package["aliases"] or {}) do
        pckg.utils.print_verbal("applying alias: "..alias.." for file: "..file)
        shell.setAlias(alias, "/"..file)
    end
end


--- removes aliases from pckg file
function pckg.remove_aliases_from_pckg(package)
    if not pckg._pre_func_module_check() then return end
    if not (package and type(package)=="table") then pckg.utils.print_error("package is missing") return end -- check if package is valid

    pckg.utils.print_verbal("removing aliases")
    for alias, file in pairs(package["aliases"] or {}) do
        pckg.utils.print_verbal("removing alias: "..alias.." for file: "..file)
        shell.clearAlias(alias)
    end
end



--- download files
--- @param files table
function pckg._download_files(files, args)
    if not pckg._pre_func_module_check() then return end

    local _on_download_finished = args._on_download_finished
    local _on_download_error = args._on_download_error
    local _on_file_finished = args._on_file_finished
    local _on_file_retry = args._on_file_retry

    local retries = args.retries or 3
    local wait_between_tries = args.wait_between_tries or 5
    local wait_between_files = args.wait_between_files or 0

    local downloaded_files = {} -- succesfuly downloaded files
    local errors = {} -- broken files / failed

    pckg.utils.print_verbal("Downloading files...")

    local file_idx = 0
    local total_count = #files
    for _, file in ipairs(files) do
        local try_again = retries

        while try_again>0 do -- simple retry system
            try_again = try_again-1

            local url = file["url"] -- url to file ( example: https://raw.github.com/user/smth/head/main/smth/main.lua )
            local path = file["path"] -- path to file ( example: /lib/smth/main.lua )
            local http_request = http.get(url) -- make http get request
            local failed = false -- did this try failed?
            local http_content

            pckg.utils.print_verbal("- downloading file: "..path.." from url: "..url)

            if not http_request then
                failed = true
                pckg.utils.print_error(">  FAILED HTTP REQUEST")
                goto file_download_failed
            end -- if request is empty, skip

            http_content = http_request.readAll() -- read request result
            http_request.close() -- close http request

            if not http_content then 
                failed = true
                pckg.utils.print_warning(">  EMPTY RESULT")
                goto file_download_failed
            end -- if http_content is empty, skip

            pckg.utils.print_success(">  file downloaded succesfuly")
            downloaded_files[path] = http_content -- save the file in table
            try_again = 0
            
            ::file_download_failed:: -- skip incase couldn't download  file

            if try_again>0 then
                if wait_between_tries>0 then
                    pckg.utils.print_warning(">  Failed. retrying")
                    pckg.utils.print_verbal(">  WAITING: "..wait_between_tries.." SECONDS")
                    sleep(wait_between_tries)
                end
                if _on_file_retry then
                    _on_file_retry()
                end
                pckg.utils.print_verbal(">  RETRYING...")
            else
                if failed then
                    if _on_download_error then
                        _on_download_error()
                    end
                    pckg.utils.print_error(">  FAILED! OUT OF ATTEMPTS")
                    table.insert(errors, file)
                end

                if not failed then file_idx = file_idx + 1 end
                if _on_file_finished then
                    _on_file_finished(file_idx, total_count)
                end
                if wait_between_files>0 then
                    pckg.utils.print_verbal(">  WAITING: "..wait_between_files.." SECONDS")
                    sleep(wait_between_files)
                end
            end
        end
    end

    if _on_download_finished then
        _on_download_finished(downloaded_files, errors)
    end
    return downloaded_files, errors
end

--- writes files
--- @param files table
function pckg._write_files(files, args)
    if not pckg._pre_func_module_check() then return end
    local _on_file_written = args._on_file_written


    pckg.utils.print_verbal("writing files...")
    local idx = 0
    for path, content in pairs(files) do
        pckg.utils.print_verbal("- writing file: "..path)
        local file = fs.open(path, "w")
        if not file then
            pckg.utils.print_error(">  couldn't open file.. "..path)
            return nil, "can't open file"
        end
        file.write(content)
        file.close()
        idx = idx +1
        if _on_file_written then
            _on_file_written(idx)
        end
        pckg.utils.print_success(">  file writen succesfuly")
        
    end

    return true
end


--- install package from pckg.json
--- @param package table
function pckg.install_from_pckg(package, args)
    if not pckg._pre_func_module_check() then return end

    args = args or {}

    local apply_alias
    if type(args.apply_alias)=="boolean" then
        apply_alias = args.apply_alias or true -- should apply alias?
    else
        apply_alias = true
    end
    local installed_by = args.installed_by or {"user"}  -- what was it installed by?
    local installed_from = args.installed_from or "UNKNOWN" -- link to pckg file
    local _on_install_begin = args._on_install_begin
    local _on_install_failed = args._on_install_failed
    local _on_install_end = args._on_install_end

    if _on_install_begin then
        _on_install_begin()
    end


    local files, err = pckg._download_files(package.files, args) -- download files

    if #err>0 then -- check for errors
        
        pckg.utils.print_error("There was error downloading files, aborting.") -- no need for utils.print_verbal cuz we alreay checked for print level
        pckg.utils.print_error("Failed to download:")
        for _, file in ipairs(err) do
            pckg.utils.print_error('> '..file["path"]..' from url: '..file["url"])
        end

        return false, err -- return errors
    end

    if not files then
        return nil, "files is nil"
    end

    if not pckg._write_files(files, args) then -- install downloaded files + error handling
        pckg.utils.print_error("FAILED TO OPEN FILE!")
        for path, _ in pairs(files) do -- remove half broken package
            if fs.exists(path) then
                fs.delete(path)
            end
        end
        _on_install_failed("Failed to open file")
        return nil, "failed to open file"
    end 
    package.installed_by = installed_by
    package.installed_from = installed_from
    pckg.registry.register_installed(package) -- register package

    if package["reboot_required"] then
        pckg.utils.print_warning("reboot is required!")
    end


    if apply_alias then
        pckg.apply_aliases_from_pckg(package)
    end

    if _on_install_end then
        _on_install_end()
    end

    return package
end


--- install package from pckg.json
--- @param url string
function pckg.install_from_pckg_url(url, args) -- might later change arguments into named ones using table or something so it looks somewhat readable
    if not pckg._pre_func_module_check() then return end
    args = args or {}

    args.installed_from = url

    local pckg_request = http.get(url) -- try making http request

    if not pckg_request then -- if failed
        pckg.utils.print_verbal("url request failred")
        return nil, "failed request"
    end

    local package = pckg_request.readAll() -- read contents of request
    pckg_request.close() -- close request
    
    local json, err = textutils.unserialiseJSON(package) -- convert json string into lua table

    if not json then -- if json error
        pckg.utils.print_verbal("invalid json")
        return nil, "invalid json: "..err
    end

    local parsed, err = pckg.pckg_info_parser.parse_pckg(json) -- parse package
    if not parsed then -- if error
        pckg.utils.print_verbal("error parsing info about package")
        return nil, err
    end

    return pckg.install_from_pckg(parsed, args)

end


--- removes package
function pckg.remove_from_pckg_id(package_id, args)
    if not pckg._pre_func_module_check() then return end

    args = args or {}

    local remove_aliases
    if type(args.remove_aliases)=="boolean" then
        remove_aliases = args.remove_aliases or true
    else
        remove_aliases = true
    end
    local _on_file_removed = args._on_file_removed
    local _on_remove_begin = args._on_remove_begin
    local _on_remove_end = args._on_remove_end

    if _on_remove_begin then
        _on_remove_begin()
    end

    local package = pckg.registry.get_installed_by_id(package_id)
    if not package then
        return nil, "not found"
    end

    for _, file in ipairs(package.files) do
        pckg.utils.print_verbal("removing file:", textutils.serialiseJSON(file))
        if fs.exists(file["path"]) and not file["preserve"] then
            fs.delete(file["path"])
            if _on_file_removed then
                _on_file_removed()
            end
        end
    end

    if #fs.list(package.package_root)==0 then -- remove root package folder if empty
        fs.delete(package.package_root)
    end
    pckg.registry.remove_installed(package_id)
    

    if package["reboot_required"] then
        pckg.utils.print_warning("reboot is required!")
    end

    if remove_aliases then
        pckg.remove_aliases_from_pckg(package)
    end

    if _on_remove_end then
        _on_remove_end()
    end

    return true
end

return pckg