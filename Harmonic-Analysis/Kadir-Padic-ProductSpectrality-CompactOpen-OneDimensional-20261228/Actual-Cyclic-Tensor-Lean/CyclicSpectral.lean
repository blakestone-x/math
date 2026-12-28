import Mathlib.Combinatorics.SimpleGraph.Coloring.VertexColoring
import Mathlib.Data.Nat.ModEq
import Mathlib.Data.Fin.Basic
import Mathlib.Data.Fintype.Card
import Mathlib.Data.List.Count
import Mathlib.Tactic
import Mathlib.Analysis.InnerProductSpace.TensorProduct
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots

namespace PrimePowerColor
def adj (p : ℕ) : List Bool → ℕ → ℕ → Prop
  | [], _, _ => False
  | b :: bs, x, y => (b = true ∧ x % p ≠ y % p) ∨
      (x % p = y % p ∧ adj p bs (x/p) (y/p))

def colors (p : ℕ) : List Bool → ℕ
  | [] => 1
  | b :: bs => if b then p * colors p bs else colors p bs

def code (p : ℕ) : List Bool → ℕ → ℕ
  | [], _ => 0
  | b :: bs, x => if b then x % p + p * code p bs (x/p) else code p bs (x/p)

def lift (p : ℕ) : List Bool → ℕ → ℕ
  | [], _ => 0
  | b :: bs, c => if b then c % p + p * lift p bs (c/p) else p * lift p bs c

theorem colors_count (p : ℕ) (bs : List Bool) :
    colors p bs = p ^ bs.count true := by
  induction bs with
  | nil => simp [colors]
  | cons b bs ih => cases b <;> simp [colors, ih, pow_succ, Nat.mul_comm]

theorem code_bound {p : ℕ} (hp : 0<p) (bs : List Bool) (x : ℕ) :
    code p bs x < colors p bs := by
  induction bs generalizing x with
  | nil => simp [code, colors]
  | cons b bs ih =>
    cases b
    · simpa [code, colors] using ih (x/p)
    · simp [code, colors]
      have h₁ := Nat.mod_lt x hp
      have h₂ := Nat.succ_le_of_lt (ih (x/p))
      have h₃ := Nat.mul_le_mul_left p h₂
      rw [Nat.mul_succ] at h₃
      omega

theorem lift_bound {p : ℕ} (hp : 0<p) (bs : List Bool) (c : ℕ) :
    lift p bs c < p ^ bs.length := by
  induction bs generalizing c with
  | nil => simp [lift]
  | cons b bs ih =>
    cases b
    · simp [lift, pow_succ]
      have h := Nat.mul_lt_mul_of_pos_left (ih c) hp
      simpa [Nat.mul_comm] using h
    · simp [lift, pow_succ]
      have h₁ := Nat.mod_lt c hp
      have h₂ := Nat.succ_le_of_lt (ih (c/p))
      have h₃ := Nat.mul_le_mul_left p h₂
      rw [Nat.mul_succ] at h₃
      rw [Nat.mul_comm (p ^ bs.length)]
      omega

theorem code_lift {p : ℕ} (hp : 0<p) (bs : List Bool) (c : ℕ)
    (hc : c < colors p bs) : code p bs (lift p bs c) = c := by
  induction bs generalizing c with
  | nil => simp [colors] at hc; simp [code]; omega
  | cons b bs ih =>
    cases b
    · simp [colors] at hc
      simp [code,lift, Nat.mul_div_cancel_left _ hp, ih c hc]
    · simp [colors] at hc
      have hd : c/p < colors p bs := (Nat.div_lt_iff_lt_mul hp).2 (by simpa [Nat.mul_comm] using hc)
      simp [code,lift, Nat.add_mul_div_left _ _ hp, Nat.div_eq_of_lt (Nat.mod_lt c hp),
        Nat.add_mul_mod_self_left, ih _ hd, Nat.mod_add_div]

theorem adj_ne_code {p : ℕ} (hp : 0<p) (bs : List Bool) (x y : ℕ)
    (h : adj p bs x y) : code p bs x ≠ code p bs y := by
  induction bs generalizing x y with
  | nil => exact False.elim h
  | cons b bs ih =>
    intro he
    simp only [adj] at h
    cases b
    · simp [code] at he
      exact h.elim (fun h => by cases h.1) (fun h => ih _ _ h.2 he)
    · simp [code] at he
      have hm := congrArg (fun a => a % p) he
      have hd := congrArg (fun a => a / p) he
      simp [Nat.add_mul_mod_self_left] at hm
      simp [Nat.add_mul_div_left _ _ hp, Nat.div_eq_of_lt (Nat.mod_lt x hp), Nat.div_eq_of_lt (Nat.mod_lt y hp)] at hd
      exact h.elim (fun h => h.2 hm) (fun h => ih _ _ h.2 hd)

