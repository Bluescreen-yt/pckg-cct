local pckg = require("/app/pckg/main")
pckg.require_modules()

for _, pckg_id in ipairs(pckg.registry.list_installed_packages()) do
    local package = pckg.registry.get_installed_by_id(pckg_id)
    if package then
        pckg.apply_aliases_from_pckg(package)
    end
end