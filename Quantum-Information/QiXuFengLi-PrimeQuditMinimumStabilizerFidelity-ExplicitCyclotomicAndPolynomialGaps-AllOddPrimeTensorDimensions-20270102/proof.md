# Explicit gaps above the 2-design stabilizer-fidelity bound in odd-prime tensor dimensions

## Abstract

The recent agnostic-learning result of Qi–Xu–Feng–Li gives the single-qudit stabilizer-fidelity bound \(F(\psi)\ge2/(p+1)\) in odd prime dimension p. The qualitative strictness for p≥5 and the equality orbit at p=3 already follow from earlier complete-MUB support results of Li and Fiorentino–Weigert. We give an independent short proof and, more importantly, an explicit effective positive gap for every p≥5. The mechanism is a cyclotomic integrality constraint on the 0-or-maximum MUB tomography reconstruction. A rank-one reconstruction remains rank one under all Galois embeddings. This forces an integer sum of p-th roots of unity of modulus p in every embedding to equal p times a root of unity, which is incompatible with the actual multiplicity range of the MUB coefficients in p≥5. We give an elementary rounding argument and algebraic norm lower bound for the explicit gap. A rank-code projection moment principle propagates the gap to every tensor dimension over p≥5, and an independent Boolean incidence contradiction gives an explicit polynomial relative gap for every odd-prime tensor dimension with at least two qudits. In every odd prime tensor dimension other than 3, the two-design bound is separated by the stated effective positive factor. No exact value of the minimum in any of those larger dimensions is claimed.

## 1. Statement and preliminary identities

Let p be an odd prime, \(\omega=e^{2\pi i/p}\), and let the stabilizer rays in \(\mathbb C^p\) be the union of the computational basis \(\{|j\rangle:j\in\mathbb F_p\}\) and the p bases of quadratic chirps
\[
 |a,b\rangle=p^{-1/2}\sum_{j\in\mathbb F_p}
                \omega^{aj^2+bj}|j\rangle,\qquad
                              a,b\in\mathbb F_p .
\]
These are the complete p+1 Pauli mutually unbiased bases (MUBs). Denote the p vectors in basis B by rank-one projectors \(P_{B,x}\), where x runs through its p labels. For a unit vector ψ with \(\rho=|\psi\rangle\langle\psi|\), set \(q_{B,x}=\operatorname{Tr}(\rho P_{B,x})\) and
\[
                          F(\psi)=\max_{B,x}q_{B,x}.
\]

**Theorem.** For every p≥5 prime and every normalized ψ,
\[
 F(\psi)\ \ge\ {2\over p+1}+\delta_p,\qquad
 \delta_p={2^{-(p-2)}[p(p+1)]^{-2(p-1)}
                         \over6(p+1)^2}>0.
 \tag{1}
\]
For p=3, \(F(\psi)\ge1/2\) with equality if and only if ψ is Clifford-equivalent, up to an overall phase, to \((|1\rangle-|2\rangle)/\sqrt2\). The known lower bound \(2/(p+1)\) is credited to [QXFL26] Theorem 8 (it is also the usual second-moment consequence of the complete stabilizer MUBs); our scope is the explicit quantitative effective separation and the stronger tensor-dimensional polynomial gap, not the first bound or the first qualitative strictness/equality classification: [Li26] Theorem 1.1 and [FW22] Theorem 7 already imply the corresponding qualitative single-qudit statements by the equality support-count criterion of (4). Our single-qudit cyclotomic argument provides a different self-contained derivation specifically for the flat probabilities and an effective error estimate.

For completeness, the MUB projector relations are
\[
 \operatorname{Tr}(P_{B,x}P_{B,y})=\delta_{xy},\qquad
 \operatorname{Tr}(P_{B,x}P_{C,y})=1/p \quad(B\ne C).
\]
The computational/chirp relation follows from their coefficients. Between two chirp bases of different slope, the quadratic Gauss sum has squared modulus p: for nonzero quadratic coefficient, expand the squared sum and use the invertible change of variables \(u=j-k,v=j+k\); summing \(\omega^{\alpha uv+\beta u}\) first in v leaves only u=0. Same-slope bases are orthonormal by Fourier orthogonality. They are exactly the p+1 Pauli eigenbases because the computational line has p distinct eigenstates and every nonvertical Pauli line has these chirp eigenstates after relabeling linear and quadratic phases (2 is invertible). Distinct lines exhaust the one-qudit isotropic line possibilities.

