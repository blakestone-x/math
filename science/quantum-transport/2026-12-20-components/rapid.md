# Attaining fourth-order power accuracy with inverse-linear storage decay

## 1. A stability result for the full potential crossover

In the [probe-potential theorem](potential.md), take the steady attaining devices with $k\asymp N$ and $M\ge N^3$. Let $\nu_i^*=\mu_i^*-v_m$ and define
$$
                        A=1+\frac1k\sum_i(\nu_i^*)^2 .
$$
Then $A=O(1+(\log\log N)^2)$.

**Proposed theorem.** For the same storage divergence and density assumptions as in [the compact stability proof](rigid.md), there are constants $b,c>0$ independent of budgets such that
$$
         \mathcal B(0)\le b\quad\Longrightarrow\quad
         \mathcal B(t)\le \mathcal B(0)\exp[-ct/(kA)] .
$$
The order of this instantaneous divergence decay inequality is sharp on these devices. In particular at $K\ge2\log\log N+C_0$ for a sufficiently large fixed constant the design has $A=O(1)$. It then attains
$$
      P_m-P=O\left(\max\{N^{-4},(NM)^{-1/2}\}\right),
       \qquad Q=Q_*,\qquad
      \mathcal B(t)\le\mathcal B(0)\exp(-c't/N)
$$
on the stated sublevel. Thus even fourth-order power accuracy is compatible with this storage decay rate, using $M\ge N^7$ and $1<T_i^*<2$. There is no claim of global convergence or bounded rational complexity.

## 2. Contact and crossing data

Write $z_i^*=A_i+B_i x$ for reference lines and $p_i=a_i+b_i x$ for their changes. Put
$$
                 H_i^2=b_i^2+p_i(\nu_i^*)^2,\qquad
                 L=\log(2+k).
$$
Then $\sum_i H_i^2$ is comparable to $\mathcal B$ throughout a fixed small sublevel. Indeed $p_i(\nu_i^*)=(\nu_i^*-\nu_i)/T_i$, and $b_i=1/T_i-1/T_i^*$. The flat-density storage comparison depends on reference temperatures and differences in potentials, with constants independent of the levels of those potentials. The same bounds apply up to density factors. Shrink the sublevel to keep all temperatures in $[1/2,3]$ and all potential shifts below one.

The [construction](potential.md) has six groups of $k$ auxiliaries with signatures in fixed compact neighborhoods of their six centers. All pairs between distinct groups are linked. Each contact has links to all auxiliaries in either the first triple of groups or the second. Either triple, with arbitrary choice of one signature per group, is uniformly noncollinear. Every link has a slope gap bounded away from zero. All contact centers $t_i$ are $O(L)$, and
$$
                  |\nu_i^*|+|X_{ij}|\le C\log(2+L)
$$
on every incident internal edge, where $X_{ij}$ denotes the crossing. This also gives the asserted upper bound on $A$. The windows have $|x-X_{ij}|\asymp\rho$, where $k^{-4}\le\rho\le k^{-2}$. Their integrated transmissions $W_{ij}$ obey
$$
 \frac{c L^{-C}}{\rho k^2}\le W_{ij}
                         \le \frac{C L^C}{\rho k^2}.          \tag{1}
$$
Here and below constants in powers of $L$ are fixed and may change from line to line. Indeed the required centered energy moment has absolute value between $c L^{-C}\rho/k^2$ and $C\rho/k^2$. Both windows contribute with the same centered sign. Their centered integrands per unit transmission have magnitude between $cL^{-C}\rho^2$ and $C\rho^2$, by the gap and the logarithmic bounds on the logits. This proves (1).

Choose three disjoint small fixed intervals on a bounded positive hot contact ray, away from controls, curvature zeros and constrained tails. As before, the determinant with rows $(1,t_i,Z_H(t_i))$ is bounded away from zero on triples, one center from each interval. Use whole cells of ordinary size comparable to $1/k$, numbering order $k$ in each interval. Call their union of probe indices $H_*$. These probes have bounded reference potentials and meet all members of the first three auxiliary groups.

## 3. Quantitative control of perturbations

Write $r_{ij}=p_i(X_{ij})-p_j(X_{ij})$ and
$$
            E_0=\frac1k\sum_{i\in H_*}|p_i(t_i)|^2,\qquad
            E_1=\frac1{k^2}\sum_{ij\ {\rm linked}}|r_{ij}|^2.
$$
We claim the uniform bound
$$
                \frac1k\sum_i H_i^2\le C A E_0+C L^C E_1.       \tag{2}
$$
It matters that the loss on $E_0$ is at most $A$.

Choose one probe from each of the six auxiliary groups and from each of the three selected hot sets. Consider the map taking the coefficients on these nine vertices to all their linked crossing differences. Its kernel consists precisely of
$$
                         q_i(x)=a+b x+d z_i^*(x)               \tag{3}
$$
with common $a,b,d$. In fact each edge with zero crossing difference requires the coefficient difference parallel to the difference of reference coefficient vectors. On the first auxiliary triangle, the factors of proportionality must all be equal by the noncollinear triangle equation. After subtracting (3) the three vectors vanish. Every other selected vertex is adjacent to all three, whose incident differences to it cannot be parallel, so its vector vanishes too. Conversely (3) vanishes in every crossing difference.

This kernel has constant dimension three throughout a compact set containing the selected data, since the slope gaps and noncollinearity persist on the closure. The distance to it is therefore bounded by a uniform constant times
$$
                  D=\left(\sum_{\rm selected\ edges}r_{ij}^2\right)^{1/2},
$$
by continuity of singular values. Choose (3) by orthogonal projection on the selected vertices and use the resulting constants to define it at **all** probes. On selected vertices the two residual coefficients have norm at most $C D$. The three selected center values give
$$
                |a|+|b|+|d|\le C\left(D+
                         \sum_{\rm selected\ hot}|p_i(t_i)|\right)
$$
by the determinant condition and the center identities $z_i^*(t_i)=Z_H(t_i)$.

For any other vertex $i$, use all three selected auxiliaries of an adjacent noncollinear triple, choosing the opposite triple for any remaining auxiliary. There are two incident signature differences with determinant bounded below independently of $i$. Indeed the determinant of the auxiliary triangle is the signed sum of three such determinants. The corresponding crossing points are separated by a fixed positive amount, since dividing the determinant by the product of the two slope gaps gives their difference in absolute value. At each of those crossings
$$
         |(p_i-q_i)(X_{ij})|\le |r_{ij}|+C(1+|X_{ij}|)D.
$$
The two evaluations determine both coefficients. The separation and the logarithmic bounds on crossing energies and potentials thus imply
$$
       H_i(p_i-q_i)^2\le C L^C
              \left(D^2+\sum_{j\ {\rm in\ triple}}r_{ij}^2\right),
$$
where $H_i(p)^2$ denotes the sum of the squared slope and squared evaluation at $\nu_i^*$. The same estimate without the sum holds on the selected vertices. Meanwhile
$$
            H_i(q_i)^2=(b+d B_i)^2+(a+b\nu_i^*)^2
                 \le C(1+(\nu_i^*)^2)(a^2+b^2+d^2).
$$

Average over independent uniform selections. Each linked pair can occur in the selected subgraph with probability at most $C/k^2$, so $\mathbb E D^2\le C E_1$. Each selected hot value has expected square at most $C E_0$. For the additional triple terms each possible partner is chosen with probability $1/k$. Summing the squared estimates over vertices and dividing by $k$ now proves (2), since $A\le C L^C$.

## 4. Uniform sublevel and rate

On the storage sublevel use $D_{\rm tot}=-\dot{\mathcal B}$ as in Section 4 of [the compact proof](rigid.md). External dissipation is at least
$$
                    c E_0-C k^{-3}\sum_i H_i^2
$$
by the same central contact estimate since these reference potentials are bounded. On internal windows all reference and perturbed logits are bounded in absolute value by $C\log(2+L)$. Thus the derivative of $h(z,p)=F(z)-F(z+p)$ in $p$ is at least $cL^{-C}$, while $|\partial_z h|\le C|p|$. The reference logit gap is $O(\rho)$ and $|p_i(x)|\le CL^C H_i$ there. Hence the same Young inequality and move to the crossing as in the compact proof bound the dissipation integrand per unit transmission on link $ij$ below by
$$
                      c L^{-C} r_{ij}^2
                    - C L^C\rho^2(H_i^2+H_j^2).
$$
Using (1) and the $O(k)$ partners per probe yields
$$
 D_{\rm tot}\ge c E_0+c\frac{L^{-C}}{\rho}E_1
            -\frac{C}{k}(k^{-2}+L^C\rho)\sum_i H_i^2.
$$
Since $\rho\le k^{-2}$, any fixed power of $L$ is absorbed by $1/\rho$ for sufficiently large $k$. Applying (2) gives $D_{\rm tot}\ge c'\sum_i H_i^2/(kA)$. The storage comparison proves the claimed forward invariance and exponential decay on the fixed small sublevel.

For sharpness on these devices test $p_i(x)=\epsilon x$ simultaneously at every probe and send $\epsilon\to0$ at fixed mesh. The storage is comparable to $\epsilon^2 k A$ and internal dissipation vanishes. The coefficient of $\epsilon^2$ in the external dissipation is bounded by a constant independent of the mesh. Indeed on assigned intervals the reference logits are uniformly within one of the respective optimal logits, whose $g$ values times $x^2$ are integrable. The one-mode leads give the bound. This tests only instantaneous storage decay.

Finally for $K\ge2\log\log N+C_0$, choose $C_0$ so the entire original mesh lies within the tangent range, using (3) of the potential proof and the $O(\log k)$ cutoff. There is no additional tail refinement. The number of contact centers with $j\le|t_i|\le j+1$ is then at most $C(1+k e^{-\kappa j/50})$ by the original mesh coordinate. Their potentials are $O(\log(2+j))$. Summing their squared bounds for $0\le j\le O(\log k)$ gives $O(k)$. The auxiliaries also contribute only $O(k)$, proving $A=O(1)$ and the final assertion.

This is an AI-assisted mathematical derivation for independent review.
