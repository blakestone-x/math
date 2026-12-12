# Independent internal audit: conic overlaps and the longest-distance estimate

**PASS for the stated quantitative and asymptotic conclusions.** No all-size resolution, effective numerical threshold, priority determination, external peer review or proof-assistant verification is implied. I reconstructed the selection and frame inequalities and wrote a separate test program before opening the supplied verifier. The review concerns these exact SHA-256 hashes:

```
9db43fc780e0e65838221854bca05e5019b8b708dd019a5e8eeefadf0ea7c9aa  blocks.md
bc95d02363d8413a6adeadbc7a64b5bd13fa366b749d65d8915396564071ac5d  conics.md
e2d4ff3d612bc5a00fd9412017c86a59378164c4cb8c25826bc610e41c57cdbd  replay.txt
f8823b1cc6bb74620572bde451584a83b820a17bc0b7e87db73468d5e2484351  theorem.md
74c6f8e444788a814a0bf77cbd7b578ed2a82e15eb1e91c6b5f5fa090a42dd09  verify.py
```

## 1. The hereditary estimate and scale selection

The circle exclusion of batch 1596 applies along the contradiction sequence with $K=\lfloor n/128\rfloor$ and $Q=2J$: $2^{96}(2J)^6\le 2^{102}n^{1/2}\le n$ eventually. A cover by the $2J$ indicated circles would give at least $n/(2J)$ sites on one of them. Batch 1603 §1 supplies the needed direction, marking and degree bounds independently of the larger size condition in its subsequent cutting argument. Here $J^4\le n^{1/3}$, so deletions cost $O(n)$ and the two divergent ratios in (2) survive. A bounded $J$ cannot produce a divergent ratio by (B1).

In a strip all the lower semicircles extend beyond the endpoints since $0.15\mathscr D<d_*$. Their derivative ordering gives at most one swap per pair, including after resolving a multiple crossing into adjacent transpositions. Use right-hand order at a tied query, consistently for all sites with the same horizontal coordinate. A sampled top curve cannot return after displacement; each shallow swap changes the sampled top with probability at least $1/(4d^2)$. There are at most $4m_0d$ such swaps. At a restart each of $a$ initially marked curves has made at least $a$ shallow downward swaps before or at its first exit, charged to the old group only. This proves the interval count without a general-position assumption.

