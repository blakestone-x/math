# Complete sharp density-moment phase for random logarithmic subsets of the integers

January 2, 2027. Mathematical manuscript.

## 1. Model, theorem, and relation to prior work

Put \(b=\log2\). Let \(\lambda>0\) be fixed. Independently include each sufficiently large positive integer \(i\) in a set \(A\) with probability
\[
 p_i=\frac{\lambda}{b i}+O(i^{-1-\epsilon})
 \tag{1}
\]
for some fixed \(\epsilon>0\), with valid probabilities at all indices and arbitrary fixed finite modifications. Let \(\Sigma(A)\) be the set of its finite subset sums, and let \(D_n=n^{-1}|\Sigma(A)\cap[1,n]|\). We count integer values, not their representations.

**Theorem.** For every fixed \(q>0\), if \(\lambda\ge1\) then
\[
 \mathbb E D_n^q\asymp_{\lambda,q,p}
 \begin{cases}
  (\log n)^{-1/2},&\lambda=1,\\
  1,&\lambda>1.
 \end{cases}
 \tag{2}
\]
For \(0<\lambda<1\), define
\[
 q_*=\frac{\log(1/\lambda)}b,\qquad I=\lambda-1-\log\lambda>0.
\]
Then
\[
 \mathbb E D_n^q\asymp_{\lambda,q,p}
 \begin{cases}
 n^{[\lambda(2^q-1)-qb]/b},&0<q<q_*,\\
 n^{-I/b}(\log n)^{-1/2},&q=q_*,\\
 n^{-I/b}(\log n)^{-3/2},&q>q_*.
 \end{cases}
 \tag{3}
\]
Moreover there is a fixed \(\delta=\delta(\lambda,p)>0\) such that for \(0<\lambda<1\)
\[
 \mathbb P(D_n\ge\delta)\asymp_{\lambda,p}
             n^{-I/b}(\log n)^{-3/2},
 \tag{4}
\]
while for \(\lambda>1\) the probability of such a fixed-density event is bounded below by a positive constant. For \(\lambda=1\) it is of order \((\log n)^{-1/2}\), as in our preceding critical theorem.

This is the sharp order for every parameter regime, including the two different logarithmic ballot factors at and above the moment transition. **Important exact prior:** Charles Burnette [B], arXiv:2611.41875v1 (November 30, 2026), Theorem B and Table 1, already prove the complete first-moment fixed-target order for Ewens cycle profiles of every parameter \(\theta>0\). The infinite-size limit gives independent Poisson site means \(\theta/i\), and averaging their fixed-target result gives the entire \(q=1\) mean-density phase in our Poisson parameterization \(\lambda=b\theta\). Their Lemmas 4.18–4.20 also explicitly contain the reverse dyadic first-extremum cut, Poisson likelihood, the first-differing-copy collision bound, and large attained-support events from pinned/unpinned ballot paths in the range \(\lambda>1/2\). We fully credit these exact methodological and result antecedents. In particular Burnette's first moment and positive-density event already imply all \(q\ge1\) moments in the Poisson saturated regime \(1/2<\lambda<1\) and at/above critical intensity \(\lambda\ge1\), since the truncated fraction is at most one. The new scope here is the complete **positive real moment** diagram, including the moving transition \(q_*\), the unsaturated and fractional-moment ranges, and the relative transfer to independent Bernoulli sets with perturbed site probabilities. We do not claim first discovery of the Poisson first-moment phase or the collision/ballot framework. At the special \(\lambda=b=\log2,\ q=1\) we have \(q_*<1\) and \(I/b=1-(1+\log\log2)/\log2\), the classical permutation fixed-set exponent. For the Poisson multiset model with intensities \(1/i\), the sharp order of this **first moment** is already immediate by averaging Eberhard–Ford–Green's fixed-set theorem [EFG], with a stronger asymptotic from Green–Sawhney [GS]. We explicitly credit this existing specialization, rather than treating the entire phase diagram as first discovery at that point. Their fixed-set model is the probability of one integer being a subset sum, whereas our result concerns all moments of the entire random attained density for the Bernoulli integer model (and the proof also applies to the corresponding Poisson multiset). The equal-subsum multiplicity questions of Ford–Green–Koukoulopoulos [FGK], and the common-sum intersection questions of Pemantle–Peres–Rivin [PPR], are distinct. Our preceding critical Bernoulli result addresses the related random model in Ben Green's Problem 87 [parent], and is included in (2) with a different finite-cutoff transfer below. We make no claim to an asymptotic constant, a first proof of the classical fixed-set bound, or a quenched limiting density.

The main obstacle for the Bernoulli transfer in the noncritical regimes is that ordinary total variation approximation can have substantially greater error than an exponentially rare event in the logarithmic time scale. We instead use a **relative lower comparison on distinct marked configurations** and a monotone upper comparison by independent extra Poisson marks. Thus the proof retains the logarithmic factors in (3) even for small \(\lambda\).

## 2. Poisson bin models with a fixed lower cutoff

Fix an integer \(h\ge1\), to be chosen sufficiently large depending only on parameters, and put \(M=2^h\) and \(N=2^L\) for integer \(L>h\). Put \(T=L-h\) and \(y_r=N2^{-r}\), \(0\le r\le T\). The bins
\({\cal B}_r=\{i:y_r<i\le2y_r\}\), \(r=1,\ldots,T\), partition \(\{M+1,\ldots,N\}\). In what follows \(M\) is fixed as \(n\to\infty\); hence \(T=\log_2 N-O(1)\).

