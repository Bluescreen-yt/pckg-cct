local utils = {}
utils.config = {}


-- levels enum
utils.pp_levels = {
    verbal=0,
    print=1,
    error=2,
    success=3,
    warning=4
}





-- print on verbal level
function utils.print_verbal(...)
    utils.pretty_print(utils.pp_levels.verbal, ...)
end


utils.pp = {
    [utils.pp_levels.verbal]={colors.gray, "*"},
    [utils.pp_levels.print]={colors.white, ">"},
    [utils.pp_levels.error]={colors.red, "X"},
    [utils.pp_levels.success]={colors.lime, "~"},
    [utils.pp_levels.warning]={colors.orange, "!"}
}



function utils.pretty_print(level, ...)
    if (utils.config.print_level or -1)<level then
        local color, icon = table.unpack(utils.pp[level] or utils.pp["error"])

        local prefix = "[ "..icon.." ] "

        print(prefix, ...)
    end
end



return utils