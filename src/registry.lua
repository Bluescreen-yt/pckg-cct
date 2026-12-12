local registry = {}

registry.installed_path = "/etc/pckg/installed/"

-- register new installed package
function registry.register_installed(pckg)
    if not pckg.id then return nil, "invalid pckg" end

    local pckg_file = fs.open(fs.combine(registry.installed_path, pckg.id), "w")
    pckg_file.write(textutils.serialiseJSON(pckg))
    pckg_file.close()
end

-- remove installed package
function registry.remove_installed(pckg_id)
    local path = fs.combine(registry.installed_path, pckg_id)
    if fs.exists(path) then
        fs.delete(path)
    else
        return nil, "Not installed"
    end
end

-- get list of installed packages
function registry.list_installed_packages()
    return fs.list(registry.installed_path)
end

-- get pckg data of pckg id in installed registry
function registry.get_installed_by_id(pckg_id)
    if not registry.check_if_installed(pckg_id) then return nil, "Not found" end



    local file_path = fs.combine(registry.installed_path, pckg_id)
    local file = fs.open(file_path, "r")
    local file_raw = file.readAll()
    file.close()

    local file_parsed = textutils.unserialiseJSON(file_raw)

    return file_parsed

end

-- check if pckg is inside installed_registry
function registry.check_if_installed(pckg_id)
    return fs.exists(fs.combine(registry.installed_path, pckg_id))
end



return registry