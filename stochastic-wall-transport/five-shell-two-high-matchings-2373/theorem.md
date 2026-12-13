# A six-space obstruction on shells 32, 2466 and 2467

## 1. Statement

On $\mathbb T^3=\mathbb R^3/(2\pi\mathbb Z)^3$, write $e_p(x)=\exp(ip\cdot x)$ and $S_t=\{p\in\mathbb Z^3:|p|^2=t\}$. A field on shell $t$ has Fourier support in $S_t$, equivalently $-\Delta F=tF$ componentwise. Rank denotes the dimension of the real span of the values, equivalently the real span of the real and imaginary parts of the Fourier coefficients.

**Theorem.** There are no three pairwise pointwise perpendicular real fields $P,Q,B$ in $\mathbb R^6$ on shells $32,2466,2467$, respectively, satisfying
$$
 \begin{gathered}
      |P|^2=|B|^2=1,\qquad |Q|^2=1-c^2,\\
      \operatorname{rank}P\ge4,\qquad
      \operatorname{rank}Q,\operatorname{rank}B\ge3,
 \end{gathered}                                                 \tag{1}
$$
where $c$ is any real scalar on shell 2433, possibly zero. No transversality or special support condition on $c$ is required. The statement is about the shell of $c$, not of $c^2$.

**Five-shell corollary.** A real pointwise orthonormal frame in $\mathbb R^8$ on the respective shells $32,33,441,2466,2467$ cannot have exactly shell 33 as its singleton, where a singleton is a column supported on one antipodal frequency pair.