We use an auxiliary model \(Q_\nu\) with independent bin counts \(Z_1,\ldots,Z_T\sim\mathrm{Pois}(\nu)\), for \(\nu>0\), and iid marks in each bin conditional on its count. Marks are always integer values and individually labeled copies are selectively included once each in a subset sum. For the lower comparison below, the mark law is
\[
 w_r(i)=p_i/\lambda_r,\qquad
 \lambda_r=\sum_{i\in{\cal B}_r}p_i
        =\lambda+O(y_r^{-\kappa}),\qquad
 \kappa=\min(1,\epsilon)>0 .
 \tag{5}
\]
Choose \(M\) large enough that \(p_i<1/2\) and \(\lambda_r\ge\lambda/2\). Formula (1) and comparison of the harmonic bin sum to \(\log2\) give (5); in particular
\[
 \max_i w_r(i)\le C/y_r .
 \tag{6}
\]
Conditional marks will have the same laws under \(Q_\nu\) for every \(\nu\). The proof of the upper bounds uses possibly different mark laws, as specified below, but only their deterministic support in the bins matters.

### 2.1 Relative lower comparison

For independent Poisson counts at each site \(i\in(M,N]\) of mean \(p_i\), the resulting bin model has bin means \(\lambda_r\) and conditional mark laws (5); write its law \(P_{\rm P}\). The Radon–Nikodym ratio with respect to \(Q_\lambda\), on the entire labeled bin model, is
\[
 \frac{dP_{\rm P}}{dQ_\lambda}
   =\exp\left(-\sum_r(\lambda_r-\lambda)\right)
                  \prod_r(\lambda_r/\lambda)^{Z_r}.
 \tag{7}
\]
The conditional ordered labels can be sampled the same way in both models, so (7) follows just by the count probabilities. Its absolute log is bounded by
\[
 C\sum_r y_r^{-\kappa}(1+Z_r) .
 \tag{8}
\]
The constants in (5)–(8) are uniform for all sufficiently large choices of \(M\), and depend only on the fixed probability law.

On configurations where no integer mark occurs more than once, the independent Bernoulli law on these sites has mass relative to the Poisson site-multiplicity law
\[
 \prod_{i\text{ selected}} e^{p_i}
       \prod_{i\text{ unselected}}(1-p_i)e^{p_i}
 \ \ge\ \exp\left(-C\sum_{i>M}p_i^2\right)\ \ge c>0 .
 \tag{9}
\]
Here \(\log(1-p)+p\ge-Cp^2\) for \(p\in[0,1/2]\). This formula also holds after assigning uniformly random labels to the distinct chosen sites in each bin, if such labels are used to evaluate the auxiliary expectation. Thus for any event or nonnegative statistic on the high configurations, lower bounds under \(Q_\lambda\) can be transferred multiplicatively, with an absolute-in-\(n\) constant, on the subset where there are no repeated marks and the quantity in (8) is bounded. It is important that (9) is pointwise, not a difference of probabilities. We verify below that these restrictions preserve a fixed positive fraction of the particular tilted events used in the proof.

For the Poisson model with site means \(p_i\) itself, only (7)–(8) are needed, so the lower proof works there too without an absence-of-repetitions restriction. We assume the source Bernoulli probabilities are valid; in the Poisson version finitely many other prescribed independent finite Poisson means are harmless for the upper bound by the same elementary moment calculation described next.

### 2.2 Monotone upper comparison

For the Bernoulli model, let \(P_i\) be independent Poisson variables of means \(-\log(1-p_i)\) on \(i>M\). The indicators \(\mathbf1_{\{P_i\ge1\}}\) have the exact Bernoulli law; the multiset with \(P_i\) copies contains the selected set and therefore has all its subset sums. Its bin means are
\(\lambda_r^+=\lambda+O(y_r^{-\kappa})\). At each bin replace the count by \(Z_r+E_r\), where the \(Z_r\) are independent Pois\((\lambda)\) and \(E_r\) are independent Pois\((\max(0,\lambda_r^+-\lambda))\), also independent of the base counts. This total count dominates the desired count: when its mean is larger than \(\lambda_r^+\), independently thin marks to the correct intensity. Use the conditional bin mark law proportional to \(-\log(1-p_i)\) for both base and extra marks; they may be generated independently in this representation. The thinned site counts have the desired independent Poisson law by multinomial/Poisson splitting. This couples the entire original high set to a subset of the base plus extras. The number \(E_*=\sum_r E_r\) of extra marks is Poisson with mean \(O(M^{-\kappa})\), and is independent of the base multiset. In particular \(\mathbb E 2^{qE_*}\le C_q\), uniformly in \(L\).

