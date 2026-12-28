# Comparing squared lengths in arbitrary units at a single pin

**28 December 2026 · Proposed proof for independent review**

[Plane guide](README.md) · [Application to similar squares](similar-squares.md) · [Conic estimate](shift-incidences.md) · [Checks](check_scale_curves.py) · [Output](scale-curves-results.txt)

## 1. A uniform deletion statement

Let $K=\mathbb Q(i)$, $V=\{r+is:0\le r,s<M,\ r,s\in\mathbb Z\}$, and $N(z)=z\bar z$. Regard a complex offset also as a pair of real coordinates. Choose sufficiently large absolute constants $D,B$. Call an offset **controlled** if its two coordinates together generate a field of degree at most $D$ over $\mathbb Q$, have a common positive integer denominator at most $M^B$ clearing them to algebraic integers, and have absolute values at most $M^B$ at every embedding. Call the other offsets high. Write $H$ for ordinary rational height (maximum of absolute numerator and positive denominator in lowest terms), extended by infinity off $\mathbb Q$.

We propose that there is an absolute $A$ with the following property. For **every** high $f$ we can choose a set $E(f)\subset V$ of size $O(M\log(2M))$, uniformly in $f$, so that for any two high offsets $f,g$ and any $\lambda>0$ with $H(\lambda)>M^A$,
$$
 \#\{(v,w)\in(V\setminus E(f))\times(V\setminus E(g)):
           N(f+v)=\lambda N(g+w)\}\ll_\sigma M^\sigma
                      \qquad(\sigma>0).                                  \tag{1}
$$
The exponents $D,B$ can be increased after choosing $A$. The exceptional set for $f$ is shared over **all** $g,\lambda$. This matters when each of nearly $M^2$ target pieces at one pin has its own offset and unit of length. We use a quadratic character sieve on fibers of a single curve for each offset.

Work with sufficiently large $M$. Small rational data below have height $M^{O(1)}$ with absolute exponents independent of $D,B$. All linear systems have bounded size. In particular, three distinct indices at the same distance from $-f$ would be noncollinear and determine a small rational center, impossible. Thus either index in (1) has multiplicity at most two even before deletions.

## 2. Two affine columns and a cubic

Take **all** matches before deletions and put $G=\lambda g$. They satisfy
$$
 N(v)+2f\cdot v-2G\cdot w-\lambda N(w)+c=0,\qquad
                         c=N(f)-N(G)/\lambda .                            \tag{2}
$$
In polynomial expressions on two coordinates use $N(X)=X_1^2+X_2^2$. Let the affine span of the nonempty set of matches in $(v,w)$ have dimension $s$. On those rows each of the two columns $N(v),N(w)$ separately agrees with a small rational affine function of $(v,w)$. Indeed interpolate both on $s+1$ affinely independent rows using $s$ independent index coordinates. On any other row the residuals satisfy $R_v=\lambda R_w$ by (2). A nonzero residual would force $\lambda$ to be a quotient of two small rationals from these fixed-size minors. Choose $A$ above this height exponent. We also allow inversion of $\lambda$ throughout.

For $s\le2$ add the two interpolations. On the span this gives an equation with positive definite quadratic part. Take original index coordinates as parameters. There are at most two points for $s\le1$, or an ellipse with $O_\sigma(M^\sigma)$ points (including empty or point degeneracies) by [Shift incidences §2](shift-incidences.md).

For $s=4$, solving the linear equations (2) writes $(f,G,c)$ as small rational affine functions of $\lambda$. The remaining equation
$$
                          P=\lambda(N(f)-c)-N(G)=0                        \tag{3}
$$
has degree at most three. A nonidentity makes $f$ controlled by the polynomial root bound and clearing denominators. In an identity the cubic coefficient forces the slope of $f$ to vanish, again impossible.

For $s=3$ we similarly obtain
$$
       f=a+b\lambda+d t,\qquad G=a'+b'\lambda+e t,\qquad
                  c=c_0+c_1\lambda+c_2t .                                 \tag{4}
$$
All coefficients are small rational and $(d,e)\ne(0,0)$ since $c$ alone cannot vary. For every match the linear equation in (2) holds **identically** in $\lambda,t$ after (4). Indeed the interpolations ensure consistency for every $\lambda$ and $t$ parametrizes the solution line. Equation (3) has coefficient $\lambda N(d)-N(e)$ at $t^2$, so is nonzero. Interchanging the pieces replaces $(\lambda,t)$ by $(\mu,\tau)=(1/\lambda,t/\lambda)$ and the three unknowns by
$$
       g=b'+a'\mu+e\tau,\qquad \mu f=b+a\mu+d\tau,\qquad -\mu c .
$$
This is again a system of the same kind.

## 3. The curve attached to an offset

Orient so $d\ne0$. If $b$ is proportional to $d$, change $t$ by a multiple of $\lambda$ so that $f$ has zero coefficient of $\lambda$. The $\lambda$ coefficient in (2) then gives a circle equation in $w$ alone with small rational data. This costs $O_\sigma(M^\sigma)$ matches by the ellipse bound and multiplicity two. Apply the same argument in reverse if $e\ne0$ and $a'$ is proportional to $e$. Thus each side with nonzero parameter direction is an invertible affine projection in its corresponding two variables.

Write (3) in the coordinates of $f$ via this invertible substitution. It is a cubic with small rational coefficients and highest homogeneous part
$$
                          L(f)(f_1^2+f_2^2)
$$
for the nonzero rational linear part $L$ of $\lambda$. This has three different linear factors over $\mathbb C$. The cubic is squarefree. Its actual real point $f$ cannot be on a line component.

* A real line component must have leading form proportional to $L$, hence constant $\lambda$. On this entire line (3) vanishes, forcing $\lambda=N(e)/N(d)$ from the coefficient of $t^2$. Increase $A$ above this absolute height bound.
* A nonreal line through the point would meet its conjugate there, giving a singular point. At any singular point both coordinates are roots of nonzero rational polynomials of bounded degree and small height. For instance intersect the cubic with a generic directional derivative coprime to it, using a direction among a fixed finite set (avoid the at most three directions annihilating an irreducible factor). Eliminate either coordinate by the resultant.

In the second case the joint degree is bounded by the product of the two degree bounds. After clearing denominators of the polynomials their leading coefficients clear the respective roots to algebraic integers, and the conjugates satisfy the usual root bounds. Thus $f$ would be controlled.

It follows that $f$ belongs to an absolutely irreducible component $C$ of degree two or three. This component is unique among nonlinear components of the cubic, hence defined over $\mathbb Q$ by conjugating its normalized equation. Its equation has small rational coefficients. For detail, take primitive integral factors by Gauss's lemma, then substitute $f_1=X,f_2=X^4$ to preserve all coefficients of polynomials of total degree at most three. The univariate factors have polynomially bounded coefficients by the root bound and divisibility of leading coefficients.

**The component is shared.** For a fixed $f$ every such construction, for arbitrary opponents and scales, gives the same $C$. Two distinct absolutely irreducible curves with these uniform bounds meeting at $f$ would again make it controlled by the two resultants. All bounds so far involve only fixed degrees and absolute exponents. This specifies a sufficient choice of $D,B$. Whenever $e\ne0$ the same conclusions apply to the reverse curve for $g$. The two curves are birational over $\mathbb Q$ via the displayed change of parameters on $\lambda\ne0$. Indeed there the equations transform by the nonzero factor $-1/\lambda^3$, and the actual point belongs to a unique component on each side.

Use coordinates over $K$
$$
     U=f_1+i f_2,\quad W=f_1-i f_2,\qquad
     Z=g_1+i g_2,\quad T=g_1-i g_2 .
$$
On $C$ the last two are ratios of affine forms in $U,W$ with denominator $\lambda$. For a cubic $C$ the leading product becomes $L\,UW$ with both coefficients of $L$ nonzero in these coordinates. For a quadratic $C$ the leading part must be proportional to $UW$ by rationality in the original coordinates. In particular the equation of $C$ has degree $r=2$ in each variable for the cubic, $r=1$ for the conic. Both $U,W$ are nonconstant and
$$
                     [K(C):K(U)]=[K(C):K(W)]=r .                          \tag{5}
$$

If $e=0$, we have $g=b'+a'/\lambda$ with $a'\ne0$ by highness. Here $\lambda$ is nonconstant on $C$ and $r=2$. Indeed (3) at $\lambda=0$ is the nonzero constant $-N(a')$, whereas a quadratic component with leading part proportional to $N(f)$ restricts there to a genuine quadratic in $t$. Thus $Z,T$ are nonconstant in this case as well, and either one determines $\lambda$.

## 4. Removing split fibers once

If no curve as above occurs, take $E(f)$ empty. Otherwise omit the $O(1)$ indices $v$ where the coefficient of $W^r$ vanishes at $U=-v$. For $r=2$ also omit every $v$ where the discriminant $\Delta(-v)$ in $W$ is a square in $K$, including zero.

We check uniformity. Absolute irreducibility implies that $\Delta(U)$ is a nonsquare even in $\overline K(U)$, by the quadratic formula and Gauss's lemma. It has bounded degree and small Gaussian rational coefficients. Apart from $O(\log M)$ rational primes the reduction at any prime above $p$ is defined and still has a root of odd multiplicity over the algebraic closure. Indeed write $\Delta=c H J^2$ with $H$ nonconstant monic squarefree over $K$, $J$ monic, and $c\ne0$. These have small coefficients by squarefree factorization using bounded-degree gcd computations in characteristic zero. Exclude primes over 2, denominators, the numerator of $c$ and that of the discriminant of $H$, using norms to bound their number.

