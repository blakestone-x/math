# Height compression under a bound on three-edge path records

**Conditional reduction through §21.4 of Price v1.** Let $N_3(P)$ count the ordered triples of successive edge lengths along injective three-edge paths on an $n$-point planar set $P$. Suppose along a sequence $n\to\infty$ that

$$
 N_3(P)\le C n^3 L^{-3/2},\qquad L=\log(2n),\qquad W=\log L
 \tag{P}
$$

with fixed $C$. Then, conditional on the intermediate arguments of [Liam Price, *A proof of the planar Erdős distinct distances conjecture*, v1](https://hexagonmath.org/2612.03581v1) ([PDF](https://hexagonmath.org/pdf/2612.03581v1), [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/)), with the modifications below, one gets the configuration (21.1) on $(1-o(1))n$ points for any sufficiently small fixed $\rho>0$. In particular after a similarity these points lie in a conjugation-stable number field of degree at most $200W^2$, are algebraic integers, and have logarithms of absolute values at every embedding bounded above by $\exp(L^\rho)$, with $n,L,W$ relabeled as in that assertion.

This is a parameter and hypothesis check. It relies on the underlying proofs in Price, including the entropy, incidence, residue and factorization arguments. It does not independently verify them. All numbered sections and formulas of the form (x.y) refer to Price v1. The argument parallels the [hinge reduction](../compression.md). The smaller comparison bound here requires different motion thresholds, including a change inside the proof of Proposition 4.1. Throughout, $L$ in the incidence upper bounds is the actual $\log(2n)$.

## 1. Comparisons, references and pins

For an arbitrary family $U$ of ordered nonzero segments, set $\alpha=|U|/n^2$, $m_r=\#\{xy\in U:|x-y|=r\}$, and $q=n^{-3}\sum_r m_r^2$. Comparisons are ordered and can use a segment twice. By the fixed-path estimate in [*Few hinge records force frequent distances on every family of segments*, §5](../hinges.pdf), if $\alpha n\ge L$,

$$
 N_3(P)\gg \frac{n^3\alpha^6}{q(\sqrt L+L^{2/3}q^{1/3})^2}.
$$

Combining this with (P) gives

$$
 \alpha\ll_C L^{-1/12}q^{1/6}+L^{-1/36}q^{5/18}.
$$

For $t=\max(1,N/n^3)$, it follows that

$$
 \sum_r m_r^2\le N\quad\Longrightarrow\quad
 \alpha\ll_C L^{-1/36}t^{5/18}. \tag{A}
$$

This last estimate includes $\alpha n<L$ trivially. In particular $N=O(n^3L^v)$ with $0\le v<0.1$ gives area $O_C(L^{-(0.1-v)5/18})$. Conversely if $\alpha\gg L^{-u}$ with fixed $0\le u<1/36$, then $q>1$ for large $n$ and

$$
 q\gg_C L^{0.1}\alpha^{18/5}\gg_C L^{0.1-3.6u}. \tag{B}
$$

The same inversion applies whenever $\alpha L^{1/36}\to\infty$. Constants in lower bounds can also depend on the fixed area constant.

For $K\ge1$, classes in $U$ of multiplicity at most $nK$ have combined area

$$
 \beta\ll_C L^{-1/10}K^{1/5}+L^{-1/26}K^{5/13}
 \ll_C L^{-1/26}K^{5/13}. \tag{C}
$$

Indeed apply the two-term estimate to their union using normalized energy at most $\beta K$, or use the trivial bound for $\beta n<L$. Given $N$ forbidden comparisons in $U$, choose in each class a reference minimizing the number of forbidden partners. Even the sum of the class means of these numbers, divided by $n^2$, is at most

$$
 O_C(L^{-1/26}K^{5/13})+\frac{N}{n^3K}
 \ll_C L^{-1/36}t^{5/18},\qquad K=L^{1/36}t^{13/18}. \tag{D}
$$

For the high classes divide the comparison count of each class by its size. The same bound works in either direction of comparison. For $U$ all nonzero segments, multiply by $n/(n-1)$ to get the probability upper bound under the original law $\Pi_0$ of §2.2, which chooses a uniform segment and then one uniformly at its length. This keeps exact uniform segment marginals, reversal symmetries and Jensen's lower bound (8.1).

**Pin selection.** At each $x$, keep one outgoing segment per distinct positive radius. Each length occurs at most $n$ times in the resulting family. By (C) its size, which equals the sum of all pinned distance counts, is $O_C(n^2 L^{-1/26})$. Delete points with more than $nL^{-0.02}$ radii, losing $O_C(nL^{-1/26+0.02})=o(n)$ points. Relabel $n,L,W$. Now each pin sees $O_C(nL^{-0.02})$ positive radii, and this cap persists on all subsequent restrictions, in these units. A line has $O_C(nL^{-0.02})$ points by using an extreme point. The hypothesis (P) persists under similarities and restriction to any fixed positive fraction, with a changed constant. For small test sets always use the surrounding configuration and its parameters.

## 2. Field, law and entropy obstruction (§§2–5)

Normalize $0,1\in P$ and write $F=\mathbb Q(P)$. Each affine line over a proper conjugation-stable subfield $E\subset F$ contains $O_C(nL^{-0.02})$ points. There is a pin outside it by normalization, and after moving the line to $E$ three equidistant points would give an invertible linear system over $E$ for that pin and its conjugate, as in §2.5. With $J=L^{0.02}$, the complex incidence argument therefore deletes $O_C(n^2L^{-0.02})$ segments. Use richness at least $\exp(L^{0.05})$ in (2.10). If the field generated by these multipliers were proper, it would be conjugation-stable by inversion. Comparisons on the remaining segments would cost at most $n^3J+O(n^3L^{0.05})$ by the direction test and (2.1), contradicting (B) at constant area. This proves generation and conjugation stability, and the line cap gives nontrivial conjugation. For any pair of distinct embeddings, after the same deletion, coincidences on a multiplier cost at most $n^3L^{0.02}$ comparisons as in §2.5.

Use the following cutoff in §§2–8 for middle motions, meaning $K_0\le k_g\le n/K_0$ on the surrounding configuration.

$$
 K_0=\exp(L^{0.035}),\qquad A_{\rm ent}=2W,\qquad Q=W,\qquad V=L^{0.02}.
$$

The two ends cost $O(n^3L^{0.035})$ by (2.1), also when imposing both target orders. Estimates (2.2), (2.3), (2.8), (2.9) use their stated variable $K_0$ with $L\le K_0^{0.01}$ for large $n$. The entropy law satisfying (2.4) is only needed in §8.7. In deriving (2.5) the integrated error from the tail is $O(L e^{A_{\rm ent}/2}K_0^{-1/16})=o(1)$. The rest of §2.2 uses (2.1) and the unchanged normalizer $n^3L$.

Use §3 unchanged. In Proposition 4.1 use the new $K_0,V$ in the proof. We have $Q^{30}\le V\le L^{0.08}$, $r=\lceil W^2\rceil$ or $2\lceil W^2\rceil$, $A_{\rm ent}+\log V=o(r)$. In §4.3, (4.8) still follows with $H=V^{1.5}$ and $B=\exp(Q^{11})$ in (2.3). Indeed

$$
 \log K_0=L^{0.035}\gg V^{1.5}=L^{0.03},\qquad Q^{11}=o(V).
$$

After division by the square root of the floor $\exp(-V^{1.3})$, the term involving $B^2(K_0^{-1/4}+e^{-2H})$ is $O(\exp(-V^{1.4}))$. This absorbs the log volume $O(dV)$ for $d=O(W^2)$. These are the uses of the original cutoff in the entropy argument. The other smoothing and block estimates use the same grid range and (2.5).

In §5.3 compare the violators of (5.6) with themselves after the separate segment deletion of area $a_0$. With $N$ inadmissible comparisons the remaining internal count is at most $N+O(n^3)$. Thus (A) gives an exceptional fraction $O_C(a_0+L^{-1/36}t^{5/18})$ for (5.7), including the diagonal. When the inadmissible probability is at most $p$, use (8.1) and (D) on the $O(n^3)$ comparisons to get $O_C(\sqrt{p+L^{-1/36}})$ apart from separate deletions.

## 3. Coordinate normalization and degree (§§6–8)

Use the affine identity (6.1) on all matches, valid for each embedding by solving for the motion coefficients from two distinct matches. Retain both target orders wherever required.

- **§§6.1–6.3.** The $O(n^3W)$ comparisons of oriented witnesses give area $O_C(L^{-1/36}W^{5/18})$. Count both orientations. At each fixed grid level the $O(n^3L^{0.035})$ omissions cost area $O_C(L^{-0.065\cdot5/18})$ by (A). Use a common loss $O_C(L^{-0.018})$ in the two comparisons with large sets at the median level and in the §5.3 extraction. Keep $v=\exp(-L^{0.03})$ in §6.2. The label count $L^{O(1)}/v$ is $o(K_0^{0.1})$, so both the singleton bound and §6.3's parent count fit. The retained masses, (6.3)–(6.5), the progression and the slope estimate (6.2) on $E_0$ have the same scales. In particular $K_0^{-1/4}$ is negligible even for $H=L^{0.01}$.
- **§6.4.** Take $\epsilon=L^{-0.0075}$. The outside-to-inside segments at area at least $\epsilon^2$ have normalized count $\gg_C L^{0.046}$ by (B). This exceeds the ratio test and the ends, together costing $O(L^{0.035})$ in those units. Hence enlarging the smallest disk containing $\epsilon n$ points captures all but $\epsilon n$ points of $E_0$. After normalization every disk of radius $1/2$ has fewer than $\epsilon n$ points. The separated family in the final disk argument has constant area and supplies $\gg_C n^3L^{0.1}$ comparisons. Thus Lemma 6.1 keeps (6.2), its disk estimate and the range $W^3\le H\le L^{0.01}$, with point loss $O_C(nL^{-0.0075})$.
- **§7.1.** For $r\le W^{10}$ the initial point loss is $O_C(rnL^{-0.0075})$. Nonregular segments in the intersection have area $O(re^{-W^3})$. The ends and $W^{O(1)}$ further exclusions of $O(n^3)$ comparisons each cost $O(n^3L^{0.04})$ altogether. The grid extraction loses $O_C(nL^{-1/60})$ points by (A). The logarithms of grid and degree counts and the motion test parameter $h=W^{100}$ are fixed powers of $W$, so (7.3) and the ensuing tests fit the smaller $K_0$.
- **§§7.2–7.4.** Use $\epsilon=L^{-0.0075}$ in the §7.1 application of §7.2 and in §7.4. In §7.2, $m^2\epsilon=o(1)$ and area $\gg\epsilon$ gives normalized count $\gg_C L^{0.073}$, leaving more than $n^3$ comparisons after omissions. The diameter estimate (7.6) therefore applies. Use its $O(m^2\epsilon n)$ losses through the maximum determinant steps of §7.3. In §7.4 both the zero-width test on $Y^2$ and the outside test on $A\times Y$ have area $\gg\epsilon^2$ even after the required segment deletions, since $rL^{-0.02}=o(\epsilon^2)$. Their exponent $0.046$ exceeds $0.04$, covering also the $O(rn^3L^{0.02})$ coincidence comparisons. Through induction the total point loss is $O_C(W^{O(1)}nL^{-0.0075})=o(nL^{-0.007})$. The motion exclusions have probability $O_C(L^{-1/60})$ by (D). Thus Proposition 7.1 holds with $O_C(L^{-0.007})$ replacing $O(L^{-0.01})$ in its point and probability losses.
- **§§8.1–8.6.** The preceding probability loss is $o(\eta)$ for the unchanged $\eta=L^{-0.006}$, so the initial witnesses in §8.1 still exist. Any $O(n^3)$ comparisons have probability $O_C(L^{-1/36})$. With $m=\lceil W^2\rceil$ and the $O(m\eta)$ extra orbit exclusions, the probability version of §5.3 costs $O_C(L^{-0.0025})$ since $\sqrt m L^{-0.003}=o(L^{-0.0025})$. The terminal grid has log label count $\le L^{0.0015}=o(\log K_0)$, and the $O(n^3 L e^{-W^{100}})$ grid-test exclusions cost $O_C(L^{-1/36})$ in probability. In §8.4 retain its own threshold $L^{-0.001}$ giving probability at least $L^{-0.002}$ by (8.1), hence more than $n^3$ comparisons after exclusions. In §8.5 probability $1-o(1)$ implies $\gg_C n^3 L^{0.1}$ comparisons by (D), sufficient for the prescribed-slope exclusions in a bin of fraction at least $\exp(-30mH_0)$. This leaves the contraction and (8.8) unchanged.
- **§8.7.** Now discard comparisons whose length has multiplicity at most $n$ on the surrounding configuration, with probability loss $O_C(L^{-1/26})$ by (C). Keep all coordinates and witnesses fixed. Condition $\Pi_0$ on all restrictions, of joint probability $1-O_C(L^{-0.0025})$. The resulting law $\Pi$ has $\sum\Pi^2\le\|\Pi\|_\infty\le 2/(n^2(n-1))\le e^{2W}/(n^3L)$, giving (2.4). Its endpoint laws are within $O_C(L^{-0.0025})$ of uniform on the retained $S$ in total variation, for $o(1)$ entropy error by the log label count. The scale selection uses (2.5), and the rescaled norms $\le e^{2T}$ with $T\le L^{0.001}$ fit $e^V$. The affine identities persist on all matches in $S^2$ of occurring motions. The modified Proposition 4.1 above rules out more than $100W^2$ embeddings. Finite generation gives Proposition 8.1 on the set after pin selection.

## 4. Spatial spread (§§9–10)

Use the geometric statements of §9 with both orientations. Keep $F=\exp(W^{6100})$ in §10, where $F$ now denotes the spread parameter.

**Initial scales.** In §10.2 use the physical coordinate of the modified Lemma 6.1. For this grid argument alone restrict to the narrower middle range with $K_{\rm grid}=\exp(L^{0.085})$. It is inside the range of (6.2), so the same upper bound applies on it. This allows the original log scales $W^{6000}\le T\le L^{0.08}$, with $O(T)=o(\log K_{\rm grid})$ as required for §5. The ends in the two target orders cost $O(n^3L^{0.085})$. By (A) each grid extraction loses $O_C(nL^{-1/240})$ points. At constant area (B) gives $\gg_C n^3L^{0.1}$ comparisons before these exclusions and the $O(n^3Le^{-W^{100}})$ tests. This suffices for the rotation test and for at least $n^3\exp(-4H_0)$ comparisons on the common arc of §10.2. The $O(W)$ scales together with the initial loss from Lemma 6.1 cost $O_C(nL^{-0.004})$ points. Hence (10.3) holds with this revised loss.

**Sparse grids.** In Lemma 10.2 retain the geometric conditions of (10.4) down to size $n/W^5$, using (P) on the surrounding configuration. In §10.5 use $B=L^{0.02}$ in (9.7). The pin cap and the real line incidence theorem omit $O_C(n^2L^{-0.02})$ segments on lines with more than $B$ points. The comparisons failing (10.7) in either order cost $O(n^3L^{0.02})$ since $\log F=o(L^{0.02})$. Include any fixed number of $O(n^3)$ additional exclusions. By (A) a family with all comparisons excluded has area $O_C(L^{-1/45})$ before restoring the rich-line segments, and $O_C(L^{-0.02})$ after.

At the §10.5 weighted median each point in an offending cell has at least half the current population as mismatched partners. Thus the point loss is $O_C(nW^5L^{-0.02})=o(n/W^5)$, giving the same lower bound $n/(2W^5)$ and the mass ranges for (10.8). At the end of §10.6 the restored bad area is $o(W^{-10})$, so the positive proportion of long segments with popular sum or bisector persists even for $|P'|\ge n/(10W^5)$. The additive energy argument therefore applies.

In §10.8 the union of the extracted pieces has segment area $\gg W^{-10}$ after rich-line deletion. By (B) the count $\gg_C n^3L^{0.1}/W^{36}$ exceeds both the $O(n^3L^{0.02})$ exclusions and the $O(n^3 H_0)$ bound with $H_0=(W^{100})^{2000}$. This completes the sparse-grid contradiction. In §10.9 the initial loss $O_C(nL^{-0.004})$ is $o(n/W^4)$, so Proposition 10.1 retains its stated loss. Its final reference argument now uses (D), giving loss $O_C(n^2 L^{-1/45})$ on any restriction with $O(n^3L^{0.02})$ excluded comparisons, apart from the separate $O_C(n^2L^{-0.02})$ line deletion.

## 5. Local coordinates and orders (§§11–17)

For this part use only the unrestricted regime. Set

$$
 S=L,\qquad H=L^{0.0005},\qquad K_0=\exp(L^{0.015}).
$$

Keep the segment area threshold $S^{-0.02}$ in §11.1. Replace its comparison lower bound by

$$
   n^3 L S^{-0.976}=n^3L^{0.024}. \tag{E}
$$

Every family of segments at that area, regardless of its number of rectangles, gives $\gg_C n^3 L^{0.028}$ comparisons by (B), strictly more than (E) for large $n$. The ends cost $O(n^3LS^{-0.985})$ for either or both target orders. With $J\le \exp(H^{19})$, $\lambda\le(2JS)^{-16}$, (2.6) also fits this bound because $\log(2J)=O(L^{0.0095})$ and $L J^{3/2}\lambda^{1/4}=O(L^{-3})$. All fixed powers of $\log S$ are $o(H)$, and $H^2=o(\log K_0)$.

- **§§11.2–11.4.** Write $C_1$ for the fixed rectangle exponent in §11.1. In §11.2 the costs divided by $n^3L$ are bounded by $O(S^{2C_1-D/4})$ for repeated incidences and $O(S^{2C_1+4D}\exp(H^2)/K_0)$ for singletons, with $D=1000(C_1+10)$. Both are $o(S^{-0.985})$. The parent counts in §11.3 have log $O_b(H)+O_{C_1}(\log S)$ for fixed list length $b$, fitting (2.9). In setting 2 the child fraction $\le e^{-2H}$ in (11.3) absorbs any fixed powers of $S$. In §11.4 the restrictions per side pair have relative costs $O(S^{-D/4}+rS^{6D}/K_0+S^{-D})$ with $\log r=O_b(H)$, and the unpopular candidates cost $O(S^{-77D/2+8D})$. Even summing over rectangle pairs, these middle costs are negligible compared with the ends. Thus the relevant total costs are $O(n^3LS^{-0.985})$, contradicting (E) whenever area $S^{-0.02}$ is attained. The area losses $S^{-0.015}$ and fraction losses $S^{-0.005}$ stay unchanged.
- **§11.5 and §12.** Further removals of $o(1)$ of each side leave area above $S^{-0.02}$. After both directions of incidence restrictions at least $\tfrac12 n^3 LS^{-0.976}$ comparisons remain. Pigeonholing at most $S^{2C_1}$ rectangle pairs and keeping a fraction $S^{-O_{C_1}(1)}$ for the intersection test gives the family of size $n^3 LS^{-O_{C_1}(1)}$ for (11.7). In §12.1 the summed estimate (12.3) and (E), after subtracting the ends and negligible $K_0^{-1/4}$ errors, give $S^{-0.976}\ll S^{O_{C_1}(1)}/\sqrt{\min(M,p)}$. Here $M=\lceil\exp(\sqrt H)\rceil$ exceeds any fixed power of $S$. For §12.2 divide (12.3) by the size of the §11.5 family as before. Only powers depending on $C_1$ change, preserving the independence from list length, primes and residue degrees in (12.1). Choose all later constants with those powers.
- **§13.** The light shells and groups use (13.1) with $\lambda\le S^{-100}$, giving relative cost $O(S^{-25}+K_0^{-1/8})$ in the middle. The other groups in §13.2 sum to $O(S^{-2})$ there. In §13.3 the two exponents of decay exceed $B+10$ before summing over $\le S^B$ groups in that section's notation. Singleton terms with $K_0$ in the denominator remain negligible. In each test add the ends once and compare with (E).
- **§§14–15.** Keep §14 and the unrestricted tests in §§15.1–15.3 with $K_* = \sqrt n F^{50}$ from §10. The stopping rule in §15.4 is separate from (E). Change its threshold in the unrestricted case and the corresponding upper loss in Proposition 15.1 to $nL^{-0.006}$. If reached, the removed set has segment area $\gg L^{-0.012}$ even after the §10.9 line deletion. This gives $\gg_C n^3L^{0.0568}$ comparisons by (B), exceeding the total cost $O(n^3(L^{0.02}+\log S+LS^{-30}))$ from §10.9, large multiplicities and (15.8). No reference deletion enters this step. The retained set still has size $(1-o(1))n$ and (15.2) is unaffected.
- **§16.** In §16.1 use the §10.9 reference argument separately in the $O(W)$ groups. The other exclusions there are $O(n^3L/F^5)$, $O_b(n^3LS^{-15})$ and $O(n^3L/R^{0.1})$ with $R\ge L^A$ for sufficiently large fixed $A$, so the comparison budget per group is $O(n^3L^{0.02})$. The combined line and reference loss $O_C(n^2 W L^{-0.02})$ still gives a positive power saving in Proposition 16.1, reducing $c_\theta$ as needed. Each squared length fixes the sums of the two normalized orders at every place, as required for the allocation count.
- **§17.** In §17.1 the light vectors use $\lambda\le S^{-20}$ in (13.1), of relative middle cost $O(S^{-5}+K_0^{-1/8})$. The residue tests use (12.1) with its resulting constants. In §§17.2–17.3 the recorded groups have relative middle cost $O_a(S^{-50})$ after summing and the final remainder uses $\lambda=O_a(S^{-50})$ in (13.1). In §17.4 the repeated counts sum to $O_b(n^3LS^{-10})$, while singleton costs are negligible for fixed $b$. Thus all these tests still contradict (E) after adding the ends. The agreement count §17.5 follows with the same dependency order.

## 6. From orders to heights (§§18–21.4)

The simultaneous oriented witnesses of §18.1 have $O_A(n^3W)$ comparisons. By (A) the loss in area is $O_{A,C}(L^{-1/36}W^{5/18})=o(1)$, including both orientations. In §18.2 use the new $H=L^{0.0005}$ for §17. Its condition $d\log p\le 100W^2 A W<\sqrt H$ holds eventually. Summing the §17 exclusions over at most $d$ applications still gives $o(n^2)$ lost segments. The ideal and unit counts thus give the same displacement bound per squared length.

Before summing over lengths discard full length classes of multiplicity at most $n$ in the surrounding configuration. This symmetric deletion costs $O_C(n^2L^{-1/26})$ segments by (C), and at most $n$ lengths survive. Require passage in both orders, and let $M$ be the set of retained displacements in the §18.2 set $U$. Then $|M|\le n\exp(3L^\gamma)$ in that section's notation. Delete vertices missing more than $|U|/4$ neighbors, counting the diagonal as missing. This leaves $(1-o(1))n$ vertices. Every difference of two such vertices has at least $|U|/2$ representations in $M-M$ from common neighbors in $U$, proving (18.1) even for differences on discarded segments.

Use the algebraic arguments of §§19–20 and the covering (21.3) obtained from (18.1) as in §21.4. For the final bad segments in §21.3, (A) turns the cost $O(n^3(1+L^{3\tau}))$ into area

$$
 O_C\big(L^{-1/36+5\tau/6}\big)=o(1),
 \qquad \tau=\xi/4,\qquad 0<\xi<\min(0.01,\rho/10).
$$

Restoring the preceding exceptions still costs $o(n^2)$ segments. A base point with $(1-o(1))n$ good partners gives the height assertion under (21.3). Finally apply the field-generation argument above to the normalized remaining differences as in §21.4. The pin cap persists and the degree does not increase. A fresh proper progression now gives (21.1). The length deletion in §18 was used only for counting $M$ and imposes no constraint on a later sieve. This establishes the conditional structural reduction under (P).
