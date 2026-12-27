# Dymov finite-energy baths without isolated critical points: exact renormalized energy limits and oscillator-settling equivalence

Candidate companion, independent mathematical and priority audit required. Same source/program as Dymov-FiniteEnergy-OscillatorThermostats-Corollary2-6-Full-Printed-A1-A6-Individual-Energy-Convergence-Strong-Scattering-Fourier-Cutoff-Commutator-Generic-Nonequality-Review-20261228.md (13267 B). That theorem answers individual energy question under printed A1–A6. This companion removes A6, the isolated-critical-point condition, obtains strong scattering relative to instantaneous static displacement and characterizes exactly when all individual energies can converge. It does not assert that every trajectory settles when critical points are not isolated.

## 1. Exact theorem and source

Dymov arXiv1711.00778v2 https://arxiv.org/pdf/1711.00778 source Thm2.4/2.5 under printed A1–A5 ensures finite uniform individual bath energies, bounded q, and p=q'→0 at both time infinities. It gives distance to a connected component of the effective critical set→0, not convergence to a point unless A6. Prior source Cor2.6 assumes A6 to state total energy limit formula. Under printed A1–A5 alone, every bath m has w_m^±∈L²(dν) such that

 || ξ'_m(t)+iν ξ_m(t) − i (κ_m(ν)/ν) q_m(t) − e^{iνt} w_m^± ||₂ →0  (t→±∞).

Consequently

 E_m(t) − (k_m/2)q_m(t)² → (1/2)||w_m^±||₂²,       k_m=∫ κ_m²/ν²>0.

Thus E_m(t) has an individual finite limit in either direction if and only if attached coordinate q_m(t) itself has a finite limit. Moreover in that direction all individual bath energies have limits if and only if the entire oscillator vector q(t) converges to a single critical point of V_eff. This last equivalence uses the source zero-forcing A5 and isolated zeros of edge potential second derivatives A1. No Hessian nonsingularity at the limiting set, no A6, no rate. This is a precise conditional characterization, not a claim of counterexample to unconditional settling without A6.

Current source direct checked in parent; related older Dymov weak linear spectral asymptotics credited, no exact prior no-A6 renormalized theorem identified in exact topic searches. Novelty provisional. The weighted cutoff lemma is our parent method, counted once. Printed C² A2 used; source weaker Remark2.3 alone not asserted sufficient.

## 2. Half-order Fourier moment for κ/ν under actual A2

Write κ=κ_m, real C² with κ(0)=0 and κ,κ''∈L² (indeed source also L¹). By Plancherel κ'∈L². Put v(ν)=κ(ν)/ν for ν≠0 and v(0)=κ'(0). Then v∈H¹∩L∞: near zero κ C² implies v,v' bounded, e.g. v' =ν^-2 ∫_0^ν sκ''(s)ds; away from zero use κ,κ' in L² to control v,v'. This extension is C¹ at zero by Taylor and continuity of κ'', so no weak derivative atom.

More strongly v∈H^{1+ε}(R) for each 0<ε<1/2. On 0<|ν|≤1, differentiating quotient twice gives

 v''(ν)=κ''(ν)/ν−2κ'(ν)/ν²+2κ(ν)/ν³,

and cancellation of linear Taylor terms, bounded κ'' on [-1,1], yield |v''(ν)|≤C/|ν|. On |ν|≥1/2, v''∈L² by κ,κ',κ''∈L² and bounded inverse powers there. For shift a with 0<a<1/8, bound ∫|v'(x+a)−v'(x)|² dx as follows. On |x|≤2a, both derivatives bounded, giving O(a). On 2a<|x|≤1/2, segment from x to x+a stays distance ≥|x|/2 from zero, difference ≤Ca/|x|, squared integral O(a²∫_{2a}^{1/2} x^-2 dx)=O(a). On |x|>1/2, segment stays outside |ν|≤3/8, and Cauchy–Schwarz followed by Fubini gives squared integral ≤a² ||1_{|ν|>3/8} v''||₂². Thus total O(a). Negative shifts equivalent by translation.

By the standard fractional Sobolev translation characterization (also directly Plancherel applied to ∫_0^1 a^-1-2ε ||τ_a v'−v'||₂² da), this is finite precisely for ε<1/2 given O(a), and implies v'∈H^ε. For clarity, Fourier multiplier of this integral is ∫_0^1 a^-1-2ε |e^{i a t}−1|² da, comparable to |t|^{2ε} for |t|≥1 via substitution and finite positive integral on unit intervals. With v∈H¹ obtain H^{1+ε}. No bound on κ''' required.

Let h_v=F^-1 v. By weighted Plancherel ∫ (1+s²)^{1+ε}|h_v(s)|² ds<∞. Cauchy–Schwarz gives ∫|h_v(s)| (1+sqrt|s|) ds<∞ since ∫(1+sqrt|s|)²(1+s²)^-(1+ε) ds finite for ε>0. Thus h_v∈L¹ and its half-order absolute moment is finite. Also Fh_v=v pointwise by continuity and distribution identification. This verifies the exact parent moving-cutoff lemma hypothesis for κ/ν, not just for κ.

## 3. Scattering around instantaneous static part

Let z_m(t)=ξ_m'(t)+iν ξ_m(t). Define y_m(t)=z_m(t)−i v(ν) q_m(t). All are L² in ν and y_m uniformly bounded since bath energy and q bounded and v∈L². Source exact bath equation gives

 z_m'−iν z_m=κ_m q_m,
 y_m'−iν y_m=−i v p_m.

For t≥0,

 e^−iνt y_m(t)=y_m(0)−i v(ν) ∫_0^t e^−iνs p_m(s) ds.

Extend p_m by zero before0. By source Thm2.5 p_m(s)→0 at +∞, p_m bounded. Amplitude identity gives uniform L² bound on v F(p_m χ_t), χ_t=1_{s≤t}. Since h_v is L¹ and weighted half-moment finite, Plancherel and the parent lemma imply h_v*(p_m χ_t)→g=h_v*p_m strongly L². (Fatou first gives g∈L²; cutoff commutator vanishes because p_m→0.) Therefore v F(p_m χ_t)→Fg strongly. Taking w_m^+=y_m(0)−i Fg gives y_m(t)−e^{iνt}w_m^+→0 in L². Backward time by reversal. This does not assert p_m∈L² itself.

Expand full z_m =i v q_m(t)+e^{iνt}w+o_L²(1). Oscillating cross inner product of fixed v,w vanishes by Riemann–Lebesgue since product L¹, times bounded q_m(t). Thus E_m(t)−(k_m/2)q_m(t)² tends ||w||²/2. Strict k_m>0 because κ nonzero off zero. If E_m converges, q_m² converges; since continuous real q_m, if squared limit positive its sign is eventually constant (cannot cross zero), and if limit zero q_m→0. Hence convergence equivalence for attached coordinate, including degenerate q_m limit.

## 4. All bath convergence iff whole chain settles

Fix t→+∞; negative similar. If q→q_c then every attached coordinate converges and individual limits follow above. Conversely suppose every E_m converges. Then all q_m, m∈Λ, converge. The full bounded continuous q trajectory has nonempty compact connected omega-limit set Ω: closures of connected images q([T,∞)) are connected compact, nested; intersection connected. Source Thm2.5 implies every cluster point is critical for V_eff (distance to closed critical component tends zero; all clusters finite). Thus all points in Ω have the same q_m coordinate for every m in Λ.

Now apply source graph zero-forcing A5 inductively. Suppose set of coordinates C are already constant throughout Ω, including Λ. If j∈C has unique neighbor n outside C, the critical equation ∂_j V_eff=0 at every point of Ω contains onsite term, bath quadratic derivative if present, and edge derivatives from known neighbor coordinates, all constant; the only variable term is the edge force V'_{jn}(q_j−q_n) (or its sign counterpart by source convention). Hence this function takes a single fixed value on Ω. Because q_j constant, q_n lies in a bounded set of a level set of the one-variable V'_{jn}. Under A1, V'' has isolated zeros. On any compact interval its zero set is finite (closed, every zero isolated, compact), so V' strictly monotone on each complementary interval; its level set on the compact interval is finite (including zero points). Since projection of connected Ω onto q_n is connected and lies in finite set, it is a singleton. Add n, repeat A5 until all vertices constant throughout Ω. Thus Ω singleton q_c and bounded trajectory q(t)→q_c. Criticality already follows from source. This is exact all-baths equivalence without assuming arbitrary rate or linearization, and does not claim that the common critical component necessarily singleton before observing energy convergence.

## 5. Scope

This companion applies full printed A1–A5 without A6 to renormalized individual energies and gives necessary-and-sufficient settling criterion. It is not a proof that all q(t) settle without A6. Under A6 the source already guarantees settling, and main all-energy result follows also from this instantaneous formulation. Earlier observed nonsingular Hessian theorem gives stronger actual unweighted trajectory L², independent of this weaker weighted result. No physical model extrapolation, no public edits. Independent review needed.