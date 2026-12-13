# Independent internal referee report: 2019 subgroup extension

**Verdict: PASS** on the following freeze. Discovery lane, non-author, 2026-12-13 UTC. The result covers two distinct concentric positive radii, with or without the center, $a\ge b\ge1$, $n\ge5$, when the difference set of the **more numerous** shell is a subgroup. Both listed sufficient conditions pass. No broader two-shell conclusion, novelty or external-review claim.

* theorem.md: a7192c22eb45b171215ac3298f1a6a13a85ad00211ea23e63d9332ce4c8a1637
* verify.py: f6eb8300e1433675d636bf7f30ae928d497a8c732be6f2c7bf394c0fe307c2f1
* replay.txt: 406c3c3c3bfc98f0c80ec8441ab2760b11597fdd0b2f65783f8b51962f368d10

The dependency 2016 theorem 2e12d968… and checker ba0e04f7… match the previously signed gate. The new script ran in an isolated Python 3.12.16 subprocess using SymPy 1.14.0 with assertions. Stdout matched the replay exactly: 10,780 grid-offset/subset/center choices and 215,014 multiplicity checks. The code independently loops over both nonempty masks, using their own members for each same-shell chord tally and their product for the mixed tally. The center counters use actual populations, and absent labels do not count as distances. The field and equality-class routine is that of the prior signed gate.

## One occupied coset

Rotation of $U$ into $H=U-U$ loses no angles of the *difference* set. $H$ has order $h\ge a\ge2$ and is the full $h$-grid, so every one of its chord lengths occurs even if many vertices are absent. The symmetric mixed angle set has size $2d-f$ where $d$ counts mixed lengths and $f$ counts the fixed angles present. Every occupied $H$-coset contains an entire translate of $U$ or $-U$, hence at least $a$ residues. The distance budget thus allows at most two. One coset is invariant under negation, so the possible offset is one of the two special grids.

The list of actually present mixed lengths may have gaps, but all chord indices $j<q$ still require a center or mixed match. Passing to the **full** possible mixed list only relaxes these conditions. The same increasing-index bounds, endpoint signs and finite necessary pools of 2016 therefore exclude $h\ge7$. The new finite enumeration for $2\le h\le6$ is of a superset of the required cases.

## Two occupied cosets

Equality in $2a\le|\Omega|\le2d\le2L\le2a$ excludes both self-inverse angles. Each occupied coset contains exactly $a$ residues of $\Omega$, every length is mixed, and $n=2a$ or $2a+1$. If the cosets are interchanged by negation, every pin's translate covers exactly one representative of each mixed value. If both are fixed, every coset receives some translate $U-v$ since taking negatives stays inside the same coset. That translate covers the full portion of $\Omega$ there, and both representatives of each value in it occur.

For $n=2a$, $a\ge3$ and $b\ge a-1\ge2$, so either case gives at least two mixed occurrences even for the diameter, contradicting the tight pair budget. For $n=2a+1$ the center is present and $a=b$. Two pins whose translates meet the same $H$-coset must differ by an element of $G=\operatorname{Stab}(U)$. This is a subgroup of $H$ since $U$ is nonempty. Thus $g\mid a$ and $a\le2g$. The $a=g$ case is regular. With $a=2g$, both cosets of pin offsets must have the full $g$ pins, so both shells are unions of two complete $G$-cosets. A regular $V$ is covered by 2016 with the roles swapped because the populations are equal.

Even $g$ forces antipodes on both shells; the larger radius then gives a diameter longer than any mixed distance. For $g=1$ the two nonantipodal $U$ sites have a three-element difference group and separation $2\pi/3$. Both available center lengths exhaust $L=2$. Positive equal cosines at this separation must both be $1/2$; distinct required cosines would have product $1/4$, the strict upper obstruction from the same angle-sum identity as 2016. Both cases force the excluded equal-radii situation or a contradiction.

For odd $g\ge3$, both coset patterns give exactly $2g$ mixed occurrences per value. Outside $G$ each shell can match at most one whole coset by a given translation, since matching both would make that shell a regular $2g$-grid. The unordered antipodal convention only reduces multiplicities. Hence each shell allows at most $(g-1)/2$ values of multiplicity above $g$. A noncenter nonrare value must use one of these: otherwise it has at most $4g<n$ occurrences. At most $g+1<2g-1=L-1$ values can be nonrare.

## Consequences and independent checks

A subset exceeding half a grid meets every translate of itself by a grid element. Under the counterexample assumption the other condition implies $|U-U|\le2L+1<3a/2$. Every difference then has more than $a/2$ starting sites by intersecting two translates, hence any two differences have a common starting site. Closure under subtraction gives the required subgroup, contradicting the theorem. Substitution into the exact inequality gives $a>2b+2\epsilon+2$ for even $n$ and $a>2b+2\epsilon$ for odd $n$, as stated.

* finite.py 4e574ea510b9e8dceb3f79cdd6e8ce03e9f5c38627725521f0e3d16b6593b94f and finite.txt d198eaa31a9d3723fe35fed9c5d75f0162d7aac97066f0574b868dafdf8c8fc2: independent extension of the 2016 finite-reduction check to two masks, 240,664 tests, always two nonzero rare buckets. The full label alphabet is the same. The same degree and excluded-root Taylor checks permit the localized monic-polynomial argument of the signed 2016 audit. Actual unordered pairs are constructed directly for the two masks, making smaller subsets legitimate without any relation between their holes.
* cosets.py 5a4c25f8f1ede6386fcd3ddfadf10820c6f8f612da3575c32c97b588ca7f03b8 and cosets.txt 0edc910705fb07a89419bacc0c8241a632c68c9fc38fd2bd524c6b81b822f6c1: additional cyclic stress tests, including 350 even-order tight patterns, and regular, even, trivial and odd nontrivial stabilizer branches. This last diagnostic is not an exhaustion of angular possibilities.