For any Hermitian trace-one matrix R and the probabilities \(r_{B,x}=\operatorname{Tr}(RP_{B,x})\) (not necessarily nonnegative), MUB tomography is
\[
                  R=\sum_{B,x}r_{B,x}P_{B,x}-I.                    \tag{2}
\]
One proof: each traceless diagonal subspace \(V_B=\{\sum_x c_xP_{B,x}:\sum_x c_x=0,\ c_x\in\mathbb R\}\) has real dimension p−1 and the MUB relations make the different \(V_B\) Hilbert–Schmidt orthogonal. Their direct sum has dimension \((p+1)(p-1)=p^2-1\), exactly the traceless Hermitian matrices. Each traceless part of a basis's diagonal projection is \(\sum_x(r_{B,x}-1/p)P_{B,x}\). Summing these orthogonal projections of \(R-I/p\) gives (2). The same relations imply
\[
  \sum_{B,x} q_{B,x}=p+1,\qquad
  \sum_{B,x} q_{B,x}^2=\operatorname{Tr}(\rho^2)+1=2,              \tag{3}
\]
because \(\operatorname{Tr}(\rho(\sum qP-I))=\sum q^2-1\). Consequently
\[
 F(\psi)(p+1)-2=\sum_{B,x}q_{B,x}[F(\psi)-q_{B,x}]\ge0.            \tag{4}
\]
This recovers the MUB 2-design bound \(f_*:=2/(p+1)\). Equality in (4) requires every q to be 0 or \(f_*\). The probabilities in every basis sum to1, so exactly \(m=(p+1)/2\) of each basis's probabilities are nonzero. Section 2 gives the obstruction to such a table.

## 2. Cyclotomic obstruction to rounded rank-one tomography

For each basis B choose an arbitrary subset \(S_B\) of exactly \(m=(p+1)/2\) outcomes. Define
\[
           R=f_*\sum_B\sum_{x\in S_B}P_{B,x}-I.                  \tag{5}
\]
This is a Hermitian p×p matrix over the cyclotomic field \(K=\mathbb Q(\omega)\) and \(\operatorname{Tr}R=f_*(p+1)m-p=1\). Each summand over one basis B is an orthogonal projector \(Q_B\le I\); consequently \( -I\le R\le I\), since \(f_*(p+1)=2\).

**Lemma.** For p≥5 prime, no matrix (5) is an idempotent.

Proof. Suppose \(R^2=R\). Its Hermitian idempotence and trace one imply that R is a positive rank-one projector. For any \(\sigma_t\in\operatorname{Gal}(K/\mathbb Q)\), given by \(\omega\mapsto\omega^t\) with \(t=1,\dots,p-1\), apply the automorphism to every matrix entry. Each computational projector remains fixed, and each chirp projector is sent to the chirp projector with slope ta and label tb. Consequently the entire selected projector table is permuted to another table with exactly m entries retained in each basis; \(R^{\sigma_t}\) is Hermitian. Alternatively Hermitian symmetry follows because complex conjugation commutes with every automorphism of this abelian Galois group. The identities \((R^{\sigma_t})^2=R^{\sigma_t}\) and \(\operatorname{Tr}(R^{\sigma_t})=1\) are exact algebraic identities, so these conjugates also are rank-one positive projectors.

The diagonal entries of every \(R^{\sigma_t}\) in the computational basis are identical to those of R: each of the p chirp bases contributes \(m/p\) on each diagonal before multiplication by \(f_*\), and \(f_*m=1\), so
\[
 R_{jj}=f_*{\bf1}_{j\in S_\infty}.                               \tag{6}
\]
Choose distinct \(j,k\in S_\infty\) (m≥2). For every t, the rank-one projector property and (6) give
\[
                          |\sigma_t(R_{jk})|=f_* .               \tag{7}
\]
On the other hand the chirp projector formula for off-diagonal entries gives
\[
          R_{jk}={f_*\over p}\, z,\qquad
    z=\sum_{a\in\mathbb F_p}\sum_{b\in S_a}
                      \omega^{a(j^2-k^2)+b(j-k)}
             =\sum_{r=0}^{p-1}N_r\omega^r .                     \tag{8}
\]
The integers \(N_r\) count occurrences of each residue. For each fixed a the exponent is an injective function of b because \(j-k\ne0\); at most one b in that basis contributes to any r. Hence
\[
                    0\le N_r\le p,\qquad \sum_rN_r=pm.           \tag{9}
\]
By (7) every Galois conjugate of z has modulus p. In particular \(z\bar z=p^2\) in K. The following classical cyclotomic facts yield a very restrictive consequence.

