# Independent internal audit: separating the heavy shells

**PASS** for the prefix estimate, unconditional asymptotic growth, and the distinct structural claim at $7/24$. This is an internal review of an asymptotic theorem, not formal verification, external review, a priority assessment, or a proof at every finite size.

Input SHA-256:

* theorem.md: 2447a14ba0d444f5c93c889afd5ed389fc24f4e43810f406d6842371cd3056ab
* verify.py: b4e653d2a55e27713463161376fc4df8cf3ce45dd35b54587c452aa0b4accf4a
* replay.txt: d523a480695e3c6761d5b2965e5a8bf77db5d6a55590a9f0f8148d8eb1210f6d
* independently reviewed input theorem from batch 1664: 02214ccfbc5b04eba00699f29e368e06f29b3cf8f2db1354ac5f6e683cc3a1bb

The supplied checker run in isolated Python 3 matched the frozen output exactly. [independent.py](independent.py) gives separate standard-library diagnostics with [independent.out](independent.out). These checks are examples, not a replacement for the proof.

## 1. The split and the retained density

Take either $\eta=2/7$ or, for the separate heavy-branch claim, $\eta=7/24$, under the stated sequence hypotheses. The hereditary estimate of batch 1640 did not require the old contradiction scale. Thus $D\ll H$ gives $H=o(n^\eta)$ and $H/D=o(n^{\eta/4})$ from $H^5/D^4=o(n^\eta)$. Since $D\to\infty$, that batch's established edge estimate also forces $H/n^{1/20}\to\infty$. At the larger scale $\eta/4=7/96<1/12$, so the original heavy-shell deletion at the **larger** $n^{3/4}$ cutoff still costs $o(nD/H)$. The retained pool has $|Y|\gg nD/H$, $B\gg H$ and $B\ll H^2=o(n^{7/12})$. In particular $|Y|/B$ grows faster than $n^{1-7/96-7/12}=n^{11/32}$ and the line bound is $o(n^{2/3})$.

The smaller cutoff $Cn^{2/3}$ instead defines the two parts. The conic and common-center inputs were checked for batch 1664, including its independent proximity argument. At that cutoff the distinct heavy circles are disjoint, concentric and number at most $n^{1/3}/C$. No occupancy subtraction at this smaller cutoff is needed.

