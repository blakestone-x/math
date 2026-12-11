# A regular nonagon has at most one strict-hull addition at its diameter and eight distances

**Theorem.** If a strictly convex finite planar set contains a regular nonagon, determines at most eight positive distances, and has the same diameter as the nonagon, then it has at most ten sites. Every possible additional site is at diameter distance from a nonagon vertex. The conclusion does not require a diameter contact as a hypothesis.

This is stronger in the strictly convex setting than [the contact-conditional theorem in batch 1056](https://github.com/blakestone-x/math/blob/bd4bcf2821056628d7ba88ef5afb0513ee51f762/Erdos-132-convex-lattice/diameter-c9-regular-after-contact-1056/proof.md). The latter permits nonextreme added sites. For the present strict-hull conclusion the new exclusion of the zero-contact case is elementary and uses no rank-search budget.

## Reflective axes and the short permitted interval

Normalize the circumradius to 1, and denote the consecutive core vertices by V_j at angle 2πj/9. An additional site Q sees nine distinct core sites at at most eight positive distances. Therefore two of these distances are equal. The perpendicular bisector of the corresponding core chord is one of the nine reflection axes through a core vertex. Rotating, write Q=(r,0) on the axis through V_0=(1,0), with signed radius r.

If 0≤r<1, Q belongs to the segment from the origin to V_0, so it is not a strict extreme point. The origin itself is in the interior of the triangle V_1,V_4,V_7. If r=1, Q is not additional. If r>1, the old vertex V_0 belongs to the open segment from the origin to Q; because the origin is a convex combination of other core vertices, V_0 would not be a strict extreme point of the enlarged set. All these cases contradict the hypotheses.

Thus Q=(-s,0) with s>0. Its ray crosses the middle of the side V_4V_5 of the nonagon, at radius a=cos(π/9). If s≤a, Q is in the nonagon and cannot be a strict extreme point of the enlarged set. If L=2cos(π/18) is the core diameter, then the distance from Q to V_0 is 1+s≤L. Hence

    a < s ≤ L-1.

## Exactly one possible old palette coincidence

Let t=2cos(2π/9), E_k=2cos(2πk/9), and c_j=2-E_j for j=1,2,3,4. These are the four old squared lengths, with c_4=L². The distances from the added point to the core have the five distinct squared values

    u_k(s)=1+s²+s E_k,    k=0,1,2,3,4.

They are distinct because s>0 and the E_k are distinct. At least one must equal an old squared length: otherwise the four old plus five new would give nine.

The exact rational interval certificate proves that for k=1,2,3,4 none of u_k(s) can equal any c_j on the entire permitted interval. It also proves u_0(s)>c_3. Since u_0(s)=(1+s)²≤L², the only remaining equality is u_0(s)=c_4=L², which forces s=L-1. In particular every additional strict extreme site is a diameter-contact point.

For the interval checks, t is the unique root greater than 1 of t³-3t+1 and is isolated by rational signs. The recurrence E_0=2, E_1=t, E_k=t E_(k-1)-E_(k-2) yields exact enclosures of E_1 through E_4. The identities a²=(2+t)/4 and L²=c_4 bound the whole permitted s interval between the explicit rational endpoints in `check.py`. Rational interval operations then give the stated disjointness. No numerical root decisions are used.

By [the population-free at-most-one diameter-contact theorem in batch 1053](https://github.com/blakestone-x/math/blob/72405429bcd1c8436dbb77a4f3ee8c6b5619f2c7/Erdos-132-convex-lattice/n19-nine-h12-m1-c9-all-twoleaves-1053/regular9/theorem.md), or the stronger contact-conditional result in batch 1056, there cannot be a second added site. This proves the result.

Run `python3 check.py` and compare `replay.txt`. The arithmetic uses only the Python standard library. This theorem does not apply to nonregular diameter nine-cycles or to extensions with a different diameter.