Indeed the [rank corollary of singleton lifting](https://github.com/blakestone-x/math/blob/4211588b57bfefd784edb5c1c4de8f946ebbeb3e/stochastic-wall-transport/five-shell-singleton-lifting-2362/application.md) gives rank at least four for every remaining projection to the fixed six-space perpendicular to that singleton plane. In its plane the projection of an orthogonal column on $t$ is a real multiplier times the quarter turn of the singleton at $d\in S_{33}$, by the unit circle representation. Separating the two plane coordinates of the Laplace equation shows the multiplier lies on $t-33$ perpendicular in frequency to $d$. This vanishes for $t=32$ and for $2467$ since $S_{2434}\cap d^\perp$ is empty for all $d\in S_{33}$, checked below. Thus the 32 and 2467 columns lie in the six-space, and the 2466 projection is perpendicular to both with squared norm $1-c^2$ for $c$ on $2433$. The theorem excludes this triple without using the 441 column further. $\square$

The general six-space proof below does not use the corollary or previous exclusions. This result concerns a support pattern, not an unrestricted exclusion of dimension eight or a construction.

## 2. A matching on the high shells

Complexify real coefficient spaces using the **bilinear** dot product. A real field has conjugate coefficients at opposite frequencies. We also use orthogonal real identifications of even-dimensional spaces with complex coordinates, whose metric is the real part of the Hermitian product. In these coordinates scalar functions are complex and need not have conjugate coefficients at opposite frequencies. A star on a scalar means conjugation of values, which reverses frequencies. Products of nonzero Laurent polynomials are nonzero.

Every complexified real coefficient of either high field $Q,B$ is isotropic, since at its doubled frequency the shell gives just the doubled term by strict convexity and the right side of its norm equation has strictly smaller frequency radius. We use the same strict convexity for a real scalar $g$ on any positive shell: at twice an occupied frequency its square has a nonzero coefficient.

On each $S_t$, $t=2466$ or $2467$, join distinct $q,r$ whenever $q-r\in S_{32}-S_{32}$. Both graphs are matchings. Here is the complete census of vertices, with edges grouped by squared length:
   
| Shell | Isolates | Length squared 32 | 64 | 128 |
|---|---:|---:|---:|---:|
| 2466 | 600 | 0 | 72 | 48 |
| 2467 | 120 | 48 | 0 | 0 |

For each edge the sum $q+r$ is unique up to order in its entire high shell and has squared length $>4\cdot2433$. Thus the two high coefficients on an edge are perpendicular by (1). Moreover the restriction of the high field to any one edge or isolate is separately perpendicular to $P$ as a complexified field: an equality of mixed sums involving different high frequencies would join them.

Each edge on 2467 is a signed permutation of
$$
             q_\pm=w\pm v,\qquad w=(35,35,3),\qquad v=(2,-2,0).
$$
Since the ranks of $P,B$ sum to more than six, some pairing of their coefficients is nonzero. It must occur on an edge, which we normalize as displayed. Its two coefficients are nonzero and independent. Otherwise the edge restriction would be a scalar times a constant vector, and cancellation in the Laurent domain would make that vector perpendicular to every $P$ coefficient. Thus the two coefficients span a totally isotropic complex plane $E$. It and $\bar E$ are complementary in their sum by positivity of the Hermitian norm. This sum is the complexification of a real four-space.

## 3. Rank dichotomy for the low column

In complex coordinates on that four-space there are independent $A,C\in\mathbb C^2$ and a nonzero scalar $L$ such that, including the complementary real two-space as a third complex coordinate,
$$
       P=(L F,z),\qquad F=Ae_v+Ce_{-v},\qquad
       \operatorname{supp} L\subseteq
       \mathcal L=\{(i,i,j):i=\pm2,\ j=\pm4\}.                \tag{2}
$$
Here $z$ is on shell 32. For completeness, choose a Hermitian orthonormal basis of $E$; the complex coordinate $X$ represents $(\widehat X+\overline{\widehat X})/\sqrt2$ with $\widehat X$ its lift into $E$. Denote the two high coefficients in this basis by $H_\pm$. Orthogonality to the chosen edge gives
$$
                  \sum_{d\in S_{32},\,\sigma=\pm}
                     X_d^\dagger H_\sigma\, e_{q_\sigma-d}=0 .
$$
A collision requires $d=l+v,d'=l-v$ against $q_+,q_-$ respectively, with $l\in S_{24}\cap v^\perp=\mathcal L$. No $d$ can play both roles. Outside such pairs both products vanish. On each pair
$$
 X_{l+v}^\dagger H_-=X_{l-v}^\dagger H_+=0,\qquad
 X_{l+v}^\dagger H_+ + X_{l-v}^\dagger H_-=0 .
$$
The two coefficients are therefore the same scalar times the columns of the inverse Hermitian transpose of $(H_+,H_-)$, negating the second column. This gives (2), with $L$ nonzero by the chosen interaction.

**Dichotomy.** Either $P$ has rank six, or it has exactly two antipodal pairs on shell 32, with absolute dot product 16 between representatives, and has rank four.

*Proof.* Call $q\cdot v/8$ the height. The signed shell-32 slices at heights $\pm2$ consist of $\pm2v$ respectively, at $\pm1$ they are $\pm v+\mathcal L$, and at zero they are $\pm(4,4,0)$. Put
$$
       f=|F|^2=f_0+\beta e_{2v}+\bar\beta e_{-2v},\qquad
       |z|^2=1-f|L|^2 .
$$
Independence of $A,C$ gives $f_0>2|\beta|$ by strict Cauchy–Schwarz. The height width of a nonzero scalar modulus square is twice that of the scalar: the top layer and the conjugated bottom layer multiply without vanishing. A nonzero scalar of constant modulus is a monomial times a constant, by applying the same observation with a generic ordering.

### Constant $f$

Rescale so $f=1$; then $A,C$ are Hermitian perpendicular and in a unitary basis $F=(a e_v,b e_{-v})$ for $a,b>0$, $a^2+b^2=1$. If $L$ is a monomial, $z$ is zero or a monomial. The first two complex coordinates give two distinct, nonopposite frequencies $l\pm v$ with dot product $24-8=16$. The last monomial either uses one of the same lines or adds a third orthogonal coefficient plane, giving rank six in the latter case.

If $L$ is not a monomial, $z$ has nonconstant modulus but a single height. This height cannot be $\pm2$ by the slice size. At height zero its only possible nonconstant squared-modulus modes have first-coordinate magnitude eight, whereas those of $|L|^2$ have first-coordinate magnitude at most four. Hence the height is $\pm1$. Conjugate the last coordinate if needed to make it $+1$, and conjugate the second coordinate. Now
$$
               P=e_v P_0,\qquad P_0=(aL,b\bar L,Z),
                     \qquad \operatorname{supp} Z\subseteq\mathcal L .
$$
These are fixed changes of real coordinates before removing the common phase. The real unit $P_0$ lies on the circle $\mathcal L$ and in the real four-space
$\{(a\xi,b\bar\xi,\eta):\xi,\eta\in\mathbb C\}$. It has one or two antipodal pairs. With one pair the original $P$ uses only the two lines represented by $v\pm l$. With two pairs, its real coefficient planes are perpendicular by uniqueness of the nonzero circle sums (a fixed midpoint determines the perpendicular half-chord up to sign), and each is a plane by isotropy and reality. Thus they span that real four-space. Its complex span is all of $\mathbb C^3$ since $a,b>0$. Hence the complex vector coefficients of $P_0$ span $\mathbb C^3$. Shifting by $v$ puts the complex-coordinate frequencies at height $+1$, disjoint from their negatives. Therefore $P$ has real rank six: a real linear functional is $\Re(u^\dagger P)$ for some $u$, and if it vanishes, separation by height forces $u^\dagger P=0$, hence $u=0$.

### Nonconstant $f$

Here $\beta\ne0$. The coefficient at $2v$ in $|z|^2$ is nonzero since the mean of $|L|^2$ is positive. Two shell-32 modes differing by $2v$ have heights $+1,-1$. The width rule makes these the extreme heights of $z$. Write
$$
             z=e_v Z_+ +e_{-v}Z_-+Z_0
$$
with $Z_\pm$ on $\mathcal L$, $Z_0$ on the height-zero slice. Put $s=|L|^2$ and $x=|Z_+|^2,y=|Z_-|^2$. Comparing height layers gives
$$
 \begin{aligned}
   Z_+ Z_-^*&=-\beta s,&
   Z_+ Z_0^*+Z_0 Z_-^*&=0,\\
   x+y+|Z_0|^2&=1-f_0s,& xy&=|\beta|^2s^2.
 \end{aligned}                                                 \tag{3}
$$
If $Z_0$ is nonzero, the second identity gives $x=y$ wherever $Z_0$ does not vanish and hence everywhere. Then $x=y=|\beta|s$ and $|Z_0|^2+(f_0+2|\beta|)s=1$. The first-coordinate separation used above makes both terms constant. Thus $Z_\pm,Z_0$ are nonzero monomials. The first identity in (3) gives the same frequency for $Z_+,Z_-$, different from that of $Z_0$; the two terms of the second identity have distinct opposite frequencies and cannot cancel. Hence $Z_0=0$.

Set $\alpha=f_0+2|\beta|,\ \delta=f_0-2|\beta|$, so $\alpha>\delta>0$. By (3)
$$
 (x-y)^2=(1-\alpha s)(1-\delta s).
$$
Writing $C_0=(\alpha+\delta)/(2\alpha\delta)$, this gives
$$
  \left(s-C_0-\frac{x-y}{\sqrt{\alpha\delta}}\right)
  \left(s-C_0+\frac{x-y}{\sqrt{\alpha\delta}}\right)
     =\frac{(\alpha-\delta)^2}{4\alpha^2\delta^2}>0 .
$$
Both factors are real-valued Laurent polynomials. A product equal to a nonzero constant forces each to be a unit, hence a monomial: in every direction the extreme face products are nonzero and widths add. A real-valued monomial on the torus is constant. Thus $s$ and $x-y$ are constant, and then both $x,y$ are constant. In particular $L$ is a monomial, at $l$, and $Z_\pm$ are nonzero monomials at the same frequency $r$ by (3). Both $l,r$ belong to $\mathcal L$.

If $r=\pm l$, $P$ uses only the two indicated lines $l\pm v$. Otherwise the last complex coordinate uses two lines disjoint from the first block and spans its entire real two-plane, because $r+v,r-v$ are distinct and not opposite. The first block spans four real dimensions by independence of $A,C$ and the same nonopposition for $l\pm v$. The disjoint signed supports give rank six.

In every two-line case rank at least four rules out a single occupied line. Two antipodal pairs in a real unit field give perpendicular coefficient planes: each doubled and each nonzero mixed sum is unique on this support. This proves the dichotomy. $\square$

## 4. Completing the proof and replay

* [Rank six](rank-six.md): the two high matchings force all interacting frequencies near opposite horizontal centers. Orthogonality first fixes a common horizontal rotation and then gives incompatible vertical modes.
* [Rank four](rank-four.md): the two oblique planes allow scalar projections on 2434. Forced endpoints and an exhaustive two-pass support test exclude competing scalar terms. The remaining projection cannot be perpendicular to the high field.

These cases exhaust (1). No prior rank classification is required for the six-space theorem. The [integer checker](verify.py) and [expected output](replay.txt) cover the exact lattice assertions throughout. Run from this directory with Python 3.9+ using the standard library and assertions enabled:

~~~bash
set -eo pipefail
python3 -IB verify.py | cmp - replay.txt
~~~

For each shell the program enumerates $0\le i\le j\le k$ by $3i^2\le t$, $2j^2\le t-i^2$ and the remaining exact square $k^2=t-i^2-j^2$. It restores every permutation and sign, deduplicating zeros and repeated coordinates. It tests all signed differences of the low shell in the two high graphs, with no assumed restriction of the high supports. Further exact tests are detailed in the two proofs. No numerical approximation, external review or priority claim is involved. The checker is not a formal verification of the analytic proof.
