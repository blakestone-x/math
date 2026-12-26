# Frequencies of the 25 ordinary profiles

26 December 2026. The frequency estimate holds both with and without ties between profiles. Strict here means that every minimizing graph has the indicated profile. No uniqueness of graph or leaf count is needed. The proof uses the uniform within-count bound, the bounded leaf window and the 29 certified simple switches.

Let $s(n)=\log_4(n/1350)$, so $s(n)=\log_2(\sqrt{3n/2}/45)$. For a fixed ordinary profile let $f(s)$ indicate strict optimality at $x=45\cdot2^{\{s\}}$ in the unit envelope. On the phase circle the gap between the two cheapest plans is bounded below by a constant times distance to the switch set. This follows from simple crossings, the arithmetic mean identity at the triple, and compactness elsewhere. For any minimizing leaf count $L$, comparison with the best unit plan at that same count allows only an $O(1/L)$ gap. The window gives $\log_2(L/45)=s(n)+O(1/L)$. Thus in $1350\cdot4^h\le n<1350\cdot4^{h+1}$ only $O(2^h)$ integers can disagree with the nominal indicator. Summing costs $O(\sqrt R)$ in the count and $O(1)$ with harmonic weights.

Replacing the nominal sum by an integral costs $O(1)$ per period, or a summable $O(4^{-h})$ with harmonic weights, by splitting at interval endpoints. Consequently
$$
 N_p(R)=R B_p(s(R))+O(\sqrt R),\qquad
 B_p(v)=\int_0^1 f(v+\log_4 u)\,du.
$$
Write $(\alpha_i,\beta_i)$ for the winning intervals in $[45,90]$ split at the seam. Then the logarithmic density is
$$
 d_p=\sum_i\log_2(\beta_i/\alpha_i).
$$

**A closed formula for the oscillating proportion.** Put $D=\sum_i(\beta_i^2-\alpha_i^2)$ and $x=45\cdot2^{\{v\}}$. Summing complete earlier periods contributes $D\sum_{j\ge1}4^{-j}=D/3$ to the numerator below. The current partial period gives the rest.
$$
 B_p(v)=\frac{D/3+\sum_i\max(0,\min(x,\beta_i)^2-\alpha_i^2)}{x^2}.
$$
The seam values agree. This continuous periodic function lies strictly between zero and one and has derivative $(\ln4)(f-B_p)$ within each open interval of constancy of $f$. Hence it increases on winning intervals and decreases on the others. Every phase is approached by integer orders, for instance by rounding $1350\cdot4^{h+v}$. The subsequential proportions fill the entire interval from the minimum to the maximum of $B_p$. These two distinct bounds are algebraic and attained at winning interval endpoints.

For example, $(4^7,10)$ wins across the seam, from $\sqrt{390720/49}$ to $2\sqrt{14400/7}$ in an unwrapped period. The ratio of the squared endpoints is $420/407$. Its logarithmic density is $\tfrac12\log_2(420/407)$ and its limiting proportions span $[13/1221,13/315]$.

**All 25 logarithmic densities are transcendental.** The check below gives $0<d_p<1/2$. The number $z=2^{d_p}=\prod_i(\beta_i/\alpha_i)$ belongs to a compositum of real quadratic fields, so all its conjugates are real. If $d_p$ were rational, some positive integer power of $z$ would be rational. Its conjugates would then all equal $z$ or $-z$, forcing $z^2$ to be rational. A rational power of two is rational only for integral exponent, by the valuation at two. This contradicts $0<2d_p<1$. Finally the Gelfond–Schneider theorem excludes algebraic irrational $d_p$, since $2^{d_p}$ is algebraic.

**Replication.** Run `python3 density.py` beside `independent_envelope.py`. The transcript `density.txt` gives the 29 primitive polynomials in $x$ with dyadic isolating intervals, the log densities enclosed to width $10^{-20}$, and lower and upper natural densities enclosed to width $10^{-16}$. The program recomputes the envelope, bisects the switch brackets 88 times, and bounds each endpoint logarithm using the rational series in the independent check. Intermediate log bounds round outwards to multiples of $10^{-26}$. For natural densities it applies the formula above at each endpoint by rational interval arithmetic. The exceptional profile contributes zero density by the same switch-neighborhood bound.
