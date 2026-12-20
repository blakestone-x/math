# A bounded intervention even arbitrarily close to detailed balance

Use [the holding-time theorem](../2026-12-20-three-clocks/clocks.md) and the sector norm $\chi$ of [the quantitative comparison](sector.md). Fix $n\ge3$ and $R\ge1$. Assume the ratio of the largest to the smallest **positive off-diagonal rate** of the original generator is at most $R$. Edges may be absent, including in just one direction. Assume irreducibility and failure of detailed balance.

**Proposed theorem.** There exists $C=C(n,R)<\infty$ such that one can increase the three holding times with **each multiplier at most $C$**, giving all the simultaneous visibility assertions of the holding-time theorem and a strictly leading simple nonstationary pair with coherence ratio at least $\chi/C$. One may still prescribe one state of the triple, or alternatively a nonconstant real observable for its autocovariance. With the smallest positive original rate normalized to one, the pair's real decay rate can also be kept between $1/C$ and $C$.

In particular the slowdown budget does not have to diverge as a nonreversible generator approaches detailed balance through rates in this class. The coherence may tend to zero. The theorem permits precise tuning of **real** multipliers, and provides no lower bound on projection sizes or robustness to control errors. The constant is existential. The lower example in the sector comparison uses positive rates of diverging ratio and so is consistent with the linear bound here.

## 1. Choosing a triple and reducing by compactness

Rescale time so all positive rates are in $[1,R]$. For fixed support the family of generators is compact, since irreducibility depends only on the support. There are only finitely many such supports. Use the notation of the sector comparison, including $L=\Pi K$, its inverse form $C_0+B$ on centered currents with $C_0$ symmetric and $B$ skew, and $b_{ij}=e_i-e_j$.

Fix any $o$. The vectors $b_{io}$, $i\ne o$, form a basis for centered currents. In that basis the metric $C_0$ is uniformly positive definite and bounded by compactness. Since $\chi$ is the norm of $B$ in that metric, at least one entry
$$
         \omega(o,i,j)=b_{io}^T B b_{jo}
$$
has modulus bounded below by $c\chi$, where $c>0$ depends only on $n,R$. If one must distinguish a nonconstant observable and it is constant on the selected triple, choose another vertex $k$ with a different value. Then
$$
    \omega(o,i,j)=\omega(k,i,j)-\omega(k,o,j)+\omega(k,o,i)
$$
by bilinearity, so at least one distinguishing triple retains at least one third of this lower bound. By the restriction identity of the sector comparison, the selected trace $M$ has coherence optimum at least $c'\chi$.

Suppose the theorem false and take a sequence requiring constants tending to infinity. Pass to a fixed support, fixed selected triple $I$ and convergent rates. If the limiting generator is nonreversible then $\chi$ has positive limit, so the selected trace remains nonreversible. The holding-time theorem gives fixed finite multipliers on this triple with strict spectral separation. For the variable observables and starting laws one needs a separate generic visibility argument, given below. We use the large common slowdowns in §4 of that theorem so that the distinguished pair lies far below the spectrum of $K_{JJ}$ for $J=I^c$. By continuity these properties and a positive coherence lower bound persist on the sequence, initially without the visibility conditions.

It remains to construct spectrally separated slowdowns with a linear coherence bound when the limiting chain is reversible. On this fixed support every edge then has its reverse. The support of the trace depends just on paths through $J$, and it too is bidirectional. Since the traces in the sequence are nonreversible, they must have all three edges with both directions present. This remains true at the limit.

## 2. Center a double root at a finite positive parameter

For complex $z$ in a small fixed disk around zero write
$$
   M(z)=K_{II}-K_{IJ}(K_{JJ}-z I_J)^{-1}K_{JI},
$$
where $I_J$ is the identity and the correction is omitted if $J$ is empty. Thus $M(0)=M$. The disk can be chosen uniformly along the convergent sequence by invertibility of the limiting block. In a smaller disk all off-diagonal $-a_{ij}(z)$ on the triple have $a_{ij}$ bounded away from zero and real positive for real arguments. Put
$$
 \begin{aligned}
 G_{ii}(z)&=M_{ii}(z),& G_{ij}(z)&=-s_{ij}(z)
                            =-\sqrt{a_{ij}(z)a_{ji}(z)},\\
 h(z)&=\sqrt{a_{12}(z)a_{23}(z)a_{31}(z)}
                -\sqrt{a_{13}(z)a_{32}(z)a_{21}(z)} .
 \end{aligned}
$$
Use analytic roots positive at zero. For any real diagonal $H_I$ on the triple,
$$
    D_H(z)=\det(M(z)-zH_I)=\det(G(z)-zH_I)-h(z)^2.             \tag{1}
$$
This is the [triangle determinant identity](../2026-12-20-detailed-balance/matrix.md). At the reversible limit $h(z)$ vanishes identically since the same diagonal weights symmetrize $M(z)$ throughout the disk.

For a small positive number $\lambda$ define
$$
       u_i^2=s_{ij}(\lambda)s_{ik}(\lambda)/s_{jk}(\lambda),
  \qquad
       H_i=\frac{M_{ii}(\lambda)+u_i^2}{\lambda},\qquad i\in I
$$
where $j,k$ are the other two indices and $u_i>0$. Put $H_i=1$ on $J$. Then
$$
          G(\lambda)-\lambda H_I=-u u^T .
