# No first measurement ray, but two messages suffice: explicit triples of maximally entangled states and rank-two graph filters

Research manuscript, January 2, 2027.

## Abstract

Nathanson asked in 2013 whether all triples of orthogonal maximally entangled states in equal local dimensions at least four are distinguishable by local operations and classical communication (LOCC). Lim's 2026 two-message theorem for sufficiently large dimensions and the subsequent bounds on the worst-case dimension do not settle the small dimensions. He proved in December 2026 that a triple defeating perfect one-way discrimination exists in every local dimension at least four. That result does not assert impossibility of even a single orthogonality-preserving first rank-one outcome, and its proofs in odd dimensions permit such rays on a commuting sector. We construct triples with **no nonzero admissible first ray in either direction** for every d≥5 not divisible by three; nevertheless, each constructed triple is exactly distinguished by two classical messages, without extra entanglement. Dimensions five and seven are included. We give an explicit uniform positive lower bound on the equal-prior conditional error following *each* possible rank-one first outcome, and hence on the worst-case one-way discrimination problem for these triples. Two general sufficient protocols underpin the constructions: a rank-two graph-filter scheme using traceless 2×2 relative Gram blocks and an exact pairwise decomposition based on the real singular value decomposition of Pauli coefficients, and a rank-three protocol controlled by a zero of a weighted sum of the adjoint rotations of the three qubit unitaries. Neither is an assertion that all triples in these dimensions admit two-message protocols. The earlier existence of one-way-indistinguishable triples is fully credited.

## 1. Statement and conventions

For U∈U(d), write |U⟩=(I⊗U)|Φ_d⟩ with |Φ_d⟩=d^{-1/2}∑_j |j,j⟩. With U_0=I, U_1=U, U_2=V, mutual orthogonality is equivalent to

    tr U = tr V = tr(U*V)=0.                                              (1)

For a vector x on the receiving Hilbert space, define the three relative moments

    H(x)=(x* Ux, x* Vx, x* U*Vx)∈C^3.

A *first ray* is any nonzero x with H(x)=0. If Alice's first rank-one effect is proportional to |bar x⟩⟨bar x|, Bob's conditional vectors are proportional to x,Ux,Vx and hence are perfectly distinguishable precisely when H(x)=0. All three labels have the same nonzero outcome probability. Swapping the parties replaces the unitaries by their plain transposes in the same standard bases.

Theorem 1. For every integer d≥5 with d≠0 mod 3 there are explicit symmetric unitaries U,V∈U(d) satisfying (1) with the following properties.

(i) For every nonzero x, H(x)≠0. In particular, the two possible initiating parties have no nonzero orthogonality-preserving rank-one first effect. With equal priors on the three states, each unit-norm first ray gives a conditional minimum error bounded below by the same strictly positive constant ε_d (even after postselection on that outcome). The precise dimension-dependent constant is given in Theorem 2.

(ii) There is an exact two-message LOCC protocol Alice→Bob→Alice identifying the label on Alice's side, using one copy and no shared extra entanglement. One classical message in either direction is insufficient; thus exactly two sequential messages between the parties are necessary and sufficient for these triples (an output announcement to a third party is not counted as a protocol message). Swapping parties gives the other direction.

(iii) The first-ray property is stable under sufficiently small perturbations of U,V, within the manifold of orthogonal maximally entangled triples; we do not assert stability of the exact two-message protocol off the constructed/block-diagonal families.

This does not settle Nathanson's full problem in d=5,7 or any dimension where the universal upper bound remains open. The d=4 case of no nonzero ray already follows from Nathanson's two-Pauli-block obstruction as made explicit by He [3, §2.3]; it is not new here. He [3, Theorem 1] proves existence of a triple defeating one-way protocols in every d≥4, including d divisible by three. We make no claim of the stronger no-ray condition in the remaining class d≡0 mod3.

## 2. Three scalar profiles, a trace-cancelling quaternionic block, and a pointwise certificate

Let d=n+2. On a two-dimensional standard coordinate subspace write

    U_b=c_1 I+i p·σ,       V_b=c_2 I+i q·σ,                              (2)

where σ=(X,Y,Z) are the usual Pauli matrices, p,q∈R³, c_1²+|p|²=c_2²+|q|²=1 and p,q are linearly independent. Then U_b,V_b are SU(2) unitaries, and

    U_b* V_b=c_3 I+i k·σ,
    c_3=c_1c_2+p·q,      k=c_1 q−c_2 p+p×q.                             (3)

The sign of the cross product follows directly from (p·σ)(q·σ)=(p·q)I+i(p×q)·σ. The determinant of the three-row real matrix with rows p,q,k is |p×q|²>0. If p and q belong to the XZ-plane then U_b,V_b are symmetric.

