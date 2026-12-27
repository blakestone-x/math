# From a supply of pins to the first sieve

**Conditional argument.** This uses intermediate arguments of [Price v1](https://hexagonmath.org/pdf/2612.03581v1), with the changes in [path compression](../next/pathcompression.md), [grouped comparisons](../next/pathmarks.md) and [the first sieve](../direct-sieve.md). Numbers above 10 refer to that manuscript.

Let $P_0$ have $n_0$ points, $L_0=\log(2n_0)$, and let $D_x(P_0)$ count the positive distances from $x$ into $P_0$. Let $N_\star$ count distinct ordered triples of radii at a common center realized by four distinct points. Suppose
$$
 N_\star(P_0)\le C n_0^3 L_0^{-3/2},\qquad
 |P|\ge \delta n_0,\qquad
 P=\{x\in P_0:D_x(P_0)\ge c n_0 L_0^{-r}\},
 \quad \tfrac12\le r<\log 2.                 \tag{1}
$$
Here $c,\delta,C>0$ and $r$ are fixed. We prove that (1) supplies both inputs to [the continuation](after.md), namely (21.1) with generation and the retained family of §25. One could instead assume (2) and the star bound on the same positive-density set.

## 1. Projecting to hinges and reaching (21.1)

For each ordered hinge record in $P$, fix a single realization. At that center append a third arm in $P_0$ whose length differs from the two already used. This gives at least $c n_0 L_0^{-r}-2$ extensions. They are injective and different first pairs give disjoint records. There is no need to assume the pins see many radii *into* $P$. With $n=|P|$, $L=\log(2n)$ and $H$ the number of ordered hinge records on distinct points, we get
$$
 H(P)\ll n^2 L^{-g},\qquad g=3/2-r>3/2-\log 2.        \tag{2}
$$
Both (2) and the star upper bound persist under similarity and restriction to positive density with changed constants. Below we relabel sizes after each such step.

For any directed nonzero segment family of area $\alpha=|U|/n^2$ let $q=\sum_s m_s^2/n^3$ with $m_s$ its multiplicity at length $s$. Write $f=\sqrt L+L^{2/3}q^{1/3}$. For $\alpha n\ge L$, the [hinge inequality](../hinges.pdf) and (2) imply
$$
 \alpha^4\ll L^{r-3/2} q f.
$$
In fact $\alpha^2\ll L^{-r} f$. This is immediate if $f\ge L^r$. Otherwise $q\le L^{3r-2}$, whence
$$
 q/f\le L^{-2/3}q^{2/3}\le L^{2r-2}\le L^{3/2-3r},
$$
using $r<\log 2<7/10$. Apply the fourth-power inequality and take square roots. Multiplication yields
$$
             \alpha^6\ll L^{-3/2}q f^2.             \tag{3}
$$

This is exactly the numerical input in [path compression §1](../next/pathcompression.md). Use (3) for all families on the surrounding set there, with the trivial bound for $\alpha n<L$. In particular (A)–(D), including the reference probability estimate, apply. They imply the same pin and line caps and the same lower comparison budgets. In §§2–6 of that note the path hypothesis enters through these estimates, their stability on positive-density restrictions and the use of the surrounding set for small tests. Applying the stated conditional reductions therefore gives (21.1) for any sufficiently small fixed $\rho>0$ and generation at richness $\exp(L^{0.05})$. No three-edge path count has been inferred.

## 2. Retaining enough segments

Write $W=\log L$, $\Delta=\log 2-r$ and fix
$$
 0<a\le\min(10^{-16},\Delta/100),\quad
 R=L^a,\quad \eta=a/10^5,\quad 0<\rho<\eta/10^4.
$$
Use [the first sieve §§1–3](../direct-sieve.md). Generation in [the grouped comparison argument](../next/pathmarks.md) applies since $6a+\rho<0.05$. For large discriminant the marked family has $q\ll R^{0.09}$ by the reference estimate. By (3) its area is $o(1)$. This suffices for the removal argument in that case.

For small discriminant use the preliminary exclusions in both orientations, the symmetric deletion at radial cap $e^R$ and one least-conflicted reference at each length. Inside the marks consider only segments with $J_0\le \mu/2+W^{2/3}$ hits in the main range and at most $10\eta W$ in (25.6). This family is symmetric. Put $I=(1-\log 2)/2$. Use the two estimates of [the grouped comparison argument §2](../next/pathmarks.md) **before** substituting the path hypothesis. The uncolored energy and the grouped comparison norm divided by $n$ satisfy
$$
 q\ll R^{0.09},\quad
 D\ll R^{1/2}+R^{11/2}\exp((\log 2-1/2)\mu
                +10\eta W\log 2+o(W)).
$$
Here the second sieve in that proof is used for large products. The low-richness comparisons between different groups incur no label factor.

Use the stationary walk estimate (3) of that note with **two** edges. With $\alpha$ now the restricted marked area, we get $\alpha^4\ll L^{-g} qD$ when $\alpha n\ge L$. Thus by $\mu\le W+O(1)$,
$$
 \alpha^4\ll L^{-4I-\Delta+5.59a+10\eta\log 2+o(1)}.
$$
The identity here is $-g+\log 2-1/2=-4I-\Delta$. The small-area case is harmless. Consequently $\alpha\ll L^{-b}$ for $b=I+\Delta/8$.

In the Hölder step of [the first sieve §2](../direct-sieve.md) choose sufficiently small fixed $t>0$ depending on $\Delta$. The expected passing area of these marks is bounded by
$$
 O\left(L^{-bt/(1+t)}
        (e^{-(1-2^{-1-t})\mu}+O(L^{-100}))^{1/(1+t)}\right)
 =o(\omega),\qquad \omega\asymp e^{-\mu/2}.
$$
Indeed $(1+t)/2-1+2^{-1-t}$ is positive for small $t>0$, so we can use $\mu\le W+O(1)$ after dividing by $\omega$. The resulting exponent numerator vanishes at zero and has derivative $I-b<0$. The estimate for the tail $J_0>\mu/2+W^{2/3}$ and the deletion by (25.6) are unchanged. This leaves $\gg\omega n^2$ segments for a single choice with the same label and list bounds. Section 3 there applies with the reduced generation threshold checked above.

Use $\delta_0=10^{-13}$. Taking $a$ smaller than $\delta_0/1000$ only decreases $R^{20}$ relative to $L^{\delta_0/2}$. The bound $200W^2$ still fits $(\log(L^{\delta_0/2}))^3$ eventually. The box iteration has its own parameters. This supplies the input to [the count after retention](after.md).

At $r=\log 2$ the power saving over $I$ disappears in the estimate for the marks. Already a factor $L^{o(1)}$ there is too expensive for this Hölder step. The pin condition cannot be dropped by substituting a bound on the union of all lengths, since the third arm in §1 must start at the center of the specific witness. A separate [comparison example](obstruction.md) shows a limitation of deductions from path records alone.
