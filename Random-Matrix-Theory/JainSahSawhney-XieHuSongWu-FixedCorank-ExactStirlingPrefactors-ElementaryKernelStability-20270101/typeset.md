# Sharp fixed-corank asymptotics for fair Bernoulli and sign matrices: the corrected Jain–Sah–Sawhney conjecture

Blake Stone — January 1, 2027

## Abstract

For fixed \(k\), Jain, Sah and Sawhney (2021) proved the logarithmic decay rate \(2^{-kn+o(n)}\) for the event that an iid fair Bernoulli matrix has corank at least \(k\). They also conjectured a much sharper dominant-event description, based on a single cluster of equal rows and possible zero rows, or the column analogue. The literal single-cluster formulation is false for every \(k\ge2\): disjoint pairs dominate it by a polynomial factor. We establish the corrected sharp theorem, including its entire polynomial prefactor. For iid uniform signs,
\[
 \mathbb P(\operatorname{corank} A_n\ge k)
 =2^{k+1}{n\brace n-k}2^{-kn}
   +O_{a,k}(n^{-a}2^{-kn})
\]
for every fixed \(a>0\). For fair zero-one matrices the prefactor is \(2{n+1\brace n+1-k}\). More precisely, outside the events of at least \(k\) exact proportional-class defects among the rows or columns (including zeros in the zero-one model), the residual probability is \(O_{a,k}(n^{-a}2^{-kn})\). This establishes the corrected dominant mechanism for every fixed corank threshold in both fair ensembles. The proof combines two recent preprints of Xie and Hu–Song–Wu with a new stability theorem for maximal cube concentration of orthogonal projections. That theorem forces a completely compressible kernel either to pay a fixed exponential small-ball gap or to approximate an elementary coordinate-identification subspace. In the latter case an exact conditioning on near-proportional column patterns and Xie's sharp rectangular estimate removes every nonzero discrepancy mask. The deep recent preprint theorems are used as stated, not independently reproved.

## 1. Historical question and results

Let \(A_n\) have \(n^2\) independent entries uniform on \(\{-1,1\}\). Let \(B_n\) denote the analogous iid \(\{0,1\}\) matrix, with both values equally likely. Corank is \(n-\operatorname{rank}_{\mathbb R}\). Write \({n\brace r}\) for the Stirling number of the second kind, the number of partitions of \([n]\) into \(r\) nonempty unlabeled classes.

Jain, Sah and Sawhney [JSS, arXiv:2103.02467, p.2] prove the logarithmic probability rate \(2^{-kn+o(n)}\) and, immediately after their Conjecture 1.2, propose that the dominant contribution comes from a cluster of \(k-t+1\) rows equal up to sign plus \(t\) zero rows (or the column analogue). They explicitly leave the sharper dense-regime question for future research. As shown in Section 7, the literal single-cluster event is asymptotically negligible for fair signs and fair zero-one entries for every \(k\ge2\). We prove the corrected mechanism: the **total** class defect, permitting arbitrarily many separate clusters, is decisive.

For a sign matrix \(A\), identify rows that are equal up to multiplication by \(-1\), and let \(d_R(A)\) be \(n\) minus the number of distinct classes. Define \(d_C(A)\) analogously. For a zero-one matrix \(B\), let
\[
 d_R^0(B)=n-\#\{\text{distinct nonzero rows of }B\},
\]
and define \(d_C^0(B)\) analogously. Thus a zero row contributes one defect, and a class of \(s\) identical nonzero rows contributes \(s-1\). Each of \(d_R,d_C,d_R^0,d_C^0\) is at most corank, since the rank is at most the number of nonzero proportional classes. In particular neither the row defect nor the column defect needs to be added to the other; the two can describe overlapping dependencies.

**Theorem 1 (fair signs).** Fix \(k\ge1\). For every fixed \(a>0\),
\[
 \Pr(\operatorname{corank}A_n\ge k,\ d_R(A_n)<k,\ d_C(A_n)<k)
                       =O_{a,k}(n^{-a}2^{-kn}),                 \tag{1}
\]
and
\[
 \boxed{\Pr(\operatorname{corank}A_n\ge k)
   =2^{k+1}{n\brace n-k}2^{-kn}
      +O_{a,k}(n^{-a}2^{-kn}).}                                 \tag{2}
\]
In particular the leading asymptotic is
\[
 \Pr(\operatorname{corank}A_n\ge k)
       \sim \frac{2}{k!} n^{2k}2^{-kn}.                         \tag{3}
\]

**Theorem 2 (fair zero-one).** Fix \(k\ge1\). For every fixed \(a>0\),
\[
 \Pr(\operatorname{corank}B_n\ge k,\ d_R^0(B_n)<k,\ d_C^0(B_n)<k)
                       =O_{a,k}(n^{-a}2^{-kn}),                 \tag{4}
\]
and
\[
 \boxed{\Pr(\operatorname{corank}B_n\ge k)
   =2{n+1\brace n+1-k}2^{-kn}
      +O_{a,k}(n^{-a}2^{-kn}).}                                 \tag{5}
\]
In particular the leading asymptotic is
\[
 \Pr(\operatorname{corank}B_n\ge k)
       \sim \frac{2^{1-k}}{k!} n^{2k}2^{-kn}.                    \tag{6}
\]

The error in (2) and (5) is smaller than every inverse polynomial times \(2^{-kn}\), for **each fixed \(k,a\)**. No uniformity for growing \(k\), biased Bernoulli, other support distributions, or the symmetric ensemble is claimed. The statements determine the entire polynomial prefactor, not just the exponential rate or leading coefficient. For \(k=1\), (1)–(2) are the previously proved consequence of the two new inputs in [P], included for completeness of the fixed-\(k\) theorem. Our proof below handles \(k\ge2\).

## 2. Exact source inputs and an anti-concentration consequence

### 2.1. Xie's two rectangular theorems