On the remaining n dimensions take exactly three scalar profile groups of positive integer sizes m_1,m_2,m_3, sum n. For group j let u_j,v_j be unit phases and

    g_j=(u_j,v_j,bar u_j v_j)∈C³.
    R=∑_j m_j g_j.

Assume:

(a) R is real coordinatewise; choose c_i=−R_i/2;
(b) |c_1|,|c_2|<1 and
    (c_3−c_1c_2)² < (1−c_1²)(1−c_2²);
(c) the real 3×3 matrix A with columns Re g_j is invertible.

Then (2) can be realized symmetrically: put s_i=√(1−c_i²), choose

    p=s_1 e_X,
    q=s_2 [η e_X+√(1−η²)e_Z],
    η=(c_3−c_1c_2)/(s_1s_2).                                            (4)

This makes |η|<1 and realizes (3). Set

    U=U_b ⊕ diag(u_1 I_{m_1},u_2 I_{m_2},u_3 I_{m_3}),
    V=V_b ⊕ diag(v_1 I_{m_1},v_2 I_{m_2},v_3 I_{m_3}).                  (5)

The block traces are 2(c_1,c_2,c_3)=−R, proving (1). Both full unitaries are symmetric.

For x=(z,x_1,x_2,x_3) in the corresponding orthogonal decomposition, put a=||z||², b_j=||x_j||² and y_i=z*σ_i z. The Pauli identity gives |y|=a (including z=0). Let M be the invertible real matrix with rows p,q,k. Define the real numbers w_j=b_j−m_j a/2. The three complex moments are exactly

    H(x)=∑_j w_j g_j+iM y.                                               (6)

This identity uses the trace cancellation and is valid for arbitrary x without normalization. Taking real parts in (6) if H(x)=0 gives Aw=0, hence w=0. Taking imaginary parts then gives My=0, so y=0, a=0 and all b_j=0. Therefore x=0. This is a pointwise obstruction, stronger than the inability to form a complete rank-one POVM. He [3] uses the related real-projection separation to force only the two-dimensional component to vanish; our additional three profiles are linearly independent under this projection, so the scalar-mass equations force the entire ray to vanish. His four-profile family [3, §3] and his different four-profile dimension-seven construction [3, §4] allow nonzero rays supported on the scalar sector, since they have a positive profile dependence.

Theorem 2 (explicit positive gap). For (2)–(5) under (a)–(c), form the real 6×6 matrix

    L = [ A  0 ; B  M ],      B=[Im g_1 Im g_2 Im g_3].                  (7)

Let λ=σ_min(L)>0. Then for every unit vector x,

    ∑_{i<j}|x*U_i*U_jx|² ≥ λ²/(3+d²/4).                                 (8)

The order i<j is (0,1),(0,2),(1,2), as in H. Indeed, |y|=a, and ∑ w_j=1−(1+n/2)a=1−da/2. Therefore

    |w|²+|y|² ≥ (1−da/2)²/3 + a² ≥ 1/(3+d²/4).

The last inequality is completion of the square in a; no assumption about feasibility of intermediate values of a is needed. Equation (6) is precisely L(w,y), yielding (8).

For any unit x the three conditional pure states have their original equal priors; for any pair (i,j), the total three-state average error is at least (2/3) times the optimal binary average error on that pair. Indeed, promote an arbitrary three-way decision to a two-way one by reassigning the third decision to either of the pair labels; this cannot increase the pair error. The binary Helstrom formula therefore gives lower bound (1/3)(1−√(1−|x*U_i*U_jx|²)) ≥ |x*U_i*U_jx|²/6. Maximizing over the three pairs and using (8),

    ε_d = λ²/[18(3+d²/4)]                                                (9)

is a strictly positive conditional error lower bound. Since U,V are symmetric, exchanging parties leaves the same Gram problem. Any arbitrary first POVM can be refined to rank one by spectral splitting of positive effects; allowing the recipient to learn the refinement cannot worsen the success probability. Each refined outcome has identical probability across labels, so averaging (9) yields the same lower bound on the one-way equal-prior error. This argument extends to arbitrary outcome measures by taking the trace measure of the POVM and the finite-dimensional positive matrix density almost everywhere, splitting each density spectrally (or taking the pointwise upper bound on success of its pure components). The proof therefore does not assume projective, finite-outcome, or rank-one first measurements when excluding perfect one-way LOCC.

The unit sphere is compact, and the relative moments depend continuously on the pair of unitaries in operator norm. The positive uniform margin (8) consequently persists under small changes in (U,V) satisfying (1). We make no claim that an arbitrary perturbation still admits the exact two-message protocols below.

## 3. Explicit parameter families

We use only two elementary scalar families. In each the first two groups have equal sizes, the first unitary's phases are a conjugate pair and 1, and the second has phases with the two angles swapped plus a small perturbation. The other relative product then swaps the first two entries of the second profile.

### 3.1. d=3r+1, r≥2 (n=3r−1)

Take (m_1,m_2,m_3)=(r,r,r−1), ω=e^{2πi/3}. Choose S,φ∈(0,π/2) by

    sin S=1/(10r),        sin φ=1/[10(r−1)].
    ρ=r cos S−(r−1)cos φ.

Use

    u=(ω,ω̄,1),       v=(ω̄ e^{iS},ω e^{iS}, e^{iφ}).                     (10)

Here sinφ=(r/(r−1))sin S, so the imaginary parts of R cancel. The sums are R=(−1,−ρ,−ρ). The scalar ρ is strictly greater than 1: using 1−cos t=sin² t/(1+cos t), the ratio of (r−1)(1−cosφ) to r(1−cos S) equals [r/(r−1)]·[(1+cos S)/(1+cosφ)]>1. On the other hand ρ≤1+(r−1)sin²φ≤1.01<√3. Thus c_1=1/2, c_2=c_3=ρ/2, and

    η=ρ/[4(√3/2)√(1−ρ²/4)].

The condition |η|<1 is exactly ρ²<3. To check (c), write the real profile rows as

    (−1/2, a_1,a_2),  (−1/2,a_2,a_1),  (1,cosφ,cosφ),
    a_1=cos(S−2π/3),   a_2=cos(S+2π/3).

Their difference is nonzero since a_1−a_2=2 sin S sin(2π/3)>0; their sum in the last two coordinates is a_1+a_2=−cos S. In the plane with second and third coordinates equal, the first-two-row sum and the third row are independent because cos S>cosφ. This proves invertibility of A.

For r=2 this gives a seven-dimensional exact radical example, with scalar multiplicities 2,2,1 and positive phase sines 1/20 and 1/10. Unlike He's dimension-seven four-profile construction, there is no admissible nonzero rank-one first ray here. For all r≥3 every multiplicity is at least two.

### 3.2. d=3r+2, r≥1 (n=3r)

Let (m_1,m_2,m_3)=(r,r,r). Put δ=1/(100r), t=1/2+δ, θ=2 arccos t, and choose positive S,φ with

    sin S=δ,           sinφ=2t sin S.

The phases are

    u=(e^{iθ},e^{-iθ},1),
    v=(−e^{i(S+θ/2)},−e^{i(S−θ/2)},e^{iφ}).                              (11)

The relative w=bar u v has first and second entries interchanged from v. The trace sums are real:

    R_1=r(4t²−1),
    R_2=R_3=r(cosφ−2t cos S).                                           (12)

They are small: 0<R_1=r(4δ+4δ²)≤0.0404, while R_2<0 because 2t>1 and cosφ<cos S. Moreover |R_2|≤r(2δ+sin²φ)≤0.02+0.000105<0.021. Consequently |c_1|<0.021, 0<c_2=c_3<0.011. With s_1,s_2 as in (4), one has 0<η=c_2(1−c_1)/(s_1s_2)<0.012, so conditions (a),(b) hold.

For (c), the real profile rows have first column (c,c,1) with c=cosθ=2t²−1<0. Their second and third columns swap across the first two rows and are equal to cosφ on the last. The difference of the two swapped entries equals 2sin S sin(θ/2)>0. The independence of the row sum in the equal-last-coordinate plane from the last row follows from

    c cosφ + t cos S > (c+t)cos S = (2t−1)(t+1)cos S >0.

Here cosφ<cos S and c<0. Thus the real projected profiles are independent. For r=1 this is an explicit five-dimensional pointwise obstruction; for r≥2 all the scalar multiplicities are at least two. These two families exhaust d≥5 not divisible by three.

We emphasize that all parameters are exact algebraic numbers: the sines, t and δ are rational; cosines are their indicated positive square roots except cosθ=2t²−1; e^{±iθ/2}=t±i√(1−t²), and ω=−1/2+i√3/2. No numerical root choice or positivity test is needed.

## 3.3. Exact dimension obstruction for the three-profile architecture

There is a simple intrinsic reason that the preceding construction cannot extend to multiples of three while retaining one two-dimensional block and at most three scalar profiles. In fact the following general observation does not require the size of the remaining block to be two.

Suppose U_0=I,U_1=U,U_2=V are Hilbert--Schmidt orthogonal unitaries in dimension d and have a common reducing scalar subspace of dimension m>0 on which the three phases are s_0=1,s_1,s_2. Put f=(bar s_0,bar s_1,bar s_2)^T. Their full 3×3 Hilbert--Schmidt Gram matrix is dI₃ by (1), and the contribution from the scalar subspace is m f f*. The complementary-block Gram matrix C=dI₃−m f f* is positive. As ||f||²=3, necessarily m≤d/3. If equality holds, Cf=0; the complementary-block representatives Q_i satisfy ∑_i f_i Q_i=0 because f*Cf is exactly their squared Hilbert--Schmidt norm. All f_i are nonzero and Q_0=I, hence Q_2 is a linear combination of I and Q_1 and the two commute. On the scalar subspace they already commute; therefore U,V commute globally. In a joint eigenbasis, every vector of the discrete Fourier basis has squared modulus 1/d in every eigenvector and hence all three relative moments zero by (1). That complete basis gives perfect one-way LOCC.

Now let d≥6 be divisible by three and suppose U,V share a two-dimensional reducing block with their d−2 remaining dimensions split into at most three scalar profiles. Some group has multiplicity m≥ceil((d−2)/3)=d/3. The preceding argument forces equality and global commutation. Thus in this architecture **no such triple can even require two-way communication** in multiples-of-three dimensions. For d≥5 outside these dimensions, our constructions use exactly three profiles and do require two messages, even with the stronger no-ray obstruction. This explains the exact dimensional range of this particular architecture; it says nothing about other reducing decompositions or irreducible triples in d divisible by three.

## 4. A general rank-two Gram certificate

We prove a protocol applicable to any three matrices B_i: C²→C^d, with orthogonality in the Hilbert--Schmidt inner product. Interpret them as bipartite vectors with Alice's two coordinate columns and Bob's d-dimensional rows; normalizations of the three vectors need not be specified to decide exact distinguishability.

Lemma 1. Assume the 6×6 block Gram matrix G=(B_i*B_j)_{i,j=0,1,2} has common diagonal G_ii=c I₂ with c>0, all off-diagonals T_ij=G_ij traceless, and

    ∑_{j≠i} ||T_ij||_op ≤ c   for i=0,1,2.                              (13)

Then there is a one-message Bob→Alice perfect discrimination protocol for these conditional states. Bob's measurement may be chosen rank-one, finite, with at most 18 active effects plus a projection resolving the unoccupied subspace. After Bob's outcome Alice has at most two possible nonzero mutually orthogonal vectors in her two-dimensional space.

Proof. A traceless complex 2×2 matrix T is uniquely (x+iy)·σ with x,y∈R³. Let s_1≥s_2≥0 be the two singular values of the real 2×3 matrix with rows x,y. Real singular value decomposition writes x+iy as s_1 e^{iα_1}e_1+s_2 e^{iα_2}e_2 for real orthonormal e_1,e_2 when nonzero, and unit complex phases obtained from the two orthonormal left real singular vectors. (If the rank is one, keep only the first term.) Indeed each real unit left singular vector (a,b) gives a+ib of modulus one. The Pauli identity yields

    T*T=(|x|²+|y|²)I₂−2(x×y)·σ,
    ||T||_op=√(|x|²+|y|²+2|x×y|)=s_1+s_2.                             (14)

The sign of the cross term is immaterial to the norm but follows by multiplying (x−iy)·σ and (x+iy)·σ. Each Hermitian Pauli direction P=e·σ has eigenvalues ±1. There are unit orthogonal vectors a,b with P=ab*+ba*: if w_+,w_− are its two normalized eigenvectors, set a=(w_++w_−)/√2, b=(w_+−w_−)/√2.

For the label pair i,j, take each SVD term s e^{iα}P of T_ij and the two block vectors in C²⊕C² supported on that pair,

    (√s e^{iα}a, √s b),       (√s e^{iα}b, √s a).

For each such vector its two label entries are orthogonal. Sum of their outer products has diagonal blocks s I₂ on both vertices and (i,j) block s e^{iα}P. Summing SVD terms realizes the off-diagonal T_ij exactly and consumes ||T_ij||_op I₂ at both diagonal vertices. Repeat for the three pairs. By (13) the remaining diagonal `(c−∑_{j≠i}||T_ij||_op)I₂` is nonnegative; split each remaining scalar diagonal into two rank-one vectors on that label alone. Thus at most 3×(2×2)+3×2=18 active block vectors suffice. Every block vector has pairwise orthogonal label entries.

For exact lifting, put B=[B_0 B_1 B_2]: C⁶→C^d. The resulting vectors h_l in C⁶ satisfy ∑ h_l h_l*=B*B and belong to ran B*. For each h_l choose the unique v_l∈ran B with B* v_l=h_l. Then the quadratic forms of ∑ v_l v_l* and the projector onto ran B agree on ran B, by inserting vectors Bx on both sides and using the factorization. They agree everywhere since both vanish on the orthogonal complement. Add any orthonormal rank-one basis of (ran B)^⊥ as unused outcomes. This is an exact finite Bob POVM. Alice's unnormalized post-measurement vectors are the plain conjugates of the three label components of B* v_l, and thus are mutually orthogonal. Bob sends l; Alice measures the remaining orthogonal states. No ancillary shared entanglement is used. ∎

This pair-supported Gram strategy is credited to Zhang–Cui and Qian [5,6], who use rank-four compressions to obtain universal large-dimension cutoffs. The addition here is the concrete traceless-qubit-block norm certificate (13), with a two-term real SVD and an elementary orthogonal-dyad decomposition. In particular, we do not assert necessity of (13), nor universal existence of the desired rank-two compressions.

## 5. Rank-two graph filters for block-diagonal triples

This construction is useful whenever three orthogonal unitary representatives have one common two-dimensional coordinate block and commuting scalar blocks on the complement. Let U_0=I, U_1=U, U_2=V and denote by Q_i their two-dimensional blocks. The scalar groups have sizes m_j and label phases u_{i,j} (u_{0,j}=1); g_{ij,l}=bar u_{i,l}u_{j,l}. Assume that Q_i=SU(2) here for convenience; a scalar multiple of SU(2) works as well. Choose matrices R_l of size m_l×2 all of whose rows have norm one, and put E_l=R_l*R_l. Suppose

    ∑_l E_l=(n/2)I₂.                                                    (15)

Stack the R_l as R and place it under I₂ in W=[I₂;R], a d×2 matrix. For all h=0,...,n−1 let D_h be the diagonal unitary on the n scalar coordinates with kth entry exp(2πi hk/n) (k=0,...,n−1), and take signs β∈{+1,−1}. Define

    W_{h,β}=diag(I₂,β D_h) W.

The finite averages of W_{h,β} W_{h,β}* over h,β equal I_d: the sign kills off-diagonal blocks with the first two rows, discrete Fourier averaging kills all scalar off-diagonal entries, and the scalar diagonal entries equal 1 by the row norm condition. Thus the rank-two positive effects

    (1/(2n)) overline{W_{h,β}} W_{h,β}^T                                 (16)

form an Alice POVM. For exact instrument, choose the linear Kraus maps from her d-dimensional to two-dimensional local output `K_{h,β}=W_{h,β}^T/√(2n)`, so K* K is exactly (16). Alice sends (h,β) to Bob. Her conditional vectors correspond to the d×2 matrices B_i=U_i W_{h,β}/√(2nd) if the original maximally entangled state is normalized; the same positive scalar across all labels and blocks can be omitted for checking Lemma 1.

By block commutation, the unscaled Gram is independent of h,β:

    G_ii=W*W=(1+n/2)I₂,
    G_ij=Q_i*Q_j+∑_l g_{ij,l} E_l.                                        (17)

Its off-diagonal traces vanish by the original global trace orthogonality and tr E_l=m_l. Every off-diagonal traceless operator can therefore be written as

    T_ij=(Q_i*Q_j−[tr(Q_i*Q_j)/2]I₂)
                 +∑_l g_{ij,l}(E_l−[m_l/2]I₂).                          (18)

The first summand has norm ≤1: a 2×2 unitary has two unit eigenvalues, and subtracting their mean makes both eigenvalues have modulus ≤1. Equations (13) and (17) now give a general sufficient graph-filter protocol.

Theorem 3. For every triple admitting such a block form with positive integer scalar-group multiplicities all at least two, two messages suffice. In fact, choose E_l=(m_l/2)I₂. This is realized by m_l rows of norm one: take rows (1,e^{2πij/m_l})/√2 for j=0,...,m_l−1; their second-phase sum vanishes precisely because m_l≥2. Then (15) holds, (18) has norm≤1, and the row sums in (13) are ≤2≤1+n/2 (n≥2). Lemma 1 completes the protocol.

For the dimension-seven construction (§3.1, r=2) the group sizes are 2,2,1. Let Z be any fixed Pauli direction and take

    E_1=E_2=I₂−Z/4,      E_3=(I₂+Z)/2.                                  (19)

Both E_1,E_2 are positive with trace two. They are realized by two unit rows, for example take a positive square root and multiply on the left by the 2×2 unitary mapping the eigenbasis of E_l into equal-modulus rows; each new row norm squared is the mean of the two eigenvalues, equal to 1. E_3 is realized by a single unit row. Their sum is (5/2) I₂. Equation (18) gives a traceless off-diagonal block whose norm is at most

    1 + |g_{ij,3}/2−(g_{ij,1}+g_{ij,2})/4| ≤ 1+3/4 = 7/4.               (20)

The last inequality uses the special profiles (10): their first-mode phases sum to −1 on the first two groups; for the second and relative phases that sum is −e^{iS}. The same statement under complex conjugation covers reversed label pairs. The third phase always has modulus 1. Thus every row sum is ≤7/2=1+n/2 and Lemma 1 applies. This is an exact finite two-message protocol for the new seven-dimensional no-ray example, not a universal d=7 result.

Theorem 3 handles all §3.1 cases r≥3 and §3.2 cases r≥2 as well. The single remaining d=5 case with three singleton groups is handled next through a different rotation criterion. The graph-filter construction has no claim on arbitrary triples without a common reducing subspace.

## 6. A rank-three Fourier filter and a qubit rotation criterion

Consider again general block-diagonal U_i=Q_i⊕D_i (i=0,1,2), with arbitrary Q_i∈U(2), D_i commuting diagonal unitaries on n scalar coordinates. Assume (1) with U_0=I and d=n+2, n≥3. Denote by O_i the 3×3 real rotation induced by the unitary Q_i* on the Bloch sphere. Scalar phases of Q_i do not affect O_i.

Theorem 4. Suppose there are weights w_i with ∑ w_i=1 and w_i≥1/(n+2) such that the real matrix ∑ w_i O_i has a nonzero kernel vector. Then two messages suffice.

Proof. Let (a_h)_{h=0}^{n−1} be a flat-modulus Fourier orthonormal basis of the scalar coordinates. Alice first measures with effects (plain conjugated to match the |U⟩ convention)

    (1/n)I₂ ⊕ |bar a_h⟩⟨bar a_h|.

They sum to identity; apply their square-root Kraus maps and restrict her output to the 3-dimensional range. Disregarding the shared normalization d^{-1/2}, conditional bipartite matrices in Alice's three-column basis may be written

    B_i = [ n^{-1/2} Q_i     0 ;   0     r_i ],
    r_i=D_i a_h∈C^n.                                                     (21)

To see the conjugation convention explicitly, choose Alice's three-row Kraus map with first two rows n^{-1/2}e_0^T,n^{-1/2}e_1^T and last row a_h^T; its effect is the desired conjugate projector and the coefficient matrix U_i K_h^T has precisely (21). The Gram of the r_i columns has diagonal 1 and off-diagonal

    r_i* r_j=(1/n) tr(D_i*D_j)=−(1/n) tr(Q_i*Q_j), i≠j.                 (22)

Their span may have dimension at most three; independence is not needed.

Take a unit vector b in the real kernel of ∑w_i O_i and an orthonormal qubit pair u_+,u_− with Bloch vectors b,−b. For either choice u put h_i=Q_i* u. By the Bloch identity and kernel condition,

    ∑_i w_i h_i h_i*= I₂/2.                                              (23)

Thus the 2×3 matrix of columns √(2w_i)h_i is a coisometry. Complete it by a unit row q=(q_0,q_1,q_2) orthogonal to its two rows to make a 3×3 unitary. Necessarily |q_i|²=1−2w_i (so w_i≤1/2 follows from the hypothesis). Define

    p_{i,u}= q_i/√(2n w_i).

For i≠j, column orthogonality yields

    n^{-1} h_i* h_j + bar p_{i,u} p_{j,u}=0,
    |p_{i,u}|²=(1−2w_i)/(2n w_i).                                        (24)

The same w_i works for u_+ and u_−. Let p_u be the vector of three p_{i,u}. Combining their two outer products, the off-diagonal entries are, after conjugating (24) and tracing over the orthonormal pair,

    [∑_u p_u p_u*]_{ij}
      = −(1/n) tr(Q_i* Q_j) = r_i* r_j       (i≠j).                      (25)

The diagonal entries are (1−2w_i)/(n w_i)≤1 by w_i≥1/(n+2). Let G_R=(r_i*r_j) and R=[r_0 r_1 r_2]. Equations (22),(25) show that

    G_R−∑_u p_u p_u*

is a nonnegative diagonal matrix. In particular each p_u belongs to ran R*: if a vector is in ker G_R, its quadratic form vanishes on both positive parts. Take unique v_u∈ran R with R* v_u=p_u. For each u the two Bob measurement vectors

    (u,v_u)/√2,       (−u,v_u)/√2

have the property that Alice's three conditional vectors, ignoring plain conjugation, are proportional respectively to (±n^{-1/2}h_i,p_{i,u}); they are pairwise orthogonal by (24). Their summed outer products are u u*⊕v_u v_u*, without cross terms. The two u's resolve the bad two-dimensional identity. To resolve the scalar projection onto ran R, split the remaining nonnegative diagonal matrix G_R−∑ p_u p_u* into single-coordinate outer products. As above each such singleton vector lies in ran R*, so it lifts to a v∈ran R, and Bob uses (0,v). These leave at most one possible nonzero label. The total scalar outer products resolve the identity on ran R because their quadratic form on vectors Rz equals z* G_R z, exactly as in Lemma 1. Add any orthonormal basis of the unused scalar complement as null outcomes. This is a complete finite rank-one Bob POVM; he sends the outcome, Alice distinguishes her conditional orthogonal states. ∎

The rank-three Fourier filter itself and the strategy of matching orthogonality of three conditional vectors with auxiliary scalar coordinates have a direct antecedent in Nathanson [1, Appendix A.2]. The new sufficient rotation condition and row-completion proof do not require mutually orthogonal scalar vectors r_i, and allow block traces nonzero. We now use this new freedom in the five-dimensional construction, where the original obstruction was not pointwise.

## 7. The five-dimensional protocol

Take §3.2 with r=1 (n=3,d=5). We verify the criterion of Theorem 4 quantitatively. At δ=0 the unitaries (4) are Q_1=iX and Q_2=iZ, with corresponding adjoint Bloch rotations O_X=diag(1,−1,−1) and O_Z=diag(−1,−1,1). Q_0=I. For these limiting rotations use weights

    w_0=w_1=(1−s)/2,    w_2=s.

The weighted matrix is diag(1−2s,−s,s). At s=0.45 and 0.55 the determinant has opposite nonzero signs and all singular values are ≥0.1.

For our actual δ=0.01 the bounds recorded in §3.2 give |c_1|<0.021, 0<c_2<0.011, 0<η<0.012. With s_i=√(1−c_i²), comparison with Pauli endpoints in (2),(4) gives

    ||Q_1−iX|| ≤ |c_1|+(1−s_1) <0.022,
    ||Q_2−iZ|| ≤ |c_2|+s_2η + [1−s_2√(1−η²)] <0.024.

For the second bound use 1−√(1−x²)≤x², so its right side is less than 0.011+0.012+0.011²+0.012²<0.024. The same first inequality follows similarly from c_1²<0.021². Conjugation of a traceless Hermitian 2×2 matrix by two unitaries differs in operator norm by at most twice their unitary operator-norm distance times the norm of the matrix; Pauli vectors realize the Euclidean norm. The induced Bloch rotations therefore differ from the limiting rotations by <0.048. The weighted sums at the chosen endpoint weights are perturbed by <0.048<0.1. Their connecting straight matrix segments remain invertible by the norm bound on the inverses of the limiting matrices, so determinant signs are unchanged. The real determinant of the weighted matrix is continuous in s; there is an s∈(0.45,0.55) making it zero.

In fact s≤1/2: a convex combination of rotations with any weight greater than 1/2 cannot have a kernel, by the reverse triangle inequality on its largest-weight rotated unit vector. At this root the three weights are at least 1/4 (for w_0,w_1) and 0.45 (for w_2), in particular ≥1/5=1/(n+2). Theorem 4 proves exact two-message distinguishability. This establishes Theorem 1 fully.

## 8. Scope, prior-art distinctions, and implications

The pointwise absence of any nonzero rank-one first ray is a strictly stronger phenomenon than the prior global POVM noncompletion obstruction. It makes a quantitative uniform conditional-error statement possible on every rank-one first branch, even when an initiating party deliberately postselects rare outcomes. Our protocol shows that this strong phenomenon nevertheless does not imply any greater-than-two message requirement, even in d=5 and 7. In fact all the examples above have exact minimum two messages. For a full POVM, rank-one refinement is relevant only in the one-way setting; an orthogonality-preserving effect of rank greater than one can carry coherence between the labels needed for feedback. The graph filters and the Fourier filters explicitly exploit this fact.

Source checkpoints: Nathanson [1] Theorem 1 covers even d or d≡2 mod3 and Proposition 1 characterizes rank-one one-way measurement rays; Appendix A constructs feedback protocols on his examples. Lim [2, Supplement SIII.A, Table SI] asks whether the least number of orthogonal maximally entangled states defeating one-way protocols is three in every d≥4. He [3] fully answers that question affirmatively, both message directions, including his separate trace-cancelling d7 example. His primary PDF was fetched and read pp.1–6 directly. The cyclic four-profile construction in [3] for remaining dimensions uses a positive profile relation, allowing rays supported on the commuting sector. His d7 construction also uses four profiles with a positive relation and hence also permits such rays. To check this explicitly in [3, §§3–4], take the squared masses on scalar profiles in the proportions of the positive dependence (unrestricted by the actual group multiplicities, since each is positive), and put the two-dimensional component equal to zero. The three moments vanish. The argument there rules out a complete rank-one POVM, not every first ray; the paper expressly states that it does not address feedback. The present three-profile constructions and exact pointwise bound (8), trace-cancellation formulas and normalized graph/rotation criteria are distinct. No first general one-way-indistinguishability claim is made.

