# Area invariant and transverse derivative in Lean

The [module](Area.lean) verifies three parts of [the argument](../charts.tex).

* `normalized_area` proves the normalized determinant is constant at every finite time for any pair of solutions of the tangent recurrences. In the application $h$ is the orbit height, $w_n=\omega(s_{n+1})$ and $q_n=h_n\omega'(s_{n+1})$. A nonzero multiplier is assumed. Lean division is total, and the application has $h_n>0$.
* `transverse_limit` assumes these recurrences, initial activation tangent $(0,y_0)$ with $y_0\ne0$ and $h_0=p y_0$, bounded $y_n$ and $x_n/(n+1)$, and the two limits $b_n-s_n/h_n\to0$, $(n+1)(a_n+t_n/h_n)\to0$. Here $(s_n,t_n)$ is the time tangent, $(x_n,y_n)$ the activation tangent, $(a_n,b_n)$ the gradient of the approximate invariant and $p=p_c$. It proves $a_nx_n+b_ny_n\to s_0/p$ where $s_0$ in this formula denotes the first component of the initial time tangent. These bounds and limits are supplied by the paper.
* `two_kicks` gives explicit solutions to the two-coordinate linear system of [the incoming response](../incoming.tex) for arbitrary nonzero column scales. The two column directions are $(1,-1)$ and $(1+r,-r)$ for any real $r$.

This is partial verification. No Lean statement here asserts existence of the charts, the bounds used in the limit, the passage theorem, moment matching, the spectral control or the reconstruction theorem.

Use Lean 4.37.1 and Mathlib commit `58f6e1abecd1dd1ec62c854c5c1d0aa266502bcf`. From this directory run

~~~sh
git clone --depth 1 -b v4.37.1 https://github.com/leanprover-community/mathlib4.git /tmp/dr-area
(cd /tmp/dr-area && lake exe cache get Mathlib/Analysis/Normed/Ring/Lemmas.lean Mathlib/Analysis/Calculus/Deriv/MeanValue.lean Mathlib/Tactic/Ring.lean Mathlib/Tactic/FieldSimp.lean Mathlib/Tactic/Positivity.lean)
bash check.sh /tmp/dr-area | diff -u receipt.txt -
~~~

[The script](check.sh) checks the revision, builds with warnings treated as errors, scans for unfinished proofs and checks the axiom reports. [The recorded run](receipt.txt) uses only propositional extensionality, classical choice and quotient soundness.
