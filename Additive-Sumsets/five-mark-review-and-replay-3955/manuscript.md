---
title: "Five integers with distinct iterated sums"
subtitle: "The exact eventual diameter and the sharp random threshold"
date: "19 December 2026 • Research review draft, revision 2"
geometry: margin=0.87in
fontsize: 11pt
colorlinks: true
linkcolor: blue
urlcolor: blue
---

Let $D_5(h)$ be the minimum diameter of five integers whose unordered sums of exactly $h$ terms, with repetitions permitted, are all distinct. We prove
\[
 D_5(h)=\frac{7}{25}h^3+\frac{27}{25}h^2+O(h),
 \qquad
 D_5(h)\ge \left\lfloor\frac{7(h+1)^3}{25}\right\rfloor+1.
\]
The main lower bound is computer-assisted: exact rational certificates cover a continuous one-parameter family of lattice problems. Section 7 gives the exact minimum for every sufficiently large integer $h$, without an explicit onset. This draft and its certificates were independently checked internally, not externally refereed.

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

# 3. An explicit construction and its first collision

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
This is a uniform upper envelope from one construction. Section 7 determines the true quadratic term by a different construction and a matching lower bound.

The final small-shape computations were replayed at the following exact inputs. The endpoint row is an interval certificate, not a sampled shape.

| Scope | Cells visited | Accepted leaves | Maximum depth |
|:--|--:|--:|--:|
| Anchor 1/12288 | 13,424 | 8,045 | 25 |
| Anchor 1/36864 | 14,856 | 8,761 | 27 |
| Anchor 1/110592 | 16,204 | 9,435 | 29 |
| Anchor 1/331776 | 17,676 | 10,171 | 31 |
| Endpoint through 1/600000 | 5,465 | 3,141 | 24 |

\newpage

# 4. Near-optimal rulers and the sharp random threshold

