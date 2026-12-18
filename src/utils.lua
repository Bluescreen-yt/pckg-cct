local utils = {}
utils.config = {}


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
    if (utils.config.print_level or -1)<level then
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
            
        
    end
end



return utils