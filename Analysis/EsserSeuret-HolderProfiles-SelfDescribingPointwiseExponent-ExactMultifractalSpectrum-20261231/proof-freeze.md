# Self-describing Hӧlder exponents and exact multifractal spectra for continuous level profiles

Companion to base freezer11031B. Restrict to continuous φ:[0,1]→[0,1−α], 0<α<1. Use classical pointwise Hölder exponent H_g(x)=sup{h>0: ∃ polynomial P (degree≤floor h) and constants C,r>0, |g(x')−P(x'−x)|≤C|x'−x|^h for x'∈[0,1],|x'−x|<r}. At endpoints interpretation relative to domain. For h<1 polynomial necessarily constant g(x). Source Esser–Seuret arXiv2612.26981v1 Definition1.1 and Cor1.14 (prescribed multifractal via independent exponent-function construction); their Thm1.6 continuous strict subcritical profile. Here the very same g constructed with given fiber profile has a continuous pointwise exponent determined by g's value, and exact multifractal spectrum. No claim arbitrary prescribed spectra beyond this formula, nor arbitrary Baire-1 pointwise exponent.

## Theorem
Given continuous φ:[0,1]→[0,1−α], the α-Hölder surjection g of base theorem can be chosen so all four level-set dimensions equal φ(y) AND
 H_g(x)=1−φ(g(x))  for every x∈[0,1].                         (A)
For each nonempty compact S⊂[0,1] with φ constantly β on S,
 dim_H g^{-1}(S)=β+(1−β)dim_H S.                              (B)
Consequently the pointwise exponent function is continuous, its exact range is 1−φ([0,1]), and for any h in that range, the multifractal spectrum of g is
 D_g(h)=dim_H{x:H_g(x)=h}=1−h+h dim_H{y:φ(y)=1−h}.            (C)
Other exponents absent. For d>1, extending g(x1) produces pointwise H still (A) (polynomial restriction to x1-axis gives upper, ordinary α≤1 lower also valid) and each Hausdorff dimension in (B),(C) increases by d−1 via cube products. Thus the same phenomenon applies to continuous profiles Φ in base theorem via φ=Φ−(d−1), but the pointwise exponent relation specifically H_f= d−Φ(f(x)). We prove the interval version; product follows as stated.

## 1. Mandatory sparse crossings and uniform path averages
Use base construction without slow approximation since φ continuous. Let T(b) and M be those of base theorem; T_max=T(1−α)>0. Replace each θ_n(J) by
 θ_n(J)=max{ T(φ(midpoint J)), min(T_max,1/n)}.
Then 0≤θ_n≤T_max≤1 and the same floor-feedback k_n∈{1,M}, odd, all graph construction and α-Hölder budget unchanged. The extra baseline tends zero, so all pointwise limits of θ_n along level codings are still T(φ(y)); four dimension prescription unchanged. In addition S_n=Σθ_r≥Σmin(T_max,1/r)→∞ uniformly along every path, hence N_n=M^{floor S_n}→∞. This removes locally Lipschitz degeneracy at β=0.

Uniform continuity of φ and T shows
 sup over y∈[0,1], all closed dyadic J at depth n−1 containing y,
 |θ_n(J)−T(φ(y))|→0.
Thus averages (and bounded floor error) give uniform asymptotic along all y and codings:
 sup |(log_2 N_n)/n − q(φ(y))|→0, q(b)=b/(1−b).             (1)
This uniform claim is for continuous φ only.

## 2. Exact pointwise exponent: upper
Fix x and y=g(x), β=φ(y). Take any nested horizontal cylinders I_n containing x; each vertical label contains y. Their height H_n=2^{-n} and length L_n=2^{-n}/N_n. The opposite finite endpoint values of I_n remain its two vertical endpoints, so one endpoint e_n gives |g(e_n)−g(x)|≥H_n/2, with 0<|e_n−x|≤L_n. (Strict positive distance because value differs.) L_n→0. From base dimension asymptotic or (1),
 log H_n/log L_n→1−β.                                      (2)
When β>0, for every s∈(1−β,1), H_n/L_n^s→∞; hence no ordinary pointwise s-Hölder bound. Any polynomial-type bound of exponent h>s implies ordinary pointwise s-Hölder bound if s<1: the polynomial has constant value g(x) by taking x'→x, and every nonconstant monomial has O(|x′−x|) on a small neighborhood. Thus H_g(x)≤1−β.
When β=0, H_n/L_n=N_n→∞ by mandatory baseline, so g fails any pointwise Lipschitz bound at x. Every polynomial-type exponent h>1 implies such a bound by the same monomial estimate, and therefore H_g(x)≤1. This handles exactly the formerly problematic zero-profile endpoint, not merely ordinary Hölder exponents.

## 3. Exact pointwise exponent: localized lower
For β=1−α, global α-Hölder bound already gives H_g(x)≥1−β. Otherwise pick any γ<1−β, γ>0. If γ≤α, global bound suffices. For γ>α set b=1−γ, so β<b<1−α and b>0. Continuity gives neighborhood U of y in [0,1] with φ(y')≤b for all y'∈U. Choose n large so every depth-n horizontal cylinder containing x has vertical interval J⊂U (height 2^{-n}, contains y) and for all r>n mandatory baseline min(T_max,1/r)≤T(b). There are at most two horizontal cylinders containing x at depth n; their union contains a relative open neighborhood of x (a single one if x interior). We show that g restricted to each such cylinder I is γ-Hölder, with possibly cylinder-dependent constant.

Every descendant vertical ancestor in I remains in J⊂U, hence all its subsequent θ_r≤T(b). For a descendant at depth n+j, ratio of crossing products is
 N_{n+j}/N_n=M^{floor S_{n+j}−floor S_n} ≤ M M^{j T(b)} = M 2^{j b/(1−b)}.
Consequently L_{n+j}/L_n=2^{-j} N_n/N_{n+j} ≥ M^{-1}2^{-j/(1−b)}. Because γ=1−b, this gives
 H_{n+j}=H_n2^{-j} ≤ M^γ (H_n/L_n^γ)L_{n+j}^γ.
All descendant heights thus satisfy H≤C_I L^γ with one finite C_I, and child ratios still ≥1/(2M). The base endpoint and maximal-common-parent proofs apply verbatim inside I replacing exponent α by γ and multiplying constants by C_I: endpoint exit distance ≥L_parent/(2M), difference ≤C_I L_parent^γ, and between endpoints of different children the slope ≤M C_I L_parent^{γ−1}. This proves the local γ-Hölder estimate on I. If x is shared by two depth-n cylinders, apply the estimate in the one containing each nearby x′ using x as endpoint, and choose max of their constants. Thus H_g(x)≥γ for every γ<1−β. Combined with upper bound proves (A).

## 4. Pullback dimension on a compact constant-profile level collection
Let S⊂[0,1] compact nonempty, φ|_S=β, q=β/(1−β). Use all vertical dyadic labels J at depth n whose *closed* intervals meet S; call them relevant. By choosing any y∈J∩S and its code through J, uniform (1) yields for every fixed ε>0 and all sufficiently large n, simultaneously for all relevant J:
 2^{n(q−ε)}≤N_n(J)≤2^{n(q+ε)},
 2^{−n(1+q+ε)}≤L_n(J)≤2^{−n(1+q−ε)}.                  (3)
N_n(J) is number of horizontal copies of that label, each length L_n(J), by construction. Crucially the exponent comparison is uniform over relevant labels, even though lengths differ by exponential o(n).

Upper: Write t=dim_H S, take s>(t+q)/(1+q) (if right side=1 then upper trivial from domain). Choose t′>t and ε>0 sufficiently small with s(1+q−ε)−q−ε>t′. Cover S by countably many closed dyadic intervals J_i of depths n_i arbitrarily large and Σ2^{−n_i t′} arbitrarily small, each meeting S; this follows from Hausdorff covers by replacing each interval by at most two dyadic intervals of comparable length and omitting those missing S. A point y∈S∩J_i can be contained by at most the label J_i and its two immediate neighbors at that depth (neighbor possible only at a shared endpoint). All labels occurring this way meet S. Every x with g(x)=y lies in one of the horizontal cylinders carrying those labels, by the exact range/partition argument from base. Pull back each J_i to the at-most-three labels' horizontal copies, count ≤3·2^{n_i(q+ε)} of length ≤2^{−n_i(1+q−ε)}. The resulting cover of g^{-1}(S) has total s-cost ≤3 Σ2^{−n_i[s(1+q−ε)−q−ε]}≤3Σ2^{−n_i t′}, arbitrarily small; diameters uniformly→0. Thus dim_H g^{-1}(S)≤(t+q)/(1+q).

Lower: For 0<a<t choose a Frostman probability ν on compact S with ν(J)≤C|J|^a for all intervals J. For t=0 take a=0 and a point mass; the corresponding estimate ν(J)≤1 always holds. Choose a Borel vertical coding of each y (usual binary expansion terminating in zeros at dyadic interior points, y=1 all ones). Conditional on y, choose independently at each stage uniformly among k_n(J_{n−1}) horizontal child crossings carrying its next label, using independent uniform variables on [0,1]. The choices are Borel because each finite decision depends on finite vertical prefix and finite horizontal choices. The nested interval limit x is therefore Borel, with g(x)=y for all branches and y. Push forward product probability to measure μ supported on g^{-1}(S). Every depth-n branch cylinder with vertical label J has total probability
 ν({y: chosen prefix is J})/N_n(J)≤ν(J)/N_n(J)≤C2^{−n(a+q−ε)}
for relevant J by (3), because conditional horizontal choices are uniform among N_n(J) possibilities. Support only uses relevant labels. Mass at horizontal boundary points may have multiple branch cylinders; no exact pushforward cylinder mass claim is needed, as in base.

For small radius δ, choose n=floor(log_2(1/δ)/(1+q+ε)), ensuring n large and every relevant interval at depth n has length≥2^{−n(1+q+ε)}≥δ by (3). These intervals belong to the horizontal partition with disjoint interiors; a ball of radius δ intersects at most a fixed constant (six suffices) such intervals: fully contained ones number≤2, and at most two per ball endpoint can touch or straddle it. Therefore μ(B(x,δ))≤6C2^{−n(a+q−ε)}≤C' δ^{(a+q−ε)/(1+q+ε)} when a+q−ε>0 (otherwise use trivial nonnegative dimension). Mass distribution yields lower dimension ≥(a+q−ε)/(1+q+ε). Take ε→0 and a→t if t>0; if t=0 use a=0, q>0, otherwise trivial nonempty. Lower bound is (t+q)/(1+q)=β+(1−β)t. This proves (B) including β=0 and β=1−α.

Finally for h in exponent range from (A), S={y:φ(y)=1−h} is nonempty compact by continuity and {x:H_g(x)=h}=g^{-1}(S); (B) proves (C). Continuity of H_g follows from (A) and continuity of φ,g. Classical pointwise Hölder definition with polynomials is used throughout. All claims are exact, not asymptotic simulations.

## Scope and priority
Base source prior/cold passed. Additional exact terms "self-describing Hölder function", "pointwise Hölder exponent" equal to 1-level-dimension profile, "preimage dimension" variable crossings/multifractal function and actual source Cor1.14 need targeted current/historical audit. Source Cor1.14 realizes spectra via separate prescribed pointwise exponent function (Daoudi–Lévy Véhel–Meyer), not this self relation; no claim first spectrum prescription. Our mathematical claim is this specific coupling and exact pullback dimension formula, continuous φ only.