The ring of integers of \(K=\mathbb Q(\omega)\) is \(\mathbb Z[\omega]\); the rational prime p is totally ramified, its unique prime ideal being \(\mathfrak p=(1-\omega)\), with \((p)=\mathfrak p^{p-1}\). Complex conjugation fixes this unique prime. The ideal factorization of \(z\bar z=p^2\) therefore shows that the nonzero algebraic integer z has no prime divisors except \(\mathfrak p\), and that its valuation at \(\mathfrak p\) is precisely p−1 (twice that valuation equals \(2(p-1)\)). Thus \(z/p\) is an algebraic integer, in fact a unit in \(\mathbb Z[\omega]\). All its conjugates have modulus one. Kronecker's theorem for algebraic integers implies that \(z/p\) is a root of unity; the roots of unity of this prime cyclotomic field are exactly \(\{\pm\omega^\ell:\ell\in\mathbb F_p\}\). These are standard prime cyclotomic field facts [Wash], not novel number theory. For example the last description also follows by considering the ramified primes of any cyclotomic subfield generated by a root of unity: p is the only possible odd ramified prime, the 2-power order is at most2, and the degree \(p^{a-1}(p-1)\) of the p-power cyclotomic subfield must divide p−1, so \(a\le1\).

Consequently \(z=\varepsilon_0 p\omega^\ell\) for some \(\varepsilon_0=\pm1\). Since the minimal polynomial of \(\omega\) is the degree-p−1 polynomial \(1+X+\cdots+X^{p-1}\), the identity
\[
                  \sum_{r=0}^{p-1}(N_r-\varepsilon_0 p
                              \delta_{r\ell})\omega^r=0
\]
forces all its p coefficients to equal one integer c. Summing coefficients and using (9) gives \(pc=pm-\varepsilon_0p\), so \(c=m-\varepsilon_0\) and
\[
                 N_\ell=m-\varepsilon_0+\varepsilon_0 p.
\]
If \(\varepsilon_0=+1\), then \(N_\ell=m-1+p>p\) since m>1. If \(\varepsilon_0=-1\), then \(N_\ell=m+1-p=(3-p)/2<0\) for p≥5. Both violate (9). Thus no idempotent R of form (5) exists. ∎

By (2) and the equality condition of (4), any ψ with \(F(\psi)=f_*\) would produce exactly an idempotent (5), proving strictness already. The next section supplies the stated uniform effective bound over ψ without invoking compactness alone.

## 3. Effective separation from the MUB lower bound

Write \(F=f_*+\eta\) with \(\eta\ge0\). For each basis and outcome set \(a_{B,x}=1\) if \(q_{B,x}\ge F/2\) and zero otherwise. Ties can be assigned either way. Because \(0\le q\le F\),
\[
 |q-Fa|=\min(q,F-q)\le {2q(F-q)\over F}.
\]
Using (4) and \(F\ge f_*=2/(p+1)\) gives
\[
        \sum_{B,x}|q_{B,x}-F a_{B,x}|
              \le {2(p+1)\eta\over F}
              \le (p+1)^2\eta .                                \tag{10}
\]
In each basis any selected outcome has \(q\ge F/2\), while the probabilities sum to1, so the total number of selected outcomes in all p+1 bases is at most \(2(p+1)/F\le(p+1)^2\). Therefore
\[
             E:=\sum_{B,x}|q_{B,x}-f_*a_{B,x}|
                         \le2(p+1)^2\eta .                     \tag{11}
\]
If \(\eta\ge1/[2(p+1)^3]\), it already exceeds the right side gap δ_p in (1) (as p≥5 and δ_p is manifestly smaller). Otherwise \(E<1/(p+1)=f_*/2\). For each basis, summing the errors in that basis gives
\[
      \big|1-f_*\sum_x a_{B,x}\big|\le E<f_*/2 .
\]
Since \(1=f_*m\) and the selected count is an integer, this forces \(\sum_xa_{B,x}=m\) in every basis. Define R by (5) from these subsets; (2), (11) and \(\|P_{B,x}\|=1\) give
\[
                          \|R-\rho\|\le E\le2(p+1)^2\eta.        \tag{12}
\]
Here and below \(\|\cdot\|\) is the usual matrix operator norm.

