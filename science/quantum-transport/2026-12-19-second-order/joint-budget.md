---
title: "Joint power and pole asymptotics with moving probe states"
date: "19 December 2026"
geometry: margin=0.9in
fontsize: 11pt
---

**Proposed consequence.** In *The first power loss below the
three-channel limit*, the sharp second-order expansion

$$
 P_{\max}(\delta)/(K_*\delta^2)
 =3-\mathcal C\sqrt\delta+o(\sqrt\delta)
$$

continues to hold with symmetric rational scattering matrices analytic
and contractive in the upper half-plane if one allows a determinant
pole budget of

$$
 \left(\frac{3}{4\pi^2}+o(1)\right)\log^2(1/\delta).
$$

A budget of at least
$(11/(32\pi^2)-o(1))\log^2(1/\delta)$ is necessary even for
$3-O(\sqrt\delta)$, by the proof of *Counting resonances at three
almost optimal energy windows* with $\varepsilon=\sqrt\delta$.
This concerns the **joint** small-deficit limit, with state and pole
budget both varying. The constants in the pole bounds do not match.
The construction is a rational synthesis in the scattering model.
It gives no restriction on very small linewidths or on tuning errors.

# Filters for adjacent windows

Use the exact-balance construction in *The first power loss* with
arbitrary fixed $d>1$, $f>0$, $r$ in its admissible set and
$\kappa>B/g_0$. Keep the same four adjustable parameters on a small
fixed closed ball. Use the dimensionless energy $z$ and width scale
$\eta\asymp\delta$ of that paper. Thus each of three main intervals
$J_l$ has length comparable to $\eta$ and lies within $C\eta$ of
zero. The gaps between them are at least $c_1\eta$ for fixed
$c_1>0$. Each of the three return intervals has length comparable
to $\sqrt\eta$ and one endpoint at its own crossing $Z_l$. Their
crossings stay bounded and at positive distances from one another
and from zero. All statements below are uniform in the adjustable
parameters.

For each interval take $x_l$ to be the increasing affine coordinate
mapping it onto $[-1,1]$. Use the polynomial pair $P_L,Q_L$ and
profile $W_L=Q_L^2/(P_L^2+Q_L^2)$ from the tapered construction
in *How many resonances does an efficient switch need?* The degree of $P_L$
is $n(L)\sim L^2/(2\pi^2)$. Put

$$
 A=\log(1/\delta),\qquad L=A/2+5\log A,\qquad
 L_{\rm ret}=\sqrt A .
$$

Use $L$ on the main intervals and $L_{\rm ret}$ on the returns.
Abbreviate $D_L=L^3 e^{-L}$, so $\sqrt L D_L=o(\sqrt\eta)$.

Here are the scalar bounds needed later, with
$\Delta_L(x)=|W_L(x)-\mathbf1_{[-1,1]}(x)|$.

1. The three **signed** moment errors of orders zero, one and two
   are $O(D_L)$. Moreover
   $\int|x^2-1|\Delta_L\,dx=O(D_L)$.
   Indeed, by the moment estimate of the tapered construction the
   second moment excess is $O(D_L)$. Inversion shows that the
   mass excess is nonnegative and bounded by the second moment
   excess, and the first moment is zero. Subtract the mass excess
   from the second moment excess to get the weighted absolute error.
2. $\int\sqrt{\Delta_L}\,dx=O(\sqrt{L D_L})$.
   Remove neighborhoods of radius $e^{-L}$ about both endpoints
   and use Cauchy-Schwarz with the previous weight. The integral
   of $1/|x^2-1|$ on the remaining set is $O(L)$.
3. For each fixed $a>1$, uniformly on $|x|\ge a$,
   $W_L(x)\le C_a D_L x^{-4}$. This follows from the tapered
   product bound with $e^{-t}=(x^2-1)/(x^2+1)$, since $t$ stays
   bounded. Also $W_L(x)\le x^{-4}$ on $|x|>1$ for every $L$.
   In particular the scaled return profiles converge to the
   indicator in the integral weighted by $1+x^2$ as
   $L_{\rm ret}\to\infty$, by the second bound on compact sets
   and the uniform tail estimate.

# Reciprocal synthesis and degree

