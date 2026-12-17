# Exact block reduction for rectangle partitions with large ordinary regions

Use a height-one rectangle with free walls and count internal interfaces once. Fix \(r\ge1\) ordinary labels of areas \(b_i\ge B_m=(m+2)^2+50(m+1)\), and \(m\ge0\) exceptional labels of areas \(a=(a_1,\ldots,a_m)>0\) (an empty vector is permitted). Write \(L_r(a)\) for the minimum internal length over all labeled finite-perimeter partitions, without requiring connected pieces. By [3357][S], the indicated ordinary areas can vary without changing \(L_r(a)\).

For \(v\in[0,\infty)^m\), define two profiles using rectangles \((0,W)\times(0,1)\) of arbitrary \(W>0\). In each profile, only the exceptional labels with positive coordinate of \(v\) are present, with those prescribed areas. The other areas and \(W\) may vary.

- \(E(v)\) is the infimum of internal length with one additional ordinary label and a positive-width pure collar of that label at the right end. Its left end is free. Reflection gives the corresponding left-collar problem.
- \(I(v)\) is the infimum with two distinct additional ordinary labels, with a positive-width pure collar of the left one at the left end and a pure collar of the right one at the right end.

A collar here is a full-height rectangle of strictly positive width which is occupied, up to null sets, by the stated label. These profiles are finite (even parallel strip competitors suffice); their ordinary areas need not satisfy any lower bound beyond the collars.

**Theorem.** With the conventions above,
\[
L_r(a)=
\min_{\substack{v_0,\ldots,v_r\in[0,\infty)^m\\
                \sum_{j=0}^{r}v_j=a}}
\left[ E(v_0)+\sum_{j=1}^{r-1}I(v_j)+E(v_r)\right].
\]
In fact, any choice of one generic pure cut of each ordinary label in any original minimizer produces a minimizing allocation. The formula only uses local problems with at most \(m+2\) labels, independent of the number \(r\) of ordinary labels. It does not give a closed evaluation of \(E\) or \(I\) at general \(v\).

## 1. Cutting gives a local sum no greater than the global optimum

Take a global minimizer (existence by finite-perimeter compactness and lower semicontinuity). By [3357][S] every ordinary label has a positive-measure set of pure full-height slices. Select one short transverse cut in each such set outside all exceptional slicing coordinates, so it is trace-good on both sides and has zero perimeter measure. These are precisely the cut conventions in [3352, §1][C]. Sort the cuts and call the distinct trace colors \(O_1,\ldots,O_r\). Let \(v_0,\ldots,v_r\) be the exceptional area vectors in the two end and \(r-1\) interior blocks, in order.

In each block keep the exceptional labels unchanged. Merge ordinary labels other than the one or two trace colors into a trace color in that block. Merging cannot increase internal length. Append a homogeneous collar at each cut side of that block, matching its trace color, so the BV gluing adds zero internal length. The resulting block is a competitor for the corresponding profile (reflect the last block), with the same exceptional vector. The sum of cost before merging equals \(L_r(a)\), because the chosen cuts have zero perimeter measure. Therefore the displayed local sum for this allocation is at most \(L_r(a)\).

## 2. Gluing gives the opposite inequality for every allocation

Fix any allocation in the displayed constraint, and take local competitors within \(\epsilon/(r+1)\) of their infima for \(\epsilon>0\). In the left end block rename the single ordinary color \(O_1\); in interior block \(j\) rename its left and right ordinary colors \(O_j,O_{j+1}\); in the right end block reflect and rename its ordinary color \(O_r\). Use the same exceptional labels across blocks. Place the local rectangles next to one another in order. Insert a strip of width \(B_m\) and color \(O_i\) at the seam between blocks \(i-1\) and \(i\). All new seams join matching full traces, so neither the gluing nor the strips introduce any extra interface. The global exceptional areas are exactly \(a\). Every ordinary area is at least \(B_m\), perhaps different from the originally specified vector, with the same ordinary labels and label count.

By saturation [3357][S], the exact minimum for this newly assembled area vector is \(L_r(a)\). Thus \(L_r(a)\) is at most the profile sum for the specified allocation plus \(\epsilon\). Let \(\epsilon\downarrow0\). Since this holds for every allocation, §1 now gives equality and shows that the allocations extracted from global minimizers attain the displayed minimum. Moreover, for every choice of cuts in §1, each collared and merged block attains its own profile and the merging loses zero length: the sum of all profile values, the sum of the modified block lengths, and the original global length agree, while each individual inequality goes in the same direction. Neither prior existence of local minimizing drawings nor continuity of local profiles is needed for these conclusions.

## 3. Automatic consequences

The empty-vector profiles satisfy \(E(0)=0\), \(I(0)=1\). The first uses a pure rectangle. For the second, at almost every height the two end collars have different colors, so along the segment between them there is at least one internal jump. Integration of these jumps bounds the internal length from below by one, and a single transverse cut attains it. This argument in fact gives \(I(v)\ge1\) for every \(v\), by summing directional label variations and dividing by two. Inserting a zero-vector interior block gives
\[
0\le L_{r+1}(a)-r\ \le\ L_r(a)-(r-1)\ \le\ m
\qquad (r\ge1),
\]
where the last estimate uses the full strip competitor. Thus the exact excess over the ordinary cuts is nonincreasing with the number of ordinary labels at fixed \(a\).

This is a reduction over a continuum of mass allocations, not a finite enumeration of geometric candidates. It does not assert that the exceptional labels are confined to one block or characterize the local optimal topologies. No priority claim is made.

[S]: https://github.com/blakestone-x/math/blob/f6c69ef0660feca9484bfc8307e30b5da6dbf8cf/Square-Partitions/rectangle-multiple-exceptions-saturation-3357/theorem.md
[C]: https://github.com/blakestone-x/math/blob/792753e62ab24002eac681a80ea67d4bf3603ffd/Square-Partitions/rectangle-one-exceptional-area-3352/theorem.md