By the Lemma \(R^2-R\ne0\). Put \(N=p(p+1)\). The entries of \(NR\) are algebraic integers in \(\mathbb Z[\omega]\), because the coefficients in (5) are \(2/(p+1)\), chirp entries are \(p^{-1}\) times a root of unity, and computational entries are integral. Hence all entries of \(N^2(R^2-R)\) are algebraic integers in K. Choose one nonzero such entry \(\alpha\). Its field norm \(N_{K/\mathbb Q}(\alpha)\) is a nonzero rational integer, so
\[
                          \prod_{t=1}^{p-1}|\sigma_t(\alpha)|\ge1.
 \tag{13}
\]
For each t the matrix \(R^{\sigma_t}\) is of the same form (5) with permuted MUB subsets, so its norm is at most1 (the earlier projector sum argument is valid without idempotence). Hence \(\|(R^{\sigma_t})^2-R^{\sigma_t}\|\le2\), and every \(|\sigma_t(\alpha)|\le2N^2\). Keeping the identity embedding factor separate in (13) yields
\[
     \|R^2-R\|\ge {|\alpha|\over N^2}
                 \ge 2^{-(p-2)}N^{-2(p-1)}.                    \tag{14}
\]
Finally since \(\rho^2=\rho\) and both \(\|\rho\|,\|R\|\le1\), the exact identity
\[
       R^2-R=(R-\rho)R+\rho(R-\rho)-(R-\rho)
\]
gives \(\|R^2-R\|\le3\|R-\rho\|\le6(p+1)^2\eta\). Combining with (14) proves \(\eta\ge\delta_p\). This is the claimed explicit positive constant. It is an effective algebraic norm bound, not a sharp asymptotic estimate.

## 4. Qutrit equality

For p=3, equality in (4) again gives a rank-one projector of type (5), supported in the computational basis on exactly m=2 indices j,k. The algebraic argument (6)–(9) and subsequent root-of-unity conclusion still holds; at p=3 the sign + is impossible and sign − is allowed, yielding \(z=-3\omega^\ell\), hence \(R_{jk}=-\omega^\ell/2\). Its diagonal entries on j,k are 1/2 and all others zero. Thus the ray is a two-coordinate vector with equal moduli and relative phase a negative cube root of unity. A displacement and a nonzero computational scaling (both Cliffords) carry j,k to1,2; an appropriate modulation Clifford corrects their relative cube-root phase, leaving the ray of \((|1\rangle-|2\rangle)/\sqrt2\).

Conversely for this state the computational overlap squares are \(0,1/2,1/2\). In a chirp basis of slope a, label b, the overlap square is
\[
          {1\over6}|\omega^{a+b}-\omega^{a+2b}|^2
\]
since the squares of 1 and2 coincide modulo3. It is zero for b=0 and 1/2 otherwise. Thus F=1/2. Single-qudit Cliffords permute all stabilizer rays and preserve F, proving precisely the asserted equality class. The qutrit Strange state and its overlap 1/2 are classical. In fact [FW22] Theorem 7 already classifies all nine qutrit rays saturating its total-support uncertainty bound; the equality condition of (4) is a special case, so our orbit characterization is an independent elementary derivation, not a first classification.


## 5. All tensor dimensions and a two-qutrit quantitative obstruction

Write \(f_{p,n}=\min_{\|\Psi\|=1}F(\Psi)\) on n qudits of odd prime local dimension p, where F is the maximum squared overlap with a pure n-qudit stabilizer. The minimum exists by compactness of the unit sphere and continuity of the maximum of finitely many functions.

