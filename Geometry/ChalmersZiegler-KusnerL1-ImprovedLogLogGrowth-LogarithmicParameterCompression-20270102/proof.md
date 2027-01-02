# A larger superlinear lower bound for \(\ell_1\) equilateral dimension

**Candidate for independent audit, 2027-01-02.**

The recent construction of Logan R. Chalmers and Aran S. Ziegler, *Kusner's conjecture is false for \(p=1\): Equilateral sets beyond every linear bound*, arXiv:2612.20038v1, December 12, 2026, https://arxiv.org/html/2612.20038v1, proves that the equilateral dimension \(e(\ell_1^d)\) exceeds every constant multiple of \(d\) for arbitrarily large \(d\). The quantitative bound in their Section 5 is \(e(\ell_1^d)\ge c d\sqrt{\log\log d}\) for infinitely many \(d\). They explicitly ask how close the \(O(d\log d)\) upper bound is to the truth.

**Theorem.** There is an absolute \(c>0\) such that
\[
              e(\ell_1^d)\ \ge\
       c\,d\,\frac{\log\log d}{\log\log\log d}
 \tag{1}
\]
for infinitely many arbitrarily large integer dimensions \(d\). The same lower bound holds for the equilateral number of the \(d\)-dimensional torus with the sum of cyclic distances.

This is a parameter compression of the exact Chalmers–Ziegler construction, not a claim of the original disproof, their equalization method, or their Lean formalization. The only new ingredient needed for (1) is that their auxiliary binary dimension \(j=2k+2\) can be logarithmic rather than linear in the number of nested cuts \(k\). We explicitly check every inequality and each use of this parameter in their proof. To make the construction and dependence reproducible, we restate the nested-cut part with the altered parameters and invoke their exact published equalization Proposition 2.2 without modification.

## 1. Exact parameters

Let \(r\) be a positive integer. In the notation of the source, take the same constants
\[
 B=2^{10},\qquad C=16B^2=2^{24},\qquad k=16rC.
\]
Replace the source's \(j=2k+2\) by
\[
 j=\left\lceil\log_2(2k^2+k)\right\rceil,\qquad u=2^j,\qquad
 \Lambda=j(k+1),\qquad t_i=16\Lambda+2ji,\qquad s_i=2^{2t_i}
             \quad(0\le i<k).
 \tag{2}
\]
Use exactly their remaining definitions
\[
              m=80\Lambda,\quad Q=2^m,\quad H=Q^2,\quad L=Hu,
              \quad N=Q^3u^k.
 \tag{3}
\]
The comparisons needed in the source are unchanged:
\[
 \begin{gathered}
      u\ge2k^2+k,\quad u\ge k,\quad u\ge C,\quad k\le2^j,\quad j\le\Lambda,\\
      16\Lambda\le t_i\le18\Lambda,\qquad
      2t_i\le 2m<2m+j\le13t_i,\\
      k\max_i s_i^2\le 2^{j+72\Lambda}<Q .
 \end{gathered}
 \tag{4}
\]
Indeed \(k=16rC\ge C\), \(u\ge2k^2+k\) immediately from the ceiling; \(2t_i\le36\Lambda<160\Lambda=2m\) and \(2m+j\le161\Lambda<208\Lambda\le13t_i\). Also \(\max s_i^2\le2^{72\Lambda}\), \(k\le2^j\), and \(j+72\Lambda\le73\Lambda<80\Lambda\). Thus (4) gives exactly the constraints used in the source's display (1), in Lemma 3.1 for the binary projection, in Lemma 3.2 for disjointness, in (4) for its selector-row bound, and at the end of Section 3 for the number of correction coordinates. We will verify below that there is no unmentioned condition requiring \(j\) to be linear in \(k\).

As a result of the change,
\[
                     j=O(\log k),\qquad \log_2 N=3m+jk
                       =240j(k+1)+jk=O(r\log(r+2)).
 \tag{5}
\]
All constants here and below are absolute because \(B,C\) are fixed numerical constants.

## 2. A diagonal character-weight metric with large total weight per coordinate