Choose a fixed positive fraction before packing. Passing to a subsequence cannot decrease the original index gap of any two retained sites relative to their new index gap. The violation degree cannot increase. Thus strict support slopes at large gaps, the displacement bound, and the steep-degree bound persist. Crucially, the new full groups are consecutive in the restricted order itself. The radial inversion proof then applies from scratch, even for a test site in the final remainder. All rank gaps still refer to the full original distance list. The sum of active-column counts is therefore $O(n|Y'|)$, not a bound requiring even spacing of survivors in the initial pool.

Both choices of $s$ satisfy $B/s\to\infty$ since $1/24<1/20$. The Hamming packing count is below $B/(100s)$, because $34200<256^2$. The unused small parts cost at most $B/100$. For $a\ge s\ge16$, $\lfloor a/8\rfloor\ge a/16$ and at least $5a/8$ partners remain even after earlier choices. Thus the constant-$s$ branch is valid without assuming that $s$ diverges. In either branch one retains $m\gg|Y'|$ owners, so $q\ll\sqrt{dH}/D$ and $Bq^4\ll dH^4/D^4\ll H^5/D^4$.

In the heavy branch the label recovers the partners at a fixed owner since $i\ne O$ and the normalizing isometry is direct. At least $(5a/8)(5a/8-1)\ge a^2/4$ candidate labels remain. Saturated labels on that owner's radius require distinct earlier owners of that same radius, giving at most $s^2/16$ unavailable labels. The global cap is $O(n^{3/4-2/24})=O(n^{2/3})$. The orientation is fixed only later, so neither partner depletion nor any subsequent restriction increases the count.

## 2. Width and shape selection

Each usable rank gap corresponds to a splitting column active in that group. Summing over at most $B$ triples per group costs $O(\sqrt{Bs}\,n|Y'|)=O(mn\sqrt{Bs})$. At most $mB=o(m^2)$ pairs fail usability. A fixed sufficiently large width constant leaves at least half the ordered pairs. The weak radius filter retains at least half of these, counting ties only once within the chosen order. Two distinct anchors then imply the $m^2/8$ lower bound on record mass.

The rank support has size at most $O(nq^2Bs)=O(mBsq^3)$. Thus $Tq\ll Xs$ is $o(n^{1/3})$ even in the heavy structural claim: $7/24+1/24=1/3$ with the little-oh inherited from $X$. The squared relative cost of erasing cross-shape records is $O(Tq n^{-1/3})=o(1)$ by the reciprocal-radius lemma. Dropping overlarge supports costs at most $m^2/64$. After selecting one orientation a shape of positive average density still has a constant fraction of its original owners, since no owner contributes more than $m$ records. Its mass is $\gg rm$, and its support is both $O(Tr)$ and $O(nq\sqrt{Bs})$. The second estimate needs the common oriented shape.

## 3. Coincident centers are a separate term

For each retained owner, every normalized test lies on a circle of the form $(h_i(O),\rho(z))$ with $\rho(z)$ in the heavy list. This uses that **the tests too** come from the restricted owner pool. Distinct centers ensure at most two common points per ordered radius pair, even for equal radii. The bound is $2k^2=O(n^{2/3})$ per pair of indices with distinct centers.

When centers agree one cannot use that bound: circles of equal radius coincide. Instead the shape and orientation specify both of the first two label entries. The center specifies the last one, hence each center occurs at most $O(n^{2/3})$ times. Summing squares of center multiplicities gives $O(rn^{2/3})$ ordered equal-center pairs, diagonal included. Each costs at most $m$. Thus, with $r\le m$,
$$
\frac{(rm)^2}{Tr}\ll
\sum_{i,j}|D_i\cap D_j|
\ll n^{2/3}(r^2+rm)\ll rmn^{2/3}.
$$
This forces $Tq\gg n^{1/3}$, a contradiction. Only positive-density heavy pools are excluded at $7/24$; this is not a general rate at that power.

In the separate diagnostic, actual translated and rotated tests on concentric integer shells were filtered in both weak orders. The 80 examples include 6,468 off-diagonal center coincidences in addition to the diagonal, and 314,588 distinct-center ordered pairs. A separate reblocking test checked 623,943 individual rank increments using the original full rank list.

## 4. The off-shell obstruction and conclusion

Every circle containing more than $Cn^{2/3}$ owners would have been heavy in the original set, contradicting the chosen part. So the inverse classes have cap $R=O(n^{2/3})$, including the singleton case at zero radius. The proof of batch 1664 (F4) did not require a particular numerical exponent on $R$ or a divergent $s$: the only inputs are the two supports, the order gap and direct isometries with this class bound and distinct preimages of zero. The width parameter $s=16$ costs only an absolute factor.

Reconstructing from the raw upper terms $Br^2m$, $\sqrt B\,mr^{5/2}$, $mR^2r$, $m^{7/6}r^2\sqrt R$, divide by $rm^3$ and multiply by $K_0^2$. The powers of $(B,q,n)$ after the two-support inequality are
$$
(5/2,6,-1),\quad (7/4,5,-1/2),\quad
(2,8,-2/3),\quad (3/2,35/6,-1/2).
$$
The $q$ powers do not exceed four times those of $B$. With $X=Bq^4$ the four critical exponents for $X$ are $2/5,2/7,1/3,1/3$, respectively. At $X=o(n^{2/7})$ all four contributions vanish, including the zero-net-power second one. This excludes the other part. Every sequence has a subsequence with a fixed majority branch; no assumption of one branch persisting on the whole sequence is required.

The exponent in the edge estimate is $1-(2/7)/4=13/14$. The shorter prefix uses $(2/35)(5/4)=1/14$. For the unconditional lower bound the two-center estimate guarantees the claimed prefix exists eventually. If total rarity is at most $n/128$, choosing the constant in the prefix small enough makes the nonrare fraction less than one half by division by $Jn$; otherwise the lower estimate is immediate. All new rate constants remain unevaluated.