On the four terminal modes use the real orthogonal projection
$R_l=(e_i-e_j)(e_i-e_j)^{\mathsf T}/2$ for each edge $l=ij$. Form

$$
 K(z)=\sum_l \frac{Q_{L_l}(x_l)}{P_{L_l}(x_l)}R_l,\qquad
 S_{\rm raw}(z)=2(I+iK(z))^{-1}-I .
$$

The raw matrix is symmetric and unitary for real $z$ away from
finitely many points. Real singularities are removable by boundedness.
It may have poles **above** the axis. With one edge alone its power on
that edge is $W_{L_l}(x_l)$, by restriction to the sum and difference
modes. On the real axis changing $K$ by a real symmetric perturbation
$B$ changes the scattering amplitude matrix by at most $2\|B\|$ in
operator norm. This follows from the difference of inverses since
$\|(I+iK)^{-1}\|\le1$.

Here is a phase correction preserving every power. Set
$N=3n(L)+3n(L_{\rm ret})$ and form

$$
 D(z)=\left(\prod_l P_{L_l}(x_l)\right)\det(I+iK(z)).
$$

It is a polynomial of degree at most $N$, and a common denominator
for all entries of $S_{\rm raw}$. Indeed a determinant or any minor
of $I+iK$ is separately affine in each scalar edge coefficient by
rank one. Write $D^\sharp(z)=\overline{D(\bar z)}$.
Then $\det S_{\rm raw}=D^\sharp/D$. Replacing $K$ by $-K$
conjugates every real-axis amplitude and replaces $D$ by $D^\sharp$.
Choose the sign with no more upper than lower roots, counted with
multiplicity. Denote the corresponding monic factors by $D_+,D_-$
with degrees $n_+,n_-$. Multiply $S_{\rm raw}$ by the scalar
$D_+/D_+^\sharp$. This cancels all upper poles, preserves symmetry
and real-axis powers, and yields a rational matrix analytic and
contractive above the axis. Contractivity follows by the maximum
principle on scalar matrix elements, using boundedness at infinity.

Up to a constant phase the new determinant is

$$
 (D_+/D_+^\sharp)^3\,D_-^\sharp/D_- .
$$

Thus its pole count is at most $3n_++n_-\le 2N$, which equals
$(3/(4\pi^2)+o(1))A^2$ as a budget. The sign and scalar correction
need no continuity in the adjustable parameters because they leave
the powers unchanged.

# Moment errors from combining the filters

Write $T_l$ for the assembled power and $W_l$ for the isolated
power in the coordinate $z$. Denote the intended interval indicator
by $I_l$. One useful estimate applies wherever all the other
reactances have combined norm at most $e$. Then on the active edge

$$
 |T_l-W_l|\le C\big(e^2+e\sqrt{|W_l-I_l|}\big), \tag{1}
$$

and every other off-diagonal probability is $O(e^2)$. If $I_l=0$,
compare the active amplitudes directly. If $I_l=1$, compare the
Euclidean norms of the rest of the active row, whose squares are
$1-T_l$ and $1-W_l$. The difference in either comparison is at
most $2e$. This proves (1) without assuming a simple pole structure.

We compare with the six target intervals. The required errors are
$o(\eta^{5/2})$ in external charge, $o(\eta^2)$ in return charge and
all first moments, and $o(\eta^{7/2})$ in entropy.

## Main region

Take a fixed large $M$ so that $|z|\le M\eta$ contains all main
intervals with buffers of width $\gamma\eta$ for some fixed
$\gamma>0$. Choose $\gamma$ small enough that the enlarged intervals
are disjoint. On such a buffered interval the inactive reactances
have norm $O(\sqrt{D_L}+\eta)$ by the scalar tail bounds. In fact
the other main filters are outside their intervals by a fixed
multiple of their widths, and all return coordinates are at least
a constant times $\eta^{-1/2}$ in absolute value. On the part of
the region outside all buffered intervals, every reactance is
small by the same estimate.

On a buffered interval, (1) and the bound on the integral of
$\sqrt{\Delta_L}$ show that the integrated difference from its
isolated power is $O(\eta\sqrt L D_L)$, using
$\eta=O(\sqrt{D_L})$. All unwanted probabilities are $O(D_L)$
throughout that interval. In the remaining region outside the
buffers all off-diagonal probabilities are $O(D_L)$.