For this upper bound we can include every original integer \(i\le M\) deterministically in the base, since this only enlarges the set of subset sums. The sum of these low values is then a constant at most \(M(M+1)/2\). In the Poisson version with finitely many small site means, this lower-bin sum instead has uniformly finite exponential moments and is independent of the high marks. The upper proof below only requires any fixed positive moments of it, so the same argument holds. Extra high marks provide at most \(2^{E_*}\) nonnegative translates of the base subset-sum set. A translate cannot create more values in \([0,n]\) than the number of base sums in \([0,n]\). It follows that the moment of the original fraction counted including the empty sum (normalized by \(1/n\)) is at most a constant times the corresponding moment for \(Q_\lambda\), by the independence and moment bound on \(E_*\). Counting zero for the upper estimate incurs no loss in our claimed orders. The same upper comparison works if the original model has Poisson site means \(p_i\), using \(p_i\) instead of \(-\log(1-p_i)\). These comparisons are uniform at the scale of rare events, and no total variation approximation is used.

## 3. Ballot facts and biased count moments

In \(Q_\nu\), write
\[
 N_j=\sum_{r=1}^jZ_r,\qquad S_j=N_j-j,\qquad S_0=0.
\]
For the rate-one walk and its sign reversal, use Green–Sawhney [GS], Proposition 8.1(3), Lemma 8.5, (8.10), and Appendix A.3 (A.12) exactly as in the parent critical proof. In particular the survival probability \(u_t(a)=Q_1(\min_{j\le t}S_j\ge-a)\) satisfies
\[
 u_t(0)\asymp(t+1)^{-1/2},\qquad
 u_t(a)\le C(a+1)(t+1)^{-1/2}\quad(a\ge0),
 \tag{10}
\]
and the following shifted transition bound holds for nonnegative integers \(a,c\):
\[
 Q_1(a+S_t=c,\ \min_{j\le t}(a+S_j)\ge0)
        \le C (a+1)^2(c+1)^2(t+1)^{-3/2}.
 \tag{11}
\]
To derive (11) from their original statement, if \(c\ge a\) apply Lemma 8.5 with barrier parameter \(a\) and endpoint \(c-a\), giving the stronger right side \(C(a+1)^2(c+1)\). If \(c<a\), reverse the bridge: the reversed displacements have the sign-reversed increment law and the same bridge probability; apply the corresponding bound starting at \(c\) and ending \(a\), which is at most (11). Both walk signs are exactly treated in the cited source. We will also use the sharper special case starting at zero,
\[
 Q_1(\min_{j\le t} S_j\ge0,S_t=c)
              \le C(c+1)(t+1)^{-3/2},
 \tag{12}
\]
and all these facts hold with the reflected walk \( -S\). The trivial time-zero cases are incorporated by the constants.

For the centered walk define
\(v_t(a)=Q_1(\min_{j\le t}S_j\ge-a)\).
A positive lower bound for the bridge survival probability is
\[
 Q_1(\min_{j\le t}S_j\ge0,S_t=0)\gg (t+1)^{-3/2}.
 \tag{13}
\]
For \(t\ge1\), conditional on the total \(S_t=0\), the increment list is invariant under cyclic rotation. For every increment list of total zero, rotate immediately after any index realizing its minimum cumulative sum; every new partial sum is nonnegative, including after wrap-around by the zero total. At least one of the \(t\) rotations is therefore good. Averaging over the cyclic rotations gives conditional probability at least \(1/t\). The probability of \(S_t=0\) itself is \(\mathbb P(\mathrm{Pois}(t)=t)\asymp t^{-1/2}\) by Stirling. This proves (13); (12) supplies the matching upper.

### 3.1 Survival bias under any fixed intensity

Write \(u_{\nu,t}(a)=Q_\nu(\min_{j\le t}S_j\ge-a)\). Uniformly in \(a,t\ge0\) integer,
\[
 \frac{u_{\nu,t}(a)}{u_{\nu,t}(0)}
        \le C_\nu(a+1)^2 e^{C_\nu a}.
 \tag{14}
\]
For \(\nu=1\) this follows from (10). For \(0<\nu<1\), let \(I_\nu=\nu-1-\log\nu\). The exact count likelihood at time \(t\) is
\[
 \frac{dQ_\nu}{dQ_1}
       =e^{-I_\nu t}\nu^{S_t}.
 \tag{15}
\]
Consequently (13) gives \(u_{\nu,t}(0)\ge c e^{-I_\nu t}(t+1)^{-3/2}\), and using (11) with the endpoint \(c=S_t+a\ge0\) yields
\[
 u_{\nu,t}(a)
 \le C e^{-I_\nu t}\nu^{-a}(a+1)^2(t+1)^{-3/2}
                     \sum_{c\ge0}\nu^c(c+1)^2 .
\]
This proves (14) in the negative-drift case. For \(\nu>1\) the walk has positive drift. There exists \(\gamma>0\) such that \(\mathbb E_{Q_\nu}e^{-\gamma(Z_1-1)}<1\), since its derivative at \(\gamma=0\) is negative. From any starting height \(H\), the exponential of minus \(\gamma\) times the height is a nonnegative supermartingale. The probability of ever dropping below zero is at most \(e^{-\gamma H}\), by applying optional stopping to the first such time truncated at any finite horizon, and then increasing that horizon. Choosing the first count large enough starts the remaining walk at a sufficiently high \(H\) with fixed positive probability. This gives a uniform positive lower bound for \(u_{\nu,t}(0)\); the numerator is at most one, proving (14).

