local semver_parser = {}

--- parse semver
function semver_parser.semver_to_table(semver_string)
    local result = {}

    -- semver contains: MAJOR.MINOR.PATCH-RELEASE+BUILD  ( 1.0.0-stable+0b1535af )
    -- pattern: "( %d+ ) %. ( %d+ ) %. ( %d+ )" major, minor, patch
    -- release: %+ ( %w+ )
    -- build: %- ( %w+ )


    local major, minor, patch = string.match(semver_string, "(%d+)%.(%d+)%.(%d+)")
    if not (major and minor and patch) then -- check if there is major, minor and patch
        return nil, "invalid semver string"
    end

    result.release = string.match(semver_string, "%-(%w+)") -- 0.0.0-XXX
    result.build = string.match(semver_string, "%+(%w+)") -- 0.0.0+xxx
    result.major = tonumber(major) -- X.0.0
    result.minor = tonumber(minor) -- 0.X.0
    result.patch = tonumber(patch) -- 0.0.X

    return result -- return
end


function semver_parser.semver_to_string(semver)
    if not semver_parser.is_valid(semver) then -- check if semver is valid
        return nil, "invalid semver"
    end

    local result = tostring(semver.major).."."..tostring(semver.minor).."."..tostring(semver.patch)
    if semver.release then
        result = result.."+"..semver.release
    end
    if semver.build then
        result = result.."-"..semver.build
    end

    return result -- return
end


--- check if semver is valid
function semver_parser.is_valid(semver)
    if type(semver)=="table" and type(semver.major)=="number" and type(semver.minor)=="number" and type(semver.patch)=="number" then -- check if semver is table that contains major, minor, patch as number
        return true
    end
    return false
end

function semver_parser.is_greater_than(semver_a, semver_b)
    return semver_parser.is_greater_than_tbl(semver_parser.semver_to_table(semver_a), semver_parser.semver_to_table(semver_b))
end

function semver_parser.is_less_than(semver_a, semver_b)
    return semver_parser.is_less_than_tbl(semver_parser.semver_to_table(semver_a), semver_parser.semver_to_table(semver_b))
end

function semver_parser.is_equal(semver_a, semver_b)
    return semver_parser.is_equal_tbl(semver_parser.semver_to_table(semver_a), semver_parser.semver_to_table(semver_b))
end

-- check if semver_a is greater than semver_b
function semver_parser.is_greater_than_tbl(semver_a, semver_b)
    if not (semver_parser.is_valid(semver_a) and semver_parser.is_valid(semver_b)) then -- check if semver_a and semver_b is valid
        return nil, "invalid semver"
    end

    if semver_a.major ~= semver_b.major then -- if major isn't same: compare.
        return semver_a.major > semver_b.major
    end
    
    if semver_a.minor ~= semver_b.minor then -- if minor isn't same: compare.
        return semver_a.minor > semver_b.minor
    end

    return semver_a.patch > semver_b.patch -- is patch_a bigger?
end


-- check if semver_a is less than semver_b
function semver_parser.is_less_than_tbl(semver_a, semver_b)
    if not (semver_parser.is_valid(semver_a) and semver_parser.is_valid(semver_b)) then -- check if semver_a and semver_b is valid
        return nil, "invalid semver"
    end

    if semver_a.major ~= semver_b.major then -- if major isn't same: compare.
        return semver_a.major < semver_b.major
    end
    
    if semver_a.minor ~= semver_b.minor then -- if minor isn't same: compare.
        return semver_a.minor < semver_b.minor
    end

    return semver_a.patch < semver_b.patch -- is patch_a smaller?
end


-- check if semver_a is equal than semver_b
function semver_parser.is_equal_tbl(semver_a, semver_b)
    if not (semver_parser.is_valid(semver_a) and semver_parser.is_valid(semver_b)) then -- check if semver_a and semver_b is valid
        return nil, "invalid semver"
    end

    
    return semver_a.major == semver_b.major and
           semver_a.minor == semver_b.minor and
           semver_a.patch == semver_b.patch
end




return semver_parser