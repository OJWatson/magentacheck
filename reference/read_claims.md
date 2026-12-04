# Read the claims register

Each claim has `id`, `section`, `claim`, `criterion` and a `test` that
says how it is measured. `status` may be set by hand to `open`
(criterion met, something material unresolved), in which case `note` is
required. A `report` test has no criterion: the claim is measured and
shown, not tested, and needs a `note` saying why.

## Usage

``` r
read_claims(path = file.path(mc_root(), "claims.yml"))
```

## Arguments

  - path:
    
    Path to `claims.yml`.
