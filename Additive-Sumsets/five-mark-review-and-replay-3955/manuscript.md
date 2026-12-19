---
title: "Five integers with distinct iterated sums"
subtitle: "The exact cubic constant, a finite construction, and a random threshold"
date: "19 December 2026 • Research review draft"
geometry: margin=0.87in
fontsize: 11pt
colorlinks: true
linkcolor: blue
urlcolor: blue
---

Let $D_5(h)$ be the minimum diameter of five integers whose unordered sums of exactly $h$ terms, with repetitions permitted, are all distinct. We prove
\[
 D_5(h)=\frac{7}{25}h^3+O(h^2),
 \qquad
 D_5(h)\ge \left\lfloor\frac{7(h+1)^3}{25}\right\rfloor+1.
\]
The main lower bound is computer-assisted: exact rational certificates cover a continuous one-parameter family of lattice problems. The proof does not determine the exact minimum for each $h$. This draft and its certificates were independently checked internally, not externally refereed.

# 1. Reduction to a critical determinant

Translate the five marks to $\{0,p_1,p_2,p_3,b\}$ with $0<p_1<p_2<p_3<b$. Write $v_i=p_i/b$ and $g=\gcd(p_1,p_2,p_3,b)$. A difference of two multisets of marks is specified by its middle three signed multiplicities $x$. Its first and last multiplicities are $-(\mathbf1-v)\cdot x$ and $-v\cdot x$. Thus the projected integer relations form the lattice
\[
 L=\{x\in\mathbb Z^3:p_1x_1+p_2x_2+p_3x_3\equiv0\bmod b\},\qquad
 \det L=b/g.
\]
The index follows from the size of the image of the linear map to $\mathbb Z/b\mathbb Z$. The least order of a collision represented by nonzero $x\in L$ is
\[
 N_v(x)=\frac{\|x\|_1+|v\cdot x|+|(\mathbf1-v)\cdot x|}{2}.
\]
Indeed the positive and negative parts of the five signed multiplicities have the same total; either sum can be padded to any greater order by adding copies of zero. This gauge is integer-valued on $L$. If the $h$-term sums are distinct, the rescaled lattice $L/(h+1)$ has no nonzero point in the interior of the unit ball of $N_v$.

Put $\alpha=v_1$, $\ell=v_3-v_1$ and $u=(0,s,1)$, with $s=(v_2-v_1)/\ell$. For $S=\mathbf1\cdot x$, the convex function $a\mapsto |a|+|S-a|$ is minimized at $0$ and $S$. Evaluating it at $v\cdot x=\alpha S+\ell(u\cdot x)+(1-\alpha-\ell)0$ shows $N_v\le N_u$. The unit ball of $N_v$ therefore contains that of $N_u$. The determinant-one shear
\[
 (X,Y,Z)=(x_1+(1-s)x_2/2,\ x_2,\ x_3+sx_2/2)
\]
takes the latter ball to $K_s$, given by
\[
 |Y|/2+\max(|X|,(1-s)|Y|/2)+\max(|Z|,s|Y|/2)\le1.
\]
Let $\Delta(s)$ be its critical determinant, the minimum covolume of a lattice with no nonzero point in the interior. Section 2 proves $\Delta(s)>7/25$ for $0<s<1$ with equality at both endpoints. Since the actual middle marks are distinct, their compressed parameter is strictly interior, and
\[
 \frac{b}{g(h+1)^3}\ge\Delta(s)>\frac7{25}.
\]
This proves the strict integral lower bound above.

# 2. Exact geometric certificate