We use the elementary binary-character and cut identity from Sections 2–3 of Chalmers–Ziegler. If \(\chi_b(x)=(-1)^{b(x)}\) is a binary character on a finite binary vector space, then for nested sets \(S_0\subseteq\cdots\subseteq S_{k-1}\) and positive weights \(w_i\), the coordinate \(f=\sum_i w_i\mathbf1_{S_i}\) has distance
\[
      |f(x)-f(y)|=\sum_i w_i(\mathbf1_{S_i}(x)-\mathbf1_{S_i}(y))^2 .
 \tag{6}
\]
This is because every nonzero indicator difference has the same sign for the given pair of points. We construct the source's \(f_0:V\to\mathbb R^{d_0}\) with exact diagonal metric
\[
  \|f_0(x)-f_0(y)\|_1
              =\sum_{b\in V^*}e_b(\chi_b(x)-\chi_b(y))^2,\qquad
        e_0=0,\quad e_b\in\{0\}\cup\{e>0:e\mid C\},
 \tag{7}
\]
and establish the same \(S=\sum_b e_b\ge4rCd_0\). The construction below is the source's proof of Proposition 2.1, reconstructed with (2). We claim no novelty for this Fourier method.

Let \(F=\mathrm{GF}(Q)\), let \(Z=\mathbb F_2^j\), and put \(W=F^2\times Z\), so \(|W|=L\). For each \(i\), there is a set \(D_i\subset W\) of \(s_i\) points with distinct projections to \(F^2\), and for every nonzero frequency \(a\in W^*\),
\[
          2^{-t_i}\sum_{v\in D_i}\chi_a(v)\in
                     \{0\}\cup\{\pm2^h:0\le h\le10\}.
 \tag{8}
\]
Indeed, with \(t=t_i\) and \(K=\mathrm{GF}(2^t)\), take the \(2^{2t}\) vectors
\((x,y,xy,x^2y,x^4y,\ldots,x^{2^{10}}y)\in K^{13}\).
Project binary-linearly onto \(W\), keeping the \(2t\) bits of \(x,y\) in the first \(2m\) output bits and choosing distinct other input bits for the rest. The inequalities \(2t\le2m<2m+j\le13t\) in (4) make this surjective and guarantee distinct projections. A nonzero output character pulls back to a nonzero binary-linear character, and using a fixed nontrivial trace character on \(K\) its sum over the chosen vectors is
\(\sum_{x,y}(-1)^{\operatorname{Tr}(\alpha x+yP(x))}\) with \(P(x)=\beta+\sum_{h=0}^{10}\gamma_h x^{2^h}\).
Summation in \(y\) gives \(2^t\) times the \(\alpha\)-character sum over the roots of \(P\). If \(P\) is the zero polynomial then the nontriviality forces \(\alpha\ne0\), hence this vanishes. Otherwise the polynomial has at most \(2^{10}\) roots; any nonempty root set is an affine binary subspace since \(P-\beta\) is additive. Its character sum is zero or plus/minus its cardinality, a power of two. This proves (8), including persistence under allowable translations. Note that this proof uses exactly the dimension inequalities in (4), not \(j=2k+2\).

