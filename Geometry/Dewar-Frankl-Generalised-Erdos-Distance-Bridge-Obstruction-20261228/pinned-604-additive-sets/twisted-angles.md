# A fixed factor under an embedding and independent rotation quotients

**28 December 2026 · Proposed proof for independent review**

[Plane guide](README.md) · [Radial lines](radial-lists.md) · [Angle cells](angle-cells.md) · [Checks](check_twisted_angles.py) · [Output](twisted-angles-results.txt)

## 1. A field test on two short arcs

For $n\ge3$ distinct sites $P\subset\mathbb C$ let $D_x$ count the positive distances from $x$ into $P$. Put
$$
 L=\log(2n),\qquad \rho=n^{-2}\sum_xD_x,\qquad N=1/\rho,
                          \qquad B=\{x:D_x\le n/10\}.
$$
Take $N$ sufficiently large. With any distinct $p,q\in B$ put
$$
       w_a=(a-p)/(q-p),\qquad K_B=\mathbb Q(w_a,\overline{w_a}:a\in B).
$$
The field does not depend on the normalizing pair. Use the window experiment of [Radial lines](radial-lists.md) (RL). Choose a uniform ordered pair of distinct sites $x,y$, then a uniform step in $[j,2j)$, $1\le j\le N$ integral. Take the corresponding successor $z$ of $y$ in positive circular order on the circle centered at $x$ through $y$, and write
$$
                              u=(z-x)/(y-x).
$$
Circles with fewer than $2j$ sites give a miss throughout. Thus $j=1$ means the next target, counting singletons as misses.

**Claim.** Fix any embedding $\nu:K_B\to\mathbb C$ different from the identity and any $s\in\mathbb C^*$. We propose
$$
 \begin{split}
    \Pr\big(x,y,z\in B,\ \nu(u)=s u\big)
       &\ll A_j,\\
 A_j&=\min\left\{\frac1j,\ \left(\frac j{N^2}\right)^{1/4}
                                    +\left(\frac{Lj^2}{N^6}\right)^{1/10}\right\}.
 \end{split}                                                               \tag{1}
