# Fishburn's predicted constant three for maximum semiorders in interval orders is false

## 1. Problem and theorem

Let s(n) be the largest integer such that every n-element interval order contains an induced semiorder on at least s(n) elements. Equivalently, every n-vertex interval graph contains an induced unit interval graph on at least s(n) vertices; we use the order formulation. An interval order is represented by closed real intervals, declaring x<y precisely when the right endpoint of x is strictly less than the left endpoint of y. An induced semiorder is one that admits a representation by equal-length intervals. The finite forbidden-induced-suborder characterization says that a semiorder is precisely a poset containing neither 2+2 nor 3+1. Interval orders already exclude 2+2, so it is enough in an interval order to exclude an induced 3+1 (a chain of three and a fourth element incomparable to all three). Equivalently its incomparability graph must contain no induced claw K_{1,3}. We explicitly use this classical characterization.

Peter C. Fishburn, *Maximum semiorders in interval orders*, SIAM J. Algebraic Discrete Methods 2 (1981), 127–135, DOI 10.1137/0602016, actual primary article pp.128–135, proves s(n)>n/log₂n for n≥3, an upper coefficient 3 on a particular growing subsequence (Theorem 5), and all-order upper coefficient 6 (Corollary 1). His conjecture in the introduction is convergence of s(n)log₂n/n to some c in [1,3]. In §4, p.135, he explicitly names the predicted value 3. We disprove that predicted value, not the separate assertion that the normalized sequence converges.

**Theorem.** For this exact s(n),
\[
 \log_2 3\le \liminf_{n\to\infty}\frac{s(n)\log_2n}n
 \le \limsup_{n\to\infty}\frac{s(n)\log_2n}n
 \le 2<3.                \tag{1}
\]
In particular the proposed limit value three is impossible. The upper bound is for all sufficiently large orders, not only a selected subsequence. It follows via an explicit interval construction with uniform density in logarithmic length, and an entropy bound based on greedy disjoint witnesses in any candidate semiorder. The lower endpoint in (1) is the established partition consequence of Rain Jiang, Kai Jiang and Minghui Jiang (2021), fully credited below; the new contribution is the upper endpoint. No claim of determining the exact limit or proving convergence is made.

The 1982 follow-up *Aspects of semiorders within interval orders*, Discrete Math. 40, 181–191, DOI 10.1016/0012-365X(82)90119-4, deals in its abstract with the bounded-width versions, the exact small exceptions s(15)=s(16)=9, and the impossibility of a repeating growth pattern. These prior results are distinct. We directly verified its published abstract, but the full 1982 text was not accessible in the currently indexed source. We give the asymptotic upper proof below and do not claim a first exact small-order result.

## 2. Greedy witness intervals and the span constraint

Consider any nonempty finite family S of closed positive-length intervals contained in [0,1] representing a semiorder in their inherited relation; their lengths in this representation need not be equal. Greedily choose among the remaining intervals one with smallest right endpoint, denote it J_1 with right endpoint p_1, and delete all intervals containing p_1. Repeat on the remaining family to obtain J_1,...,J_k and p_1<...<p_k.

Every remaining interval after step j has right endpoint at least p_j, and if it does not contain p_j its left endpoint must be strictly greater than p_j. This proves inductively that the witness intervals J_1,...,J_k are pairwise disjoint, in strict left-to-right order. Every interval of S contains at least one selected endpoint because the procedure exhausts the family. If the original family has minimum length λ>0, their disjointness and containment in [0,1] imply k≤1/λ.

No interval I in S can contain three distinct points p_i,p_j,p_l. If it did, it would intersect the three pairwise disjoint witnesses J_i,J_j,J_l. The three witnesses form an ordered three-element chain. The interval I is distinct from all three, since a witness itself is disjoint from the other witnesses in this representation. Thus I is incomparable to each member of that chain, an induced 3+1, contrary to the semiorder hypothesis.

