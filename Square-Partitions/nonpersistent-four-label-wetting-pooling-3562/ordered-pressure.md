# Ordered pressure extension of the four-label x-dependent pooling theorem

December 17, 2026. Use the same hypotheses and notation as the [unequal-discount four-label theorem](theorem.md) except that the area density is a positive analytic function ρ(x) of x alone, and pressures may differ. Assume Π_0=Π_3 and let Δ_i=Π_{i−1}−Π_i. Require
Δ_1/λ_1 ≥ Δ_2/λ_2 ≥ Δ_3/λ_3.
Then, as in the main theorem, each adjacent gap is identically zero or strictly open on a sufficiently short ray; all final interface branches extend analytically across the tip. They need not be horizontal or coincident.

**Proof.** The pressure term is exactly −ρ(x)Σ_i Δ_i u_i, including on all coincidence blocks, because on a block its pressure jump telescopes and an analytic vertical primitive of ρ is ρ(x)z. A common vertical shift by tφ changes it by −tρφ ΣΔ_i=0, so the total momentum still has distribution derivative zero and vanishes from tip slopes. Therefore every geometric comparison using total momentum remains valid.

The pressure cost old minus new on pooling two adjacent graphs i,i+1 onto w=(λ_i u_i+λ_{i+1}u_{i+1})/(λ_i+λ_{i+1}) is
ρ(x) [(Δ_i λ_{i+1}−Δ_{i+1} λ_i)/(λ_i+λ_{i+1})] (u_{i+1}−u_i) ≥0.
The formula holds whether or not an adjacent gap was already closed, by telescoping. Thus it reinforces every geometric comparison in the unequal-discount proof where a pair of elementary graphs is pooled. If the first gap is permanently dry and the proof instead pools the lower block of size two and the remaining singleton, the tip weights are α=(λ_1+λ_2)s(0) and β=λ_3s(0), and the jumps are Δ_1+Δ_2 and Δ_3. The same favorable sign holds because (Δ_1+Δ_2)/(λ_1+λ_2)≥Δ_3/λ_3. The reflected situation is equivalent: reversing labels after reflecting height replaces the list of normalized jumps by the reversal of its negatives, which is still nonincreasing. The quadratic area repair is unchanged. The two gap arguments therefore work exactly as before.

In the final ray partition each block can be shifted vertically independently on its compact supports. If Δ_B is its total jump and σ_B(x) its jump tension, this gives P_B'=−Δ_B ρ(x) in distributions, where P_B=σ_B u_B'/S(u_B'). The small-slope limit sets P_B(0)=0. Thus P_B(x)=−Δ_B ∫_0^x ρ(a)da, and u_B'=P_B/√(σ_B²−P_B²) near zero. The right-hand side is analytic because σ_B is positive and P_B vanishes at the tip. Analytic integration extends the graph. This proves the claim.

Example: λ_i=1, σ_ij as in the main theorem, ρ=1, Π=(0,−1,−1,0), so (Δ_1,Δ_2,Δ_3)=(1,0,−1). The ordered pressure hypothesis is nontrivial and includes some genuinely different intermediate pressures. This does not claim global existence or minimality of any preselected branch pattern, or unrestricted pressure order.
