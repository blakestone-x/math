# The long connected cut-free tail at 21 points, and saturation without a seam (2767)

A distance is **rare** on a finite set of $n$ distinct planar sites if at most $n$ unordered pairs realize it. Normalize the two largest distinct distances to $D>1$ and one. A cut is an actual unit pair of diameter-isolates. In a connected diameter tree apart from isolates, the **retained path** is obtained by suppressing only the strictly intermediate original diameter mates at each fan. Suppression here is a description, not a deletion from any multiplicity. A selected seam is an actual diameter-isolate at unit distance from the two retained extreme mates of one pivot.

**Theorem A (seam-free saturation, all orders).** Suppose the original diameter graph apart from isolates is a tree and its retained path has at least six vertices. If there is no cut and no selected seam, the original set has two distinct rare distances. No hypothesis on the minimum or the number of distinct lengths is imposed.

**Theorem B (the long cut-free tail at 21 sites).** Let 21 distinct planar sites determine exactly ten positive distances. Suppose the whole diameter graph apart from isolates is a tree whose retained path has at least twelve vertices. If there is no cut, the original set has two distinct rare distances. In this theorem no assumption about selected seams is needed.

The second theorem does not treat fewer than twelve retained vertices, a cut, another order or palette size, or an arbitrary diameter forest. The first theorem is a scope extraction from two actual published rotational cases, not a new solution of their stationary geometry.

## 1. Original counting with no selected seam

Use the geometry of [2265 §§1–2][rows] before its original minimum-gap application. In the original cell order the retained extreme-mate path $P_0,\ldots,P_{r-1}$ has $r-2$ seam junctions and two ordinary junctions. The original actives have at most $r-1$ possible unit marks: the $r-3$ actual switch marks and the two closing legs. This number does not increase when intermediate mates are present. Suppressed mates are original leaves. They cannot have an actual isolate at unit distance, since any isolate's unit disk cuts out a short arc on their pivot's diameter circle, and contains both extremes and strictly their intermediate mates. The retained active unit circles have positive arcs in their center order and precisely two tight supports at a junction, as proved there without assuming $m\ge w_*$. Thus either a supported isolate has one support or it is an original selected junction.

Let $u$ count hidden mates, $i$ count isolates with no unit neighbor, $e$ count all actual active unit marks, and $J$ count actually selected junctions. With no cut, the number of isolate-to-active units is the number of supported isolates plus $J$. Since the diameter is rare by acyclicity, it suffices to handle a rich unit. Then
$$ \mu(1)>n,\qquad e+J\ge r+u+i+1,\qquad e\le r-1,\qquad J\le2.$$
The last inequality is precisely where the **absence of selected seams is used**, not any lower bound on $m$. Therefore $u=i=0$, $J=2$, $e=r-1$. The original active graph is a bare path, every actual switch and both legs are unit, and both ordinary junctions are actual isolates. All other isolates are singles.

For an **even** number $r$ of active vertices, the alternating-turn rotating-row calculation of [2265 §3][rows] uses exactly the preceding diameter path geometry and all unit switches and legs. Its equal-leg comparison gives equal row radii, and the common turn is $\pi/(r+1)$. The original active polygon is a regular $(r+1)$-gon minus one vertex. Hence [2224][regular] applies directly to these original sites and gives two rare distances. It imposes no minimum hypothesis on the other sites.

For **odd** $r$, use the separate [odd-row proof][odd] of 2265, beginning with its explicit saturation: a bare path with the original switches and legs marked, both ordinary doubles, only singles otherwise. Its scale and chord comparisons follow from these marks and the active polygon, not from any gap at the minimum. The common active unit disks have their unique longest chord between the two actual ordinary doubles, of length $H$ in the notation there, so the original third rank is at least $H$. Its actual count is bounded by at most one pair between isolates, no active–active pair, at most two mixed pairs from the ordinary doubles, and at most $s+(r-1)$ mixed pairs from the $s$ singles, as proved by the strict missing-bonus calculation. This is $n=r+s+2$. Thus the third rank is rare. This proves A in both cases.

## 2. Longer paths cannot support a selected seam at order twenty-one

For B assume failure. By [2199][forest] the diameter tree is rare, all nine shorter labels are rich, and the third-largest $d$ satisfies $d^2>2-D^2$. In the original retained order the odd and even vertices form the two consecutive rows of the active polygon; the oriented diameter directions turn positively through one half-period [2265 §§1,3][rows]. Its ordinary closing-leg comparison, independent of saturation, is as follows: orient the last diameter and the reverse of the first to have their positive wrap gap. The sum of the vectors has norm $2D\cos(\text{gap}/2)$. Exchanging heads realizes the same sum with the two ordinary legs, each at most one. Thus the wrap gap is at least $2\psi$ with $\psi=\arccos(1/D)$. This is a charge on the **whole** half-period.

For any two adjacent retained turns $x,y$, their three-edge opposite chord square is $D^2-8D^2\sin(x/2)\sin(y/2)\cos((x+y)/2)$. In the actual original set the chord is not diametral (it would create a cycle with the three retained edges), and is at most one. The pointwise log-sine comparison of [2254 §1][hinge] gives $xy\ge\tau^2$, where $\tau=\arccos((D+1)/(2D))$. The retained seam bounds in [2265 §1][rows] give $0<x,y<\pi/3$ as required for that comparison. The neighboring chord and positive angles do not depend on the status of an ordinary double.

There are at least eleven retained edges. Choose **any** eleven consecutive retained edges, so there are ten internal turns. Pair those ten turns into five consecutive pairs, each with sum at least $2\tau$. The remaining retained turns, if any, are positive, and the original whole half-period still pays its two-terminal wrap charge; the chosen segment does not need to meet the original terminals. Hence
$$                              10\tau+2\psi\le\pi .$$
Both angles increase with $D$. At $D=133/125$, the rational alternating cosine lower polynomial through degree six proves $\tau>.2458$, $\psi>.3486$, and $10(.2458)+2(.3486)>22/7$. It follows that $D<1.064$. Writing $p=D^2-1$ and $w_*=\sqrt{D^2-1/4}-\sqrt3/2$, we have $p=w_*^2+\sqrt3 w_*$. Since $p<.132096<1/169+1.732/13$, it gives $w_*<1/13$.

A selected seam at span $z<1$ would have actual near displacement $\sqrt{D^2-z^2/4}-\sqrt{1-z^2/4}<w_*$ from its pivot [2265 §2][rows]. But [2715][seam] excludes exactly this under failure at 21 sites and exactly ten actual labels: it gives displacement greater than $1/13$, using its original rich-gap and third-rank inputs. Thus there are no selected seams. Theorem A now closes this exact original no-cut tail. This does not reuse a chart from any other order or any result for smaller retained paths.

## Reproduction and references

The proof is analytic; `python3 -IB verify.py` checks only the displayed rational scale guards and compares [replay.txt](replay.txt). [antecedents.tsv](antecedents.tsv) identifies the literal published inputs.

[forest]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[rows]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[odd]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/odd.md
[regular]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/regular-path-fourth-distance-rarity-2224/theorem.md
[hinge]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/n19-seven-vertex-diameter-path-with-cuts-2254/theorem.md
[seam]: https://github.com/blakestone-x/math/blob/5f822ce6167d29e8d96cd1a877b37a3464a95868/Erdos-132-convex-lattice/generic-signed-radial-band-2715/theorem.md
