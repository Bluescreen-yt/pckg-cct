local registry = {}

registry.installed_path = "/etc/pckg/"

function registry.register_installed(pckg)
    print("test")
    local pckg_file = fs.open(registry.installed_path..pckg.id, "w")
    pckg_file.write(textutils.serialiseJSON(pckg))
    pckg_file.close()
end


function registry.remove_installed(pckg)
    if fs.exists(registry.installed_path..pckg.id) then
        fs.delete(registry.installed_path..pckg.id)
    end
end



return registry