# Research progress

Weekly research output index, cumulative index snapshot [2effcea8](https://github.com/blakestone-x/math/tree/2effcea84bebf02202d97f3a66ed195068c89a3c), December 31, 2026, 23:54 UTC.

| ISO week starting | Indexed math packets | Packets with a directly indexed formal-proof link | Index |
| :--- | ---: | ---: | ---: |
| 2026-12-21 | 271 | 9 | 280 |
| 2026-12-28 (partial) | 2,093 | 223 | 2,316 |

One index point per distinct dated mathematical research packet and one additional point for a directly indexed formal-proof link. This measures indexed research output, not unique solved conjectures, independently accepted results, or the number of theorem statements. Groups of related work can span multiple packets. The date is the dated directory label, not an independently established first-publication date. Earlier comparable coverage is unavailable, not zero. All parallel math contributors are included.

## Reproduction

At the [December 30 baseline](https://github.com/blakestone-x/math/tree/979169242767d3f048986238965431c2b4c780cf), [December 31 15:14 UTC snapshot](https://github.com/blakestone-x/math/tree/604ada1acc83b44803cab0609f6b68e5a20833ff), and latest pin above, extract Markdown link URLs from these files:

- README.md
- RELEASE-INDEX.md
- TOP-RESULTS.md
- REVIEW-FIRST-20261229.md
- RESEARCH-CATALOG.md
- SCOREBOARD.md
- RESEARCH_LEDGER.md
- RESEARCH-TIMELINE-2026-12-26-28.md
- KELVIN-RESEARCH-INDEX.md

Normalize relative links and repository blob/tree URLs, URL-decode, remove fragments, and exclude outside URLs. Select the first dated directory below a mathematical subject, including the nested ConditionalCorollaries category and Papers/Breakthrough-Mission; omit notes, review, verification-only, audit-only, and science directories. A dated element has an ISO compact or hyphenated YYYYMMDD or YYYY-MM-DD date bounded by a hyphen, underscore, or the ends of a directory name. Collapse descendants into their first dated root and deduplicate across indexes. Count a root as having a directly indexed formal-proof link only when a linked descendant has a Lean directory segment or .lean filename. Group by Monday-start week of the directory date.

For cumulative refreshes, union the dated packet roots across the baseline and every subsequent pinned census, taking the logical OR of formal-link flags. Reusing all nine files at these three immutable pins independently reproduces the table. Do not use only the latest indexes: that would drop previously captured roots. New indexing can expose older packets; the figures are not a count of discoveries made since the preceding snapshot. An additional older December 25 entry is now indexed.
