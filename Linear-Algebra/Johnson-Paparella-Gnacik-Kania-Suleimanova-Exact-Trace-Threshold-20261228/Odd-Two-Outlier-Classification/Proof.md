# Odd-order symmetric doubly stochastic Suleimanova spectra: sharp universal two-extreme obstruction and exact two-outlier families at every trace

Two independent mathematical/source audits passed; external review and priority remain provisional. Companion to the independently audited all-even and exact dimensionwise trace threshold theorem. No full odd individual-spectrum characterization and no additional named solve count. The geometry gives a genuinely new candidate refinement, subject to incomplete access to the 2025 odd-size paper.

## 1. Scope and sources

Consider n×n real symmetric nonnegative doubly stochastic A with spectrum (1,−a_1,...,−a_{n−1}), a_i≥0, S=Σa_i≤1. Johnson–Paparella (2016), arXiv1508.07400 current PDF, Problems6.2 (all normalized lists) and6.8 (trace zero), attributed to Johnson, Marijuán and Pisonero (2015); prior odd negative answer in Nader–Mourad–Bretto–Abbas (2019) https://www.sciencedirect.com/science/article/pii/S0024379519300412 §4 Cor1. Gnacik–Kania (2020) arXiv1909.01291v3 p4 Problem1 asks universal trace threshold, and Kania arXiv2509.24079 §6 asks stronger fixed eigenbasis coherence (not asserted here). The all-even and exact odd trace threshold companion is separately independently audited:
 [Parent proof](../Proof.md)
 exact12779B SHA67086d79db769008a27f708942bb9102746b8220566820bf37bb16c7315c2adf, with source pinpoint addendum. It is not a dependency of our geometric proof.

Prior rank-one exact odd obstruction: Raeisi Sarkhoni–Momenaee Kermani–Rivaz, *Symmetric doubly stochastic inverse eigenvalue problem for odd sizes*, LAA708 (2025) 594–607, DOI10.1016/j.laa.2024.12.020, direct publisher abstract https://www.sciencedirect.com/science/article/abs/pii/S0024379524004920 explicitly proves rank-one negative spectrum (1,0,...,0,−a) realizable iff a≤(n−1)/n (upper from stated equality example and scaling with constant matrix). **The accessible introduction also explicitly says their paper gives a simple sufficient condition for lists (λ_1,...,λ_{k+1},0,...,0,λ_n), including our low-rank family.** Full text remains paywalled/unavailable in current archive queries; exact comparison of their additional criterion cannot be claimed. Thus priority for the sharper necessary and exact two-weight results below is provisional, no first-rank-one claim. n=3 general inverse characterization is prior Perfect–Mirsky, as stated directly in the same 2025 paper and Nader2019 §4; the n3 computation here only makes uniform proof self-contained. Balanced frame Gram/zero-sum geometry is classical (e.g. Heineken–Morillas–Tarazaga *Balanced frames: a useful tool in signal processing with good properties*, Results Math75 (2020)), not new. The new candidate is the sharp combined horizontal and total energy inequality for arbitrary odd finite zero-sum vectors in the unit ball, and its spectral consequences. Targeted live conventional query for exact ratio, rank-two and odd SDIEP, recent specialist indexed queries and repo broad Suleimanova/rank-two, Sarkhoni/odd did not find exact theorem; incomplete 2025 access explicitly noted.

## 2. Statements

Let odd n≥3, m=n−1 even, M=max a_i, l=min a_i, S=Σa_i≤1.

(A) Every realizable list satisfies
  M+(m−2)l ≤ 1−S/m.                                      (1)
In particular M≤1−S/m, a sharp universal largest-negative-magnitude bound at every trace.

(B) If at most two weights exceed l, then (1) is also sufficient. Equivalently for the rank-at-most-two nonconstant spectrum (1,−a,−b,0,...,0) with a≥b≥0 and S=a+b≤1, the exact condition is
  a ≤ min(S,1−S/m).                                      (2)
Here a≤S automatic, but writing minimum exhibits the sharp largest-weight envelope for all prescribed sums S.

(C) For trace zero S=1, every realizable list also satisfies
  (m−2)M+l ≥ 1−1/m.                                     (3)
If at most two weights are strictly below M, then (3) is sufficient. This uses the complement of a balanced Gram matrix. The two one-sided outlier families include genuinely full-rank nonconstant spectra when l>0, not just low-rank matrices. For general spectra (1),(3) necessary only; no sufficiency for arbitrary middle multiplicities asserted.

The underlying geometric theorem, for all odd n≥5 and arbitrary real Euclidean dimension, is: any n vectors z_i in the closed unit ball with Σ z_i=0 satisfy for every unit e,
  Σ ⟨z_i,e⟩² + (1/n)Σ ||z_i−⟨z_i,e⟩e||² ≤ n−1.        (4)