Set \(V=F^3\times Z^k\), with \(|V|=N\). Choose distinct \(c_i\in F\); there are enough by (4). For \(x=(p,q,h,z_0,\ldots,z_{k-1})\in V\), define
\[
  \pi_i(p,q,h)=(p+c_i h,q+c_i^2h),\qquad V_i(x)=(\pi_i(p,q,h),z_i).
\]
Let \(A_i\) be the projection of \(D_i\) to \(F^2\), \(E_i=\pi_i^{-1}(A_i)\) including all free \(Z^k\) coordinates, and \(P_i=V_i^{-1}(D_i)\subset E_i\). We may translate the \(D_i\)'s in their second field-coordinate so that the \(E_i\)'s are pairwise disjoint. In fact for prescribed values \((a,b)\in A_i\), \((a',b')\in A_{i'}\), \(i\ne i'\), common membership requires \(b+b'=(c_i+c_{i'})(a+a')\). Each pair of an old and an incoming point thus excludes one translation in the incoming second coordinate. There are at most \(k\max_i s_i^2<Q\) excluded translations, by (4). This is precisely the source's disjointness estimate.

For \(0\le\ell<k\) let \(S_\ell=P_\ell\cup\bigcup_{i<\ell}E_i\); these are nested because the \(E_i\)'s are disjoint. Embed \(W\) as the common translation subgroup
\[
            T=\{(a,b,0,z,\ldots,z):(a,b,z)\in W\}\subset V.
\]
The defining maps satisfy \(V_i(x+t)=V_i(x)+t'\) when \(t\) corresponds to \(t'\in W\), for all stages \(i\). Put
\[
             f(x)=L^{-1}\sum_{\ell=0}^{k-1}w_\ell\mathbf1_{S_\ell}(x),
             \qquad w_\ell=L^2/s_\ell.
\]
Start with the \(L\) scalar coordinates \(f(x+t)\), \(t\in T\). Normalize Fourier transforms by group cardinality. Orthogonality in \(T\), together with (6), gives their distance
\[
 \sum_{a,b\in V^*\setminus\{0\}}G_{ab}\Delta\chi_a\,\Delta\chi_b,\qquad
 G_{ab}=\mathbf1_{\{a|_T=b|_T\}}\sum_{\ell}w_\ell
                 \widehat{\mathbf1_{S_\ell}}(a)\widehat{\mathbf1_{S_\ell}}(b),
 \tag{9}
\]
where \(\Delta\chi_a=\chi_a(x)-\chi_a(y)\). This is the exact formula (3) of the source.

A nonzero frequency on \(V\) in the Fourier support of an \(E_i\) has the form
\[
                  (a,b,c_i a+c_i^2b,0)
\]
in the three \(F\) frequencies and the \(Z^k\) block. Call such frequencies selectors. Any selector is contained in at most two stages: for a fixed \((a,b,g,0)\) with \((a,b)\ne(0,0)\), the equation \(ac+bc^2=g\) has at most two distinct roots. A main frequency belonging to stage \(i\) has that same field part and a nonzero \(Z^*\)-frequency in the \(i\)-th block alone. Restriction to \(T\) keeps \(a,b\), removes the third field coordinate, and sums the \(Z^*\) parts. Thus no nonzero frequency in a cut's support restricts to zero on \(T\). Main frequencies within a stage restrict distinctly, differ from all selectors, and main frequencies from different stages never occur in the same cut. Hence their rows in (9) are diagonal. The main diagonal entry belonging to the frequency \((a,b,\eta)\in W^*\), \(\eta\ne0\), is
\[
                 \frac1{s_i}\left(\sum_{v\in D_i}
                                  \chi_{(a,b,\eta)}(v)\right)^2
\]
which by (8) is zero or \(4^h\), \(0\le h\le10\), dividing \(C\). Parseval on \(W\) gives total unnormalized squared sums \(Ls_i\); the \(\eta=0\) part is \(Hs_i\) by Parseval on \(F^2\) and distinctness of the projections. Therefore the total weight of the main frequencies at each stage is exactly \(H(u-1)\).

For selectors let \(v_i(a)\) be the normalized character sum on \(A_i\), dividing by \(2^{t_i}\) as in (8), and zero if the selector is outside stage \(i\). Then \(|v_i(a)|\le B\). From the full earlier sets \(E_i\) in a cut, the normalized selector coefficients are
\[
 g_\ell(a)=\frac{L}{2^{t_\ell}}\widehat{\mathbf1_{S_\ell}}(a)
             =v_\ell(a)+\sum_{i<\ell} u2^{t_i-t_\ell}v_i(a).
 \tag{10}
\]
The triangular multiplier matrix in (10) has unit diagonal and each off-diagonal multiplier at most \(1/u\le1/k\), since \(t_\ell-t_i\ge2j\). Hence each of its row and column sums is at most two. Since a selector is in at most two planes, \(\sum_\ell|g_\ell(a)|\le4B\). For a fixed restriction to \(T\), each stage contains at most one selector with that restriction, so the row bound gives \(\sum_{b|_T=a|_T}|g_\ell(b)|\le2B\). Thus every selector row in (9) has absolute row sum at most \(8B^2<C\). The sole growth-spacing condition used here is \(t_\ell-t_i\ge2j\) and \(u\ge k\), both true in (2)/(4).

All remaining mixed terms can be eliminated exactly by the source's sign-coordinate correction, which we describe. For each nonzero \(h'\in V^*\) vanishing on \(T\), the sum of \(G_{ab}\) over pairs \(a+b=h'\) is zero, since each cut indicator squares to itself and its Fourier coefficient at \(h'\) is zero. This follows from the convolution identity for Fourier coefficients; the terms involving frequency zero vanish and all other pairs have equal restrictions to \(T\). Thus nonzero mixed entries of a fixed index sum \(h'\) occur with balancing signs. Pick an unordered pair \(\{a,b\}\) with positive entry and \(\{c,d\}\) with negative entry; they are disjoint since \(a+b=c+d=h'\ne0\). Let \(\xi>0\) be the smaller of the two magnitudes and define the signs
\[
                     q_\pm=\tfrac12(\chi_a-\chi_b\pm(\chi_c+\chi_d)).
\]
The identity \(\chi_a\chi_b=\chi_c\chi_d\) implies exactly one of the grouped terms is nonzero and has absolute value two, hence \(q_\pm\) take only the values \(\pm1\). Adding the two scalar coordinates \(4\xi q_+\), \(4\xi q_-\) contributes
\(\xi[(\Delta\chi_a-\Delta\chi_b)^2+(\Delta\chi_c+\Delta\chi_d)^2]\)
to the distance. This decreases the positive off-diagonal entry by \(\xi\), increases the negative one by \(\xi\), and raises diagonal entries by exactly the decreases in absolute off-diagonal row sums. Repeating eliminates every mixed term, because each step removes at least one unordered entry. The final selector diagonal is its original absolute row sum, hence \(<C\). Adding a sign coordinate \(2(C-\delta_a)\chi_a\) for each selector with corrected diagonal \(\delta_a\) raises this diagonal to \(C\). For \(i<\ell\) the multiplier \(u2^{t_i-t_\ell}\) can be fractional, so the intermediate selector diagonal need not itself be integral before padding. The padding is allowed to use real coordinate amplitudes, so the final selector weight is exactly the integer \(C\) regardless; the main weights are already integral by (8). The balancing correction likewise permits arbitrary real positive \(\xi\). Thus (7) holds without any integrality assumption on the intermediate mixed entries.

