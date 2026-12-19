# Balancing the two proper delays on the transmitted arc

This argument completes (3) of [the one-location constant theorem](constant.md). The realization of a scalar transmission probability has considerable phase freedom. For an almost perfectly transmitting arc, the choices of roots in spectral factorization suffice to make the two angular delays asymptotically equal throughout its interior.

## 1. A local phase lemma

Let $P_M$ be real trigonometric polynomials of degree at most $M$ with $0\le P_M\le1$. Suppose that on every compact subarc of an open arc $J$,
$$
                           1-P_M=O(M^{-3}).
$$
We claim there are polynomial factors $|A|^2=P_M$, $|C|^2=1-P_M$ of degree at most $M$ for which the block
$$
 T=\begin{pmatrix}A&-C^\sharp\\ C&A^\sharp\end{pmatrix},
 \qquad A^\sharp(z)=z^M\overline{A(1/\bar z)}
$$
satisfies on every such compact subarc
$$
                    -i T^\dagger \partial_\theta T
                          = (M/2) I + o(M)                          \tag{1}
$$
uniformly, with $z=e^{i\theta}$. The same factors serve all these subarcs at once.

The polynomial $z^M P_M(z)$, interpreting $P_M$ as a Laurent polynomial, has zeros in reciprocal conjugate pairs $\alpha,1/\bar\alpha$. Zeros on the circle occur with even multiplicity. Missing degrees correspond to zero and infinity pairs, equivalently powers of $z$ allowed in $A$. For large $M$ the probability does not vanish identically. Choose one root from each of the $M$ pairs and adjust the constant modulus to get a factor $A$. Indeed $|z-\alpha|=|\alpha||z-1/\bar\alpha|$ on the circle for nonzero $\alpha$, so root switches preserve the factorization up to normalization.

For $|\alpha|=r<1$, write $\alpha=re^{i\phi}$ and
$$
 K_r(\theta-\phi)=\frac{1-r^2}{|e^{i\theta}-re^{i\phi}|^2}.
$$
Logarithmic differentiation gives the phase derivative of $e^{i\theta}-\alpha$ as $(1+K_r)/2$. For the exterior choice the derivative is $(1-K_r)/2$. This includes $r=0$ by choosing the factors $z$ or one. At circle roots the phase derivative is $1/2$ away from the root. Hence wherever $P_M>0$,
$$
              \partial_\theta\arg A=M/2+\tfrac12\sum_j \varepsilon_j K_{r_j}(\theta-\phi_j)
$$
with independent signs on all noncircle pairs. On any fixed compact subarc of $J$, $\sum_j K_{r_j}\le C M$. To see this take all positive signs temporarily. The trigonometric Bernstein inequality gives $|\partial_\theta A|\le M$ and $|A|$ is bounded below there.

## 2. One simultaneous choice of signs

Let $h_j=1-r_j$ and $h_0=(\log M)/M$. For any compact subarc $I$ of $J$, the angles of the roots with $h_j<h_0$ must stay at a fixed positive angular distance from $I$ for large enough $M$. Indeed, on a slightly larger compact subarc the boundary values of the analytic polynomial $Q(z)=z^M(1-P_M(z))$ have modulus at most $C M^{-3}$, and globally at most one. A root of $P_M$ at $\alpha_j$ approaching $I$ has harmonic measure of this larger subarc tending to one by the Poisson formula. Applying the subharmonic bound to $\log|Q|$ gives $|Q(\alpha_j)|\le M^{-2}$ eventually. This contradicts $|Q(\alpha_j)|=r_j^M\ge (1-h_0)^M\sim1/M$. If $Q$ vanishes identically there are no such nonzero roots. Thus on $I$ the total kernel contribution of $h_j<h_0$ is $O_I(M h_0)=o(M)$ with any signs.

For the remaining roots let $\rho=(\log M)^{-1/2}$ and bin widths into
$$
                     [h_0(1+\rho)^l,h_0(1+\rho)^{l+1}),
                     \qquad l=0,1,\ldots .
$$
Within each occupied bin assign alternating signs in angular order on $[0,2\pi)$, breaking ties arbitrarily. To bound the sum first replace each width by the bin's lower endpoint $h$. The relative change of its kernel is $O(\rho)$ uniformly, as follows by differentiating $\log K_{1-h}$ in $h$ and using $|e^{i\theta}-(1-h)e^{i\phi}|\ge h$. This costs $O(\rho M)$ over all bins on $I$ by the positive sum bound.

At a fixed width the alternating sum is bounded by $C/h$, since the circular kernel has supremum $O(1/h)$ and total variation at most twice that. Pair consecutive sample points and bound their differences by the variation over those disjoint intervals. Any leftover point costs one supremum. Summing over bins gives
$$
                   O(1/(\rho h_0))=o(M).
$$
Thus the chosen factor has $\partial_\theta\arg A=M/2+o(M)$ uniformly on $I$. Its reverse has the complementary phase derivative and the same estimate.

## 3. The matrix and the physical delay

Take any factor $C$ of the complementary probability. On a slightly larger compact subarc, $|C|=O(M^{-3/2})$ and globally $|\partial_\theta^2 C|\le M^2$ by Bernstein. A difference quotient on scale $M^{-3/2}$ gives $|\partial_\theta C|=O(M^{1/2})$ on $I$. The same holds for $C^\sharp$. Also $\partial_\theta |A|=o(M)$ by differentiating $|A|^2+|C|^2=1$. It follows entrywise that
$$
                    \partial_\theta T=i(M/2)T+o(M).
$$
This proves (1).

Apply the lemma to Section 6 of [the constant theorem](constant.md). Its angular probability of degree $M=n+2\lceil n^{1/3}\rceil$ obeys the hypothesis on the transmitted arc $-1<x<1$ for the pole $-i$. In the physical coordinate the angular derivative is $\omega=2/(1+x^2)$. Thus on $|x|\le1-\eta$ for each fixed $\eta>0$ sufficiently small, both proper delays are at most $M+o_\eta(M)$. On the complement use positivity and the trace bound $2M/(1+(1-\eta)^2)$. First letting $M\to\infty$ and then $\eta\to0$ gives peak delay at most $(1+o(1))M$. At $x=0$ half the trace gives the matching lower bound $M$. The transposed block has the same eigenvalues, and the final change to normalized variance multiplies the delays by $1+O(n^{-2})$.

Thus the sequence attaining (2) there has peak delay asymptotic to $n$. For an arbitrary large delay budget $D$ take an even $n$ just below $(1-\eta)D$ for fixed $\eta>0$ and then send $\eta$ to zero. Since $1-R\sim\pi^2/n^2$, this proves the upper bound in (3).

The balancing argument controls the interior of the transmission arc at angular delay $M/2+o(M)$. Near its endpoints the proof uses only the trace, so it gives no sharp lower or upper profile for the individual delays in the transition itself.