**Theorem 2.** The two-design lower bound \(f_{p,n}\ge2/(p^n+1)\) is strict for every odd-prime tensor dimension except \((p,n)=(3,1)\). More precisely, for all n≥1 and p≥5 prime,
\[
        f_{p,n}\ \ge\ {\,2+(p+1)\delta_p\,\over p^n+1},
 \tag{15}
\]
with the explicit positive \(\delta_p\) in (1). For every odd prime p and n≥2 the stronger polynomial-scale bound
\[
 f_{p,n}\ \ge\ {\,2+\kappa_p\,\over p^n+1},\qquad
 \kappa_p={2(p-1)\over3(p+1)(p^2+1)^2(2p^2+1)}>0                \tag{16}
\]
holds. In particular \(\kappa_3=1/5700\), and \(\kappa_p\sim1/(3p^6)\) as p tends to infinity through primes.
In particular for each fixed odd prime p the usual dimension-dependent two-design bound is uniformly separated by a positive multiplicative factor independent of tensor length (except the single-qutrit attaining case). The constants are not optimized, and no exact tensor-dimension minimum beyond the single qutrit is claimed.

### 5.1 A rank-code fidelity propagation inequality

Let \(d=p^n\), \(r=p^k\) with \(1\le k\le n\), and let \(s=n-k\). We use the standard stabilizer symplectic label space \(\mathbb F_p^{2n}\) with Weyl operators \(W(v)\) normalized so \(\operatorname{Tr}(W(v)^\dagger W(w))=d\delta_{v,w}\) and \(W(v)W(w)=W(v+w)\) on each isotropic subspace with the symmetric Weyl phase normalization (possible in odd characteristic). Given an isotropic subspace S of dimension s and a unit-modulus additive character χ on S, its rank-r stabilizer projector is
\[
                  \Pi_{S,\chi}={r\over d}
                             \sum_{v\in S}\overline{\chi(v)}W(v).
 \tag{17}
\]
Indeed an isotropic subspace gives a commuting Pauli representation, and the character sum is its common eigenspace projector. It has trace r since only the identity Weyl label has nonzero trace; this also proves its rank. All such code projectors have rank r and every fixed one can be sent to the code with s frozen qudits and k free logical qudits by a Clifford: extend an isotropic basis of S to a symplectic basis of the label space, implement the resulting label transformation by a Clifford, and correct character phases by a Pauli operator. These are the standard prime-qudit stabilizer normal forms.