For iid uniform sign vectors \(v_1,\ldots,v_r\in\{-1,1\}^n\), Xie [X, Theorem 3 and Remark 4, arXiv:2609.29756v2, printed p.3] proves, for \(r\le n-1\), that outside probability \(C_b n^{-b}\) for every fixed \(b>0\), they are independent and their real span contains exactly the sign vectors
\[
                         \{\pm v_1,\ldots,\pm v_r\}.          \tag{7}
\]
The displayed exponent in the theorem is 99, with Remark 4 explicitly allowing an arbitrary fixed exponent (and an appropriate constant). Theorem 7, printed p.5, gives the separate stronger dependence estimate
\[
 \Pr(v_1,\ldots,v_r\text{ dependent})
    =2\binom r2 2^{-n}+O(2^{-n}e^{-c n}),\qquad r\le n-1,     \tag{8}
\]
where \(c>0\) and the implied constant are absolute.

Each independent proportional-pair constraint has probability \(2^{-n}\). The probabilities in their union sum to \(2\binom r2 2^{-n}\), and two distinct constraints either conflict or together have probability \(2^{-2n}\). Indeed in each coordinate two distinct consistent signed pair equalities impose two independent sign restrictions, even when the pairs share one index. Bonferroni followed by subtraction from (8) therefore gives a fixed \(c_X>0\) such that
\[
\begin{split}
 \Pr(v_1,\ldots,v_r\text{ dependent, no proportional pair})
       &\le C2^{-n}e^{-c_X n},\\
 \Pr(v_1,\ldots,v_r\text{ dependent})&\le C n^2 2^{-n}
 \qquad (r\le n-1).
\end{split}                                                   \tag{9}
\]
We use (7) for incompressible frames, and (9) in a different, exponentially sensitive conditioning argument for near-elementary frames.

### 2.2. The uniform small-atom estimate with \(k\) unexposed rows

For \(\delta\in(0,1/4]\), \(\nu\in(0,1/2]\), call a unit vector compressible if its Euclidean distance from the set of vectors supported on at most \(\delta n\) coordinates is at most \(\nu\). Denote this set by \(\operatorname{Comp}(\delta,\nu)\), its complement by \(\operatorname{Incomp}(\delta,\nu)\). The fixed parameters will be selected in Section 5.

Let \(\xi\in\{-1,1\}^n\) have iid entries. We use precisely the general arbitrary-parameter net of Hu, Song and Wu [HSW, arXiv:2609.39463v2, Lemma 5.3, equations (5.2)–(5.5), printed pp.40–41]. For fixed \(\delta,\nu\) it supplies constants \(L,C\) depending only on these parameters and the sign support. The scale of an incompressible unit vector \(x\) is
\[
 \tau(x)=\sup\{u\in(0,1]:\mathcal L(\langle \xi,x\rangle,u)>Lu\},
\]
where \(\mathcal L(Y,u)=\sup_z \Pr(|Y-z|\le u)\). In particular
\[
 2^{-n}/L\le\tau(x)\le\nu/\sqrt n,\qquad
 \mathcal L(\langle\xi,x\rangle,u)\le Lu\quad(u\ge\tau(x)).
                                                                  \tag{10}
\]
The same lemma gives for every \(M\ge1,D>1\) and all sufficiently large \(n\) a deterministic net \(\mathcal N_T\subset\mathbb Z^n\) whenever \(0<T\le\nu/4\) and
\(N_T=\lfloor\nu/T\rfloor-1\le2^n(n+1)^{-D}\), with:
\[
 \begin{split}
 |\mathcal N_T|&\le e^{-Mn}(C N_T)^n,\\
 \Pr(|\langle\xi,y\rangle|\le u)&\le CTu/\sqrt n
                   \quad(y\in\mathcal N_T,\ u\ge\sqrt n),\\
 \|y-\sqrt n\,x/\tau(x)\|_\infty&\le1
     \quad\text{for at least one }y\in\mathcal N_T
     \text{ whenever } x\in\operatorname{Incomp},\
                             T/2<\tau(x)\le T.
 \end{split}                                                     \tag{11}
\]
Here \(C,L\) do not depend on \(M,D\); the dimension threshold may depend on them. We give the \(k\)-row-unexposed extension explicitly rather than invoking their \(k=1\) normal estimate.

**Lemma 3.** Fix \(k\ge1,\delta,\nu\). Let \(H\) be an iid sign \((n-k)\times n\) matrix. Put \(t_n=(n+1)^22^{-n}\). For every fixed \(J>0\), outside an event of probability at most \(e^{-Jn}\) for all sufficiently large \(n\), **every** incompressible unit vector in \(\ker H\) satisfies
\[
 \Pr_\xi(\langle \xi,x\rangle=0)\le L t_n.                     \tag{12}
\]
The constants and threshold can depend on \(k,\delta,\nu,J\). In particular this exceptional event concerns \(H\) alone.

*Proof.* Use the usual operator-norm bound for centered iid signs,
\(\Pr(\|H\|>K\sqrt n)\le e^{-(J+1)n}\) with \(K\) sufficiently large depending on \(J\). One elementary proof takes fixed \(1/4\)-nets of the two unit spheres of size at most \(9^n\) each and applies the subgaussian Hoeffding bound to the bilinear form \(u^THv\) for each fixed unit pair; the operator norm is at most a fixed multiple of the largest net value. This works for the square law and every submatrix considered here.

Cover \(\tau(x)>t_n\) by dyadic intervals \((T/2,T]\) with \(T=2t_n,4t_n,\ldots\) up to the first scale covering \(\nu/\sqrt n\). All satisfy \(T\le2\nu/\sqrt n\le\nu/4\) and \(N_T\le\nu/T\le2^n(n+1)^{-2}\) for large \(n\), allowing \(D=2\) in (11). If \(Hx=0\) and \(\|H\|\le K\sqrt n\), a net point \(y\) in (11) obeys \(\|Hy\|_2\le K n\).