If \(F_t=\{\min_{j\le t}S_j\ge0\}\), then every individual count has a uniformly bounded conditional exponential moment on \(F_t\). Explicitly, for any fixed \(z>0\), any \(1\le r\le t\),
\[
 \mathbb E_{Q_\nu}[e^{z Z_r}\mid F_t]\le C_{\nu,z}.
 \tag{16}
\]
Indeed exponential tilting of a single Poisson variable gives
\[
 \mathbb E[e^{zZ_r}\mathbf1_{F_t}(Z)]
 = e^{\nu(e^z-1)}
       \mathbb E[\mathbf1_{F_t}(Z+J e_r)]
\]
with \(J\sim\mathrm{Pois}(\nu(e^z-1))\) independent of all original \(Z\)'s. Add here \(J\) independent points to the \(r\)-th count; if the resulting walk survives, the old walk stayed above \(-J\). Divide by \(u_{\nu,t}(0)\), sum over \(J\), and use (14); the exponential moment of \(J\) times any fixed polynomial is finite. This proves (16), even when \(F_t\) is an exponentially rare negative-drift survival event. It will prevent an uncontrolled conditional low-sum factor in the upper bound.

## 4. Upper bound: reduction to the count-walk minimum

Choose \(N\) the least power of two at least \(n\), and count the base attained fraction \(D^+=|\Sigma\cap[0,n]|/n\), including zero. We use the base upper model and fixed low cutoff from §2.2. Define
\[
 B=-\min_{0\le j\le T}S_j,\qquad
 \tau_m=\inf\{j:S_j=-m\},\quad \tau_0=0.
\]
As the increments are bounded below by \(-1\), the first attainment of the global minimum on \(B=m\) occurs at \(\tau_m\); when it equals \(t\), the post-hit increments form an independent walk conditioned to survive for \(T-t\). This is the exact first-hit decomposition (11) of the parent.

At cut \(t\), let \(R_t\) be the total value of marks at most \(y_t\), including all the original low values inserted for an upper bound. Each of the \(2^{N_t}\) high subsets shifts a smaller support with at most \(1+R_t\) values. Thus
\[
 D^+\le 2\,2^{S_t}\frac{1+R_t}{y_t}.
 \tag{17}
\]
Conditional on \(B=m,\tau_m=t\), the future normalized total is at most
\[
 \sum_{r=1}^{T-t}2^{1-r} Z_{t+r}
       +\frac{\text{low sum}}{M}.
\]
The deterministic bound on each mark, \(y_t2^{1-r}\), gives the first term. The second term is a constant in the Bernoulli upper model and has all finite moments in the Poisson variant; its denominator is fixed. All future count conditional moments are uniformly bounded by (16). For \(q\ge1\) the convex Jensen inequality with normalized weights proportional to \(2^{1-r}\) bounds the conditional \(q\)-th moment of the weighted sum by a constant times the weighted average of the count \(q\)-th moments; the weight sum is at most 2. For \(0<q<1\) use the conditional mean and concave Jensen instead. Include the low sum and \(1/y_t\) via \((x+y)^q\le C_q(x^q+y^q)\) for nonnegative terms. We conclude
\[
 \mathbb E[(D^+)^q\mid B=m,\tau_m=t]\le C_{\lambda,q,p} 2^{-qm}.
\]
Sum the disjoint cases \((m,t)\) and use the independent extras comparison §2.2:
\[
 \mathbb E D_n^q\le C_{\lambda,q,p}
              \mathbb E_{Q_\lambda}2^{-qB}.
 \tag{18}
\]

For \(\lambda\ge1\), the upper orders in (2) follow trivially when \(\lambda>1\), or from (10) and \(\sum_{m\ge0}2^{-qm}(m+1)<\infty\) when \(\lambda=1\).

Now assume \(\lambda<1\). If \(0<q<q_*\), then \(-B\le S_T\) pointwise, so
\[
 \mathbb E_{Q_\lambda}2^{-qB}
 \le \mathbb E_{Q_\lambda}2^{q S_T}
      =e^{T[\lambda(2^q-1)-qb]}.
 \tag{19}
\]
For \(q\ge q_*\), use the likelihood (15) and set \(G=S_T+B\ge0\), the terminal height above the minimum. Then
\[
 \mathbb E_{Q_\lambda}2^{-qB}
  =e^{-IT}\mathbb E_{Q_1}
           \left[e^{-b(q-q_*)B-bq_* G}\right].
 \tag{20}
\]
For \(q=q_*\) the first factor is one, and \(G=\max_{0\le j\le T}(S_T-S_j)\) has the law of \(\max_{0\le j\le T}S_j\) by reversing the independent increments. Applying (10) to the reflected walk gives
\[
 Q_1(G\le k)\le C(k+1)(T+1)^{-1/2}.
\]
A sum of the exponential weights over \(k\ge0\) is therefore \(O((T+1)^{-1/2})\), as claimed in (3) at equality. For \(q>q_*\) both exponential factors in (20) have strictly positive decay parameters. The event \(B=m,G=k\) entails a walk from height \(m\) to height \(k\) staying nonnegative. By (11) its probability is at most \(C(m+1)^2(k+1)^2(T+1)^{-3/2}\). Summing with the two exponential weights gives \(O((T+1)^{-3/2})\). This proves the saturated upper bound. Since \(T=\log_2 n+O(1)\), (19)–(20) give exactly the upper powers and logarithms in (3).

## 5. Lower count events and collision estimates

