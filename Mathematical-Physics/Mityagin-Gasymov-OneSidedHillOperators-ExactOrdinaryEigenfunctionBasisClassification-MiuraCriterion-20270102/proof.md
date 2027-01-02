# Ordinary-eigenfunction bases for one-sided Hill operators: an exact Miura criterion

## Abstract

We classify ordinary-eigenfunction Schauder bases for complex one-sided Fourier potentials. For any L² potential \(V(x)=v_0+\sum_{k\ge1}v_ke^{2ikx}\) on \((0,\pi)\), the periodic operator has such a basis if and only if it has a Riesz eigenbasis, if and only if \(V-v_0=W^2-W'\) for a positive-frequency, odd-harmonic \(W\in H^1\). This gives an explicit coefficient test. The antiperiodic operator has an ordinary-eigenfunction basis if and only if every odd Fourier coefficient vanishes. Both boundary conditions admit such bases exactly for constant potentials. The reflected negative-frequency versions follow. These results concern ordinary eigenvectors, not bases of root vectors, and resolve the one-sided sector of the finite trigonometric potential question posed in Mityagin's 2015 AIM problem [1]. The general two-sided sector is not addressed.

## 1. Statement

Let \(e_j=\pi^{-1/2}e^{2ijx}\) for periodic boundary conditions and \(e_j=\pi^{-1/2}e^{i(2j+1)x}\) for antiperiodic boundary conditions, \(j\in\mathbb Z\). Write \(V=v_0+Q\) with \(Q\in L^2(0,\pi)\), whose Fourier expansion contains only strictly positive modes \(v_k\), \(k\ge1\). Use the domain \(H^2\) with the chosen boundary conditions on both value and first derivative. The question asks for a Schauder basis consisting only of ordinary eigenvectors, allowing a freely chosen basis within a multiple eigenspace.

**Theorem 1.** For the periodic operator these conditions are equivalent:

(i) an ordinary-eigenfunction Schauder basis exists;

(ii) an ordinary-eigenfunction Riesz basis exists;

(iii) with
\[
W(x)=-\sum_{k\ge1,\ k\ {\rm odd}}\frac{v_k}{2ik}e^{2ikx},
\]
one has \(Q=W^2-W'\) in \(L^2\);

(iv) for every \(n\ge1\),
\[
4v_{2n}+\sum_{\substack{k,l\ge1,\ k,l\ {\rm odd}\\k+l=2n}}\frac{v_kv_l}{kl}=0.
\]
The sum uses ordered pairs. A one-sided trigonometric polynomial is thus decided by finitely many explicit quadratic equalities, testing through the larger of the highest original index and twice the highest odd index (zero if absent).

**Theorem 2.** For antiperiodic boundary conditions, (i) and (ii) are equivalent to \(v_{2n+1}=0\) for all \(n\ge0\). Both boundary conditions admit such bases exactly for constant \(V\).

No assertion is made about an arbitrarily ill-conditioned choice of vectors inside the two-dimensional eigenspaces.

## 2. Triangular compact operators and exact algebraic spectra

Identify the Hilbert space with \(\ell^2(\mathbb Z)\) by Fourier coordinates. The free diagonal \(D\) has entries \(d_j=4j^2+v_0\) or \((2j+1)^2+v_0\). Multiplication by \(Q\) has strictly raising matrix entries \(v_{j-l}\), with nonpositive indices understood as zero. It is relatively bounded with relative bound zero on \(H^2\): the one-dimensional Sobolev interpolation estimate gives
\[
\|Qu\|_2\le\|Q\|_2\|u\|_\infty\le\epsilon\|u''\|_2+C_\epsilon\|u\|_2
\]
for every \(\epsilon>0\). Hence \(D+tQ\) is closed on the stated domain, \(0\le t\le1\).

**Lemma.** A compact operator \(K\) on \(\ell^2(\mathbb Z)\) with \(K_{jl}=0\) whenever \(j\le l\) is quasinilpotent. Indeed, if \(Kx=\mu x\), \(\mu\ne0\), project to \(j\le-N\) using \(P_N\). Then \(P_NK=P_NKP_N\) and \(\|P_NK\|\to0\) by compactness and strong convergence of \(P_N\) to zero. Thus \(P_Nx=0\) for large \(N\). The remaining coordinate equations propagate zero successively upward. This contradicts \(x\ne0\); all nonzero spectral points of a compact operator are eigenvalues. The same lemma works on a parity class.

For \(z\notin\{d_j:j\in\mathbb Z\}\), \(K(z)=Q(D-z)^{-1}\) is Hilbert–Schmidt:
\[
\|K(z)\|_{S_2}^2=\sum_{j,l}\frac{|v_{j-l}|^2}{|d_l-z|^2}
=\sum_{k\ge1}|v_k|^2\sum_l|d_l-z|^{-2}<\infty.
\]
It is strictly raising. Thus the lemma gives
\[
(D+tQ-z)^{-1}=(D-z)^{-1}(I+tK(z))^{-1}.
\]
This resolvent is compact. On any small circle around a distinct free eigenvalue containing no other free eigenvalue, the Riesz projections are norm-continuous in \(t\). Their finite ranks are constant and equal the free multiplicity. Consequently the exact spectrum including algebraic multiplicities is the free spectrum: the periodic ground eigenvalue is simple, all other periodic eigenvalues double, and every antiperiodic eigenvalue double.

## 3. Necessary resonance obstructions

Fix a double free eigenvalue \(\lambda\), with resonant Fourier indices \(j_0<j_1\), and put \(N=j_1-j_0\). For the periodic problem \(j_0=-n,j_1=n,N=2n\), \(n\ge1\); for antiperiodic \(j_0=-n-1,j_1=n,N=2n+1\), \(n\ge0\).

Every eigenvector \(u\) vanishes below \(j_0\) in Fourier coordinates. In fact on the tail \(j\le-M<j_0\) the equation is \(P_Mu=-T_MP_Mu\), where
\[
(T_M)_{jl}=(d_j-\lambda)^{-1}v_{j-l},\qquad j,l\le-M.
\]
Its Hilbert–Schmidt norm squared is at most \(\|v\|_{\ell^2}^2\sum_{j\le-M}|d_j-\lambda|^{-2}\to0\). The matrix formula agrees with multiplication on \(H^2\) by Fourier approximation and boundedness from \(H^2\) to \(L^2\). Thus \(P_Mu=0\) for sufficiently large \(M\), and the scalar recurrence propagates zero through all remaining indices below \(j_0\).

Define \(a_0=1\) and for \(1\le r<N\),
\[
a_r=-\frac{\sum_{k=1}^r v_k a_{r-k}}{4r(r-N)}.
\]
Indeed \(d_{j_0+r}-\lambda=4r(r-N)\) for both boundary conditions. The coefficient at \(j_0+r\) equals \(u_{j_0}a_r\). At the next resonant index \(j_1\) the equation imposes \(u_{j_0}F_N(v)=0\), where
\[
F_N(v)=v_N+\sum_{k=1}^{N-1}v_k a_{N-k}.
\]
This is linear in \(v_N\), with coefficient one and the remaining polynomial in previous coefficients. If \(F_N\ne0\), then \(u_{j_0}=0\), all intermediate coefficients vanish, and all later coefficients are determined uniquely by \(u_{j_1}\) by the upward recurrence. The eigenspace is therefore one-dimensional, since its algebraic multiplicity is two.

An ordinary-eigenfunction Schauder basis requires every corresponding \(F_N=0\). Indeed applying the bounded Riesz projection to a basis expansion shows that its entire range lies in the ordinary eigenspace, since each eigenvector at any other eigenvalue is annihilated, and the ordinary eigenspace is closed. Periodic conditions therefore determine every even coefficient uniquely in terms of all previous coefficients. Antiperiodic conditions force all odd coefficients to vanish: start with \(F_1=v_1=0\); if all smaller odd coefficients vanish, the recurrence gives \(a_r=0\) at odd \(r<N\), so every summand in \(F_N-v_N\) vanishes when \(N\) is odd.

## 4. A first-order square root and the periodic Riesz basis

Let \(W\) be the function in Theorem 1. Its positive odd coefficients \(w_k=-v_k/(2ik)\) satisfy \(\sum k^2|w_k|^2<\infty\) and \(\sum|w_k|<\infty\) by Cauchy–Schwarz. Hence \(W\in H^1\), \(W^2\in H^1\), and \(W^2-W'\in L^2\). Let \(T\) denote unitary translation by \(\pi/2\) on periodic functions. Then \(T^2=I\), \(T\partial T=\partial\), \(TWT=-W\). Define
\[
L=T(\partial+W), \qquad \mathcal D(L)=H^1_{\rm per}.
\]
Its square has domain exactly \(H^2_{\rm per}\): if \(u\in H^1_{\rm per}\) and \(Lu\in H^1_{\rm per}\), then \(u'=TLu-Wu\in H^1_{\rm per}\) because \(H^1\) is an algebra. Conversely \(H^2_{\rm per}\) satisfies these conditions. Direct multiplication yields
\[
L^2=(\partial-W)(\partial+W)=\partial^2+W'-W^2=-(H-v_0)
\]
when \(Q=W^2-W'\).

In Fourier coordinates \(L=L_0+B\), where \(L_0=T\partial\) has diagonal \(\ell_j=2ij(-1)^j\) and \(B=TW\) is bounded, with entries \((-1)^jw_{j-l}\) supported only on strictly raising odd shifts. The entries \(\ell_j\) are a permutation of all integer multiples of \(2i\); distinct entries are separated by at least two. For any \(z\) outside them, \(B(L_0-z)^{-1}\) is compact and strictly raising. The lemma yields invertibility along the homotopy \(L_0+tB\) outside the free spectrum. By compact resolvent and Riesz projection rank continuity, each \(\ell_j\) is a simple eigenvalue. The tail argument of Section 3 applies here even more directly since \(B\) is bounded and \(\sup_{k\le-M}|\ell_k-\ell_j|^{-1}\to0\); it shows that an eigenvector vanishes at indices \(k<j\). Its \(j\)-th coefficient cannot vanish or the upward recurrence would make it identically zero. Normalize \(x_j=e_j+r_j\), with \(r_j\) supported at \(k>j\).

We prove the global Riesz property directly. Let \(R_j\) be diagonal with entries \((\ell_k-\ell_j)^{-1}\) for \(k\ne j\) and zero at \(j\). Then \(\|R_j\|\le1/2\), and
\[
(I+R_jB)r_j=-R_jBe_j.
\]
For large \(|j|\), \(\|(R_jB)^2\|=o(1)\). To see this, split \(B=B_s+B_l\) into positive odd shifts of length at most \(|j|\) and longer shifts. The long part has norm bounded by \(\sum_{r>|j|}|w_r|=o(1)\). All terms involving it in the square are \(o(1)\). For a term with two short shifts, the intermediate and final indices \(k,l=k+r\), \(r\) odd and \(r\le|j|\), satisfy
\[
|\ell_l+\ell_k|=2r,\qquad
|\ell_l-\ell_j|+|\ell_k-\ell_j|\ge4|j|-2r\ge2|j|.
\]
If either index equals \(j\), the term vanishes there. Otherwise both denominators have magnitude at least two and one has magnitude at least \(|j|\). The norm of the corresponding weighted two-shift term is bounded by the product of the coefficient magnitudes divided by \(2|j|\). Summing over both shifts yields \(O(\|w\|_{\ell^1}^2/|j|)\), proving the claim. It follows that \(I+R_jB\) has a uniformly bounded inverse for large \(|j|\), by multiplication of \(I-R_jB\) by the Neumann inverse of \(I-(R_jB)^2\).

Moreover, \(\|R_jBe_j\|=O(|j|^{-1})\). For short odd \(r\) the denominator is \(|\ell_{j+r}-\ell_j|=2|2j+r|\ge2|j|\). For long odd \(r\) it is at least two and \(\sum_{r>|j|}|w_r|^2\le(4j^2)^{-1}\sum|v_r|^2\). Thus \(\|r_j\|=O(|j|^{-1})\).

Define the column operator \(U=I+C\) by \(Ue_j=x_j\). Since \(\sum_j\|r_j\|^2<\infty\), \(C\) is Hilbert–Schmidt, and it is strictly raising. The compact-operator lemma proves that \(U\) is invertible, not merely Fredholm. Thus these vectors form a Riesz basis. Each belongs to the domain of \(L^2\) because \(Lx_j=\ell_jx_j\in\mathcal D(L)\), and is an ordinary eigenvector of \(H=v_0-L^2\). This proves sufficiency without assuming completeness of eigenvectors of \(H\).

## 5. Identification of every periodic potential

Suppose the periodic operator has an ordinary-eigenfunction Schauder basis. Section 3 gives \(F_{2n}(v)=0\) for every \(n\). Construct \(W\) from its odd coefficients and set \(\widetilde Q=W^2-W'\). The odd coefficients of \(\widetilde Q\) are exactly those of \(Q\), since \(W^2\) has even modes only. Section 4 gives a Riesz eigenbasis for \(\widetilde Q\), so all its resonance obstructions vanish as well. Induct over \(n\): since both \(F_{2n}\) are linear with coefficient one in the respective coefficient at \(2n\), and all other terms use lower indices only, the even coefficients coincide. Equality of all Fourier coefficients gives \(Q=\widetilde Q\) in \(L^2\). Expanding this identity yields condition (iv). The converse was proved in Section 4.

## 6. Antiperiodic sufficiency

Suppose odd coefficients vanish. The Fourier parity classes \(j\equiv 0,1\pmod2\) are invariant since every shift of \(Q\) is even. The two free partners \(j,-j-1\) lie in opposite classes. The diagonal spectrum is therefore simple within each class, and Section 2 applied separately gives exact simple algebraic spectrum. Normalize the eigenvectors \(x_j=e_j+r_j\) with \(r_j\) supported on higher indices in the same class, by the tail argument and recurrence above.

Let \(R_j\) be the reduced diagonal inverse on the class. Its product with \(Q\) extends to a Hilbert–Schmidt matrix:
\[
\|R_jQ\|_{S_2}^2\le\|v\|_{\ell^2}^2
\sum_{\substack{k\equiv j\pmod2\\k\ne j}}
\frac{1}{16(k-j)^2(k+j+1)^2}=O((1+|j|)^{-2}).
\]
Indeed both integer factors are nonzero; their absolute values sum to at least \(|2j+1|\), so one is at least \(|2j+1|/2\). Partition according to which is large and bound the remaining inverse-square sum by the universal sum over nonzero integers. The matrix extension agrees with the product on \(H^2\). Thus \(I+R_jQ\) is uniformly invertible for large \(|j|\), and the eigenvector identity \((I+R_jQ)r_j=-R_jQe_j\) gives \(\|r_j\|=O(|j|^{-1})\). The full column operator on both classes is again \(I+C\) with strictly raising Hilbert–Schmidt \(C\), hence invertible. This is the desired Riesz eigenbasis.

Both bases together force all odd coefficients to vanish by Theorem 2. Then \(W=0\), and Theorem 1 forces \(Q=0\). Reflection \(x\mapsto\pi-x\) unitarily preserves each boundary condition and exchanges positive and negative Fourier sectors, giving their reflected classifications.

## 7. Examples and scope

The potential \(Q(x)=ae^{2ix}-(a^2/4)e^{4ix}\) has a periodic Riesz eigenbasis for every complex \(a\), but no antiperiodic eigenbasis unless \(a=0\). A nonzero single odd harmonic alone fails the periodic criterion at twice its index; a single nonzero even harmonic alone also fails it at its index. Every purely even positive-frequency potential instead has an antiperiodic Riesz eigenbasis.

The one-sided free spectral phenomenon belongs to the Gasymov tradition [2]. Guillemin–Uribe studied the finite-interval periodic \(L^2\) root functions [5], and Veliev gives the one-sided Floquet spectrum already for \(L^1\) potentials [6, Theorem 1]. The compact triangular argument is included for self-contained algebraic multiplicity control, not as a first one-sided spectral theorem. In fact the resonance polynomial \(F_N\) above expands over ordered compositions of \(N\), with denominator factors \(4r(N-r)\) at intermediate partial sums \(r\); after rescaling \((0,\pi)\) to \((0,1)\), this is precisely Veliev's generalized norming number [6, Eq. (37)] up to the overall potential scaling. Its recurrence and inverse data antecedent are credited explicitly. The ordinary-eigenfunction criterion differs from general Hill-operator criteria for Riesz bases of root functions [3,4]; defective double free eigenvalues are not repaired by generalized eigenvectors in this question. The half-period antisymmetric superpotential and resulting partner translation are the self-isospectral supersymmetric construction of Dunne–Feinberg [7, Eqs. (8)–(9)]. Hemery–Veselov [8, §1] review the real Whittaker–Hill semifinite-gap family and the classical real half-period characterization for closed odd gaps. Neither construction nor real spectral-gap phenomenon is claimed new. The assertion here is necessity and sufficiency of an explicit Miura coefficient condition throughout the one-sided L² class.

## References

[1] B. Mityagin, AIM 2015 Problem 23, https://nsa.fjfi.cvut.cz/problems/04_AIM_2015/2015-23/2015-23_AIM_Mityagin.pdf .

[2] M. G. Gasymov, Spectral analysis of a class of second-order non-self-adjoint differential operators, Functional Analysis and Its Applications 14 (1980), 11–15.

[3] P. Djakov and B. Mityagin, Criteria for existence of Riesz bases consisting of root functions of Hill and 1D Dirac operators, arXiv:1106.5774; spectral decompositions of Hill operators with trigonometric polynomial potentials, arXiv:0911.3218.

[4] F. Gesztesy and V. Tkachenko, A Schauder and Riesz basis criterion for non-self-adjoint Schrödinger operators with periodic and antiperiodic boundary conditions, arXiv:1104.4846.

[5] V. Guillemin and A. Uribe, Hardy functions and the inverse spectral method, Communications in Partial Differential Equations **8** (1983), 1455–1474.

[6] O. A. Veliev, Spectral problems of a class of non-self-adjoint one-dimensional Schrödinger operators, arXiv:1204.3613v3 (2014), especially Theorem 1 and Eqs. (35)–(39), (64)–(65); see its introduction for Pastur–Tkachenko inverse spectral antecedents. https://arxiv.org/pdf/1204.3613v3

[7] G. Dunne and J. Feinberg, Self-isospectral periodic potentials and supersymmetric quantum mechanics, Physical Review D **57** (1998), 1271–1276; arXiv:hep-th/9706012, Eqs. (8)–(9). https://arxiv.org/pdf/hep-th/9706012

[8] A. D. Hemery and A. P. Veselov, Whittaker-Hill equation and semifinite-gap Schrödinger operators, arXiv:0906.1697v2, §1. https://arxiv.org/pdf/0906.1697

## Validation and prior scope

Direct primary inspection of the actual 2015 AIM question confirms the interval, boundary conditions, finite Laurent polynomial and ordinary eigenfunction wording. The result here is explicitly confined to one-sided potentials, with the stated all-L² extension. The director and two independent reviewers (prior and discovery) reconstructed the complete 14,449-byte mathematical text and found no gap; the current and raw title/abstract gates on January 2, 2027 (WRS 14,045; AIRR 5,335) found no exact one-sided Miura equivalence. The repository direct gate found no exact antecedent. The closest classical ingredients are credited above. No external peer review or exhaustive historical-priority claim is implied.