For a fixed \(y\in\mathcal N_T\), put \(X=|\langle \xi,y\rangle|/\sqrt n\). For all \(u\ge0\),
\(\Pr(X\le u)\le C T\max(1,u)\), using monotonicity below \(u=1\). Thus
\[
 \mathbb E e^{-X^2}=\int_0^\infty 2u e^{-u^2}\Pr(X\le u)\,du
                                  \le C' T .
\]
For the \(n-k\) independent rows of \(H\), the event \(\|Hy\|_2\le K n\) implies \(\sum X_i^2\le K^2 n\). Applying Markov to \(e^{-\sum X_i^2}\) gives
\[
 \Pr(\|Hy\|_2\le K n)\le e^{K^2 n}(C'T)^{n-k}.
\]
Multiplying by the first bound in (11) and \(N_T\le\nu/T\) yields an upper bound \(T^{-k}e^{-(M-C_K)n}\) on the event that some incompressible normal at this scale exists and the operator norm is bounded. Summing the dyadic sequence gives a factor at most \(C_k t_n^{-k}\le C_k 2^{kn}\). Choose \(M>C_K+J+k\log2+2\) and absorb the operator-norm exception. This makes the probability of any incompressible \(x\in\ker H\) with \(\tau(x)>t_n\) at most \(e^{-Jn}\) for large \(n\). Equation (12) follows from (10). \(\square\)

We stress that the extra factor \(T^{-k}\), rather than \(T^{-1}\), is harmless because \(k\) is fixed and the net's arbitrary exponent \(M\) is available before \(n\) is taken large. No growing-\(k\) conclusion is used.

## 3. A stability theorem for maximal cube mass

This section is a deterministic/probabilistic geometric ingredient independent of the specific random-matrix preprints.

For \(n>k\), call a \(k\)-dimensional subspace \(E\subset\mathbb R^n\) *elementary* if it is spanned by \(k\) vectors
\[
             e_p-\sigma_p e_{j(p)}\qquad (p\in P),           \tag{13}
\]
where \(P\subset[n]\) has size \(k\), each reference \(j(p)\in[n]\setminus P\), and each \(\sigma_p\in\{-1,1\}\). Such vectors are independent by their pivot coordinates. The same reference can occur for several pivots; this gives clusters with more than two members. The orthogonal complement is exactly the subspace given by the signed coordinate identifications in (13), and contains \(2^{n-k}\) sign vectors. There are at most \(2^k n^{2k}\) elementary subspaces (possibly counted repeatedly). Write \(P_W\) for orthogonal projection onto \(W\).

**Lemma 4 (uniform centered concentration stability).** For each fixed \(k\ge1\) and \(\eta>0\) there are constants \(\theta>0\) and \(\gamma>0\), depending only on \(k,\eta\), such that for every \(n>k\) and every \(k\)-dimensional subspace \(W\subset\mathbb R^n\) with
\[
                       \inf_{E\ {\rm elementary}}
                              \|P_W-P_E\|_{\mathrm{op}}\ge\eta,
\]
one has
\[
                 \Pr(\|P_W\xi\|_2\le\theta)
                         \le(1-\gamma)2^{-k}.                \tag{14}
\]

*Proof.* Suppose no such constants exist. There are dimensions \(n_\ell>k\), orthonormal-row \(k\times n_\ell\) frames \(V_\ell\) with row spaces \(W_\ell\) at distance at least \(\eta\) from the elementary family, and thresholds \(\theta_\ell\downarrow0\) such that
\[
                    \Pr(\|V_\ell\xi\|_2\le\theta_\ell)
                          \ge(1-o(1))2^{-k}.                 \tag{15}
\]
The equality \(\|V_\ell x\|_2=\|P_{W_\ell}x\|_2\) follows from orthonormal rows. Permuting coordinates preserves the sign law and the elementary family. Sort the column vectors \(a_{\ell,j}\in\mathbb R^k\) in nonincreasing order of norm, and pad by zero columns for indexing purposes. They satisfy
\[
                  \sum_j a_{\ell,j}a_{\ell,j}^T=I_k,\qquad
                  \|a_{\ell,j}\|_2\le\sqrt{k/j}.             \tag{16}
\]
Pass to a diagonal subsequence with \(a_{\ell,j}\to a_j\) for every fixed \(j\). Then \(\sum_j a_j a_j^T\le I_k\) in Loewner order, by (16) on every finite partial sum. Let
\[
            \Sigma=I_k-\sum_{j\ge1}a_j a_j^T\ge0.
\]
Let \(\varepsilon_j\) be independent uniform signs and \(G\) an independent centered Gaussian in \(\mathbb R^k\) with covariance \(\Sigma\), which may be singular. The series \(\sum_{j\ge1}a_j\varepsilon_j\) converges in \(L^2\).

We claim the weak convergence
\[
                 V_\ell\xi\ \Rightarrow\
                         Y=\sum_{j\ge1}a_j\varepsilon_j+G .  \tag{17}
\]
Here is the complete tail justification. For fixed \(t\in\mathbb R^k\), its characteristic function is \(\prod_j\cos(t^Ta_{\ell,j})\). For \(j>J\), (16) gives \(|t^Ta_{\ell,j}|\le\|t\|\sqrt{k/(J+1)}\), so for \(J\) large these cosines are positive and \(\log\cos z=-z^2/2+O(z^4)\) uniformly. The sum of the absolute quartic errors in the tail is at most \(C\|t\|^4k/(J+1)\), using \(\sum_j(t^Ta_{\ell,j})^2=\|t\|^2\). The tail quadratic covariance is precisely \(I_k-\sum_{j\le J}a_{\ell,j}a_{\ell,j}^T\). First passing \(\ell\to\infty\) for fixed \(J\), then \(J\to\infty\), yields the characteristic function of the independent Rademacher series plus Gaussian specified in (17), even if one of the initial cosine factors vanishes. Continuity at zero of this characteristic function follows from the \(L^2\) series and the Gaussian; the continuity theorem proves (17).

For any fixed radius \(r>0\), eventually \(\theta_\ell<r\); Portmanteau for the closed \(r\)-ball and (15) gives \(\Pr(\|Y\|\le r)\ge2^{-k}\). Let \(r\downarrow0\). Thus \(\Pr(Y=0)\ge2^{-k}\).

If \(\Sigma\ne0\), some linear functional of \(G\) has a positive variance and a continuous density. Independence then implies that same functional of \(Y\) has no atoms, a contradiction. If infinitely many \(a_j\) are nonzero, choose \(t\) outside the countable union of the hyperplanes perpendicular to those vectors. Infinitely many scalars \(t^Ta_j\) are nonzero. The usual Littlewood–Offord inequality implies that the sum of any \(m\) such independent sign terms has maximal point probability at most \(\binom m{\lfloor m/2\rfloor}2^{-m}=O(m^{-1/2})\), regardless of their nonzero magnitudes (change signs of coefficients to make them positive and use Sperner's theorem). Conditioning on all other terms of the independent convergent series yields the same bound for the point concentration of \(t^TY\). Letting \(m\to\infty\) again contradicts its atom at zero. Therefore \(\Sigma=0\) and there are finitely many nonzero \(a_j\), say among the first \(N\); their \(k\times N\) matrix \(V\) has \(VV^T=I_k\).

For completeness, characterize the exact equality case of
\[
                     \Pr(V\varepsilon=0)\le2^{-k}.           \tag{18}
\]
Choose \(k\) independent pivot columns, indexed by \(P\), with matrix \(V_P\) invertible, and let \(R\) be the other column indices. For any sign assignment to the \(R\)-coordinates there is at most one compatible pivot vector, given by
\[
                        \varepsilon_P=-V_P^{-1}V_R\varepsilon_R .
\]
Conditioning on the independent fair pivot signs proves (18). Since all assignments to \(R\) have positive probability, equality holds exactly if each coordinate of the displayed linear map takes values in \(\{-1,1\}\) for **every** sign assignment to \(R\). A homogeneous real linear functional \(\ell(s)=\sum_i b_i s_i\) on a sign cube with this property must be \(\pm\) one coordinate. To see this, expand \(\ell(s)^2=1\) in the distinct degree-zero and degree-two Walsh characters. The constant coefficient gives \(\sum b_i^2=1\), and every \(2b_i b_j=0\) for \(i\ne j\). Thus only one coefficient is nonzero and its magnitude is one. If \(R\) were empty the homogeneous functional would be zero, so equality cannot hold in that case. The equality case consequently says exactly that the row space of \(V\) is spanned by the \(k\) relations (13). In our limit equality is forced by \(\Pr(Y=0)\ge2^{-k}\) and (18).

The finite frame \(V\) is now elementary. Moreover (16), \(VV^T=I_k\), and convergence of the finitely many columns show that \(\sum_{j>N}\|a_{\ell,j}\|_2^2\to0\). Hence the frames \(V_\ell\) converge in Hilbert–Schmidt norm to \(V\) padded with zeros. If the dimensions \(n_\ell\) are bounded, pass to a constant dimension and take \(N\) at most that dimension; if unbounded pass to \(n_\ell\to\infty\), so the embedding is legitimate. Since \(V_\ell,V\) have orthonormal rows, their row-space projections \(V_\ell^T V_\ell,V^TV\) then converge in operator norm. The finite elementary subspace given by (13), with zeros on unused coordinates, is elementary in every sufficiently large ambient dimension as well. This contradicts the fixed distance \(\eta\). \(\square\)

We only need the existence of a strict gap depending on the fixed parameters, not a quantitative formula for \(\theta,\gamma\). In particular (14) concerns a centered ball, not a claim about all affine centers. That centering is essential to the homogeneous coordinate-identification equality above.

## 4. Near-elementary kernels: eliminating nonzero discrepancy masks

Fix \(k\ge2\). Work with the square sign matrix \(A=A_n\). By the operator bound in Lemma 3 choose a constant \(K\) such that
\[
                       \Pr(\|A\|>K\sqrt n)
                                    \le e^{-(k\log2+2)n}.       \tag{19}
\]
Select a constant \(\mu\in(0,1/4)\) so small that
\[
                k h(\mu)<\frac12\min(c_X,\log2),               \tag{20}
\]
where \(h(u)=-u\log u-(1-u)\log(1-u)\) is binary entropy in natural logarithms, and \(c_X\) is the absolute constant in (9). Take \(\eta>0\) so small that \(K^2\eta^2/2\le\mu\). This choice of \(\eta\) precedes the use of Lemma 4.

Suppose \(\operatorname{corank}A\ge k\) and there is a \(k\)-dimensional \(W\subset\ker A\) within projection distance less than \(\eta\) of some elementary \(E\). For each pivot \(p\) in (13), the unit vector \(q_p=(e_p-\sigma_p e_{j(p)})/\sqrt2\) belongs to \(E\). Therefore
\[
 \|Aq_p\|_2=\|A(I-P_W)q_p\|_2
                \le K\sqrt n\,\eta
\]
on the event in (19)'s complement. The squared norm of this sign-column difference divided by \(\sqrt2\) is exactly twice the number of mismatches between column \(p\) and \(\sigma_p\) times column \(j(p)\). Thus every pivot column differs from its assigned signed reference in at most \(\mu n\) coordinates.

Fix the entire elementary relation pattern, consisting of its \(k\) pivot indices, a nonpivot reference for each, and its \(k\) signs. Let \(H\) be the \(n\times(n-k)\) matrix of **all nonpivot columns**. For a fixed list of \(k\) prescribed discrepancy masks \(S_p\subset[n]\), \(|S_p|\le\mu n\), let \(D_{S_p}\) be the diagonal sign matrix which negates exactly those coordinates. The event specifying the pivot columns is exactly
\[
                        v_p=\sigma_p D_{S_p}H_{j(p)}
                                   \qquad \text{for every }p.
                                                                  \tag{21}
\]
Conditional on \(H\) these specified independent sign columns have joint probability \(2^{-kn}\), since each specifies one of \(2^n\) possible signs per pivot. This number is **constant in \(H\)**, so conditioning on (21) leaves the law of \(H\) iid uniform. This remains true when different pivots share a reference.

If all masks are empty, (21) forces \(d_C(A)\ge k\). We need the probability when at least one mask is nonempty, in the non-elementary residual. Fix one such pivot \(p_0\), its reference \(j_0\), and its sign and nonempty mask \(S\). Since \(|S|\le\mu n<n\), this creates a column which is neither plus nor minus that reference. We claim that conditional on (21), the rank-\(\le n-k\) event has probability at most \(Ce^{-c_*n}\) for a fixed \(c_*>0\), uniformly in patterns and nonempty masks.

First the iid matrix \(H\) has rank below \(n-k\) with probability at most \(C n^2 2^{-n}\) by (9). Otherwise its columns are independent, and if all columns of \(A\) span dimension at most \(n-k\), then \(v_{p_0}\in\operatorname{span}H\).

To bound this last event, let \(v\) be an additional iid independent sign column before imposing any conditioning. Let \(T\) denote the event \(v=\sigma_{p_0}D_S H_{j_0}\). It has probability \(2^{-n}\), constant conditional on \(H\), so the law of \((H,v)\) conditional on \(T\) is exactly its law of \((H,v_{p_0})\) under (21). Importantly, the number of columns in \((H,v)\) is \(n-k+1\le n-1\), making **Xie's rectangular estimate** (9) applicable. For the event that \((H,v)\) is linearly dependent without any proportional pair, the conditional probability therefore satisfies
\[
 \Pr\big((H,v)\text{ dependent, no proportional pair}\mid T\big)
 \le \frac{\Pr((H,v)\text{ dependent, no proportional pair})}
            {\Pr(T)}
 \le C e^{-c_X n}.                                             \tag{22}
\]
There is no assumption of independence of this dependence event from \(T\); the numerator is simply an unconditional upper bound.

On \(H\) independent, any proportional pair in \((H,v)\) must involve \(v\). Under \(T\), it cannot be with \(H_{j_0}\). Every other column \(H_j\) of the iid \(H\) is independent of \(\sigma_{p_0}D_SH_{j_0}\), so the probability that \(v=\pm H_j\) is \(2^{1-n}\), conditional on \(T\) (which leaves \(H\) iid). Sum over at most \(n\) such columns. Together with the rank exception for \(H\), this proves an upper bound
\[
 C n^2 2^{-n}+C e^{-c_Xn}+2n2^{-n}
                        \le C' e^{-c_*n}                       \tag{23}
\]
for any \(c_*<\min(c_X,\log2)\), for all large \(n\). Choose \(c_*\) strictly larger than \(k h(\mu)\), possible by (20). This is precisely the conditional rank bound claimed, for every fixed nonempty mask list.

The number of elementary patterns is at most \(2^k n^{2k}\), and there are at most \((\sum_{j\le\mu n}\binom nj)^k\le \exp(k h(\mu)n)\) discrepancy lists. The latter familiar entropy estimate follows, for example, by bounding the sum using the binomial expansion of \(1=(\mu+(1-\mu))^n\) and observing that \(\mu^j(1-\mu)^{n-j}\ge e^{-n h(\mu)}\) whenever \(j\le\mu n\). Multiplying (21)'s probability \(2^{-kn}\) by (23) and summing proves for some \(c_1>0\), absorbing the polynomial pattern count,
\[
 \Pr\bigl(\operatorname{corank}A\ge k,\ d_C(A)<k,\
    \exists W\subset\ker A,\ \dim W=k,\
       \inf_E\|P_W-P_E\|_{\rm op}<\eta,\ \|A\|\le K\sqrt n\bigr)
                    \le C 2^{-kn}e^{-c_1n}.                  \tag{24}
\]
The strict rank gap \(k\ge2\) is exactly what allowed the exposed list \((H,v)\) to remain rectangular in (22). For \(k=1\) we instead use the established full ordinary result [P].

## 5. All-compressible kernels far from elementary

Keep \(k,K,\eta\) as chosen above, and now fix \(\theta,\gamma>0\) from Lemma 4 for this \(k,\eta\). Write \(p_0=(1-\gamma)2^{-k}<2^{-k}\), reducing \(\gamma\) if needed so \(p_0>0\).

Choose a small \(\alpha\in(0,1/2)\) so that
\[
                  h(\alpha)+(1-\alpha)\log p_0
                              <-k\log2-\zeta                 \tag{25}
\]
for some \(\zeta>0\). This is possible by continuity at zero. For an orthonormal-row frame \(V\) whose row space is distance at least \(\eta\) from elementary, Lemma 4 bounds each row's projected centered small-ball probability by \(p_0\). Since the rows of \(A\) are independent, if
\(\|A V^T\|_{\rm HS}\le\theta\sqrt{\alpha n}\), at most \(\lfloor\alpha n\rfloor\) of those rows have \(\|V\xi\|>\theta\). The binomial bound as in Section 4 and independence give
\[
 \Pr(\|A V^T\|_{\rm HS}\le\theta\sqrt{\alpha n})
 \le e^{h(\alpha)n}p_0^{(1-\alpha)n}
 \le \exp[-(k\log2+\zeta)n].                                  \tag{26}
\]
We used only fixed \(V\); no conditioning on the other columns enters here.

Choose a constant \(s>0\) small enough that \(4K\sqrt{k}\,s\le\theta\sqrt\alpha\). Fix \(0<\nu\le \min(s,1/2)\), and then \(\delta\in(0,1/4]\) sufficiently small that
\[
            k\big(h(\delta)+\delta\log(1+2/s)\big)<\zeta/2.   \tag{27}
\]
This completes the needed choices of compressibility parameters. A compressible unit vector is within \(\nu\) of a vector of norm at most one supported on at most \(\delta n\) coordinates: take its orthogonal coordinate projection onto a suitable support. Such vectors have a deterministic \(s\)-net inside their support unit balls of cardinality at most
\(e^{h(\delta)n}(1+2/s)^{\delta n}\)
by the volume packing inequality (take all supports of size up to \(\lfloor\delta n\rfloor\), or pad to exactly that size). A product of \(k\) such nets approximates all frames with compressible rows in Hilbert–Schmidt distance at most \(\sqrt{k}(s+\nu)\).

Consider only orthonormal frames with every row compressible and whose row-space projections have distance at least \(\eta\) from elementary. For each product-net cell meeting this particular set, select a representative **within the set**. The number of representatives is bounded by the \(k\)-fold product cardinality above and every such frame is now within Hilbert–Schmidt distance \(2\sqrt{k}(s+\nu)\le4\sqrt{k}s\) of a representative. This standard net replacement ensures that (26) applies to each representative, which is important because an arbitrary sparse approximating frame need not be orthonormal.

If \(W\subset\ker A\) is a \(k\)-dimensional subspace all of whose unit vectors are compressible, and its projection distance from elementary is at least \(\eta\), take an orthonormal-row frame \(V\) of \(W\). Then \(AV^T=0\). On \(\|A\|\le K\sqrt n\), its representative \(V'\) obeys
\[
 \|A(V')^T\|_{\rm HS}
 \le \|A\|\|V'-V\|_{\rm HS}
 \le K\sqrt n(4\sqrt{k}s)
 \le\theta\sqrt{\alpha n}.
\]
Equations (26)–(27), summed over the deterministic representatives, prove
\[
 \Pr\bigl(\exists W\subset\ker A,\ \dim W=k,\
   \text{all unit vectors in }W\text{ compressible},\
   \inf_E\|P_W-P_E\|_{\rm op}\ge\eta,\
   \|A\|\le K\sqrt n\bigr)
                    \le 2^{-kn}e^{-\zeta n/2}.               \tag{28}
\]
All constants are fixed once \(k\) is fixed. This is the exponential strict-gap version of the compressible-frame net method of [JSS, Proposition 2.2]. The new input giving the strict gap is Lemma 4, and the excluded near-elementary case was treated separately in Section 4.

In particular, on the event \(\operatorname{corank}A\ge k\) and **every** unit vector in \(\ker A\) compressible, choose any \(k\)-plane in the kernel. It is either near elementary, and (24) applies if \(d_C(A)<k\), or far, and (28) applies. With (19) this gives
\[
 \Pr(\operatorname{corank}A\ge k,\ d_C(A)<k,\
                    \ker A\cap\operatorname{Incomp}=\varnothing)
                         \le C 2^{-kn}e^{-c_2 n}.            \tag{29}
\]
Here \(\operatorname{Incomp}\) consists of unit vectors, so the empty intersection is exactly the completely compressible case.

## 6. Incompressible kernels: Xie's span theorem multiplied by the tiny atom

Consider the other case, \(\operatorname{corank}A\ge k\) and an incompressible unit vector in \(\ker A\), with the fixed \(\delta,\nu\) selected in Section 5.

There exists a subset of **exactly** \(n-k\) rows spanning the entire row space of \(A\): choose a row basis of size at most \(n-k\) and pad arbitrarily. We may separately union bound over the at most \(\binom nk\) choices of indices. Fix one such subset; let \(H\) be the corresponding exposed \((n-k)\times n\) matrix, and \(R_1,\ldots,R_k\) the independent omitted rows. We count only matrices for which this selected \(H\) spans the row space. This forces every omitted row to lie in \(\operatorname{span}H\).

Let \(F(H)\) denote the failure of Xie's statement (7) for the \(n-k\) exposed rows, i.e. either they are dependent or their span contains a sign vector different from all those rows up to sign. By [X, Theorem 3 and Remark 4],
\[
                           \Pr(F(H))\le C_b n^{-b}
                                \quad\text{for every fixed }b>0.
                                                                  \tag{30}
\]
On \(F(H)^c\), if all omitted rows lie in \(\operatorname{span}H\), each is equal up to sign to one of the \(n-k\) independent exposed rows. This forces \(d_R(A)\ge k\). Consequently \(F(H)\) is necessary for the residual event with \(d_R(A)<k\).

By Lemma 3 with \(J>(k+2)\log2\), outside probability \(e^{-Jn}\) the entire kernel of \(H\) has the asserted uniform small-atom bound on every incompressible unit vector. If the full kernel contains such a vector then the exposed kernel does too, since \(\ker A\subset\ker H\). For a given \(H\) on the good event and with any such \(x\in\ker H\), (12) gives
\[
 \Pr(R_i\in\operatorname{span}H\mid H)
 \le\Pr(\langle R_i,x\rangle=0\mid H)
 \le L t_n.
\]
This bound applies to the span of the given \(H\), so there is no need to make a particular measurable selection of \(x\) across matrices (one could do so since the finite sign law gives finitely many \(H\)). The \(k\) omitted rows are mutually independent conditional on \(H\). It follows that the probability of the given subset witnessing the residual event with an incompressible normal and \(d_R(A)<k\) is bounded by
\[
 e^{-Jn}+(L t_n)^k\Pr(F(H))
 \le e^{-Jn}+C_b L^k(n+1)^{2k}n^{-b}2^{-kn}.                 \tag{31}
\]
Precisely as in the square \(k=1\) argument in [P], we do not assert any independence between \(F(H)\) and the normal-concentration property. The indicator of their intersection is merely bounded by the indicator of \(F(H)\). The only independence is of the omitted rows from the exposed rows.

After the union over \(\binom nk\le n^k\) choices, choose \(b>a+3k+1\). For every \(a>0\) this proves
\[
 \Pr(\operatorname{corank}A\ge k,\ d_R(A)<k,\
                    \ker A\cap\operatorname{Incomp}\ne\varnothing)
                            =O_{a,k}(n^{-a}2^{-kn}).          \tag{32}
\]
The completely compressible estimate (29) and incompressible estimate (32) together prove (1) for \(k\ge2\). For \(k=1\), [P] proves precisely (1) using HSW Lemma 5.1 for the compressible contribution and Xie's two theorems. No circular dependence on (1) for higher \(k\) is present.

## 7. Exact elementary probability and the single-cluster obstruction

### 7.1. The polynomial elementary prefactor

A uniform sign row modulo overall sign is uniform on a set of \(M=2^{n-1}\) classes. The \(n\) rows yield independent occupancy samples. The probability of **exactly** \(n-k\) occupied classes is
\[
                 {n\brace n-k}\frac{(M)_{n-k}}{M^n}
                ={n\brace n-k}M^{-k}(1+O(n^2/M)),            \tag{33}
\]
where \((M)_r=M(M-1)\cdots(M-r+1)\). The relative bound follows directly from the product \(\prod_{j<n-k}(1-j/M)\) and the sum bound on its deficit from one. As \(k\) is fixed, \({n\brace n-k}=O_k(n^{2k})\): select a spanning forest for the equality classes of a partition into \(n-k\) classes, with exactly \(k\) edges, and at most \(\binom n2^k\) possibilities for an encoding of the forest.

The probability of fewer than \(n-k\) occupied classes is \(O_k(n^{2k+2} 2^{-(k+1)n})\). Indeed if there are at least \(k+1\) defects, one can select a consistent signed forest of exactly \(k+1\) distinct edges within the proportionality classes. For each edge prescribe its relative sign, and the forest has probability \(2^{-(k+1)n}\), since in each coordinate its acyclic identifications impose \(k+1\) independent restrictions on fair signs. The number of such forests with signs is at most \(2^{k+1} n^{2k+2}\). Combining with (33), we get
\[
 \Pr(d_R(A)\ge k)
 =2^k{n\brace n-k}2^{-kn}
       +O_k(n^{2k+2}2^{-(k+1)n}).                           \tag{34}
\]
The same holds for columns.

The intersection of the two events in (34) is negligible on the \(2^{-kn}\) scale, even to arbitrary inverse-polynomial precision. To check it, select a consistent signed forest of \(k\) row identifications and one of \(k\) column identifications. Their \(k\) coefficient vectors on each side are independent. The constraints on the entry array are precisely that \(U^TA=0\) and \(AV=0\), where \(U,V\) are \(n\times k\) matrices of these respective coefficient vectors. Applying invertible coordinate transformations reducing \(U,V\) to coordinate \(k\)-frames shows that this real linear system has rank \(2kn-k^2\): in transformed coordinates the first \(k\) rows and first \(k\) columns are zero, with the shared \(k\times k\) rectangle counted once. A real homogeneous linear system of rank \(r\) on \(n^2\) coordinates has at most \(2^{n^2-r}\) solutions in the sign cube, by conditioning on free coordinates in any column-pivot decomposition. Thus each such pair of forests has probability at most \(2^{-2kn+k^2}\). There are at most \(2^{2k}n^{4k}\) forest pairs, so
\[
           \Pr(d_R(A)\ge k,\ d_C(A)\ge k)
                   \le C_k n^{4k}2^{-2kn+k^2}.              \tag{35}
\]
Notice this is only a probability calculation for the intersection, **not** a claim that row and column defects add as rank defects.

Their union lies in \(\{\operatorname{corank}A\ge k\}\); subtracting this union leaves precisely the residual in (1). Add (34) twice, subtract (35), and use (1) to prove (2). All the explicitly exponential errors in (34)–(35) are absorbed by \(O_{a,k}(n^{-a}2^{-kn})\) for each fixed \(a,k\).

For the leading coefficient, partitions into \(n-k\) classes with exactly \(k\) pairs and all other classes singletons use \(2k\) nonsingleton indices and number
\[
                      \frac{n!}{(n-2k)!\,2^k k!}.
\]
Any other partition with \(k\) defects has fewer than \(k\) nonsingleton classes, and hence at most \(2k-1\) nonsingleton indices, because if their number is \(c\), their total size is \(k+c\). There are only \(O_k(1)\) partition types on at most \(2k\) indices, so the other partitions contribute \(O_k(n^{2k-1})\). Therefore
\({n\brace n-k}=n^{2k}/(2^k k!)+O_k(n^{2k-1})\), and (3) follows.

### 7.2. Transfer to fair binary matrices

We give an exact distributional reduction, not merely a leading-order approximation. Take an iid sign matrix \(A_{n+1}\) with row and column indices \(0,\ldots,n\). Multiply its rows and columns by suitable diagonal sign factors so that row 0 and column 0 are all ones. Explicitly the resulting entry at \(i,j\ge1\) is
\[
                      C_{ij}=A_{i0}A_{00}A_{0j}A_{ij}.
\]
Conditioning on the first row and column makes the multipliers fixed and the entries \(C_{ij}\), \(i,j\ge1\), remain independent uniform signs; their conditional distribution is independent of those exposed signs. Put \(B=(J-C)/2\) where \(J\) is the \(n\times n\) all-ones matrix. Then \(B\) has exactly the iid fair zero-one distribution. Diagonal row and column sign multipliers preserve rank. Subtracting the now all-ones row 0 from each other row shows that
\[
           \operatorname{rank}A_{n+1}=1+\operatorname{rank}B,
           \qquad \operatorname{corank}A_{n+1}
                         =\operatorname{corank}B.             \tag{36}
\]

Overall sign classes of rows and columns are also preserved by these diagonal sign multipliers. In the dephased matrix every first coordinate is \(+1\), so two rows are proportional up to sign exactly when they are equal. The all-ones first row represents a distinguished zero row in \(B\); every other distinct class corresponds to a distinct nonzero binary row. Thus the number of distinct row classes in \(A_{n+1}\) is \(1+\#\{\text{distinct nonzero rows of }B\}\), and \(d_R(A_{n+1})=d_R^0(B)\). The same argument for the all-ones first column gives \(d_C(A_{n+1})=d_C^0(B)\).

Apply (1)–(2) in size \(n+1\), using (36). The prefactor simplifies as
\(2^{k+1}2^{-k(n+1)}=2\cdot2^{-kn}\), giving (4)–(5). The same Stirling asymptotic above gives (6). This proves the corrected sharp theorem in the actual Bernoulli(1/2) ensemble of [JSS], with the exact zero and repetition defect definition.

### 7.3. Why the stated stronger conjecture fails literally

For signs there are no zero rows. A single cluster of \(k+1\) proportional rows has probability \(2^{-kn}\) for any fixed cluster and fixed relative signs. Summing over \(2^k\binom n{k+1}\) choices gives probability \(O_k(n^{k+1}2^{-kn})\). Include the column analogue by doubling. For \(k\ge2\) this is \(O(n^{1-k})\) times the actual sharp probability in (3), and thus asymptotically negligible.

For fair zero-one matrices, a fixed choice of \(t\) zero rows and a disjoint cluster of \(k-t+1\) equal rows has probability \(2^{-tn}2^{-(k-t)n}=2^{-kn}\); imposing nonzero cluster representatives only decreases it. The number of choices is \(O_k(n^{k+1})\). When \(t=k\), the cluster size one is immaterial, and choosing the zero rows alone gives the even smaller count \(O(n^k)\). Opposite nonzero rows are impossible for zero-one entries; proportionality up to sign therefore makes no extra cases. Including columns and the finite \(t\)-range still gives probability \(O_k(n^{k+1}2^{-kn})\), negligible by (6). Even without our upper estimates, the simple lower bound from disjoint repeated pairs already demonstrates this flaw in the single-cluster formulation.

The correct sharp statement is (1)/(4), permitting multiple independent classes of repeated rows or columns. As the polynomial prefactors show, a typical contribution at fixed corank threshold \(k\) comes from \(k\) disjoint pairs, not one cluster of size \(k+1\). This is a correction to the stronger proposed description in [JSS], not a counterexample to their separate exponential-rate Conjecture 1.2.

## 8. Reproducible exact diagnostic

The standalone companion `FixedCorankStirlingElementaryKernelDiagnostic.py` uses integer elimination with exact gcd normalization to compute real ranks. It enumerates all independent bases drawn from projective sign classes in dimensions two through five, checks their exact cube-intersection upper bound, and verifies the elementary coordinate-class equality condition whenever the maximum is attained. It separately enumerates every sign matrix in dimensions two through four and checks the corank and exact row/column defect identities under the sign-to-binary dephasing transformation. The exact replay is:

```
PASS 2520 exact cube-span checks, 1792 equality cases
n=2 exact sign corank distribution [(0, 8), (1, 8)]
n=3 exact sign corank distribution [(0, 192), (1, 288), (2, 32)]
n=4 exact sign corank distribution [(0, 22272), (1, 36864), (2, 6272), (3, 128)]
PASS 66064 exact dephasing / defect checks
```

The diagnostics use no numerical rank threshold. The finite cube-span enumeration tests the exact equality classification in the case where it matters (a maximizer has a sign-generated span), not quantitative stability in changing dimension. Neither this nor the finite rank counts replace the analytic/probabilistic proof of the asymptotic theorem.

## 9. References, antecedents and limitations

[JSS] Vishesh Jain, Ashwin Sah and Mehtaab Sawhney, *Rank deficiency of random matrices*, arXiv:2103.02467 (March 3, 2021), https://arxiv.org/pdf/2103.02467. Actual p.2, paragraph immediately after Conjecture 1.2, states the stronger single-cluster dominant contribution for corank at least \(k\), and explicitly leaves the dense case open. Their Theorem 1.1 gives the logarithmic fixed-\(k\) rate. Proposition 2.2 and its proof in §2.3 already treat the completely compressible case via a net of orthonormal frames, and their Proposition 2.7 the incompressible threshold argument. Our extra centered stability Lemma 4 is what allows the strict-gap refinement of the former, and the new preprint inputs in Sections 2, 4 and 6 give the other necessary refinements.

[X] Xinyuan Xie, *Boolean threshold functions, neuron capacity, and memory retrieval*, arXiv:2609.29756v2 (November 20, 2026), https://arxiv.org/pdf/2609.29756v2. Theorem 3 and Remark 4 (printed p.3) supply (7), and Theorem 7 (printed p.5) supplies (8). The exact exponent and rectangular endpoint are essential, and both are taken as existing preprint theorems. In particular (22) uses the rectangular theorem at \(n-k+1\le n-1\), not an assertion about conditional square matrices.

[HSW] Xuanang Hu, Zeyan Song and Xinglong Wu, *Sharp singularity asymptotics for discrete random matrices*, arXiv:2609.39463v2 (October 16, 2026), https://arxiv.org/pdf/2609.39463v2. Their Corollary 1.2 settles the ordinary leading singularity probability, and their exact arbitrary-parameter Lemma 5.3, (5.2)–(5.5), printed pp.40–41 is the net black box used in Section 2. Lemma 3 explicitly proves the extension from one exposed normal to the uniform collection with fixed \(k\) missing rows. We do not claim to reprove the deep net lemma.

[P] Blake Stone, *Vu's stubborn-matrix conjecture from the new random-span and normal-concentration theorems*, January 1, 2027, immutable https://github.com/blakestone-x/math/blob/4ecebb3544c9560f158e7ae1f171c8b7680dc429/Random-Matrix-Theory/Vu-XieHuSongWu-StubbornSignMatrices-FullLocalResilience-SuperpolynomialNontrivialSingularity-20270101/paper.md . It establishes (1) and (2) for \(k=1\), with the same source dependencies, and thereby resolves Vu's square diagonal-resilience problem. For \(k\ge2\) the present result does not need that companion's theorem, but develops a new completely-compressible proof through the projection-stability and rectangular conditioning steps.

[SW] Zeyan Song and Hanchao Wang, *Rank deficiency of Bernoulli random matrices for growing corank*, arXiv:2607.00495, https://arxiv.org/abs/2607.00495. Their recent growing-corank logarithmic rate for \(k\) of order \(O(\sqrt{\log n})\) is a distinct and important prior; our sharp fixed-\(k\) polynomial prefactors do not assert their growing-\(k\) regime.

The centered extremizer characterization in Section 3 is based on the classical coordinate-pivot cube bound and the classical Littlewood–Offord inequality, and the net covering and occupancy computations are standard ingredients. The new steps are its **dimension-uniform strict-gap stability** away from elementary planes, its combination with the near-elementary pattern conditioning (22), and the \(k\)-row-unexposed use of the new span and tiny-atom inputs. These yield an arbitrary inverse-polynomial remainder at the correct \(2^{-kn}\) scale.

Current exact-source and alternate-terminology searches (including disjoint pairs versus a single cluster and sharp rank-deficiency polynomial prefactors) found no matching theorem. WRS/AIRR raw searches and the source gate found no matching entry; the new growing-corank logarithmic-rate paper is explicitly credited. This bounded comparison does not prove bibliographic priority. The present implications depend on the two late-2026 preprints' theorems as stated; no independent verification of their deep entire proofs is asserted.
