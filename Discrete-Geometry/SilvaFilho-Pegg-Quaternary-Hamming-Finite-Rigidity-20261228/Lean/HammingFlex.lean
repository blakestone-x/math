import Mathlib.LinearAlgebra.ExteriorPower.Basis
import Mathlib.LinearAlgebra.Dual.Lemmas
import Mathlib.Algebra.Group.End
import Mathlib.Data.Nat.Choose.Vandermonde
import Mathlib.Algebra.BigOperators.Group.Finset.Powerset
import Mathlib.Tactic
open Finset Module
namespace HammingFlex
noncomputable section
open Classical
set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

variable {ι V : Type*} [DecidableEq ι] [AddCommGroup V] [Module ℝ V]

def starSkew (o : ι) (f : MultilinearMap ℝ (fun _ : ι => V) ℝ) : Prop :=
    ∀ i, i≠o → ∀ v : ι→V, f (v∘Equiv.swap o i) = -f v

theorem star_full_swap (o : ι) (f : MultilinearMap ℝ (fun _ : ι => V) ℝ)
    (h : starSkew o f) (i j : ι) (hij : i≠j) (v : ι→V) :
    f (v∘Equiv.swap i j) = -f v := by
  by_cases hi : i=o
  · subst i
    exact h j hij.symm v
  by_cases hj : j=o
  · subst j
    rw [Equiv.swap_comm]
    exact h i hi v
  have he : Equiv.swap o i * Equiv.swap o j * Equiv.swap o i = Equiv.swap i j := by
    rw [Equiv.swap_comm o j]
    exact Equiv.swap_mul_swap_mul_swap (x:=j) (y:=o) (z:=i) hj hij.symm
  have hv : (v∘Equiv.swap i j)=((v∘Equiv.swap o i)∘Equiv.swap o j)∘Equiv.swap o i := by
    funext k
    rw [← he]
    rfl
  rw [hv,h i hi,h j hj,h i hi]
  ring

theorem star_repeated_zero (o : ι) (f : MultilinearMap ℝ (fun _ : ι => V) ℝ)
    (h : starSkew o f) (v : ι→V) (i j : ι) (he : v i=v j) (hne : i≠j) : f v=0 := by
  have hv : v∘Equiv.swap i j=v := by
    funext k
    by_cases hi : k=i
    · subst k
      simp [Equiv.swap_apply_left,he]
    by_cases hj : k=j
    · subst k
      simp [Equiv.swap_apply_right,he]
    · simp [Equiv.swap_apply_of_ne_of_ne hi hj]
  have hh := star_full_swap o f h i j hne v
  rw [hv] at hh
  linarith

def starSubmodule (o : ι) : Submodule ℝ (MultilinearMap ℝ (fun _ : ι=>V) ℝ) where
  carrier := {f | starSkew o f}
  zero_mem' := by intro i hi v; simp
  add_mem' := by
    intro f g hf hg i hi v
    change starSkew o f at hf
    change starSkew o g at hg
    simp only [MultilinearMap.add_apply,hf i hi v,hg i hi v]
    ring
  smul_mem' := by
    intro c f hf i hi v
    change starSkew o f at hf
    simp only [MultilinearMap.smul_apply,hf i hi v,smul_eq_mul]
    ring