theorem lift_adj {p : ℕ} (hp : 0<p) (bs : List Bool) (c d : ℕ)
    (hc : c < colors p bs) (hd : d < colors p bs) (hne : c ≠ d) :
    adj p bs (lift p bs c) (lift p bs d) := by
  induction bs generalizing c d with
  | nil => simp [colors] at hc hd; omega
  | cons b bs ih =>
    cases b
    · simp [colors] at hc hd
      simp [lift, adj, Nat.mul_div_cancel_left _ hp, ih _ _ hc hd hne]
    · simp [colors] at hc hd
      have hc' : c/p < colors p bs := (Nat.div_lt_iff_lt_mul hp).2 (by simpa [Nat.mul_comm] using hc)
      have hd' : d/p < colors p bs := (Nat.div_lt_iff_lt_mul hp).2 (by simpa [Nat.mul_comm] using hd)
      simp [lift, adj, Nat.add_mul_mod_self_left, Nat.add_mul_div_left _ _ hp,
        Nat.div_eq_of_lt (Nat.mod_lt c hp), Nat.div_eq_of_lt (Nat.mod_lt d hp)]
      by_cases h : c%p = d%p
      · right
        refine ⟨h, ih _ _ hc' hd' ?_⟩
        intro he
        apply hne
        rw [← Nat.mod_add_div c p, ← Nat.mod_add_div d p, h, he]
      · exact Or.inl h

theorem mod_layer_eq {p : ℕ} (r x y : ℕ) :
    x % p^(r+1) = y % p^(r+1) ↔
      x%p = y%p ∧ (x/p)%p^r = (y/p)%p^r := by
  rw [pow_succ, Nat.mul_comm (p^r)]
  constructor
  · intro h
    exact ⟨by simpa [Nat.mod_mul_right_mod] using congrArg (fun a => a%p) h,
      by simpa [Nat.mod_mul_right_div_self] using congrArg (fun a => a/p) h⟩
  · rintro ⟨h₁,h₂⟩
    rw [Nat.mod_mul, Nat.mod_mul, h₁,h₂]

theorem adj_mod_layers {p : ℕ} (bs : List Bool) (x y : ℕ) :
    adj p bs x y ↔ ∃ r : ℕ, bs[r]? = some true ∧
      x % p^r = y % p^r ∧ x % p^(r+1) ≠ y % p^(r+1) := by
  induction bs generalizing x y with
  | nil => simp [adj]
  | cons b bs ih =>
    simp only [adj]
    rw [ih]
    constructor
    · rintro (⟨hb, h⟩ | ⟨hm, r, hr, h₁, h₂⟩)
      · exact ⟨0, by simpa, by simp [Nat.mod_one], by simpa using h⟩
      · refine ⟨r+1, by simpa using hr, (mod_layer_eq r x y).2 ⟨hm,h₁⟩, ?_⟩
        intro he
        exact h₂ ((mod_layer_eq (r+1) x y).1 he).2
    · rintro ⟨r, hr,h₁,h₂⟩
      cases r with
      | zero => left; exact ⟨by simpa using hr, by simpa using h₂⟩
      | succ r =>
        right
        obtain ⟨hm, hd⟩ := (mod_layer_eq r x y).1 h₁
        exact ⟨hm, r, by simpa using hr, hd, fun he => h₂ ((mod_layer_eq (r+1) x y).2 ⟨hm,he⟩)⟩

theorem adj_symm (p : ℕ) (bs : List Bool) (x y : ℕ) :
    adj p bs x y → adj p bs y x := by
  rw [adj_mod_layers,adj_mod_layers]
  rintro ⟨r,h,h₁,h₂⟩
  exact ⟨r,h,h₁.symm,Ne.symm h₂⟩

theorem adj_irrefl (p : ℕ) (bs : List Bool) (x : ℕ) : ¬ adj p bs x x := by
  rw [adj_mod_layers]
  simp

def graph (p : ℕ) (bs : List Bool) : SimpleGraph (Fin (p ^ bs.length)) where
  Adj x y := adj p bs x.val y.val
  symm := fun {x y} h => adj_symm p bs x.val y.val h
  loopless := ⟨fun x => adj_irrefl p bs x.val⟩

def colorFin {p : ℕ} (hp : 0<p) (bs : List Bool) (x : Fin (p^bs.length)) :
    Fin (colors p bs) := ⟨code p bs x, code_bound hp bs x⟩

def liftFin {p : ℕ} (hp : 0<p) (bs : List Bool) (c : Fin (colors p bs)) :
    Fin (p^bs.length) := ⟨lift p bs c, lift_bound hp bs c⟩