The sum of $\log p$ over excluded primes is $O(\log M)$ by the same norm calculation. Let $k$ count indices giving a square discriminant. For each good split rational prime $p\equiv1\bmod4$, use **both** prime ideals above it. Modulo either one a square with integral reduction must reduce to a square by the discrete valuation. By the Weil bound for multiplicative character sums (e.g. Lidl and Niederreiter, *Finite Fields*, Thm. 5.41), the occupied residues number at most $p/2+O(\sqrt p)$, including zeros. The character is quadratic and the reduced polynomial is not a constant times a square over the algebraic closure.

By Cauchy–Schwarz at each ideal there are at least
$$
                         k^2(2/p-O(p^{-3/2}))-k
$$
ordered pairs of distinct such indices congruent modulo that ideal. Weight by $\log p$ and sum over good split primes in $(\log M,T]$. Each ordered pair contributes at most the log norm of its difference, bounded by $\log(2M^2)$. This is the larger sieve count. By the classical estimate
$\sum_{p\le T,\,p\equiv1\bmod4}(\log p)/p=\tfrac12\log T+O(1)$
(Mertens in a fixed progression, also by partial summation of the prime number theorem in fixed progressions with its classical error term) and the Chebyshev bound,
$$
 k^2\log(2M^2)\ \ge\
             k^2(2\log(T/\log M)-O(1))-O(kT).
$$
The excluded primes cost $O(1)$ in the parentheses by the lower cutoff, and the sum of the character errors converges. Taking $T=C_2 M\log M$ with sufficiently large absolute $C_2$ gives $k\ll M\log M$. Thus for each retained $v$ the equation of $C$ at $U=-v$ gives a field of degree $r$ over $K$ by adjoining $W$.

## 5. Specializing an identity at many fibers

By (2)–(4), for every match we have the identity in $K(C)$
$$
                  (U+v)(W+\bar v)=\lambda(Z+w)(T+\bar w).                 \tag{6}
$$
Exclude for this pair the $O(1)$ fibers meeting $\lambda=0$ in the affine curve, using that $C$ is nonlinear. Each costs at most two matches. At any other retained fiber $U=-v$, (6) in its residue field gives $Z=-w$ or $T=-\bar w$.

Suppose first $r=2$. Write
$$
                     Z=\frac{a_0(U)+a_1 W}{b_0(U)+b_1 W}
$$
where $a_0,b_0$ are affine and $a_1,b_1$ constant. Here $b_1\ne0$ since the denominator $\lambda$ has nonzero real linear part in the original coordinates. Thus the determinant $a_0 b_1-a_1 b_0$ is a nonzero polynomial, as otherwise $Z=a_1/b_1$ would be constant. It must vanish at $-v$ if $Z=-w$ in the fiber, by independence of $1,W$ there. The same holds for $T$. This costs only $O(1)$ matches. It covers in particular the case $e=0$.

For $r=1$ we therefore have $e\ne0$. If the reverse curve has projection degree two, apply the previous argument to it. Otherwise both sides have degree one. By birationality and (5) we have $K(U)=K(C)=K(Z)=K(T)$. A generator of the rational function field over $K$ is a fractional linear function of $U$ (the degree of a reduced rational function is its extension degree).

Consequently apart from $O(1)$ matches we have at most two maps
$$
                  w^*=(a v+b)/(c v+d),\qquad w^*=w\text{ or }\bar w,
               \qquad a,b,c,d\in K,\quad ad-bc\ne0 .                       \tag{7}
$$
We absorbed the minus signs into the maps and may omit a pole of each. For $c\ne0$, three distinct input-output pairs determine the projective coefficients by minors, so after rescaling they are Gaussian integers of size $M^{O(1)}$. Then
$$
                           (cv+d)(cw^*-a)=bc-ad
$$
gives $O_\sigma(M^\sigma)$ possibilities by the Gaussian divisor bound (at most $4\tau(N(bc-ad))^2$). Fewer than three inputs cost $O(1)$.

For an affine map $w^*=\alpha v+\beta$, two inputs suffice to make $\alpha$ small. Substitution in the **actual** length equation gives quadratic part $(1-\lambda N(\alpha))N(v)$. Choose $A$ above the absolute height exponent of $1/N(\alpha)$ from differences of two grid indices. The quadratic part cannot vanish. Thus $v$ lies on a real circle, with empty and single-point cases allowed. Three points determine a rational circle, so again the conic bound applies. This proves (1).

The [finite checks](check_scale_curves.py) illustrate the projections, exceptional fibers and integer maps. The proof uses the stated uniform conic estimate and standard prime and character sum theorems. The argument concerns two high offsets and allows a deletion at each of them. It does not give a uniform bound of this strength on all matches before deletion.