def starAlternatingEquiv (o : ι) :
    starSubmodule (V:=V) o ≃ₗ[ℝ] (V [⋀^ι]→ₗ[ℝ] ℝ) where
  toFun f := {toMultilinearMap := f.val
              map_eq_zero_of_eq' := fun v i j he hn => star_repeated_zero o f.val f.property v i j he hn}
  invFun f := ⟨f.toMultilinearMap,fun i hi v => f.map_swap v hi.symm⟩
  left_inv f := rfl
  right_inv f := by cases f; rfl
  map_add' f g := by ext v; rfl
  map_smul' c f := by ext v; rfl

theorem alternating_dimension (s k : ℕ) :
    Module.finrank ℝ ((Fin s→ℝ) [⋀^Fin k]→ₗ[ℝ] ℝ)=s.choose k := by
  rw [(exteriorPower.alternatingMapLinearEquiv (R:=ℝ) (n:=k)
    (M:=Fin s→ℝ) (N:=ℝ)).finrank_eq]
  change Module.finrank ℝ (Module.Dual ℝ _) = _
  rw [Subspace.dual_finrank_eq,exteriorPower.finrank_eq]
  simp

theorem star_dimension (s k : ℕ) :
    Module.finrank ℝ (starSubmodule (V:=Fin s→ℝ) (0:Fin (k+1)))=s.choose (k+1) := by
  rw [(starAlternatingEquiv (V:=Fin s→ℝ) (0:Fin (k+1))).finrank_eq,alternating_dimension]


abbrev Point (s : ℕ) := Fin s→ℝ

def dot {s : ℕ} (x y : Point s) : ℝ := ∑ i, x i*y i

theorem dot_comm {s : ℕ} (x y : Point s) : dot x y=dot y x := by
  unfold dot
  apply sum_congr rfl
  intro i hi
  ring

theorem dot_add_left {s : ℕ} (x y z : Point s) : dot (x+y) z=dot x z+dot y z := by
  simp [dot,Pi.add_apply,add_mul,sum_add_distrib]

theorem dot_sub_left {s : ℕ} (x y z : Point s) : dot (x-y) z=dot x z-dot y z := by
  simp [dot,Pi.sub_apply,sub_mul,sum_sub_distrib]

theorem dot_add_right {s : ℕ} (x y z : Point s) : dot x (y+z)=dot x y+dot x z := by
  simp [dot,Pi.add_apply,mul_add,sum_add_distrib]

theorem dot_sub_right {s : ℕ} (x y z : Point s) : dot x (y-z)=dot x y-dot x z := by
  simp [dot,Pi.sub_apply,mul_sub,sum_sub_distrib]

def dotLin {s : ℕ} : Point s→ₗ[ℝ] Point s→ₗ[ℝ] ℝ where
  toFun x := {
    toFun := dot x
    map_add' := dot_add_right x
    map_smul' := by
      intro c y
      simp [dot,Pi.smul_apply,smul_eq_mul,mul_sum]
      apply sum_congr rfl
      intro i hi
      ring }
  map_add' x y := by
    apply LinearMap.ext
    intro z
    exact dot_add_left x y z
  map_smul' c x := by
    apply LinearMap.ext
    intro z
    change dot (c•x) z = c*dot x z
    simp [dot,Pi.smul_apply,smul_eq_mul,mul_sum]
    apply sum_congr rfl
    intro i hi
    ring

def symForm {s : ℕ} (A : Point s→ₗ[ℝ] Point s) : Point s→ₗ[ℝ] Point s→ₗ[ℝ] ℝ where
  toFun x := (dotLin x).comp A + dotLin (A x)
  map_add' x y := by
    apply LinearMap.ext
    intro z
    simp [map_add,LinearMap.add_apply]
    ring
  map_smul' c x := by
    apply LinearMap.ext
    intro z
    simp [map_smul,LinearMap.add_apply,smul_add]

theorem symForm_apply {s : ℕ} (A : Point s→ₗ[ℝ] Point s) (u v : Point s) :
    symForm A u v=dot u (A v)+dot (A u) v := rfl

def skew {s : ℕ} (A : Point s→ₗ[ℝ] Point s) : Prop :=
    ∀ u v, dot u (A v)+dot v (A u)=0

theorem skew_from_basis_edges {s : ℕ} (b : Basis (Fin s) ℝ (Point s)) (A : Point s→ₗ[ℝ] Point s)
    (hb : ∀ i, dot (b i) (A (b i))=0)
    (hp : ∀ i j, dot (b i-b j) (A (b i-b j))=0) : skew A := by
  have hsym : symForm A=0 := by
    apply b.ext
    intro i
    apply b.ext
    intro j
    rw [symForm_apply,LinearMap.zero_apply,LinearMap.zero_apply,dot_comm (A (b i)) (b j)]
    have hh := hp i j
    rw [map_sub,dot_sub_left,dot_sub_right,dot_sub_right,hb i,hb j] at hh
    linarith
  intro u v
  have h := DFunLike.congr_fun hsym u
  have hh := DFunLike.congr_fun h v
  simp only [LinearMap.zero_apply] at hh
  rw [symForm_apply,dot_comm (A u) v] at hh
  exact hh

def simplexRigid {s : ℕ} (p v : Option (Fin s)→Point s) : Prop :=
  ∀ a b, dot (p a-p b) (v a-v b)=0

theorem simplex_fiber_skew {s : ℕ} (p v : Option (Fin s)→Point s)
    (b : Basis (Fin s) ℝ (Point s)) (hb : ∀ i,b i=p (some i)-p none)
    (h : simplexRigid p v) :
    ∃ A : Point s→ₗ[ℝ] Point s, skew A ∧ ∀ a,v a=v none+A (p a-p none) := by
  let A : Point s→ₗ[ℝ] Point s := b.constr ℝ (fun i=>v (some i)-v none)
  have hA (i : Fin s) : A (b i)=v (some i)-v none := by simp [A]
  have hB (i : Fin s) : dot (b i) (A (b i))=0 := by rw [hA,hb]; exact h _ _
  have hP (i j : Fin s) : dot (b i-b j) (A (b i-b j))=0 := by
    rw [map_sub,hA,hA,hb,hb]
    have hpos : p (some i)-p none-(p (some j)-p none)=p (some i)-p (some j) := by abel
    have hvel : v (some i)-v none-(v (some j)-v none)=v (some i)-v (some j) := by abel
    rw [hpos,hvel]
    exact h _ _
  refine ⟨A,skew_from_basis_edges b A hB hP,?_⟩
  intro a
  cases a with
  | none => simp
  | some i => rw [← hb,hA]; abel

theorem skew_affine_rigid {s : ℕ} (p v : Option (Fin s)→Point s) (A : Point s→ₗ[ℝ] Point s)
    (hA : skew A) (h : ∀ a,v a=v none+A (p a-p none)) : simplexRigid p v := by
  intro a b
  rw [h a,h b]
  have he : v none+A (p a-p none)-(v none+A (p b-p none))=A (p a-p b) := by
    rw [map_sub,map_sub,map_sub]
    abel
  rw [he]
  have hh := hA (p a-p b) (p a-p b)
  linarith


theorem choose_convolution (s d : ℕ) (hs : 1≤s) :
    (∑ k∈range (d+1), d.choose k*s.choose (k+1))=(d+s).choose (s-1) := by
  have hsum : (∑ k∈range (d+1), d.choose k*s.choose (k+1)) =
      ∑ k∈range s,d.choose k*s.choose (k+1) := by
    rcases le_total (d+1) s with h|h
    · apply sum_subset (range_mono h)
      intro k hk hk'
      have hh : d<k := by simp only [mem_range,not_lt] at hk'; omega
      rw [Nat.choose_eq_zero_of_lt hh,zero_mul]
    · symm
      apply sum_subset (range_mono h)
      intro k hk hk'
      have hh : s<k+1 := by simp only [mem_range,not_lt] at hk'; omega
      rw [Nat.choose_eq_zero_of_lt hh,mul_zero]
  rw [hsum,Nat.add_choose_eq,Finset.Nat.sum_antidiagonal_eq_sum_range_succ_mk]
  rw [show (s-1).succ=s by omega]
  apply sum_congr rfl
  intro k hk
  have hk' : k+1≤s := by simpa using hk
  rw [← Nat.choose_symm hk']
  rw [show s-(k+1)=s-1-k by omega]

theorem all_subset_dimension_sum (s d : ℕ) (hs : 1≤s) :
    (∑ J : Finset (Fin d), s.choose (J.card+1))=(d+s).choose (s-1) := by
  rw [show (univ : Finset (Finset (Fin d)))=(univ : Finset (Fin d)).powerset by ext J; simp,
    sum_powerset]
  simp only [card_univ,Fintype.card_fin]
  calc
    _ = ∑ k∈range (d+1),d.choose k*s.choose (k+1) := by
      apply sum_congr rfl
      intro k hk
      rw [sum_powersetCard k (univ : Finset (Fin d)) (fun t=>s.choose (t+1))]
      simp
    _ = _ := choose_convolution s d hs

abbrev FlexFamily (s d : ℕ) := (J : Finset (Fin d)) → (Point s [⋀^Fin (J.card+1)]→ₗ[ℝ] ℝ)

theorem family_dimension (s d : ℕ) (hs : 1≤s) :
    Module.finrank ℝ (FlexFamily s d)=(d+s).choose (s-1) := by
  unfold FlexFamily
  letI (J : Finset (Fin d)) : Module.Finite ℝ (Point s [⋀^Fin (J.card+1)]→ₗ[ℝ] ℝ) := by
    let e := exteriorPower.alternatingMapLinearEquiv (R:=ℝ) (n:=J.card+1) (M:=Point s) (N:=ℝ)
    exact Module.Finite.of_surjective e.symm.toLinearMap e.symm.surjective
  rw [Module.finrank_pi_fintype]
  simp_rw [alternating_dimension]
  exact all_subset_dimension_sum s d hs


def contract {s k : ℕ} (Ω : Point s [⋀^Fin (k+1)]→ₗ[ℝ] ℝ) (x : Fin k→Point s) : Point s :=
    fun r => Ω (Fin.cons (Pi.single r 1) x)

theorem point_basis_sum {s : ℕ} (z : Point s) :
    (∑ r : Fin s, z r • (Pi.single r 1 : Point s))=z := by
  funext j
  simp only [Finset.sum_apply,Pi.smul_apply,smul_eq_mul,Pi.single_apply,mul_ite,mul_one,mul_zero]
  simp

theorem dot_contract {s k : ℕ} (Ω : Point s [⋀^Fin (k+1)]→ₗ[ℝ] ℝ) (x : Fin k→Point s)
    (z : Point s) : dot z (contract Ω x)=Ω (Fin.cons z x) := by
  let L := Ω.toMultilinearMap.toLinearMap (Fin.cons 0 x) 0
  have hL (v : Point s) : L v=Ω (Fin.cons v x) := by
    change Ω (Function.update (Fin.cons 0 x) 0 v)=_
    rw [Fin.update_cons_zero]
  rw [← hL]
  conv_rhs => rw [← point_basis_sum z,map_sum]
  unfold dot contract
  apply sum_congr rfl
  intro r hr
  rw [map_smul, hL, smul_eq_mul]

def inputs {s d : ℕ} (J : Finset (Fin d)) (x : Fin d→Point s) :
    Fin J.card→Point s := fun r=>x (J.orderIsoOfFin rfl r).val

def velocity {s d : ℕ} (Ω : FlexFamily s d) (x : Fin d→Point s) : Point s :=
    ∑ J : Finset (Fin d), contract (Ω J) (inputs J x)

theorem dot_sum_right {s : ℕ} {α : Type*} (S : Finset α) (x : Point s) (f : α→Point s) :
    dot x (∑ a∈S,f a)=∑ a∈S,dot x (f a) :=
  map_sum (dotLin x) _ _

theorem contract_edge_zero {s k : ℕ} (Ω : Point s [⋀^Fin (k+1)]→ₗ[ℝ] ℝ)
    (x : Fin k→Point s) (r : Fin k) (u v : Point s) :
    dot (u-v) (contract Ω (Function.update x r u)-contract Ω (Function.update x r v))=0 := by
  rw [dot_sub_right,dot_contract,dot_contract,Fin.cons_update,Fin.cons_update,← Ω.map_update_sub]
  apply Ω.map_eq_zero_of_eq (i:=0) (j:=r.succ)
  · simp [Function.update_of_ne (Fin.succ_ne_zero r).symm]
  · exact (Fin.succ_ne_zero r).symm

theorem product_family_flex {s d : ℕ} (Ω : FlexFamily s d) (x y : Fin d→Point s)
    (i : Fin d) (hxy : ∀ j, j≠i → x j=y j) :
    dot (x i-y i) (velocity Ω x-velocity Ω y)=0 := by
  unfold velocity
  rw [← sum_sub_distrib,dot_sum_right]
  apply sum_eq_zero
  intro J hJ
  by_cases hi : i∈J
  · let r : Fin J.card := (J.orderIsoOfFin rfl).symm ⟨i,hi⟩
    have hr : (J.orderIsoOfFin rfl r).val=i := by simp [r]
    have hx : inputs J x=Function.update (inputs J y) r (x i) := by
      funext k
      by_cases hk : k=r
      · subst k; simp [inputs,hr]
      · rw [Function.update_of_ne hk]
        apply hxy
        intro hh
        apply hk
        apply (J.orderIsoOfFin rfl).injective
        apply Subtype.ext
        exact hh.trans hr.symm
    have hy : inputs J y=Function.update (inputs J y) r (y i) := by
      funext k
      by_cases hk : k=r
      · subst k; simp [inputs,hr]
      · rw [Function.update_of_ne hk]
    rw [hx]
    nth_rewrite 2 [hy]
    exact contract_edge_zero (Ω J) (inputs J y) r (x i) (y i)
  · have he : inputs J x=inputs J y := by
      funext r
      apply hxy
      intro hh
      exact hi (hh ▸ (J.orderIsoOfFin rfl r).property)
    rw [he,sub_self]
    simp [dot]

theorem product_positions_difference {s d : ℕ} (x y : Fin d→Point s)
    (i : Fin d) (hxy : ∀ j, j≠i → x j=y j) :
    (∑ j,x j)-(∑ j,y j)=x i-y i := by
  rw [← sum_sub_distrib]
  apply sum_eq_single i
  · intro j hj hji
    rw [hxy j hji,sub_self]
  · simp

theorem actual_product_edge_flex {s d : ℕ} (Ω : FlexFamily s d) (x y : Fin d→Point s)
    (i : Fin d) (hxy : ∀ j, j≠i → x j=y j) :
    dot ((∑ j,x j)-(∑ j,y j)) (velocity Ω x-velocity Ω y)=0 := by
  rw [product_positions_difference x y i hxy]
  exact product_family_flex Ω x y i hxy


theorem contract_zero_input {s k : ℕ} (Ω : Point s [⋀^Fin (k+1)]→ₗ[ℝ] ℝ)
    (x : Fin k→Point s) (r : Fin k) (hr : x r=0) : contract Ω x=0 := by
  funext j
  unfold contract
  change Ω (Fin.cons (Pi.single j 1) x)=0
  exact Ω.toMultilinearMap.map_coord_zero (m:=Fin.cons (Pi.single j 1) x) r.succ (by simpa)

theorem contract_zero {s k : ℕ} (x : Fin k→Point s) :
    contract (0 : Point s [⋀^Fin (k+1)]→ₗ[ℝ] ℝ) x=0 := by
  funext j
  simp [contract]

theorem family_eval_zero_injective {s d : ℕ} (Ω : FlexFamily s d)
    (h : ∀ x : Fin d→Point s, velocity Ω x=0) : Ω=0 := by
  funext J
  induction J using Finset.strongInductionOn with
  | _ J ih =>
    have hc : ∀ x : Fin J.card→Point s, contract (Ω J) x=0 := by
      intro x
      let z : Fin d→Point s := fun i=> if hi : i∈J then x ((J.orderIsoOfFin rfl).symm ⟨i,hi⟩) else 0
      have hz : inputs J z=x := by
        funext r
        change (if hi : (J.orderIsoOfFin rfl r).val∈J then x ((J.orderIsoOfFin rfl).symm ⟨(J.orderIsoOfFin rfl r).val,hi⟩) else 0)=x r
        rw [dif_pos (J.orderIsoOfFin rfl r).property]
        change x ((J.orderIsoOfFin rfl).symm (J.orderIsoOfFin rfl r))=x r
        rw [OrderIso.symm_apply_apply]
      have hv := h z
      unfold velocity at hv
      have he : (∑ K : Finset (Fin d), contract (Ω K) (inputs K z))=contract (Ω J) x := by
        rw [← hz]
        apply sum_eq_single J
        · intro K hK hKJ
          by_cases hk : K⊆J
          · have hp : K⊂J := ssubset_of_subset_of_ne hk hKJ
            have hh := ih K hp
            change Ω K=(0 : Point s [⋀^Fin (K.card+1)]→ₗ[ℝ] ℝ) at hh
            rw [hh,contract_zero]
          · obtain ⟨i,hiK,hiJ⟩ := not_subset.mp hk
            let r := (K.orderIsoOfFin rfl).symm ⟨i,hiK⟩
            apply contract_zero_input (Ω K) (inputs K z) r
            unfold inputs z r
            simp [hiJ]
        · simp
      rw [he] at hv
      exact hv
    ext v
    have hh := dot_contract (Ω J) (fun q=>v q.succ) (v 0)
    rw [hc] at hh
    have he : Fin.cons (v 0) (fun q=>v q.succ)=v := by
      funext i
      refine Fin.cases ?_ ?_ i <;> simp
    rw [he] at hh
    simpa [dot] using hh.symm

theorem velocity_sub {s d : ℕ} (Ω Ψ : FlexFamily s d) (x : Fin d→Point s) :
    velocity (Ω-Ψ) x=velocity Ω x-velocity Ψ x := by
  unfold velocity
  rw [← sum_sub_distrib]
  apply sum_congr rfl
  intro J hJ
  funext r
  simp [contract,Pi.sub_apply]

theorem family_eval_injective {s d : ℕ} :
    Function.Injective (velocity (s:=s) (d:=d)) := by
  intro Ω Ψ h
  apply sub_eq_zero.mp
  apply family_eval_zero_injective
  intro x
  rw [velocity_sub,congrFun h x,sub_self]


def contractSlot {s k : ℕ} (Ω : Point s [⋀^Fin (k+1)]→ₗ[ℝ] ℝ)
    (x : Fin k→Point s) (r : Fin k) : Point s→ₗ[ℝ] Point s :=
    LinearMap.pi fun j => Ω.toMultilinearMap.toLinearMap (Fin.cons (Pi.single j 1) x) r.succ

theorem contractSlot_apply {s k : ℕ} (Ω : Point s [⋀^Fin (k+1)]→ₗ[ℝ] ℝ)
    (x : Fin k→Point s) (r : Fin k) (u : Point s) :
    contractSlot Ω x r u=contract Ω (Function.update x r u) := by
  funext j
  change Ω (Function.update (Fin.cons (Pi.single j 1) x) r.succ u)=_
  rw [← Fin.cons_update]
  rfl

def subsetSlot {s d : ℕ} (Ω : FlexFamily s d) (x : Fin d→Point s)
    (i : Fin d) (J : Finset (Fin d)) : Point s→ₗ[ℝ] Point s :=
  if hi : i∈J then contractSlot (Ω J) (inputs J x) ((J.orderIsoOfFin rfl).symm ⟨i,hi⟩) else 0

theorem subset_slot_affine {s d : ℕ} (Ω : FlexFamily s d) (x : Fin d→Point s)
    (i : Fin d) (J : Finset (Fin d)) (u : Point s) :
    contract (Ω J) (inputs J (Function.update x i u))=
      contract (Ω J) (inputs J (Function.update x i 0))+subsetSlot Ω x i J u := by
  unfold subsetSlot
  split
  · rename_i hi
    let r := (J.orderIsoOfFin rfl).symm ⟨i,hi⟩
    have hr : (J.orderIsoOfFin rfl r).val=i := by simp [r]
    have he (w : Point s) : inputs J (Function.update x i w)=Function.update (inputs J x) r w := by
      funext q
      by_cases hq : q=r
      · subst q
        simp only [inputs,Function.update_self]
        rw [hr,Function.update_self]
      · rw [Function.update_of_ne hq]
        unfold inputs
        rw [Function.update_of_ne]
        intro hh
        apply hq
        apply (J.orderIsoOfFin rfl).injective
        apply Subtype.ext
        exact hh.trans hr.symm
    rw [he,he]
    change _ = _ + contractSlot (Ω J) (inputs J x) r u
    rw [← contractSlot_apply,← contractSlot_apply,map_zero,zero_add]
  · rename_i hi
    have he (w : Point s) : inputs J (Function.update x i w)=inputs J x := by
      funext q
      unfold inputs
      rw [Function.update_of_ne]
      intro hh
      exact hi (hh ▸ (J.orderIsoOfFin rfl q).property)
    rw [he,he,LinearMap.zero_apply,add_zero]

def separatelyAffine {s d : ℕ} (f : (Fin d→Point s)→Point s) : Prop :=
    ∀ x i, ∃ L : Point s→ₗ[ℝ] Point s,
      ∀ u, f (Function.update x i u)=f (Function.update x i 0)+L u

theorem velocity_separatelyAffine {s d : ℕ} (Ω : FlexFamily s d) :
    separatelyAffine (velocity Ω) := by
  intro x i
  refine ⟨∑ J : Finset (Fin d), subsetSlot Ω x i J,?_⟩
  intro u
  unfold velocity
  simp_rw [LinearMap.sum_apply]
  rw [← sum_add_distrib]
  apply sum_congr rfl
  intro J hJ
  exact subset_slot_affine Ω x i J u

theorem separatelyAffine_zero_grid {s d : ℕ} (p : Fin d→Option (Fin s)→Point s)
    (b : ∀ _i : Fin d, Basis (Fin s) ℝ (Point s))
    (hb : ∀ i j, b i j=p i (some j)-p i none)
    (f : (Fin d→Point s)→Point s) (hf : separatelyAffine f)
    (hzero : ∀ a : Fin d→Option (Fin s), f (fun i=>p i (a i))=0) :
    ∀ x, f x=0 := by
  have haux : ∀ S : Finset (Fin d), ∀ x : Fin d→Point s,
      (∀ i∉S, ∃ a, x i=p i a) → f x=0 := by
    intro S
    induction S using Finset.induction_on with
    | empty =>
      intro x hx
      have hh : ∀ i,∃ a : Option (Fin s),x i=p i a := fun i=>hx i (by simp)
      choose a ha using hh
      have he : x=(fun i=>p i (a i)) := funext ha
      rw [he]
      exact hzero a
    | @insert i S hi ih =>
      intro x hx
      have hz (a : Option (Fin s)) : f (Function.update x i (p i a))=0 := by
        apply ih
        intro j hj
        by_cases hji : j=i
        · subst j; exact ⟨a,Function.update_self _ _ _⟩
        · rw [Function.update_of_ne hji]
          exact hx j (fun h => (mem_insert.mp h).elim hji hj)
      obtain ⟨L,hL⟩ := hf x i
      have hLzero : L=0 := by
        apply (b i).ext
        intro j
        rw [hb,map_sub,LinearMap.zero_apply]
        have hj := hL (p i (some j))
        have hn := hL (p i none)
        rw [hz] at hj hn
        exact sub_eq_zero.mpr (by
          have hEq : f (Function.update x i 0)+L (p i (some j)) =
              f (Function.update x i 0)+L (p i none) := hj.symm.trans hn
          exact add_left_cancel hEq)
      have h0 := hL (p i none)
      rw [hz,hLzero,LinearMap.zero_apply,add_zero] at h0
      have hfin := hL (x i)
      rw [Function.update_eq_self,hLzero,LinearMap.zero_apply,add_zero,← h0] at hfin
      exact hfin
  intro x
  exact haux univ x (by simp)

theorem finite_grid_family_injective {s d : ℕ} (p : Fin d→Option (Fin s)→Point s)
    (b : ∀ _i : Fin d, Basis (Fin s) ℝ (Point s))
    (hb : ∀ i j,b i j=p i (some j)-p i none) :
    Function.Injective (fun Ω : FlexFamily s d => fun a : Fin d→Option (Fin s) =>
      velocity Ω (fun i=>p i (a i))) := by
  intro Ω Ψ h
  apply family_eval_injective
  have hzero : ∀ a : Fin d→Option (Fin s), velocity (Ω-Ψ) (fun i=>p i (a i))=0 := by
    intro a
    have hh := congrFun h a
    change velocity Ω (fun i=>p i (a i))=velocity Ψ (fun i=>p i (a i)) at hh
    rw [velocity_sub,hh,sub_self]
  have hall := separatelyAffine_zero_grid p b hb _ (velocity_separatelyAffine (Ω-Ψ)) hzero
  funext x
  have hh := hall x
  rw [velocity_sub] at hh
  exact sub_eq_zero.mp hh


def gridPosition {s d : ℕ} (p : Fin d→Option (Fin s)→Point s)
    (a : Fin d→Option (Fin s)) : Point s := ∑ i,p i (a i)

def gridFlex {s d : ℕ} (p : Fin d→Option (Fin s)→Point s) :
    Submodule ℝ ((Fin d→Option (Fin s))→Point s) where
  carrier := {f | ∀ a b i, (∀ j,j≠i→a j=b j) →
    dot (gridPosition p a-gridPosition p b) (f a-f b)=0}
  zero_mem' := by intro a b i hab; simp [dot]
  add_mem' := by
    intro f g hf hg a b i hab
    change dot _ ((f a+g a)-(f b+g b))=0
    rw [show f a+g a-(f b+g b)=(f a-f b)+(g a-g b) by abel,dot_add_right]
    rw [hf a b i hab,hg a b i hab,zero_add]
  smul_mem' := by
    intro c f hf a b i hab
    change dot _ (c•f a-c•f b)=0
    rw [← smul_sub]
    have he : dot (gridPosition p a-gridPosition p b) (c•(f a-f b)) =
        c*dot (gridPosition p a-gridPosition p b) (f a-f b) :=
      (dotLin (gridPosition p a-gridPosition p b)).map_smul c _
    rw [he,hf a b i hab,mul_zero]

theorem velocity_add {s d : ℕ} (Ω Ψ : FlexFamily s d) (x : Fin d→Point s) :
    velocity (Ω+Ψ) x=velocity Ω x+velocity Ψ x := by
  unfold velocity
  rw [← sum_add_distrib]
  apply sum_congr rfl
  intro J hJ
  funext r
  simp [contract,Pi.add_apply]

theorem velocity_smul {s d : ℕ} (c : ℝ) (Ω : FlexFamily s d) (x : Fin d→Point s) :
    velocity (c•Ω) x=c•velocity Ω x := by
  unfold velocity
  rw [smul_sum]
  apply sum_congr rfl
  intro J hJ
  funext r
  simp [contract,Pi.smul_apply]

def familyGridLinear {s d : ℕ} (p : Fin d→Option (Fin s)→Point s) :
    FlexFamily s d→ₗ[ℝ] gridFlex p where
  toFun Ω := ⟨fun a=>velocity Ω (fun i=>p i (a i)),by
    intro a b i hab
    exact actual_product_edge_flex Ω _ _ i (fun j hj => congrArg (p j) (hab j hj))⟩
  map_add' Ω Ψ := by
    apply Subtype.ext
    funext a
    exact velocity_add Ω Ψ _
  map_smul' c Ω := by
    apply Subtype.ext
    funext a
    exact velocity_smul c Ω _

theorem familyGridLinear_injective {s d : ℕ} (p : Fin d→Option (Fin s)→Point s)
    (b : ∀ _i : Fin d,Basis (Fin s) ℝ (Point s)) (hb : ∀ i j,b i j=p i (some j)-p i none) :
    Function.Injective (familyGridLinear p) := by
  intro Ω Ψ h
  apply finite_grid_family_injective p b hb
  exact congrArg Subtype.val h

theorem actual_grid_nullity_lower {s d : ℕ} (hs : 1≤s) (p : Fin d→Option (Fin s)→Point s)
    (b : ∀ _i : Fin d,Basis (Fin s) ℝ (Point s)) (hb : ∀ i j,b i j=p i (some j)-p i none) :
    (d+s).choose (s-1)≤Module.finrank ℝ (gridFlex p) := by
  rw [← family_dimension s d hs]
  exact LinearMap.finrank_le_finrank_of_injective (familyGridLinear_injective p b hb)

end
end HammingFlex

#print axioms HammingFlex.star_full_swap
#print axioms HammingFlex.star_repeated_zero
#print axioms HammingFlex.alternating_dimension
#print axioms HammingFlex.star_dimension
#print axioms HammingFlex.dot_comm
#print axioms HammingFlex.dot_add_left
#print axioms HammingFlex.dot_sub_left
#print axioms HammingFlex.dot_add_right
#print axioms HammingFlex.dot_sub_right
#print axioms HammingFlex.symForm_apply
#print axioms HammingFlex.skew_from_basis_edges
#print axioms HammingFlex.simplex_fiber_skew
#print axioms HammingFlex.skew_affine_rigid
#print axioms HammingFlex.choose_convolution
#print axioms HammingFlex.all_subset_dimension_sum
#print axioms HammingFlex.family_dimension
#print axioms HammingFlex.point_basis_sum
#print axioms HammingFlex.dot_contract
#print axioms HammingFlex.dot_sum_right
#print axioms HammingFlex.contract_edge_zero
#print axioms HammingFlex.product_family_flex
#print axioms HammingFlex.product_positions_difference
#print axioms HammingFlex.actual_product_edge_flex
#print axioms HammingFlex.contract_zero_input
#print axioms HammingFlex.contract_zero
#print axioms HammingFlex.family_eval_zero_injective
#print axioms HammingFlex.velocity_sub
#print axioms HammingFlex.family_eval_injective
#print axioms HammingFlex.contractSlot_apply
#print axioms HammingFlex.subset_slot_affine
#print axioms HammingFlex.velocity_separatelyAffine
#print axioms HammingFlex.separatelyAffine_zero_grid
#print axioms HammingFlex.finite_grid_family_injective
#print axioms HammingFlex.velocity_add
#print axioms HammingFlex.velocity_smul
#print axioms HammingFlex.familyGridLinear_injective
#print axioms HammingFlex.actual_grid_nullity_lower