For lower bounds choose \(N\) the largest power of two at most \(n/K\), with \(K>1\) a sufficiently large fixed constant (depending only on the parameters). Hence \(n/(2K)<N\le n/K\) for large \(n\). Use only the high marks and the mark law (5), and omit all the low values. As in the parent, for independent uniformly random masks over the labeled high marks, let the conditional probability of their sums agreeing be \(P_{\rm col}\). The support size \(H_*\), including zero, satisfies \(H_*\ge1/P_{\rm col}\) by Cauchy–Schwarz. The first-differing-bin argument of the parent, applied conditionally on all counts and using (6), gives
\[
 \mathbb E[N P_{\rm col}\mid Z]
       \le N2^{-N_T}+C\sum_{j=0}^{T-1}2^{-S_j}.
 \tag{21}
\]
For completeness, the two subsets agree on all marks of the first \(r-1\) bins with probability \(2^{-N_{r-1}}\). For fixed masks first differing in bin \(r\), equality uniquely fixes any one mark in their difference after all other marks are conditioned on, with probability at most \(C2^r/N\). Sum over first differing bins, and add the identical-mask probability \(2^{-N_T}\). This gives (21), with the factor two absorbed in \(C\).

Alternatively, multiplying (21) by \(2^{N_T}/N\), put \(C_{\rm rel}=2^{N_T}P_{\rm col}\). Then
\[
 H_*\ge \frac{2^{N_T}}{C_{\rm rel}},
 \qquad
 \mathbb E[C_{\rm rel}\mid Z]
 \le 1+\frac{C}{M}\sum_{j=0}^{T-1}2^{S_T-S_j}.
 \tag{22}
\]
Here \(N=2^T M\) exactly. We use (22) when the relevant tilted count path ends at or near its minimum, because the support's natural scale is then the number \(2^{N_T}\) of masks rather than \(N\).

We will verify the following properties for each lower event \(E\) and associated tilted model \(Q_\nu\):

(a) \(\mathbb P_{Q_\nu}(E)\) has the stated order and \(N_T\to\infty\) in conditional probability;

(b) on \(E\), the conditional mean of \(Z_r\), and of its falling factorial \(Z_r(Z_r-1)\), are bounded by a constant uniformly in \(r,T\);

(c) either \(C_{\rm rel}\) or \(NP_{\rm col}\), as specified, is bounded by a fixed constant on a subset of \(E\) with conditional probability as close to 1 as required (using the uniform conditional moment established for that statistic).

These properties together guarantee a relative lower transfer:
- Let \(V\) be the total of all high mark values. Since every bin-\(r\) mark is at most \(N2^{1-r}\), (b) gives \(\mathbb E[V\mid E]\le C N\). With a sufficiently large \(K\), conditional probability of \(V>n\) is at most \(1/8\).
- Still using (b), the expected number of equal-mark pairs in their own bins, conditional on \(E\), is at most
\[
 \sum_r C\mathbb E[Z_r(Z_r-1)\mid E]/y_r
 \ll M^{-1},
\]
since the collision chance of any pair of independent bin marks is at most \(\max_i w_r(i)\le C/y_r\), and different bins use disjoint site sets. With \(M\) sufficiently large depending only on parameters, conditional probability of any repeated mark is at most \(1/8\).
- The correction in (8) has conditional mean \(O(\sum_r y_r^{-\kappa})=O(M^{-\kappa})\) by (b). By increasing the fixed \(M\) further if necessary, its probability of exceeding a fixed constant can be made at most \(1/8\). This ensures the likelihood (7) bounded below by a positive constant.
- Use (a) to discard at most \(1/8\) of the conditioning probability for \(2^{N_T}\) below any fixed desired bound, and use (c) to discard at most \(1/8\) for an excessive collision statistic, choosing its fixed allowed constant sufficiently large. Thus a fixed fraction (at least \(3/8\)) of \(E\) in the tilted model has all these good properties simultaneously.

All these conditions are on the marked high bins, and the mark estimates are conditional on the complete count vector. We choose fixed \(M\) first large enough for the repetition and likelihood errors, then choose fixed collision threshold and \(K\); their exact order does not affect the asymptotic since \(T=\log_2 n+O(1)\). The constants in the estimates below, including those governing (a)–(c), are independent of the bin index and of \(T\); the collision constant may depend on the fixed \(M\).

On a good event where (c) uses \(C_{\rm rel}\), all sums lie in \([0,n]\) and (22), after subtracting the empty sum and using \(2^{N_T}\) sufficiently large, gives
\[
 D_n\ge c\,2^{N_T}/n\ge c'2^{S_T},
 \tag{23}
\]
with fixed \(c'>0\) because \(N=2^T M\) and \(N/n\ge1/(2K)\). When (c) uses \(NP_{\rm col}\), (21) and \(H_*\ge1/P_{\rm col}\) instead give \(D_n\ge c'>0\) on these events for large \(n\). In both cases \(D_n\) is measured using the high marks only; those sums are included in the full original set when the relative comparison is made. Since every good event has distinct marks, its lower contribution transfer from \(Q_\lambda\) to the original Bernoulli law is multiplied by at least a constant by (7)–(9).

## 6. Subcritical lower bounds, including both moment transitions

Suppose \(0<\lambda<1\).

### 6.1 The unsaturated range \(0<q<q_*\)

