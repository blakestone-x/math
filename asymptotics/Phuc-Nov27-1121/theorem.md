# Twenty-nine exact asymptotic expansions and the side of convergence

## Result

For each sequence in the [source index and exact tables](tables.md), with the original OEIS index $n$, we prove
$$
a_n=\frac{d^n\sqrt u}{n^{s/2}\pi^{p/2}}
\left(1+\frac{J(d)}n+O(n^{-2})\right). \tag{1}
$$
The tables specify $d$ by an integer polynomial and an isolating interval, $u$ by a relation with a unique positive solution at that $d$, and $J$ by a rational polynomial. These $u$ give precisely the November 27, 2026 leading constants proposed by Le Duy Phuc, after accounting for the different placements of $\sqrt\pi$ in Václav Kotěšovec's formulas. Independently of how those constants are written, $J$ measures the **relative** error of the leading approximation.

**The normalized sequence approaches 1 from below in 28 cases and from above only for [A200757](https://oeis.org/A200757).** This is an eventual statement. In fact the approach is eventually strictly monotone in each case, since the arguments below give expansions to any fixed order. Retain the $n^{-2}$ term with remainder $O(n^{-3})$ and take a first difference to get $-J/n^2+O(n^{-3})$.

Two examples:
* For A200757, $d$ is the root of $4d^3-32d^2-8d+5=0$ in $(8.2246,8.2247)$. Here $s=3$, $p=1$, $u=(105d^2-758d-815)/37^2$, and $J=3(-3280d^2+13248d+146257)/405224>0$.
* For [A246455](https://oeis.org/A246455), $d>1$ satisfies $d+1/d=5+2\sqrt2$. Here $s=p=2$, $u=d^2/(16\sqrt2)$, and $J=(9d^3-88d^2+160d-135)/64<0$.

### Scope and prior work

This is a joint calculation and refinement, **not 29 claims of priority**. In particular:

* Existing trureturing proof dossiers already treat the leading constants for [A023433](https://www.trureturing.org/research/oeis-a023433-exact-constant/), [A082489](https://www.trureturing.org/research/oeis-a082489-exact-constant/) and [A229049](https://www.trureturing.org/research/oeis-a229049-exact-constant/). The last two concern leading constants, not Peter Bala's separate integrality questions.
* In [A122446](https://oeis.org/A122446), Kotěšovec's earlier formula already gives the very same polynomial for the constant. [A101785](https://oeis.org/A101785) already has an algebraic constant equation. [Kotěšovec's 2014 theorem](https://oeis.org/A212382/a212382.pdf) gives the leading term through a characteristic system for the family including A101785 and A212383. Re-expressing that constant in the growth field is not a first determination.
* Elsewhere, previous formulas, implicit solutions, or equivalent proofs may exist. The claim here is the exact expansion for the indicated sequence definitions. No proof of incidental comments, unrelated recurrences, or blanket novelty is intended. For instance we use A198951's defining generating function, not a secondary tree interpretation.

## I. The 24 implicit series

For every row marked with $G$ in the tables, write $y=G(x,y)$. Let $F$ be the numerator of $y-G$ in lowest terms, scaled so $F_y(0,b)=1$, where $b=0$ for A200757 and $b=1$ otherwise. These are the defining series or their elementary rearrangements, with these combinatorial identifications:

* For A200757, see Chapoton, Hivert and Novelli [Theorem 5.1, equations (47)–(48)](https://arxiv.org/pdf/1307.0092#page=20), which identify the sequence and give $y=(x+y)/(1-x-y)-y/(1-y)$. Our scope is this generating series, with zero constant term.
* For A212383, append one down-step to a Dyck path and group each maximal up-run with its following down-step, allowing empty runs at consecutive down-steps. A block of $j$ ups and one down has displacement $j-1$, so a first block has $j$ successive first-descending subwords. The allowed $j$ are 0 and $1,4,7,\ldots$. Weighting by ups gives $y=1+xy/(1-(xy)^3)$.
* For A243412, [minimumnz’s A243366.R1, PR 121774](https://github.com/lefttosolve2/open-math-agents/pull/121774) already gives the bivariate cluster equation, the octic branch and fixed-column leading constants. We use its zero-occurrence specialization, derive the exact polynomial form and compute the first correction. For completeness, mark an arbitrary subset of occurrences of UDUUDU, each with weight $-1$. The sum kills exactly the paths containing the pattern. Group connected chains of overlapping marked occurrences into single steps; leave other steps ungrouped. Proper overlap lengths are 3 and 1, so extra suffixes are UDU and DUUDU. Each increases height by one and adds two or three ups respectively. Each cluster starts with four ups in total and displacement two, and never drops below its starting level, including at all extensions. Conversely an ordered list of these overlaps specifies the cluster and its marks uniquely; unmarked occurrences impose no constraint. Append a terminal down-step (no pattern ends in D). A first step of displacement $j\ge0$ has $j+1$ successive first-descending subwords. Thus ordinary U contributes $xy^2$, ordinary D contributes 1, and summing the signed cluster series gives
$$
y=1+xy^2-\frac{x^4 y^3}{1+(x^2+x^3)y}.
$$
The first-descending decomposition in both arguments is on the compressed walk; the constraints at block boundaries are equivalent to the original nonnegativity because no block undershoots both endpoints.

### Certifying the correct real branch and excluding competitors

Here and below the finite identities and sign tests are carried out by [verify.py](verify.py). We describe precisely what they prove, since an algebraic discriminant alone need not identify a singularity on the desired branch.

Put $\rho=1/d$ using the interval from the table and let $M(x)$ be the reversed growth polynomial. The checker verifies irreducibility and isolates its selected root. Form the square-free part of $\operatorname{Res}_y(F,F_y)$, dropping a possible factor $x$; call the result $E$. Besides branch collisions this includes all nonzero degree drops because the resultant includes the leading coefficient of $F$ in $y$. In the closed square $|\Re x|,|\Im x|\le 10^4/k$, where $k=\lfloor10^4 d\rfloor$, exact polynomial root counting gives only $\rho$, except in A218251, where one additional negative real root has modulus smaller than $\rho$.

On $(0,\rho]$ we have $F(x,b)<0$, certified by checking $F(x,b)/x$ at zero and excluding zeros. At $x=\rho$ the penultimate subresultant supplies a candidate $\tau$; direct arithmetic modulo $M$ confirms
$$
\tau>b,\qquad F=F_y=0,\qquad F_x<0,\quad F_{yy}<0
\quad\text{at }(\rho,\tau).
$$
The polynomial $F(\rho,b+z)$ has exactly two sign variations, except for A200757 where it has three with positive leading coefficient. Hence there is no intervening root in $(b,\tau)$: the double root uses two variations, and in the exception a third root lies above $\tau$ by the negative second derivative and the leading sign.

Near zero the selected branch is the smallest real root above $b$, by simplicity at $b$ and the sign there. No root can cross $b$, collide, or escape to infinity for $0<x<\rho$, so this description continues. As $x\uparrow\rho$ the double root splits into two real roots locally on the left by the derivative signs; hence the smallest root above $b$ tends to $\tau$ and takes the lower of the two. Indeed there is no smaller possible limit, and the roots stay bounded near $\rho$.

The germ is analytic up to modulus $\rho$: in all but the exception there are no earlier nonzero candidate singularities, and for A218251 the defining $G$ has nonnegative coefficients and iteration gives a nonnegative series. Pringsheim's theorem then rules out the smaller negative candidate on this sheet, since a smaller positive singularity has already been excluded. At modulus $\rho$ all other points are regular by the same resultant test. Local continuation at the double root and compactness therefore give a slit neighborhood suitable for [Flajolet–Odlyzko singularity analysis](https://doi.org/10.1137/0403019).

### Exact first correction

Write $w=\sqrt{1-x/\rho}$. Taylor expansion of the equation, or the implicit function theorem after setting $y=\tau+wz$ and dividing by $w^2$, gives a convergent expansion
$$
y=\tau-\sqrt V\,w+B w^2+\sqrt V\,C w^3+O(w^4).
$$
All derivatives below are evaluated at $(\rho,\tau)$. Equating terms through degree four yields
$$
V=\frac{2\rho F_x}{F_{yy}},\qquad
B=\frac{\rho F_{xy}-V F_{yyy}/6}{F_{yy}},
$$
$$
C=\frac{B^2 F_{yy}/2-\rho B F_{xy}+\rho^2 F_{xx}/2+
VB F_{yyy}/2-\rho V F_{xyy}/2+V^2 F_{yyyy}/24}{V F_{yy}}.
$$
Even powers are locally analytic. Applying transfer to the odd powers gives $s=3,p=1,u=V/4$ and $J=3/8+3C/2$. The $3/8$ is the first correction for $[x^n](1-x)^{1/2}$ itself. Additional powers yield arbitrarily many terms with controlled remainder.

## II. Three factorial sums

For A082489 and A229049 use $r=5,6$ respectively, with summands $(n+(r-1)j)!/((n-j)!j!^r)$ for $0\le j\le n$. This telescopes the binomial product, and in A229049 also follows by expansion of the defining series. For A075514, $n>0$, the summand is
$$
\binom nj\binom{n+j}j^3\left(\frac n{j+1}\right)^2.
$$
At $t=j/n$, use Stirling in the form $(2\pi n)^{-R/2} e^{n\phi(t)} f(t)(1+b(t)/n+O(n^{-2}))$. Here $R=r$ or $4$ respectively. For the first pair put $A=1+(r-1)t$, $B=1-t$:
$$
\phi=A\log A-B\log B-rt\log t,\quad f^2=\frac{A}{B t^r},\quad
b=\frac{1/A-1/B-r/t}{12}.
$$
For A075514 put $A=1+t$, $B=1-t$:
$$
\phi=3A\log A-B\log B-4t\log t,\quad f^2=\frac{A^3}{B t^8},\quad
b=\frac{3/A-1/B-4/t-2}{12}-\frac2t.
$$
In the two formulas $h=-\phi''$ is $r/t+1/B-(r-1)^2/A=r/(tAB)$ or $4/t+1/B-3/A$, strictly positive. The unique saddle in $(0,1)$ solves $A^{r-1}B=t^r$ or $A^3 B=t^4$, giving $d=A/B$ or $A^3/B$ respectively.

With $\ell=f'/f$, evaluated at that saddle, the answer is $s=p=R-1$,
$$
u=\frac{f^2}{2^{R-1}h},\qquad
J=b+\frac{\ell'+\ell^2}{2h}-\frac{\ell h'}{2h^2}
-\frac{h''}{8h^2}+\frac{5(h')^2}{24h^3}.
$$
Indeed set $z=\sqrt n(t-t_0)$ about the saddle $t_0$. Outside $|z|\le\log n$ the contribution is negligible to every algebraic order by strict curvature; at endpoints the uniform bound $\log(m!)=m\log m-m+O(\log(n+2))$ for $m=O(n)$ suffices. Inside, Stirling and Taylor expansions to any fixed order have remainder bounded by the next power of $n^{-1/2}$ times a polynomial in $|z|$ against a Gaussian, since $|z|^3/\sqrt n=o(1)$. For each Gaussian polynomial the mesh-$1/\sqrt n$ sum, scaled by mesh size, differs from its integral by less than every inverse power of $n$, uniformly in the mesh shift, by Poisson summation. Odd half-orders vanish. The even Gaussian moments $1/h,3/h^2,15/h^3$ give the three derivative interactions and the squared cubic term above.

## III. One central coefficient

For A187925 put $P(t)=1+t+t^2+t^3+t^4$ and take the unique $t\in(0,1)$ with $tP'(t)=P(t)$. Let $\kappa_j=(t\partial_t)^j\log P(t)$. Fourier inversion of $[x^n]P(x)^n$ on the circle of radius $t$ gives
$$
s=p=1,\quad d=P(t)/t,\quad u=1/(2\kappa_2),\quad
J=\frac{\kappa_4}{8\kappa_2^2}-\frac{5\kappa_3^2}{24\kappa_2^3}.
$$
Indeed the modulus is strictly maximal at angle zero by the consecutive exponents. The exponent $\log P(te^{i\theta})-\log P(t)-i\theta$ has quadratic coefficient $-\kappa_2/2<0$ (a nondegenerate variance), cubic $-i\kappa_3/6$ and quartic $\kappa_4/24$. Gaussian integration as in II gives the formula and full expansion.

## IV. Two Fourier variables and a moving pole

A246455 is defined by
$$
\sum_{l\ge0}\frac{x^l}{(1-2x)^{2l+1}} B_l(x)B_l(2x),
\qquad B_l(v)=\sum_j\binom lj^2 v^j.
$$
Set $x=z^2$. For $Q(z,\theta)=1+2z\cos\theta+z^2$, the angular average of $Q(z,\theta)^l$ equals $B_l(z^2)$ by the binomial theorem. Thus $a_n$ is the normalized two-angle average of the coefficient of $z^{2n}$ in
$$
\frac{1}{(1-2z^2)(1-R)},\qquad
R=\frac{z^2 Q(z,\theta_1)Q(\sqrt2 z,\theta_2)}{(1-2z^2)^2}.
$$
Take $t>0$ with $1-(1+\sqrt2)t-t^2=0$. Then $t<1/\sqrt2$ and $R(t,0,0)=1$ by factoring $1-2t^2-t(1+t)(1+\sqrt2 t)$. On $|z|\le t$ equality in the triangle bounds is possible only at $(t,0,0)$ and $(-t,\pi,\pi)$ on the torus. These poles are simple. In small angular neighborhoods the corresponding real poles vary analytically. All other contributions are exponentially smaller: compactness gives a larger pole-free disk away from the neighborhoods and a uniform larger disk after subtracting the local simple pole inside each. By symmetry the two local contributions agree for even coefficient indices.

For the positive pole set $z=t e^v$ and $L(v)=\log R(t e^v,0,0)$, $\lambda=L'(0)>0$. Write $z_1=t,z_2=\sqrt2 t$, $a_i(v)=z_i e^v/(1+z_i e^v)^2$, $a_i=a_i(0)$ and $b_i=a_i/12-a_i^2/2$. Then
$$
\log R=L(v)-\sum_i a_i(v)\theta_i^2+\sum_i b_i\theta_i^4+O(|v|\|\theta\|^4+\|\theta\|^6).
$$
Solving for the pole $v=v_2+v_4+O(\|\theta\|^6)$ gives
$$
v_2=\sum_i a_i\theta_i^2/\lambda,\qquad
v_4=-(L''(0)v_2^2/2-\sum_i a_i'(0)v_2\theta_i^2+\sum_i b_i\theta_i^4)/\lambda.
$$
Its coefficient contribution is $t^{-2n}e^{-2nv}$ times the amplitude $[(1-2z^2)\partial_v\log R]^{-1}$ at the pole. Relative to its central value $1/((1-2t^2)\lambda)$, the quadratic correction to the amplitude is
$$
H_2=\left(\frac{4t^2}{1-2t^2}-\frac{L''(0)}\lambda\right)v_2
+\sum_i a_i'(0)\theta_i^2/\lambda.
$$
Scale the angles by $n^{-1/2}$; the limiting Gaussian coordinates have variances $\lambda/(4a_i)$. The same local Taylor bounds as in II apply, with $v_2$ positive definite. The two poles and measure $(2\pi)^{-2}$ give $s=p=2$, $d=t^{-2}$ and
$$
\sqrt u=\frac1{4(1-2t^2)\sqrt{a_1a_2}}=\frac d{4\,2^{1/4}}.
$$
Taking the Gaussian mean of $H_2-2v_4$, the $L''(0)$ terms cancel, leaving
$$
J=\frac{2t^2}{1-2t^2}-\frac14\sum_i\frac{1-z_i}{1+z_i}
 +\frac{3\lambda}8\sum_i\left(\frac1{12a_i}-\frac12\right),\quad
\lambda=2+\sum_i\frac{2z_i}{1+z_i}+\frac{8t^2}{1-2t^2}.
$$
This simplifies to the polynomial in the opening example.

## Reproduction and algebraic checks

Run `python3 verify.py` using SymPy 1.14.0 for the [exact replay](replay.txt). The script uses rational polynomial remainders and modular inverses at the selected critical or saddle root, isolating intervals for signs and the count of roots in a complex square described in I. It verifies both target polynomials, positivity and uniqueness of the required constant, converts each relative correction to the growth field by rational linear algebra and checks its sign. In IV it uses $\sqrt2=(d+1/d-5)/2$ and $t=(1-1/d)/(1+\sqrt2)$. No decimal fit is used in the proof.

An optional `python3 sanity.py` with mpmath compares the definitions against [initial terms and finite checks](sanity.txt). It also estimates $J$ by cancelling the leading bias between indices 120 and 240, solely as a transcription and normalization check, not evidence replacing the analytic argument.
