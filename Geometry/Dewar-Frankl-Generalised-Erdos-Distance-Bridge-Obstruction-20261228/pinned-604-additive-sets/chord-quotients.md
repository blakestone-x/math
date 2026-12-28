# Comparing rotations of one chord at different pins

**28 December 2026 · Proposed proof for independent review**

[Plane guide](README.md) · [Rotation lists](chord-lists.md) · [Triples of fractions](fraction-triples.md) · [Angle denominators](angle-denominators.md) · [Exact checks](check_chord_quotients.py) · [Output](chord-quotients-results.txt)

## 1. Quotients with a sampled pivot

Use $n\ge3$ distinct planar sites $P\subset\mathbb C$. Let $D_x$ count the positive distances from $x$ to $P$, and put
$$
                \rho=n^{-2}\sum_x D_x,\qquad N=1/\rho.
$$
Draw a uniform ordered pair of distinct sites $x,y$. On the circle about $x$ through $y$ choose $z$ uniformly or take the next target counterclockwise. For $y\ne z$ put $\ell=\operatorname{bis}(y,z)$. Take a pivot $x_0$ uniformly on $P\cap\ell$ and write
$$
           u_x(y,z)=\frac{z-x}{y-x},\qquad
                       q=\frac{u_x(y,z)}{u_{x_0}(y,z)} .
$$
All events below exclude $y=z$. The finite-list estimates count the pivot coincidence $x=x_0$ if $1$ is listed. The height tests below exclude that coincidence.

At each $(\ell,x_0)$ prescribe a list of at most $b\ge1$ unit complex numbers. The lists can depend on $P$. We propose the following hit probabilities for $q$, with absolute constants:
$$
 \begin{array}{ll}
               \text{uniform target:} & O(b^{1/4}\sqrt\rho),\\
               \text{next target:} & O(\sqrt\rho+(b\rho^3)^{1/5}).
 \end{array}                                                             \tag{1}
$$
The bounds are the same as in [Rotation lists §1](chord-lists.md) (CL) for predicting a single rotation. Here the prediction can use the pivot which only becomes available **after** the ordered chord is known. It cannot otherwise use the chord or original pin.

If $x_0$ is instead uniform among pins sharing the **same ordered consecutive pair**, in the second line of (1) we can replace $b$ by
$$
      b\sqrt{\log(2+\min(n,m/b))},                                        \tag{2}
