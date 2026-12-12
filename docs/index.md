# PCKG - docs

**PCKG** is a **package manager** designed for **comptercraft: tweaked** <br>
to use pckg as library you will need to require the `main.lua` from pckg ( most of time located in `apps/pckg/main.lua` )

## the main uses of **pckg** are:
1. Managine software / libraries with ease.
2. Install and publish software across internet

---
<br><br><br>
# Functions:


## pckg.require_modules(base_path)
- requires PCKG-essentail modules ( registry.lua, pckg_info_parser.lua, etc ) automaticaly ( from files )




## pckg.install_from_pckg(package, wait_between_files, retries, wait_between_tries)
- downloads and installs package from pckg ( pckg parsed using parser.parse_pckg from pckg_info_parser.lua )
- **package**: table from pckg_info_parser.lua
- for `wait_between_files, retries, wait_between_tries` [check pckg._download_files()](#pckg_download_filesfiles-wait_between_files-retries-wait_between_tries)

> [!NOTE]
> also check [pckg.install_from_pckg_url()](#pckginstall_from_pckg_urlurl-wait_between_files-retries-wait_between_tries)




## pckg.install_from_pckg_url(url, wait_between_files, retries, wait_between_tries)
- downloads and installs package from url 
- **url**: url to install package from
- for `wait_between_files, retries, wait_between_tries` [check pckg._download_files()](#pckg_download_filesfiles-wait_between_files-retries-wait_between_tries)

> [!NOTE]
> also check [pckg.install_from_pckg()](#pckginstall_from_pckgpackage-wait_between_files-retries-wait_between_tries)




## pckg.remove_from_pckg(package_id)
- removes package
- **package_id**: ID of package to remove




## pckg._download_files(files, wait_between_files, retries, wait_between_tries)
- **files**: list of files to download `{ { "url":"https://url/to/file.txt", "path":"/path/to/file.txt" } }`
- **wait_between_files**: delay between downloading files ( default: 0 )
- **retries**: how many tries per file ( default: 3 )
- **wait_between_tries**: delay between retries ( default: 5 )
- will return list of files with content in em `{ "/path/to/file.txt":"print('hello world :D!')" }`

> [!IMPORTANT]
> pckg._download_files is helper function. shouldn't be called outside pckg




## pckg._write_files(files)
- saves files returned by [pckg._download_files()](#pckg_download_filesfiles-wait_between_files-retries-wait_between_tries) on drive

> [!IMPORTANT]
> pckg._write_files is helper function. shouldn't be called outside pckg




<br><br><br>

---
# MODULE pckg_info_parser.lua: functions

## parser.parse_pckg(pckg)
- used to unify structure and add backwarf compability to older package formats
- **pckg**: table ( unserialized json of pckg.json file )




<br><br><br>

---
# MODULE registry.lua: functions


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




<br><br><br>

---
# MODULE utils.lua: functions


## utils.print_verbal(...)
- prints message as verbal




## registry.pretty_print(level, ...)
- prints message as level given in `level` argument ( check: utils.pp_levels )




<br><br><br>

---
# MODULE config.lua: functions


## config.load(path)
- loads config from file given in `path` argument

> [!CAUTION]
> **THIS FUNCTION IS NOT IMPLEMENTED YET**


<br><br>

> [!TIP]
> if you're intrested in learning how pckg works under the hood, check [HOWITWORKS.md](HOWITWORKS.md)
