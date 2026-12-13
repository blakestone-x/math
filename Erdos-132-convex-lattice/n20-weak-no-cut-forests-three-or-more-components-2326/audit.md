# Independent internal audit: weak gap at twenty sites, no cuts, h≥3

**PASS, batch 2326.** Independent forest referee (AI, 2026-12-13 UTC).
Twenty distinct sites, a diameter forest with at least three
components containing edges, no unit cuts, and m≥w. The
conclusion is existence of two rare lengths. No larger order,
other gap case or assertion of third-rank rarity is implied.
This is not external peer review or formal verification.

## Exact inputs

```
6493ed18f2e6f654e04bd753569c53aab8d0bcb77f52c6e98e703b9d32b5645b  replay.txt
424ffe248f112b2fb14d0960ee58e6180ea11855d9191446ee3b23b3439c2ba9  theorem.md
06554cd8368690d1f164487521fb8e9cc39b7f91591a1dd9f4359b648e3becd6  verify.py
```

SHA-256 of those files concatenated in this order:
`7037e43b5a8f49ce155dd73770cafa94796b5068579592aee2c27d3b326082dc`.
Cold replay matched [replay.txt](replay.txt). I verified the
public 2322 theorem SHA-256
`00443f171f9491822dd8873ec8f6328306265244d7aeeb6468cd3cb685805352`
at `4ba43d218ab959f451637c7467a541904fa6ef4a`.
I inspected its chart population requirements and the local
hypotheses of 2291, 2302, 2309, and the 2319 angle calculation.
The prior computer-assisted local exclusions are inputs,
not repeated interval exhaustions here. The all-star branches
are the all-deficit conclusions of 2183 and 2086; the final
nonstar row is checked against the exact 2157 statement at
`aba48fd0e2ff545e300c8642578a03cc3da7b5e1`.

## Independent reconstruction

* A forest has at most nineteen diameter pairs, and at least
  three here. Ten lengths in a counterexample consume at least
  9·21+3=192>190 pairs. The rich-length bound 1319 applies at
  every low length up to the unit. Prepending halves below
  the smallest actual length creates a common seven-low list
  with lower endpoint at least 1/128; neither a ninth distance
  nor an extra measured point is presumed.
* After the star branch, choose one diameter per component,
  and for the four-direction comparison choose two disjoint
  ones in a nonstar and one in each of two other components.
  The former comparison is induced, whereas the latter allows
  one exchanged diameter within the nonstar. At least two
  of its projective gaps are between components. This recovers
  D<1.12 and p<.255, and p≤1−2/√5<.106 when h≥5. These are
  bounds on the original model, before any auxiliary choices.
* The retained word suppresses leaf interiors of like-step
  runs only for counting path positions. The t−2 change slots
  in a block of length t≥2 and the two legs per jump give
  a−β−u slots on the **original** actives. Marks may involve
  actual neighbors of a change rather than the suppressed
  path. Only retained arcs give unit supports. The unique
  admissible seam offset at span x<1 is strictly below w,
  excluding seam doubles also when m=w. Thus J≤20−a and
  unit richness requires J−B≥β+1+u+b+i. The nonstar ensures
  a≥2h+2.
* For a full jump with both selections at a nontrivial end,
  2302 uses the terminal edge and its actual preceding edge
  even if an inserted leaf occurs; the two optional outer
  lengths are at most one. With one selection and a length
  at least three, the first inward change would give 2309
  absent an insertion at the end or a missed mark. The
  latter test uses the actual three consecutive diameters
  in the tree and the first in the neighboring component.
  Since h≥3 there is no second meeting of the two components
  supplying an unwanted mark. Either orientation of the
  selected side is admitted. Two ends can share the same
  change only at length three. In the count one may spend
  u against the necessary end cost C, requiring at least
  max(0,C−u) additional missed changes.
* The paired tests around a single edge use three **induced**
  diameters, one in each of three distinct components.
  The outside pair of edges has all four cross distances
  low, including at h=3: the other terminal of a nonstar is
  disjoint even before suppressing leaves. The two selected
  sides are actual contacts and a measured double is low
  to every non-support. FH and LAST take five active letters
  and two doubles; FF takes six and one. Each has 13 further
  sites available for the 12 required. HF and TWO take six
  and two, leaving 12 for 11. The independent direct tests
  2302 and 2309 have 13 for 12 too. No measured rank or
  separation need be supplied by an unmeasured site in a
  subset. FF uses the two consecutive measured gaps in the
  full h-edge selection with at least three other gaps. The
  cap for LAST is applied only at h≥5, and the endpoint of
  a selected side incident with a missing leg can be named
  Z by choosing which adjacent full jump to use. Both row
  orientations are present.
* For 2291 the six active letters and three doubles really
  leave eleven sites, not ten. An outside terminal edge has
  at most one further retained mate; the single-edge middle
  component has none. Excluding these and at most u≤3
  intermediate mates leaves at least six auxiliaries. They
  are low to the three doubles by exact contacts and no
  cuts and within one of every letter. Their mutual pairs
  need not be low. The rule is skipped at u>3.

## Different enumeration and terminal topology

The [diagnostic](diagnostic.py) generates **untruncated**
path orders by compositions before projecting to the 359
starts. It finds 753 path vectors with omission count, allowing
3,099 distributions over the original pivot runs. It generates
total selections and total marks separately, then applies the
filters to complete cyclic words, not the author's prefix tree.
The starts by h=3 through 9 are 84,126,99,40,9,1,0. Only 31
and 18 complete words at h=5 and 6, respectively, need LAST
after the other gates.

The sole surviving state has one **literal** three-edge tree
and five single edges. It has a unique untruncated lift and
u=0; no original pivot can have degree greater than two. Thus
the nonstar is exactly P4, not a branched tree with that longest
path. There are 14 actives, eight diameters, six isolates,
and six selections. The four missing jump legs leave nine
marks after including the one required internal change.
The entire graph is covered by 2157 at h=6 irrespective of
orientation or marking choices. No existence of a geometric
realization of this state was assumed.

Run `python3 -IB diagnostic.py` and compare
[diagnostic.txt](diagnostic.txt).
