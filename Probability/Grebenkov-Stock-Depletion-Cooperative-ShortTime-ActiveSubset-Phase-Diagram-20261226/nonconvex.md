# Grebenkov cooperative depletion: all bounded smooth whole-boundary domains log law

**Status:** Independent internal mathematical audits passed. External expert review and novelty remain provisional. Frozen pre-publication proof SHA256: `525ea86c52e7a73796c7fa620a5c8ea0e683d59a382113a0175b96202a4d052f`. 


Addendum to exact parent source SHA f2bd56ef7136ee35e4bd9e68d95aedd037a0b03775334e70ac534c5930bca6c9, where §§1–4 give sharp flat asymptotics and §5 gives smooth bounded convex whole-boundary logarithmic law. Here the latter holds without convexity: let Ω be any bounded connected open domain with compact C² boundary (or interval in d=1), all ∂Ω stock, normal Skorokhod reflection, finite N independent particles with D_i>0 and starts x_i∈closure Ω, δ_i=dist(x_i,∂Ω). For all ℓ>0 fixed,
 lim_{t↓0} t log P(Σ L_i(t)>ℓ)=−min_{S≠∅}(ℓ+Σ_{i∈S}δ_i)^2/(4Σ_{i∈S}D_i).
Same for ≥ threshold. This proves the exponential CDF (not density) part of source Eq23 for whole-boundary stock in all bounded C² geometries, and exact multiparticle correction of Eq25 in that class. Partial stock and unbounded curved boundaries not claimed here.

The parent proof §5.1 upper requires only a smooth distance approximation coinciding with signed inward distance near boundary (collar available by compact C²). The nearest boundary point z to x has the segment [x,z) inside Ω when δ>0 since open ball B(x,δ)⊂Ω; direction v=(z−x)/δ is outward normal by local nearest-point first-order condition, with outward rather than inward sign because the segment approaches from inside. When δ=0 choose any unique normal at x. Thus the same deterministic path ξ approaching z normally and staying there with regulator L^*=(s(δ+l')−δ)_+ for s∈[0,1] is valid without convexity. We only replace the convex comparison in §5.2.

For z∈∂Ω and y∈closure Ω, there exists a uniform C<∞ with
 (y−z)·n(z)≥−C|y−z|²,                                    (1)
where n is inward unit normal. Indeed in a sufficiently small common tubular neighborhood the signed inward distance g is C² with bounded Hessian; for |y−z| smaller than collar radius the segment lies in the tubular neighborhood, g(y)≥0=g(z), and Taylor gives (1). For farther y,z use the elementary bound ≥−|y−z|≥−C|y−z|² with larger C. This applies simultaneously to both particles' boundary reflection supports.

As in parent §5.2 work under tilted law on scaled interval with constant driving velocity h'=(δ+l')v and noise √(2Dt). Write U_s=|X_s−ξ_s|², A_s=2C(L_s+L^*_s), and note U_0=0. By Itô and (1),
 dU_s ≤2Ddt ds+2√(2Dt)(X_s−ξ_s)·dW_s+U_s dA_s,
where d in 2Ddt is dimension, t the small time parameter (equivalently drift bound 2D·dimension·t). This notation means inequality of finite variation parts, identical martingale part. Define Z_s=e^(−A_s)U_s. Product formula (A finite variation continuous) gives
 Z_s≤2D·dimension·t+2√(2Dt)∫_0^s e^(−A_r)(X_r−ξ_r)·dW_r.
The squared Euclidean integrand is e^(−2A_r)U_r≤Z_r. BDG, Cauchy–Schwarz and Young therefore yield E sup_{s≤1} Z_s ≤C_1 t+C_2√t (E sup Z)^1/2, and hence E sup Z≤C_3 t. Integrability automatic since Ω bounded and ξ in closure. All constants depend on geometry and D, not t.

To remove integrating factor, use the parent fixed smooth test f with inward derivative exactly1 at boundary. Its Itô identity under tilted law is
 L_1=f(X_1)−f(x)−∫∇f(X_s)·h'ds−Dt∫Δf ds−√(2Dt)∫∇f(X_s)dW.
All deterministic terms uniformly bounded for 0<t≤1; last term L²=O(t) by bounded gradient. Thus L_1 is tight (indeed uniformly bounded in L²), L^*_1=l' fixed and A_1 tight. For any M and η>0,
 P(sup U>η)≤P(A_1>M)+P(sup Z>ηe^(−M)).
Choose M sufficiently large uniformly for small t, then take t↓0; Markov bound C_3 t e^M/η drives second term to0. This proves uniform X→ξ in probability. Return to the same smooth f identity, deterministic chain rule and Girsanov lower-bound argument from parent; no further geometric dependence. Single-particle rate lim t log P(L_t>l)=−(δ+l)^2/(4D) for l>0 follows. Independent sum proof §5.3 unchanged, including correct zero-coordinate cost.

Source and prior scope identical to parent; proof uses standard uniform exterior sphere/hypomonotonicity normal geometry, not a novel reflected SDE estimate. Pending independent review; no density equivalence claimed.
