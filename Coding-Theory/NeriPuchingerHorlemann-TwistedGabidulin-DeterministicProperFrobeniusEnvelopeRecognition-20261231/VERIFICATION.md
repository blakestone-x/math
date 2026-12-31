# Mathematical and source checks

Frozen main proof 9,471 bytes SHA-256 33c869409ab98f9b9c5f2a99dfcfa1fc69e00491dbb3b57a42a1f93f7df01417; gain-saturation delta 2,900 bytes SHA-256 af51613e56528015e9eb31603be4680152864127e2edbdc36042cd1dc7db6874. Main and delta independently reconstructed: all hook cases and exact exponent cover, Moore independence in union of L+1 consecutive shifts, unique generator line up to scalar, norm condition and shape recognition, source narrow duality, and sparse any-envelope graph rank/recognition. The algorithm does not assert all patterns saturate.

Primary source Neri–Puchinger–Horlemann-Trautmann LAA603 (2020) 418–469 DOI10.1016/j.laa.2020.06.014, actual arXiv1911.13059v2 §7 and Remark6.8, exact asks recognition with additional efficient criterion; Definition2.15, Proposition2.2, Lemma4.9, Theorem5.7 narrow dual, and Definition2.12/Remark2.14 norm family checked. Giuzzi–Zullo actual arXiv1904.03104v1 Thm3.2, citing earlier Theorem3.9, characterizes square MRD narrow codes k>2; credited. Puchinger–Rosenkilde–Sheekey arXiv1703.08093v2 multi twists and Puchinger–Renner–Wachter-Zeh arXiv1806.10055 Frobenius sums, Couvreur–Zappatore arXiv2305.01287 generator-based decoding/spaced twists, credited as adjacent structural methods. Gain-graph rank is classical Zaslavsky 1991 and prior companion; no generic rank-method novelty.

The exact arithmetic diagnostic imports check.py (finite field operations) and checks 742 short one-twist cases (arbitrary full-rank evaluation vectors, rectangular and square, char2/3, every hook for tested parameters) plus six multi-twist coverage cases. It computes sums and nullspaces by finite-field elimination and checks that the recovered line is the original line; all passed. Noncomputational proof independent.

Historical/rolling 90-day source and registry checks are recorded relative to these precise proper-envelope and narrow rectangular scopes, not general twisted-code recognition. Earlier related square criteria and decoding results explicitly credited.

Compilation twice clean pdfLaTeX, 5 pages, visual montage inspected.
