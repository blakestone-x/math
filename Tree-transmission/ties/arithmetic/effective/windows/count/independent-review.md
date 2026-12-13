# Independent review of the absolute tree-tie count

13 December 2026 · AI-assisted internal mathematical review

**PASS.** I found no blocking error in the twelve-per-window, 24-per-line or global bound. The last one counts **pairs** $(n,i)$ and is strictly below $2\cdot10^{37}$. It gives no explicit bound for the largest order $n$ and does not show that the two known pairs exhaust the ties.

## Reproduction and inputs

I ran the submitted checker with Python 3.12.16 and SymPy 1.14.0, assertions enabled. Its transcript matched byte for byte. I rebuilt the six-page manuscript with Tectonic and compared extracted text with the submitted PDF. There was no difference.

I used the [checkpoint 13 versions](https://github.com/blakestone-x/math/tree/97c8efba96a2247068b15a1b537d81b2d704d4e2/Tree-transmission/ties) for the [strip](../../../../proof.tex), [census and exact score](../../../proof.tex), [height bound and separated sizes](../../proof.tex) and [short-window theorem](../proof.tex). The earlier window checker reproduced 85 degree-27 line orbits and three splittings of sizes $1,10,16$. The height checker also passed. I use the earlier quadric height theorem and the collinearity implication as prior proof inputs. I did not repeat all the branch estimates proving that height theorem or the exclusion of a quartic in the collinearity theorem. I did independently test the line exclusion needed for the wider window.

## Strip, equation and approximation

Substitution into the unexpanded leaf correction $2wv-2w^3/3+w/6$, followed by reduction modulo $d^2-d$, gives an integral polynomial $162D$ after eliminating $n$. Subtracting $54R$ and dividing by $54K$ recovers the stated $C$ identically, including the completed-square form of $Q$. I obtain $-10$ at $J^3$ in $G$ and $\kappa=3\sqrt2-8\sqrt3/3$ at $P^2$ in $C$. The two rescalings relative to the arithmetic manuscript are $P=2P_{\rm old}$ and $L=3L_{\rm old}/2$. The tighter rounding bound on $U$ is needed in completing the squares. It gives $Q>-6+16(3.33)-26>20$, hence $-KL=Q/2-C>8$. The old strip gives the other end $-KL<60$.

The interval for $h$ comes from its center $3\beta+6\alpha/\sqrt3-8\alpha/\sqrt2\in(-7.70,-7.69)$ and radius $8+6(1-|d-1/\sqrt3|)+300/k$. It yields 21 possibilities for $d=0$ and 23 for $d=1$, for each of the two parities. When $k$ is half-integral the combination $-6k^2+5k$ is still integral. Fixed $K$ fixes $e$ and $i$, and the order interval has length $20/k<1$. Therefore distinct ties in the large range have distinct $K$.

I independently used the identities

$$
\zeta^4-118\zeta^2+25=0,\qquad
6\theta=\zeta^3+4\zeta^2-115\zeta-8 .
$$

Substitute the latter expression for $y$ into each cubic and its $y$ derivative, reducing in $x$ modulo the quartic. All four remainders vanish. The resulting eight-by-ten rational constraint matrix on cubic coefficients has rank eight. To verify the resultant without calling a resultant routine, I formed the six-by-six Sylvester determinants at the ten integers from $-5$ to $4$. They equal the displayed product at every node. These ten checks suffice because each determinant term has degree at most nine in $x$. Indeed each selected coefficient of $y^j$ has degree at most $3-j$, and the six selected $j$ sum to nine by the six column positions and row shifts.

The four distinct conjugates of $\zeta$ establish the quartic's minimality. The linear root is **genuine**. Both cubics vanish at $(856244/1698929,-34670942/5096787)$. Its first coordinate exceeds $1/2$ by $13559/3397858$. The actual slope is within $120/(qXZ)$ of $\zeta\in(0.46,0.47)$, excluding this root and also $-1$.

My coefficient-sum bounds on the square of radius 16 for $(|\partial_x A|,|\partial_y^2 A|)$ are $(1068131824,683244)$ and $(573483984,514620)$. Under the hypothesized large spread, $\lambda/Z\le2^{-58/3}X^{-1/3}$ puts the approximant inside the square. Varying $y$ at the target $x$ first is essential. The denominator is $q^3$, and using $qZ\le X\lambda$ gives the strict bound since $120+360^2<2^{18}$. This proves the spread upper bound without any hypothesis about a smooth section.

## A separate line certificate for all 88 triples

I tested projective lines directly over small prime fields. This bypasses slope-resultant factorization for the line exclusion in this argument. Use $F=9D$ in variables $(k,p,u)$ from page 2 of the height manuscript. The following are witness primes in increasing $h$ order, starting at $-18-d$.

| $(d,e)$ | Witness primes |
|---|---|
| $(0,0)$ | 7, 7, 11, 19, 29, 7, 17, 7, 7, 13, 11, 17, 7, 11, 7, 7, 13, 19, 11, 7, 13 |
| $(0,1)$ | 7, 11, 13, 13, 7, 47, 23, 7, 31, 11, 17, 7, 11, 17, 7, 11, 13, 13, 7, 17, 11 |
| $(1,0)$ | 23, 11, 17, 11, 11, 17, 23, 11, 17, 13, 11, 13, 11, 19, 11, 11, 13, 17, 11, 17, 13, 11, 13 |
| $(1,1)$ | 7, 11, 7, 11, 13, 7, 7, 7, 11, 7, 17, 13, 7, 7, 7, 23, 7, 13, 31, 7, 7, 7, 19 |

Here is the reproducible finite test for each row entry $\ell$.

1. Enumerate directions $D=(x,y,z)$ modulo $\ell$ with first nonzero entry equal to one. Keep $2y^3-z^3-4x^2y+3x^2z=0$.
2. For each such direction enumerate all $\ell^2$ bases $B$ with zero in the pivot coordinate. Retain the line precisely if $F(B+tD)=0$ at $t=0,1,2,3$ modulo $\ell$. Four evaluations suffice for a cubic.
3. There are zero lines in 85 cases. The exceptions $(0,0,-2),(0,0,2),(1,0,-2)$ each have one at primes $13,13,17$, respectively. They are the reductions of the stated lines $k=-p+b_0$, $u=p+c_0$ with $(b_0,c_0)=(2,0),(1,0),(2,-1/2)$.

The cubic at infinity is smooth over each witness field. In the chart $x=1$ its three vanishing derivatives require $3z=4y$, $y^2=2/3$ and $z^2=1$, incompatible in these characteristics. At $x=0$ the last two partials exclude a projective singularity. Thus no line at infinity is omitted. A rational projective line reduces to a projective line by taking a saturated lattice for its two-dimensional vector space. To check uniqueness even when several rational lines might specialize to the same one, use the chart $k=b+vp$, $u=c+wp$. It is available integrally at these three primes since the reduced lines project isomorphically onto the projective $p$-coordinate. At $p=0,1,2,3$ take rows $12(F_k,F_u,pF_k,pF_u)$ on the known line. My determinants modulo the respective primes were $11,9,6$. This proves uniqueness of each lift by successive linearization modulo powers of the prime. The resulting projected slope in $(K,V)$ is $-1$ in all three cases.

## Reducibility, singular points and the determinants

The restricted cubic has nonzero $J^3$ coefficient, hence still has degree three. A rational factorization would contain a rational line. Once excluded, a geometrically reducible cubic irreducible over $\mathbb Q$ could only be three distinct conjugate lines. Every rational point would belong to all three, impossible with thirteen points. In the remaining case Bézout bounds distinct intersection points by twelve even if the cubic is singular. Homogenizing lower-degree test polynomials adds no exceptional affine points. Thus the evaluation kernel in degree at most four has exactly the three dimensions of linear multiples of the cubic.

As a stress test I used thirteen points $t=100m^3,J=10m^2$ on $t^2-10J^3=0$ including the cusp, and thirteen points $J=1+10m^2,t=10mJ$ on $t^2+10J^2-10J^3=0$, for $-6\le m\le6$. On both examples the quartic evaluation rank was twelve, increasing to fifteen with the three stated coefficient extractions.

For a general $C=a+bx+cx^2+(f+kx)P+oP^2$, my full basis determinant was $o^7$ in the stated monomial order. This calculation specializes at $c=0$ and allows reducible $C$. In the division argument the maximal $P$ degree is four, so the first quotient requires at most three subtractions. The second quotient only removes a constant times $C$. The three needed coordinates are below $2^{65}\lambda^3$. The $K C$ contributions give precisely the triangular block with diagonal $K_0$. Its perturbation costs at most $42\cdot2^{65}\lambda^5 X^2<X^3/2$. One uses the **actual extreme separation** for $Z$, without requiring those endpoints to survive selection of the independent rows.

The affine shear in $J$ has determinant one, and scaling $t$ gives the exponent $20$. The three extraction rows on $G,xG,PG$ are triangular up to the extra entries in the last column, giving $-1000/Z$. I also tested the two factors directly at sixteen nontrivial integer shears and scales. Integrality applies to the completed matrix on monomials in $t,J$, before introducing the irrational coefficient basis. Combining it with the twelve-column bound costs $1000\cdot 12!\,4^{12}2^{48}<2^{112}$. Thus $Z^{19}>2^{-112}X^7$. The resulting necessary inequality $X^{2-57/4096}<2^{1438}$ already fails at $2^{16384}$ and only worsens.

## Coverage and the global constant

The short-window implication invokes the previous collinearity theorem only with exponent $1+1/8192$. The wider single-line assertion then excludes thirteen ties there. For a nonvertical line write $f=-KL=aK+bK^2$. With $b\ge0$, $f/K$ is nondecreasing on the positive sizes, giving size ratio below $60/8$. With $b<0$, the two pieces split at the positive maximum have ratios below $15$ and $2$. A possible shared endpoint only overcounts. Start at the least tie on either nonempty piece. The wider window covers a factor of at least $16$ at the threshold, giving at most 24 total. A vertical line contributes at most one.

I checked [Evertse–Ferretti, Theorem 3.3, pp. 523–525](https://annals.math.princeton.edu/wp-content/uploads/annals-v177-n2-p04-p.pdf) against the height manuscript. For $n=R=10,D=4,\varepsilon=2/5$ the form determinant of absolute value $1/32$ gives $A_v=2^{-1/2}$. The weights sum to $-10-2/5$ and are nonpositive. Coordinates are rational so their Galois translates do not change the test. The first form satisfies the normalized bound via $k^2/Y\le1/4$. The others use $K^2\le Y\le4K^2$, hence at worst a factor four in comparing $K^{a_j}$ with $Y^{a_j/2}$, absorbed by $Y^{1/90}$. The form height and small-height threshold are harmless at $Y>2^{32768}$.

The interval power is $75\log(120)<375$. If a starting size is at least the 400th power of its predecessor, the new height exceeds $(4K^2)^{375}$ at these sizes. Thus each height interval contains at most one starting size, regardless of overlap. Inside the exceptional subspace the two alternating lists grow by powers at least $400^2$. A first dependence gives a minor annihilator of height below $K_{\rm prev}^{19}$, contradicting $H>K_{\rm next}^{1/450}$ since $400^2>19\cdot450$. Each list has at most nine terms. These 18 extra terms are counted once per triple.

I verified $\log(300)<5.71$ by the exponential partial sum through degree 15 and $(1+1/8192)^{50000}>400$ by the binomial sum through degree 11. The bound using $5.71$ before rounding, including the 18 terms, is $374210560000000000000000000018$ per triple. Starting each next block at the least uncovered integer $K$ meets the separation hypothesis. Within a block take successive left endpoints equal to the preceding right endpoints. Closed endpoints may be counted twice, which preserves the upper bound. The rounded estimate is

$$
2+88\cdot 375\cdot10^{27}\cdot50000\cdot12
=19800000000000000000000000000000000002<2\cdot10^{37}.
$$

The earlier direct score checker reproduced all 260,609 small placements, finding exactly $(27,4)$ and $(86,7)$, with scores 21,246 and 2,267,292. I also recompiled the pinned C++17/GMP census with assertions enabled. The full continued-fraction run agreed with the earlier transcript, retaining 114,048 even and 113,293 odd candidates through the terminal block, with zero further ties. The explicit localization forces $n<K^2$ for the large range, so the split at the end of the census loses no order. Each tie gives a unique triple by the prescribed rounding. Counting the union over the 88 triples once suffices, even if several pairs at a given order were in principle possible.

This is internal review of a proof proposal. The finite calculations support specified algebraic and enumerative steps. They provide neither an external review nor a formal verification of the unbounded claim.