There are at most \(H\) selector restrictions, each with at most \(k\) indices. At most \(H\binom{k}{2}\) balancing steps suffice, and at most \(Hk\) padding coordinates. With the original \(L\) coordinates, the total is bounded by the (slightly looser) source count
\[
            L\le d_0\le L+2Hk^2+Hk\le 2L
\]
using \(u\ge2k^2+k\), exactly (4). The main weights alone contribute \(kH(u-1)\ge kL/2\). The selectors add nonnegative weights. Consequently
\[
            S=\sum e_b \ge kL/2\ge k d_0/4
                              =4rC d_0 .
 \tag{11}
\]
This proves the precise needed Chalmers–Ziegler Proposition 2.1 with the smaller auxiliary dimension \(j\). No step used \(j\) other than through the checked conditions (4), the powers \(u=2^j\), and the difference \(t_\ell-t_i=2j(\ell-i)\).

*Editorial clarification about integrality.* Intermediate weights in (9) and (10) can be fractional dyadic numbers because the preceding selector factors can be divided by powers of two. The source only requires the final coefficients \(e_b\) of (7) to be zero or positive divisors of \(C\), and the real-valued correction coordinates accomplish exactly that. We have not claimed integer intermediate corrections.

## 3. Equalization and the growth estimate

We now apply the exact Proposition 2.2 of the cited paper (Sections 2 and 4). In its notation, for every power of two \(R\ge\max\{N,S\}\) there are \(n=NR^N\) points at mutual \(\ell_1\)-distance \(2Cn\) (before scalar normalization) in dimension \(d\) with
\[
                       \frac d n \le \frac{Cd_0}{S}
                                              +\frac1N+\frac S R .
 \tag{12}
\]
Its hypotheses are precisely (7) with \(e_0=0\), positive divisors of \(C\), and \(S>0\), all already proved above. Its proof depends only on these diagonal data, not on \(j\) or the preceding construction: it maps source frequencies by binary-linear maps, tags target frequencies with residue classes of size \(C/e_b\), and pads the missing frequencies by characters of weight \(C\). Thus the equalization applies unchanged. We explicitly credit it as an imported result of Chalmers and Ziegler.

