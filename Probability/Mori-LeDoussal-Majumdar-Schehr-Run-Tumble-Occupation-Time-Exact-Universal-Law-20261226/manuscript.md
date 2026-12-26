# A continuous-time Sparre Andersen identity for ballistic random flights: exact occupation-time universality

Independently internally audited mathematical proof, 26 December 2026. Source: F. Mori, P. Le Doussal, S. N. Majumdar and G. Schehr, *Universal properties of a run-and-tumble particle in arbitrary dimension*, Phys. Rev. E 102 (2020), 042133, DOI 10.1103/PhysRevE.102.042133, arXiv:2006.06989, §VI printed p.31. They explicitly ask for an analytical proof of the observed dimension independence of the occupation time of the projected run-and-tumble particle. The one-dimensional formula is due to Singh–Kundu (2019), and the arbitrary-dimension maximum-time formula is due to the source authors. A 2023 lecture by Schehr already lists occupation time among universal observables, without giving a proof or a specific later source. This manuscript gives an independent explicit mathematical proof and a stronger conditional law; no priority claim that nobody has proved it since, and independent internal mathematical audits passed, no external review or formal verification.

## 1. Statement

Let \(X(t)\) start at zero on the real line. Its velocity is piecewise constant, initially drawn from a probability law \(\rho\) on \(\mathbb R\setminus\{0\}\), and independently redrawn from the same law at events of an independent Poisson process of rate \(\gamma>0\). Write
\[
A_t=\int_0^t\mathbf1_{\{X(s)>0\}}\,ds,\qquad
M_t=\min\{s\in[0,t]:X(s)=\max_{0\le u\le t}X(u)\}.
\]
Let \(m=1+\#\{\text{redraw events in }(0,t)\}\), counting the last truncated segment and counting redraws even if the velocity is unchanged. Define
\[
q_k={2k\choose k}4^{-k}\qquad(k\ge0).
\]

**Theorem 1.** For every t>0 and m≥1, if \(\rho\) is symmetric, the conditional fraction \(A_t/t\) given m has exactly the mixture
\[
\sum_{k=0}^{m}q_k q_{m-k}\,\operatorname{Beta}(k,m-k).
\tag{1}
\]
The conventions at k=0,m are the point masses at 0 and 1 respectively. In fact \(A_t\) and \(M_t\) have the same conditional distribution for **any** nonzero velocity law \(\rho\), symmetric or asymmetric, with no moment condition. The same equality holds more generally in the fixed-m uniform-simplex model with exchangeable (possibly dependent) nonzero velocities independent of the durations, though the specific universal weights in (1) require symmetric iid velocities.

**Theorem 2.** In the symmetric Poisson-redraw model the full occupation law, unconditionally, is independent of \(\rho\). Put
\[
S_\gamma(s)=\frac12 e^{-\gamma s/2}\big[I_0(\gamma s/2)+I_1(\gamma s/2)\big],
\quad s\ge0,
\]
where I_0,I_1 are modified Bessel functions. The law of A_t is
\[
\mathbb P(A_t\in da)=S_\gamma(t)(\delta_0+\delta_t)(da)
+\gamma\,\mathbf1_{0<a<t}S_\gamma(a)S_\gamma(t-a)\,da.
\tag{2}
\]
Its double Laplace transform is
\[
\int_0^\infty e^{-st}\mathbb E e^{-uA_t}\,dt
=\frac1\gamma\left[\sqrt{\frac{(s+\gamma+u)(s+\gamma)}{s(s+u)}}-1\right],
\quad s>0,\ u\ge0. \tag{3}
\]
For the occupation fraction, push (2) forward by division by t (the density becomes \(t\gamma S_\gamma(tx)S_\gamma(t(1-x))\) for \(0<x<1\)). The law is exactly the known arbitrary-dimensional maximum-time law, now proved to equal the occupation law.

In particular the source's standard instantaneous-tumbling (IT) model in every dimension \(d\ge1\), started at the origin, with iid isotropic directions, independent iid positive finite speeds and exponential runs of rate \(\gamma\), satisfies the theorem. The projected velocity is symmetric and almost surely nonzero: in d=1 the direction selects sign ±, and for d≥2 a fixed equatorial section has spherical measure zero. No finite speed moment is needed. We exclude a mass at zero projected velocity; the strict-positive occupation convention would then require treating ties and resting intervals separately and the same universal symmetric weights need not hold.

## 2. A sign-dependent change of spatial variable

Fix m≥1 and a deterministic ordered vector \(v=(v_1,\ldots,v_m)\) of nonzero finite velocities. For durations \(\tau_i>0\), let
\[
t=\sum_{i=1}^m\tau_i,\qquad x_i=\sum_{j=1}^i v_j\tau_j,\quad x_0=0.
\]
The path linearly joins the endpoints over these durations. Let \(A(\tau,v)\) be its time strictly above zero and let \(B(\tau,v)=t-A(\tau,v)\) be its time below zero (the two sum to t because no segment is horizontal and there are only finitely many zero instants).

Fix positive real a,b and introduce the continuous strictly increasing piecewise linear bijection of the line
\[
g(x)=\begin{cases}ax,&x\ge0,\\ bx,&x<0.\end{cases}
\]
Define transformed durations
\[
\theta_i=\frac{g(x_i)-g(x_{i-1})}{v_i},\qquad 1\le i\le m.\tag{4}
\]
Each is positive since g strictly preserves the sign of endpoint differences. Conversely if \(\theta_i>0\) are prescribed, put \(y_i=\sum_{j\le i}v_j\theta_j\), reconstruct \(x_i=g^{-1}(y_i)\), and \(\tau_i=(x_i-x_{i-1})/v_i>0\). Thus (4) is a bijection of the whole open positive orthant, including all sign-pattern chambers and their boundaries.

Along the ith linear segment,
\[
(g(x_i)-g(x_{i-1}))/v_i
=a\,(\text{positive time in segment i})+b\,(\text{negative time in segment i}),
\]
by integrating the almost-everywhere chain rule for g along the segment. Hence
\[
\sum_i\theta_i=aA(\tau,v)+bB(\tau,v).\tag{5}
\]
The mapping (4) is piecewise linear, with finitely many chambers defined by the signs of \(x_1,\ldots,x_m\), and scales the endpoint coordinates by a or b accordingly. For fixed v all endpoint zero equations define Lebesgue-null hyperplanes (their last coefficient \(v_i\) is nonzero). In duration coordinates the Jacobian is triangular, its ith diagonal derivative equal to \(g'(x_i)\). Let \(K=\#\{i:x_i>0\}\); signs of x_i and the transformed endpoints y_i agree. Thus its absolute determinant is \(a^K b^{m-K}\), positive on each full-dimensional chamber. One can also see this by factoring through endpoint coordinates, whose two changes of linear coordinates have determinant product \(\prod_i v_i\) and its reciprocal. The chamberwise change-of-variables theorem is therefore applicable without any differentiability assumption at the null walls.

By (4)–(5),
\[
\int_{\mathbb R_{>0}^m}e^{-aA(\tau,v)-bB(\tau,v)}\,d\tau
=\int_{\mathbb R_{>0}^m}e^{-\sum_i\theta_i}
    a^{-K(\theta,v)} b^{-(m-K(\theta,v))}\,d\theta
\tag{6}
\]
where \(K(\theta,v)=\#\{i:\sum_{j\le i}v_j\theta_j>0\}\). This is an exact identity for each deterministic nonzero velocity list, independent of symmetry and exchangeability. All integrals are finite, bounded by \(\min(a,b)^{-m}\). Averaging over any nonzero velocity vector is allowed by Tonelli.

In particular, if the durations on the left are independent rate-one exponentials, independent of the velocity vector, their density is \(e^{-\sum\tau_i}=e^{-A-B}\). Substituting \(a=1+s,b=1+u\) gives their joint occupation transform:
\[
\mathbb E e^{-sA-uB}
=\sum_{k=0}^m p_{m,k}(1+s)^{-k}(1+u)^{-(m-k)}, \qquad
p_{m,k}=\mathbb P(K=k),\quad s,u\ge0,\tag{7}
\]
where K on the right counts positive partial sums of \(V_iE_i\), with \(E_i\) iid rate-one exponentials independent of the same velocity vector. This shows that \((A,B)\) has the mixture law of a pair of independent gamma variables of shapes k and m−k and common rate one, with mixing probability \(p_{m,k}\); shape zero means a constant zero. Joint Laplace transform uniqueness for nonnegative random vectors justifies equality of laws.

## 3. Maximum time and the discrete equivalence principle

We next identify the corresponding maximum time. For a fixed nonzero velocity list and duration vector outside null hyperplanes of equal distinct endpoint values, let \(J\in\{0,\ldots,m\}\) be the unique maximizing endpoint index of the linearly interpolated path. This maximum occurs at a vertex because every slope is nonzero; endpoint differences between any two distinct vertices are nontrivial linear forms in durations for fixed v. Let \(M=\sum_{i\le J}\tau_i\), with empty sum zero. On the region J=k, transform the first k durations by multiplying by a, and the remaining m−k by b. This preserves the region J=k: the comparison of the maximum endpoint to any earlier one uses only a suffix sum of the first k increments and is multiplied by a; comparison to any later one uses only a prefix sum of the remaining increments and is multiplied by b. The mapping is bijective within that region, with positive Jacobian \(a^k b^{m-k}\). Therefore
\[
\mathbb E e^{-sM-u(t-M)}
=\sum_{k=0}^m p'_{m,k}(1+s)^{-k}(1+u)^{-(m-k)},\tag{8}
\]
for independent exponential durations, where \(p'_{m,k}=\mathbb P(J=k)\) in that model. This uses precisely the same chamberwise integration as §2, now splitting by maximizing endpoint.

We give a self-contained classical Sparre Andersen discrete equivalence argument. For a list of labeled increments no nonempty subcollection of which sums to zero, let \(S_i\) be their successive partial sums. Collect increments whose endpoint \(S_i\) is positive in their original order into list P, and increments whose endpoint is negative in their original order into list N. All nonempty prefixes of P have positive sums, and all nonempty prefixes of N have negative sums. This is proved inductively: at a positive original endpoint the cumulative negative list has nonpositive sum, so the positive cumulative sum is positive; at a negative endpoint the cumulative positive list has nonnegative sum, so the negative cumulative sum is negative. At every addition the opposite list stays unchanged.

Rearrange into reversed P followed by N (while preserving labels). Its unique maximal partial sum occurs at the boundary between the lists, since each suffix of reversed P is a positive prefix of P, and each nonempty prefix of N is negative. Thus the index of its maximum equals the original number of positive endpoints K.

The map is a bijection on permutations of the labeled increments. Given an output list, identify its unique maximum boundary, reverse the prefix to recover P, keep the suffix as N. The sign of the total remaining original increment sum determines which list contained the last original increment: if positive, it is the last member of P; if negative, the last member of N. Remove that increment, and repeat until empty. This procedure never fails: if P were empty while the nonempty remaining total were positive, the remaining N would be a nonempty negative-prefix sum, contradiction; the case of empty N is symmetric. Every nonempty remaining total is nonzero by hypothesis. At each backward step the sign used is precisely that of the endpoint at this position in the reconstructed list. Thus it inverts the original rearrangement. This proves the classical equivalence of positive endpoint count and maximum index under a uniformly randomized permutation.

For \(V_i E_i\), conditional on the nonzero vector V, the independent continuous exponential E_i imply every nonempty subset sum is nonzero almost surely (condition on all but one term), for the finitely many subsets. If the velocity vector is exchangeable and independent of the E_i, the increments \(V_i E_i\) are exchangeable. Their law is invariant under the deterministic permutation bijection just described: for any realized labeled list, averaging over an independent uniform permutation gives identical count distributions for K and J after applying the bijection. Equivalently average the finite permutation equality under exchangeability. Hence \(p_{m,k}=p'_{m,k}\). Equations (7)–(8) prove equality in distribution of \((A,t-A)\) and \((M,t-M)\) for the exponential-duration model, including asymmetric iid slopes and the stated exchangeable generalization.

If \(V_i\) are iid and symmetric, the increments \(V_iE_i\) are iid, continuous, symmetric. Let \(\widetilde q_j\) denote probability that the first j partial sums of such a random walk are all strictly positive, with \(\widetilde q_0=1\). By reversing the order of the first k increments, the condition that endpoint k strictly exceeds all earlier endpoints is a positive-partial-sum event of length k. That it exceeds all later endpoints is a negative-partial-sum event of length m−k on disjoint independent increments. By symmetry its probability is \(\widetilde q_{m-k}\). Thus \(\mathbb P(J=k)=\widetilde q_k\widetilde q_{m-k}\) and summing over k gives \(\sum_{k=0}^m\widetilde q_k\widetilde q_{m-k}=1\) for each m≥0. The generating series with constant one consequently has square \((1-z)^{-1}\) and is \((1-z)^{-1/2}\). Its coefficients are \(q_k=\binom{2k}{k}/4^k\). This is the familiar symmetric Sparre Andersen formula, now obtained from uniqueness of the discrete maximum and normalization once the equivalence is established.

## 4. Conditional fixed total time and segment count

For m rate-one exponential durations \(E_1,\ldots,E_m\) independent of V, their total \(\mathcal T=\sum E_i\) is Gamma(m,1), independent of the proportions \((E_i/\mathcal T)\), which have the uniform Dirichlet(1,…,1) distribution on the unit simplex. This follows by the elementary simplex change of variables with density \(e^{-\mathcal T}\mathcal T^{m-1}\) times uniform Lebesgue in the first m−1 normalized coordinates. For m=1 the proportion equals one.

Scaling all durations by a common positive factor scales the occupation time and maximum time by the same factor: the spatial path is correspondingly scaled, endpoint signs unchanged, and both time statistics scale linearly. Thus their fractions depend only on the normalized durations and V. In the gamma mixture (7), each mixing component has total Gamma(m,1) and independent fraction Beta(k,m−k). At k=0,m this fraction is deterministically 0 or 1. Consequently the distribution of A/\(\mathcal T\), in the uniform simplex model, is exactly the mixture of these beta laws with weights \(p_{m,k}\). Equality with M/\(\mathcal T\) follows from (8) or the joint equality established in §3. For symmetric iid slopes the weights are \(q_kq_{m-k}\), proving (1). This argument is also an exact direct conditional statement for every positive deterministic total t, not merely for almost every t: replace the normalized duration vector by t times itself, using the scaling identity.

In the Poisson-redraw model at deterministic time t, conditional on m−1 events the ordered event times are the order statistics of m−1 independent uniform times on (0,t), independent of iid velocities. Thus the m durations have precisely the uniform simplex law just proved. This proves Theorem 1, including the conditional count and the exchangeable generalization in the fixed-count model. Even if the velocity is reselected to the same value, internal events can still be counted and no strict endpoint tie arises almost surely, since all durations have an absolutely continuous simplex law and the preceding argument uses independent unnormalized exponential durations.

## 5. Poisson mixture, explicit law, and rate conventions

Set \(G(x)=\sum_{j=0}^\infty q_j x^j/j!\). The integral formula \(q_j=\pi^{-1}\int_0^\pi((1+\cos\theta)/2)^j\,d\theta\), obtained from the elementary Wallis integral or beta integral, gives
\[
G(x)=e^{x/2}I_0(x/2),\qquad
G'(x)=\frac12 e^{x/2}\big[I_0(x/2)+I_1(x/2)\big].
\]
The series/integral interchange is absolutely convergent on bounded x. As \(m-1\sim\operatorname{Poi}(\gamma t)\), the probability of each atom 0 and t from (1) is
\[
e^{-\gamma t}\sum_{m\ge1}\frac{(\gamma t)^{m-1}}{(m-1)!}q_m
=e^{-\gamma t}G'(\gamma t)=S_\gamma(t).
\]
For \(0<a<t\), the scaled Beta(k,l) density with k,l≥1, k+l=m is \((m-1)!a^{k-1}(t-a)^{l-1}/[(k-1)!(l-1)!t^{m-1}]\). Multiplying by the Poisson weight and \(q_kq_l\) and summing nonnegative terms yields
\[
\begin{split}
\gamma e^{-\gamma t}
\sum_{k,l\ge1} q_kq_l
\frac{(\gamma a)^{k-1}(\gamma(t-a))^{l-1}}{(k-1)!(l-1)!}
&=\gamma e^{-\gamma t}G'(\gamma a)G'(\gamma(t-a))\\
&=\gamma S_\gamma(a)S_\gamma(t-a).
\end{split}
\]
This proves (2), with all atoms accounted for. In particular normalization follows already from conditional mixture probabilities; there are no other singular components.

Alternatively the unnormalized joint-duration integral (6) immediately gives the double Laplace transform. For each m the Poisson path measure at fixed t has ordered-time density \(\gamma^{m-1}e^{-\gamma t}\) on its simplex; integrating over t gives ordinary m-dimensional Lebesgue measure in the positive duration orthant. With \(a=s+\gamma+u,\ b=s+\gamma\), the transform equals
\[
\begin{split}
\sum_{m\ge1}\gamma^{m-1}
  \sum_{k=0}^m q_kq_{m-k} a^{-k}b^{-(m-k)}
&=\gamma^{-1}\left[
\left(\sum_{k\ge0}q_k(\gamma/a)^k\right)
\left(\sum_{l\ge0}q_l(\gamma/b)^l\right)-1\right]\\
&=\gamma^{-1}\left[(1-\gamma/a)^{-1/2}(1-\gamma/b)^{-1/2}-1\right],
\end{split}
\]
where the series converge since s>0, u≥0. This is (3).

For d=1 and fixed speed, velocity redraws at rate γ select each sign independently with probability 1/2; actual sign reversals therefore occur at rate γ/2, with equal initial signs. That is the telegraph model of Singh–Kundu with their flip rate equal to γ/2. Their Eq.(41) gives the same residence-time distribution as their time-of-maximum law, in their rate convention \(h(t)=e^{-\gamma_{\rm flip} t}[I_0(\gamma_{\rm flip}t)+I_1(\gamma_{\rm flip}t)]\), endpoint mass \(h(t)/2\), density \(\gamma_{\rm flip} h(a)h(t-a)/2\). Substituting \(\gamma_{\rm flip}=\gamma/2\) is exactly (2). Thus d=1 is recovered with the required factor-of-two conversion, not rediscovered under different notation. This proof is a direct positive-level transform of the ballistic path measure and extends it to all projected nonzero symmetric iid velocities, as well as equality with maximum time in asymmetric and exchangeable settings.

## 6. Scope, attribution, and priority

- Mori, Le Doussal, Majumdar and Schehr, *Universal properties of a run-and-tumble particle in arbitrary dimension*, Phys. Rev. E 102 (2020), 042133, https://doi.org/10.1103/PhysRevE.102.042133 ; arXiv https://arxiv.org/abs/2006.06989 ; §VI p.31 in https://arxiv.org/pdf/2006.06989, explicit statement of observed dimension independence of occupation time and analytical open problem. Section III is the instantaneous-tumbling model. Their known maximum-time, survival, and record universality results are credited. Their conclusion also discusses more general symmetric conditional displacement laws, which may include dynamics within a flight not linear in time. The transform here applies to straight ballistic projected paths with uniform simplex durations; no claim about arbitrary nonlinear within-flight dynamics, nonexponential times, resting phases, external force changing projected velocity during each flight, or a joint law of maximum and occupation times.
- P. Singh and A. Kundu, *Generalised 'Arcsine' laws for run-and-tumble particle in one dimension*, J. Stat. Mech. (2019) 083205, https://doi.org/10.1088/1742-5468/ab3283 ; https://arxiv.org/abs/1906.09442 ; §5 and Eq.(41), exact one-dimensional residence time distribution and equality with time maximum for equal initial sign probabilities. This is the source's reference [45], explicitly recovered above.
- G. Schehr, *First-passage properties of persistent random walks/run-and-tumble particles*, Japan–France joint seminar, Kyoto, 13–16 December 2023, https://www2.yukawa.kyoto-u.ac.jp/~japan-france/slide/Schehr.pdf (title page date; final conclusion includes occupation time in the list of universal observables). This is a prior announcement of the universal property and is explicitly credited. The slides cite the 2020 PRL/PRE and develop survival results; they do not supply an analytical occupation-time proof or a specific later reference for it. We do not infer an unpublished priority claim, nor claim to be the first to prove it from this search.
- The discrete positive-count versus maximum-index equivalence and the symmetric survival coefficient are classical Sparre Andersen (1953–54), e.g. *On the fluctuations of sums of random variables*, Math. Scand. 1 (1953), 263–285, and continuation Math. Scand. 2 (1954), 194–222. The elementary permutation proof in §3 is included to make the reduction self-contained, not as a new discrete result.
- Nearby literature on resetting (e.g. Bressloff 2020), telegraph models, local time/occupation large deviations, and later RTP physics is distinct from the proof of the standard finite-time arbitrary-dimensional occupation law.

Conventional prior searches on 26 December 2026 included source ID and title, occupation time together with run-and-tumble arbitrary dimension, universality and Sparre Andersen, exchangeable random flights and time of maximum, and 2026 later works. They found the 2019 one-dimensional proof, source's numerical assertion, and the 2023 Schehr lecture summary, but no later analytical proof of this general conditional beta-mixture or sign-dependent spatial Jacobian identity. Repo search for arXiv:2006.06989 returned no hit. This is a limited conventional literature gate, not an exhaustive archive search or external originality guarantee. The correct claim is an independent exact analytical proof of the 2020 question (subsequently announced property), with the strengthened conditional law and general ballistic equivalence, not priority over the source authors.
