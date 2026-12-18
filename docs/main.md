

## pckg.require_modules(base_path)
- requires PCKG-essentail modules ( registry.lua, pckg_info_parser.lua, etc ) automaticaly ( from files )




## pckg.modules_self_inject()
- injects every module to each other




## pckg.check_modules()
- checks if all modules are present in pckg result will be returned and saved to pckg.modules_loaded




### pckg.apply_aliases_from_pckg(package)
- **package**: package file parsed using parser.parse_pckg
- for each file with alias name will assign alias using shell.setAlias()




### pckg.remove_aliases_from_pckg(package)
- **package**: package file parsed using parser.parse_pckg
- for each file with alias name will clear alias using shell.clearAlias()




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




## pckg._pre_func_module_check(msg)
- **msg**: message to print ( defaults to error code 102 )
- checks if all modules are present

> [!IMPORTANT]
> pckg._pre_func_module_check is helper function. shouldn't be called outside pckg


> [!NOTE]
> Fun fact: pckg was rewriten like 4 times already.