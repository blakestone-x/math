# A common site core for rational-cosine energy

Let $P$ be $n\ge2$ distinct planar sites, identified with complex
numbers. Use the positive squared labels $\Lambda$ on $P$, and write
$$
       d=|\Lambda|,\qquad r=d-\dim_{\mathbb Q}\langle\Lambda\rangle_{\mathbb Q}.
$$
A segment is an ordered pair of distinct sites and its vector is
the second site minus the first. Write $\mathcal E_{\mathbb Q}(P)$
for the number of ordered pairs of segments whose vectors $v,w$
satisfy $|v|=|w|$ and $\Re(w/v)\in\mathbb Q$, including identical
and opposite segments. Let $\mathcal E(P)$ be the ordinary
equal-distance energy with no cosine restriction.

**2988. Theorem.** With absolute constants,
$$
 \mathcal E_{\mathbb Q}(P)
 \ll n^2\log(2+n)
       +n^{3/2}r^{3/2}\log^{3/2}(2+n)
       +r^3\log^4(2+r).                                            \tag{1}
$$
In particular this energy is $o(n^3)$ when
$r=o(n/\log^{4/3}n)$, improving the sufficient logarithmic power
$7/3$ in [2983][2983]. If $d=O(n)$ this is a vanishing proportion
of $\mathcal E(P)$ by Cauchy–Schwarz. No such conclusion about
the ordinary energy itself is intended. For example on square
grids every pair of equal-length vectors has rational cosine,
$r=d-1=O(n/\sqrt{\log n})$, and $\mathcal E(P)\gg n^3\sqrt{\log n}$
by the grid estimate recalled in [Guth–Katz, §1][gk].

The improvement comes from a common site core $C$ with all
internal labels in a set of at most $12r$ labels. Its size is
$O(r\log(2+r))$. Pairs of segments **neither** of which is internal
to $C$ contribute $O(n^2\log(2+n))$. This last estimate does not
automatically control the mixed terms: one vector internal to the
core can repeat many times. We handle those terms by bounding
simultaneous rational-cosine partners of two nonparallel vectors.
Section 5 gives additional finite and low-excess estimates.

## 1. Constructing the common core

Let $T$ be the union of supports of all rational relations on
$\Lambda$ involving at most twelve labels, without a zero-sum
constraint on their coefficients. A basis for their span chosen
from these rows shows that $t=|T|\le12r$.
Form $C\subseteq P$ from the following sites:

1. All endpoints of repeated vectors, i.e., displacements occurring
   on at least two segments.
2. For a fixed length and a fixed imaginary quadratic field
   $K_D=\mathbb Q(\sqrt{-D})$ ($D$ positive squarefree), group
   the segments of that length by the equivalence that the
   ratio of their vectors lies in $K_D^\times$. If a class
   contains at least twelve **distinct directed vectors**, include
   all its endpoints. Do this for every length and every $D$.

The two rules use the original set, not a recursive process.
For each pair of equal-length segments $x\to x',y\to y'$ with
vectors $v,w$ and rational $\alpha=2\Re(w/v)$, the row
$$
 e_{|x-y'|^2}+e_{|x'-y|^2}-e_{|x-y|^2}-e_{|x'-y'|^2}
                     -\alpha e_{|v|^2}                             \tag{2}
$$
is a rational relation by expansion; $e_\lambda$ denotes a label
basis vector and $e_0=0$. If the common label lies outside $T$,
then $\alpha$ is integral, leaving only eight possible ratios
on the unit circle. All ratios in a class of rule 2 have rational
real part. Thus every class reaching the twelve-vector threshold
has its own label in $T$.

