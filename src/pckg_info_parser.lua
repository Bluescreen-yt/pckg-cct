local parser = {}

parser.pckg = { -- parsers for packages
    [1]=function (pckg, args) -- format 1
        -- IDEA: add path overides (args.package_root, args.root_path) -bluescreen
    
        -- TO DO: add more comments
    
        local result = {}
        
        result.type = pckg["type"] or "app"
        result.note = pckg["note"] or ""
        result.version = pckg["version"] or "0.0.0-UNSPECIFIED"

        result.author = pckg["author"] or "UNKNOWN"
        result.license = pckg["license"] or "UNKNOWN"
        result.description = pckg["description"] or ""

        result.id = pckg["id"]
        if not result.id then
            return nil, "pckg doesn't contain id"
        end
        result.format = pckg["format"] -- there is no way this will be nil.

        local package_types_paths = {
            app = "/app/",
            lib = "/lib/",
        }


        local destinations = {
            package_root=fs.combine(package_types_paths[result.type], result.id),
            package_config=fs.combine("/config", result.id),
            package_etc=fs.combine("/etc", result.id),
            startup="/startup", -- to do: make custom startup function that runs startup file from packages in order ( for organisation purpose and managment)
            root="/",
        }

        
        result.package_root = destinations["package_root"] -- root folder of package
        result.reboot_required = pckg["reboot_required"] or false

        result.aliases = {}

        local base_url = (pckg["base-url"] or "" )

        result.files = {}
        for _, file in ipairs(pckg["files"] or {}) do
            local preserve = (file["preserve"] or false)
            local path = fs.combine(destinations[file["destination"] or "package_root" ], file["path"])
            local url = base_url..file["url"]
            local alias =  file["alias"] or false
            local checksum =  file["checksum"] or false
            if alias then
                result.aliases[alias] = path
            end
            
            if file["destination"]=="startup" or file[destinations]=="root" then
                preserve = false -- overide for startup and root, to-do: add this as setting in config
            end

            table.insert(
                    result.files,
                    {
                        url=url,
                        path=path,
                        checksum=checksum,
                        preserve=preserve
                    }
            )
        end


        return result
    end
}

parser.repo = { -- parsers for repos
    [1]=function (repo, args) -- format 1
        local result = {}
        result.errors = {} -- TODO: add more comments

        result.format = repo.format
        result.id = repo.id or ""
        result.base_url = repo["base-url"] or ""
        
        local packages = {}
        for package_name, versions_url in pairs(repo.packages) do
            local versions = {}

            local versions_request = http.get(versions_url)
            if versions_request then
                local versions_content =  versions_request.readAll()
                if not versions_content then
                    table.append(result.errors, versions_url)
                    goto repo_parsing_versions_skip_1
                end
                versions_content = textutils.unserialise(versions_content)
                if not versions_content then
                    table.append(result.errors, versions_url)
                    goto repo_parsing_versions_skip_1
                end
                
                for _, package_url in ipairs(versions_content["versions"]) do
                    local package_request = http.get(package_url)
                    if not package_request then
                        table.append(result.errors, package_url)
                        goto repo_parsing_versions_skip_1
                    end
                    local package_content = package_request.readAll()
                    if not package_content then
                        table.append(result.errors, package_url)
                        goto repo_parsing_versions_skip_1
                    end
                    package_content = textutils.serialiseJSON(package_content)
                    local package = parser.parse_pckg(package_content)
                    versions[package.version] = package_url -- versions["1.0.0"] = https://link/to/package.pckg
                    
                end

                local latest = "0.0.0"
                
                for version, pckg_url in pairs(versions) do
                    if parser.semver.is_greater_than(version, latest) then -- find latest version
                        latest = version
                    end
                end

                versions.latest = latest

            else
                table.append(result.errors, versions_url)
                    goto repo_parsing_versions_skip_1
            end
        
            packages[package_name] = versions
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