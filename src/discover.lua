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









return discover