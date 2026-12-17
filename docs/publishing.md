# Intrested in publishing a package?
# THIS SECTION IS NOT FINISHED SINCE PCKG-PUBLISHING-TOOLKIT DOESNT EXIST YET AND THERE IS NO DESIGN FOR PCKG DISCOVERY

all you need is a pckg file!
example of pckg file is:
```json
{
    "format":1,
    "id":"package_id",
    "author":"author",
    "license":"license",
    "version":"1.0.0",
    "type":"app",
    "base-url":"https://raw.githubusercontent.com/Bluescreen-yt/pckg-cct/refs/heads/COMMIT_ID/src/",
    "files":[
        { "path":"path_relative_to_destination", "url":"_url_to_file.lua", "destination":"package_root", "alias":"file_alias"}
    ],
    "reboot_required":false,
    "note":"note to display when package got installed"
}
```
<!-- TO DO LATER, MAKE THIS A TABLE -->
`format` - version of pckg format <br>
`id` -  name / id of your package <br>
`version` - version of your package ( PLEASE FOLLOW [SEMVER 2.0.0](https://semver.org/spec/v2.0.0.html). in short: MAJOR.MINOR.PATCH-RELEASE+BUILD where -RELEASE and +BUILD is optional ) <br>
`type` - type of your package ( **app**, **lib** ) ( default: app ) <br>
`base-url` - base url to your package ( it's here just to save you'r time and make pckg file more readable ) and requires `/` at end <br>
`files` - list of files <br>
- `path` - path to file relative to destination <br>
- `url` - url to file ( base-url+url ) <br>
- `destination` - destination of file ( **package_root**, **package_config**, **package_etc**, **startup**, root ) ( default: package_root ) <br>
- `alias` - alias for file<br>
- `preserve` - should file stay when removing package ( default: false ) <br>
`reboot_required` - boolean value, if reboot is required after installing the package
`note` - additional note to print after installing

pckg file is just plain json file that conatins informations about your package.
i bet you don't want to do all that from zero.
that's why there is `pckg-publishing-toolkit` for making basic pckg file that you can build on.
now you can install it from file (your-package.pckg) or url (https://link/to/your-package.pckg)

if you're intrested in publishing it into a index then you will need to make versions.json file.
example of versions.json would be:
```versions.json
PCKG's DISCOVERY SYSTEM IS STILL WORK IN PROGRESS
```

this file keeps track of what versions even exist.

when you have versions.json file you have 3 options to publish it.
1. making pullrequest to main pckg-official index with you'r versions.json
2. asking unofficial-pckg index maintainer to publish your package
3. making you'r own index and adding you'r package to it.

how to make you'r own index? it's pretty simple
example of index.json
```json
PCKG's DISCOVERY SYSTEM IS STILL WORK IN PROGRESS
```

and that's all you need about publishing package!

> [!NOTE]
> Fun fact: