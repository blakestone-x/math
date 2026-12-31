# Global low- and middle-purity qubit–qutrit MEMS, with complete equality and the midpoint non-X orbit

31 December 2026. Exact mathematical freeze; restricted result, no proof of the high-purity two-negative branch.

## 1. Statement and primary source

For a density matrix ρ on C²⊗C³, let P=Tr ρ²∈[1/6,1] and let ordinary negativity be

    ν(ρ)=(||ρ^Γ||_1−1)/2=Tr(−ρ^Γ)_+,

where Γ is partial transpose on the qubit (one could use the other factor without changing the spectrum), and the positive part of a Hermitian operator is defined spectrally. Mendonça, Marchiolli and Hedemann, *Maximally entangled mixed states for qubit-qutrit systems*, Phys. Rev. A 95 (2017), 022324, DOI 10.1103/PhysRevA.95.022324, arXiv:1612.01214, Section VI, Eqs. (48)–(50), conjecture that a certain family of threefold-degenerate X states globally maximizes negativity at every fixed purity. Their Theorem 3 proves optimality under X-form and smallest-three-eigenvalues equality restrictions; its Eq. (36) and (39) give the candidate. Their convention N=||ρ^Γ||_1−1=2ν is twice ordinary negativity, stated explicitly in footnote 1. We use ν throughout.

**Theorem.** Without any X-form, rank, or eigenvalue-degeneracy restriction, the maximum of ν at fixed purity 1/6≤P≤1/2 is

    V(P) = 0,                                            1/6≤P≤1/5,
         = (sqrt[5(6P−1)]−1)/6,                          1/5<P≤3/8,
         = (1+sqrt[6P−2])/6,                             3/8≤P≤1/2.       (1)

All states attain the zero maximum for P≤1/5. At P>1/5 all equality cases are classified as follows, up to local unitary transformations, always in the actual full 2×3 state space:

(a) If 1/5<P<3/8, put h=sqrt[(6P−1)/5]. The maximizers are exactly

    ρ=(1+h)I_6/6−h Q^Γ,                                 (2)

where Q=|ψ><ψ| is a pure-state projector and the smaller Schmidt probability t of ψ lies in [(5h−1)/(6h),1/2]. For each t this is a single local unitary orbit. This includes the source's maximally entangled Schmidt choice t=1/2, but the full equality family is larger.

(b) If 3/8≤P<1/2, put c≥0 uniquely determined by

    P=((1/2+c)^2+2c²)/(1/2+3c)^2.                       (3)

It lies in (1/6,1/2] in this range. The maximizer is a single local unitary orbit

    ρ=(c I_6−Q^Γ)_+/(1/2+3c),                          (4)

with Q a maximally entangled qubit–qutrit pure-state projector (two Schmidt probabilities 1/2). Its nonzero spectrum is ((1+sqrt[6P−2])/3, (2−sqrt[6P−2])/6, (2−sqrt[6P−2])/6). At P=3/8 it coincides with (2) with h=1/2,t=1/2.

(c) At P=1/2, precisely two inequivalent local unitary orbits attain the maximum ν=1/3. The first is (4) with c=1/6, of spectrum (2/3,1/6,1/6,0,0,0). The second has rank two and spectrum (1/2,1/2,0,0,0,0); it is the normalized projection onto the range of the isometry

    V_0:C²→C²⊗C³,    V_0 x = (1/sqrt3) Σ_(j=1)^3 σ_j x⊗|j>,          (5)

where σ_j are the three Pauli matrices. This state's partial transpose has two negative eigenvalues (both −1/6), unlike the first orbit; hence it is not locally equivalent to an X state. This is the spin-flip/universal-NOT-channel subspace. The channel itself and its Stinespring dilation are classical; the use here is an exact global equality classification.

(d) Moreover for **all** P∈(1/2,1], (1)'s last formula, extended to P=1, is exactly the maximum over all states whose partial transpose has at most one negative eigenvalue, with the same single equality orbit (4), c∈[0,1/6). The remaining case for the full source conjecture is therefore P>1/2 with two negative eigenvalues. We do not settle it in this manuscript.

The value assertion agrees with the source candidate on the entire certified range. The additional equality classification concerns arbitrary density matrices, not just the constrained X family. For P=1/6 the unique density is I/6; for P=1/5 all density matrices of that purity have zero negativity by the argument below.

## 2. The negative witness and Hilbert–Schmidt bound

The partial transpose is trace-preserving, self-adjoint and an isometry for the Hilbert–Schmidt inner product on Hermitian matrices. Therefore P is also Tr[(ρ^Γ)²], and if Q is the orthogonal projector onto the strictly negative eigenspace of ρ^Γ,

    ν(ρ) = −Tr(ρ^Γ Q) = −Tr(ρ Q^Γ).                     (6)

