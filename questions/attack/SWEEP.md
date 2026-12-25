# Mechanical sweep of the published list, 25 December 2026

Run by the coordinator over all 108 admitted entries, eight days after publication.
Three checks: do the links resolve, do the pinned software versions exist, and does the
`(seen: ...)` tag on each source match what the machine could actually have opened.

## Links

288 distinct URLs across the 108 entries.

| | |
|---|---|
| resolve (HTTP 200) | 71 |
| exist but the proxy refuses the HTML interface (github.com) | 23 |
| **dead (HTTP 404) on a reachable host** | **2** |
| on a host this container cannot reach, so untested | 192 |

133 distinct hosts are refused here, so **this check covers 96 of 288 links**. The rest are
untested, not confirmed.

The two dead links are both in **CODE-12**, and both are cited `(seen: page)` with "branch
main, read 2026-12-17":

- `raw.githubusercontent.com/arcprize/docs/main/arc-prize-2026.mdx` — 404. The file does
  exist in that repository, at `tools/ARC-AGI-3-Kaggle-Starter/arc-prize-2026.mdx`.
- `raw.githubusercontent.com/arcprize/docs/main/methodology.mdx` — 404. No file of that
  name exists anywhere in the repository; its 67 files were listed to check.

The repository itself is live (`README.md` returns 200), and the entry's own note for the
second source correctly says the April change is in `changelog.mdx`, which does exist, at
`community/changelog.mdx`. So the author knew the repository. Whether the pages were read
at a different path and the URL written down wrong, or never fetched at all, cannot be
settled from here. Either way the citation as published does not resolve, and for the
second one there is no file it could resolve to.

## Pinned software versions

Nine entries pin a named package or dataset at a version. Eight exist. One does not:

- **LAW-01** pins `policyengine-us==2.235.2`. PyPI has 2.235.0 and 2.235.1 and 2.235.4,
  all uploaded on 17 December 2026, and nothing between; 2.235.2 and 2.235.3 are in the
  project's own CHANGELOG with that date but were never published. The entry's Known is
  right that the version "was on the main branch"; its Checker, which says "anyone
  installs `policyengine-us==2.235.2`", cannot be followed by anyone, ever.
- Verified present: `matbench 0.6`, `openfisca-france 177.1.9`, `AI-WQ-package 3.32`
  (3.37 is current, so the pin still resolves), and the GitHub-hosted `st2022 1.4`,
  `modelvshuman 0.1`, Catala and CRUST-bench pins, which are not on PyPI by design.

## The "seen" tags

Every source line carries `(seen: page)`, `(seen: search)` or `(seen: memory)` — what the
writer or referee actually looked at. 399 source lines: 202 `page`, 196 `search`,
1 `memory`.

The useful test: a source tagged `page` on a host this container has never been able to
reach would mean nobody opened it. **There are none.** All 202 `page` citations are either
an arXiv identifier (98, readable through the permitted arXiv mirror) or a URL on exactly
the three hosts that are reachable: raw.githubusercontent.com (79), github.com (23, each
repository verified to exist through the raw interface), storage.googleapis.com (2).

The `search` tags are the mirror image: their URLs sit overwhelmingly on refused hosts —
PMC, Wikipedia, NCBI, bioRxiv, Nature, physicsworld — which is exactly where a citation
that was only ever seen in a search summary should sit.

So the honesty discipline held: 202 of 202 on host class, 200 of 202 on actual resolution,
both exceptions in CODE-12.
