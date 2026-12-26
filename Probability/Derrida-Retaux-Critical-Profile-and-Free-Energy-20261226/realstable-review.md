# Independent check of the universal product and the real stable theorem

26 December 2026. I checked necessary.tex and realstable.tex against the compensation in orbit.tex, the profile proof and the converse inversion. I found no gap under the second orbit alternative and strict finite-time inequalities with the generating function radius. The universal product estimate uses the proof of the upper bound in necessary.tex, which needs no perturbation or criticality beyond those hypotheses. This is an analytic audit.

For $0<d<s$ the exact kernel for $W_i$ is
$$
 N^2 x\{w(dx/N)/d-w(sx/N)/s\}.
$$
The coefficient inside braces is positive, is asymptotic to $(s-d)(x/N)^2/6$ near zero and tends to $1/d-1/s$ at infinity. The two-frequency difference therefore measures the truncated third moment together with the first moment above the cutoff. The first moment below $\epsilon/h_i$ is at most $C(h_i+\epsilon)$, so a fixed positive amount remains above that level at late times. This proves the claimed lower bound for $(h_i+1/N)\sqrt{W_i}$. The individual compensations are bounded by a constant times $\sqrt{W_i}$ by Cauchy–Schwarz against the bounded tilted first moment.

The two-frequency subtraction cancels the term independent of frequency and bounds the recursion error for $W_i$ by $C(1+h_i\sqrt{W_i}+W_i/N)$. Dividing by the sum of square roots and using the preceding lower bound gives the square-root inequality in both directions. The finite early generations have positive $h_i$, uniformly positive $W_i$ for $N\ge1$, and bounded derivatives at the relevant arguments. For any fixed pair of frequencies it suffices to take $N\ge s$ in the expansion. The finitely many small cutoffs in the final estimates can be absorbed by increasing constants. Backward iteration uses summability of $h_i/\sqrt{\mathcal P_i}$ and $\mathcal P_i\ge1$. Forward iteration gives $W_N\le C\mathcal P_N Q_*(N)$, while the lower bound above and $h_N=O(1/N)$ give $W_N\gtrsim N^2$. The two product bounds and the tail assertion follow.

For the stable limit the normalization identity is exactly $D(d)/d^2-D(s)/s^2=A W/N^2$. After the square-root estimate is divided by $\sqrt{Q(N)}$, the accumulated error through $tN$ has limit superior $O(t)$. Both normalized roots are bounded, yielding the required entrance data after squaring. For the single-frequency estimate when $r<1$, the extra range $0<x<1$ in the real setting costs at most $C_s b(N)N^{-1}\int_{(0,1)}x^2 f_0(dx)=o(1)$, and the usual dyadic sum controls the rest. The uniform first-moment tail at scale $RN$ is $O(R^{-r/2})$ by Potter bounds, sufficient for first-moment convergence.

In the converse direction the limiting product $t^r$ fixes $H=r/t$. A nonzero difference between bounded compensations would grow at least as $t^r$ toward infinity. The product bound gives the required normalization $\sqrt{\mathcal P_N}/N\asymp 1/\sqrt{Q_*(N)}$ even without regular variation of the truncated moments. Thus the same entrance comparison determines the scaled two-frequency initial transform. The inversion in converse.tex is valid for real measures with possible limiting atom at zero. In particular $\mathcal P_N Q(tN)/N^2\to L_r t^{2-r}$ for every $t>0$ when $Q$ diverges, with $A$ throughout the formula for the constant.

## Independent derivation of the product bounds

The following argument bypasses division by $\sqrt{W_i}$ and the corresponding lower bound at intermediate times. It is enough to treat $Q_*(N)\to\infty$, since the finite case follows from the finite-moment theorem. Write $Y_j=W_j/\mathcal P_j$, $R_N=\sum_{j<N}1/\mathcal P_j$ and $Y^*=\max_{0\le j\le N}Y_j$. All $W_j$ here use the same cutoff $N$. The recursion error before taking roots gives
$$
 |Y_{j+1}-Y_j|
   \le C Y_j/N + C h_j\sqrt{Y_j}/\sqrt{\mathcal P_j}
                 + C/\mathcal P_j .
$$
Forward iteration yields
$$
 Y^*\le C\big(Q_*(N)+R_N+\sqrt{Y^*}\big)
     \le \tfrac12 Y^*+C'\big(Q_*(N)+R_N\big),
$$
by $\sum h_i/\sqrt{\mathcal P_i}<\infty$. At the terminal index $W_N\asymp N^2$ by $M_{1,N}\to1/A$ and the $O(1/N)$ bound on $h_N$. Thus
$$
 R_{N+1}\le(1+C/N^2)R_N + C Q_*(N)/N^2.
$$
This implies
$$
 R_N\le C\left(1+\sum_{j=1}^{N-1}Q_*(j)/j^2\right)=o(Q_*(N))
$$
by monotonicity, divergence of $Q_*$ and summability of $j^{-2}$. In particular $Y^*=O(Q_*(N))$. Iterating the lower inequality in the same recurrence now gives
$$
 Y_N\ge (1-C/N)^N Y_0 - C\sqrt{Y^*} - C R_N
      \gtrsim Q_*(N)
$$
for large $N$. Hence $Y_N\asymp Q_*(N)$, giving the same universal estimate. Summing the absolute increment bound through $j\le tN$ also recovers the $O(t)+o(1)$ entrance error after division by $Q_*(N)$.
