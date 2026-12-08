local pckg = {} --- pckg

-- info about pckg
pckg.version = "1.0.0" --- pckg version
 
-- modules
pckg.utils = require("utils") --- utils module
pckg.const = require("const") --- const module
pckg.pckg_info_parser = require("pckg_info_parser") --- pckg_info_parser module
pckg.registry = require("registry") --- registry module
pckg.config = require("config") --- config module

if not pckg.utils then error("utils.lua not found!!!") end
if not pckg.const then error("const.lua not found!!!") end
if not pckg.pckg_info_parser then error("pckg_info_parser.lua not found!!!") end
if not pckg.config then error("config.lua not found!!!") end

-- to do: replace this with for loop -bluescreen

pckg.utils.config = pckg.config -- add config to utils

--- download files
--- @param files table
function pckg._download_files(files, wait_between_files, retries, wait_between_tries)
    retries = retries or 3
    wait_between_tries = wait_between_tries or 5
    wait_between_files = wait_between_files or 0

    local downloaded_files = {} -- succesfuly downloaded files
    local errors = {} -- broken files / failed

    pckg.utils.print_verbal("Downloading files...")
    for _, file in ipairs(files) do
        local try_again = retries

        while try_again>0 do -- simple retry system
            try_again = try_again-1

            local url = file["url"] -- url to file ( example: https://raw.github.com/user/smth/head/main/smth/main.lua )
            local path = file["path"] -- path to file ( example: /lib/smth/main.lua )
            local http_request = http.get(url) -- make http get request
            local failed = false -- did this try failed?
            local http_content

            pckg.utils.print_verbal("- downloading file: "..path.." from url: "..url)

            if not http_request then
                failed = true
                pckg.utils.print_verbal(">  FAILED HTTP REQUEST")
                goto file_download_failed
            end -- if request is empty, skip

            http_content = http_request.readAll() -- read request result
            http_request.close() -- close http request

            if not http_content then 
                failed = true
                pckg.utils.print_verbal(">  EMPTY RESULT")
                goto file_download_failed
            end -- if http_content is empty, skip

            pckg.utils.print_verbal(">  file downloaded succesfuly")
            downloaded_files[path] = http_content -- save the file in table
            try_again = 0
            
            ::file_download_failed:: -- skip incase couldn't download  file

            if try_again>0 then
                pckg.utils.print_verbal(">  WAITING: "..wait_between_tries.." SECONDS")
                sleep(wait_between_tries)
                pckg.utils.print_verbal(">  RETRYING...")
            else
                if failed then
                    pckg.utils.print_verbal(">  FAILED! OUT OF ATTEMPTS")
                    table.insert(errors, file)
                end
                pckg.utils.print_verbal(">  WAITING: "..wait_between_files.." SECONDS")
                sleep(wait_between_files)
            end
        end
    end

    return downloaded_files, errors
end

--- writes files
--- @param files table
function pckg._write_files(files)

    pckg.utils.print_verbal("writing files...")
    for path, content in pairs(files) do
        pckg.utils.print_verbal("- writing file: "..path)
        local file = fs.open(path, "w")
        file.write(content)
        file.close()
        pckg.utils.print_verbal(">  file writen succesfuly")
    end
end


--- install package from pckg.json
--- @param package table
function pckg.install_from_pckg(package, wait_between_files, retries, wait_between_tries)
    local files, err = pckg._download_files(package.files, wait_between_files, retries, wait_between_tries) -- download files

    if #err>0 then -- check for errors
        if pckg.config.verbal then -- error msg
            print("There was error downloading files, aborting.") -- no need for utils.print_verbal cuz we alreay checked for config.verbal
            print("Failed to download:")
            for _, file in ipairs(err) do
                print('> '..file["path"]..' from url: '..file["url"])
            end
        end

        return err -- return errors
    end

    pckg._write_files(files) -- install downloaded files
    pckg.registry.register_installed(package) -- register package

end

-- TEST CODE
local file = fs.open('tests/example_package.json', "r")
local content = textutils.unserialiseJSON(file.readAll())
file.close()
pckg.install_from_pckg(pckg.pckg_info_parser.parse_pckg(content))

return pckg