$$
where $m$ is the number of distinct rotations on the consecutive arcs. Thus under failure of the sum bound in [Erdős 604](https://www.erdosproblems.com/604), even lists of $O(\log(2n))$ quotients have vanishing success with this choice of pivot. The unrestricted pivot allows $O(\log^{3/2}(2n))$ entries in the consecutive experiment.

There are also height versions with the pivot uniform on **all** bisecting pins. Put $t=i(1+q)/(1-q)$ for $q\ne1$, and let $\mathcal P(B)$ be the rationals of height at most $B$ together with infinity, as in [Triples of fractions](fraction-triples.md) (FT). As $N\to\infty$, the events below have probability $o(1)$ for each fixed $\epsilon>0$.

| Event | Uniform target | Next target |
|---|---:|---:|
| $t\in\mathcal P(N^{a-\epsilon})$ | $a=4/3$ | $a=2$ |
| $t\in F_{\ell,x_0}(\mathcal P(N^{a-\epsilon}))$ | $a=5/4$ | $a=11/6$ |
| Same, with irrational pole | $a=3/2$ | $a=2$ |

Here $F_{\ell,x_0}$ is any real fractional linear bijection, independently prescribed at each pivot and line. We do not assume that the two rotations forming a quotient are algebraic.

Sections 4–5 use the same incidence argument to improve [Angle denominators (1)](angle-denominators.md) (AD). The improvement there concerns a simultaneous height bound on many normalized sites from a family of algebraic rotations.

## 2. An incidence count with a fixed pivot

On $\ell$ use a direct similarity making it the real axis. Write an ordered reflected chord as $a+ic,a-ic$ with $c\ne0$, the first pin as $x$ and the pivot as $x_0$, both real. Then
$$
                i\frac{1+q}{1-q}
                  =\frac{(a-x_0)^2+c^2}{c}\frac1{x-x_0}
                                   -\frac{a-x_0}{c}.                       \tag{3}
$$
Indeed the real and imaginary parts of $(a-x-ic)(a-x_0+ic)$ are $(a-x)(a-x_0)+c^2$ and $-c(x-x_0)$. The quotient is this product divided by its conjugate. Equation (3) gives an affine function of the transformed pin $1/(x-x_0)$. Its intercept and slope determine $c$ and $a$ uniquely. Also $q=1$ for a nontrivial chord only when $x=x_0$.

Use at most $n$ pins and any finite family of comparisons, with at most one copy of each pin and ordered chord. Write $h=h_\ell$ for the number of pins on the line. For each ordered chord $e$ with that axis let $s_e$ be the number of pins giving its comparisons. We consider only $s_e>0$. For a fixed pivot let $d_{e,x_0}$ count different first pins giving a hit with that pivot, excluding $x_0$. Set it to zero for unavailable pivots, in particular outside the $s_e$ pins if the pivot is restricted to those comparisons. The expected number of hits on this base over the choice of pivot is
$$
          \sum_{x_0}d_{e,x_0}/h\qquad\text{or}\qquad
          \sum_{x_0}d_{e,x_0}/s_e,                                        \tag{4}
$$
respectively. The contribution from $d_{e,x_0}<R$ is at most $\min(R,s_e)$ for either choice. Counting the pivot coincidence too adds at most one per base and at most $s_e$ including all other hits.

For real $R\ge2$, the sum of $d_{e,x_0}$ over bases with $d_{e,x_0}\ge R$ for **one pivot** is
$$
                              \ll b^2 h^2/R^2+bh .                         \tag{5}
$$
Apply Szemerédi–Trotter to the $bh$ or fewer possible points of the form (transformed pin, listed parameter) and the different lines of (3), exactly as in CL (5). For an unrestricted pivot the sum over $h$ pivots cancels the denominator $h$ in (4). Summing over lines $R\le h\le\sqrt n$, the total from these large counts is at most
$$
                         O\big(n^2(b^2/R^3+b/R^2)\big)                     \tag{6}
$$
by CL (6). Here and below lines below $R$ have no large counts.

For a restricted pivot use $s_e\ge d_{e,x_0}\ge R$. In a dyadic range $h\asymp D$, $R\le h\le\sqrt n$, there are $O(n^2/D^3)$ lines. The extra factor $h/R$ compared with (5) costs at most
$$
                          O\big(n^2(b^2/R^3+b/(RD))\big)
$$
for this range. If $m$ bounds the total number of distinct rotations in the comparisons, we can alternatively count **all** first pins on bases with $s_e\ge R$ by CL (5) with the list of $m$ rotations, at cost
$$
                         O\big(n^2(m^2/(R^2 D)+m/D^2)\big).
$$
Use this second estimate above $D=R\max(1,(m/b)^2)$, the first below, with dyadic ranges starting at $R$. The resulting replacement for (6) is
$$
        O\left(n^2\left(\frac{b^2}{R^3}\log(2+\min(n,m/b))
                                     +\frac b{R^2}\right)\right).         \tag{7}
$$
The second term is summed geometrically in both estimates. The logarithm bounds the number of ranges for the constant first term, up to an absolute factor.

## 3. Sampling estimates

Take the full plane experiment of §1. Lines with $h>\sqrt n$ cost at most $O(\sqrt\rho)$ probability by CL (9), before choosing the pivot. On the other lines, in the uniform experiment take $R=\max(2,\sqrt b)$. The low counts in (4) including any pivot coincidence cost at most $(R+1)n^2$ in unweighted hits. Together with (6) this gives $O(n^2\sqrt b)$. Apply Cauchy–Schwarz to the hit probabilities on individual comparisons (each at most one) and the sampling weights. The sum of squared weights is $\rho n^2/(n(n-1))^2$ as in CL §3. This gives (1).

In the consecutive experiment set $b_*=b$ for unrestricted pivots and use (2) for restricted pivots. Take
$$
      b_0=\max(b_*,\rho^{-1/2}),\qquad R=b_0^{3/5}\rho^{-1/5}.
$$
We can assume $\rho$ small and $b_0\rho^3\le1$, since otherwise the estimate is automatic. Then $2\le R\le b_0$. The low counts in (4) can be charged on each base to at most $\lceil R+1\rceil$ of its actual comparisons. This follows from the bound by $\min(s_e,R+1)$, and does not require separate drawings for the pivots. By the crossing estimate [Consecutive chords (3)](arcs.md) this costs, after division by $n(n-1)$,
$$
            O\big(R/n+(R\rho^2)^{1/3}\big).
$$
Here $R/n\ll R\rho^2$ since $N^2\ll n$ by the two-pin argument of CL §3. Use (6) or (7) for the rest. Both $(R\rho^2)^{1/3}$ and $b_0^2/R^3$ equal $(b_0\rho^3)^{1/5}$, and $b_0/R^2$ is no larger. This proves the asserted bounds including the coincidences.

### The height table

Suppose the probability in one of the six cases is bounded below by $\delta>0$. In the uniform experiment discard circles with fewer than $cN$ sites, with $c=c(\delta)>0$ sufficiently small. As in FT §6 their cost is at most $2c$, so each remaining comparison has sampling weight $O_\delta(1/(n^2N))$. Write $j=N$ in this case and $j=1$ for the consecutive experiment. On lines with $h\le\sqrt n$ we thus have expected unweighted hits $\gg_\delta n^2j$, always using unrestricted pivots. Take $R=c' N^2/j$ for sufficiently small $c'=c'(\delta)>0$. Low counts cost at most $n^2R$ for the uniform experiment or $O(n^2(c'+(c')^{1/3}))$ by the crossing estimate in the consecutive experiment. We retain $\gg_\delta n^2j$ hits from large counts.

Use $B=N^{a-\epsilon}$ in each case, decreasing $\epsilon$ to be in $(0,1/10)$ if needed. Lists have size $O(B^2)\ll N^4$, so $N^9<h\le\sqrt n$ costs $o(n^2j)$ by the derivation of CL (7), using (5) per pivot and then averaging as in (6). For clarity the contribution is $O(n^2(B^4/(R^2 N^9)+B^2/N^{18}))$. On the remaining lines apply FT (12)–(14) instead of (5), using the transformed pin set at each pivot. It has $h-1$ elements. Again the number of pivots cancels in (4). In the first case of the table we use $U=V=B$ in FT (13). A short chord at $x$ does not imply a short quotient with an arbitrary pivot.

Summing as in FT §6, after division by $n^2 j$ and up to $O_{\delta,\xi}(N^\xi)$ factors for arbitrarily small fixed $\xi>0$, the three bounds are
$$
        \frac{B^3}{jR^3}+\frac{B^2}{jR^2},\qquad
        \frac{B^3}{jR^{11/4}}+\frac{B^2}{jR^2},\qquad
        \frac{B^2}{jR^2} .
$$
The last uses the pointwise irrational-pole estimate in FT §2. At the stated exponents these expressions are all $O_\delta(N^{-2\epsilon})$. Taking $\xi=\epsilon$ gives the contradiction.

## 4. Many quotients and close pairs on a smaller set of targets

Use at most $n$ pins and $t\le n$ target sites. At each pin and positive radius choose one group of targets on that circle or omit the circle. Each group has size at least $k$. Use any family of at least $\delta nt$ of their directed consecutive arcs, where $\delta>0$ is fixed and $k$ is sufficiently large depending on $\delta$. An occurrence of an arc is specified by its pin and ordered chord.

Let $m$ bound the number of distinct rotations on these arcs. Let $Q_0$ be the set of nonidentity quotients formed from two occurrences of the **same ordered chord**. For $Q_+$ allow the pivot to be any of the given pins on the bisector, using the rotation there whether or not it gives an arc. Put
$$
          B_0=nk^3/t,\qquad L=\log(2+\min(n,m/B_0)).
$$
Then
$$
       t\gg_\delta k^2\sqrt n,\qquad m\gg_\delta B_0,\qquad
       |Q_+|\gg_\delta B_0,\qquad |Q_0|\gg_\delta B_0/\sqrt L .           \tag{8}
$$
Moreover, if the rotations belong to a number field and at a place $v$ any two rotations on the same ordered chord satisfy $|u-u'|_v\le\tau$, there are
$$
       \gg_\delta B_0^2\quad\text{different ordered pairs of rotations }
                  u\ne u'\text{ with }|u-u'|_v\le5\tau .                  \tag{9}
$$
The ordered pairs counted in (9) need not themselves share a chord. Use absolute values extending the usual ones on $\mathbb Q$.

For the proof we also track a possibly smaller arc count $ns$ with $0<s\le t$. The high lines $h>\sqrt n$ cost $O(nt/k)$ arcs. Indeed there are $O(n)$ incidences of the given pins with these lines, and each pin has at most $t/k$ circles, with at most two arcs per line and circle. For $R\ge1$ the count on bases with $s_e\le R$ is
$$
                O\big(Rt+(R n^2 t^4/k^2)^{1/3}\big)                     \tag{10}
$$
by AD (6), using at most $nt/k$ circles.

Assume $s/t\ge c k^{-1/3}$ with fixed $c>0$. Choose
$$
                   R=\eta n k^2 s^3/t^4
$$
with a small absolute $\eta>0$. For large $k$ we have $R\ge2$ since $t\le n$. To check the linear term in (10), first try $R'=\eta n\min(s/t,k^2s^3/t^4)$. This is also at least two for large $k$, and the two terms of (10) cost at most $O((\eta+\eta^{1/3})ns)$. The high lines cost $o(ns)$. At least half the arcs survive, so $R'\le\sqrt n$. The first alternative $R'=\eta n s/t$ would exceed $\sqrt n$ for large $k$, since $k\le t\le n$ and $s/t\ge c k^{-1/3}$. Thus $R'=R$. In particular when $s\ge\delta t$ this gives $t\gg_\delta k^2\sqrt n$.

On the remaining lines CL (5)–(7) with the $m$ rotations give
$$
                  ns\ll n^2 m^2/R^3,
$$
since $m\ge R$ by distinctness at the pins on each retained chord. Substituting for $R$ yields
$$
                    m\gg n k^3 s^5/t^6 .                                \tag{11}
$$
For $s\ge\delta t$ this proves the assertion for $m$ in (8).

Take $s\ge\delta t$ for the rest of this section. Every remaining arc but the pivot coincidence gives a quotient in the relevant set. On a retained base, every available pivot thus has at least $s_e-1\ge R/2$ hits. Use (6) with $R/2$ for $Q_+$ and (7) for $Q_0$, the latter with $b=|Q_0|$. Both cardinalities are at least $R/2$ by injectivity in $x$ at fixed chord and pivot. The resulting bounds give $|Q_+|\gg_\delta B_0$ and
$$
                       b^2\log(2+\min(n,m/b))\gg_\delta B_0^2.
$$
If $b<B_0$ put $a=b/B_0$. Then $a^2(L+\log(1/a))\gg_\delta1$. Since $a^2\log(1/a)\le a$, either $a$ is bounded below in terms of $\delta$ or $a\gg_\delta1/\sqrt L$. This proves (8).

To prove (9), at a finite place partition the rotations into balls of radius $\tau$. At an infinite place take their images in $\mathbb C$, using the complex modulus. Tile by half-open squares of side $\tau$ and enlarge each by one neighboring square width in all directions. Each set of rotations of diameter at most $\tau$ fits in one enlarged square, every point belongs to boundedly many, and each enlarged square has diameter at most $5\tau$. Here $\tau>0$ since a retained chord has at least two different rotations.

Assign each retained chord to one cell containing all its rotations. If the cell contains $b_i$ distinct rotations and receives a chord then $b_i\ge R$. Applying CL (5)–(7) separately to these lists bounds the total by $O(n^2\sum_i b_i^2/R^3)$ over used cells. Thus $\sum_i b_i(b_i-1)\gg_\delta B_0^2$. Bounded overlap proves (9).

## 5. Simultaneous heights

Use exactly the selections and notation of [Angle denominators §§1–2](angle-denominators.md) (AD). For clarity, at least $\delta n^2$ pin–target pairs are selected, $\rho$ is sufficiently small depending on $\delta$, $k=\lfloor\delta/(16\rho)\rfloor$ and $J=1+\log n/\log(1/\rho)$. All rotations within selected groups are algebraic. Their set $\mathcal U$ has size $m$ and $m'=|\mathcal U/\mathcal U|$. Write
$$
 \begin{aligned}
 h_*(F)&=\sum_v\alpha_v\max_{a\in F}\log^+|a|_v,\qquad h(a)=h_*(\{a\}),\\
 H&=1+\max_{u\in\mathcal U} h(u),\qquad B=1+h_*(\mathcal U),\\
 L_*&=\log(2+\min(n,m/k^3)),\qquad L_0=L_*+\log\log(3+k).
 \end{aligned}
$$
Use the local degree weights $\alpha_v$ divided by the global degree as in AD. Let $E$ count ordered pairs of distinct pins giving the same ordered consecutive arc in the groups **after** the pruning of AD §2, counting each common arc.

We propose the following strengthening of AD (1). For the same surviving targets $A$, $|A|\ge\delta n/2$, and any distinct $p,q\in A$,
$$
 \begin{aligned}
 h_*\big(\{(y-p)/(q-p):y\in A\}\big)\ll_\delta\;& HJ^2+B L_0\\
  &+ H\min\left\{\frac{E}{n^2 k^2},\quad
            J^{4/3}\left(\frac{m}{k^3}\right)^{2/3},\quad
                  J\sqrt{\frac{m'}{k^3}}\, L_*^{1/4}\right\}.           \tag{12}
 \end{aligned}
$$
When **all** rotations of all pinned circles are in $\mathcal U$, the factor $L_*^{1/4}$ in (12) can be omitted. It suffices that the rotations at the surviving pins of every equidistant pair of surviving targets belong to $\mathcal U$. For comparison AD has $k^2$ in place of both $k^3$ in the minimum, without the logarithm. Its original quotient term $J\sqrt{m'}/k$ can also be retained in this minimum.

### Reaching the required level

Write $w_y=(y-p)/(q-p)$. The normalization and pruning in AD §§1–2 give $w_y\in\mathbb Q(\mathcal U)$ with $h(w_y)\ll_\delta HJ^2$ on the surviving targets and pins. At each place let $M_v$ be the maximum $\log^+|w_y|_v$ on the targets. Use $c_v$ the $(1+\lfloor\delta n/16\rfloor)$-th largest value on the union of targets and pins. Set
$$
          d_v=(M_v-c_v)_+,\qquad
          b_v=\mathbf1_{v\mid\infty}+\max_{u\in\mathcal U}\log^+|u|_v .
$$
We have $\sum_v\alpha_v c_v\ll_\delta HJ^2$ and $\sum_v\alpha_v b_v=B$. Consider just the places with
$$
                             d_v>C_\delta L_0 b_v                          \tag{13}
$$
for a large constant. At one such place abbreviate $d=d_v,b=b_v$ and put
$$
       T_i=\{y\in A:\log^+|w_y|_v\ge M_v-4ib\},\quad t_i=|T_i|,
                       \qquad 4ib\le d/2 .
$$
Each target occurs at at least $\delta n/16$ interior pins ($\log^+|w_x|_v\le c_v$). By the elementary estimates of AD §3, every group at such a pin meeting $T_i$ lies wholly in $T_{i+1}$ if this level is in range. Also $t_1\gg_\delta nk/m$ by choosing one largest target and counting its partners at the interior pins.

We claim that some $i\ge1$ in range has $t_{i+1}\le2t_i$, with $4(i+1)b\le d/2$. To see the improved dependence in (13), let $a=nk^3/m$. The groups meeting $T_i$ at interior pins give at least $\delta nt_i/16$ arcs on $t_{i+1}$ targets. Whenever $t_{i+1}\le k^{1/3}t_i$, (11) with $s=\delta t_i/16$ gives
$$
                         t_{i+1}\gg_\delta a^{1/6}t_i^{5/6}.               \tag{14}
$$
If instead $t_{i+1}>k^{1/3}t_i$, (14) still holds by $t_i\ge t_1\gg_\delta a/k^2$. Hence the positive part of $\log(a/t_i)$ is at most $5/6$ times its previous value plus $O_\delta(1)$, starting at $O_\delta(\log(2k))$. Within $O_\delta(1+\log\log(3+k))$ steps we have $t_i\gg_\delta a$. From that size there are at most $O_\delta(L_*)$ further consecutive doublings, using also $t_i\ge1$ and $t_i\le n$. Choose $C_\delta$ large enough to allow these steps and one more. This proves the claim, including when $b=0$.

### Summing over places

For the chosen level put $t_v=t_i$. Use the whole groups meeting $T_i$ at interior pins as in AD §3. They have $\gg_\delta nt_v$ arcs on at most $2t_v$ targets. For two rotations $u,u'$ on an ordered chord $y,z$ at interior pins $x,x'$ the identity
$$
                 u-u'=\frac{(w_x-w_{x'})(u-1)}{w_y-w_{x'}}
$$
gives
$$
                  |u-u'|_v\le e^{-d/3},\qquad
                  |u/u'-1|_v\le e^{-d/4},                                \tag{15}
$$
by AD (7), using (13) to absorb constants and $b$. This holds also for every interior pivot on the bisector when all its needed rotations are in $\mathcal U$. Only one of the pins needs to give an arc in that case.

Apply (9) and the $Q_0$ bound in (8), or the $Q_+$ bound with the extra hypothesis. There are $\gg_\delta k^6(n/t_v)^2$ distinct ordered pairs with difference of absolute value at most $5e^{-d/3}$, and $\gg_\delta k^3(n/t_v)/\sqrt{L_*}$ distinct nonidentity quotients satisfying (15). For finite places (9) uses balls of radius $e^{-d/3}$, so the factor 5 is omitted there, even when $b=0$. At infinite places it is absorbed by (13). Each pair and quotient therefore supplies negative logarithm at least $d/4$ for its difference or its difference from 1, respectively.

The product formula bounds the weighted sum of negative logarithms of each such nonzero algebraic difference by $O(H)$, as in AD §4. Summing over (13) yields
$$
 \begin{aligned}
     \sum_v\alpha_v d_v(n/t_v)^2&\ll_\delta Hm^2/k^6,\\
     \sum_v\alpha_v d_v(n/t_v)&\ll_\delta Hm'\sqrt{L_*}/k^3 .
 \end{aligned}
$$
The square root is omitted when using $Q_+$. Also $\sum_v\alpha_v d_v t_v/n\ll_\delta HJ^2$ by the individual heights, since all $t_v$ targets have logarithm at least $d_v/2$. Hölder with weights $1/3,2/3$ for the first bound and this last one gives the middle term of the minimum in (12). Cauchy–Schwarz with the second gives the last term. The $E$ estimate AD (9) and the single-arc quotient estimate AD (10) apply unchanged after the level choice. Adding the contributions of $c_v$ and of places outside (13) proves (12).

### Consequences and limits

If $\mathcal U\subset Q^{-1}\mathbb Z[i]$ for an integer $Q\ge1$, put $H,B\le1+\log Q$. By AD §5 the surviving targets lie after one similarity in a Gaussian integer box of log side bounded by the right side of (12), up to fixed factors. In particular if $m=O(k^3 J)$ the middle term in the minimum costs only $O(J^2)$, giving log side $O_\delta((1+\log Q)(J^2+L_0))$ with dependence also on that implied constant. A fixed positive lower bound on the probability of landing in a prescribed rotation set $V$ in the uniform experiment gives the same result with $\mathcal U\subset V/V$ by AD §5. The full-pivot improvement need not hold for that selection.

The [finite diagnostic](check_chord_quotients.py) and [saved output](chord-quotients-results.txt) test the pivot identity, both sampling laws, close pairs at finite places, the two quotient sets and the exponent calculations. They do not establish asymptotic constants. These results do not predict which rotations occur, or force small denominators on arbitrary sets. The unrestricted sharp bound remains open.