$$
All three multipliers exceed one for sufficiently small $\lambda$. In fact $G'(z)-H_I\le-cI_3/\lambda$ as real quadratic forms for real $z$ in the disk, by bounded derivatives and the uniform positive lower bound on $\lambda H_i$. For real $|z-\lambda|\le c_1\lambda$ with fixed sufficiently small $c_1>0$, one eigenvalue of $G(z)-zH_I$ stays strictly negative and bounded away from zero. The other two have the same sign for $z\ne\lambda$ and magnitudes at least $c|z-\lambda|/\lambda$ by integrating the derivative bound and using the min-max principle. Thus
$$
      -D_H(z)\ge c_2 |z-\lambda|^2/\lambda^2+h(z)^2 .          \tag{2}
$$
At the reversible limit $\lambda$ is exactly a double root. Indeed there is at least a double zero by nullity two and at most a double zero by (2). For that limiting chain, as $\lambda\downarrow0$, the slowed generator has exactly three small eigenvalues with multiplicity, all others staying in an open half-plane $\Re z>c_3>0$ by the block limit with the three rows zero. The three small eigenvalues are zero and the double root $\lambda$. Hence choosing $\lambda$ small enough makes that double root strictly leading among the nonstationary modes, separated also from the spectrum of $K_{JJ}$.

## 3. Choose the center without losing the asymmetry

Along the nonreversible sequence we have $|h(0)|\gtrsim\chi$ by the trace optimum from §1. Indeed the forward and reverse products in that formula differ by $h(0)$ times the sum of the two square roots in its definition divided by $\prod_i M_{ii}(0)$. The diagonal factors and the trace denominator $\sqrt D$ stay bounded away from zero, since the limiting trace has all six positive rates.

The rational difference $a_{12}a_{23}a_{31}-a_{13}a_{32}a_{21}$ has numerator of degree at most $3|J|$ after multiplying by $\det(K_{JJ}-z I_J)^3$. Its absolute value as a polynomial after this multiplication is comparable to $|h(z)|$ on the small disk by the bounded nonvanishing factors. Pick $3|J|+1$ distinct fixed positive centers $\lambda$ all small enough for §2. Polynomial interpolation at zero ensures that at least one of them satisfies $|h(\lambda)|\gtrsim|h(0)|$ with a uniform constant. Pass to a subsequence with the same center.

Choose $H$ at this center for each generator. Its entries remain bounded. By continuity precisely two eigenvalues approach $\lambda$, and (2) shows they are nonreal since $h(\lambda)\ne0$. They form a strictly leading simple nonstationary conjugate pair $p\pm i q$. For real $p$ close to $\lambda$, (2) and the uniform Lipschitz bound for $h$ imply
$$
                  -D_H(p)\gtrsim h(\lambda)^2 .
$$
On the other hand $|D_H(p)|\le C q^2$ by the factorization
$$
       \det(K-zH)=\det(K_{JJ}-z I_J)\, D_H(z)
$$
and bounded coefficients, since both roots $p\pm i q$ contribute a factor of modulus $|q|$. This proves $|q|/p\gtrsim\chi$ while $p$ stays bounded away from zero and infinity.

## 4. Visibility after an arbitrarily small change

For each fixed chain in the sequence we show that the simultaneous visibility conditions hold generically near the three multipliers just constructed. The argument also covers a nonreversible limit with missing edges.

Treat the three entries of $H_I$ as variables. Over the field $\mathbb C(z)$ the polynomial $\det(K-zH)$ in them is irreducible. Indeed after translation of those variables by one, and division by $\det(K-z I_n)$, it has the form
$$
       \det(I_3-z R_I(z)\operatorname{diag}(H_i-1)_{i\in I}),
           \qquad R_I(z)=((K-z I_n)^{-1})_{II}.
$$
At real negative $z$ the inverse is strictly positive by irreducibility, for example by integrating the Markov semigroup against $e^{zt}$. Thus every entry of $R_I(z)$ is a nonzero rational function. In any nontrivial factorization the variables must partition by multiaffinity. The coefficient of a mixed product in different factors would then equal the product of the two linear coefficients, impossible since the corresponding off-diagonal product of $R_I$ is nonzero.

It follows that after removing factors depending only on $z$, a single irreducible factor $P(z,H_I)$ remains over the complex polynomial ring. All removed factors divide the coefficient of the product of the three multipliers, namely $(-z)^3\det(K_{JJ}-z I_J)$. The chosen leading roots, separated from these fixed zeros, therefore belong to $P$. In particular $P$ has positive degree in $z$, and by Gauss's lemma remains irreducible in $z$ over $\mathbb C(H_I)$.

For each required input row $a$ and output column $b$ the scalar resolvent of $H^{-1}K$ has numerator, up to harmless normalization,
$$
                   N(z,H_I)=a\,\operatorname{adj}(K-zH)\,H b .
$$
Use initial laws for $a$ or the row $f^T\Pi H$ for stationary covariances, and indicators or the chosen observable for $b$. These are polynomial expressions. The numerator cannot be divisible by $P$ since on this same triple the [holding-time proof](../2026-12-20-three-clocks/clocks.md) §§4–6 gives large slowdowns with simple nonreal roots approaching zero, away from the fixed zeros, and all the required projected entries nonzero there. This uses precisely the choice of a nonreversible trace distinguishing the observable when requested.

Thus the resultant of $N$ and $P$ in $z$ is a nonzero polynomial in the three multipliers. Avoiding finitely many such zero sets in any open neighborhood ensures nonzero projected entries for the leading pair. A perturbation can be taken small enough to keep all three strict slowdowns and all quantitative bounds above, with at most a factor of two change in the constants. The late-time conclusions follow as in the holding-time theorem. This contradicts the assumed sequence and proves the result.

This is an AI-assisted mathematical derivation for independent review.