Set \(\nu=\lambda 2^q<1\), and take \(E\) to be the whole space under \(Q_\nu\). Conditions (a)–(b) are immediate: \(N_T\sim\mathrm{Pois}(\nu T)\) tends to infinity in probability and the count first and second factorial moments are bounded constants. For (c) we use \(C_{\rm rel}\). Because \(\nu<1\), choose \(0<a<1\) so small that
\[
 \eta:=\mathbb E_{Q_\nu}2^{a(Z_1-1)}<1;
\]
the log of this expectation has strictly negative derivative at \(a=0\). For \(j<T\), \(S_T-S_j\) is the sum of \(T-j\) such independent increments. Since the \(a\)-th power of a sum of nonnegative numbers is at most the sum of their \(a\)-th powers when \(0<a<1\), (22) and conditional Jensen give
\[
 \mathbb E C_{\rm rel}^{a}
 \le C\left(1+\sum_{j=0}^{T-1}
                     \mathbb E2^{a(S_T-S_j)}\right)
 \le C\left(1+\sum_{k\ge1}\eta^k\right)<\infty .
 \tag{24}
\]
This is uniform in \(T\). Markov then gives (c).

The count likelihood from \(Q_\nu\) to \(Q_\lambda\) is
\[
 \frac{dQ_\lambda}{dQ_\nu}
     =e^{T(\nu-\lambda)}(\lambda/\nu)^{N_T}
     =e^{T(\nu-\lambda-qb)}2^{-qS_T}.
 \tag{25}
\]
On the good event of positive \(Q_\nu\)-probability the power of the density in (23) cancels the last factor in (25) exactly. Applying (7)–(9) on that same event proves
\[
 \mathbb E D_n^q
 \ge c\ e^{T[\lambda(2^q-1)-qb]} .
\]
This is the matching unsaturated lower bound. No exchange of a measure approximation error for an exponentially small probability has been made.

### 6.2 The transition \(q=q_*\)

Now use \(\nu=1\) and \(E=\{S_T-S_j\le0\text{ for all }0\le j\le T\}\), i.e. the final height is a minimum of the walk. The reversed walk
\[
 W_r=-(S_T-S_{T-r}),\qquad 0\le r\le T,
\]
has independent increments with the reflected rate-one law \(1-\mathrm{Pois}(1)\); \(E\) is exactly its survival event. Thus \(Q_1(E)\asymp(T+1)^{-1/2}\) by (10). Also \(N_T\sim\mathrm{Pois}(T)\) unconditionally, and the probability that it is less than \(T/2\) is \(O(e^{-cT})\) by the Poisson Chernoff bound. Dividing by the survival probability shows \(N_T\to\infty\) in conditional probability, verifying (a). The event \(E\) is decreasing in each original count \(Z_r\): adding points only decreases the corresponding future partial values of the reflected walk. Hence the Poisson add-one and add-two factorial identities give
\[
 \mathbb E[Z_r\mathbf1_E]=Q_1(Z+e_r\in E)\le Q_1(E),
 \qquad
 \mathbb E[Z_r(Z_r-1)\mathbf1_E]\le Q_1(E),
\]
which is (b).

For (c) use \(C_{\rm rel}\). The sum in (22) is \(\sum_{r=1}^T2^{-W_r}\). On the reflected survival event, the argument in the parent, using (10), (12), and splitting by the value at time \(r\), gives
\[
 \mathbb E[2^{-W_r}\mathbf1_E]
 \le C(r+1)^{-3/2}(T-r+1)^{-1/2}.
\]
Indeed sum \(2^{-s}\) times the killed-walk point probability with endpoint \(s\ge0\) and the remaining survival from height \(s\); the convergent series is \(\sum_s2^{-s}(s+1)^2\). Summing over \(r\) bounds this by \(C(T+1)^{-1/2}\), as in the parent convolution. Consequently \(\mathbb E[C_{\rm rel}\mid E]\le C\). This proves (c).

At \(q=q_*\), \(\nu=1=\lambda2^q\), so (25) still applies, with its exponential factor \(e^{-IT}\). Again (23) cancels \(2^{-qS_T}\) exactly. The good tilted event has probability at least \(c(T+1)^{-1/2}\). Transfer multiplicatively by (7)–(9) to give
\[
 \mathbb E D_n^{q_*}\ge c e^{-IT}(T+1)^{-1/2}.
\]
This establishes the transition factor.

### 6.3 The saturated range \(q>q_*\), and fixed-density events

Use again \(\nu=1\), now with the bridge event
\[
 E=\{\min_{0\le j\le T}S_j\ge0,\ S_T=0\}.
\]
Its probability is of order \((T+1)^{-3/2}\) by (12) and (13); the total count is exactly \(T\). This is (a). To prove (b), apply the Poisson add-\(k\) identity, \(k=1,2\), to the falling factorial \((Z_r)_k\) and \(\mathbf1_E\). If adding \(k\) to a count makes the walk satisfy this bridge event, then the original walk has \(S_T=-k\) and never falls below \(-k\). Reversing that original walk around its endpoint gives the reflected rate-one walk with start zero, staying nonnegative and ending at \(k\). By (12) its probability is at most \(C(k+1)(T+1)^{-3/2}\), which is bounded by \(C Q_1(E)\) for these two fixed \(k\). This proves (b) with a uniform constant. It is an absolute estimate on the biased bridge rather than an erroneous conditional independence claim.

