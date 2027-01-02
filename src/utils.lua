local utils = {}
utils.config = {}

-- used for calling hooks from table
function utils.call_hook(hooks, hook_name, ...)
    if not type(hooks)=="table" then
        return nil, "hooks is not table"
    end

    local func = hooks[hook_name]
    if ( not func ) or type(func)~="function" then -- check if hook exists
        return nil, "hook not found"
    end

    return func(...) -- run the hook with args
end

-- levels enum
utils.pp_levels = {
    verbal=0,
    print=1,
    success=2,
    warning=3,
    error=4,
    error_code=5,
}

-- print on verbal level
function utils.print_verbal(...)
    utils.pretty_print(utils.pp_levels.verbal, ...)
end

-- print on verbal level
function utils.print_normal(...)
    utils.pretty_print(utils.pp_levels.print, ...)
end

-- print on verbal level
function utils.print_error(...)
    utils.pretty_print(utils.pp_levels.error, ...)
end

-- print on verbal level
function utils.print_success(...)
    utils.pretty_print(utils.pp_levels.success, ...)
end

-- print on verbal level
function utils.print_warning(...)
    utils.pretty_print(utils.pp_levels.warning, ...)
end

-- print on verbal level
function utils.print_error_code(...)
    utils.pretty_print(utils.pp_levels.error_code, ...)
end


-- data for pretty print
utils.pp = {
    [utils.pp_levels.verbal]={colors.cyan, "*"}, -- verbal
    [utils.pp_levels.print]={colors.lightGray, ">"}, -- print
    [utils.pp_levels.error]={colors.red, "X"}, -- red
    [utils.pp_levels.success]={colors.lime, "~"}, -- succes
    [utils.pp_levels.warning]={colors.orange, "!"}, -- warning
    [utils.pp_levels.error_code]={colors.red, "ERROR CODE"}, -- error code
}



function utils.pretty_print(level, ...)
    if (utils.config.print_level or -1)<=level then
        local original_bg = term.getBackgroundColor()
        local original_fg = term.getTextColor()

        local msg_color, icon = table.unpack(utils.pp[level] or utils.pp["error"])

        local prefix = "[ "..icon.." ]"
        local sufix = " "..table.concat({...}, " ")
        local full = prefix..sufix

        local fg = string.rep(colors.toBlit(colors.white), #full)
        local bg = string.rep(colors.toBlit(msg_color), #prefix)..string.rep(colors.toBlit(colors.gray), #sufix)

        -- print(fg)
        -- print(bg) -- IGNORE just for tests
        -- print(full)

        term.blit(full, fg, bg) print() -- write in color + add new line
        if level==utils.pp_levels.error_code then
            print("PLEASE REPORT THIS ERR CODE TO GITHUB ISSUES ON PCKG-CCT")
        end
        
    end
end


function utils.checksum_from_string(args) -- args: named arguments
    utils.print_verbal("calculating checksum..")
    local content = args.content
    local prime_numbers = args.prime_numbers or {389,191,227,1019,197,73,1153,2,151,101} -- prime numbers
    local prime_index = args.prime_index or 1 -- starting index
    local strating_checksum = args.strating_checksum or 15359 -- starting checksum value
    local checksun_limit = args.checksun_limit or 99999999 -- starting checksum value
    local return_as_hex = true -- return value as hex
    local ensure_fixed_character_number = true -- return value has same count of characters as checksum_limit
    
    prime_index = ( (prime_index-1) % #prime_numbers ) + 1 -- make prime_index valid

    if not content then utils.print_error("content is missing") return nil, "No content specified" end -- check if content is specified

    local checksum = strating_checksum
    for character in string.gmatch(content, ".") do -- for every character
        local character_number = string.byte(character) + prime_numbers[prime_index] -- get char code
        checksum = (checksum*prime_numbers[prime_index])%checksun_limit

        prime_index = ( (prime_index) % #prime_numbers ) + 1 -- make prime_index valid + add 1

        checksum = checksum + character_number*prime_numbers[prime_index]

        prime_index = ( (prime_index) % #prime_numbers ) + 1 -- make prime_index valid + add 1

        checksum = checksum%checksun_limit

        utils.print_verbal("step. current checksum: "..checksum.." char code: "..character_number.." current prime number: "..prime_numbers[prime_index])
    end

    if ensure_fixed_character_number then
        checksum = checksum*(  10^(#tostring(checksun_limit)-#tostring(checksum))  )
    end

    utils.print_success("checksum: "..checksum)
    
    if return_as_hex then
        local hex = string.format("%x", checksum)
        utils.print_success("as hex: "..hex)
        return hex
    end

    return checksum
end

return utils