In 2×3 the rank k of this witness is at most two (Rana's general bound (m−1)(n−1) on the number of negative eigenvalues of a partial transpose, Phys. Rev. A 87, 054301 (2013), arXiv:1304.6775). For completeness, one can also prove the needed case directly: any complex linear subspace of C²⊗C³ of dimension≥3 contains a product vector. Identify vectors with 2×3 matrices having two rows u,v. In a three-dimensional subspace S, if first-row projection has nontrivial kernel, a nonzero vector with u=0 is product. Otherwise this projection is an isomorphism S→C³, and v=T u for a linear endomorphism T of C³. An eigenvector u gives v∝u, again product. Since ρ^Γ has nonnegative expectation on every product vector (partial transpose conjugates the qubit vector), its strictly negative eigenspace contains no product vector, so k≤2. If k=0, ν=0.

For k=1,2 subtract identity components in (6). Since Tr Q=k and Q²=Q,

    ||ρ−I/6||_2²=P−1/6,
    ||Q^Γ−(k/6)I||_2²=k−k²/6.

Consequently,

    ν(ρ) ≤ B_k(P):=sqrt[(P−1/6)(k−k²/6)]−k/6.         (7)

If ν>0, equality in (7) holds precisely when

    ρ=I/6−h_k(Q^Γ−(k/6)I),
    h_k=sqrt[(P−1/6)/(k−k²/6)].                        (8)

This is ordinary Hilbert–Schmidt Cauchy–Schwarz including its sign, and conversely (8) attains (7) if ρ is PSD and Q is its negative witness. In fact if (8) is PSD and h_k>0, its partial transpose has one constant eigenvalue on Q and one on Q^⊥. Thus when B_k(P)>0 it has exactly k negatives on Q, as needed.

For P≤1/5, B_1≤0 and B_2<0, so all states of the specified purity have ν=0 (k>0 would contradict (7)). For 1/5<P≤3/8, B_1(P)>0 and B_1(P)>B_2(P): their difference is

    1/6−(sqrt(4/3)−sqrt(5/6))sqrt(P−1/6),

positive on this interval. For example its minimum is at P=3/8, where B_1=1/4, while B_2= sqrt(10)/6−1/3 <1/4 (equivalently sqrt(10)<7/2; direct substitution gives sqrt(5/18)−1/3, which is sqrt(10)/6−1/3). Thus the rank-one bound determines the global maximum on this range, and equality requires k=1 and (8).

For k=1, h_1=h in (2). A pure-state projector Q of a qubit–qutrit vector with smaller Schmidt probability t∈[0,1/2] has partial-transpose spectrum

    {−r, 0, 0, t, r, 1−t},  r=sqrt[t(1−t)].

The largest eigenvalue is 1−t. Thus (2) is PSD iff (1+h)/6−h(1−t)≥0, exactly t≥(5h−1)/(6h). This range is nonempty for h≤1/2, i.e. P≤3/8. For h>1/5 (equivalently P>1/5), its partial transpose has a unique negative eigenvalue (1−5h)/6 on Q and five positive eigenvalues (1+h)/6. Its exact purity is P, computed by (8). This proves the first two branches of (1) and all equality cases (a), including limiting t=1/2 at P=3/8. Local unitaries of ρ act on Q by conjugated local unitary on the transposed factor, so Schmidt probability fully parametrizes the local orbits in (2). Distinct t give distinct Q Schmidt data as Q is canonically the negative eigenspace of ρ^Γ.

## 3. The all-purity rank-one witness bound, including equality

We strengthen the rank-one case of (7) once P≥3/8. Let Q=|ψ><ψ|, with Schmidt probabilities t,1−t as above. For any c≥0 and density matrix ρ, positivity and trace give

    −Tr(ρ Q^Γ) = Tr[ρ(c I−Q^Γ)]−c
                ≤ Tr[ρ(c I−Q^Γ)_+]−c
                ≤ sqrt(P) ||(c I−Q^Γ)_+||_2−c.          (9)

For 0≤c≤1/2, the norm on the right is at most that for t=1/2:

    ||(c I−Q^Γ)_+||_2² ≤ (c+1/2)^2+2c²,                (10)

with equality only at t=1/2. Here is an elementary proof, including the possible extra positive-part eigenvalues for unbalanced Schmidt vectors. Since 1−t≥1/2, its corresponding term vanishes. Removing the common 2c² from both sides, the left becomes

    (c+r)^2+(c−t)_+²+(c−r)_+².

Let h_0=1/2−t, so 1/4−r²=h_0² and 0≤t≤r≤1/2. For c≤r, (c−r)_+=0 and (c−t)_+≤r−t≤h_0. The difference of the right and left sides is

    h_0²+c(1−2r)−(c−t)_+² ≥0.

If t<1/2, then r<1/2 and r−t<h_0, so the inequality is strict. For c≥r, the difference is

    h_0²+c(1−2r)−(c−t)^2−(c−r)^2.

It is concave in c, and it suffices to check the endpoints c=r and c=1/2. The first is already done, and the second is (1/2−r)−(1/2−r)^2≥0, strictly positive for t<1/2. This proves (10) and its equality statement for all c, including c=0 and c=1/2.

Choose c by (3) for any P∈[3/8,1]. Existence and uniqueness on [0,1/2] follow from P=(1−2s)^2+2s² where s=c/(1/2+3c) increases strictly from 0 to 1/4; the function of s decreases strictly there. More explicitly, the normalized positive-part eigenvalues at t=1/2 are

    L=(1/2+c)/(1/2+3c),  M=c/(1/2+3c), M,

with L+2M=1. Solving L²+2M²=P on this branch gives L=(1+sqrt(6P−2))/3. When Q is maximally entangled and ρ=(cI−Q^Γ)_+/(1/2+3c), its support is the negative eigenvector of Q^Γ (a maximally entangled pure vector) and the two-dimensional unused qutrit tensor subspace. It is a convex combination of a maximally entangled state with orthogonal unused product-space noise; its partial transpose has exactly one negative eigenvalue −L/2. Thus ν=L/2. Directly, it attains both inequalities (9), and equality in (10). The upper bound from (9)–(10) equals this value:

    −Tr(ρ Q^Γ)≤sqrt(P) sqrt[(1/2+c)^2+2c²]−c
              =(1+sqrt(6P−2))/6.                       (11)

Equality requires t=1/2 by (10) and ρ a positive scalar multiple of (cI−Q^Γ)_+ by equality in Cauchy–Schwarz. Trace normalizes it to (4), including P=1 (pure) and P=3/8. Conversely the above explicit state attains equality. All maximally entangled Q give the same local unitary orbit. This proves the assertion for the rank-one-negative-witness sector at every purity, without any assumptions on the form of ρ.

For 3/8≤P≤1/2, the rank-two bound (7) is

    B_2(P)=(sqrt(12P−2)−1)/3 ≤ (1+sqrt(6P−2))/6.

To verify it, set g=sqrt(6P−2)∈[1/2,1]. After multiplying by six, the inequality is 2 sqrt(2g²+2)≤3+g; squaring positive quantities gives (1−g)(1+7g)≥0. This is strict unless g=1. Consequently the unrestricted global maximum equals the rank-one bound throughout this range, and below P=1/2 every maximizer must come from (4). Above P=1/2 this comparison fails; we do not extend the unrestricted conclusion by it.

## 4. Complete equality at P=1/2: the rank-two witness orbit

At the midpoint P=1/2, (11) and B_2(P) are both 1/3. For k=1 the orbit is characterized above (c=1/6). For k=2 a maximizer must saturate (7), so (8) gives

    ρ=I/3−Q^Γ/2,   rank(Q)=2,                          (12)

and positivity is exactly Q^Γ≤(2/3)I. Conversely whenever such a rank-two orthogonal projector Q satisfies that operator bound, (12) is a density matrix of purity 1/2 whose partial transpose has eigenvalues −1/6 on Q and +1/3 on Q^⊥, so ν=1/3. It remains to classify Q satisfying the operator bound.

### 4.1. A qubit-channel rigidity lemma

Let V:C²→C²⊗C³ be any isometry with ran V=ran Q. Define the qubit channel E(X)=Tr_(C³)(V X V†) (completely positive trace preserving). The Choi state of E,

    J=(E⊗id)(|Φ><Φ|),  Φ=(|00>+|11>)/sqrt2,

is positive semidefinite of trace one and rank at most three: set K_j=(I⊗<j|)V for an orthonormal basis of C³, so E(X)=Σ_j K_j X K_j†, and J is a sum of at most three rank-one projectors onto the corresponding generally unnormalized Choi vectors. Thus J has a nonzero kernel vector.

For any product unit vector a⊗b, the relation between partial transpose and product expectation gives

    <a⊗b,Q(a⊗b)> = <conj(a)⊗b,Q^Γ(conj(a)⊗b)>≤2/3.

Every unit ψ∈ran Q therefore has its squared product overlap bounded by 2/3 because |<a⊗b,ψ>|²≤<a⊗b,Q(a⊗b)>. The supremum of squared product overlap is precisely the largest Schmidt probability, by elementary Schmidt decomposition. Hence every pure output E(|x><x|) has largest eigenvalue at most 2/3. Equivalently its Bloch vector has length at most 1/3.

Write the qubit-channel Bloch affine map as r↦t_0+M r, with t_0∈R³ and M real 3×3. This is the Pauli basis expression for trace-preserving Hermiticity-preserving E. For each r∈S²,

    |t_0+Mr|≤1/3, |t_0−Mr|≤1/3,

and averaging the squares and maximizing over r yields

    |t_0|²+||M||op²≤1/9.                               (13)

The normalized Choi state is

    J=[I⊗I+t_0·σ⊗I+Σ_(i,j) M_ij σ_i⊗σ_j^T]/4.        (14)

This follows by applying E to the standard Pauli expansion of ΦΦ†. Choose a unit φ∈ker J and let its Schmidt probabilities be u,1−u, with s=2sqrt[u(1−u)]∈[0,1]. Its first-system Bloch vector ℓ has norm sqrt(1−s²). Its real correlation matrix C_ij=<φ,σ_i⊗σ_j^T φ> has singular values 1,s,s. Indeed this is immediate for the Schmidt form sqrt(u)|00>+sqrt(1−u)|11> (diag(s,s,1) with the transpose convention), and arbitrary local unitaries act by orthogonal rotations on Pauli coordinates, preserving singular values. At s=1 the correlation matrix is special orthogonal.

Take the expectation of (14) in φ, which is zero. By the triangle inequality, the matrix trace duality between operator and nuclear norms (or the elementary singular-value decomposition), and then Cauchy–Schwarz using (13),

    1≤sqrt(1−s²)|t_0|+(1+2s)||M||op
     ≤sqrt[(1−s²)+(1+2s)^2]/3
     =sqrt(2+4s+3s²)/3
     ≤1.                                              (15)

Therefore every inequality is equality. The last is strict unless s=1, so φ is maximally entangled; then (15) forces ||M||op=1/3, and (13) forces t_0=0. The zero expectation becomes Σ M_ij C_ij=−1. Since C is orthogonal, tr(C^T M)=−1. Each diagonal entry of C^T M is ≥−1/3 because its operator norm is 1/3; their sum reaches that bound, so all three diagonal entries are −1/3 and the off-diagonal entries are zero (each column's Euclidean norm at most 1/3). Thus M=−C/3. Apply local unitaries on the Choi state to send φ to Φ: correlation matrix becomes I, while the affine term remains zero; these local unitaries correspond to pre- and post-unitary changes of the qubit channel. Equations (14)–(15) show that the transformed channel is uniquely

    E_0:  r ↦ −r/3.

Its Choi state is (I−|Φ><Φ|)/3 of rank three, from the displayed Pauli expansion. This is the universal-NOT qubit channel, with Kraus operators σ_j/sqrt3 (j=1,2,3); the Bloch formula follows from σ_j σ_i σ_j = σ_i for j=i and =−σ_i otherwise.

Thus every rank-two projector satisfying the midpoint condition has a defining isometry V whose qubit channel is E_0 up to input and output unitary equivalence.

### 4.2. Stinespring uniqueness and explicit orbit

For E_0, the explicit isometry V_0 is (5). By uniqueness of minimal Stinespring representations, any isometry into C²⊗C³ representing E_0 differs from V_0 by a unitary on the environment C³: because the Choi rank of E_0 is three, both environments have minimum dimension three. This uniqueness also follows directly: write the matrices of the three vectorized Kraus operators as columns of two 4×3 matrices A,B. They have full column rank and AA†=BB†=the same Choi matrix (up to common normalization); SVD or a left inverse gives B=A U for a unitary U∈U(3). Input unitary changes of the channel multiply the defining isometry on the right and hence leave its range projection unchanged. Output unitary changes multiply it on the qubit factor. Therefore Q is a local unitary conjugate of Q_0=V_0V_0†.

Conversely Q_0 satisfies the condition. Its qutrit marginal is Tr_(qubit) Q_0=(2/3)I_3 since Tr(σ_i σ_j†)=2δ_ij. The elementary qubit reduction identity

    (σ_y⊗I) X^Γ (σ_y⊗I)† = I_2⊗Tr_(qubit) X−X        (16)

holds for all 2×3 matrices X, by checking the 2×2 matrix units of the qubit (σ_y Y^T σ_y†=Tr(Y)I_2−Y for every 2×2 Y). Consequently Q_0^Γ is unitarily similar by a local qubit unitary to (2/3)I_6−Q_0, whose eigenvalues are −1/3 on Q_0 and +2/3 on its four-dimensional complement. In particular Q_0^Γ≤(2/3)I. Substituting into (12) and using the same conjugation gives a state locally equivalent to Q_0/2. It has rank two, its partial transpose's negative eigenvalues are two copies of −1/6, and it attains the global maximum 1/3. Since an X-form qubit–qutrit state has at most one negative partial-transpose eigenvalue (source Appendix A explicitly proves this fact), this orbit is not locally X-form. This does not contradict the source conjecture about existence of an X-form maximizer, since the other orbit indeed attains the same value.

All rank-two equality states are now classified, and their rank distinguishes them from the unique rank-three orbit of (4) at P=1/2. This completes the proof of all statements in Section 1.

## 5. Precise remaining obstacle for P>1/2

For the full source conjecture on P>1/2, we have isolated rank-two negative witnesses only. In fact the following concrete spectral inequality would suffice, by applying the dual step (9) with any rank-two orthogonal projector Q and choosing c from (3):

    Tr[(c I_6−Q^Γ)_+²] ≤ (c+1/2)^2+2c²,   0≤c≤1/6.    (17)

This inequality remains unproved in this note. It holds at c=1/6 by the global Hilbert–Schmidt bound applied at P=1/2 if its maximizing positive-part normalization has purity exactly 1/2; that observation alone does not prove (17) for arbitrary Q, so we make no independent claim of (17) even at that endpoint. The conditional implication of (17) for all remaining purities is direct from (9) and (11).

In independent exploratory diagnostics (not proof), sampling 100,000 random complex rank-two projectors and optimizing over density eigenvalues using the support-function formula never exceeded the candidate (1) at the tested P≥1/2. Real rank-two projector optimizations in the two-column CS decomposition likewise produced only the expected endpoint saturations of the sufficient bound (17). A relaxation allowing independent orientation of the diagonal blocks of Q^Γ can violate (17), so the true linkage between block orientations matters; no proof may discard it. No exact numerical certificate of (17) is claimed. Full high-purity global optimality remains open in this work.

## 6. Sources and novelty scope

1. P. E. M. F. Mendonça, M. A. Marchiolli and S. R. Hedemann, *Maximally entangled mixed states for qubit-qutrit systems*, Phys. Rev. A 95 (2017), 022324, DOI 10.1103/PhysRevA.95.022324; https://arxiv.org/pdf/1612.01214 . Actual Eq. (5) and footnote 1 define their doubled negativity; Theorem 3 Eqs. (36)–(39) is the constrained X result. Actual Sec. VI Eqs. (48)–(50) unrestricted purity optimization and numerical ACS, Sec. VII conjectural overall optimality. Appendix A proves X-form one-negative fact. We credit the precise candidate formula and its explicit attaining state. No new X-only construction or first identification of the candidate curve.
2. S. Rana, *Negative eigenvalues of partial transposition of arbitrary bipartite states*, Phys. Rev. A 87, 054301 (2013), arXiv:1304.6775, https://arxiv.org/abs/1304.6775 . The general negative-index bound is classical and credited; the needed elementary 2×3 case is also proved in Section 2.
3. Universal-NOT channel E_0 and Stinespring uniqueness are standard, not new. For the optimal universal-NOT channel context see V. Bužek, M. Hillery and R. F. Werner, *Optimal manipulations with qubits: Universal-NOT gate*, Phys. Rev. A 60 (1999), R2626, DOI 10.1103/PhysRevA.60.R2626. We use the exact affine Bloch map and explicit Pauli Kraus form, proved here, not an external optimality assumption. The rigidity argument is standalone.

Current and historical prior screening through 31 December 2026: own repository exact arXiv1612.01214 search zero; raw 14,045 WRS and 5,021 AIRR entries searched source ID/DOI and exact author/subject combinations, zero. Historical and rolling-current primary searches by title, authors, fixed-purity 2×3 MEMS, rank-two partial-transpose witness and purity, plus AI research domains, located the original and related distinct research, including *Bounding the entanglement of a state from its spectrum* Quantum 2026 10.22331/q-2026-11-06-2260 (its Section 4 Theorem 3 sufficient spectrum bounds, not exact fixed-purity curve and midpoint classification), and the source's earlier X/TGX constrained states. No exact unrestricted range plus equality proof located; independent source/current priority check requested. The safe mathematical claims are (1) with range P≤1/2, all maximizer classification over that range, and the all-purity one-negative sector. The full unrestricted high-purity conjecture is not claimed.
