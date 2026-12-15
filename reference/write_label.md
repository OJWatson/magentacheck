# Write and read the stored tables for one label

Write and read the stored tables for one label

## Usage

``` r
write_label(tabs, label, meta, root = mc_root())

read_label(label, what = "reps", root = mc_root())
```

## Arguments

  - tabs:
    
    Output of `collect_runs()`.

  - label:
    
    Directory name under `data/`, e.g. `ms-3.0.0` or `magenta-8a3e5ed`.

  - meta:
    
    Named list written to `meta.yml` (versions, sha, N, years, source).

  - what:
    
    One of `reps`, `timeseries`, `runs`.

## Details

`label` may be several labels, as `latest_label()` gives them: the first
holds the whole grid and each later one, holding only some groups
(`groups` in its `meta.yml`), replaces those groups' scenarios.