For the isolated active edge replace its power by the indicator.
In $x_l$ coordinates its first three signed errors restricted to the
buffered interval are still $O(D_L)$ by the scalar tail bound.
The occupation difference on the interval is affine to order
$O(\eta^2)$, with affine coefficients $O(\eta)$ in $x_l$. Multiplying
by the logit gap for entropy gives a quadratic to order $O(\eta^3)$
with coefficients $O(\eta^2)$. All group and external differences
are $O(\eta)$ in this region. Thus the total charge error there is

$$
 O(\eta^2\sqrt L D_L+\eta^3)=o(\eta^{5/2}).
$$

The first moment and entropy errors are
$O(\eta^3\sqrt L D_L+\eta^4)=o(\eta^{7/2})$ by the same argument.
Signed cancellation is used only for the isolated active profile.

## Outside the main region

For $|z|>M\eta$ all main reactances are $O(\sqrt{D_L}\eta^2/z^2)$
by choosing $M$ sufficiently large. Removing them disconnects the
cold lead. The power on each external edge is therefore bounded by
$C D_L\eta^4/|z|^4$ everywhere in this region. The external
occupation difference and logit gap are both bounded by $C|z|$.
Integration yields errors $O(\eta^2 D_L)$ in charge and
$O(\eta^3 D_L)$ in first moment and entropy.

Take disjoint fixed neighborhoods around the reference return
crossings, away from zero, containing the moving crossings in their
interiors with fixed margins. Outside these and the main region all
return reactances are $O(\eta)$, so internal probabilities are

$$
 O(\eta^2+D_L\eta^4/|z|^4).
$$

Internal logit differences are bounded by $C\eta(1+|z|)$, and the
occupation differences by $C\eta(1+|z|)e^{-\gamma_1 |z|}$ for
some fixed $\gamma_1>0$. Integration gives errors
$O(\eta^3+D_L\eta^2)$ in charge and first moment, and
$O(\eta^4+D_L\eta^3)$ in entropy.

## Return regions

Near a return crossing $Z_l$, all inactive reactances are $O(\eta)$.
The other internal probabilities are $O(\eta^2)$, giving errors
$O(\eta^3)$ in charge and first moment and $O(\eta^4)$ in entropy.
For the active return, put $s=|z-Z_l|$. Its occupation difference
and logit gap are $O(\eta s)$. The uniform scalar tail bound and the
return width give

$$
 \sqrt{|W_l-I_l|}\le C\min(1,\eta/s^2).
$$

Indeed for $s$ larger than a fixed multiple of $\sqrt\eta$ the
scaled coordinate is outside the interval and at least a constant
times $s/\sqrt\eta$ in absolute value. Using (1) with $e=O(\eta)$,
integration gives errors $O(\eta^3\log(1/\eta))$ in charge and first
moment and $O(\eta^4)$ in entropy when comparing assembled and isolated
powers.

Finally replace the isolated return by its indicator. After rescaling
by its width, convergence of the profile in the integral weighted by
$1+x^2$ gives errors $o(\eta^2)$ in charge and first moment, and
$o(\eta^{7/2})$ in entropy. No quantitative rate for the return
profile is needed.

# Transfer to the exact balances

The external charge errors are $o(\eta^{5/2})$. All balance errors
are $o(\eta^2)$, and the total entropy error is $o(\eta^{7/2})$.
The probability integrals depend continuously on the four adjustable
parameters at every fixed small $\eta$. Indeed the raw formula is
pointwise continuous away from finitely many real zeros of the six
denominators at the limiting parameter, and the occupation differences
on a compact parameter ball have uniform exponential tails.

The same uniform convergence and fixed point argument as in
*The first power loss* therefore produces exact balanced solutions.
The expansions for $J$ and $S$ there are unchanged through their
respective correction terms, so the fixed slack in $\kappa$ ensures
feasibility. The budget $2N$ is independent of the fixed $d,f,r$
and $\kappa$. Taking the same successive limits and infimum proves
the assertion. No density assumption on the space of rational
scattering matrices was used.
