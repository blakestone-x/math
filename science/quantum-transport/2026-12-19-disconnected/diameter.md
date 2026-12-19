# A diameter bound for every forest

Use the [matched model](../2026-12-19-ring/forest.md) with one external mode per lead, reciprocal probabilities and arbitrary probe potentials, positive temperatures and finite mode counts $M_i$. The probe graph is a forest. Put $C_e=\min(M_i,M_j)$ on internal edge $e=ij$, $C=\sum C_e$ and let $D$ be the largest number of edges in a simple internal path, zero for an edgeless graph.

**Theorem.** Under the heat cap or at exact heat, the power shortfall obeys
$$
                   P_m-P=\Delta\gtrsim(1+CD)^{-1/2}.
$$
In particular, with at most $N$ one-mode probes arranged in disjoint pairs, $\Delta\gtrsim N^{-1/2}$. In any forest $C$ is at most the total probe mode count by charging each edge to a different child.

## A price constant at small slopes

Consider a sequence with $\Delta\to0$. Use the [contact test](../2026-12-19-thermal/thermal.md), Sections 1 and 2. Write $x=E-v$, $z_i=A_i+B_i x$ and $a_i=A_i/(1+B_i)$, $d_i=B_i/(1+B_i)$. Bounded Lipschitz coefficients of compact support in $(a,d)$ give affine tests $p_i(z)=u_i+w_i z$. Their integrated payment on external contacts is bounded below by a positive constant.

For some fixed $b>0$ we may require $p_i(z)=\chi(A_i)$ whenever $B_i\le b$. Choose a Lipschitz $\chi\ge0$ supported on a small interval about $2.425$, identically one near this point. For sufficiently narrow support and small $b$, every line with $B\le2b$ and $A$ in the support has value at the selected hot coordinate $x_*$ in $[2.41,2.44]$. It has no nonzero cold intersection on the contact rays by the small-slope argument in that paper. Its unique hot intersection is close to $x_*$ by $Z_H'>1/2$. The hot current there is strictly positive. Thus the constant test has the required sign, and pays uniformly on a common smaller hot interval at every slope $B\le2b$ by shrinking that interval and $b$ as needed. Use the constant test for $B\le b$ and a linear blend with the original test up to $2b$. The resulting coefficients are still Lipschitz and compactly supported since $A=a/(1-d)$ in this bounded slope region. Equations (3) and (4) of the contact test still hold.

By both probe balances this external payment equals the integrated internal payment, summing $(p_i(z_i)-p_j(z_j))T_{ij}(F(z_i)-F(z_j))$ over oriented edges counted once. Total internal entropy $R=\sum R_e$ is $O(\Delta)$ by the support identity.

## Edges with one or more larger slopes

For sufficiently large $r$ the total absolute payment on edges with $\max(B_i,B_j)>b$ is at most $rR+K C/r^2$. Here $K$ denotes constants independent of the forest. Where both slopes exceed $b/2$ the proof of equation (5) of the contact test applies edge by edge with $U=1+2/b$. Otherwise the slope gap exceeds $b/2$. Take one endpoint with nonzero test and split by $k\le z_i\le k+1$, $H=2+|k|$. Where the absolute test difference exceeds $r|z_i-z_j|$, bounded coefficients imply $|z_i-z_j|\le KH/r$ and the test difference is at most $KH$. The length is at most $KH/r$ by the slope gap. The occupation difference is at most $K e^{-|k|/2}H/r$ by the mean value theorem for large $r$. Integrating and summing proves the bound.

## Edges with two small slopes

The price difference is constant on each edge. Let $J_e,W_e$ be the integrated particle and $x$ moments and put $s=|B_i-B_j|$. As in the [forest proof](../2026-12-19-ring/forest.md), Section 1,
$$
 |\chi(A_i)-\chi(A_j)|\, |J_e|
 \le K\min\{R_e+s|W_e|,\ (C_e/s)^{1/3}R_e^{2/3}\}.
$$
Omit the second alternative when $s=0$. The first follows from the entropy identity and Lipschitz continuity. The second splits the flow by the size of its logit gap. Bounding the minimum of $s|W_e|$ and the second term by their weighted geometric mean with exponents $1/4,3/4$ gives
$$
 |\chi(A_i)-\chi(A_j)|\, |J_e|
      \le K\big(R_e+(C_e |W_e|)^{1/4}\sqrt{R_e}\big).
$$

Root each tree. By acyclicity $W_e$ is up to sign the sum of all the individual external $x$ demands below that edge. Each demand occurs at most $D$ times. The sum of their absolute values is bounded by equation (1) of the forest proof. Hence $\sum |W_e|\le KD$. Two applications of Cauchy–Schwarz give a bound of $K(R+(CD)^{1/4}\sqrt R)$ for the absolute value of the summed low-slope payment. This allows cancellation inside each edge before taking the absolute value.

Together the two estimates contradict the strictly positive external payment if $\sqrt{1+CD}\,\Delta\to0$. Indeed for any nonempty forest take $r$ a sufficiently large fixed multiple of $\sqrt{1+C}$, making $KC/r^2$ small and $rR$ vanishing. Edgeless forests have zero internal payment immediately. This proves the theorem.