Assign each I to the first selected endpoint p_j it contains, and let C_j denote the resulting group. Every group is nonempty, since it contains its witness. For j<l−1 there cannot be any intersection between an interval I in C_j and one J in C_l. Otherwise the left endpoint of J is strictly greater than p_{l−1}≥p_{j+1} and I, already containing p_j, reaches beyond p_{j+1}. Hence I intersects both witnesses J_j,J_{j+1}, and also J. These three intervals are mutually disjoint: the witnesses are disjoint by construction, and their right endpoints are at most p_{j+1}, below the left endpoint of J. They are distinct from I, which intersects them. This would be an induced 3+1 with center I. Thus groups at index distance at least two are completely separated.

Let L_j be the minimum left endpoint in group C_j and R_j the maximum right endpoint in that group. They obey
\[
 p_{j-1}\le L_j\le p_j\le R_j,\qquad R_j<L_{j+2}\quad(j+2\le k),
\]
with p_0=0. The first inequality holds because p_j is the first contained selected point. The last strict inequality follows from the absence of edges between these groups, since L_{j+2}>p_{j+1}>p_j, and the extremizing intervals are actually members of their groups. Put L_{k+1}=L_{k+2}=1, so R_j≤L_{j+2} now holds for all j. Define
\[
 a_j=p_j-L_j,\qquad b_j=R_j-p_j\quad(1\le j\le k). \tag{2}
\]
Both are nonnegative, and $\sum_j a_j\le\sum_j(p_j-p_{j-1})=p_k\le1$. The sharper combined span bound is
\[
 \sum_j(a_j+b_j)=\sum_j(R_j-L_j)
     \le \sum_j(L_{j+2}-L_j)\le 2,
\]
by telescoping and the boundary pads (also valid for k=1). This is stronger than merely bounding the left and right portions separately using selected endpoints.

Every interval assigned to p_j has its left endpoint in [L_j,p_j] and right in [p_j,R_j]. For a prescribed length ℓ, after shifting x by p_j, the allowable left endpoints therefore lie in an interval whose length is
\[
 L(\ell;a,b)=\big|[-a,0]\cap[-\ell,b-\ell]\big|,\qquad
 a=a_j,\ b=b_j.                                    \tag{3}
\]
If the intersection is empty there are no starts. In all cases at most NL(ℓ;a,b)+1 grid points of spacing 1/N belong to this allowed interval, including the possibility of a single point at zero length.

## 3. Exact logarithmic quadrature and the entropy constant

For a,b≥0 the function L(ℓ;a,b), ℓ>0, is the intersection-length of one fixed and one moving interval. It vanishes outside [0,a+b], rises linearly to min(a,b), is constant between min(a,b) and max(a,b), and decreases linearly to zero thereafter. In particular as a function of t=ln ℓ it has total variation 2 min(a,b), vanishing also in the limit t→−∞. This remains true when one parameter is zero (then the length is identically zero). By Tonelli,
\[
 \begin{aligned}
 \int_0^\infty L(\ell;a,b)\frac{d\ell}{\ell}
 &=\int_0^a\int_z^{z+b}\frac{d\ell}{\ell}\,dz\\
 &= (a+b)\ln(a+b)-a\ln a-b\ln b=:F(a,b),             \tag{4}
 \end{aligned}
\]
where 0 ln 0=0. The inner integral is allowed to be infinite at z=0 when b>0; the outside integral is finite. For b=0 or a=0 both sides are zero, by direct computation or continuity.

The function F is nonnegative, increasing in each coordinate, positively homogeneous of degree one and concave. In the positive quadrant its partial derivatives are ln((a+b)/a), ln((a+b)/b), and its Hessian quadratic form is −(b u−a v)^2/[ab(a+b)]≤0 for direction (u,v). Continuity extends these properties to the closed quadrant. Homogeneity and concavity imply superadditivity: F(x+y)=2F((x+y)/2)≥F(x)+F(y). Thus from (2) and the span bound,
\[
 \sum_j F(a_j,b_j)\le F(\sum_j a_j,\sum_j b_j)
            \le (\sum_j(a_j+b_j))\ln 2\le 2\ln 2.       \tag{5}
\]
Here (F(a,b)/(a+b)) is binary entropy in natural units, bounded by ln 2.

