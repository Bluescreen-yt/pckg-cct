## registry.register_installed(pckg)
- registers package as installed
- **pckg**: ID of package

> [!IMPORTANT]
> registry.register_installed is helper function. shouldn't be called outside pckg




## registry.remove_installed(pckg_id)
- removes package from installed
- **pckg_id**: ID of package

> [!IMPORTANT]
> registry.remove_installed is helper function. shouldn't be called outside pckg



## registry.list_installed_packages()
- returns list of package_id that are installed



## registry.get_installed_by_id(pckg_id)
- returns pckg file using pckg_id
- **pckg_id**: ID of package



## registry.check_if_installed(pckg_id)
- checks if package is installed
- **pckg_id**: ID of package



> [!NOTE]
> Fun fact: