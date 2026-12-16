# A weak-minimum long-path family through 26 points

**Theorem.** Let \(S\) have \(n\le26\) distinct planar sites, with its three largest attained distances normalized to \(D>1>d\). Assume its original minimum is at least \(\sqrt{D^2-1/4}-\sqrt3/2\), its original diameter graph is a forest with \(h\ge4\) nontrivial components and a true retained path of order \(R\ge8\), and there are no original hidden leaves. Then there are two original distances, each on at most \(n\) pairs. All deficit ranges, arbitrary original pins and missing switches, legs or arms, and either actual cut status are allowed. In particular this covers \(n=19\) **under these original structural and minimum hypotheses**, not the unrestricted order-19 Erdős #132 conjecture.

The orders 25 and 26 are [3323][upper]. We prove the smaller orders independently, not by deleting or adjoining any sites. Write \(p=D^2-1,\delta=1-d^2,\sigma=D-1\), and let \(\mu\) count unordered original pairs. The diameter forest makes \(D\) rare. Suppose \(\rho=\mu(1)-n\ge1\), otherwise the unit length suffices. The weak-minimum seam test of [3200 §1][weak] is local: an exterior diameter to the original support rejects a selected seam, irrespective of the order. The six-induced-diameter comparison of [3282 §1][geometry] uses the three actual separated diameters of the true long path and an actual edge in each of three distinct other original components; their exchanged heads are joined by distances at most one, so \(D\le\sec(\pi/12)<26/25\). These are uses of those original local tests only; no order-25/26 corollary is applied downwards.

## Low deficit \(\delta\le2p/3\)

Use the exact original (4) and (5) of [3202][low] with \(u=0\) (no hidden leaves), not the subsequent weaker upper replacement of this term. In its notation, \(\beta\) is the multiedge count, \(a_\star\) the star count, \(q\) occupied jumps and \(g\ge q\) cut components, \(s_0=n-a-c\) outside the active and cut sites, \(i,j\) pins and ordinary doubles, \(K\) missing marks/arms, and \(L,\Delta\ge0\). Its original, order-free counts give
\[
 \mu(d)-n\le-q+K+i-j+s_0-2h+a_\star-L-\Delta,\qquad
 \rho=j+2q-g-i-\beta-K.
\]
Substitution yields \(\mu(d)-n\le s_0+q-g-\beta-2h+a_\star-\rho-L-\Delta\le s_0-2h-2\), since the long path is a nonstar. Now \(s_0\le n-a\le24-(R+2(h-1))\le10\), and \(h\ge4\). This closes the low band.

## Strict lower middle and high deficit

In \(2p/3<\delta<p-2\sigma^2\) use the original local strip, exterior, and pin counts of [3307][middle] ([3293][lowerlocal] for their geometric proof). The counts do not need a lower order bound: they use the six real induced diameters, genuine unit witnesses, and \(D+d>2\) in this range, not the later finite residual cases of their theorems. Use the displayed inequality before the finite pinned versus pin-free split:
\[
 \mu(d)-n\le n-2R-5h+6-c+f+3b'+2w+i\le n-2R-2h-c-2i .
\]
Here \(b'\) counts missing switches and vacant legs, \(w\) missing arms, \(i\) pins, \(f\) empty vacancies and \(c\) cut endpoints. The last step uses the original unit ledger \(f+b'+w+i\le B-1\le h-2\) for \(B\) bare components, and remains valid at \(i=0\). It is nonpositive for \(n\le24,\ R\ge8,\ h\ge4\). At \(\delta\ge p\) use the arbitrary original diameter forest theorem [2081][high], including the equality, without any minimum, leaf or flag restriction from that source.

## Upper middle \(p-2\sigma^2\le\delta<p\): local charges do not depend on order

Here \(s,b,w,i\) count missing original switches, missing vacant legs, missing occupied arms and original pins. Set \(M=s+b+w\), \(B\) the bare count, \(T=h-B-1\) the other nonbare count, \(q,g,c\) occupied jumps, cut components and cut sites, \(f,j,e\) empty vacancies, genuine ordinary doubles and genuine singles. \(A,C,F=E\sqcup I\) are the original active, cut and residual sets, with \(E\) supported and \(I\) pins. Actual doubles at vacant jumps have multiplicity at most one per jump by [3202 §3][low]; no ordinary double occurs at an occupied jump. The exact original ledger of [3323][upper] reads
\[
 B\ge M+i+1,\quad f\le\min(h-q,B-M-i-1),\quad j=h-q-f,\quad
 a=R+2(h-1)+T+y,\quad c=2q+x,\quad n=a+c+j+e+i .
\]
Here \(x,y\ge0\), with \(x=0\) if \(q=0\) and \(y=0\) if \(T=0\); having a missing occupied arm requires \(q\ge1\). Ignore \(g-q\) only for the population relaxation. In particular
\[
 n\ge R+3M+4i+4+4T+q+e .
\]
For \(n\le24,\ R\ge8\) this gives \(M\le4,\ i\le3\). The long path has at least four strictly interior sites, but at most \(s-1\le3\) could have singles when \(s>0\), and zero when \(s=0\): both near marks must be absent at such a site by the local [3321][good] one-good-mark exclusion.

Use **the original local** exterior and strip proofs of [3323][upper] and the corrected [3322][oneswitch] for the zero/one-switch composition, not their finite 25/26 conclusions. The fully marked column cap is also explicit in [3291][pins]. Its only scale and topology inputs to this count are the above cap on \(D\) and no selected seam (both certified by genuine sites, not by \(n\)), the upper range, no hidden leaves, the original path and ordinary gaps, and actual passed units. More precisely: the actual switch \(d\)-pair and sole possible outer extension are mutually exclusive in the local comparison of [3306][switch] even with several flags missing, because the two bounding end switches of a passed \(XYXY\) word must actually be unit. Hence at most \(s\) such exceptions. The vacant strip direct bill is at most \(b\); its mixed exception exclusion uses the true local Ptolemy inequality of 3297 as transferred in 3323, not a number of additional points. With \(m\) deficient occupied jumps and \(\chi\) actual exceptional words, the strip plus occupied-exception surplus above \(c\) is at most \(w-m+\chi\), by [3319][arms]'s actual singleton trapezoid rebate and local first/last arm owners; thus at most
\[
 U=0\ (w=0),\qquad U=w\ (w>0,\ T=0),\qquad U=2w-1\ (w>0,\ T>0).
\]
These only use the real cut lists and original passed arms; each of the two long ends can supply an exception at a distinct deficient jump if \(T=0\). The original pin cap into the actual active/cut set is \(2i\) ([3291][pins] local ray cap). The standard exterior column allowance is at most \(a-\Lambda+r+k\), with \(\Lambda\ge R-4\), \(r\) the number of occupied strictly interior single centers, and \(k\) full columns needing a second debit. In the notation of [3323][upper],
\[
 k\le\min(e,T+s+2b+w,\lfloor(e+2s+2b+w)/2\rfloor).
\]
The run count for damaged switch centers uses \(s\le4\) and five actual switch positions on the long path, not its order-dependent roster. It permits every terminal configuration with a partially marked row; it does not invoke a chord exclusion that presumes whole-row alternation.

For the internal \(F\) bound use only the original supported forest and pin placements of [3323][upper], [3298][host], [3316][pinarm], and the circle part of [3281][circle]. The guaranteed long-path hole above opens the host; actual opposite-shore bridges (at most one at an empty/deficient gap) and true bare double shortcuts do not change on smaller original sets. No even diameter cycle gives an \(E\)-only forest. Every strictly interior single is isolated in \(E\) by the original reciprocal seam/ordinary-double rules and [3321][good]'s upper adjacent-nonleaf bound. Thus each occupied strict center's restored base \(r\) can be canceled by at least one isolated component in the internal forest saving. There is one more component if \(j>0\) or \(e>\min(e,\max(0,s-1))\); denote that guaranteed extra indicator by \(C_0\).

Pins have at most two actual supported targets per pin by the original circle proof (all sites in \(F\) have distances at most \(d\)); no supported target is possible when \(b<2\) and either \(w<2\) or \(e=0\), by the literal two-missing vacant legs/two-missing occupied arms test (an occupied target cannot be a double). Set \(p_E=0\) in that case or when \(i=0\), otherwise use the conservative per-pin bound \(p_E=i\min(e+j,2)\). Pay at most \(\min(i,\binom i2)\) internal pin pairs by strict diameter crossing. After canceling \(r\), the excess is therefore at most
\[
 k+b+s+2i+U-(R-4)-\big(C_0+i-p_E-\min(i,\binom i2)\big). \tag{*}
\]
These counts concern original pairs with no new witnesses introduced into the geometry and no deletion of original points. In particular the local one-good-mark, per-pin circle, and forest comparisons do not require the previous finite order.

## Smaller populations: seventeen exact residual budgets

The verifier enumerates all \(6471\) relaxed scalar populations at \(14\le n\le24\) in (*) (if \(n<14\) the active population is already impossible). No positive row occurs through \(n=21\). There are one, three, and thirteen positive coarse rows at \(n=22,23,24\) respectively. Two rows have elementary extra rebates:

* \(n=24,i=3,s=b=w=0,h=5,R=8,q=0,e=0,j=5\). All original flags are present, no pin reaches \(E\). If at most two pin–pin pairs are \(d\), save at least two within \(F\) by the nonempty \(E\) forest. If all three are \(d\), their triangle forbids any \(E\) diameter edge disjoint from it (a segment cannot properly cross all three sides). This saves at least as much. These are the original triangle counts of [3320][intact].
* \(n=24,i=1,w=2,s=b=0,h=5,R=8,q=1,e=1,j=4\). A positive row in (*) uses the full occupied-exception surcharge. If the actual exceptional count is zero, save one from \(U=2\). Otherwise the unique missing arm in an actual exceptional passage has its complementary arm actually passed. The two missing arms therefore cannot form a complete pin-target pair at a cut end, and the sole pin is isolated in the original \(F\) graph (as in [3320][intact]'s two-arm matching argument). Its supported forest saves enough. No vacant legs are missing.

The other fifteen have \(R=8,T=0\); the actual active set is the long path and \(B=h-1\) actual bares. Use the exact original-label **widened** chart function of [3323's checker][sourcechart] byte-for-byte, embedded in the verifier here. It produces no remaining graph residual, so the additional capacity stage of that later-order packet is not needed. The mathematical justification transfers to these smaller populations: two-row order with final row swap, actual arm anchor vs opposite damage center, genuine missing switch windows, support populations, and authentic original selected ordinary shores enumerate every row. No long-terminal-pivot whole-row alternation exclusion is used. The only narrow-side test is the local actual common-mate test (with the other reference genuine), the actual marked-vacant trapezoid double exclusion, and the original loss of compensation with two damaged references. Idle and direct rebates use their actual owners and disjoint pair types. Its conservative supported graph is on the full original \(E\), with both directions per single overallowed where not clipped, and the strict-interior isolates as above. If a pin is present in these fifteen rows, then \(i=1,b=2,w=0,f=0\). Its only possible support target is the selected opposite double at a vacancy bearing both missing legs; the code's pin-link cap transfers literally. There are no two-pin chart rows.

The exact replay over the fifteen retained scalar rows has \(556{,}176\) integer layouts and \(625\) graph checks, with no positive residual after the relaxed component count. It tests only these actual parameter ranges; no monotonic claim from a larger order is made. This closes the upper band. All boundary equalities belong to the stated low, upper-middle or high arguments, and the diameter is rare in every case.

[upper]: https://github.com/blakestone-x/math/blob/fccb1069fd5903816790712b26cb63782e88f4ed/Erdos-132-convex-lattice/all-deficits-long-path-arbitrary-switches-3323/theorem.md
[weak]: https://github.com/blakestone-x/math/blob/41d24f55552971f4358527d16a55f9ca24ae2e69/Erdos-132-convex-lattice/weak-long-retained-path-population-3200/theorem.md
[geometry]: https://github.com/blakestone-x/math/blob/04ee6b38f79589e605b91c6020a2273564886fe5/Erdos-132-convex-lattice/one-bare-middle-deficit-3282/theorem.md
[low]: https://github.com/blakestone-x/math/blob/b507504edcc0303cd21f00f89fc274e2890ed5db/Erdos-132-convex-lattice/small-outside-population-third-rank-3202/theorem.md
[middle]: https://github.com/blakestone-x/math/blob/9b2b326eef2e5c7ca51b4967256e438a108e6b13/Erdos-132-convex-lattice/strict-lower-middle-original-pins-3307/theorem.md
[lowerlocal]: https://github.com/blakestone-x/math/blob/bd45f811e28e93e24f6814e47fe9cde4da6d8b61/Erdos-132-convex-lattice/lower-middle-original-missing-mark-arm-rebate-3293/theorem.md
[high]: https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/Erdos-132-convex-lattice/high-deficit-arbitrary-diameter-forests-2081/theorem.md
[switch]: https://github.com/blakestone-x/math/blob/818113bb49443cb7db46a6206d34c7f66371a22e/Erdos-132-convex-lattice/upper-one-original-switch-3306/theorem.md
[arms]: https://github.com/blakestone-x/math/blob/2883ba292f0b1da3fa8c5fe58a3c3bf506381980/Erdos-132-convex-lattice/upper-three-or-more-occupied-arms-3319/theorem.md
[good]: https://github.com/blakestone-x/math/blob/54eee8177952e8190496e4e4b16f917764b21138/Erdos-132-convex-lattice/one-good-mark-single-switch-3321/theorem.md
[pins]: https://github.com/blakestone-x/math/blob/b3b3fa494240c942db63b8c51f4299213f12e99b/Erdos-132-convex-lattice/fully-marked-pins-upper-rebate-3291/theorem.md
[host]: https://github.com/blakestone-x/math/blob/82f9d6ea60ab37ab9ccfc06b0d4643fc46c19bbc/Erdos-132-convex-lattice/upper-vacant-leg-forest-rebate-3298/theorem.md
[pinarm]: https://github.com/blakestone-x/math/blob/17ae30e4d19efffc674c670db298780c34858dce/Erdos-132-convex-lattice/upper-one-occupied-arm-with-pins-3316/theorem.md
[circle]: https://github.com/blakestone-x/math/blob/0e483b3feb08a1130ec27a7c69f192849550c73b/Erdos-132-convex-lattice/pin-circle-empty-middle-low-deficit-long-3281/theorem.md
[intact]: https://github.com/blakestone-x/math/blob/b99bb35d54dc76625602345cf0f0a3e188232896/Erdos-132-convex-lattice/all-deficits-long-path-intact-switches-3320/theorem.md
[oneswitch]: https://github.com/blakestone-x/math/blob/40a5bfc7f7357577358c4dfff963da5d6e33e6c3/Erdos-132-convex-lattice/all-deficits-at-most-one-switch-3322-corrected/theorem.md
[sourcechart]: https://github.com/blakestone-x/math/blob/fccb1069fd5903816790712b26cb63782e88f4ed/Erdos-132-convex-lattice/all-deficits-long-path-arbitrary-switches-3323/verify.js
