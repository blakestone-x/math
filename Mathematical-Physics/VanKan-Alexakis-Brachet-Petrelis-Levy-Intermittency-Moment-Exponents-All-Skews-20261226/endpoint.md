# Exact power-order lower bound at the positive-skew endpoint

**Review status:** Independent internal mathematical audits passed. Original frozen source SHA256 `0cbe5969b053a886899577cf6b6c5162181a4b6abbf73c2ea07f5c85a3d12ed2`. No external peer review or settled priority. 

Independent reviewer (probability lane) suggested this sharpening of §4 in frozen main manuscript Van Kan–Alexakis–Brachet/Pétrélis, 18664 bytes. Reconstructed and checked by main author; separate independent internal mathematical audit passed for this written addendum. No new named problem count. It replaces the endpoint logarithmic lower loss by a uniform positive constant, yielding
\[
\mathbb E X_\mu^p=\Theta(\mu^{\alpha\rho/(\alpha-1)})\quad(0<p<d,\ -1\le\beta\le1),
\]
and as already proved, for all \(p>0\) at \(\beta=-1\). No claim of a finite limit of the normalized moment. All source and prior scope is unchanged.

Write \(\beta=1,\ \rho=1/\alpha,\ k=1,\ c=1/(\alpha-1)\), and use the notation and constants from §4. It suffices to prove uniformly for \(0<\mu\le1/2\), at fixed \(a>0\),
\[
J_\mu:=\int_0^\infty\int_0^\infty e^{-dy}y^k p_t^{\mu,+}(a,y)\,dy\,dt\le C_a.
\]
As before the portion \(t\le3\) is bounded since the killed semigroup is sub-Markov and the weight is bounded. For \(t>3\), split killed density into three equal semigroup intervals. The middle density is bounded by the free density supremum \(Ct^{-1/\alpha}\), uniformly in drift; integrating first and third density gives a product of *forward* and *dual* survival probabilities:
\[
p_t^{\mu,+}(a,y)\le Ct^{-1/\alpha}
\Pr_a(\zeta \text{ survives }t/3)
\Pr_y(\widehat\zeta\text{ survives }t/3).
\]
The last factor is bounded by \(C y^{\alpha(1-\rho)}t^{-(1-\rho)}\) as in the frozen proof, since dual drift is negative. The first factor supplies the missing integrability: let \(h=\min(t/3,\mu^{-1})\), so \(\mu h\le1\). Survival to \(t/3\) implies \(-L_s\le a+\mu s\le a+1\) for \(0\le s\le h\). The finite-horizon stable supremum CDF bound (Doney–Savov, arXiv:1001.4872 Eq(6), with the spectrally negative endpoint handled by the standard stable first passage formula as in §2) gives
\[
\Pr_a(\zeta\text{ survives }t/3)
\le C(a+1)^{\alpha\rho}h^{-\rho}.
\]
This inequality uses the supremum of \(-L\), so its positivity parameter is \(\rho\) and the exponent is \(\alpha\rho\). Consequently, since \(1/\alpha+1-\rho=1\) at the endpoint,
\[
\int_0^\infty e^{-dy}y^k p_t^{\mu,+}(a,y)\,dy
\le C_a t^{-1}\min(t/3,\mu^{-1})^{-\rho}.
\]
The integral from \(3\) to \(3/\mu\) is uniformly bounded by a constant times \(\int_3^\infty t^{-1-\rho}dt\). From \(3/\mu\) to \(T_\mu=\max(3/\mu,\mu^{-K})\), it is bounded by \(C_a\mu^\rho\log(T_\mu\mu/3)\), uniformly bounded for any fixed \(K>1\). The remaining interval \(t>T_\mu\) uses exactly the original §4 free-density estimate for \(y\le\mu t/2\),
\[
p_t^{\mu,+}(a,y)\le C\mu^{-2}t^{1/\alpha-2},
\]
and the original bound \(C e^{-d\mu t/4}\) after integrating \(y>\mu t/2\) against transition measure. Choosing \(K>2/(1-1/\alpha)\) gives uniform boundedness. Thus \(J_\mu\le C_a\) as claimed.

The original Markov property/Tonelli formula and all-time supremum small-tail bound now give \(\mathbb E[I_\mu;M_\mu\le a]\le C\mu^c\). Since \(\Pr(M_\mu\le a)\sim C_*a^k\mu^c\), the conditional mean of \(I_\mu\) is uniformly bounded. Markov implies that on a subset of this event of probability at least \(\Pr(M_\mu\le a)/2\), \(I_\mu\) is bounded by a fixed positive constant. This proves the lower bound \(C_p\mu^c\) for every fixed \(p>0\); combined with the already proven upper bound this is the exact order for \(0<p<d\). For \(p=d\) use the separate \(\mu/\gamma\) identity (a different exponent); for \(p>d\) the moment is infinite at \(\beta=1\). The lower bound for those orders alone is not an asymptotic claim. No unchanged steps need revision except the logarithmic-loss phrases in the theorem, §4 and concluding scope.

Credit for the additional first-semigroup survival factor belongs to the independent probability reviewer; standard semigroup/Doney–Savov prior retained. No new novel solve count or priority claim.