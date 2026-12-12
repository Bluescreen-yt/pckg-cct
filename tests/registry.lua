local registry = require("../app/pckg/registry")

registry.register_installed({id="test"})
assert(registry.get_installed_by_id("test").id == "test", "get_installed_by_id DID NOT RETURN VALID RESULT")
assert(registry.check_if_installed("test"), "check_if_installed DID NOT RETURN VALID RESULT")
assert(#registry.get_list_installed_packages()==1 and registry.get_list_installed_packages()[1]=="test", "get_list_installed_packages DID NOT RETURN VALID RESULT")
registry.remove_installed("test")
assert(#registry.get_list_installed_packages()==0 and not registry.check_if_installed("test"), "remove_installed DID NOT REMOVE THE PACKAGE FROM REGISTRY")

print("No errors found")