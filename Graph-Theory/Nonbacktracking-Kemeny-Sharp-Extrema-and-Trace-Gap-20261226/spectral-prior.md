# Prior check for the two relaxation times

26 December 2026 · Here $P$ is the transition matrix on arcs, $L=I-P$, and $R$ reverses arcs. The pure nonbacktracking endpoint is $s=0$. The simple random walk endpoint is $s=1$. The theorem numbers below refer to the linked arXiv versions.

## Which gap is measured?

* Sourav Chatterjee, [Spectral gap of nonreversible Markov chains](https://doi.org/10.1214/25-AAP2183), [arXiv:2310.10876v3](https://arxiv.org/abs/2310.10876v3), Definition 1.1, defines the gap by the second-smallest singular value of $L$ in stationary $L^2$, and the relaxation time by its reciprocal. The arc measure here is uniform. This is a singular value of the generator. Singular values of the one-step transition answer a different question.
* Andreas Eberle and Francis Lörler, [Relaxation times of non-reversible Markov processes](https://arxiv.org/abs/2607.10801v2), Definition 2, equations (4)–(6), separate the real-part gap, the additive symmetrization gap and the singular value gap. For the continuous-time generator $P-I$, the first is precisely $\min_{\lambda\ne1}\operatorname{Re}(1-\lambda)$. Its inverse describes the asymptotic decay scale. One should distinguish this from a bound on finite-time mixing, especially for nonnormal matrices. See also Ruochuan Xu, [Singular-value gap of nonreversible Markov processes](https://arxiv.org/abs/2606.01683v1), for the connection to solving the Poisson equation.

## What is known for the normalized nonbacktracking matrix?

* Jürgen Jost, Raffaella Mulas and Leo Torres, [Spectral theory of the non-backtracking Laplacian for graphs](https://doi.org/10.1016/j.disc.2023.113536), [arXiv:2203.10824v2](https://arxiv.org/abs/2203.10824v2), Theorem 3.9, prove $L^*=RLR$ and $f^*Rf=0$ for an eigenvector with nonreal eigenvalue at $s=0$. Their Theorem 5.5 propagates a specific mode along a cycle with one branch vertex.
* Raffaella Mulas and Leo Torres, [The real eigenvalues of the non-backtracking Laplacian](https://arxiv.org/abs/2611.02194v1), §2, equation (4) and Lemma 2.1, also use the symmetric operator $H=RP$ and $HL=L^*H$ at $s=0$. Their Theorem 4.1 bounds how many eigenvalues are real. The same symmetry is reviewed in Abiad, Mulas and Torres, [An Alon–Boppana bound and degree bounds for the non-backtracking Laplacian](https://arxiv.org/abs/2612.15756v1), Lemma 3. Their Theorems 1 and 2 concern distance from **one** in the spectrum of $L$, equivalently modulus in the spectrum of $P$.
* Mulas, Zhang and Zucal, [There is no going back](https://doi.org/10.1016/j.laa.2023.10.014), [arXiv:2303.00373v2](https://arxiv.org/abs/2303.00373v2), §§6–7, already study singular values of $L$. Theorem 7.6 gives $\sigma_2(L)\le |1-\lambda|$ for $\lambda\ne1$ in the spectrum of $P$, with singular values ordered increasingly. This inequality alone does not give a comparable lower bound for $1-\operatorname{Re}\lambda$ on nonreal modes.
* Mark Kempton, [arXiv:1603.05553](https://arxiv.org/abs/1603.05553), Theorems 4–6, gives a weighted Ihara formula and explicit regular and biregular spectra. Nalini Anantharaman, [arXiv:1703.03852](https://arxiv.org/abs/1703.03852), Theorem 1.1, controls the contraction of the two-step walk given an ordinary absolute gap and minimum degree at least three. Cioabă and Xu, [arXiv:1506.01419](https://arxiv.org/abs/1506.01419), Theorem 1.2, study mixing rates including the regular-graph version of partial backtracking.

The reversal pairing and the symmetric star operator therefore have clear precedents. The distinction in the proposed application is the quantitative exclusion of nonreal modes near one, uniformly even with degree-two paths, combined with control of the inverse norm. The order $n^{-2}$ is necessary uniformly. At $s=0$, replace each edge of $K_4$ by a path of length $\ell\ge3$. Each oriented arc has a position modulo $\ell$ measured from the branch vertex at its tail end of the path. Every allowed transition advances that position by one. Thus $\exp(2\pi i/\ell)$ occurs, and $n=6\ell-2$.

## The ordinary endpoint

Aksoy, Chung, Tait and Tobin, [The maximum relaxation time of a random walk](https://doi.org/10.1016/j.aam.2018.07.002), [arXiv:1804.05500v2](https://arxiv.org/abs/1804.05500v2), Theorem 4, prove the minimum ordinary normalized Laplacian gap is asymptotic to $54/n^3$ over all connected simple graphs. Their double-kite witnesses lie in the present graph class for large orders.

The quadratic remainder at this endpoint is already accessible from their estimates. With $a,b$ the counts on the two sign sides off the extremal path and $c$ its vertex count, §3 Claim 2 and Lemma 1 give the maximizing relaxation time at most $c\sqrt{(a^2+9n)(b^2+9n)}/2$ with $a+b+c=n$. The known cubic lower bound forces all three sizes to be $\Omega(n)$. Expansion gives $abc/2+O(n^2)\le n^3/54+O(n^2)$. For the lower estimate put opposite unit values on equal cliques of order $k=\lfloor n/3\rfloor$ and interpolate linearly on the joining path. Its Rayleigh quotient gives relaxation time at least $2k(k-1)(n+1-2k)/4$.

At $s=1$ the arc and vertex quantities are easily compared. Let $U,V$ lift vertex functions by head and tail respectively, as isometries from degree-stationary vertex space to uniform arc space. Then $P=UV^*$ and $V^*U$ is the ordinary transition. On centered spaces,
$$
(I-P)^{-1}=I+U(I-V^*U)^{-1}V^* .
$$
Thus the arc singular relaxation time differs from the ordinary one by at most one. The extra zero eigenvalues of the arc transition only add the candidate one to the continuous-time inverse gap. No novelty is claimed for the ordinary leading constant or its elementary transfer to arcs.

## Scope

I checked primary texts, OpenAlex and Semantic Scholar citation lists for the Aksoy–Chung–Tait–Tobin, Chatterjee, Jost–Mulas–Torres and Mulas–Zhang–Zucal papers, and searches in arXiv, Crossref, DataCite and OpenAlex with normalized and nonbacktracking Laplacian, relaxation time, spectral gap, singular value, mixing rate and irregular spectrum terminology. Some search requests were rate-limited. I found no earlier statement of the two extremal laws over this graph class for $s<1$, or of the uniform nonreal separation bound. This is a provisional comparison.
