local semver = require('../app/pckg/semver')

local semver_a = semver.semver_to_table("0.0.0")
local semver_b = semver.semver_to_table("1.0.0")
local semver_c = semver.semver_to_table("2.0.0")
local semver_d = semver.semver_to_table("0.1.0")
local semver_e = semver.semver_to_table("0.2.0")
local semver_f = semver.semver_to_table("0.0.1")
local semver_g = semver.semver_to_table("0.0.2")

local semver_h = semver.semver_to_table("6.9.5")
local semver_i = semver.semver_to_table("6.9.5")

local semver_j = semver.semver_to_table("1.2.3")
local semver_k = semver.semver_to_table("3.2.1")


assert(semver.is_less_than(semver_b,semver_c)==true, "a should be greater than b")
assert(semver.is_less_than(semver_d,semver_e)==true, "c should be greater than d")
assert(semver.is_less_than(semver_f,semver_g)==true, "e should be greater than f")

assert(semver.is_greater_than(semver_c,semver_b)==true, "b should be less than a")
assert(semver.is_greater_than(semver_e,semver_d)==true, "d should be less than c")
assert(semver.is_greater_than(semver_g,semver_f)==true, "f should be less than e")

assert(semver.is_equal(semver_h,semver_i)==true, "h and i should be the same")
assert(semver.is_equal(semver_j,semver_k)==false, "j and k should not be the same")

print("semver is alright!")