As in the source's Section 5 we may take \(R=N\), a power of two. Indeed the main total weight is \(kH(u-1)\) and the selectors add at most \(CkH\). Since \(u\ge C\) we have \(S\le2kL\). Also \(N/L=Qu^{k-1}\ge u\ge2k^2\ge8rk\) because \(k=16rC\ge4r\) and \(k\ge2\). It follows \(N\ge4rS\ge S\), and \(N\ge4r\). Combining (11) and (12), we obtain \(n=N^{N+1}\) equilateral points in dimension at most \(3n/(4r)\). Normalize their distance to one and add zero coordinates to reach
\[
                    d_r=\left\lfloor\frac{3n}{4r}\right\rfloor .
\]
This is a positive integer for our parameters, and \(d_r\to\infty\). Hence \(e(\ell_1^{d_r})/d_r\ge n/d_r\ge4r/3\). The source's concluding logarithmic computation now reads, using (5),
\[
          \log\log d_r\le\log\log n
               =\log(N+1)+\log\log N=O(r\log(r+2)).
 \tag{13}
\]
In particular, if \(L_r=\log\log d_r\) then for all sufficiently large \(r\), \(r\ge c_0 L_r/\log L_r\) with an absolute constant \(c_0>0\). To see this directly, write \(L_r\le M r\log(r+2)\); if \(r\ge L_r\) the asserted inequality is automatic for large \(L_r\), and otherwise replace \(\log(r+2)\) by \(\log(L_r+2)\le2\log L_r\). This proves (1) on the unbounded dimension sequence. We make no claim for every dimension and do not identify the first dimension in which the original \(2d\) bound fails.

Finally any finite unit-distance set in \(\ell_1^d\) has coordinate range at most one. Translating coordinate minima to zero and scaling by \(1/3\) embeds it into the torus \([0,1)^d\) with each circular coordinate distance equal to its ordinary coordinate distance. Thus the torus has the same cardinality lower bound; this last transfer is exactly the source's Corollary 1.2 argument.

## 4. Scope

The source's original parameter sequence has \(\log_2 N=O(r^2)\). The logarithmic auxiliary dimension in (2) compresses this to \(O(r\log r)\) while preserving every estimate and the exact coordinate construction. This is the entire reason for the improvement from the published \(\sqrt{\log\log d}\) growth factor to \((\log\log d)/(\log\log\log d)\), a strictly larger factor with unbounded ratio as \(d\to\infty\). It leaves a large gap to the general \(O(d\log d)\) upper bound. The result is an explicit refinement of the reported Chalmers–Ziegler proof, not an independent solution of the original Kusner conjecture.

## Final verification and current-prior receipt

January 2, 2027, 03:40 UTC. The director and two independent reviewers reconstructed every altered inequality, Fourier selector and correction argument, logarithmic parameter bound, and the application of the unchanged source Proposition 2.2 to the original 16,725-byte frozen proof. All three found the exact argument valid. The source Proposition 2.2 remains an explicitly imported mathematical input, not independently formalized here.

A current prior check against the complete WRS registry (14,045 records) and AIRR (5,335 records) found no exact construction-parameter improvement. The nearby AIRR record ARR-2026-4Z40NKDMQK9B3A0G, “The spectral cost of one coordinate in Kusner's equilateral set problem,” concerns an effective-rank question for 1≤p<2 rather than construction parameter compression. Direct recent exact searches returned only the Chalmers–Ziegler paper for the quantitative square-root log-log bound. The repository's immutable own-result broad Chalmers/Kusner path gate at 127e0efc also found no exact prior packet. These screens do not establish exhaustive priority; the source's original counterexample is explicitly credited. No Lean verification claimed.
