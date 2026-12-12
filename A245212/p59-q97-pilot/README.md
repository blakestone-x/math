# Verified initial A245212 (59,97) prefix

The [finite reduction](../p59-q97-preflight/README.md) splits the near family into 932 ordered prefixes. This exact selector excludes **only** the prefix with exponent 1 on 59. The six disjoint (97 exponent, shifted last exponent) ranges are (11,19–21), (17,12), (18,12), (19,12), (20,11–12), and (21,11–12). Across all ten rays, nine recover 101 and fail the necessary mod-101 test, and one recovers 102, which is composite. A separate direct weighted-divisor-sum calculation independently agrees; no candidate reached a last power or a signed equality check. The other 931 prefixes were not checked here.

Replay: `timeout -k 1 45 node --max-old-space-size=64 verify.js 59,1 < bounds.ndjson`. The canonical two-line receipt removes machine-specific elapsed time and RSS from both output objects.
