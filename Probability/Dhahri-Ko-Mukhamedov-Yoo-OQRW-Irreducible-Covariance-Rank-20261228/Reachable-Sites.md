# OQRW reachable sites and output-effect support: exact character projector editorial

28 December 2026. Dependency: [the irreducible OQRW theorem](README.md). Supplementary support statement within this program, not another named resolution. Two independent cold reviews passed.

Use the notation of the dependency. For a primitive channel, fixed positive effect F≥0 (not necessarily identity), define

 p_n^σ(x;F)=Σ_{w: |w|=n, X(w)=x} Tr(F L_w σ L_w*).

This is the joint position-and-coin effect probability if F≤I, or a positive weighted version generally. Fourier inversion uses Trσ T_θ^n(F), exactly as for F=I. The LLT proof is unchanged: inside the θ+η tube, the amplitude at η=0 is now

 C_F(θ)=Tr(ρ F U_θ*) Tr(σ U_θ).

The unitary relation in Section 3 implies U_θ L_j U_θ*=ζ_θ e^{-iθ·s_j} L_j; hence Schrödinger channel is covariant under conjugation by U_θ, phases canceling Kraus products. By uniqueness of invariant density, U_θρU_θ*=ρ. Thus Tr(ρ F U_θ*)=Tr(B U_θ*), where B=ρ^(1/2)Fρ^(1/2)≥0 (use commutation and cyclic trace). Let χ_{n,x}(θ)=ζ_θ^n e^{-iθ·x}, a genuine character of Θ. Then modified amplitude is

 D_{n,x}(σ;F)=Tr[(σ⊗bar B) Q_{χ^{-1}}],
 Q_{χ^{-1}}=∫_Θ χ_{n,x}(θ) (U_θ⊗bar U_θ) dν(θ).

Haar average is the orthogonal projection onto the subspace where U_θ⊗bar U_θ acts by χ_{n,x}^{-1}; this is immediate from translation-invariance of Haar and the genuine representation property. Thus D≥0. With vectorization vec(A)=Σ_{i,j} A_ij e_i⊗bar e_j, this representation takes vec(A) to vec(U_θ A U_θ*), and

 <vec(A),(σ⊗bar B)vec(A)>=Tr(A* σ A B)=||σ^(1/2) A B^(1/2)||_HS².

If D=0, positivity implies σ^(1/2) A B^(1/2)=0 for every A in the character subspace. Equivalently σ^(1/2) A ρ^(1/2) F^(1/2)=0 there, because the square of the Hilbert–Schmidt norm of that latter matrix is Tr(A*σ A ρ^(1/2)Fρ^(1/2)).

For any Kraus word w of length n and displacement x, the factor relation gives U_θ L_w U_θ*=χ_{n,x}(θ)L_w. Hence A=L_w* ρ^(−1/2) belongs to the character inverse subspace: ρ^(−1/2) commutes with U_θ. Taking this A in the preceding zero assertion yields σ^(1/2) L_w* F^(1/2)=0. Its squared norm is precisely Tr(F L_w σ L_w*). All word weights vanish, so p_n^σ(x;F)=0 exactly. This includes n=0 and F=I.

Conversely in the centered case, ζ finite image of order dividing P, so D_{n,x} depends only n mod P. For each fixed x and residue b, if D_b,x>0, the Fourier-tube LLT gives p_n^σ(x;F)∼ C_Θ D_b,x n^(−R/2) as n→∞ along this residue, since the centered Gaussian factor tends to one. Thus for fixed x, residue, exact eventual accessibility iff D>0; D=0 implies no accessibility at any time of that residue. In particular, if p_{n0}^σ(x;F)>0 at even one time, its weighted site Green sum diverges whenever R≤2, and finite-set upper bounds from the base theorem give summability whenever R≥3.

For all irreducible periodic channels the plain reachable-site version also follows. Consider one initial phase block giving positive weight to some path w reaching x at time n0. Split w at np, n0=np+j, 0≤j<p, where p is the local channel period. The first segment is a skeleton word with displacement y; the final j-step word v gives output effect F=L_v*L_v on the starting phase's coin block (j=0 means identity). The initial phase density gives p_n^σ(y;F)>0 for that primitive skeleton, so in the centered rank≤2 regime its weighted Green series diverges along an arithmetic subsequence. Appending the same v to each skeleton word counted in this positive effect yields actual position x; all such probabilities are included nonnegatively in p_{pk+j}(x). Therefore site recurrence holds from any initial σ at every site reachable with positive probability at least once, including reachability at time zero, exactly in the centered rank≤2 regime. In the other regimes the base theorem gives summability. Completely unreachable sites of course have zero Green sum. This is a potential Green statement, not first-return or almost-sure recurrence probability.

Priority follow-up: WRS title index returned WRS-P004326v1, *Site recurrence and holding-operator design for homogeneous open quantum walks on the line*, and WRS-P000879v1, *An infinite open quantum walk without a return decay parameter*. The independent live investigator opened both papers and verified they concern reducible nearest-neighbor line and nonhomogeneous countably infinite continuous-time reducible walks respectively. [WRS-P000736-v1](https://worldresearchstate.com/research/papers/WRS-P000736/v/1/) is additional earlier reducible wrong-parity inaccessible-site construction, credited explicitly. None matches the stated irreducible spectral/support classification; historical priority provisional. No broad arbitrary reducible claim.