For an arbitrary normalized Ψ put \(P_{S,\chi}=\langle\Psi|\Pi_{S,\chi}|\Psi\rangle\) and \(w(v)=\langle\Psi|W(v)|\Psi\rangle\). Average S uniformly over isotropic subspaces of dimension s, and χ uniformly over its \(p^s\) characters. Orthogonality of characters and positivity of the projectors give
\[
       \mathbb E_\chi P_{S,\chi}=r/d,\qquad
       \mathbb E_\chi P_{S,\chi}^2=(r/d)^2\sum_{v\in S}|w(v)|^2.
 \tag{18}
\]
The symplectic group acts transitively on nonzero labels, and its action permutes the isotropic subspaces of dimension s. Thus every nonzero v has the same inclusion probability \((p^s-1)/(d^2-1)\), by summing the indicators of \(v\in S\) over the \(d^2-1\) nonzero labels. Also \(\sum_v|w(v)|^2=d\) by Parseval in the Weyl matrix basis and rank-one purity of \(|\Psi\rangle\langle\Psi|\), and \(w(0)=1\). Averaging (18) therefore gives the exact first two moments
\[
 \mathbb E P=r/d,\qquad
 \mathbb E P^2=(r/d)^2\left[1+{p^s-1\over d^2-1}(d-1)\right]
                    ={r(r+1)\over d(d+1)}.                      \tag{19}
\]
Since P≥0, its maximum is at least the ratio of these two moments, i.e. \((r+1)/(d+1)\). For a code attaining at least this value, let \(P>0\) be its mass and \(\Psi'\) the corresponding normalized vector of its k logical qudits (use the Clifford normal form of (17)). Every pure k-qudit logical stabilizer, encoded in that code, is a pure n-qudit stabilizer because it is a Clifford image of the tensor product of a pure stabilizer with s frozen computational qudits. Consequently
\[
         F(\Psi)\ge P\,F(\Psi')\ge {r+1\over d+1}\, f_{p,k}.
\]
Taking the minimum over Ψ gives the propagation inequality
\[
                    f_{p,n}\ge {p^k+1\over p^n+1}\, f_{p,k}.
 \tag{20}
\]
It is valid for every 1≤k≤n. Taking k=1 in (20) and using (1) proves (15).

### 5.2 Polynomial-scale two-qudit gap in every odd prime

We prove
\[
 f_{p,2}\ge {2\over p^2+1}+\delta_{p,2},\qquad
 \delta_{p,2}={2(p-1)\over3(p+1)(p^2+1)^3(2p^2+1)},              \tag{21}
\]
and then apply (20) with k=2. Put \(d=p^2\) and \(f_d=2/(d+1)\). There are exactly \(L_d=d(p+1)(p^2+1)\) pure stabilizer rays in the two-qudit dimension. To check this, the number of ordered linearly independent mutually symplectically orthogonal pairs \((u,v)\) in the 4-dimensional symplectic label space is
\[
                   (p^4-1)(p^3-p).
\]
Here u is any nonzero label and v lies in its three-dimensional perpendicular subspace, excluding the p multiples of u. Each isotropic two-dimensional subspace has \((p^2-1)(p^2-p)\) ordered bases, so the Lagrangian count is
\[
     {(p^4-1)(p^3-p)\over(p^2-1)(p^2-p)}=(p+1)(p^2+1).
\]
Each has \(p^2=d\) characters. Their rank-one projectors are distinct: orthogonality of the Weyl basis in (17) identifies the label support and character of each projector. Thus the claimed count \(L_d\) follows, and in particular \(L_9=360\) for p=3.

Formula (19) with r=1 gives the first and second moment identities for the uniform ensemble of all pure stabilizers. For \(q_i=\langle\Psi|P_i|\Psi\rangle\), indexed by all \(L_d\) stabilizer rays, we have
\[
        \sum_i q_i=L_d/d,\qquad
                   \sum_i q_i^2={2L_d\over d(d+1)} .
\]
Write \(F=f_d+\eta\), \(\eta\ge0\) by these moments. Then \(\sum_i q_i(F-q_i)=(L_d/d)\eta\). Round to \(a_i=1\) when \(q_i\ge F/2\), zero otherwise, as in (10). Using \(|q_i-Fa_i|\le2q_i(F-q_i)/F\), \(F\ge f_d\) and at most \(L_d\) active outcomes, obtain
\[
             E:=\sum_i|q_i-f_da_i|
                    \le [2L_d/(dF)+L_d]\eta
                    \le L_d(2+1/d)\eta.                       \tag{22}
\]
Suppose, for contradiction, that
\[
                 \eta< {(p-1)f_d^2\over6L_d(2+1/d)}
                            =\delta_{p,2}.
\]
Then \(E<(p-1)f_d^2/6<f_d/2\), where the last strict inequality follows from \((p-1)f_d<3\) for every p≥3. The computational basis has total probability1, so (22) forces exactly \(m_d=(p^2+1)/2\) active computational vectors, since \(1=f_dm_d\) and the rounded count is integral. Denote their coordinate labels by \(S_0\subset\mathbb F_p^2\), \(|S_0|=m_d\).

Fix an arbitrary affine line \(L\subset\mathbb F_p^2\). Its span of computational vectors is a rank-p stabilizer code: an affine invertible change of computational coordinates, implemented by a Clifford, turns an affine line into a code with one qudit frozen and the other free. Its p+1 one-qudit logical MUB bases consist of \(p(p+1)\) distinct pure two-qudit stabilizer rays in this code, because the Clifford encoding is an isometry. Let P denote the code mass of Ψ. Every logical basis's probability sum is P. Since each rounded active value is \(f_d\), the p+1 active counts \(r_B\in\{0,\dots,p\}\) satisfy
\[
                         |P-f_d r_B|\le E.
\]
The differences of these integers have absolute value at most \(2E/f_d<1\), so there is one common active count \(r_L\). In particular the computational logical basis comprises the line's p computational vectors, and \(r_L=|S_0\cap L|\).

Its logical projection vector is unnormalized with squared norm P, so the one-qudit MUB second-moment identity (3), applied to the normalization if P>0, gives
\(\sum_{i\ {\rm in\ the\ logical\ MUBs}}q_i^2=2P^2\). The identity also holds when P=0, with all q zero. Since \(q_i,f_da_i\in[0,1]\) and \(P,f_dr_L\in[0,1]\) (indeed \(p f_d\le1\)), the elementary inequality \(|x^2-y^2|\le2|x-y|\) on [0,1] gives
\[
  \left|\sum_{\rm logical\ MUBs}q_i^2-(p+1)r_L f_d^2\right|\le2E,
                 \qquad |P^2-r_L^2 f_d^2|\le2E .
\]
All logical MUB rays are distinct and hence their total rounding error is at most the global E. Combining with the local purity identity yields
\[
                    r_L |p+1-2r_L| f_d^2
                           \le6E<(p-1)f_d^2 .                  \tag{23}
\]
Put \(m=(p+1)/2\). For integer \(1\le r\le m-1\), the concave quadratic \(r(p+1-2r)\) is bounded below by its common endpoint value p−1. For integer \(m+1\le r\le p\), the increasing quadratic \(r(2r-p-1)\) is at least its value \(2(m+1)=p+3\) at m+1. Thus (23) forces \(r_L\in\{0,m\}\).

Partition the computational plane into p parallel affine lines in any direction. Every line has a number of support points divisible by m, so \(|S_0|\) is divisible by m. But \(m_d=(p^2+1)/2=(p-1)m+1\) is congruent to 1 modulo m, and \(m\ge2\). This is a contradiction. Hence \(\eta\ge\delta_{p,2}\). Simplifying the formula gives exactly (21).

Finally (20) with k=2 yields
\[
 f_{p,n}\ge {p^2+1\over p^n+1}
               \left({2\over p^2+1}+\delta_{p,2}\right)
           ={\,2+(p^2+1)\delta_{p,2}\,\over p^n+1}.
\]
This is precisely (16), with \((p^2+1)\delta_{p,2}=\kappa_p\). For p=3, \(\delta_{3,2}=1/57000\) and \(\kappa_3=1/5700\). Thus the elementary Boolean incidence argument supplies a dimension-uniform *polynomial* relative gap at any fixed odd prime and every tensor length n≥2, without needing the single-qudit cyclotomic bound. This completes the all-tensor-dimensional theorem.

## 6. Sources and audit status

* [QXFL26] W. Qi, B. Xu, S. Feng, L. Li, *Agnostic learning of qudit stabilizer states*, arXiv:2607.15559v1, actual https://arxiv.org/html/2607.15559v1, §III-A Theorem 8 gives exactly \(F\ge2/(p+1)\) and equations (47)–(50) its complete stabilizer MUB second-moment mechanism. Our new claim is strict nonattainment and explicit effective gap all p≥5, not the classical nonstrict bound.
* [Li26] D. Li, *Sharp Total-Support Uncertainty for the Standard Complete Set of Mutually Unbiased Bases*, arXiv:2609.16030v2 (3 October 2026), actual https://arxiv.org/html/2609.16030v2 Theorem 1.1 proves \(\min_\psi\sum_B|\mathrm{supp}_B\psi|=p^2-p+2\) for every p≥5, with complete extremizer classification. Since equality in (4) would give support sum \((p+1)^2/2<p^2-p+2\), the qualitative single-prime fidelity nonattainment is already a direct consequence. We claim neither the first single-prime nonattainment nor the stronger total-support theorem. Our distinct contribution is the explicit quantitative fidelity gap, the elementary independent flat-probability obstruction proof, and the polynomial-scale two-qudit incidence proof and propagation to every odd-prime tensor dimension.
* [FW22] V. Fiorentino, S. Weigert, *Uncertainty relations for the support of quantum states*, J. Phys. A 55 (2022) 495305, actual https://arxiv.org/html/2209.09817 Theorem 3 pairwise standard-MUB support inequality and Theorem 7 nine qutrit total-support minimizers precisely the Strange orbit. Theorem 8 strict support bound p=5,7. The qualitative qutrit equality characterization via (4) is subsumed and explicitly credited.
* [Wash] L. C. Washington, *Introduction to Cyclotomic Fields*, 2nd ed., Springer GTM83, Chapter 1 (prime cyclotomic integers, unique ramified prime, roots of unity); Kronecker's theorem on algebraic integers with conjugates of modulus at most one is classical.
* [GNW21] D. Gross, S. Nezami, M. Walter, *Schur–Weyl duality for the Clifford group with applications*, Commun. Math. Phys. 385 (2021), actual https://doi.org/10.1007/s00220-021-04118-7, §2.4 equation (2.14) standard rank-stabilizer code projector formalism. The Weyl/Clifford covariance and transitivity and the usual unitary second-design moment calculations are classical; our elementary derivation (18)–(19) is included to justify the particular code-projection propagation (20), not as a first design theorem.
* [E26] L. Eriksson, *Exact Stabilizer Extent and Fidelity Geometry: Multi-Phase Weight-1 Diagrams, Affine-Fiber Multiplicativity, Dicke-State Quadratic-Phase Separation, and the Complete Qudit Strange–Norrell Dichotomy*, AIRR ARR-2026-1QCYDHC8HD83JB5A v1 (Dec6), actual https://airr.science/papers/ARR-2026-1QCYDHC8HD83JB5A/ARR-2026-1QCYDHC8HD83JB5A-v1.pdf Theorem5.1 exact qutrit Strange tensor fidelity and extent. The state itself and its one-copy overlap 1/2 are not claimed new.
* Prior specialist direct current check actual AIRR ARR-2026-20NQ77ZH5P8PCTQQ Theorem5.2 is a stabilizer Rényi fourth-purity versus fidelity bound, not min-F attainment. Direct actual QXFL Theorem8 credited. Exact E26 PDF full text inspected by prior lane: Theorem 5.1 concerns the prescribed Strange state tensor powers; no complete qutrit equality characterization in that source, and Theorem 6.1 concerns selected two-coordinate examples. Current 18:52 UTC WRS 14,045/AIRR 5,415 native dual scoped GREEN for single-prime strict nonattainment; final 18:57 UTC WRS 14,045/AIRR 5,415 two independently normalized native top-ten claim rankings scoped GREEN for all odd-prime affine-line tensor extension. Closest AIRR ARR-2026-0EPZG2197D827BB3 Kloosterman Wigner negativity/mana and affine blocking sets, ARR-2026-2B2QJ72AK18NBVZC Theorems 4.2–4.4 Hermite–Zauner mana ceiling (not stabilizer fidelity), and above fidelity versus Rényi bound checked distinct. Direct current all-tensor search returned QXFL26 and Gross–Nezami–Walter higher-moment testing; aiXiv2612.03144 concerns strict SIC ceiling for Pauli Rényi-2, a different quantity. Root actual own immutable main 3ef619b053378eab59e46403143b784be31b18b5 full recursive tree semantic aliases GREEN: only unrelated Dickson polynomial constructions.
* Independent prior and discovery cold HARD core 14,629-byte single-prime manuscript, reconstructing MUB tomography, Galois purity, cyclotomic unit and Kronecker root obstruction, rounded matrix field norm gap and qutrit Clifford equality. Independent prior cold HARD §5 rank-code moment/propagation and initial qutrit tensor delta, then generalized final §5.2 at 24,592-byte mathematical manuscript (integer line count, exact stabilizer count, rounding and polynomial constants). Root independently cold HARD entire final 24,592-byte mathematical manuscript, including all Galois arithmetic and field-norm separation, qutrit equality, exact rank-code moments and every-odd-prime Boolean line contradiction and effective constants. Independent discovery cold HARD final generalized §5.2, reproducing code moments, fidelity propagation, two-qudit stabilizer count, rounded local logical MUB identity and parallel incidence, exact δ/κ and p=3 specialization. Post-freeze further direct support-uncertainty source check at 19:02 found actual [Li26] Thm1.1 and [FW22] Thm7 and narrowed novelty scope accordingly; these antecedents subsume qualitative single-qudit strictness and qutrit equality, but not the explicit effective fidelity gaps or all-tensor polynomial theorem. All mathematical, current exact narrowed scope and own gates complete. Final frozen with amended attribution.
