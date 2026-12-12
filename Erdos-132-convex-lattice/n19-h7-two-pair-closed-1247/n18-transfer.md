# Eighteen spokes are impossible at hull seven

**Corollary.** In a nineteen-point exactly-nine-distance counterexample
with seven strict hull vertices H, put I equal to the other twelve
sites. Let e count pairs in H at the second-largest distance d and n
count such pairs from H to I (spokes). Then n≤17 and e≥3. If e=3
then n=17. This rules out the eighteen-spoke stratum of
[1243](../n19-h7-three-pair-strata-1243/theorem.md), not its
seventeen-spoke strata.

All seven vertices are [diameter-active](../n19-h7-active-centers-1228/theorem.md)
and [e≤5](../n19-h7-high-second-distance-complete-1233/theorem.md).
The [spoke bound](../n19-h7-spoke-bound-1234/theorem.md) gives
20−e≤n≤18, with n≤16 if any hull center lacks a spoke.
Suppose n=18. Thus all seven centers have spokes and e≥2.

**The inner argument is unchanged.** In the
[alignment reduction](../n19-h7-two-pair-alignments-1237/theorem.md),
the initial use of e=2 to obtain eighteen spokes at seven centers is
now unnecessary. Again 18=12−t+j gives at most one unsupported site
and at least four smooth sites. The seven lower ranks, nine-site
extension tests and independent-set arguments use only these contact
facts, the global distance and circle bounds, and the geometry of I.
The good-center lemma uses that every hull center has a spoke. In the
inner seven-cycle alternative at least five centers would be good,
leaving at most one possible hull d-pair, already impossible for e≥2.
Thus the same eight inner diameter endpoints, four smooth sites and
seven distinct consecutive contact pairs follow. The labeling with
one missing gap and the incoming and outgoing diameter transfers
likewise use no upper bound on e.

**Retain any two hull d-marks.** Keep every hull diameter, the full
inner diameter graph and all actual spoke incidences. In the outer
enumeration of 1237 record just the two selected hull d-pairs.
This forgets marks, not points or geometric constraints. The diameter
degrees and crossings are unchanged. The noncrossing D,d and d,d
diagonal tests still hold for the retained marks because their
conclusions concern only diameters. Each retained d-entry was an
endpoint in its actual fan and remains one upon deletion of other
entries. Good centers still avoid the retained d-pairs, and the
conditions on their diameter partners and both diameter transfers
are unchanged. Hence **every** two-mark choice gives a row of the
original 312, with the same inner and hull labels.

An unmarked pair in one such row need not be below d. However, no
actual flank can equal d: if it did, retain that mark and any other
one, contradicting the strict-flank test in the
[direct witness proof](theorem.md). Flanks are not diameters either,
and the three-edge chords need only be nondiameters. The witness
itself uses the unchanged diameter graphs and full inner contact
lists, so its two noncontacts really are at most the inner diameter R.
The same gap and minimum-distance count now give at most nineteen
minimum pairs, a contradiction. Therefore n≤17, and the rest follows
from n≥20−e.
