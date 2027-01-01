local parser = {}

parser.pckg = { -- parsers for packages
    [1]=function (pckg, args) -- format 1
        -- IDEA: add path overides (args.package_root, args.root_path) -bluescreen
    
        -- TO DO: add more comments
    
        local result = {}
        
        result.type = pckg["type"] or "app" -- type of package
        result.note = pckg["note"] or "" -- additonal notes
        result.version = pckg["version"] or "0.0.0-UNSPECIFIED" -- versions

        result.author = pckg["author"] or "UNKNOWN" -- author
        result.license = pckg["license"] or "UNKNOWN" -- license
        result.description = pckg["description"] or "" -- description

        result.id = pckg["id"] -- id
        if not result.id then -- if no id found, return nil (invalid package)
            return nil, "pckg doesn't contain id"
        end
        result.format = pckg["format"] -- there is no way this will be nil.

        local package_types_paths = { -- package types paths
            app = "/app/", -- path for app
            lib = "/lib/", -- path for library
        }


        local destinations = {
            package_root=fs.combine(package_types_paths[result.type], result.id), -- root directory of package ( example: /bin/package_a/.. )
            package_config=fs.combine("/config", result.id), -- config directory of package ( example: /config/package_a/.. )
            package_etc=fs.combine("/etc", result.id), -- etc directory of package ( example: /etc/package_a/.. )
            startup="/startup", -- to do: make custom startup function that runs startup file from packages in order ( for organisation purpose and managment)
            root="/", -- root directory. '/..'
        }

        
        result.package_root = destinations["package_root"] -- root folder of package
        result.reboot_required = pckg["reboot_required"] or false -- is reboot required?

        result.aliases = {} -- aliases of package
        -- {
        --      "alias_a":"/path/to/file"
        --}

        local base_url = (pckg["base-url"] or "" ) -- base_url.

        result.files = {} -- list of files
        -- {
        --      { "url":"https://base/url/plus/url/to/file.lua", "path":"/bin/package/file.lua", "checksum":"372598579", "preserve":false },
        --      { "url":"https://base/url/plus/url/to/file2.lua", "path":"/bin/package/file2.lua", "checksum":"264236790", "preserve":true }
        --}

        for _, file in ipairs(pckg["files"] or {}) do -- for every file
            local preserve = (file["preserve"] or false)
            local path = fs.combine(destinations[file["destination"] or "package_root" ], file["path"])
            local url = base_url..file["url"]
            local alias =  file["alias"] or false
            local checksum =  file["checksum"] or false
            if alias then -- if alias then add it to aliases
                result.aliases[alias] = path
            end
            
            if file["destination"]=="startup" or file[destinations]=="root" then
                preserve = false -- overide for startup and root, TODO: add this as setting in config
            end

            table.insert(
                    result.files,
                    {
                        url=url, -- url to file
                        path=path, -- path on local file system
                        checksum=checksum, -- checksum
                        preserve=preserve -- should file stay when package get removed?
                    }
            )
        end


        return result
    end
}

parser.repo = { -- parsers for repos
    [1]=function (repo, args) -- format 1
        local result = {}
        result.errors = {}
        -- TODO: improve this. + maybe separate this into parser.repo and parser.versions..

        result.format = repo.format -- get repo format
        result.id = repo.id or "" -- get repo id
        result.base_url = repo["base-url"] or "" -- get repo base-url
        
        local packages = {} -- list of packages
        for package_name, versions_url in pairs(repo.packages) do -- for every package in repo
            local versions = {} -- versions of package

            local versions_request = http.get(result.base_url..versions_url) -- make get request to versions.json
            if versions_request then -- if request worked
                local versions_content =  versions_request.readAll() -- read request
                versions_request.close() -- close request

                if not versions_content then -- if versions_content is missing
                    table.append(result.errors, versions_url)
                    goto repo_parsing_versions_skip_1
                end

                versions_content = textutils.unserialise(versions_content) -- json to lua object

                if not versions_content then -- if json error
                    table.append(result.errors, versions_url)
                    goto repo_parsing_versions_skip_1
                end
                if not versions_content["format"]==1 then -- if format is 'invalid' (remove this later)
                    return nil, "unsuported format"
                end
                
                for _, package_url in ipairs(versions_content["versions"]) do -- for every version (package.pckg) mentioned in versions.json
                    local package_request = http.get(package_url) -- makre get request to pckg file

                    if not package_request then -- if request error
                        table.append(result.errors, package_url)
                        goto repo_parsing_versions_skip_1
                    end

                    local package_content = package_request.readAll() -- read request
                    package_request.close() -- close request
                    
                    if not package_content then -- if pckg file is empty
                        table.append(result.errors, package_url)
                        goto repo_parsing_versions_skip_1
                    end

                    package_content = textutils.serialiseJSON(package_content) -- json to lua object
                    local package = parser.parse_pckg(package_content) -- parse pckg

                    versions[package.version] = package_url -- versions["1.0.0"] = https://link/to/package.pckg
                    
                end

                local latest = parser.semver.semver_to_table("0.0.0") -- latest version of package ( convert 0.0.0 into lua obj using semver.lua )
                
                for version, pckg_url in pairs(versions) do
                    local current_version = parser.semver.semver_to_table(version)
                    
                    if parser.semver.is_greater_than_tbl(current_version, latest) and ((not current_version.release) or current_version.release=="stable") then -- check if version is grater than latest if so, change the latest to current ( find latest version )
                        latest = version
                    end
                end

                versions.latest = latest
                -- example expected result:
                -- versions = {
                --    "0.0.0":"https://package/0.0.0.pckg"
                --    "1.0.0":"https://package/0.0.0.pckg"
                --    "2.1.0":"https://package/0.0.0.pckg"
                --    "2.2.0":"https://package/0.0.0.pckg"
                --    "2.3.0":"https://package/0.0.0.pckg"
                --    "2.4.0-dev":"https://package/0.0.0.pckg"
                --    "latest":"2.3.0"
                -- }

            else
                table.append(result.errors, versions_url)
                    goto repo_parsing_versions_skip_1
            end
        
            packages[package_name] = versions -- add package to list
            -- example expected result:
            -- packages = {
            --      "package_a":{...versions...}
            --      "package_b":{...versions...}
            --      "package_c":{...versions...}
            --}
            ::repo_parsing_versions_skip_1::
        end

        result.packages = packages

        return result
    end
}

--- parse package
function parser.parse_pckg(pckg)
    if not pckg.format then return nil, "invalid pckg" end
    local func = parser.pckg[pckg.format]
    if not func then return nil,"Couldn't parse package in "..pckg.format.." format" end
    return func(pckg)
end

--- parse repo
function parser.parse_repo(repo)
    if not repo.format then return nil, "invalid repo" end
    local func = parser.repo[repo.format]
    if not func then return nil,"Couldn't parse repo in "..repo.format.." format" end
    return func(repo)
end


return parser