Zhang–Cui and Qian's pair-supported Gram protocols [5,6] prove universal two-message statements above certain dimensions, not our pointwise obstruction, nor a universal small-dimension upper bound. In particular Qian's d≥70 theorem plus He's all-dimension lower theorem already implies exact worst-case message count two for all d≥70; we do not claim that combined conclusion as new. Abdul-Hadi's ququart three-message proof and the related AIRR ququart rank-two nonprojective protocols [7] address d4, and are separate. We give a rank-two sufficient condition only, not a necessary characterization of the general two-message problem.

## References

[1] M. Nathanson, *Three maximally entangled states can require two-way local operations and classical communication for local discrimination*, Phys. Rev. A 88 (2013), 062316; arXiv:1310.4220v3, Proposition1, Theorem1 and Appendix A.2. Actual HTML read. https://arxiv.org/html/1310.4220v3

[2] Y. Lim, *Polynomial Separation between One-Way and Two-Way LOCC in Discrimination of Maximally Entangled States*, arXiv:2610.04288v1 (Oct.3, 2026), Thm1 and Supplement SIII.A/Table SI. https://arxiv.org/abs/2610.04288

[3] Z. He, *Three maximally entangled states defeat one-way discrimination in every dimension above three*, University of Glasgow, Dec.20, 2026, WRS-P010796-v1, Theorem 1 and §§2–5. https://worldresearchstate.com/research/papers/WRS-P010796/v/1/paper.pdf

[4] J.-P. Bruneton, Open Quantum Problems E37, current Dec.31/Jan.1 catalogue, exact open scope and prior claims (secondary review, not peer review). https://open-quantum-problems.vercel.app/p/E37

[5] X. Zhang and Z. Cui, Physics Commons issue #3127 (Dec.18), pair-supported Gram two-message protocol d≥140. Primary linked from [4].

[6] Q. Qian, *Quartic overlap and tangent replacement for three maximally entangled states*, Dec.24, 2026, precise d≥70 cutoff, primary source at a06695806a78c2fd0cefc91686e37ccd65f4dd4f, §1 and preceding pair-protocol references. https://github.com/QingyunQian/OpenProblemHunter/blob/a06695806a78c2fd0cefc91686e37ccd65f4dd4f/problems/PC-090312-quartic-overlap/submission/proof.md

[7] N. Abdul-Hadi, Dec.3, 2026 manuscript on ququart three messages; adjacent AIRR ARR-2026-6358625G6M8H0AZ5, *Breaking the Projective Barrier in Two-Message LOCC Discrimination of Three Maximally Entangled Ququart States*, directly inspected abstract, d4 rank-two coherent-exclusion Schur-complement criterion. No claim matching the three-profile pointwise obstruction or other dimensions here. See [4] for exact prior review links.

## Verification and prior-art record

Proof reconstructed internally. Fresh live WRS14,045/AIRR5,340 datasets from 05:19 UTC were searched on Nathanson, LOCC + triple/maximally entangled/message, and one-way discrimination. Exact prior WRS-P010796 found and directly read, so broad one-way scope STOP and fully credited. Exact new pointwise/feedback families and rank-two graph/rotation criteria not found by this scope search. Current targeted query for no first ray/conditional rank-one exclusion and two-message Pauli rank-two Gram gave existing Nathanson, Lim, Qian and AIRR ququart records, no exact overlap. Prior specialist independently reconstructed all core sections of the 33,485B manuscript and the final 35,557B §3.3 architecture delta, with no mathematical gap. Discovery specialist independently cold-reconstructed the entire 35,557B version including both explicit protocols and §3.3, with no gap. Independent prior scope scan of fresh live WRS14,045/AIRR5,340 at 05:42–05:43 UTC gave the same exact He P010796 broad one-way prior and unrelated/adjacent ququart results; narrower pointwise no-ray and feedback criteria were clear. Director's fresh full own path scan at aa6c40ce48a2c137ee6265f64e41d6e8144df8ae showed no matching prior. The proof is exact; a separate numerical diagnostic reconstructed both Alice instruments, the pair-supported Gram and scalar coisometric Bob measurement lifts, and the conditional orthogonality in d=5,7,8,10,11,13,14,16,17,19,20. All eleven checks passed. This is not peer review, and the numerical replay is not used in the proofs.
