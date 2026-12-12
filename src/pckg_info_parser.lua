local parser = {}

parser.pckg = { -- parsers for packages
    [1]=function (pckg) -- format 1

        -- TO DO: add error handling -bluescreen
    
        local result = {}
        
        result.type = pckg["type"] or "app"
        result.note = pckg["note"] or ""
        result.version = pckg["version"] or "1.0.0-UNSPECIFIED"

        result.id = pckg["id"]
        if not result.id then
            return nil, "pckg doesn't contain id"
        end
        result.format = pckg["format"]

        local package_types_paths = {
            app = "/app/",
            lib = "/lib/",
        }


        local destinations = {
            package_root=fs.combine(package_types_paths[result.type], result.id)
        }

        
        result.package_root = destinations["package_root"]
        result.files = {}
        for _, file in ipairs(pckg["files"]) do
            table.insert(
                    result.files,
                    {
                        url=(pckg["base-url"] or "" )..file["url"],
                        path=fs.combine(destinations[pckg["destination"] or "package_root" ], file["path"]),
                        preserve=(file["preserve"] or false)
                    }
            )
        end
        return result
    end
}

--- parse package
function parser.parse_pckg(pckg)
    local func = parser.pckg[pckg.format]
    if not func then print("Couldn't parse package in "..pckg.format.." format") end
    return func(pckg)
end

return parser