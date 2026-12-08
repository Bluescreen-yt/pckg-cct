local utils = {}

-- print on verbal level
function utils.print_verbal(...)
    if utils.config and utils.config.verbal then
        print(...)
    end
end


return utils