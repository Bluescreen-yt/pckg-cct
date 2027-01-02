local discover = {}

function discover._crawl_repo_from_url(url)
    local http_request = http.get(url)
    if not http_request then
        return nil, "couldn't make request"
    end
    
    local content = http_request.readAll()
    if (not content) or #content==0 then
        return nil, "content is empty"
    end

    content = textutils.unserialiseJSON(content)
    if not content then
        return nil, "invalid json"
    end

    local repo = discover.pckg_info_parser.parse_repo(content)
end


function discover.find_package_by_id(id)

end

function discover.get_cached_registry()
    if not fs.exists("etc/pckg/registry.json") then
        return nil, "no cached registry"
    end
    local cached_registry_file = fs.open("etc/pckg/registry.json", "r")
    local cached_registry = cached_registry_file.readAll()
    cached_registry_file.close()
    cached_registry = textutils.unserialiseJSON(cached_registry)
    if not cached_registry then
        return nil, "json error"
    end
end



return discover