For (c) use \(C_{\rm rel}\) and \(S_T=0\), so the term in (22) is \(\sum_{j=0}^{T-1}2^{-S_j}\). The Markov property at \(j\), (12) on the first segment and (12) on the reversed reflected last segment imply
\[
 \mathbb E[2^{-S_j}\mathbf1_E]
 \le C(j+1)^{-3/2}(T-j+1)^{-3/2}
       \sum_{s\ge0}2^{-s}(s+1)^2.
\]
Here the last segment from height \(s\) to zero staying nonnegative becomes, after reversal, a reflected walk from zero to \(s\) staying nonnegative, so both point probabilities have the precise stated form. The sum on \(j\) of these products is \(O((T+1)^{-3/2})\), by splitting at \(T/2\) and summing the bounded series from either end. Thus \(\mathbb E[C_{\rm rel}\mid E]\le C\), proving (c).

On the good event, (23) gives \(D_n\ge c'>0\), since \(S_T=0\). The likelihood (15) equals \(e^{-IT}\) identically on this bridge event. The lower comparison (7)–(9) shows that the Bernoulli event \(D_n\ge\delta\) has probability at least \(c e^{-IT}(T+1)^{-3/2}\) for some fixed \(\delta>0\). This lower bound does not depend on \(q\); the bridge construction, constants, cutoff, and good event may all be chosen once for fixed \(\lambda,p\). Therefore it gives both the lower half of (4) and, multiplying by \(\delta^q\), the lower half of the saturated part of (3) for every \(q>q_*\). The upper half of (4) follows by Markov from the already proved upper bound at any fixed \(q>q_*\). This completes all subcritical cases including strict endpoint distinctions.

## 7. Critical and supercritical lower bounds

For \(\lambda=1\), the parent already proves (2) and the fixed-density probability assertion for the stated generalization (1). We also give a direct version with the relative fixed-cutoff comparison to make clear that no absolute error argument is needed for any regime. With \(\nu=1\), use \(F=\{\min_{0\le j\le T}S_j\ge0\}\) and
\(E=F\cap\{S_T\ge h\}\), where \(h=\log_2 M\) is now fixed. Equation (12) gives \(Q_1(F\setminus E)=O(h^2(T+1)^{-3/2})\), negligible compared with \(Q_1(F)\asymp(T+1)^{-1/2}\). Thus (a) holds and \(N_T\ge T+h\) on \(E\). For first and second factorial moments, independent Poisson count add-\(k\) identities and \(Q_1(F_a)\le C(a+1)/\sqrt{T+1}\) with \(a=k\), as in (9) of the parent, give \(\mathbb E[(Z_r)_k\mathbf1_F]\le C Q_1(F)\). Since \(E\subset F\) and their masses are comparable, (b) follows with a uniform constant for all sufficiently large \(T\) at the chosen \(h\). Use \(NP_{\rm col}\) in (21): the diagonal \(N2^{-N_T}\le1\) on \(E\) and the one-sided ballot convolution used in §6.2 (now the unreflected walk) bounds \(\mathbb E[\mathbf1_F\sum_{j<T}2^{-S_j}]\) by \(C(T+1)^{-1/2}\). Thus (c) holds. Section 5 then gives a good event with \(D_n\ge\delta\) and probability \(\gg(T+1)^{-1/2}\); no rate tilt is required. Relative transfer preserves it and gives the desired critical lower for all moments and the fixed-density event. This agrees with and credits the preceding critical-only proof.

For \(\lambda>1\), take \(\nu=\lambda\) and \(E\) all of the count space. Conditions (a)–(b) are immediate. Choose \(0<a<1\) with
\[
 \mathbb E2^{-a(Z_1-1)}<1,
\]
using the strictly positive mean of the increment. In (21) the diagonal term is \(M2^{-S_T}\), and the sum has indices \(j=0,\ldots,T-1\). As in (24) but now with the positive-drift sign, conditional Jensen gives
\[
 \mathbb E[(NP_{\rm col})^a]
 \le C\left(M^a\mathbb E2^{-aS_T}
          +\sum_{j=0}^{T-1}\mathbb E2^{-aS_j}\right)
 \le C_M .
\]
That is a fixed constant, so (c) holds via Markov. The good event has constant positive probability and \(D_n\ge\delta>0\) as before; (7)–(9) transfer it with no tilt. This proves the supercritical conclusion. The probability of high coverage may behave differently with larger target fractions; only existence of a fixed positive fraction is claimed.

The proof throughout shows the exact moment orders (2)–(3) and the stated fixed-density event orders. Specifically, the logarithmic powers arise from a final-minimum survival event at \(q=q_*\) and a positive bridge closing at zero above the transition, not from an unidentified logarithmic error. The full relative lower transfer, using a fixed \(M\), is also why the powers of \(\log n\) are not degraded by a growing cutoff. This completes the theorem.

## References and priority scope

[Green] Ben Green, *100 open problems*, 2025 update, p. 41 Problem 87 related critical random logarithmic model, https://people.maths.ox.ac.uk/greenbj/papers/open-problems.pdf . The exact positive constant in that model's expected density remains outside this proof.

[EFG] Sean Eberhard, Kevin Ford, Ben Green, *Permutations fixing a k-set*, arXiv:1507.04465, IMRN 2016, 6731, https://arxiv.org/abs/1507.04465 . It establishes the uniform fixed-set order; by the classical Poisson cycle limit, it gives the order of \(P(k\in\Sigma(A))\) for independent Poisson site mean \(1/i\). Summing over \(k\le n\) and dividing by \(n\) already gives the \(q=1,\lambda=b\) Poisson case of (3). This antecedent is explicit.

[GS] Ben Green and Mehtaab Sawhney, *The proportion of permutations fixing a k-set*, arXiv:2604.28116v1, https://arxiv.org/html/2604.28116v1 . Theorem 1.1 gives the stronger log-periodic asymptotic for that same fixed-target Poisson model, and §2 Equation (2.1) explicitly identifies the site-wise Poisson law of mean \(1/i\). Proposition 8.1(3), Lemma 8.5 (8.10), Appendix A.3 (A.12) provide exactly the two rate-one random walks and ballot estimates (10)–(12). Their Proposition 1.4 describes the critical lower measure for a distinct auxiliary normalized support statistic, not the complete density moment phase stated here.

[B] Charles Burnette, *Invariant subsets and invariable generation of Ewens random permutations and cyclations*, arXiv:2611.41875v1, November 30, 2026, https://arxiv.org/html/2611.41875v1 . Theorem B and Table 1 give the exact first-moment fixed-target phase for all Ewens parameters; in particular the thresholds \(\theta_c=1/(2\log2)\), \(\lambda_0=1/\log2\) become our \(\lambda=1/2,1\) at \(q=1\). The exponent \(D(\theta)+1-\theta\) there is exactly \(I/b\) in our notation. Lemma 4.18, equations (4.14)–(4.16), proves the expected Poisson full-support bound in the upper range, with its first maximum cut equivalent to our reversed first minimum, and count-weighted ballot estimates. Lemma 4.19 (4.17) is precisely the reversed-bin collision estimate underlying (21). Lemma 4.20 proves the corresponding large Poisson support and bounded-span event for \(\theta>\theta_c\), by pinned/unpinned paths and the exact bin likelihood. These actual results and proof ingredients are credited as prior; our contribution is their all-real-positive-\(q\) phase refinement, including tilted relative collision in the unsaturated region, the moving moment boundary, and the multiplicative Bernoulli comparison with finite fixed cutoff and perturbations. Burnette's exact first mean plus fixed-density event directly imply the positive integer (indeed \(q\ge1\)) moments when \(\lambda>1/2\) in the Poisson model; no priority for those immediate consequences is asserted.

[PPR] Robin Pemantle, Yuval Peres and Igor Rivin, *Four random permutations conjugated by an adversary generate \(S_n\) with high probability*, https://www2.math.upenn.edu/~pemantle/papers/sumsets.pdf . Their Poisson integer multisets, quenched/annealed fixed-target estimates and common-sum intersection theorem are antecedents on a related problem. The complete all-moment bounded interval density assertion (3) is not attributed to them.

[FGK] Kevin Ford, Ben Green, Dimitris Koukoulopoulos, *Equal sums in random sets and the concentration of divisors*, Invent. Math. 232 (2023), 1027–1160, https://doi.org/10.1007/s00222-022-01177-y . Their random logarithmic set has independent inclusion probabilities \(1/i\); the question studied is equal-subsum multiplicity on moving intervals, with applications to divisor clustering, not our normalized distinct-support density moments.

[Parent] *Sharp all-moment density order for critical random logarithmic subset sums* (January 2, 2027), immutable proof https://github.com/blakestone-x/math/blob/24b922a8815739b265b83645edbbc771d8c7addb/Probability/GreenSawhney-ErdosRenyi-CriticalRandomLogarithmicSubsumDensity-SharpAllPositiveMomentOrder-BallotCollision-Problem87-20270102/proof.md. Provides the independent critical-only result, the exact first-differing-bin collision proof, and the relative reason the first-moment order in Green's related model is sharp. The present argument is a discrete integer analogue of our earlier continuous Poisson–Dirichlet subsum sausage moment phase, not an additional proof of the continuous model; the relative transfer and the treatment of lattice mark collisions are the new elements.

Direct prior/topic checks covered Green's literal model and GS actual primary, EFG fixed-target, PPR common-sum intersections, FGK equal-subsum multiplicities and recent sources. Own complete canonical subtrees at 706a1a7f55a07c0d8c5207da300250a3aaf583c6 were screened for random logarithmic/lacunary and random subset-sum, Sawhney and moment aliases, including our earlier Green–Sawhney lower-measure study and continuous PD papers; those are distinct. Fresh current external WRS (14,045 records) and AIRR (5,377 records) scans at 11:23 UTC January 2, 2027 returned no exact matches to the full positive moment phase. A later targeted Ewens-title search located the important exact Burnette antecedent [B]; its full primary text was reopened and has now been explicitly credited in the body and references. Three independent internal cold mathematical audits (director, comb, discovery) reconstructed sitewise Bernoulli versus distinct marked Poisson relative likelihood, sum of bin corrections, independent superposition upper, rare negative-drift survival-ratio count moments, first-minimum decomposition, tilted relative collision budgets, reflected survival and centered bridge factorial biases, and fixed-cutoff rare-event transfer. All found no gap under the stated precise Green–Sawhney walk inputs. The upper and lower powers and logarithmic factors were checked in every regime. No classical first-moment fixed-target priority, nor first Poisson reverse-bin ballot/collision method, is asserted. No claim of external peer review or Lean formalization.
