local utils = require("../app/pckg/utils")
utils.pretty_print(0, "a")
utils.pretty_print(1, 14, "afsdf")
utils.pretty_print(2, "aaaaaaaaaaa")
utils.pretty_print(3, "abcdef", 324, "2435")
utils.pretty_print(4, "testttt", 25235, 235, "a")
utils.pretty_print(5, "blah blah bleh bleh", 263, "235", "ahahahhha")


local content = "testing checksum"
local a = utils.checksum_from_string{content=content}
assert(a==utils.checksum_from_string{content=content}, "CHECKSUM SHOULD RETURN SAME VALUE WHEN GIVING THE SAME CONTENT")
assert(a~=utils.checksum_from_string{content="Testing checksum lol"}, "CHECKSUM SHOULD NOT RETURN SAME VALUE WHEN GIVINNG DIFFRENT CONTENT")

print("utils is alright")