Reflection by exchanging $X,Z$ reduces the calculation to $[0,1/2]$. At $s=0$, $K_0$ is a hexagonal bipyramid. The [endpoint certificate](https://github.com/blakestone-x/math/blob/39ecebd144ce2ae63153c5b9bcd9a6af036a5b8f/Additive-Sumsets/five-mark-endpoint-critical-determinant-3936/theorem.md) proves $\Delta(0)=7/25$ with an admissible witness and a complete lower census.

For fixed rational $s$, use Minkowski's critical six-contact basis theorem in the form of Betke and Henk, Lemmas 2.2–2.3. Assign facets to the six marked contacts in each of the two contact configurations. Necessary projection checks and exact symmetry orbits reduce the number of charts. For each chart, solve facet equalities, impose face inequalities, and branch on the simultaneous nonintrusion guards. These constraints give bounded rational polytopes; rank-drop cases are included. On each polytope the determinant is cubic in the affine basis coordinates. If $B_i$ are its vertex matrices and $T$ is the symmetric trilinear determinant polarization with $T(B,B,B)=6\det B$, then
\[
 \det\!\left(\sum_i t_i B_i\right)=\frac16\sum_{i,j,k} t_i t_j t_k\,T(B_i,B_j,B_k),\qquad t_i\ge0,\quad\sum_i t_i=1.
\]
After fixing the orientation, an exact coefficient lower bound certifies the whole polytope. A failing leaf is split into two closed rational polytopes and tested again; unresolved leaves are errors, not accepted samples.

Diagonal rescaling of $Y$ gives, for $s_0\le s_1$,
\[
 \Delta(s_0)\ge\frac{2-s_1}{2-s_0}\Delta(s_1),
 \qquad
 \Delta(s_1)\ge\frac{1+s_0}{1+s_1}\Delta(s_0).
\]
Each follows by locking one of the mixed $X,Y$ or $Z,Y$ facet coefficients and decreasing all the others in a linear inclusion. A lower bound at one rational shape thus certifies a real interval. The [deep anchor chain](https://github.com/blakestone-x/math/blob/a58bd3dad12be8f4f455c914e00d995db795efe8/Additive-Sumsets/five-mark-deep-anchor-chain-3953/theorem.md) reaches from $347653/5734400000$ to $1/2$. Four further anchors $a=1/n$, $n\in\{12288,36864,110592,331776\}$, each certify $\Delta(a)\ge 7/25+(41/500)a$. Write $k=41/140$. Their transfer intervals are
\[
 [(1-2k)a+ka^2,\ (1+k)a+ka^2].
\]
Consecutive intervals overlap in positive length: the upper end for $a/3$ minus the lower end for $a$ is $a/60-(8k/9)a^2>0$. The highest interval overlaps the earlier chain, and the lowest overlaps $(0,1/600000]$.

The [near-end certificate](https://github.com/blakestone-x/math/blob/5a5d0b91ee244b7533ee7797d19ac62568342c19/Additive-Sumsets/five-mark-exact-diameter-3954/endpoint-window.md) gives $\Delta(s)>7/25$ on that last interval. It inflates the fixed endpoint facet systems by explicit rational error bounds rather than sampling $s$. Each retained interval cell passes either a strict determinant bound corrected for matrix perturbations, or a certified local rigidity bound after transport into one of two explicit endpoint basis neighborhoods. The full census covers every shape; the overlaps put the interval boundaries in a strict part of another certificate. This proves the geometric claim. The uniqueness here is of the minimizing compressed shape up to reflection, not of critical lattices or of finite rulers.

# 3. An explicit improved construction

For even $m\ge10$ set
\[
\begin{aligned}
 p_1&=70m^2-27m+5, &p_2&=35m^2-21m+2,\\
 p_3&=35m^3-41m^2-6m+4, &b&=35m^3-6m^2-2m+1 .
\end{aligned}
\]
The increasing set is $\{0,p_2,p_1,p_3,b\}$. This is the original polynomial family with a relaxed parameter condition and sharp first collision. For clarity the following rows use the order $p_1,p_2,p_3,b,0$.

Take $A$ with rows $(2,3,2),(2,-2,-3),(1,2,-2)$, $y=(-2,-1,1)$, $w=yA$, and $M=mA+I$. The first four relation rows are $M$ followed by $-M_{3,*}+w$. Their signed minors give the displayed marks. The columns are saturated: any modular loss of rank reduces to a nonzero null vector of $[M;w]$ modulo a prime $p$. If $p\mid m$ this is impossible. Otherwise $Mz=wz=0$ implies $yz=wz=(wA)z=0$. The row determinant of $y,w,wA$ is $100$, so only $2,5$ remain. Direct field enumeration gives no nonzero null vectors for even $m$ modulo 2, or for any residue modulo 5. Thus the columns span all integer relations, and the marks are primitive.

The five completed relation rows have leading parts $A,-A_{3,*},-A_{1,*}-A_{2,*}$, with error rows $I$, $(-5,-2,-4)$, $(4,1,3)$. At the endpoint $v=(0,0,1)$ the inverse bound $\|z\|_\infty\le(2/7)N_v(Az)$ follows by evaluating each adjugate row on the endpoint vertices. The errors in relation order cost at most $11\|z\|_\infty$. Thus if $\|z\|_\infty\ge2$ the order is at least $7m-22>5m-8$. In the remaining cube there are 13 directions up to sign. In lexicographic order with first nonzero coordinate positive, their affine orders (slope, intercept) are
\[
 (5,-1),(6,0),(5,0),(5,5),(8,-2),(5,-4),(5,-7),
 (8,0),(5,1),(5,-8),(11,1),(8,2),(8,2).
\]
The signs used in these orders are stable for $m\ge10$; the greatest positive zero of a nonconstant coordinate form in this list is $9$. The first collision is exactly $5m-8$, at $z=(1,0,1)$, unique up to exchanging the two multisets. The signed coefficients in the indicated row order are $(4m+1,-m,1-m,m-9,7-3m)$.

Choose the least even $m\ge10$ with $5m-8>h$. For $h\ge32$, $m=(h+d)/5$ where $d=18-((h+8)\bmod10)$ is an integer from 9 to 18. Substitution gives
\[
 D_5(h)\le \frac7{25}h^3+\frac{372}{25}h^2+O(h).
\]
This is a uniform upper envelope from one construction. It does not determine the true quadratic term.

The final small-shape computations were replayed at the following exact inputs. The endpoint row is an interval certificate, not a sampled shape.

| Scope | Cells visited | Accepted leaves | Maximum depth |
|:--|--:|--:|--:|
| Anchor 1/12288 | 13,424 | 8,045 | 25 |
| Anchor 1/36864 | 14,856 | 8,761 | 27 |
| Anchor 1/110592 | 16,204 | 9,435 | 29 |
| Anchor 1/331776 | 17,676 | 10,171 | 31 |
| Endpoint through 1/600000 | 5,465 | 3,141 | 24 |

\newpage

# 4. Stability and the random threshold

The [outward expansion](https://github.com/blakestone-x/math/blob/846b985ddce403801c4caddaf02befbdfdbd02cd/Additive-Sumsets/five-mark-endpoint-equality-and-outward-slope-3941/theorem.md) is $\Delta(s)=7/25+(11/125)s+O(s^2)$ near zero. Together with strictness, continuity on the compact remaining range, and reflection, it gives $\Delta(s)\ge7/25+c\min(s,1-s)$ for some $c>0$. A distinct-sum set with diameter $b\le(7/25)(h+1)^3+O(h^2)$ consequently has $g=1$ for large $h$ and $\min(s,1-s)=O(1/h)$. One of the two gaps between its three inner marks is $O(h^2)$; no assertion is made about its location relative to the two outer marks.

In the fixed-five random model of [the joint lattice law](https://github.com/blakestone-x/math/blob/5a5d0b91ee244b7533ee7797d19ac62568342c19/Additive-Sumsets/critical-window-random-lattice-law-3812/theorem.md) and [the atom criterion](https://github.com/blakestone-x/math/blob/5a5d0b91ee244b7533ee7797d19ac62568342c19/Additive-Sumsets/critical-size-regularity-and-diameter-3813/theorem.md), let $h^3/q\to\lambda>0$. The limiting probability of attaining the maximum size is positive exactly when $\lambda<25/7$; it vanishes at equality. Below the cutoff the maximum size is eventually the unique mode. For $\varepsilon=1-(7/25)\lambda\downarrow0$, the limiting probability is $O(\varepsilon^5)$. Indeed the projected covolume is $R/(G\lambda)$, where $R$ is the span of the five uniform points and $G$ is the positive integer gcd variable. The Jacobian $\sqrt{1+\|v\|^2}$ in the graph coordinates cancels the corresponding factor in the norm of the mark vector. Collision freedom forces $G=1$, $R\ge1-\varepsilon$ and $\min(s,1-s)=O(\varepsilon)$ for small $\varepsilon$. The span density is $20r^3(1-r)$; conditional on the two outer points and first and last inner points, the remaining inner point is uniform between them. Thus $s$ is uniform independently of $R$, giving a necessary weight event of probability $O(\varepsilon^3)$.

Conditional on the weights and $G$, the sheared projected lattice is Haar at covolume $d=R/(G\lambda)$. On the collision-free event it is admissible for $K_s$ by compression. Let $S$ be the span of its vectors in the shell bounded by gauge values $1$ and $1+20\varepsilon$ in the sheared coordinates. If $\dim S\le1$, fix $S$ and contract $S^\perp$ by $1-2\varepsilon$. Write $N$ for the sheared gauge. Uniformly in $s$, $\|x\|_2/\sqrt3\le N(x)\le\sqrt3\|x\|_2$. The norm of an outside vector after contraction is therefore at least $(1-6\varepsilon)N(x)> (1-6\varepsilon)(1+20\varepsilon)\ge1$ for all sufficiently small $\varepsilon$; inside vectors are unchanged. The new lattice would still be admissible, but its determinant would be strictly below $(1-\varepsilon)d\le7/25$, a contradiction. Thus there are two independent shell vectors.

[Rogers's independent-pair mean formula](https://doi.org/10.1007/BF02392493) in dimension three (formula (8), with two independent vectors) gives conditional expected ordered independent-pair count $(\operatorname{vol}(\mathrm{shell})/d)^2=O(\varepsilon^2)$, after rescaling to covolume one. Here $d\ge7/25$ on the necessary weight gate, and the shell volume is $O(\varepsilon)$ uniformly. Combining this conditional bound with the $O(\varepsilon^3)$ weight event proves the claim. No matching lower order or finite-degree rate is asserted.

# Reproduction and sources

The [versioned proof](https://github.com/blakestone-x/math/blob/5a5d0b91ee244b7533ee7797d19ac62568342c19/Additive-Sumsets/five-mark-exact-diameter-3954/theorem.md) links the exact code and historical certificates. The review packet includes an offline replay entry point for a local checkout. From a complete checkout, run `node Additive-Sumsets/five-mark-review-and-replay-3955/replay.cjs`. The optional `--quick` mode is diagnostic only. The full replay verifies the finite certificates; the arguments above connect those certificates to the continuum family and to integer sums.

**Prior work.** Betke and Henk, *Densest lattice packings of 3-polytopes* ([arXiv](https://arxiv.org/abs/math/9909172)). Henry Shin, *Iterated-sumset spectra: The complete exponent law and its rank geometry*, §10 ([arXiv](https://arxiv.org/abs/2609.01690)), for the four-mark comparison and setting. A. W. Lam and X. Duan, *Optimal \(B_h(n)\) sequences* ([DOI](https://doi.org/10.1049/el:19890328)), for finite-search prior work. We make no claim of priority or external refereeing.