The coefficient and right side give exact extremal tradeoff with total energy; for every possible total squared norm nS in [0,n], the maximal first term equals n min(S,1−S/m), attained already by vectors in a plane. This is an independent dimension-free balanced-ball geometry statement within fixed odd n.

## 3. Proof of geometric necessary inequality

Rotate e to first coordinate, z_i=(x_i,y_i) where y_i lies in perpendicular Euclidean space. Thus |x_i|≤1, x_i²+||y_i||²≤1, Σ x_i=0, Σ y_i=0. Put
 X=Σ x_i², Y=Σ||y_i||², H=n−X.
Then Y≤H. We need H≥1+Y/n. Suppose strict violation H<1+Y/n. It implies H<n/(n−1)=1+1/m. Let index0 attain t=min_i |x_i|. Because n is odd, the scalar deficit sum Σ(1−|x_i|)≥1: if any x_i=0 immediate; otherwise positive and negative counts differ by at least one, and equality of positive/negative magnitude sums forces their signed deficit difference to be that integer count difference. Therefore H=Σ(1−|x_i|)(1+|x_i|)≥1+t and t<1/m.

Write J for the m other indices, 
 H_J=Σ_{i∈J}(1−x_i²)=H−1+t² < 1/m+t²≤5/16,
 Y_J=Σ_{i∈J}||y_i||²≤H_J,
 L_J=Σ_{i∈J}(1−x_i²−||y_i||²)=H_J−Y_J≥0.
Let bar y=(1/m)Σ_J y_i=−y_0/m, and V_J=Σ_J ||y_i−bar y||²=Y_J−m||bar y||². Then
 Y=Y_J+||y_0||²=Y_J+m²||bar y||²=n Y_J−m V_J
   =n(H−1+t²−L_J)−m V_J.
The assumed violation Y>n(H−1) forces
  L_J+(m/n)V_J < t².                                    (5)
If t=0, contradiction already from nonnegative L_J,V_J. Thus t>0. Every x_i nonzero. The signs of x_i on J must be balanced: their count difference is even, and if its absolute value≥2 then |Σ_J x_i|≥2−Σ_J(1−|x_i|)≥2−H_J>1, contradicting |Σ_J x_i|=|x_0|=t≤1/4. Hence Σ_J sign x_i=0.

Let h_i=1−x_i²−||y_i||²≥0. Use sign balance and subtract common scalar sqrt(1−||bar y||²) from all magnitudes:
 t = |Σ_J sign(x_i) (sqrt(1−||y_i||²−h_i)−sqrt(1−||bar y||²))|
 ≤ [Σ_J | ||y_i||²−||bar y||²| +L_J] / [sqrt(1−H_J)+sqrt(1−H_J/m)] .
Indeed |x_i|²≥1−H_J and ||bar y||²≤Y_J/m≤H_J/m, so denominators after rationalizing the square-root differences are at least the displayed positive quantity. By Euclidean norm inequality and Cauchy–Schwarz,
 Σ_J | ||y_i||²−||bar y||²|
 ≤ √V_J (√Y_J+√m ||bar y||)
 ≤ 2√(V_J Y_J).
Since m≥4, t<1/m≤1/4, H_J<5/16 and by (5) V_J<(n/m)t²≤(5/4)t², L_J<t². Thus numerator strictly less than
 2t√((5/4)(5/16))+t² ≤ (5/4+1/4)t = (3/2)t.
The denominator is at least sqrt(11/16)+sqrt(59/64)>3/2 (each sqrt exceeds 3/4). Therefore t<t, contradiction. All constants are exact, no numerical approximation. This proves (4); no dimensional restriction on y_i except Euclidean norm.

For n=3 the needed spectral rank-two inequality follows separately by the known 3×3 region or the elementary Fourier argument in §5. We do not need to assert general arbitrary-unit-ball geometry in n3 here (it would follow from Gram equivalence and same argument).

## 4. Spectral upper bound and exact planar constructions

Define u=(1,...,1)/√n. A has unique eigenvalue1 and nonpositive others; B=uu^T−A is PSD, B u=0, eigenvalues 0,a_i. Nonnegativity of A implies B_ii≤1/n. Conversely any such B with those eigenvalues and B_ii≤1/n gives a realizing A because |B_ij|≤√(B_ii B_jj)≤1/n by PSD. Thus existence is equivalent to Gram vectors z_i of squared lengths≤1, Σ z_i=0, whose Gram matrix nB has positive eigenvalues n a_i (and zeros). For principal axis e in frame covariance Σ z_i z_i^T we have X=nM, Y=n(S−M), total nS. Equation (4) gives nM+S−M=mM+S≤m, so M≤1−S/m. Trivial M≤S yields first part of sharp tradeoff.

Now realize planar covariance with any prescribed eigenvalues na, nb, a≥b≥0, S=a+b≤1 and a≤min(S,1−S/m). If S=0 take all zero; otherwise k=m/2 pairs and one singleton. For parameter w∈[max(0,nS−m),S], set s=√w, L²=(nS−w)/m. Since w≤S≤1, s≤1 and L²≤1 by lower bound w≥nS−m. Also L²≥S≥w, so s²/m²≤L². Take singleton (0,s) and k mirrored pairs
  (±√(L²−s²/m²), −s/m).
All lengths≤1, zero sum, covariance diagonal (the cross terms of each pair cancel). The horizontal eigenvalue divided by n is
  m(L²−s²/m²)/n = S−w/m,
and vertical is w/m. Horizontal is larger since w≤S and m≥2. As w varies continuously from its lower endpoint to S, it spans
  [S(1−1/m), min(S,1−S/m)].
This gives entire upper part including the sharp bound itself.

For m≥4, finish lower part at w=S,L²=S with singleton (0,√S). Replace mirrored pairs by
  √S (±√(1−q_j²), q_j), j=1,...,k,
where q_j∈[-1,1], Σ q_j=−1/2. Zero sum and lengths≤1. Horizontal energy divided by n=(S/n)(m−2Σ q_j²), vertical=(S/n)(1+2Σq_j²). At the equal tuple q_j=−1/m, sum squares=1/(2m). To reach isotropy require Σq_j²=(m−1)/4. There exists tuple in box with given sum and sum squares≥k−1≥(m−1)/4: for odd k use (k−1)/2 opposite pairs ±1 and one −1/2; for even k use (k−2)/2 opposite pairs ±1 and final two values −1,+1/2. Convex interpolation stays within the box and keeps sum, sum squares continuous from minimum to ≥target. Therefore all horizontal fractions from S(1−1/m) down to S/2 attained (select parameter only up to first isotropic point, where horizontal≥vertical). For m=2 the upper part already reaches S/2, no second path needed. This proves sufficiency and sharpness for all odd orders and all S. It also proves sharpness of geometric bound (4) at high total energy; at S≤m/n the optimum X=nS is attained rank one.

Whenever S<1 and a<1−S/m and either a<S or S<m/n, the construction can be chosen with all squared lengths<1: in first part choose w strictly above max(0,nS−m) when L=1 would occur; at a=S with S<m/n choose w=0 and L²<1; second part all lengths²=S<1. Then realizing A entrywise positive. No strict positivity assertion at boundary.

## 5. n=3 and shifts/complements

For n=3, all nonconstant weights a≥b≥0 form a rank-two PSD operator on u⊥. Every orthonormal basis of this plane is a rotation or reflection of real Fourier pair, whose squared row contribution has form [S+(a−b)cos(4πj/3+2θ)]/3. Among three equally spaced angles at least one lies within π/3 of zero modulo2π, so max cosine≥1/2. Equality attained by phases π,π±2π/3. Hence minimum max diagonal is [S+(a−b)/2]/3=(S/2+a)/3. Feasible iff a≤1−S/2, matching (2). This dimension itself is prior.

For arbitrary odd n and all spectra, l≥0 and m l≤S≤1. Let P=I−uu^T. If l>0 or l=0, any realizing B as above yields C=B−lP PSD, killed constant, eigenvalues a_i−l, and maximum diagonal≤(1−m l)/n. Conversely such C yields B=C+lP. If D=1−m l=0 then S=1 and all weights l=1/m, clearly realizable by B=P/m; (1) equality. Otherwise divide by D>0 and apply already established universal bound to C/D with total (S−m l)/D≤1. This gives (M−l)/D≤1−(S−m l)/(mD) and after rearrangement (1). When at most two weights exceed l, C/D rank≤2, so (1) sufficient as well by construction. This proves all-S two-above-min family exactly, including full rank.

At trace zero B has all diagonals exactly1/n (nonnegative A has trace0, hence zero diagonal). The complementary D0=M P−B is PSD, constant killed, its weights M−a_i≥0 and all diagonals=(mM−1)/n. If m M−1=0 all weights equal and done. Otherwise normalize D0/(m M−1), trace1 (hence underlying Suleimanova list trace zero), and its maximal weight (M−l)/(m M−1)≤1−1/m gives (3) exactly. Conversely if at most two weights strictly below M, the normalized complement rank≤2 so (3) suffices by theorem, and recover B from it with nonnegative diagonal budget. Thus two-below-max tracezero family exact. Necessary inequalities not claimed sufficient outside these families, and no claim about general nonsymmetric DS. Two independent mathematical/source audits passed; incomplete access to the 2025 low-rank result makes priority provisional.
