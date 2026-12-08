local registry = {}

registry.installed_path = "/etc/pckg/"

-- register new installed package
function registry.register_installed(pckg)
    local pckg_file = fs.open(registry.installed_path..pckg.id, "w")
    pckg_file.write(textutils.serialiseJSON(pckg))
    pckg_file.close()
end

-- remove installed package
function registry.remove_installed(pckg)
    if fs.exists(registry.installed_path..pckg.id) then
        fs.delete(registry.installed_path..pckg.id)
    end
end

-- get list of installed packages
function registry.get_list_installed_packages()
    return fs.list(registry.installed_path)
end



return registry