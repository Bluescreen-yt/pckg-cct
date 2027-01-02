

## pckg.require_modules(base_path)
- requires PCKG-essential modules ( registry.lua, pckg_info_parser.lua, etc ) automaticaly ( from files )




## pckg.modules_self_inject()
- injects every module to each other




## pckg.check_modules()
- checks if all modules are present in pckg result will be returned and saved to pckg.modules_loaded




### pckg.apply_aliases_from_pckg(package, hooks)
- **package**: package file parsed using parser.parse_pckg
- for each file with alias name will assign alias using shell.setAlias()
- hooks: on_apply_alias_begin(package) on_apply_alias(alias, file_path) on_apply_alias_end(package)



### pckg.remove_aliases_from_pckg(package, hooks)
- **package**: package file parsed using parser.parse_pckg
- for each file with alias name will clear alias using shell.clearAlias()
- hooks: on_remove_alias_begin(package) on_remove_alias(alias, file_path) on_remove_alias_end(package)




## pckg.install_from_pckg(package, args, hooks)
- downloads and installs package from pckg ( pckg parsed using parser.parse_pckg from pckg_info_parser.lua )
- **package**: table from pckg_info_parser.lua
- args and hooks are passed to pckg._download_files and pckg._write_files
- hooks: on_install_begin(package, args) on_install_failed(files) on_install_end(package)

> [!NOTE]
> also check [pckg.install_from_pckg_url()](#)




## pckg.install_from_pckg_url(url, args, hooks)
- downloads and installs package from url 
- **url**: url to install package from
- for `wait_between_files, retries, wait_between_tries` [check pckg._download_files()](#)
- args and hooks are passed to pckg.install_from_pckg
- hooks: on_request_failed(url) on_invalid_json(package) on_parsing_error(json)

> [!NOTE]
> also check [pckg.install_from_pckg()](#)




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




## pckg._pre_func_module_check(msg)
- **msg**: message to print ( defaults to error code 102 )
- checks if all modules are present

> [!IMPORTANT]
> pckg._pre_func_module_check is helper function. shouldn't be called outside pckg


> [!NOTE]
> Fun fact: pckg was rewriten like 4 times already.