[**Mathialagan, Theorems 1.3 and 1.4**](https://arxiv.org/pdf/1912.01883#page=2) cover both size regimes for planar sets of sizes $2\le a\le b$: use the logarithmic bound for $a\ge b^{1/3}$ and the stronger bound below that threshold. There are at most $2J^2$ sites on either side of a complete block by fixing two opposite centers. Thus the logarithm is $O(L)$ and (B3) follows. A one-site side is explicitly exempted.

For (B4), keep the original geometry, distances and marks. Restriction gives the same threshold test on $G[S]$ and cannot increase the maximum degree of $H[S]$. The marked witnesses need not remain in $S$. Since the strips are bounded in number, summing $m_0$ costs $O(|S|)$. Per dyadic scale $d$ the singleton term is $O(|S|\min(1,J^2/d))$, summing to $O(|S|L)$, even for arbitrarily large $n$ compared to $J$. The other term is $O(|S|(JL)^2/d)$, summing from $\lceil JL\rceil$ to $O(|S|JL)$. This is hereditary as required.

Write $C$ for an absolute constant in (B4). Taking $B\ge16C$ (and large) gives $e(H[U])\le4C e(H)/B$. After additionally discarding incidences with the low-degree vertices, every remaining edge has a medium endpoint. There are $O(L)$ scales, losing only $O(nL)=o(nD)$ incidences to blocks of size below three. The sum of the weights $\sqrt{d/(JL)}$ is bounded above by $\sqrt B/(1-2^{-1/2})$, so selecting one scale and one strip with the stated weighted contribution is valid. Dividing by $2d$ gives (B5). In particular there is **no extra logarithm** from selecting the scale.

Splitting into triples keeps at least a fifth of the sites as owners. A lower site in an unusable pair is farther from every target of the higher site by the strict dot-product sign, giving at most $2J^2$ lower sites for each higher one. The block projections are disjoint. A disk of radius $s$ meets only boundedly many spans of width at least $s/2$. In a narrower block the high partner of an eligible owner rises at least $\sqrt3s/2$, so the same strict downward test holds throughout a set of diameter $s/4$ containing the owner. For radial intervals separate the owner itself and the two sides before dividing by the sum of horizontal offsets in (B6). A drop at least $s$ then suffices for the downward test, while a smaller drop puts the sites within $4s$ of the highest one. The product bound applies with common target size $\gg d$ in both uses; the singleton allowance is absorbed since $d\ll JL$.

## 2. Three-distance records, especially (C3)

The number of heavy bins is at most $n/(8bq)$ for each owner because a distance can be counted in only three neighborhoods. The pair loss is at most $mn/(8q)$ in addition to $4J^2m=o(m^2)$. At a fixed first distance $t$, take the largest surviving scale $s$. Its tested half-open bins contain the full nonnegative portion of the **closed** interval $[t-s,t+s]$, since $t$ is strictly below its own right endpoint. No compatibility between different grids is necessary. Each record has at most two preimages per owner even for a zero radius.

[**Pach and de Zeeuw, Theorem 1.1**, p. 2](https://arxiv.org/pdf/1308.0177#page=2) gives a distinct-distance lower bound of order $h^{4/3}$ on a degree-two plane curve containing neither a line nor a circle. The constant depends only on degree; this theorem does not require irreducibility. Since the ambient set has at most $n$ distances including zero, the occupancy is $O(n^{3/4})$. A contained line factors out, leaving at most one other line and at most $4J$ owners altogether. Restricting to a positive-radius circle and equating the harmonics of degrees one and two forces a vanishing quadratic to be a multiple of the circle equation. Batch 1596 with $Q=n^{1/6}/2^{16}$ has $2^{96}Q^6=n$ exactly, so such a circle has $O(n^{5/6})$ sites. Empty and singleton loci cause no problem.

For invertible row matrices $U,U'$ of the translated partners, put $c=(|u|^2,|v|^2)^t$ and similarly $c'$. Equality of differences gives
$$
x'=(U')^{-1}Ux+\tfrac12(U')^{-1}(c'-c)=Mx+t.
$$
The equality of first radii restricts $x$ to a quadratic locus. If its polynomial vanishes identically, the constant term gives $t=0$ and the quadratic part gives $M^tM=I$. Then $U'M=U$, exactly congruence allowing reflections. For a collinear triple the difference pair lies on a line of slope $r$ and intercept $r(r-1)|u|^2$. Negative $r$, including $-1$, is allowed. Coincident lines determine the same signed ratio and length; otherwise they have at most one common point. In the mixed case the line pulls back under an invertible affine map. A shared record is counted by a site on the applicable locus, and one site gives only one record for a fixed triple. This verifies (C3).

For a record with shape multiplicities $a_\sigma$, the different-shape ordered-pair count is $s^2-\sum a_\sigma^2\ge s(s-h)\ge(s-h)^2$. Thus the total minority mass divided by $m^2$ is $O(\sqrt{Tn^{5/6}/m})=o(1)$. Discarding oversized disjoint supports costs at most $m^2/64$. Averaging the remaining records by owner count gives the indicated shape. Keeping the larger orientation class by record mass leaves $r\ge r_0/64$ owners; there are at most two normalized vectors per record in that orientation. This gives (C4) with no assumption that $r$ and $m$ are comparable.

## 3. Rectangular frames and angle aggregation

The cross-displacement identity follows by equating two directed differences and regrouping the endpoints. For each convex layer the nonzero displacement multiplicity is at most two by batch 1596; taking the norm triangle inequality over ordered layer pairs gives (A). Applying Cauchy twice to (C4), first over at most $8192Tr$ vectors and then over $mr$ input-frame pairs, gives $S\gg rm^3/T^2$.

For equal rotations conjugation produces translation by $A_k^{-1}A_i(j-i)$; summing the two displacement counts with (A) costs at most $3J^2r^2m$, including identities. For other pairs, the center $w$ is nonzero since $h_i^{-1}0=i$. Distinct concurrence classes intersect in at most one index, since two distinct direct inverse isometries cannot agree at two inputs. Thus $W^2/r\le W+W^2/(4r)$ and $W\le2r$. Every class lies on the circle of radius $|w|$ about its common inverse image.

For small-class $k$ one must compare common inputs **within the same destination layer**. This gives $Z^2/(mJ)\le2\sqrt r Z+2Jr^2$, so $Z=O(Jm\sqrt r)$ since $r\le m$. For large $k$ but small-class pairs, at most $2r^{3/2}$ pairs per $w$ cost at most $mW_w$ each. These contributions sum as claimed.

For large classes throughout, conjugation preserves the planar rotation matrix $B=A_iA_j^{-1}$. The image at frame $k$ is $Bx+(I-B)v_k$. With different centers the difference is $(I-B)(v_k-v_l)$, nonzero and independent of the input. Injectivity of one image bounds the overlap by the corresponding directed displacement count. Equal centers cost at most $R Z_{ij}$. This proves (C7). For a fixed nonzero $v_k-v_l$ the displacement distinguishes all rotation matrices, even the half-turn. At fixed $w$ and fixed $i$, specifying $B$ determines $h_i h_j^{-1}$ and hence $j$. Thus every angle multiplicity is at most $W_w$ and the sum of their squares is at most $W_w E_w$. Cauchy with (A) bounds the angle sum for **each fixed pair of distinct centers** by $\sqrt3 Jm\sqrt{W_wE_w}$. There are at most $W_w^2$ ordered index pairs to sum over.

For $E_w>0$ the quadratic inequality therefore gives
$$
Z_w\ll mR E_w+\sqrt J\,m W_w^{5/4}E_w^{3/4}
\ll mR^2W_w+\sqrt J\,mR^{3/4}W_w^2.
$$
The two sums use $\sum W_w\le2r$ and $\sum W_w^2\le4r^2$. Dividing all contributions by $rm^3$ and using $r\le m$ gives exactly (C8). At $J=n^{1/12}$, $R=O(n^{5/6})$, the four exponents in $n$ are $-5/6,-5/12,-1/3,-1/3$, respectively, with powers of $q$ at most two. This contradicts $Tq=o(n^{1/6})$.

## 4. Final rates and checks

The scale cancels in $b^2q^4\ll (JL)^6/D^4$. Also $q\ll JL$ ensures $m/J^2\to\infty$. By (2), $Tq=o(n^{1/6})$ follows, giving the claimed upper bound $O(nL+n^{23/24}(JL)^{3/2})$. After division by $nJ$ the second term is of order $n^{-1/24}J^{1/2}L^{3/2}$. It tends to zero in the stated little-oh range and can be made sufficiently small at a fixed small multiple of $n^{1/12}/(\log n)^3$. At the shorter scale $J\le n^{1/36}/\log n$ the second term divided by $n$ is bounded. A nonrare length uses more than $n$ edges, and the alternative of more than $n/128$ rare distances already beats the unconditional claim.

The supplied verifier cold-replayed. Run `python3 -B independent.py` and compare with `independent.out`. The independent diagnostics include 8,191 induced subgraphs, 740 exact infinite-tail envelopes, all pairs of 600 translated triples and their common records on a test grid, and a rectangular frame model with 26 frames and 46 test sites. At a shared $w$ it has two different large inverse-image centers of multiplicity 12 each; 19 angles and 76,032 ordered heavy quadruples with nonempty different-center overlap exercise the aggregation in (C7). These finite tests do not establish the asymptotic theorem on their own.
