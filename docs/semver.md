## semver_parser.semver_to_table(semver_string)
- converts semver_string into table that contains release, build, major, minor, patch (easier for editing and comparing)
- **semver_string**: string ( for example: 0.0.0-release+build )

## semver_parser.semver_to_string(semver)
- converts semver to string ( {...} > "0.0.0-release+build" )
- **semver**: table ( semver table )

## semver_parser.is_valid(semver)
- checks if semver is valid
- **semver**: table ( semver table )

## semver_parser.is_greater_than(semver_a, semver_b)
- checks if semver_a is greater than semver_b ( semver_a > semver_b )
- **semver_a**: string ( for example: 0.0.0-release+build )
- **semver_b**: string ( for example: 0.0.0-release+build )

## semver_parser.is_less_than(semver_a, semver_b)
- checks if semver_a is less than semver_b ( semver_a < semver_b )
- **semver_a**: string ( for example: 0.0.0-release+build )
- **semver_b**: string ( for example: 0.0.0-release+build )

## semver_parser.is_equal(semver_a, semver_b)
- checks if semver_a is equal to semver_b ( semver_a == semver_b )
- **semver_a**: string ( for example: 0.0.0-release+build )
- **semver_b**: string ( for example: 0.0.0-release+build )

## semver_parser.is_[...]_tbl(semver_a, semver_b) same thing as counterpart without _tbl but for table format of semver
- ( semver_parser.is_greater_than_tbl, semver_parser.is_less_than_tbl, semver_parser.is_equal_tbl )

> [!NOTE]
> Fun fact: 