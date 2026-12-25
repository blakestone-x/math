# Aaronson full-rank perturbation finite joint-law TV theorem: author-local fresh wrapper PASS, December 25, 2026

Existing reviewed v4 source SHA256 5b146d49b1e8415a4aecc8105e04f27ed85b8ddcb59debc2808776823a4a5a1e §8 proves lower D_q−2e(q−1)/q. New formal dependent module proves the exact finite probability component with a strengthening. Let L=q−(q−1)e, d=e(q−1)/q. A-first and B-second local kernels A(b,h,a) and B(h,j,b) are nonnegative, sum_h A=1 and sum_j B=1. Initial distribution uniform q^-2, and A-first diagonal masses force sum_a A(b,b,a)=L. B-second final uniformity forces sum_b (if h=b then L else e) B(h,j,b)=1. Derived dominant conditional cap B(b,j,b)≤1/L; A diagonal entries ≤1 by stochasticity. For matching outputs h=b, overlap vs unperturbed reference is min(1/q,A B)/q². Since 0≤AB≤1/L and L≤q, min(1/q,AB)≥(L/q)AB. Sum over a,j,b, use first diagonal sum L and second row sum1; total overlap≥(L/q)^2. Thus TV(reference, perturbedAB)≤1−(L/q)^2=2d−d². This is at least as strong as §8 coupling estimate, strictly improves it for e>0, q≥2. Triangle with exact base reverse joint-TV bound gives D_q−(2d−d²)≤TV(perturbedAB,BA) and in particular original D_q−2d≤TV. This is not a claim of sharp full-rank gap; the original qubit-specific result Section6 can remain sharper. Scope is actual finite probability tables under original Born-marginal hypotheses (uses only diagonal A masses and weighted final B marginals); quantum density matrices/Fourier and deriving those marginal assumptions remains prose. No independence beyond Markov kernel composition. New strengthened inequality requires independent reviewer/priority assessment before originality claims; Lean actual proof passed, not human peer review.

Official Lean 4.30.0-rc1 commit714601baf118066cbf3f282361339c6d06665b2a, Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Existing exact frozen base AaronsonCap.lean unchanged, new dependent source, standalone importer, exact two-module wrapper: fresh objects of BOTH modules compiled, source and CheckPerturbation EXIT0, all 23+8 source and 3 importer reports standard [propext, Classical.choice, Quot.sound]. No sorry/admit/custom axiom. Compiler used pinned existing dependency cache, no own proof object reuse in wrapper. No independent public-source replay yet; reserve that for a fresh reviewer.

