# Replace a generated block in a file

Replaces the lines between `<!-- BEGIN name -->` and `<!-- END name
-->`.

## Usage

``` r
replace_block(path, name, lines, write = TRUE)
```

## Value

TRUE if the file changed (or would change, with `write = FALSE`).
