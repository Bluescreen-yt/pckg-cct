local pckg = {} --- pckg

-- info about pckg
pckg.version = "1.0.0" --- pckg version
 
-- modules
pckg.utils = require("utils") --- utils module
pckg.const = require("const") --- const module
pckg.pckg_info_parser = require("pckg_info_parser") --- pckg_info_parser module

if not pckg.utils then error("utils.lua not found!!!") end
if not pckg.const then error("const.lua not found!!!") end
if not pckg.pckg_info_parser then error("pckg_info_parser.lua not found!!!") end

-- registry
pckg.registry = {} --- contains all avalible packages

-- config
pckg.config = {} --- config
pckg.config.root = "/" --- root path


--- crawls sources
function pckg._crawl_source(url)
    local source_http = http.get(url) -- make get request
    if not source_http then print("COUDLN'T REQUEST '"..url.."'!!! ") return end -- check if https request was valid
    local source_content = source_http.readAll() -- save the contents of request
    source_http.close() -- close the http request

    local packages = pckg.pckg_info_parser.parse_source_file(textutils.unserializeJSON(source_content)) -- parse source file (core.json)
    if not packages then print("Couldn't get list of packages") return end
    packages = packages.packages -- get list of urls for packages
    local crawlers = {} -- crawlers
    
    for _, versions_url in ipairs(packages) do -- for every package
        table.insert(crawlers, function ()
            local versions_http = http.get(versions_url)
            if not versions_http then print("Error getting "..versions_url) return end
            local versions_content = versions_http.readAll()
            versions_http.close()

            local versions = pckg.pckg_info_parser.parse_versions(textutils.unserializeJSON(versions_content)) -- versions.json
            for _, version_url in ipairs(versions) do
                local version_http = http.get(version_url)
                if not version_http then print("Error getting "..version_url) return end
                local version_content = version_http.readAll() -- pckg.json
                version_http.close()

                local pckg_data = pckg.pckg_info_parser.parse_pckg(textutils.unserializeJSON(version_content))
                if not pckg.registry[pckg_data.name] then pckg.registry[pckg_data.name] = {} end

                pckg.registry[pckg_data.name][pckg_data.version_number] = version_url -- save to registry
                
            end
        end)
    end

    parallel.waitForAll(table.unpack(crawlers))
end


--- syncs registry
function pckg.sync_registry()
    -- sources.txt -> versions.json -> pckg.json

    pckg.registry = {}
    local sources_file = fs.open("/etc/pckg/sources.txt", 'r')
    local crawlers = {}

    while true do
        local source = sources_file.readLine()
        if not source then break end
        table.insert(crawlers, function() pckg._crawl_source(source) end)
    end
    sources_file.close()

    parallel.waitForAll(table.unpack(crawlers))

end



--- requires package ( usefull for libs )
function pckg.require(package)
    
end

--- requires package ( usefull for libs )
function pckg.require(package)
    
end

--- requires package ( usefull for libs )
function pckg.require(package)
    
end

--- requires package ( usefull for libs )
function pckg.require(package)
    
end



return pckg