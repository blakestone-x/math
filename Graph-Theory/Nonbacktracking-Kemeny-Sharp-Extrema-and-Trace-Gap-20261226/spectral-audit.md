# Independent audit of the spectral application

26 December 2026. I checked both gap conventions under the hypotheses of the electrical reduction. The estimates below use counting norms on arcs. Uniform stationary normalization makes no difference to the operator norms. All constants are uniform in the forgetting probabilities. The extremal conclusion uses the common parameter and the resistance theorem as an input.

## Nonreal eigenvalues

Write $R$ for arc reversal, $Q$ for the selfadjoint matrix acting by $1$ on star constants and $-q_i$ on the centered part at vertex $i$, and $P=RQ$. The order matters, since the transition out of $ij$ uses the star at $j$. The equation $Ph=\lambda h$ gives $Qh=\lambda Rh$. Both quadratic pairings on the right and left before multiplying by $\lambda$ are real. Thus a nonreal eigenvalue forces $\langle h,Rh\rangle=0$ and $\|h-Rh\|^2=2\|h\|^2$.

Set $D=\operatorname{Re}\langle h,(I-P)h\rangle$. Two useful identities are
$$2D=\|(I-P)h\|^2+\|h\|^2-\|Qh\|^2
=\sum_{a,b}P_{ab}|h_a-h_b|^2.$$
On a branching star $q_i\le1/2$, so $(1+q_i)^2\le3(1-q_i^2)$. Write $h-Rh=(h-Qh)+R(Ph-h)$. Summing squared differences only over branching tails costs at most $12D$ by the first identity.

Orient each corridor from one branching end, allowing a return to that same vertex. Write $e_j$ for forward minus reverse arc values on its $j$th edge. At an interior vertex each forward continuation and each reverse continuation has probability at least $1/2$. By the second identity and the squared triangle inequality, the sum of $|e_{j+1}-e_j|^2$ over all interior vertices costs at most $8D$. The sum of $|e_1|^2$ over corridors costs at most $12D$. Each corridor has at most $n$ edges. Cauchy–Schwarz applied to $e_j=e_1+\sum_{k<j}(e_{k+1}-e_k)$ gives
$$\|h-Rh\|^2=2\sum |e_j|^2\le40 n^2D.$$
Thus any nonreal eigenvalue satisfies $(1-\operatorname{Re}\lambda)^{-1}\le20n^2$. This bounds the real-part gap. It gives no corresponding absolute-value gap for a periodic chain.

## Singular gap and eigenvalue isolation

On the centered arc space let $Z=(I-P)^{-1}$, extended by zero on constants. Split orthogonally into centered tail lifts and zero outgoing sums. For centered $Jb$, the electrical formula gives the compression $Z_{11}$ as the centered weighted inverse plus the compressed local multiplication by $\alpha$. Reciprocity gives selfadjointness and positivity. Its trace is $K_{\rm tr}$.

For the current $f$ driven by $Jb$, the first edge on every corridor has resistance at least $1/6$. Across each degree-two interior vertex the oriented current changes by $2b_i$. Telescoping and Cauchy–Schwarz give
$$\|f\|^2\le 12n\mathcal E_r(Db)+4n^2\sum_{i:d_i=2}|b_i|^2
\le O(n^4)\|Jb\|^2,$$
using $\mathcal E_r(Db)\le K_{\rm tr}\|Jb\|^2$. Complex currents use squared moduli throughout. The fluctuation formula bounds $\|Z_{21}\|$ by $O(n^2)$. For $g$ with zero outgoing sums, let $H'$ and $f'$ be its potential and current. Then $f'$ is a circulation. Summation by parts gives
$$\langle Jb,Zg\rangle=\sum_{ij\in E}\overline{f_{ij}}(H'_i-H'_j)=\langle f,B\alpha g\rangle,$$
since $rf$ is a gradient orthogonal to $f'$. This proves the other off-diagonal estimate without assuming normality. For any circulation each corridor carries constant absolute current and has resistance at least $1/3$, so $\|f'\|^2\le3n\sum r_e|f'_e|^2$. The cycle inverse therefore has norm at most $3n$, by its Gram representation, giving $\|Z_{22}\|=O(n)$. Hence $\|Z-\operatorname{diag}(Z_{11},0)\|=O(n^2)$.

Both row and column sums of $I-P$ vanish. Irreducibility makes its centered restriction invertible. Thus the reciprocal least positive singular value is $\|Z\|$, bounded above by $K_{\rm tr}+O(n^2)$. Each real eigenvalue $\lambda\ne1$ likewise satisfies $(1-\lambda)^{-1}\le\|Z\|$.

For the matching example use the centered tail forcing $1/M_1$ and $-1/M_2$ on the two cliques, zero elsewhere, where $M_i=n^2/9+O(n)$ are their full degree masses. The squared norm is $1/M_1+1/M_2$. A unit transfer crosses the connector and costs at least $C(x)n/3-O(1)$. Thus the top eigenvalue of $Z_{11}$ is at least $C(x)n^3/54-O(n^2)$. Positivity and the trace upper bound leave total residual spectrum $O(n^2)$. This eigenvalue is simple and uniformly isolated since $C(x)\ge2/11$.

To justify a nearby eigenvalue of the nonnormal $Z$, use a circle about the top eigenvalue of radius twice an upper bound $c n^2$ on the perturbation norm, with $c>0$. The unperturbed resolvent has norm at most $1/(2c n^2)$ on this circle for large $n$. The Neumann series works along the whole straight-line homotopy, so the algebraic count inside remains one. Conjugation symmetry forces this sole eigenvalue $\mu$ to be real and positive. Then $1-1/\mu$ is a real eigenvalue of $P$. This supplies the lower bound for both conventions. No diagonalizability assumption is needed.
