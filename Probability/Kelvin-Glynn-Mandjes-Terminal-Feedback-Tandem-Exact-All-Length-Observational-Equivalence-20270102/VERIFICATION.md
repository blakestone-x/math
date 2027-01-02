# Verification and prior record

## Exact mathematical scope

Stable terminal-feedback FCFS exponential tandem, Poisson input at first only, iid exit mark q, tail reentry at first. For m≥2 exact matched and unmatched equivalence classes (m,λ,q,unordered μ multiset). For m=1 matched individually identifies q and μ (internal prior #1302); unmatched exactly λ and qμ. Permutation invariance from empty extends to arbitrary independent locally finite external input and shared causal terminal routing rule. No generic internal-routing theorem or finite-sample guarantee.

## Analytic checks

- Classical independent Poisson service-clock coupling: Tsoucas–Walrand 1987 primary §2.2–2.3 reflected walks, §3.1 virtual service ticks, §3.4 output. Global permanent-plus flip swaps iid mark rates, independent of common clock.
- Every finite interval's local stack pairing agrees with global pairs having both endpoints inside; permanent flips neither delete existing pairs nor add pairs, because all active plus below a permanent plus also permanent. Interval max pairs equals min-cut formula, proof uses last unmatched minus or initial cut.
- Exact recurrences for arbitrary arrival counts with feedback arriving immediately AFTER current service tick expand to min over interval capacities. Deterministic all-input identity avoids any incorrect independence or uncountable intersection assumption. Adjacent swaps compose with other stages.
- Causal event induction from empty: same entry history, terminal operator same current output before new feedback, traversal FCFS order same, next common iid routing mark preserves original external customer label on return/exit. Whole matched history exact; no assumption external customers cannot overtake.
- Aggregate population count difference observable unmatched; stationary product-form PGF reciprocal polynomial identifies m and unordered strictly positive loads. Source §5.4 prior.
- Isolated transform h inverse =1+sum_{r=1}^m q^{r−1}e_r(ρ), strict monotonicity for m≥2; m2 formula already source. All invariants necessary and permutations sufficient.
- One-station unmatched law: independent thinned virtual exit-clock rate qμ; matched two-arrival overtaking-before-third ratio pr recovers physical rate (alternative to #1302, not new). 
- Stable stationary extension only via shared regenerative boundary cycles; no arbitrary nonempty-state assertion.

## Actual exact diagnostic

Persisted checker source independently rerun in JavaScript:
{"words":8190,"intervals":548862,"paths":87380,"feedback":299592,"verdict":"PASS"}

Enumerates every binary service word length≤12 and all finite intervals; every binary input pattern length≤8 without feedback; every binary input and feedback mark pattern length≤6 with customer labels. Finite unmatched stack residual flipped. Supplementary deterministic check only, not proof of random-walk marginal distribution or statistical claims.

## Prior and source

- Source direct arXiv:2612.50664v1 §2.2 empty-start, §5.3.2 last paragraph explicitly open, §5.4 stage-count/load reconstruction; source's m2 q formula credited.
- Tsoucas–Walrand DOI10.2307/1427433 primary Lemma2.2, Remark2.3, §§3.1–3.4 directly read. Weber 1979 classical tandem interchangeability. Weber 1992 author PDF pp732 and 734 explicitly dependence of arrivals on departures and cycle examples; direct causal-feedback antecedent credited. Walrand 1990 feedback/interchangeability chapter DOI10.1016/S0927-0507(05)80175-6 adjacent.
- Canonical prior #1225 a9d5541176f1d659645c5e513c15799eaf156901 universal isolated rank and #1302 d51851f21323d09dc2eb87c27e6ec692ce7a113c all-positive-input matched identification including m1. Their higher-dimensional conclusions exclude hidden zero-input nodes. Current repository README and commits searched for source/title/feedback; no exact hidden-terminal-feedback equivalence classification found.
- Recent 90-day and older queries for matched feedback tandem identifiability, source ID/title and causal queue interchangeability found the stated antecedents but no exact combined all-length boundary-law classification. This is not an originality certificate.

Root independently reconstructed and passed the mathematical proof; An independent cold referee read the exact proof and TeX with full mathematical PASS, checking traversal labels, causal feedback, and identifiability. Root made minor explanatory wording and reference edits. No Lean or external peer acceptance asserted.
Root compiled cleanly twice (7 pages), visually inspected all pages, and reran the checker with exact matching output.