$$
All constants are absolute. For $s\ne1$ the first term **inside the sum** can be replaced by $N^{-1/2}$. In particular if $N\ge\sqrt L$, then $A_j\ll N^{-1/3}$ uniformly over windows, and $A_1\ll N^{-2/5}$. These hypotheses on $N$ hold eventually in any failure sequence of the sharp sum estimate for [Erdős 604](https://www.erdosproblems.com/604).

Draw $u,v$ **independently**, using windows $j,j'$ respectively. Also allow the uniform-circle rule in either draw, choosing the second target uniformly on the circle and treating a return to the first as a miss. Use $j=N$ for this rule in the height exponents, and $A_{\rm unif}=N^{-3/4}$ in (1) and the probability bounds below, distinguishing it from a window even when $N$ is integral. This version of (1) is in RL §5.

Choose any $c\in\mathbb C^*$, even outside $K_B$, and a sign $\sigma\in\{-1,1\}$. For a subfield $F\subseteq\mathbb C$ and integer $d\ge1$ we obtain
$$
 \begin{gathered}
 [F(K_B,c):F]>d\quad\Longrightarrow\\
 \Pr([F(cu v^\sigma):F]\le d)\ll \rho+d\min(A_j,A_{j'}),\qquad
 \Pr([F(cu):F]\le d)\ll \rho+d A_j .                                      \tag{2}
 \end{gathered}
$$
In particular one can vary the angular origin in this test by a single arbitrary global rotation.

Suppose $N\ge\sqrt L$ and $d=N^{o(1)}$. With $e(\alpha)$ the degree over $\mathbb Q$ and $M(\alpha)$ the Mahler measure, taken infinite for transcendental numbers, the following extension of RL (10) holds as $N\to\infty$ for each fixed $\epsilon>0$, uniformly over these choices:
$$
 \boxed{\begin{aligned}
    \Pr\left(e(cu v^\sigma)\le d,\quad
            M(cu v^\sigma)\le \frac{N^{10-\epsilon}}{(jj')^2}\right)&=o(1),\\
    \Pr\left(e(cu)\le d,\quad
            M(cu)\le \frac{N^{5-\epsilon}}{j^2}\right)&=o(1).
 \end{aligned}}                                                          \tag{3}
$$
In particular, for two independent next-target draws the exponent is ten. No field or degree bound on the individual rotations or the multiplier is assumed. The previous independent-draw result without a specified field treated two uniform choices on circles with $c=1$. There the largest atom of $\nu(u)/u$ is attained at one by an independent self-quotient representation. A directed step need not have that representation.

We use earlier estimates as internal proof candidates, in particular [Consecutive chords](arcs.md), [Rotation lists](chord-lists.md) (CL), [Angle cells](angle-cells.md) (AC) and RL. The new part of (1) counts the fibers for $s\ne1$. A chord constrains its pins to a fractional linear graph. If the graph is shared by two chords on the same bisector, it constrains the first targets to a second line. We will need a rich-graph bound on **both** lines.

## 2. Agreement with fractional linear maps along a line

Let $h$ distinct points $z$ on a real line in the complex plane have arbitrary distinct images $f(z)\in\mathbb C$. For a complex fractional linear bijection $M$ of the Riemann sphere put
$$
                      r_M=\#\{z:f(z)=M(z)\}.
$$
For $R\ge R_0$ with a sufficiently large absolute $R_0$ we claim
$$
              \sum_{M:r_M\ge R}r_M^2\ll h^3/R^3+h^2 .                    \tag{4}
$$
There are only finitely many maps in the sum, by uniqueness on triples.

We use the planar [Pach–Sharir incidence bound](https://math.nyu.edu/~pach/publications/incidences.pdf) with three degrees of freedom. For $a$ points and distinct curves meeting pairwise at most twice, with at most one through three distinct points, the number having at least $b$ points for sufficiently large $b$ is
$$
                          O(a^3/b^5+a/b).                               \tag{5}
$$
Indeed use $b m\ll a^{3/5}m^{4/5}+a+m$ for the $m$ rich curves. This holds for generalized circles (circles and lines), and also for graphs of real fractional linear maps. For the latter use the two connected branches of each graph with a finite pole, taking a branch with at least half the incidences. Different graphs meet in at most two points by cross multiplication, and any three points of one graph have different first coordinates and determine the map.

Give the source line an affine real coordinate. Each $M$ maps the completed real line onto a generalized circle $C$ in the sphere. This also follows by imposing reality on its inverse coordinate. Write $m_C$ for the number of images $f(z)$ on $C$. Take $C$ with $m_C\ge R$. Send $C$ to the completed real line by a complex fractional linear map whose pole avoids these finitely many images. All the maps corresponding to $C$ now act by real fractional linear maps on the real coordinate. Indeed the composite agrees at three real arguments with a real fractional linear bijection, hence equals it. Agreement points can be counted in this real coordinate plane using (5).

First consider $m_C\le 2\sqrt h$. By uniqueness on three sites,
$$
                  \sum_{M:r_M\ge R,\ M\text{ giving }C} r_M^2
                     \ll m_C^3/R .
$$
Using (5) on the original image circles and lines, dyadic summation over $R\le m_C\le2\sqrt h$ costs
$$
                     O(h^3/R^3+h^2/R).
$$
For the remaining circles $m_C>2\sqrt h$ their total population is $O(h)$. In fact for $m$ such circles with $I$ incidences one has $I^2\le h(I+2m^2)$ by Cauchy–Schwarz on point degrees, and $I>2m\sqrt h$ if $m>0$. For each of these circles use (5) on the real graphs just described, with $a=m_C$. Dyadic summation of the squared counts through $m_C$ costs $O(m_C^3/R^3+m_C^2)$. This proves (4).

For any assignment $f$ on at most $n$ planar points let $h_\ell$ count them on a line $\ell$, and $r_{\ell,M}$ count agreements there. The real Szemerédi–Trotter estimate CL (6) gives
$$
   \sum_{R\le h_\ell\le\sqrt n} h_\ell^3\ll n^2 L,\qquad
   \sum_{R\le h_\ell\le\sqrt n} h_\ell^2\ll n^2/R .
$$
Therefore for an injective $f$,
$$
    \sum_{h_\ell\le\sqrt n}\ \sum_{M:r_{\ell,M}\ge R}r_{\ell,M}^2
                       \ll n^2(1/R+L/R^3).                               \tag{6}
$$
The cubic term here comes from the two incidence problems in (4). Counting by uniqueness on triples alone on the source lines would give $L/R$ in place of $L/R^3$.

## 3. The two lines of a repeated map

Use the normalized physical coordinates $w_a$ on $B$ and suppress the $w$. Set $f(a)=\nu(a)$ there. Fix $s\ne0,1$. For every ordered chord $y,z$ in $B$ the condition
$$
                \frac{f(z)-f(x)}{f(y)-f(x)}= s\frac{z-x}{y-x}              \tag{7}
$$
puts all of its successful pins on one graph $f(x)=M(x)$. In fact the equation defines an invertible fractional linear map from $x$ to $f(x)$, since either side is a fractional linear coordinate in its respective variable. The map also takes $y,z$ to $f(y),f(z)$ by matching the poles and zeros of the two coordinates. It is nonaffine since otherwise the factor would be one. Write
$$
                   M(t)=a+\frac{b}{t-p_0},\qquad b\ne0.
$$
Taking the ratio of the two differences in this formula gives
$$
                            s=\frac{y-p_0}{z-p_0}.                       \tag{8}
$$

Fix a bisector $\ell$ and one map $M$. On identifying $\ell$ with the real axis by a direct similarity, write $y=A+iC,z=A-iC$, $C\ne0$. In the same source coordinates the pole in (8) is
$$
                      p_0=A+iC\frac{1+s}{1-s}.                           \tag{9}
$$
If $|s|\ne1$ its imaginary part determines $C$, so there is at most one chord. If $|s|=1$ then $p_0\in\ell$, and all first targets lie on a line $J$ through $p_0$ distinct from $\ell$. This includes $s=-1$. Conversely given $J,M$ the line $\ell$ is unique, since it passes through $p_0$ and is perpendicular to $(1-1/s)(J-p_0)$. Also each $y$ determines $z$ by (8).

There is one extra fact when **two different ordered chords** give the same $\ell,M$. Return to the original normalized coordinates. Subtracting (8) in the form $y-p_0=s(z-p_0)$ for the two chords shows $s\in K_B$, hence $p_0\in K_B$. For their endpoints $y,z$ and $y',z'$,
$$
          \nu(s)=\frac{M(y)-M(y')}{M(z)-M(z')}=1/s.
$$
The denominators are nonzero since both endpoints distinguish the chords. Apply $\nu$ to $y-p_0=s(z-p_0)$ and compare with $M(y)-a=s^{-1}(M(z)-a)$ to obtain $a=\nu(p_0)$.

Consequently for a fixed target line $J$ and pin $x$, at most one repeated pair $(\ell,M)$ with this $J$ can count that pin, even if we count all its agreements on $\ell$. Indeed the direction of $\ell$ is already determined, so the pin fixes $\ell$, then $p_0=J\cap\ell$. The value $f(x)=M(x)$ fixes $b$ since $a=\nu(p_0)$, and a pole cannot be an agreement site. This last uniqueness will be used only for very rich $J$.

## 4. Counting a single factor

Consider first $s\ne1$. Discard bisectors with more than $\sqrt n$ sites of $B$ at probability cost $O(\sqrt\rho)$ by CL (9) and its window argument. For any $R\ge R_0$ discard ordered chords with fewer than $R$ hits left. By [Consecutive chords (3)](arcs.md) on this subfamily of comparisons, the probability cost is
$$
                     O\big(R/n+(R j/N^2)^{1/3}\big).                      \tag{10}
$$

Group the remaining ordered chords by $\ell,M$ and write $r=r_{\ell,M}$ and $w$ for the number of chords in that group. Every group has $r\ge R$ and contributes at most $rw$ triples. For $w\le r$ use (6). Otherwise $w>r\ge R$, so the second line $J$ of §3 is defined, and $w\le r_{J,M}$ because the first targets are distinct agreements. If $h_J\le\sqrt n$ use (6) again, now on the target lines, since $J,M$ determine $\ell$.

For $h_J>\sqrt n$, fix $J$. By the last uniqueness of §3 we have $\sum r\le n$ for these groups. Thus $w\le2\sqrt{h_J}$ costs at most $2n\sqrt{h_J}$ triples. The maps with $w>2\sqrt{h_J}$ have $\sum w\ll h_J$, by the same Cauchy–Schwarz argument as in §2 since two distinct maps agree at at most two of these targets. Their cost is $O(\sqrt n\,h_J)$. The sum of $h_J$ over these rich lines is $O(n)$ by Szemerédi–Trotter, and $\sqrt{h_J}\le n^{-1/4}h_J$ there. The combined cost is $O(n^{7/4})$.

Divide the triple counts by $n(n-1)j$. As $N^2\ll n$ by CL §3 the resulting bound together with the deletions is
$$
       O\left(N^{-1/2}+R/n+(Rj/N^2)^{1/3}+\frac1{jR}
                                      +\frac L{jR^3}\right).
$$
Take $a_0=N^{-1/2}+(Lj^2/N^6)^{1/10}$ and assume $a_0\le1$, the other case being trivial. For $j>\sqrt N$ the $1/j$ bound proved below suffices. Otherwise take $R=R_0 a_0^3 N^2/j$, at least $R_0$ since $a_0\ge N^{-1/2}$ and $j\le\sqrt N$. Each displayed term is $O(a_0)$, proving the asserted estimate for $s\ne1$.

For $s=1$ use the lines of AC §3 on the joint points $(w,\nu(w),\overline{\nu(\bar w)})$. On a successful triple these are collinear and the maximum line population is at most $8\rho n+2$ by AC (4). As in RL §4, lines above population $T$ cost $O(1/T+\rho)$ in probability by complex Szemerédi–Trotter on pin and first target. Otherwise a fixed ordered chord has at most $T$ possible pins, so use (10) with $T$ in place of $R$. Taking $T=(N^2/j)^{1/4}$ gives the required $(j/N^2)^{1/4}$ bound.

### A second estimate for wide windows

We give the $1/j$ bound for every $s$. At each pin $x\in B$ and radius with some target in $B$ fix such a target $b$. Color each target $y\in B$ on that circle by
$$
               c_y=\frac{\nu((y-x)/(b-x))}{(y-x)/(b-x)} .
$$
The color classes are exactly the agreement cells of AC §3. A hit requires $c_z=s c_y$. Write $b_{xy}$ for the full cell size of $y$. Remove arms with $b_{xy}>N^{1/4}$, in **either** target role. This costs $O(\rho)$ by AC (5), since for each step both target marginals with the pin are bounded by uniform ordered-pair mass. The remaining cells survive whole. If their populations at a circle are $m_c$, there are at most $\sum_c m_c m_{s c}\le\sum_c m_c^2$ hits there by Cauchy–Schwarz, taking absent masses as zero. This counts all steps at once. Summed over circles the latter sum is $O(n^2)$ by AC (6) at cutoff one plus the singleton contribution. Divide by $n(n-1)j$ and use $\rho\le1/j$ to finish (1).

If $L\le N^2$, the second expression in (1) is $O((j/N^2)^{1/5})$. Combining with $1/j$ gives the uniform bound by splitting at $j=N^{1/3}$.

## 5. Independent draws

Use $E=F(K_B,c)$ over $F$ when $[E:F]>d$. For a finite extension use a uniform nonidentity embedding $\nu$ fixing $F$. Otherwise fix the relative algebraic subfield, move one transcendence basis element and extend into $\mathbb C$ as in AC §4. Every $w\in E$ of degree at most $d$ over $F$ is fixed with probability at least $1/(2d)$, by separability in the finite case and by construction in the infinite one.

On triples inside $B$, any such embedding fixing $cu v^\sigma$ must restrict nontrivially to $K_B$. Indeed if it fixed $K_B$ then it would fix $c$, hence all of $E$. The required equality is
$$
               \frac{\nu(u)}u=\frac{c}{\nu(c)}
                                      \left(\frac{v}{\nu(v)}\right)^\sigma .
$$
By independence its probability for each embedding is $O(\min(A_j,A_{j'}))$ by fixing either draw in (1). The same reasoning for $cu$ uses just the bound at $j$. Triples leaving $B$ cost $O(\rho)$ before the embedding average by the sampling marginals. This proves (2).

For (3) use $F=\mathbb Q$. If $D=[E:\mathbb Q]>d$, (2) suffices. Otherwise take $D-1$ in place of $d$ for $D>1$. Thus except for probability $O(\rho+dN^{-1/3})$ the element being tested on retained triples generates $E$, also true for $D=1$. Its Mahler measure is then its relative height $\mathcal H_E(\alpha)=\exp(Dh(\alpha))$, with $h$ the absolute logarithmic height.

Use the kernel
$$
                   L_t(a,b)=\mathcal H_E(a/b)^{-t},
                     \qquad t=(\epsilon/8)/256,
$$
decreasing $\epsilon$ to below one if necessary. It is positive semidefinite on all of $E^*$ by the product-formula proof of RL §5. Indeed that proof uses only the sum of absolute differences of the local logarithms, so we may include $c$ of arbitrary modulus. Simultaneous multiplication by any fixed nonzero scalar of $E$, or simultaneous inversion, preserves this kernel.

For a single sampling rule indexed by $j$, write $p_j$ for its subprobability on rotations from triples inside $B$. In the notation of RL (9) and its proof we have
$$
   \left(N^{10-\epsilon}/j^4\right)^t\!
   \sum_{u,v}p_j(u)p_j(v)\,L_t(u,v)=o(1).                                \tag{11}
$$
For precision the proof there first drops rotations with $|1-u|>N^{\epsilon/8}j/N$ in a window at cost $O(N^{-\epsilon/8})$ by RL (7). Restoring this mass in the quadratic form costs $O(N^{-\epsilon/8})$ before the prefactor, since the kernel is at most one. The other terms have the bound in RL §5 with $M_*=N^{10-\epsilon}/j^4$ and $D\le d=N^{o(1)}$, using $M_*=N^{6-\epsilon}$ in the uniform rule. All the estimates only decrease on restricting to the indicated triples.

Apply Cauchy–Schwarz for this kernel to the law of $cu$ and that of $v^{-\sigma}$. Their quadratic forms are unchanged by the transformations, so the two-draw form is bounded by the geometric mean of the original diagonal forms. The two prefactors in (11) have geometric mean $(N^{10-\epsilon}/(jj')^2)^t$. For $cu$ alone use the same argument against the point mass at 1, whose quadratic form equals one. Taking the square root in (11) gives the prefactor $(N^{5-\epsilon/2}/j^2)^t$. These bounds prove (3) since an element in the asserted relative height range contributes at least one to the corresponding scaled kernel.

## 6. Scope and checks

The factor $c$ is fixed before drawing the rotations. For rotations sampled at a **common** pin and bisector, RL (9) still gives the height test in a specified field. We have no corresponding justification here for the field-generation step of (3) in that conditional experiment. Can one bound the largest factor in (7) when the factor may vary with the pin and bisector? The two-line counting argument uses a constant factor.

Run [the diagnostic](check_twisted_angles.py) and compare with [the saved output](twisted-angles-results.txt). It checks the Möbius maps and their second lines on an exact biquadratic-field example, including opposite rays, and tests the real-coordinate reduction for nonreal poles. The computations do not establish the asymptotic bounds, earlier proof inputs or unrestricted #604.