Exact 3 new notes the corresponding research note export as corresponding names. Existing base and config notes the corresponding research note In the same formal package folder retain base and configuration and add AaronsonPerturbation.lean, CheckPerturbation.lean, build-perturbation.sh. SHA256:
```
543134b69ddf4ee87bac30325b5592108476e008ff4d86f735506fcdd3a8fa27  AaronsonCap.lean
4c17ed0eadd4a90112b30e3a4159900e1df314e1e7a15a79bf1d794b0667a5a8  AaronsonPerturbation.lean
7e3f0f6120f24e50eb189321f673e2f0700af79b0a4ae24bca08d13adb2ce05b  CheckPerturbation.lean
bd990c3fea4fb97d06daa65f6f11fe270d1b9ec36e129c1a1992e20efd2d91d5  build-perturbation.sh
1098ca8368e0db12138f33b070187e1f6527984ae0451a587b20e3e661f96a76  lean-toolchain
6a787562bc71dcbcee4480836685db3042446d89269cbe0cde88ef5633a4a280  lakefile.lean
81da166f668f55ae71dbc21eaecc1e533aaec9cb0f6e1d8f89147ccfdf0719f0  lake-manifest.json
```
Clean public source package from pinned toolchain/manifest: lake update, lake exe cache get, bash build-perturbation.sh. Author invocation:
```sh
ROOT=the local working directory
cd "$ROOT/aaronson-cap-lean-r4"
AARONSON_DEPS="$ROOT/simplex-pegden-cold/.lake/packages" LEAN_BIN="$ROOT/lean-4.30.0-rc1-linux/bin/lean" bash build-perturbation.sh
```
Objects and exact log:
```
c62504852ed1e3e51c363aaeff7e4974b0e6b8d0f33eb24e4a62bac0c4474914  the fresh proof directory
d734eb4abfc92c559305ae4d8ea523c6ba70f708c6f1948fa21ded8778830d99  the fresh proof directory
6d1720ef2320e1f70c16d9079a7bc69d407e53050842e43e2268bf571cdffe84  the fresh proof directory
8e6653e80c9876539a23c133337fa3dcb13f3afd5b94bd8c82b70560cce849d4  the fresh proof directory
b97b33d90aa91454fc082768aa485e3c447dec29c56d0b8b50028e4d613f4358  the fresh proof directory
```
Actual new declaration axiom reports and standalone importer proposition:
```
'AaronsonCap.perturbed_order_gap' depends on axioms: [propext, Classical.choice, Quot.sound]
'AaronsonCap.perturbedAB_mass' depends on axioms: [propext, Classical.choice, Quot.sound]
'AaronsonCap.jointTV_triangle' depends on axioms: [propext, Classical.choice, Quot.sound]
'AaronsonCap.jointTV_symm' depends on axioms: [propext, Classical.choice, Quot.sound]
'AaronsonCap.dominant_probability_cap' depends on axioms: [propext, Classical.choice, Quot.sound]
'AaronsonCap.product_overlap_lower' depends on axioms: [propext, Classical.choice, Quot.sound]
'AaronsonCap.perturbed_reference_overlap' depends on axioms: [propext, Classical.choice, Quot.sound]
'AaronsonCap.perturbedAB_distance_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
EXIT0 AaronsonPerturbation
AaronsonCap.perturbed_order_gap (q : ℕ) [NeZero q] (hq : 2 ≤ q) (e : ℝ) (he0 : 0 ≤ e) (he1 : e < 1)
  (A B X R : ZMod q → ZMod q → ZMod q → ℝ) (ha : ∀ (b h a : ZMod q), 0 ≤ A b h a) (hb : ∀ (h j b : ZMod q), 0 ≤ B h j b)
  (hA : ∀ (b a : ZMod q), ∑ h, A b h a = 1) (hB : ∀ (h b : ZMod q), ∑ j, B h j b = 1)
  (hdiag : ∀ (b : ZMod q), ∑ a, A b b a = ↑q - (↑q - 1) * e)
  (hfinal : ∀ (h j : ZMod q), ∑ b, (if h = b then ↑q - (↑q - 1) * e else e) * B h j b = 1)
  (hx : ∀ (a j b : ZMod q), 0 ≤ X a j b) (hr : ∀ (j b a : ZMod q), 0 ≤ R j b a)
  (hsx : ∀ (a j : ZMod q), ∑ b, X a j b = 1) (hsr : ∀ (j a : ZMod q), ∑ b, R j b a = 1) :
  have D := 1 - (↑q.sqrt / ↑q + (1 - ↑q.sqrt / √↑q) ^ 2);
  have d := e * (↑q - 1) / ↑q;
  D - (2 * d - d ^ 2) ≤ AaronsonCap.jointTV q (AaronsonCap.perturbedAB q A B) (AaronsonCap.reverseJoint q X R) ∧
    D - 2 * d ≤ AaronsonCap.jointTV q (AaronsonCap.perturbedAB q A B) (AaronsonCap.reverseJoint q X R)
AaronsonCap.perturbedAB_distance_bound (q : ℕ) [NeZero q] (A B : ZMod q → ZMod q → ZMod q → ℝ) (L e : ℝ) (hL : 0 < L)
  (hLq : L ≤ ↑q) (he : 0 ≤ e) (ha : ∀ (b h a : ZMod q), 0 ≤ A b h a) (hb : ∀ (h j b : ZMod q), 0 ≤ B h j b)
  (hA : ∀ (b a : ZMod q), ∑ h, A b h a = 1) (hB : ∀ (h b : ZMod q), ∑ j, B h j b = 1)
  (hdiag : ∀ (b : ZMod q), ∑ a, A b b a = L) (hfinal : ∀ (h j : ZMod q), ∑ b, (if h = b then L else e) * B h j b = 1) :
  AaronsonCap.jointTV q (AaronsonCap.referenceJoint q) (AaronsonCap.perturbedAB q A B) ≤ 1 - (L / ↑q) ^ 2
AaronsonCap.dominant_probability_cap (q : ℕ) [NeZero q] (B : ZMod q → ZMod q → ZMod q → ℝ) (L e : ℝ) (hL : 0 < L)
  (he : 0 ≤ e) (hn : ∀ (h j b : ZMod q), 0 ≤ B h j b)
  (hfinal : ∀ (h j : ZMod q), ∑ b, (if h = b then L else e) * B h j b = 1) (b j : ZMod q) : B b j b ≤ 1 / L
'AaronsonCap.perturbed_order_gap' depends on axioms: [propext, Classical.choice, Quot.sound]
'AaronsonCap.perturbedAB_distance_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'AaronsonCap.dominant_probability_cap' depends on axioms: [propext, Classical.choice, Quot.sound]
PASS proof modules and standalone importer; logs and objects the fresh proof directory
```