theorem color_lift_fin {p : ℕ} (hp : 0<p) (bs : List Bool) (c : Fin (colors p bs)) :
    colorFin hp bs (liftFin hp bs c) = c := Fin.ext (code_lift hp bs c c.isLt)

theorem liftFin_injective {p : ℕ} (hp : 0<p) (bs : List Bool) :
    Function.Injective (liftFin hp bs) := by
  intro c d h
  simpa only [color_lift_fin] using congrArg (colorFin hp bs) h

theorem graph_colorable {p : ℕ} (hp : 0<p) (bs : List Bool) :
    (graph p bs).Colorable (colors p bs) :=
  ⟨SimpleGraph.Coloring.mk (colorFin hp bs) fun h h' =>
    adj_ne_code hp bs _ _ h (congrArg Fin.val h')⟩

theorem graph_clique {p : ℕ} (hp : 0<p) (bs : List Bool) :
    ∃ C : Finset (Fin (p^bs.length)), (graph p bs).IsNClique (colors p bs) C := by
  classical
  refine ⟨Finset.univ.map ⟨liftFin hp bs, liftFin_injective hp bs⟩, ?_⟩
  rw [SimpleGraph.isNClique_iff]
  constructor
  · intro x hx y hy hne
    obtain ⟨c,_,rfl⟩ := Finset.mem_map.mp hx
    obtain ⟨d,_,rfl⟩ := Finset.mem_map.mp hy
    exact lift_adj hp bs c d c.isLt d.isLt (fun h => hne (congrArg (liftFin hp bs) (Fin.ext h)))
  · simp

theorem exact_clique_chromatic {p : ℕ} (hp : 0<p) (bs : List Bool) :
    (graph p bs).cliqueNum = p^bs.count true ∧
    (graph p bs).chromaticNumber = (p^bs.count true : ℕ) := by
  rw [← colors_count p bs]
  obtain ⟨C,hC⟩ := graph_clique hp bs
  rw [SimpleGraph.isNClique_iff] at hC
  have h₁ : colors p bs ≤ (graph p bs).cliqueNum := hC.2 ▸ hC.1.card_le_cliqueNum
  have h₂ := (graph p bs).cliqueNum_le_chromaticNumber
  have h₃ := (graph_colorable hp bs).chromaticNumber_le
  have h₄ : (graph p bs).cliqueNum ≤ colors p bs := by exact_mod_cast le_trans h₂ h₃
  exact ⟨le_antisymm h₄ h₁, le_antisymm h₃ (le_trans (by exact_mod_cast h₁) h₂)⟩

end PrimePowerColor

open scoped TensorProduct InnerProductSpace BigOperators

namespace TensorColor
variable {H K : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
  [NormedAddCommGroup K] [InnerProductSpace ℂ K]
  [FiniteDimensional ℂ H] [FiniteDimensional ℂ K]
variable {X I : Type*} [Fintype X] [Fintype I]
variable (x : X → H)

noncomputable def orthGraph : SimpleGraph X where
  Adj a b := a ≠ b ∧ ⟪x a,x b⟫_ℂ = 0
  symm := fun {a b} h => ⟨h.1.symm, by rw [← inner_conj_symm, h.2]; simp⟩
  loopless := ⟨fun a h => h.1 rfl⟩

omit [FiniteDimensional ℂ H] [Fintype X] in
theorem orth_clique {m : ℕ} {A : Finset X}
    (hA : (orthGraph x).IsNClique m A) (hx : ∀ a, ‖x a‖ = 1) :
    Orthonormal ℂ (fun a : A => x a.val) := by
  classical
  rw [orthonormal_iff_ite]
  intro a b
  split_ifs with h
  · subst b
    simp [inner_self_eq_norm_sq_to_K, hx]
  · exact (hA.1 a.property b.property (fun he => h (Subtype.ext he))).2

omit [Fintype X] in
theorem clique_dim {m : ℕ} {A : Finset X}
    (hA : (orthGraph x).IsNClique m A) (hx : ∀ a, ‖x a‖ = 1) :
    m ≤ Module.finrank ℂ H := by
  classical
  have h := (orth_clique x hA hx).linearIndependent.fintype_card_le_finrank
  simpa [hA.2] using h

omit [FiniteDimensional ℂ H] [FiniteDimensional ℂ K] [Fintype X] [Fintype I] in
theorem fiber_orthonormal {c : ℕ} (code : (orthGraph x).Coloring (Fin c))
    (f : I → X) (y : I → K) (hx : ∀ a, ‖x a‖ = 1) (hy : ∀ i, ‖y i‖ = 1)
    (hb : Orthonormal ℂ (fun i => x (f i) ⊗ₜ[ℂ] y i)) (k : Fin c) :
    Orthonormal ℂ (fun i : {i : I // code (f i) = k} => y i.val) := by
  classical
  rw [orthonormal_iff_ite] at hb ⊢
  intro i j
  split_ifs with he
  · subst j
    simp [inner_self_eq_norm_sq_to_K, hy]
  · have hprod := hb i.val j.val
    rw [if_neg (fun h => he (Subtype.ext h)), TensorProduct.inner_tmul] at hprod
    refine (mul_eq_zero.mp hprod).resolve_left ?_
    intro hz
    by_cases hh : f i.val = f j.val
    · rw [hh,inner_self_eq_norm_sq_to_K,hx] at hz
      norm_num at hz
    · exact code.valid (show (orthGraph x).Adj (f i.val) (f j.val) from ⟨hh,hz⟩)
        (i.property.trans j.property.symm)

omit [FiniteDimensional ℂ H] [Fintype X] in
theorem fiber_card_le {c : ℕ} (code : (orthGraph x).Coloring (Fin c))
    (f : I → X) (y : I → K) (hx : ∀ a, ‖x a‖ = 1) (hy : ∀ i, ‖y i‖ = 1)
    (hb : Orthonormal ℂ (fun i => x (f i) ⊗ₜ[ℂ] y i)) (k : Fin c) :
    Fintype.card {i : I // code (f i) = k} ≤ Module.finrank ℂ K := by
  exact (fiber_orthonormal x code f y hx hy hb k).linearIndependent.fintype_card_le_finrank

omit [Fintype X] in
theorem finite_tensor_factor {c : ℕ} (code : (orthGraph x).Coloring (Fin c))
    (A : Finset X) (hA : (orthGraph x).IsNClique c A)
    (f : I → X) (y : I → K) (hx : ∀ a, ‖x a‖ = 1) (hy : ∀ i, ‖y i‖ = 1)
    (B : OrthonormalBasis I ℂ (H ⊗[ℂ] K))
    (hB : ∀ i, B i = x (f i) ⊗ₜ[ℂ] y i)
    (hK : 0 < Module.finrank ℂ K) :
    c = Module.finrank ℂ H ∧
    ∃ bH : OrthonormalBasis A ℂ H,
    (∀ a : A, bH a = x a.val) ∧
    ∀ k : Fin c, ∃ bK : OrthonormalBasis {i : I // code (f i) = k} ℂ K,
      ∀ i, bK i = y i.val := by
  classical
  let F : Fin c → ℕ := fun k => Fintype.card {i : I // code (f i) = k}
  have hb : Orthonormal ℂ (fun i => x (f i) ⊗ₜ[ℂ] y i) := by
    rw [← funext hB]
    exact B.orthonormal
  have hsum : (∑ k, F k) = Module.finrank ℂ H * Module.finrank ℂ K := by
    have he := Finset.card_eq_sum_card_fiberwise
      (f := fun i : I => code (f i)) (s := Finset.univ) (t := Finset.univ)
      (by intro i _; exact Finset.mem_univ _ : Set.MapsTo (fun i : I => code (f i)) ↑(Finset.univ : Finset I) ↑(Finset.univ : Finset (Fin c)))
    rw [← Module.finrank_tensorProduct, Module.finrank_eq_card_basis B.toBasis]
    simpa [F, Fintype.card_subtype] using he.symm
  have hle (k : Fin c) : F k ≤ Module.finrank ℂ K := fiber_card_le x code f y hx hy hb k
  have hbound := Finset.sum_le_sum (s := (Finset.univ : Finset (Fin c))) (fun k _ => hle k)
  rw [hsum] at hbound
  simp at hbound
  have hc : c = Module.finrank ℂ H :=
    le_antisymm (clique_dim x hA hx) ((Nat.mul_le_mul_right_iff hK).mp hbound)
  have hf (k : Fin c) : F k = Module.finrank ℂ K := by
    have hs : (∑ j : Fin c, F j) = ∑ _ : Fin c, Module.finrank ℂ K := by
      rw [hsum]; simp [hc]
    exact (Finset.sum_eq_sum_iff_of_le (fun j _ => hle j)).mp hs k (Finset.mem_univ k)
  refine ⟨hc, ?_⟩
  have hAcard : Module.finrank ℂ H = Fintype.card A := by simpa [hA.2] using hc.symm
  obtain ⟨bH, hbH⟩ := Orthonormal.exists_orthonormalBasis_extension_of_card_eq
    (v := fun a : A => x a.val) (s := Set.univ) hAcard (by
      simpa [Set.restrict] using (orth_clique x hA hx).comp (fun a : (Set.univ : Set A) => a.val) Subtype.val_injective)
  refine ⟨bH, fun a => hbH a (Set.mem_univ a), ?_⟩
  intro k
  obtain ⟨bK,hbK⟩ := Orthonormal.exists_orthonormalBasis_extension_of_card_eq
    (v := fun i : {i : I // code (f i) = k} => y i.val) (s := Set.univ)
    (hf k).symm (by simpa [Set.restrict] using
      (fiber_orthonormal x code f y hx hy hb k).comp (fun a : (Set.univ : Set {i : I // code (f i) = k}) => a.val) Subtype.val_injective)
  exact ⟨bK,fun i => hbK i (Set.mem_univ i)⟩

end TensorColor

open Polynomial
namespace CycloLayers

theorem primitive_zero_iff {m : ℕ} (hm : 0<m) {a b : ℂ}
    (ha : IsPrimitiveRoot a m) (hb : IsPrimitiveRoot b m) (P : ℚ[X]) :
    aeval a P = 0 ↔ aeval b P = 0 := by
  constructor
  · intro h
    have hd := minpoly.dvd ℚ a h
    rw [← cyclotomic_eq_minpoly_rat ha hm] at hd
    exact aeval_eq_zero_of_dvd_aeval_eq_zero hd (by rw [cyclotomic_eq_minpoly_rat hb hm]; exact minpoly.aeval ℚ b)
  · intro h
    have hd := minpoly.dvd ℚ b h
    rw [← cyclotomic_eq_minpoly_rat hb hm] at hd
    exact aeval_eq_zero_of_dvd_aeval_eq_zero hd (by rw [cyclotomic_eq_minpoly_rat ha hm]; exact minpoly.aeval ℚ a)

theorem power_layer_root {p n r x y : ℕ} (hp : p.Prime) {z : ℂ}
    (hz : IsPrimitiveRoot z (p^n)) (hr : r<n) (hxy : x≤y)
    (he : x % p^r = y % p^r)
    (hne : x % p^(r+1) ≠ y % p^(r+1)) :
    IsPrimitiveRoot (z^(y-x)) (p^(n-r)) := by
  have hd : p^r ∣ y-x := (Nat.modEq_iff_dvd' hxy).mp he
  obtain ⟨k,hk⟩ := hd
  have hnd : ¬ p ∣ k := by
    rintro ⟨j,hj⟩
    apply hne
    apply (Nat.modEq_iff_dvd' hxy).mpr
    refine ⟨j, ?_⟩
    rw [hk,hj,pow_succ,mul_assoc]
  have hc := ((hp.coprime_iff_not_dvd).2 hnd).symm.pow_right (n-r)
  have hb : p^n = p^r * p^(n-r) := by rw [← pow_add]; congr 1; omega
  have ht := (hz.pow (pow_pos hp.pos _) hb).pow_of_coprime k hc
  rw [hk,pow_mul]
  exact ht

theorem first_mod_layer {p n x y : ℕ}
    (hx : x < p^n) (hy : y < p^n) (hne : x ≠ y) :
    ∃ r : ℕ, r<n ∧ x % p^r = y % p^r ∧ x % p^(r+1) ≠ y % p^(r+1) := by
  have h : ∃ s : ℕ, x % p^s ≠ y % p^s :=
    ⟨n, by simpa [Nat.mod_eq_of_lt hx, Nat.mod_eq_of_lt hy] using hne⟩
  have hs := Nat.find_spec h
  have hs_le := Nat.find_min' h (show x % p^n ≠ y % p^n by simpa [Nat.mod_eq_of_lt hx, Nat.mod_eq_of_lt hy] using hne)
  have hs_pos : 0 < Nat.find h := by
    by_contra hn
    have he : Nat.find h = 0 := by omega
    simp [he, Nat.mod_one] at hs
  refine ⟨Nat.find h - 1, by omega, ?_, ?_⟩
  · exact not_not.mp (Nat.find_min h (by omega))
  · have he : Nat.find h - 1 + 1 = Nat.find h := by omega
    rwa [he]

theorem mask_layer {p n r x y : ℕ} (hp : p.Prime) {z : ℂ}
    (hz : IsPrimitiveRoot z (p^n)) (hr : r<n) (hxy : x≤y)
    (he : x % p^r = y % p^r)
    (hne : x % p^(r+1) ≠ y % p^(r+1)) (P : ℚ[X]) :
    aeval (z^(y-x)) P = 0 ↔ aeval (z^(p^r)) P = 0 := by
  apply primitive_zero_iff (pow_pos hp.pos (n-r)) (power_layer_root hp hz hr hxy he hne)
  apply hz.pow (pow_pos hp.pos n)
  rw [← pow_add]; congr 1; omega
open scoped BigOperators InnerProductSpace
noncomputable def mask {M : ℕ} (A : Finset (Fin M)) : ℚ[X] := ∑ a ∈ A, X^a.val

theorem mask_eval {M : ℕ} (A : Finset (Fin M)) (z : ℂ) :
    aeval z (mask A) = ∑ a ∈ A,z^a.val := by simp [mask]

def charVec {M : ℕ} (A : Finset (Fin M)) (z : ℂ) (x : ℕ) :
    EuclideanSpace ℂ A := WithLp.toLp 2 (fun a => z^(x*a.val.val))

theorem norm_root {M : ℕ} (hM : 0<M) {z : ℂ} (hz : IsPrimitiveRoot z M) :
    ‖z‖=1 := by
  have h := congrArg norm hz.pow_eq_one
  rw [norm_pow,norm_one] at h
  exact ((pow_left_inj₀ (norm_nonneg z) zero_le_one (by omega : M ≠ 0)).1) (by simpa using h)

theorem inner_charVec {M : ℕ} (A : Finset (Fin M)) {z : ℂ}
    (hz : ‖z‖=1) {x y : ℕ} (hxy : x≤y) :
    ⟪charVec A z x, charVec A z y⟫_ℂ = aeval (z^(y-x)) (mask A) := by
  rw [PiLp.inner_apply,mask_eval, ← Finset.sum_attach A (fun a : Fin M => (z^(y-x))^a.val)]
  refine Finset.sum_congr rfl ?_
  intro a ha
  rw [RCLike.inner_apply']
  change (starRingEnd ℂ) (z^(x*a.val.val)) * z^(y*a.val.val) = (z^(y-x))^a.val.val
  have hmul : z * (starRingEnd ℂ) z = 1 := by
    rw [Complex.mul_conj,Complex.normSq_eq_norm_sq,hz]; norm_num
  have he : y*a.val.val = x*a.val.val + (y-x)*a.val.val := by
    rw [← Nat.add_mul,Nat.add_sub_of_le hxy]
  rw [he,pow_add,← mul_assoc,mul_comm ((starRingEnd ℂ) (z^(x*a.val.val))),map_pow,
    ← mul_pow,hmul,one_pow,one_mul,pow_mul]
end CycloLayers

namespace CyclicMask
open scoped BigOperators InnerProductSpace TensorProduct
open Polynomial PrimePowerColor TensorColor CycloLayers

noncomputable def unitChar {M : ℕ} (A : Finset (Fin M)) (z : ℂ) (x : Fin M) :
    EuclideanSpace ℂ A := ((Real.sqrt (A.card : ℝ) : ℂ)⁻¹ : ℂ) • charVec A z x

theorem char_norm_sq {M : ℕ} (A : Finset (Fin M)) {z : ℂ} (hz : ‖z‖=1) (x : Fin M) :
    ‖charVec A z x‖^2 = (A.card : ℝ) := by
  have h := inner_charVec A hz (le_refl x.val)
  rw [inner_self_eq_norm_sq_to_K] at h
  simp [mask_eval] at h
  exact_mod_cast h

theorem unitChar_norm {M : ℕ} (A : Finset (Fin M)) (hA : 0<A.card)
    {z : ℂ} (hz : ‖z‖=1) (x : Fin M) : ‖unitChar A z x‖ = 1 := by
  have h := char_norm_sq A hz x
  have h₁ : ‖charVec A z x‖ = Real.sqrt (A.card : ℝ) := by
    rw [← h,Real.sqrt_sq (norm_nonneg _)]
  have hs : 0 < Real.sqrt (A.card : ℝ) := Real.sqrt_pos.2 (by exact_mod_cast hA)
  simp [unitChar,norm_smul,h₁,abs_of_pos hs,ne_of_gt hs]

theorem unitChar_inner_zero {M : ℕ} (A : Finset (Fin M)) (hA : 0<A.card)
    {z : ℂ} (hz : ‖z‖=1) {x y : Fin M} (hxy : x.val≤y.val) :
    ⟪unitChar A z x,unitChar A z y⟫_ℂ=0 ↔ aeval (z^(y.val-x.val)) (mask A)=0 := by
  have hs : (Real.sqrt (A.card : ℝ) : ℂ) ≠ 0 := by exact_mod_cast (ne_of_gt (Real.sqrt_pos.2 (by exact_mod_cast hA)))
  have hi : ((Real.sqrt (A.card : ℝ) : ℂ)⁻¹ : ℂ) ≠ 0 := inv_ne_zero hs
  simp only [unitChar,inner_smul_left,inner_smul_right,inner_charVec A hz hxy]
  simp [mul_eq_zero,hi]

noncomputable def layers (p n : ℕ) (z : ℂ) (P : ℚ[X]) : List Bool := by
  classical
  exact List.ofFn (fun r : Fin n => decide (aeval (z^(p^r.val)) P=0))

theorem layers_length (p n : ℕ) (z : ℂ) (P : ℚ[X]) :
    (layers p n z P).length = n := by simp [layers]

theorem layers_get (p n : ℕ) (z : ℂ) (P : ℚ[X]) (r : ℕ) :
    (layers p n z P)[r]? = some true ↔ r<n ∧ aeval (z^(p^r)) P=0 := by
  classical
  simp only [layers,List.getElem?_ofFn]
  split_ifs with h
  · simp [h]
  · simp [h]

theorem char_graph_eq {p n : ℕ} (hp : p.Prime) {z : ℂ}
    (hz : IsPrimitiveRoot z (p^n)) (A : Finset (Fin (p^n))) (hA : 0<A.card) :
    ∀ x y : Fin (p^n), (orthGraph (unitChar A z)).Adj x y ↔
      adj p (layers p n z (mask A)) x.val y.val := by
  have h (x y : Fin (p^n)) (hxy : x.val≤y.val) :
      (orthGraph (unitChar A z)).Adj x y ↔ adj p (layers p n z (mask A)) x.val y.val := by
    rw [adj_mod_layers]
    constructor
    · intro hadj
      obtain ⟨hne, hzero⟩ := hadj
      obtain ⟨r,hr,h₁,h₂⟩ := first_mod_layer x.isLt y.isLt (fun he => hne (Fin.ext he))
      refine ⟨r,(layers_get p n z _ r).2 ⟨hr,?_⟩,h₁,h₂⟩
      exact (mask_layer hp hz hr hxy h₁ h₂ _).mp
        ((unitChar_inner_zero A hA (norm_root (pow_pos hp.pos _) hz) hxy).mp hzero)
    · rintro ⟨r,hr,h₁,h₂⟩
      obtain ⟨hr',hmask⟩ := (layers_get p n z _ r).mp hr
      exact ⟨fun he => h₂ (by rw [he]),
        (unitChar_inner_zero A hA (norm_root (pow_pos hp.pos _) hz) hxy).mpr
          ((mask_layer hp hz hr' hxy h₁ h₂ _).mpr hmask)⟩
  intro x y
  by_cases hxy : x.val≤y.val
  · exact h x y hxy
  · have hyx := Nat.le_of_lt (Nat.lt_of_not_ge hxy)
    exact ⟨fun ha => adj_symm p _ _ _ ((h y x hyx).mp ha.symm),
      fun ha => ((h y x hyx).mpr (adj_symm p _ _ _ ha)).symm⟩

noncomputable def maskColoring {p n : ℕ} (hp : p.Prime) {z : ℂ}
    (hz : IsPrimitiveRoot z (p^n)) (A : Finset (Fin (p^n))) (hA : 0<A.card) :
    (orthGraph (unitChar A z)).Coloring (Fin (colors p (layers p n z (mask A)))) :=
  SimpleGraph.Coloring.mk
    (fun x => ⟨code p (layers p n z (mask A)) x.val,code_bound hp.pos _ _⟩)
    (fun {x y} h he => adj_ne_code hp.pos _ x.val y.val
      ((char_graph_eq hp hz A hA x y).mp h) (congrArg Fin.val he))

noncomputable def maskLift {p n : ℕ} (hp : p.Prime) (z : ℂ) (A : Finset (Fin (p^n))) :
    Fin (colors p (layers p n z (mask A))) ↪ Fin (p^n) where
  toFun c := ⟨lift p (layers p n z (mask A)) c.val, by
    simpa [layers_length] using lift_bound hp.pos (layers p n z (mask A)) c.val⟩
  inj' := fun c d he => by
    apply Fin.ext
    have hl := congrArg (fun a : Fin (p^n) => code p (layers p n z (mask A)) a.val) he
    simpa [code_lift hp.pos _ _ c.isLt,code_lift hp.pos _ _ d.isLt] using hl

theorem maskClique {p n : ℕ} (hp : p.Prime) {z : ℂ}
    (hz : IsPrimitiveRoot z (p^n)) (A : Finset (Fin (p^n))) (hA : 0<A.card) :
    (orthGraph (unitChar A z)).IsNClique (colors p (layers p n z (mask A)))
      (Finset.univ.map (maskLift hp z A)) := by
  classical
  rw [SimpleGraph.isNClique_iff]
  constructor
  · intro x hx y hy hne
    obtain ⟨c,_,rfl⟩ := Finset.mem_map.mp hx
    obtain ⟨d,_,rfl⟩ := Finset.mem_map.mp hy
    apply (char_graph_eq hp hz A hA _ _).mpr
    exact lift_adj hp.pos _ _ _ c.isLt d.isLt
      (fun he => hne (congrArg (maskLift hp z A) (Fin.ext he)))
  · simp

theorem exact_mask_clique_chromatic {p n : ℕ} (hp : p.Prime) {z : ℂ}
    (hz : IsPrimitiveRoot z (p^n)) (A : Finset (Fin (p^n))) (hA : 0<A.card) :
    let j := (layers p n z (mask A)).count true
    (orthGraph (unitChar A z)).cliqueNum = p^j ∧
      (orthGraph (unitChar A z)).chromaticNumber = (p^j : ℕ) := by
  dsimp
  rw [← colors_count p _]
  let G := orthGraph (unitChar A z)
  let c := colors p (layers p n z (mask A))
  have hC := maskClique hp hz A hA
  rw [SimpleGraph.isNClique_iff] at hC
  have h₁ : c ≤ G.cliqueNum := by
    change colors p (layers p n z (mask A)) ≤ G.cliqueNum
    rw [← hC.2]
    exact hC.1.card_le_cliqueNum
  have h₂ := G.cliqueNum_le_chromaticNumber
  have h₃ : G.chromaticNumber ≤ c :=
    (show G.Colorable c from ⟨maskColoring hp hz A hA⟩).chromaticNumber_le
  have h₄ : G.cliqueNum ≤ c := by exact_mod_cast le_trans h₂ h₃
  exact ⟨le_antisymm h₄ h₁,le_antisymm h₃ (le_trans (by exact_mod_cast h₁) h₂)⟩

theorem finite_cyclic_tensor_factor {p n : ℕ} (hp : p.Prime) {z : ℂ}
    (hz : IsPrimitiveRoot z (p^n)) (A : Finset (Fin (p^n))) (hA : 0<A.card)
    {K I : Type*} [NormedAddCommGroup K] [InnerProductSpace ℂ K]
    [FiniteDimensional ℂ K] [Fintype I]
    (f : I → Fin (p^n)) (y : I → K) (hy : ∀ i, ‖y i‖=1)
    (B : OrthonormalBasis I ℂ (EuclideanSpace ℂ A ⊗[ℂ] K))
    (hB : ∀ i, B i = unitChar A z (f i) ⊗ₜ[ℂ] y i)
    (hK : 0<Module.finrank ℂ K) :
    let j := (layers p n z (mask A)).count true
    let C := Finset.univ.map (maskLift hp z A)
    A.card = p^j ∧ ∃ bH : OrthonormalBasis C ℂ (EuclideanSpace ℂ A),
      (∀ a : C, bH a = unitChar A z a.val) ∧
      ∀ k : Fin (colors p (layers p n z (mask A))),
        ∃ bK : OrthonormalBasis {i : I // maskColoring hp hz A hA (f i) = k} ℂ K,
          ∀ i, bK i = y i.val := by
  have h := finite_tensor_factor (unitChar A z) (maskColoring hp hz A hA) _
    (maskClique hp hz A hA) f y (unitChar_norm A hA (norm_root (pow_pos hp.pos _) hz)) hy B hB hK
  refine ⟨?_,h.2⟩
  simpa [colors_count] using h.1.symm

end CyclicMask

#print axioms PrimePowerColor.colors_count
#print axioms PrimePowerColor.code_bound
#print axioms PrimePowerColor.lift_bound
#print axioms PrimePowerColor.code_lift
#print axioms PrimePowerColor.adj_ne_code
#print axioms PrimePowerColor.lift_adj
#print axioms PrimePowerColor.mod_layer_eq
#print axioms PrimePowerColor.adj_mod_layers
#print axioms PrimePowerColor.adj_symm
#print axioms PrimePowerColor.adj_irrefl
#print axioms PrimePowerColor.color_lift_fin
#print axioms PrimePowerColor.liftFin_injective
#print axioms PrimePowerColor.graph_colorable
#print axioms PrimePowerColor.graph_clique
#print axioms PrimePowerColor.exact_clique_chromatic
#print axioms TensorColor.orth_clique
#print axioms TensorColor.clique_dim
#print axioms TensorColor.fiber_orthonormal
#print axioms TensorColor.fiber_card_le
#print axioms TensorColor.finite_tensor_factor
#print axioms CycloLayers.primitive_zero_iff
#print axioms CycloLayers.power_layer_root
#print axioms CycloLayers.first_mod_layer
#print axioms CycloLayers.mask_layer
#print axioms CycloLayers.mask_eval
#print axioms CycloLayers.norm_root
#print axioms CycloLayers.inner_charVec
#print axioms CyclicMask.char_norm_sq
#print axioms CyclicMask.unitChar_norm
#print axioms CyclicMask.unitChar_inner_zero
#print axioms CyclicMask.layers_length
#print axioms CyclicMask.layers_get
#print axioms CyclicMask.char_graph_eq
#print axioms CyclicMask.maskClique
#print axioms CyclicMask.exact_mask_clique_chromatic
#print axioms CyclicMask.finite_cyclic_tensor_factor