We need a uniform discrete scale version of (4). For any log-step h>0 and any shift t_0, let t_i=t_0+ih (i ranging over all integers). For a continuous function f of finite variation, nonnegative integrable on R, compare h f(t_i) to its integral on [t_i,t_i+h]; their difference in absolute value is at most h times the variation on that interval. Summing over all i, first over finite ranges and then passing by nonnegativity and finite total integral, gives
\[
 \sum_{i\in\mathbb Z} L(e^{t_i};a,b)
 \le \frac{F(a,b)}h+2\min(a,b).                     \tag{6}
\]
Thus the same holds for any finite subgrid. This quadrature error is uniform over all locations, lengths and witness counts. Summing (6) over j and using (2), (5) gives the exact deterministic bound
\[
 \sum_j\sum_i L(e^{t_i};a_j,b_j)
             \le \frac{2\ln 2}h+2.              \tag{7}
\]
The constant on the right is independent of the interval family's number of witnesses.

## 4. Explicit extremal sequence and transfer to every order

Fix a positive h, equivalently a geometric scale ratio ρ=e^h>1 (one may choose rational ρ, so explicit rational intervals are possible). For large positive integer N, choose
\[
 \lambda_N=\frac{\lceil(\log_2 N)^3\rceil}N,\qquad
 L_N^{\max}=\frac1{\lceil\log_2 N\rceil}.
\]
For every length \(\ell_i=\lambda_N \rho^i\), i=0,1,...,q_N−1 where q_N is the number of values not exceeding L_N^{max}, include all closed intervals
\[
 [j/N,j/N+\ell_i],\qquad 0\le j\le\lfloor N(1-\ell_i)\rfloor,\ j\in\mathbb Z.
 \tag{8}
\]
For sufficiently large N the length range is nonempty. The intervals are distinct because either their length or left endpoint differs. Endpoints are rational if ρ is rational. They define a finite interval order P_N, with element count
\[
 q_N=\frac{\ln N+O(\ln\ln N)}h+O(1),
 \qquad n_N=\sum_{i=0}^{q_N-1}\big(\lfloor N(1-\ell_i)\rfloor+1\big)
             \sim \frac{N\ln N}h.                  \tag{9}
\]
Here the integer ceilings and maximum length tend to their indicated scales; the second estimate follows uniformly since every length ≤L_N^{max}=o(1), and the rounding error per length is ≤1. In particular ln n_N∼ln N.

Take an arbitrary induced semiorder S of P_N; if it is empty the bound is trivial. The inherited intervals represent it with minimum length at least λ_N, so the number k of greedy witnesses in §2 is at most 1/λ_N. For each assignment to first point p_j, count at each length ℓ_i by the interval of possible starts (3), using at most NL(ℓ_i;a_j,b_j)+1. Counting no more than all available intervals with those necessary endpoint restrictions, and invoking (7), yields
\[
 \begin{aligned}
 |S|&\le N\sum_j\sum_i L(\ell_i;a_j,b_j)+kq_N\\
 &\le N\left(\frac{2\ln 2}h+2\right)+kq_N\\
 &\le N\left(\frac{2\ln 2}h+2+o(1)\right).       \tag{10}
 \end{aligned}
\]
For the last line h is fixed; kq_N≤O_h(N/(\ln N)^2)=o(N) by the minimum length and (9). No assumption that the semiorder's equal-length representation agrees with the inherited intervals is needed: its induced relation alone forbids the three-witness configuration of §2.

Since P_N is an explicit counterexample to any larger guaranteed size, (9)–(10) imply
\[
 \limsup_{N\to\infty}\frac{s(n_N)\log_2 n_N}{n_N}
 \le 2+\frac{2h}{\ln2}.                     \tag{11}
\]
The same bound holds along *all* n. Indeed for sufficiently large n choose the least N (among N beyond a fixed construction threshold) with n_N≥n; such N exists since n_N→∞. Then N→∞, and n_{N−1}<n≤n_N. Formula (9) gives n_N/n_{N−1}→1 even if integer rounding causes occasional nonmonotonicity in n_N, so n_N/n→1. An arbitrary induced n-element suborder of P_N has largest induced semiorder no larger than that of P_N. Thus s(n) is bounded by (10) for that N, and the denominator change is asymptotically negligible. This proves the all-order form of (11).

Finally h>0 can be made arbitrarily small, independently of N, by choosing rational ρ↓1. The resulting upper constant is exactly 2, strictly below 3. The new upper proof of (1) and disproof of Fishburn's predicted value follow.

## 5. Established stronger lower endpoint

