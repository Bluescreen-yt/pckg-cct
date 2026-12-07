local parser = {}

parser.source_file = { -- parsers for sources file
    [1]=function (source) -- format 1
        local result = {}
        result.name = source.name
        result.packages = {}
        for _, package in ipairs(source.packages) do
            table.insert(source["base-url"]..package)
        end
        return result
    end
}

parser.versions = { -- parsers for versions file
    [1]=function (source) -- format 1
        local result = {}
        result.versions = {}
        for _, version in ipairs(source.packages) do
            table.insert(source["base-url"]..version)
        end
        return result
    end
}
parser.pckg = { -- parsers for packages
    [1]=function (source) -- format 1
        local result = {}

        result.versions = {}
        for _, version in ipairs(source.packages) do
            table.insert(source["base-url"]..version)
        end
        return result
    end
}


--- parse source file
function parser.parse_source_file(source)
    local func = parser.source_file[source.format]
    if not func then print("Couldn't parse source in "..source.format.." format") end
    return func()
end

--- parse pckg versions
function parser.parse_versions(pckg_versions)
    local func = parser.versions[pckg_versions.format]
    if not func then print("Couldn't parse versions list in "..pckg_versions.format.." format") end
    return func()
end

--- parse package
function parser.parse_pckg(pckg)
    local func = parser.versions[pckg.format]
    if not func then print("Couldn't parse versions list in "..pckg.format.." format") end
    return func()
end

return parser