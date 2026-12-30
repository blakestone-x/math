# Multiple-originator broadcasting on split graphs

We extend the [exact polynomial single-originator algorithm](https://github.com/blakestone-x/math/tree/782733cd5f15a8da87f273da06cf77e2456e4929/Graph-Algorithms/EgamiEtAl-TelephoneBroadcast-AllSplitGraphs-PolynomialExactRecognition-MinCostOptimalLoadFaces-20261230) to multiple-originator instances with arbitrarily many clique-side originators and fixed independent-side originator count \(r\).

The constructive algorithm runs in \((n+1)^{O(2^r)}\) time and is thus XP in \(r\) for the specified split partition. It is polynomial for any constant number of independent-side originators, even with an unbounded number in the clique. The general multiple-originator case remains NP-hard.

[Paper (PDF)](manuscript.pdf) · [TeX source](manuscript.tex) · [Exact checker](verify.py) · [Checker log](checker.log) · [Verification](VERIFICATION.md)