Write $D_0=7/25$. Every distinct-sum set with diameter $b\le D_0(h+1)^3+O(h^2)$ is primitive for large $h$. More strongly, after reflection if needed, its translated marks satisfy $p_1,p_2,b-p_3=O(h^2)$: three marks cluster at one endpoint and two at the other. The [universal endpoint classification](https://github.com/blakestone-x/math/blob/87955ae9b42694649e604cfab446ba1b4f69e012/Additive-Sumsets/five-mark-full-critical-lattice-classification-3959/theorem.md) and the contact estimates below give this condition for every such set, not just one construction. It is not a converse or a uniqueness result.

In the [limiting five-mark random model](https://github.com/blakestone-x/math/blob/5a5d0b91ee244b7533ee7797d19ac62568342c19/Additive-Sumsets/critical-window-random-lattice-law-3812/theorem.md), let $h^3/q\to\lambda$ and let $p(\lambda)$ be the limiting probability that all unordered $h$-term sums are distinct. The probability is positive precisely when $0<\lambda<25/7$. Put $\epsilon=1-D_0\lambda$. From below the threshold,
\[
 p(\lambda)=C\epsilon^{23/2}+O(\epsilon^{12}),
 \qquad
 0.158820398291\le C\le 0.158820398292.
\]
The explicit closed expression and a rigorous arithmetic enclosure are in §5. This statement concerns the *limiting* law, not a finite-$q$ window shrinking towards the threshold.

**Localization and the two-cluster condition.** Let $R$ be the sample span in the unit interval and $G$ the positive integer gcd variable. Conditional on the weights and $G$, the projected lattice is Haar at covolume $D=R/(G\lambda)$. Compression forces $D\ge\Delta(s)$, so $G=1$, $R\ge1-\epsilon$, and $s=O(\epsilon)$ after reflection. The last claim follows from the strict global comparison and the outward expansion $\Delta(s)=D_0+(11/125)s+O(s^2)$ near zero. Compactness of covolume-normalized admissible lattices places every candidate near an endpoint-critical lattice. The endpoint classification shows there are exactly six distinct lattices in the spatial orbit, in two local chart classes.

In a chart take six physical contact residuals $h_j=N_s(Bm_j)-1$ for the *compressed, sheared* gauge and three free entries $w$ of $A=10B$. All $h_j\ge0$. The determinant has positive shape derivative $\gamma$, positive residual derivatives $\mu_j$ and a positive definite quadratic form $Q$ in $w$:
\[
 |\det B|=D_0+\gamma s+\sum_j\mu_jh_j+Q(w)
       +O\big((s+\|h\|)^2+(s+\|h\|)\|w\|+\|w\|^3\big).
\]
Hence $h=O(\epsilon)$ and $w=O(\sqrt\epsilon)$. Write $\alpha=v_1$, $\delta=1-v_3$, $\ell=1-\alpha-\delta$. In each chart a smooth contact has opposite nonzero unsheared endpoint contributions $P=x_1+x_2$, $T=x_3$. Convex compression loses at least $(\alpha+\delta)$ times the distance of the compressed last contribution to the interval between zero and the total $P+T$. At the selected contact that distance is bounded away from zero, so admissibility forces $\alpha+\delta=O(\epsilon)$. For the deterministic problem use the rescaled lattice determinant $b/[g(h+1)^3]=D_0+O(1/h)$ and repeat the same argument with $1/h$ in place of $\epsilon$. This proves the claimed $3+2$ clusters.

**The limiting chart integral.** In the $s\to0$ patch set
\[
 r=(1-R)/\epsilon,\quad a=\alpha/\epsilon,\quad b'=\delta/\epsilon,
 \quad \sigma=s/\epsilon,\quad h_j=\epsilon u_j,\quad w=\sqrt\epsilon\,z.
\]
The span density is $20R^3(1-R)$, the ordered interior normalized weights have conditional density 6, and $G$ is independent with mass $1/\zeta(4)$ at one. The weight factor tends, after removal of $\epsilon^5$, to $120r/\zeta(4)$; the other patch doubles it. At each smooth contact the rescaled admissibility condition tends to $u_j\ge L_j(a,b')$, with $L_j=a|P_j|+b'|T_j|$ for opposing signs and zero for agreeing signs. The remaining seventh pair contributes the cone test $\Phi(z)\ge0$, where $\Phi$ is the maximum of the active facet forms on its tangent displacement. The limiting determinant budget is $\gamma\sigma+\sum_j\mu_j u_j+Q(z)=D_0(1-r)$. The five free residuals and three tangent variables contribute $\epsilon^{5+3/2}$, giving the exponent $23/2$. Full localization and the shell chart argument are given in the [sharp edge theorem](https://github.com/blakestone-x/math/blob/29640597dca442c60a9e08c5327e157341588557/Additive-Sumsets/five-mark-sharp-collision-free-edge-3961/theorem.md).

\newpage

# 5. Closed prefactor and certified evaluation

Use signed determinant delta measure on the sheet with the chosen orientation of $B$. Its lattice quotient mass is $D^2\zeta(2)\zeta(3)$. At determinant one this follows by unfolding the primitive first column: at column $e_1$ the remaining fiber is a free top row modulo its integer periods (volume one), with lower block carrying the determinant-one delta measure in one lower dimension. The ambient first-column measure is Lebesgue by invariance and this fiber has the indicated normalization by direct block coordinates at $e_1$. Siegel's primitive-vector mean gives quotient mass $V_j=\zeta(j)V_{j-1}$, starting with $V_1=1$. Scaling matrices by $D^{1/3}$ scales ambient volume by $D^3$ and the delta by $D^{-1}$. A negatively oriented basis uses the equivalent negative sheet, not a second copy. For the local change of variables, the pivot determinant in integer facet units is $4096$; six physical residuals convert by $40$ each. Thus $dB=10^{-9}40^6\,dh\,dw/4096=10^{-3}\,dh\,dw$ in both classes. The delta enforces the budget, so no second residual Jacobian is included.

Set $c_a=\sum_j\mu_j L_j(1,0)$ and $c_b=\sum_j\mu_j L_j(0,1)$. Translating $u_j$ by $L_j(a,b')$ leaves nine nonnegative linear-cost variables: six shifted residuals, $a,b'$ and $\sigma$. Their delta integral is the remaining budget to power 8, divided by $8!\gamma c_a c_b\prod_j\mu_j$. Radial integration of $z$ in the seventh-contact cone cancels the $8!$ and gives the factor $\pi^{3/2}f/(\sqrt{\det Q}\,\Gamma(21/2))$ with budget to power $19/2$. Finally $\int_0^1r(1-r)^{19/2}\,dr=\Gamma(21/2)/\Gamma(25/2)$. Here $f$ is the fraction *accepted* by the seventh contact after making $Q$ Euclidean. This gives
\[
 C=\frac{240\cdot10^{-3}D_0^{15/2}\pi^{3/2}f}
          {\zeta(2)\zeta(3)\zeta(4)\Gamma(25/2)\sqrt{\det Q}\prod_j\mu_j}
       \sum_{\text{six charts}}\frac1{\gamma c_a c_b}.
\]
In both classes $\mu=(4,4,3,3,4,3)/25$ and $\det Q=1920/2000^3$. The following list counts distinct lattices, not basis copies.

| Class | $\gamma$ | $(250c_a,250c_b)$ |
|:--|:--|:--|
| 1 | $12/125$ | $(48,30),(48,40),(46,40),(46,30)$ |
| 2 | $11/125$ | $(46,30),(46,40)$ |

The BigInt chart check finds the same Gram matrix in both excluded cones, in tangent Hessian coordinates:
\[
 \begin{pmatrix}
 320&40&40&-280\\40&880&-720&40\\
 40&-720&880&40\\-280&40&40&320
 \end{pmatrix}.
\]
The rays are cyclically ordered $1,2,4,3$ and diagonal $1$--$4$ splits into two congruent spherical triangles. For one of them the tangent of the half solid angle is $5\sqrt6/(4+\sqrt{11})$, by the triangle formula of van Oosterom and Strackee. Therefore the excluded solid-angle fraction is $\arctan(5\sqrt6/(4+\sqrt{11}))/\pi$, and $f$ is one minus this fraction. Substituting $\zeta(2)\zeta(4)=\pi^6/540$ and the half-integer gamma value simplifies the coefficient to
\[
 C=\frac{2058857500000}{25556881779}\sqrt{\frac76}\,
    \frac{1-\pi^{-1}\arctan(5\sqrt6/(4+\sqrt{11}))}{\pi^5\zeta(3)}.
\]
The scalar checker uses outward BigInt rounding, Machin's formula for $\pi$, alternating arctangent bounds, and the integral-test bracket for the tail of $\zeta(3)$. This gives the displayed certified enclosure without relying on floating-point arithmetic.

\newpage

# 6. Error estimate and reproduction

**Remainder estimate.** All scaled candidate domains and their limiting chart regions lie in the interior of a common bounded box, except at the imposed weight-domain faces. Solve for the sixth residual over this box by the uniform implicit-function estimate. Smooth scaled residuals and the determinant budget have error $O(\sqrt\epsilon)$; at the seventh pair, divide the gauge difference by $\sqrt\epsilon$ and the error is again $O(\sqrt\epsilon)$. Noncontacts retain positive slack. The indicator can differ from its limit only in boundary tubes of thickness $O(\sqrt\epsilon)$. The first five are sliced by their own $u_j$, the sixth by $r$ with nonzero derivative, and the last is covered by finitely many slabs of nonzero linear forms because the tangent displacement map for that contact is invertible. The weight faces are fixed or change by $O(\epsilon)$. Thus the volume difference and the change of smooth chart density are $O(\sqrt\epsilon)$, which gives the asserted $O(\epsilon^{12})$ after the scale factor $\epsilon^{23/2}$.

## Reproduction and sources

The [versioned proof](https://github.com/blakestone-x/math/blob/5a5d0b91ee244b7533ee7797d19ac62568342c19/Additive-Sumsets/five-mark-exact-diameter-3954/theorem.md) links the exact code and historical certificates. The review packet includes an offline replay entry point for a local checkout. From a complete checkout, run `node Additive-Sumsets/five-mark-review-and-replay-3955/replay.cjs`. The full driver runs 28 checks, including the endpoint-orbit census and both prefactor checks. The optional `--quick` mode is diagnostic only. The full replay verifies the finite certificates; the arguments above connect those certificates to the continuum family and to integer sums.

**Prior work.** Betke and Henk, *Densest lattice packings of 3-polytopes* ([arXiv](https://arxiv.org/abs/math/9909172)). Henry Shin, *Iterated-sumset spectra: The complete exponent law and its rank geometry*, §10 ([arXiv](https://arxiv.org/abs/2609.01690)), for the four-mark comparison and setting. A. W. Lam and X. Duan, *Optimal \(B_h(n)\) sequences* ([DOI](https://doi.org/10.1049/el:19890328)), for finite-search prior work. The normalization uses [Siegel's mean-value theorem](https://www.jstor.org/stable/1969027); the angular calculation uses [van Oosterom and Strackee](https://doi.org/10.1109/TBME.1983.325207). We make no claim of priority or external refereeing.

\newpage

# 7. The eventual exact minimum

The earlier construction in §3 gives a uniform bound but does not capture the true optimum. The [eventual optimum theorem](https://github.com/blakestone-x/math/blob/ef73b030fe70bd38fb08a9a3443479223fc7d161/Additive-Sumsets/five-mark-eventual-optimum-3969/theorem.md) determines the exact answer for all sufficiently large integer $h$. Put $H=h+1=10m+r$, $0\le r<10$. Then
\[
 D_5(h)=280m^3+(84r+24)m^2+Lm+K
       =\frac7{25}h^3+\frac{27}{25}h^2+O(h),
\]
where $(L,K)$ is chosen below. Conditions in a row are tested in order, with the final alternative used otherwise.

| $r$ | Conditions on $m$ and coefficient pair $(L,K)$ |
|:--|:-----------------------------------------------------------|
| 0 | $(18,1)$ |
| 1 | $(18,1)$ |
| 2 | $(46,4)$ |
| 3 | $(94,11)$ |
| 4 | $m\equiv2\bmod3$: $(170,27)$; else $m\equiv3\bmod13$: $(168,28)$; else $(166,38)$ |
| 5 | $m\not\equiv12\bmod23$: $(246,53)$; else $m\not\equiv2\bmod3$: $(248,48)$; else $(252,51)$ |
| 6 | $(336,72)$ |
| 7 | $(448,110)$ |
| 8 | $m\equiv1\bmod7$: $(588,170)$; else $(582,164)$ |
| 9 | $(730,229)$ |

The least eventual quasiperiod is $62{,}790$ by inspection of the linear coefficient in $H$: it singles out $r=3$ and then forces periods 3, 7, 13 and 23 in $m$. Each winning coefficient pair has a unique canonical construction, giving eventual uniqueness up to reflection and translation. The proof does **not** specify the first $h$ from which the formula always holds.

**Why the finite table is global.** The endpoint chart expansion in §4 also applies to a deterministic optimum at scale $1/H$. On each column of its normalized and unsheared relation basis, the signed total multiplicity of the two upper marks is an integer. This nonzero row is the value, up to $O(|w|+H^{-1})$, of a fixed invertible linear map on the scaled nonnegative weight gaps. Inverting it on the integer row gives one of a discrete set of possible first-order costs. The exact minimum over the endpoint charts is $6/25$, and an explicit primitive construction attains that cost to $O(H^{-2})$ in normalized determinant for every $H\bmod10$. The determinant lower bound retains the nonnegative integer slacks of the six *actual* contacts and a positive quadratic term in the tangent displacement. Completing the square proves that these slacks are zero, the discrete cost is exactly $6/25$, and the tangent displacement is $O(H^{-1})$ at every sufficiently large optimum. The only two minimizing reflected charts are the same lattice under a unimodular basis exchange. In its canonical representative, the three middle relation rows are $mA+E$, with $A$ a fixed integer matrix and $E$ a bounded integer perturbation; the six zero-slack equations leave exactly three integer parameters.

Strict convexity of the linear determinant coefficient leaves a finite range. Enforcing the seventh contact, mark order and lattice saturation gives the table. Run `node check-lower.cjs` and `node check-upper.cjs` in the eventual-optimum directory to reproduce these calculations, separately from the 28-step geometric and probability replay.