**Increment lemma.** For every segment $x\to x'$ in such a
threshold class, every $L\in\Lambda\setminus T$, and every pin
$p\in P$,
$$
                   1_{|x'-p|^2=L}=1_{|x-p|^2=L}.                   \tag{3}
$$
In particular an outside-label neighbor of one endpoint lies on
the bisector of the segment.

To prove this fix the class and $L$. For a pin $p$ and a segment
$e=(x,x')$ of the class let $\delta_p(e)$ be the left side minus
the right side of (3). Fix two pins $p,q\in P$. As $e$ varies,
$\delta_p(e)-\delta_q(e)$ is a rational linear function of the
vector $v_e=x'-x$ on the rational plane spanned by the class.
Indeed all vectors lie in $zK_D$ for a fixed nonzero $z$ and
there are two nonparallel ones, since their lengths are the same
and there are more than two vectors. Choose two such basis
segments and express each other vector in their basis, with
rational coefficients. Each resulting relation
$\sum_j c_j v_{e_j}=0$ uses at most three segments. The site weight
$$
                b=\sum_j c_j(\mathbf e_{x'_j}-\mathbf e_{x_j})
$$
has zero sum and zero vector moment, where $\mathbf e_x$ is a site
basis vector. Expansion gives a label relation
$$
            \sum_{y\in P} b_y
               (e_{|y-p|^2}-e_{|y-q|^2}).
$$
It has support at most twelve, including after combining all
coincidences and omitting the zero labels. Its coefficient at
$L$ must vanish, proving the asserted linearity even for a
second occurrence of the same vector.

Because the chosen basis is nonparallel the function extends to
a real linear functional on the physical plane. Its values on
the class lie in $\{-2,-1,0,1,2\}$. If nonzero, the five level
lines meet a circle of fixed positive radius in at most ten
vectors. Thus it vanishes, so for each segment $\delta_p(e)$
is independent of the pin. At $p=x$ it vanishes since the
segment label belongs to $T$ and $L>0$. This proves (3).

## 2. Induced labels, not only labels of the selected segments

All pairs between rule 1 sites have labels in $T$, by
[2973, §§1–3][2973]. The exceptional support constructed there
uses only parallelogram rows on at most four labels and differences
of two pin evaluations on at most eight, hence is included in
the present $T$. We also use its local balance: a site in a
translation parallelogram seeing an outside label at a pin
has another, different site of that parallelogram seeing the same
label at the pin. The collapsed progression sees no such label;
for a four-site list the partner comes from the two opposite signs.

Suppose now that $x,y\in C$ are joined at a label $L\notin T$
and $x$ comes from rule 2. Choose its segment $x\to x'$ as in
(3), reversing if necessary. At pin $x$, site $y$ has a distinct
partner $y'$ seeing $x$ at the same label: use (3) at $y$ if
it is a rule 2 site, or the preceding balance for rule 1.
Applying (3) at $x$ with pins $y$ and $y'$ gives all four
cross pairs at label $L$. The two endpoints on each side are
distinct; positivity of all four distances excludes coincidences
across the two sides. The two common neighbors $y,y'$ of $x,x'$
are the intersections of the two equal-radius circles and hence
have the same midpoint as $x,x'$. This is a parallelogram, so
the cross label was in $T$, a contradiction. Therefore
$$
             \Lambda(C)\subseteq T,\qquad
             a:=|C|\ll r\log(2+r),\qquad a\le(t+1)^2.              \tag{4}
$$
The size estimate uses [Guth–Katz, Theorem 1.1][gk], namely
$a/\log(2+a)\ll t$ when $a\ge2$; one can first use
$\log(2+a)=O(\sqrt a)$ and substitute. The polynomial bound is
the product-of-squared-distances estimate in [2973, §4][2973].
Every nonempty core contains at least two sites.

For each $x\in C$, all neighbors outside the supported labels
are off the core and lie on at most two fixed lines, by (3)
and the two bisectors of [2973, §2][2973]. This will also
be useful for the finite bounds.

## 3. Outside segments

Call a segment internal when both endpoints lie in $C$, and
outside otherwise, including segments with one endpoint in $C$.
Write $N=n(n-1)-a(a-1)$ for the number of outside segments,
and $B$ for those outside segments whose label belongs to $T$.
Every outside segment has a vector occurring just once.
We claim that the contribution with both segments outside is at
most
$$
                         8N+20B\log B ,                            \tag{5}
$$
using $0\log0=0$. Logs are natural.

Use the phase-word construction and entropy inequality of
[2983, §§2–3][2983] on the $B$ objects. These lemmas only use a
finite collection of nonzero vectors with object multiplicity;
they do not require the smaller exceptional set of that paper.
Recall that the word specifies $[v/\bar v]$ modulo the twelfth
roots of unity. Each field $K_D$ gives one coordinate, via
the unit elements of that field modulo these roots. For distinct
fields the subgroups are independent by projecting a product
relation onto each quadratic Galois sign character. The finite
list of fields arising from the pairs under consideration suffices,
with a base index for each coset of the product. Every contributing
pair of different words differs in one coordinate $D$, with
$w/v\in K_D^\times$. For each fiber fixing the other coordinates
and the base, designate a most frequent word; the number of
nonprincipal objects summed over all these indexed fibers is at
most $B\log B$ by the cited entropy inequality.

In any one such fiber, an outside segment has at most ten
outside partners of its length whose vector ratio to it lies
in $K_D^\times$: the class is below threshold and contains an
even number of vectors, by reversal. No outside vector repeats.
A different-word pair has a nonprincipal member, so both orders
together cost at most $20B\log B$. Equal-word contributing
pairs have ratios that are roots of unity with rational real
part, hence one of eight possibilities because twice their
real part is a rational algebraic integer. For a label outside
$T$ the same eight possibilities already follow from (2).
This proves (5), including when $B=0$.

## 4. Mixed segments

Fix a label $\lambda\in T$. Put $A_\lambda,B_\lambda$ for its
numbers of internal and outside segments, respectively, and
$M_\lambda$ for the number of contributing pairs at this label
with the internal segment first.

**Common-partner lemma.** For any two nonparallel vectors $v,z$
of internal segments of this label, at most ten outside segments
of this label have rational cosine to both.

Normalize by dividing all vectors by $v$, so that the internal
vectors are $1$ and $\gamma=c+i b$, $|\gamma|=1,\ b\ne0$.
Write an outside vector after the same normalization as
$w=p+i h$ with $|w|=1$. Its two rational projections are
$p$ and $q=cp+bh$. If $c$ is rational, then $b^2=1-c^2$ is
rational and $h=(q-cp)/b\in b\mathbb Q$. Thus $1,\gamma,w$
all belong to a single imaginary quadratic field. In the original
coordinates they are in one class of rule 2. If there is an
outside partner, this class has at most ten directions, and the
outside ones occur once.

If $c$ is irrational, the Gram determinant in the plane gives
$$
                  c^2-2pqc+p^2+q^2-1=0 .
$$
Subtract the equation for any two partners. Irrationality forces
both $pq$ and $p^2+q^2$ to be fixed. Thus $(p+q)^2,(p-q)^2$
are fixed, leaving at most four choices of $(p,q)$; each gives
a unique $w$ since $b\ne0$. This proves the lemma.

For each outside segment of the label let $k$ count its internal
partners. For a fixed internal partner, at most $2a$ internal
segments are parallel to it, allowing opposite orientations and
all translates: the start and the signed vector specify the end.
Count ordered pairs of internal partners, using the lemma for
the nonparallel ones. Then
$$
 \sum k^2\le 2a M_\lambda+10 A_\lambda^2,\qquad
 M_\lambda^2\le B_\lambda(2aM_\lambda+10A_\lambda^2).
$$
In particular $M_\lambda\le2aB_\lambda+\sqrt{10B_\lambda}A_\lambda$.
There are no mixed terms at labels outside $T$, by (4). Summing
and applying Cauchy–Schwarz, with $\sum A_\lambda^2=\mathcal E(C)$,
now gives the exact bound
$$
 \boxed{\displaystyle
 \mathcal E_{\mathbb Q}(P)\le\mathcal E(C)+4aB+
     2\sqrt{10B\mathcal E(C)}+8N+20B\log B.}                       \tag{6}
$$
Here the two orders of the mixed terms are counted separately.
In particular we did not assign unit multiplicity to translated
internal vectors.

By [Guth–Katz, Proposition 2.2][gk],
$\mathcal E(C)\ll a^3\log(2+a)$ and
$B\le\sqrt{t\mathcal E(P)}\ll n^{3/2}\sqrt{r\log(2+n)}$.
Use $B\le n^2$ also, and bound the square-root term in (6)
by $\mathcal E(C)+10B$. Equation (4) then gives (1), using
$r\le d\le n^2$.

## 5. A finite budget and low-excess consequences

Let $\mu_\lambda$ count **unordered** pairs of a label.
For any $L>0$ define
$$
 \Delta_L=\sum_{\lambda\in\Lambda}(\mu_\lambda-L)_+,\qquad
 L_0=\left\lfloor(1+\sqrt{1+8d})/2\right\rfloor .
$$
Then
$$
 \begin{aligned}
 B&\le 2(tL+\Delta_L),\\
 \binom a2 &\le tL+\Delta_L,\\
 a\big((n-1)/2-2L_0\big)&\le tL+\Delta_L,\\
 \mathcal E(C)&\le 2L\,a(a-1)+8a^{4/3}\Delta_L.                  \tag{7}
 \end{aligned}
$$
The first two use the total unordered pair count on $T$ and
(4). On any line, distances among off-core sites never repeat:
equal lengths there yield repeated vectors after orientation.
Hence each line has at most $L_0$ such sites. At most $2aL_0$
unordered pairs incident to $C$ have labels outside $T$ by §2.
The full incident count is $a(2n-a-1)/2$, giving the third
inequality, useful when the coefficient is positive.
Finally $A_\lambda\le2L+2(\mu_\lambda-L)_+$ and
$A_\lambda\le4a^{4/3}$ by scaling
[Ágoston–Pálvölgyi, Theorem 1][ap], whose constant for unordered
pairs is less than two. Multiply the first inequality by
$A_\lambda$, sum and use the second on the excess to prove (7).

* If $r=o(n)$ and $\Delta_{cn}=O(n^{5/3})$ for some constant
  $c>0$, then $\mathcal E_{\mathbb Q}(P)=o(n^3)$ even without
  a bound on $d$. Indeed (7) gives $a=o(n)$ by its second
  inequality, hence $\mathcal E(C)=o(n^3)$ by its fourth,
  and (6) applies.
* If $d=o(n^2)$ and every $\mu_\lambda\le cn$, then
  $\mathcal E_{\mathbb Q}(P)\ll_c n^2+nr^2$ for sufficiently
  large $n$ along that sequence. Now $\Delta_{cn}=0$ and
  $L_0=o(n)$, so $a\ll_c r,\ B\ll_c nr$ and
  $\mathcal E(C)\ll_c nr^2$. For the last term of (6) use
  $r\log(2+n)\ll r^2+n$.
* If at most one positive distance is realized on at most $n$
  unordered pairs, then $d\le\lfloor n/2\rfloor$ and
  $\Delta_{n+1}\le 1+(n+1)(n-2d)/2$: charge $n+1$ pairs for
  each of at least $d-1$ nonrare labels before counting excess.
  In particular (7) gives $a=O(r+n-2d+1)$ for large orders.
  The first bullet would cover $r=o(n),\ n-2d=O(n^{2/3})$
  in this profile. These are finite necessary tests and a
  comparison, not a new cutoff or a solution of
  [Erdős–Pach #132][ep]; [2850][2850] already handles that
  problem at every order from 500,000 onward.

## Scope and checks

All energy conclusions with a saving are for **rational cosines**
of relative directions, not arbitrary rotations or rational angles
in degrees. The point of this argument beyond [2983][2983] is to
replace separate class sizes by a single induced set using the
five levels of the two-pin increments. No priority claim.
Literature checked December 14, 2026.

Run **python3 -IB verify.py** (Python 3.10+, assertions enabled)
and compare [replay.txt](replay.txt). This diagnostic uses exact
coordinates in $\mathbb Q(i,\sqrt2)$. Its real label space has
dimension at most two, so membership in $T$ is equivalent to
being spanned by the other labels; a dependence then needs at
most three labels. Only $\mathbb Q(i)$ and $\mathbb Q(i\sqrt2)$
can furnish a nonreal quadratic ratio here. The controls exercise
classes at ten and twelve directions, independent shifts of the
same directions, two-pin supports of size twelve, and both
common-partner cases. Integer bit lengths replace $\log B$ by
the larger $\lceil\log_2 B\rceil$ for $B\ge1$. This is an
analytic proof; the examples do not substitute for its universal
steps or for the cited estimates. Repository inputs are in
[antecedents.sha256](antecedents.sha256).

[ep]: https://www.erdosproblems.com/132
[gk]: https://arxiv.org/pdf/1011.4105v3#page=5
[ap]: https://arxiv.org/pdf/2006.06285v3#page=1
[2973]: https://github.com/blakestone-x/math/blob/0962cc1cdc1f2258a91239d6e06f9638d74004bb/Planar-Distance-Sets/repeated-translations-active-distance-set-2973/theorem.md
[2983]: https://github.com/blakestone-x/math/blob/f76f10610179f0af73e42d11d33e6b8c7acfe8e3/Planar-Distance-Sets/rational-cosine-equal-distance-energy-2983/theorem.md
[2850]: https://github.com/blakestone-x/math/blob/4e1eba4885db71f7138f66c5f0ab90a5d056a14e/Erdos-132-convex-lattice/half-million-cutoff-2850/theorem.md
