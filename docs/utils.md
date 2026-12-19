


## utils.print_verbal(...)
- prints message as verbal




## utils.pretty_print(level, ...)
- prints message as level given in `level` argument ( check: utils.pp_levels )



## utils.checksum_from_string{content, prime_numbers, prime_index, strating_checksum, checksun_limit, return_as_hex, ensure_fixed_character_number}
- returns checksum of string provided
- **content**: the string to generate checksum from
- **prime_numbers**: list of prime numbers to choose from
- **prime_index**: starting index that points to number in prime numbers 
- **strating_checksum**: starting value
- **checksun_limit**: limit for checksum
- **return_as_hex**: if true, returns value as hex string
- **ensure_fixed_character_number**: if true, makes sure the checksum returned is same lenght as checksum_limit

> [!NOTE]
> Fun fact: pckg was originaly made in only single file, the main.lua file contained 830 lines of code, right before 4th rewrite main.lua .