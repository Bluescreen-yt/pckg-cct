# PCKG - docs: how it works

# Self install ( install.lua )
1. Installation begins with fetching every required module / file and loading it using the `load()` function
2. then injecting every module into pckg
3. and then running pckg.install_from_pckg_url() with link to pckg.json from main branch
- in short terms: install.lua fetches and runs pckg from internet, then makes pckg install package from url ( pckg.json in main branch ) localy




# Installing package ( pckg )
1. first pckg downloads files using `_download_files()` function
2. then checks if there was any errors while downloading
3. after that pckg writes downloaded files into respective paths using the `_write_files()` function
4. pckg registers newly installed package
5. applies new aliases from package




# Removing package ( pckg )
1. First pckg gets installed package pckg file from registry
2. for each file mentioned in it that had preserve key set to false will try to delete it
3. unregister package from registry
4. clears aliases from package






<!-- 
> [!CAUTION]
> **THIS FUNCTION IS NOT FULLY IMPLEMENTED YET** -->


> [!NOTE]
> Fun fact: