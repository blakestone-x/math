# A two-singleton bound for five-shell orthonormal eigenframes in eight coordinates

## Statement and context

Let $\mathbb T^3=\mathbb R^3/(2\pi\mathbb Z)^3$ have its standard flat metric. Suppose that the five real maps $F_t:\mathbb T^3\to\mathbb R^M$, indexed by
$$
\mathcal T=\{32,33,441,2466,2467\},
$$
satisfy $-\Delta F_t=t F_t$ and are pointwise orthonormal. A *singleton* means a column whose Fourier support consists of exactly one antipodal pair. The equation for a Fourier coefficient at $q\in\mathbb Z^3$ restricts it to $|q|^2=t$, so all the fields are finite Fourier sums.

**Theorem.** For $M\le9$ there are at most three singletons. For $M=8$ there are at most **two**. In particular an eight-coordinate solution would have at least three nonsingleton columns and at least eight antipodal pairs across its five shells.

The [eight-coordinate lower-bound paper](https://github.com/blakestone-x/math/tree/107a6f14252092e3bc2f1ef0fe47844537ea5ea8/stochastic-wall-transport/sharp/driver-support/eight-driver-lower) gives the unrestricted lower bound $M\ge8$ in this problem. The theorem here is instead a necessary restriction on the supports at the borderline dimension. It neither excludes nor constructs a solution at dimension eight or nine. It does not invoke a reduction from any physical optimization problem.

The proof is self-contained, apart from elementary algebra and the exact lattice checks reproduced in [verify.py](verify.py). An initial single-pair screen led to the low-shell fiber calculation below. We give a uniform proof of all six possible triples containing shell 32, rather than assuming that screen as a black box. The key additional observation is that doubling the frequency of a real scalar projection forces an *integral chord center* in the two-coordinate residual. This turns two potentially many-mode columns into a pair of coupled, separated frequency tests.

## 1. Constant planes and what remains

Write $e_q(x)=\exp(iq\cdot x)$; star on a Laurent polynomial denotes complex conjugation on the torus, so it conjugates coefficients and reverses frequencies.

A singleton on shell $s$ is $S_p(x)=a\cos(p\cdot x)+b\sin(p\cdot x)$ for constant orthonormal real vectors $a,b$, since the norm is identically one. Its plane is the fixed real span of $a,b$. Distinct singletons have orthogonal planes: the four sums $\pm p\pm p'$ are distinct for frequencies from different positive shells, so the four bilinear pairings of the complex coefficients are zero. This implies the asserted orthogonality of the real spans.

Let $J$ be a quarter turn on a singleton plane. The projection onto that plane of an orthogonal column on shell $t\ne s$ is $g J S_p$, where $g$ is a real Laurent polynomial (the dot product with $J S_p$). Differentiating and separating the coefficients along $J S_p$ and $S_p$ gives
$$
-\Delta g=(t-s)g,\qquad p\cdot\nabla g=0.
$$
In particular $g$ vanishes for $t<s$. Otherwise its frequencies are transverse to $p$ and have squared length $t-s$.

**Scalar obstruction.** Squares of real scalar Laurent polynomials on pairwise distinct positive shells cannot sum to one. Indeed, take any nonzero coefficient on a largest *occupied* shell, at $q$. The mode $2q$ of the sum of squares can only come from $q+q$ on that shell by equality in the triangle inequality, and its coefficient is the square of a nonzero complex number. The assertion includes the trivial case of no occupied shell and permits positive scalar weights by rescaling.

Four singleton planes would leave at most one fixed coordinate in dimension at most nine. The fifth column would have squared norm a sum of squares of real scalar projections on distinct shells $t-s$ and, at most, a scalar on its own shell $t$. This contradicts the obstruction. Thus there are at most three singletons.

Now suppose $M=8$ and there are exactly three. Their orthogonal complement is a constant plane, identified isometrically with $\mathbb C$. For a nonzero complex Laurent polynomial $y$ and any direction $w$, the support width of $yy^*$ in direction $w$ is twice that of $y$. Indeed the extreme face term of a product is the product of the two extreme face terms; this is nonzero because the Laurent ring is a domain. Consequently a modulus-one Laurent polynomial has just one frequency. A column confined to the residual plane would therefore be single, contrary to there being just three. In particular **32 is single**, as its column could not project onto any strictly higher singleton.

## 2. One scalar and a residual plane

Order the two nonsingle columns as $F_t,F_m$ according to this table. In each row, of the three singletons just the one on shell $s$ can have a nonzero projection of $F_t$ onto its plane.

| Singleton shells | $s$ | $t$ | $m$ |
|---|---:|---:|---:|
| 32, 33, 441 | 441 | 2467 | 2466 |
| 32, 33, 2466 | 2466 | 2467 | 441 |
| 32, 33, 2467 | 32 | 441 | 2466 |
| 32, 441, 2466 | 32 | 33 | 2467 |
| 32, 441, 2467 | 32 | 33 | 2466 |
| 32, 2466, 2467 | 32 | 33 | 441 |

The only exclusions other than higher shells needed for the table are
$$
 (s',t)=(33,441),\ (32,2467),\ (33,2467):
 \qquad |p'|^2=s',\quad |v|^2=t-s',\quad p'\cdot v=0
$$
has no integral solution in each case. See §5 for the elementary exhaustive calculation.

Fix the singleton frequency $p$ on shell $s$. For $F_t$ write $g$ for its scalar on the $p$-plane and $y$ for its complex residual. Thus
$$
     |y|^2=1-g^2,\qquad \operatorname{supp} g\subseteq
     \{v: |v|^2=t-s,\ v\cdot p=0\},\qquad
     \operatorname{supp} y\subseteq\{a:|a|^2=t\}.
$$
Here $g\ne0$ by the last paragraph of §1, and $y\ne0$ by the scalar obstruction.

**Carrier lemma.** For each row there exist integral $v,b$ with $v\cdot p=v\cdot b=0$, $|v|^2=t-s$, $|b|^2=s$ such that
$$
     g=g_+ e_v+g_- e_{-v},\qquad
     y=e_b\gamma,\qquad
     \gamma=C e_v+G e_{-v},
$$
where all four displayed coefficients are nonzero. For $(s,t)=(32,441)$ or $(441,2467)$ one has $b=\pm p$.

*Proof.* Take any frequency $v$ of $g$. The coefficient of $g^2$ at $2v$ is nonzero by the same extremality as above. Thus some $a,a'$ of $y$ satisfy $a-a'=2v$. Write $b=a-v=a'+v$; this is an integer vector, not merely a half-integer one. Since $|b\pm v|^2=t$, adding and subtracting gives $|b|^2=s$ and $b\cdot v=0$.

When $t-s=1$, the shell-32 directions are signed permutations of $(4,4,0)$ and the only shell-2466 directions admitting a perpendicular coordinate unit are signed permutations of $(21,45,0)$. In either case the transverse unit must be in the unique zero coordinate. Thus $g$ has just the pair $\pm v$. The width calculation applied in two independent directions perpendicular to $v$ then places the support of $y$ on the line through $b$ parallel to $v$. The sphere meets this line only at $b\pm v$, both already present.

For the other two possibilities, the exact lattice fact of §5 is that **every** integer $b$ with $|b|^2=s$ and $b\cdot v=0$ is $p$ or $-p$. The width in direction $p$ of $1-g^2$ is zero, so all frequencies of $y$ have one common $p$-coordinate. The chord just found determines that coordinate to be $b\cdot p$ for one fixed choice of $b=\pm p$. It follows that $e_{-b}y$ has every frequency perpendicular to $p$ and of squared length $t-s$. Together with $g$ its real and imaginary parts therefore form a unit three-coordinate field with frequencies on one circle in $p^\perp$.

Such a field uses only one antipodal pair. For a nonzero sum of two vectors on this circle its two summands are unique up to order: their midpoint is fixed and the half-chord in the two-dimensional plane is perpendicular to that midpoint, with fixed norm. In the squared norm identity, a frequency and itself thus give an isotropic coefficient vector in the complex bilinear dot product. Different antipodal pairs give mutually orthogonal real coefficient planes, since for either sign of either frequency the sum is nonzero and unique. Each occupied pair spans a real plane (the real and imaginary parts of a nonzero isotropic coefficient have equal positive length and zero dot product), so two pairs cannot fit in three real coordinates. The pair already seen in $g$ is the required one, and the chord of $y$ supplied both coefficients. This proves the lemma. $\square$

## 3. The second residual and its transverse support

Write $H$ for the real scalar projection of $F_m$ onto the $p$-plane, $z$ for its complex residual, and put $Z=e_{-b}z$. The other scalar projections of $F_m$ may be present; they do not occur in its dot product with $F_t$. Orthogonality gives
$$
                  \gamma^* Z+\gamma Z^*=-2gH.                  \tag{1}
$$
The frequencies of $H$ satisfy $|q|^2=m-s$ and $q\cdot p=0$; those of $Z$ satisfy $|q+b|^2=m$.

**Fiber claim.** In every row, both $Z$ and $H$ have support in
$$
                \Gamma_b=\{q\in\mathbb Z^3:q\cdot b=0,\quad
                                    |q|^2=m-s\}.               \tag{2}
$$

Here are the details, including the case that $b$ and $p$ differ in direction. Project frequencies orthogonally onto $v^\perp$ and group them into fibers indexed by the projected vector $l$. The original frequencies in the fiber have the form $l+\alpha v$; $\alpha$ may be rational. In a fiber of $Z$ their squared longitudinal coefficients obey
$$
              \alpha^2=(m-|l+b|^2)/|v|^2 .
$$
In the corresponding fiber of $Z^*$ the expression is $(m-|l-b|^2)/|v|^2$. If the $H$ fiber vanishes, either both left-hand fibers in (1) are zero or their largest absolute longitudinal degrees must agree. In fact multiplying by $\gamma$ or $\gamma^*$ increases the largest absolute degree of a nonzero such fiber by exactly one: at an upper or lower extreme of maximal absolute degree the corresponding further endpoint has a single nonzero product. Thus nonzero fibers with zero right hand side require $b\cdot l=0$, and all their longitudinal translates are then perpendicular to $b$. If $b=\pm p$, any nonzero $H$ fiber already has $l\cdot b=0$; this proves (2) in that case. If $m<s$, $H=0$ and (2) follows too, with $\Gamma_b$ empty.

It remains to consider $b$ not parallel to $p$ and $m>s$. Only $(s,t)=(32,33)$ allows this. Use coordinates with $v$ vertical. The horizontal vectors $p,b$ have entries $\pm4,\pm4$ and are perpendicular. A nonzero $H$ mode would have horizontal part along $b$ with entries of magnitude $k$ and vertical coordinate of magnitude $j$, where $2k^2+j^2=m-32$. The table lists every solution with $k,j\ge0$ and the two formal squared vertical powers for the corresponding $Z,Z^*$ fibers.

| $m$ | $(k,j)$ | Squared vertical powers in increasing order |
|---:|:---:|:---:|
| 441 | (12,11) | $-71,\ 313$ |
| 2466 | (33,16) | $-272,\ 784$ |
| 2467 | none | none |

Here $v$ is an integral unit, so vertical powers are integers. In the first row neither value is an integral square; in the second only $784=28^2$ is. A nonzero $H$ fiber in the second row would have degree $17$ after multiplication by $g$, whereas the entire left side in that fiber either vanishes or has degree $29$ (only one of the two summands is available). In the first row the left side is zero and the right side nonzero. Both are impossible, so $H=0$ in all these off-axis cases. The preceding homogeneous-fiber argument proves the claim.

## 4. Separating the two carriers

No $q,q'\in\Gamma_b$ have $q'-q=2v$. This is also checked in §5. For $s=441$, the only such row has $m-s=2025<|v|^2=2026$; for $s=2466$ the set is empty. For $s=32$ the transverse lattice coordinates are $(\pm k,\pm k,\pm j)$ in appropriate axis order, with the horizontal sign pattern fixed up to reversal by $b$ and with $k,j$ as in the preceding table. Their differences cannot be twice a unit normal or twice a vector of type $(12,12,11)$ in the row with $t=441,m=2466$. Consequently the two frequencies $q+v,q-v$ contributed by one $q\in\Gamma_b$ do not coincide with any from another $q$. The set $\Gamma_b$ is symmetric. For every $q\in\Gamma_b$ equation (1) thus reads, in the two-dimensional complex span of $e_v,e_{-v}$,
$$
           \gamma^* Z_q+\gamma\overline{Z_{-q}}=-2gH_q .       \tag{3}
$$

If $\gamma,\gamma^*$ are independent, (3) gives $Z_q=\kappa H_q$ for a single complex constant $\kappa$ independent of $q$. Thus $|z|^2=|\kappa|^2H^2$ everywhere.

If they are dependent, $\gamma$ can be multiplied by a constant phase to make it real: a proportionality factor between $\gamma$ and $\gamma^*$ has unit modulus by taking star twice. Write $\gamma=\eta f$ with $|\eta|=1$ and $f$ real. The real functions $g,f$ are linearly independent even over $\mathbb C$, since otherwise $g^2+f^2=1$ would give a constant square for a nonconstant real pure sinusoid. Equation (3) forces $H=0$; (1) now implies $\overline\eta Z+\eta Z^*=0$ by canceling $f$ in the Laurent domain. Hence $-i\overline\eta Z$ is a real scalar on shell $m-s$ if nonzero, and its square is $|z|^2$.

Either way, $|F_m|^2$ is a sum of squares of real scalar fields on pairwise distinct positive shells: at most one from $m-s$ and one from each of the two other singleton shifts. Absent or negative shells supply nothing. This contradicts §1, eliminating every triple and proving the theorem. $\square$

## 5. Exact arithmetic and reproduction

The [checker](verify.py) requires only Python 3.9+ with assertions enabled. Run:

~~~bash
set -eo pipefail
python3 -IB verify.py | cmp - replay.txt
~~~

For each nonnegative integer squared radius $d$, the outer integer coordinate ranges through $-\lfloor\sqrt d\rfloor,\ldots,\lfloor\sqrt d\rfloor$. The second ranges over the analogous interval after subtracting the first square. The final coordinate is included with every legal sign exactly when the remaining integer is a square, tested by integer square root. A negative radius squared gives the empty set. This lists every lattice point without directional identifications. The shell sizes in increasing order are $12,48,270,720,168$. The program checks the projection exclusions, every possible triple, each integral chord center and the off-axis and separation assertions. In particular:

* For $(32,441)$ there are 48 signed pairs $(p,v)$, and for $(441,2467)$ there are 144. For each of these 192 pairs the transverse shell-$s$ set for $v$ consists exactly of $\{p,-p\}$.
* For $t-s=1$ the possible zero coordinates are read directly from the signed vectors. The $2k^2+j^2$ lists also follow by testing $0\le k\le\lfloor\sqrt{(m-32)/2}\rfloor$ for a square remainder.
* Equation (3) depends on *no* collision of two terms at separation $2v$; this is tested for every supported choice of $p,v,b$ in each row, including off-axis carriers.

[Expected output](replay.txt) is included. The computation uses integer arithmetic and is an exhaustive lattice check, not formal verification of the analytic arguments. No claim of external review or priority is made.