Rain Jiang, Kai Jiang and Minghui Jiang, *Partitioning an interval graph into subgraphs with small claws*, arXiv:2109.11498v1 (2021), actual https://arxiv.org/html/2109.11498v1, Theorem 1 and Corollary 1, prove the exact worst-case minimum number of parts with claw number at most v is \(\lfloor\log_{v+1}(nv+1)\rfloor\). Their v=2 case is precisely partitioning into proper interval graphs, equivalently semiorders in the order formulation, as they explicitly state. Thus
\[
             s(n)\ge n/\lfloor\log_3(2n+1)\rfloor,
\]
which proves the credited lower endpoint \(\liminf s(n)\log_2 n/n\ge\log_2 3\). Their theorem corrects and sharpens the earlier claimed partition bound of Frédéric Gardi, *On partitioning interval graphs into proper interval subgraphs and related problems*, J. Graph Theory 68 (2011), 38–54, DOI 10.1002/jgt.20539, directly inspected author PDF https://www.fredgardi.com/downloads/Gardi_JGT_08.pdf: Jiang et al.'s Appendix gives an explicit counterexample to Gardi's Lemma 2.3 and notes it affects Proposition 2.7. We therefore rely on the corrected Jiang et al. result, not the earlier flawed derivation. The exact number of necessary partition parts does not itself give a corresponding upper bound on largest single-part size. The new all-order upper in §§2–4 is independent of these partition results. No novelty is claimed for the lower endpoint.

## 6. Source and scope

Peter C. Fishburn, *Maximum semiorders in interval orders*, SIAM J. Algebraic Discrete Methods 2 (1981), 127–135, DOI https://doi.org/10.1137/0602016 ; actual scanned primary PDF in the volume https://www.electronicsandbooks.com/edt/manual/Magazine/S/SIAM%20Journal%20on%20Matrix%20Analysis%20and%20Applications%20%28SIMAX%29/V02.pdf, pp.127–135. Theorem 4's lower coefficient 1, Theorem 5's special-sequence upper coefficient 3 and Corollary 1's general coefficient 6, and the explicit §4 predicted value 3, are distinct antecedents. Fishburn's 1982 follow-up is https://doi.org/10.1016/0012-365X(82)90119-4. We credit the classical Scott–Suppes forbidden 2+2 and 3+1 characterization of semiorders, also used in the original literature. The upper construction here is an explicit dense placement at logarithmically spaced lengths, not the earlier binary hierarchy. The constant comes from the homogeneous entropy under the combined span constraint; the lower endpoint is the previously established exact partition bound of Jiang et al. (2021), correcting Gardi, not a new lower result.

The predicted limit value three is false. Whether s(n)log₂n/n converges, and what the exact lower or upper limit is, are not resolved by these bounds.

## Independent review and current evidence

Prior, discovery and Director independently cold HARD on the earlier mathematical proof, including greedy endpoints, logarithmic quadrature and concavity, discrete grid error and interpolation to all orders, for the earlier upper coefficient log₂(27/4). Prior, discovery and Director also independently cold HARD for the stronger span delta (no intersections at distance ≥2, extremal endpoint telescoping and entropy budget), establishing the current upper coefficient 2. The current final change removes the weaker original lower argument in favor of the definitive directly verified Jiang et al. antecedent (with its explicit correction to Gardi's earlier argument). Fresh 07:35 UTC direct WRS 14,045 and AIRR 5,362 broad Fishburn, semiorder, maximum induced proper/unit interval aliases found no exact matching upper coefficient; one unrelated AIRR interval-order balance record. Additional broad synonym searches identified Gardi 2011 and Jiang et al. 2021 (the latter repairs the former's flaw), now credited, and checked the 1982 source abstract (full text inaccessible in the indexed publisher source). Scoped screening does not certify exhaustive priority.

Fresh exact current targeted Fishburn upper-two and maximum induced cluster/disjoint-clique/interval graph searches found no matching largest-induced-size theorem; the exact Jiang partition theorem and Gardi historical result are explicitly credited. The actual 1982 full text remains inaccessible from the indexed primary publisher, with its abstract scope verified. Final attribution edits only; frozen mathematical proof. The prediction, not the separate convergence conjecture, is refuted.
