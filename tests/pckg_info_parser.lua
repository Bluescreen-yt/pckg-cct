local pckg = require("/app/pckg/main")
pckg.require_modules()
local pckg_info_parser = pckg.pckg_info_parser
pckg_info_parser.parse_repo()

local file = fs.open('/tests/example_package.json', "r")
local content = textutils.unserialiseJSON(file.readAll())
file.close()
local package_test1 = pckg_info_parser.parse_pckg(content)
assert(package_test1.id=="test","inccorect id")
assert(package_test1.format==1,"inccorect format")
assert(type(package_test1.files)=="table","inccorect files")
assert(#package_test1.files==8,"inccorect files (count)")
print("pckg_info_parser is okay")