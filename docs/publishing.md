# Making package

all you need to make package is a pckg file!
### pckg file is just plain json file that contains information about your package.

example of almost smallest pckg file is:
```json
{
    "format":1,
    "id":"package_id",
    "files":[
        { "path":"path_relative_to_destination", "url":"_url_to_file.lua"}
    ]
}
```

## pckg file - fileds

| required | key | explanation | example | default |
| --- | --- | --- | --- | --- |
| YES | format | pckg format, used for backwards compability | 1 | `NONE` |
| YES | id | package id / name. can only containg `0-9`,`a-z`, `-` and `_` | draw-utils | `NONE` |
| NO | author | package author / authors name ( as string ) | bluescreen | UNKNOWN |
| NO | license | package license | MIT | UNKNOWN |
| NO BUT STRONGLY RECOMENDED | version | version of package in [SEMVER 2.0.0](https://semver.org/spec/v2.0.0.html) format. | 1.0.0 | 0.0.0-UNSPECIFIED |
| NO | type | type of package ( `app`, `lib` ) | lib | app |
| NO | base-url | base url to package | https://path/to/repo/src/ the `/` at end is required | ` ` |
| NO | files | list of files that package has | {"path":"path"} | ` ` |
| NO | reboot_required | does package require rebooting pc in order to work? | true | false |
| NO | note | additional notes | please run pckg man for more info | ` ` |
<!-- |  |  |  |  |  | -->

## files - fileds

| required | key | explanation | example | default |
| --- | --- | --- | --- | --- |
| YES | path | path to file, relative from `destination` | main.lua | `NONE` |
| YES | url | url to file (base-url + url) if base-url not specified then it's required to put whole url path to file | src/main.lua | `NONE` |
| NO | destination | destination of file for example startup ( `package_root`, `package_etc`, `startup`, `root` ) | root | package_root |
| NO | alias | alias for the file | pckg | ` ` |
| NO | preserve | keep this file when package got removed | true | false |
| NO | checksum | checksum of file, failsafe to check if package file is not corrupted **NOT RECMOENDED TO DO MANUALLY**. this will be generated automatically. | 0f1a37 | ` ` |
<!-- |  |  |  |  |  | -->

## files - destinations
| name | path | note |
| --- | --- | --- |
| package_root | /app/{package} or /lib/{package} | root directory of package, depends on type |
| package_etc | /etc/{package} |
| startup | /startup |
| root | / |


> [!IMPORTANT]
> Files that destination is startup or root always have preserve set to false

> [!NOTE]
> for startup files it's recomended to follow this naming guideline:
> | range | uses | example |
> | --- | --- | --- |
> | 00 - 04 | package managers, boot critical | 02_pckg_init.lua
> | 05 - 09 | most important libraries | 06_init_display_server.lua |
> | 10 - 14 | hardware setup | 11_set_monitors_scale.lua |
> | 15 - 19 | operating system files | 16_cardboard_os_init.lua |
> | 20 - 29 | libraries | 25_draw_utils.lua |
> | 30 - 39 | utils / tools / etc | 35_turtle_toolkit.lua |
> | 40 - 49 | other files | 48_something.lua |
> | 50 - 64 | user specific | 62_custom_aliases.lua |
> | 65 - 69 | background servrices | 68_custom_server.lua |
> | 70 - 89 | reserved |  |
> | 90 - 99 | last | 99_banner.lua |
<!-- > |  |  |  | -->

example of full pckg file can be found in pckg.pckg
```json
{
    "format":1,
    "id":"pckg",
    "version":"1.0.0",
    "type":"app",
    "license":"MIT",
    "author":"Bluescreen-dev",
    "base-url":"https://raw.githubusercontent.com/Bluescreen-yt/pckg-cct/refs/heads/main/src/",
    "files":[
        { "path":"main.lua", "url":"main.lua", "destination":"package_root"},
        { "path":"run.lua", "url":"run.lua", "destination":"package_root", "alias":"pckg"},
        { "path":"pckg_info_parser.lua", "url":"pckg_info_parser.lua", "destination":"package_root"},
        { "path":"config.lua", "url":"config.lua", "destination":"package_root"},
        { "path":"const.lua", "url":"const.lua", "destination":"package_root"},
        { "path":"utils.lua", "url":"utils.lua", "destination":"package_root"},
        { "path":"tools.lua", "url":"tools.lua", "destination":"package_root"},
        { "path":"registry.lua", "url":"registry.lua", "destination":"package_root"}
    ],
    "reboot_required":false,
    "note":"PCKG was installed succesfuly :p, run pckg help for more info"
}
```

> [!NOTE]
> how to check if pckg file works?
> just run `pckg install path/to/pckg/file.pckg`

<!-- i bet you don't want to do all that from zero.
that's why there is `pckg-publishing-toolkit` for making basic pckg file that you can build on. OR generating pckg automaticaly on every push using github actions   PLANNED!!! NOT IMPLEMENTED YET-->
now you can install it from file (package.pckg) or url (https://link/to/package.pckg)

## Publishing package
> [!CAUTION]
> THIS SECTION IS NOT FINISHED SINCE pckg-PUBLISHING-TOOLKIT DOESNT EXIST YET AND THERE IS NO DESIGN FOR pckg DISCOVERY

if youre Interested in publishing it into a index then you will need to make versions.json file.
example of versions.json would be:
```son
pckg's DISCOVERY SYSTEM IS STILL WORK IN PROGRESS
```

this file keeps track of what versions even exist.

when you have versions.json file you have 3 options to publish it.
1. making pullrequest to main pckg-official index with your versions.json
2. asking unofficial-pckg index maintainer to publish your package
3. making your own index and adding your package to it.

how to make your own index? it's pretty simple
example of index.json
```json
pckg's DISCOVERY SYSTEM IS STILL WORK IN PROGRESS
```

and that's all you need about publishing package!

> [!NOTE]
> Fun fact: you can contribute to pckg by: 
> making issues, your own package or even just promoting it.
> forks are also welcome ;p
> tho code contributions are most useful there is plenty of ways to contribute!
