import Mathlib.Data.Rat.Defs
import Mathlib.Data.Finset.Card
import Mathlib.Data.Finset.Max
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fintype.Card
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

namespace WeightedSeed
open Finset
variable {n : ℕ} {L : Type*} [Fintype L] [DecidableEq L]
variable (w : Fin n → Fin n → ℚ) (b : Fin n → ℚ)
variable (suggest : Fin n → Fin n → L → L)

def earlier (v : Fin n) : Finset (Fin n) := univ.filter (fun u => u < v)

def priorWeight (v : Fin n) : ℚ := ∑ u ∈ earlier v, w v u

def Seeds : Finset (Fin n) := univ.filter (fun v => priorWeight w v ≤ 2*b v)

def fail (x : Fin n → L) (v u : Fin n) : ℚ :=
  if x v = suggest v u (x u) then 0 else w v u

def Feasible (x : Fin n → L) : Prop := ∀ v, (∑ u, fail w suggest x v u) ≤ b v

def priorFail (x : Fin n → L) (v : Fin n) (l : L) : ℚ :=
  ∑ u ∈ earlier v, if l = suggest v u (x u) then 0 else w v u

theorem mem_seeds (v : Fin n) : v ∈ Seeds w b ↔ priorWeight w v ≤ 2*b v := by
  simp [Seeds]

omit [Fintype L] in
theorem priorFail_nonneg (hn : ∀ v u, 0 ≤ w v u) (x : Fin n → L) (v : Fin n) (l : L) :
    0 ≤ priorFail w suggest x v l := by
  unfold priorFail
  apply Finset.sum_nonneg
  intro u hu
  split <;> simp [hn]

omit [Fintype L] in
theorem local_feasible (hn : ∀ v u, 0 ≤ w v u) (x : Fin n → L)
    (hx : Feasible w b suggest x) (v : Fin n) : priorFail w suggest x v (x v) ≤ b v := by
  unfold priorFail
  have hh : (∑ u ∈ earlier v, fail w suggest x v u) ≤ ∑ u, fail w suggest x v u :=
    Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ _) (fun u _ _ => by
      unfold fail
      split <;> simp [hn])
  exact hh.trans (hx v)

omit [Fintype L] in
theorem priorFail_congr (x y : Fin n → L) (v : Fin n) (l : L)
    (h : ∀ u < v, x u = y u) :
    priorFail w suggest x v l = priorFail w suggest y v l := by
  unfold priorFail
  apply Finset.sum_congr rfl
  intro u hu
  rw [h u (Finset.mem_filter.mp hu).2]

omit [Fintype L] in
theorem distinct_labels_budget (hn : ∀ v u, 0 ≤ w v u) (x : Fin n → L) (v : Fin n)
    (a c : L) (hac : a ≠ c) :
    priorWeight w v ≤ priorFail w suggest x v a + priorFail w suggest x v c := by
  unfold priorWeight priorFail
  rw [← Finset.sum_add_distrib]
  apply Finset.sum_le_sum
  intro u hu
  by_cases ha : a = suggest v u (x u)
  · have hc : c ≠ suggest v u (x u) := fun h => hac (ha.trans h.symm)
    simp [ha,hc]
  · by_cases hc : c = suggest v u (x u)
    · simp [ha,hc]
    · simp [ha,hc,hn]

omit [Fintype L] in
theorem unique_local (hn : ∀ v u, 0 ≤ w v u) (x : Fin n → L) (v : Fin n)
    (hv : v ∉ Seeds w b) (a c : L)
    (ha : priorFail w suggest x v a ≤ b v) (hc : priorFail w suggest x v c ≤ b v) : a = c := by
  by_contra hac
  have hh := distinct_labels_budget w suggest hn x v a c hac
  have ht := mt (mem_seeds w b v).mpr hv
  linarith

omit [Fintype L] in
theorem seed_determines (hn : ∀ v u, 0 ≤ w v u)
    (x y : Fin n → L) (hx : Feasible w b suggest x) (hy : Feasible w b suggest y)
    (hs : ∀ v ∈ Seeds w b, x v = y v) : x = y := by
  have hAll : ∀ k : ℕ, ∀ v : Fin n, v.val = k → x v = y v := by
    intro k
    induction k using Nat.strong_induction_on with
    | h k ih =>
      intro v hv
      by_cases hseed : v ∈ Seeds w b
      · exact hs v hseed
      · have hbefore : ∀ u < v, x u = y u := by
          intro u hu
          exact ih u.val (by omega) u rfl
        apply unique_local w b suggest hn x v hseed
        · exact local_feasible w b suggest hn x hx v
        · rw [priorFail_congr w suggest x y v (y v) hbefore]
          exact local_feasible w b suggest hn y hy v
  exact funext (fun v => hAll v.val v rfl)
instance feasibleDecidable (x : Fin n → L) : Decidable (Feasible w b suggest x) := by
  unfold Feasible
  infer_instance

theorem feasible_count (hn : ∀ v u, 0 ≤ w v u) :
    Fintype.card {x : Fin n → L // Feasible w b suggest x} ≤
      Fintype.card L ^ (Seeds w b).card := by
  classical
  let E : {x : Fin n → L // Feasible w b suggest x} → ((Seeds w b) → L) :=
    fun x v => x.val v.val
  have hE : Function.Injective E := by
    intro x y h
    apply Subtype.ext
    apply seed_determines w b suggest hn _ _ x.property y.property
    intro v hv
    exact congrFun h ⟨v,hv⟩
  have hh := Fintype.card_le_of_injective E hE
  rwa [Fintype.card_fun, Fintype.card_coe] at hh

noncomputable def chooseLocal (x : Fin n → L) (v : Fin n) : Option L :=
  if h : ∃ l, priorFail w suggest x v l ≤ b v then some (Classical.choose h) else none

theorem chooseLocal_correct (hn : ∀ v u, 0 ≤ w v u) (x : Fin n → L) (v : Fin n)
    (hv : v ∉ Seeds w b) (a : L) (ha : priorFail w suggest x v a ≤ b v) :
    chooseLocal w b suggest x v = some a := by
  have he : ∃ l, priorFail w suggest x v l ≤ b v := ⟨a,ha⟩
  unfold chooseLocal
  rw [dif_pos he]
  congr 1
  exact unique_local w b suggest hn x v hv _ _ (Classical.choose_spec he) ha

noncomputable def step (seed : (Seeds w b) → L) (x : Fin n → L) (v : Fin n) : Option (Fin n → L) :=
  if h : v ∈ Seeds w b then some (Function.update x v (seed ⟨v,h⟩))
  else (chooseLocal w b suggest x v).map (Function.update x v)

theorem step_correct (hn : ∀ v u, 0 ≤ w v u) (seed : (Seeds w b) → L)
    (x y : Fin n → L) (v : Fin n) (hy : Feasible w b suggest y)
    (hseed : ∀ u : Seeds w b, seed u = y u.val)
    (hbefore : ∀ u < v, x u = y u) :
    step w b suggest seed x v = some (Function.update x v (y v)) := by
  unfold step
  by_cases hv : v ∈ Seeds w b
  · rw [dif_pos hv,hseed ⟨v,hv⟩]
  · have hlocal : priorFail w suggest x v (y v) ≤ b v := by
      rw [priorFail_congr w suggest x y v (y v) hbefore]
      exact local_feasible w b suggest hn y hy v
    rw [dif_neg hv, chooseLocal_correct w b suggest hn x v hv (y v) hlocal]
    rfl

noncomputable def sweep (seed : (Seeds w b) → L) (init : Fin n → L) : ℕ → Option (Fin n → L)
  | 0 => some init
  | k+1 => if h : k < n then (sweep seed init k).bind (fun x => step w b suggest seed x ⟨k,h⟩)
            else sweep seed init k

theorem sweep_reconstruct (hn : ∀ v u, 0 ≤ w v u)
    (seed : (Seeds w b) → L) (init y : Fin n → L) (hy : Feasible w b suggest y)
    (hseed : ∀ v : Seeds w b, seed v = y v.val) (k : ℕ) (hk : k ≤ n) :
    ∃ x, sweep w b suggest seed init k = some x ∧ ∀ u : Fin n, u.val < k → x u = y u := by
  induction k with
  | zero => exact ⟨init,rfl,fun _ h => (Nat.not_lt_zero _ h).elim⟩
  | succ k ih =>
    obtain ⟨x,hx,hbefore⟩ := ih (by omega)
    have hk' : k < n := by omega
    let v : Fin n := ⟨k,hk'⟩
    refine ⟨Function.update x v (y v),?_,?_⟩
    · rw [sweep,dif_pos hk',hx]
      exact step_correct w b suggest hn seed x y v hy hseed (fun u hu => hbefore u hu)
    · intro u hu
      by_cases he : u = v
      · subst u
        simp
      · rw [Function.update_of_ne he]
        apply hbefore
        have hne : u.val ≠ k := fun hh => he (Fin.ext hh)
        omega

theorem sweep_recovers_all (hn : ∀ v u, 0 ≤ w v u) (seed : (Seeds w b) → L)
    (init y : Fin n → L) (hy : Feasible w b suggest y)
    (hseed : ∀ v : Seeds w b, seed v = y v.val) :
    sweep w b suggest seed init n = some y := by
  obtain ⟨x,hx,hagree⟩ := sweep_reconstruct w b suggest hn seed init y hy hseed n le_rfl
  have he : x = y := funext (fun u => hagree u u.isLt)
  simpa [he] using hx

noncomputable def decode (seed : (Seeds w b) → L) (init : Fin n → L) : Option (Fin n → L) :=
  (sweep w b suggest seed init n).bind (fun x =>
    if Feasible w b suggest x ∧ ∀ v : Seeds w b, seed v = x v.val then some x else none)

theorem decode_iff (hn : ∀ v u, 0 ≤ w v u) (seed : (Seeds w b) → L) (init y : Fin n → L) :
    decode w b suggest seed init = some y ↔
      Feasible w b suggest y ∧ ∀ v : Seeds w b, seed v = y v.val := by
  classical
  constructor
  · intro h
    unfold decode at h
    generalize he : sweep w b suggest seed init n = res at h
    cases res with
    | none => simp at h
    | some x =>
      simp only [Option.bind_some] at h
      split at h
      · rename_i hh
        have heq : x = y := Option.some.inj h
        simpa [heq] using hh
      · simp at h
  · rintro ⟨hy,hs⟩
    unfold decode
    rw [sweep_recovers_all w b suggest hn seed init y hy hs]
    simp [hy,hs]

section Surrogate
variable {α : Type*} [DecidableEq α]
variable (a : α → ℚ)

omit [DecidableEq α] in
theorem product_nonneg (S : Finset α) (ha : ∀ i ∈ S, 0 ≤ a i ∧ a i ≤ 1) :
    0 ≤ ∏ i ∈ S, (1-a i) := by
  apply Finset.prod_nonneg
  intro i hi
  linarith [(ha i hi).2]

theorem product_union_bound (S : Finset α) (ha : ∀ i ∈ S, 0 ≤ a i ∧ a i ≤ 1) :
    1 - ∑ i ∈ S, a i ≤ ∏ i ∈ S, (1-a i) := by
  induction S using Finset.induction_on with
  | empty => simp
  | @insert i S hi ih =>
    have hi' := ha i (Finset.mem_insert_self i S)
    have hS : ∀ j ∈ S, 0 ≤ a j ∧ a j ≤ 1 := fun j hj => ha j (Finset.mem_insert_of_mem hj)
    have hsum : 0 ≤ ∑ j ∈ S, a j := Finset.sum_nonneg (fun j hj => (hS j hj).1)
    rw [Finset.sum_insert hi, Finset.prod_insert hi]
    have hmul := mul_le_mul_of_nonneg_left (ih hS) (sub_nonneg.mpr hi'.2)
    nlinarith [mul_nonneg hi'.1 hsum]

theorem weighted_seed_surrogate (S : Finset α) (w : α → ℚ) (D b : ℚ)
    (hD : 0 < D) (_hb : 0 ≤ b) (hDb : 4*b ≤ D)
    (hw : ∀ i ∈ S, 0 ≤ w i ∧ w i ≤ D) (hseed : ∑ i ∈ S, w i ≤ 2*b) :
    1 ≤ (D/(D-2*b)) * ∏ i ∈ S, (1-w i/D) := by
  have hh := product_union_bound (fun i => w i/D) S (fun i hi =>
    ⟨div_nonneg (hw i hi).1 hD.le, (div_le_one hD).mpr (hw i hi).2⟩)
  simp only at hh
  simp only [div_eq_mul_inv, ← Finset.sum_mul] at hh
  simp only [← div_eq_mul_inv] at hh
  have hsum := (div_le_div_of_nonneg_right hseed hD.le)
  have hpos : 0 < D-2*b := by linarith
  have hmul : 0 ≤ D/(D-2*b) := div_nonneg hD.le hpos.le
  have hmid : 1-(2*b)/D ≤ ∏ i ∈ S, (1-w i/D) := by linarith
  have hineq := mul_le_mul_of_nonneg_left hmid hmul
  have he : D/(D-2*b)*(1-2*b/D) = 1 := by
    field_simp
  rwa [he] at hineq

end Surrogate

section Order

def mass (r a h : ℕ) : ℚ := ((min (h+1) (r-a) : ℕ) : ℚ) / (h+1 : ℕ)

def indicator (r a : ℕ) : ℚ := if a < r then 1 else 0

theorem mass_step (r a h : ℕ) :
    ((h : ℚ)+1) * mass r a h = indicator r a + (h : ℚ) * mass r (a+1) (h-1) := by
  cases h with
  | zero =>
    by_cases hh : a < r
    · have h : min 1 (r-a) = 1 := by omega
      simp [mass,indicator,hh,h]
    · have h : r-a=0 := by omega
      simp [mass,indicator,hh,h]
  | succ h =>
    have hnum : min (h+2) (r-a) =
        (if a<r then 1 else 0) + min (h+1) (r-(a+1)) := by
      by_cases hh : a<r <;> simp [hh] <;> omega
    have hden : (h+1 : ℚ) ≠ 0 := by positivity
    have hden' : (h+2 : ℚ) ≠ 0 := by positivity
    unfold mass indicator
    simp only [Nat.add_sub_cancel] 
    push_cast
    rw [show (h+1+1 : ℚ) = h+2 by ring]
    rw [show (h + 2 : ℚ) * (min (h+2 : ℚ) (r-a : ℕ) / (h+2)) =
      min (h+2 : ℚ) (r-a : ℕ) by field_simp]
    rw [show (h+1 : ℚ) * (min (h+1 : ℚ) (r-(a+1) : ℕ) / (h+1)) =
      min (h+1 : ℚ) (r-(a+1) : ℕ) by field_simp]
    by_cases hh : a<r
    · simp [hh] at hnum ⊢
      exact_mod_cast hnum
    · simp [hh] at hnum ⊢
      exact_mod_cast hnum

variable {V : Type*} [DecidableEq V]
variable (N : V → Finset V) (r a : V → ℕ)

def remain (S : Finset V) (v : V) : ℕ := (S ∩ N v).card

def potential (S : Finset V) : ℚ := ∑ v ∈ S, mass (r v) (a v) (remain N S v)

def advance (x : V) (v : V) : ℕ := a v + if x ∈ N v then 1 else 0

def localNext (S : Finset V) (x v : V) : ℚ :=
  if x=v then indicator (r v) (a v)
  else mass (r v) (advance N a x v) (remain N (S.erase x) v)

theorem remain_erase (S : Finset V) (x v : V) (hx : x ∈ S) :
    remain N (S.erase x) v = remain N S v - if x ∈ N v then 1 else 0 := by
  unfold remain
  have he : S.erase x ∩ N v = (S ∩ N v).erase x := by ext u; simp
  rw [he]
  by_cases hh : x ∈ N v
  · simp only [hh,if_true]
    exact Finset.card_erase_of_mem (Finset.mem_inter.mpr ⟨hx,hh⟩)
  · simp [hh]

theorem local_sum (S : Finset V) (v : V) (hv : v ∈ S) (hn : v ∉ N v) :
    ∑ x ∈ S, localNext N r a S x v = (S.card : ℚ) * mass (r v) (a v) (remain N S v) := by
  classical
  let h := remain N S v
  let m := mass (r v) (a v) h
  let M := mass (r v) (a v+1) (h-1)
  have hp : ∀ x ∈ S.erase v, localNext N r a S x v = if x ∈ N v then M else m := by
    intro x hx
    have hh := Finset.mem_erase.mp hx
    unfold localNext
    rw [if_neg hh.1,remain_erase N S x v hh.2]
    by_cases hN : x ∈ N v <;> simp [advance,hN,m,M,h]
  rw [← Finset.sum_erase_add _ _ hv]
  rw [Finset.sum_congr rfl hp]
  unfold localNext
  simp only [if_true]
  rw [Finset.sum_ite]
  simp only [Finset.sum_const, nsmul_eq_mul]
  have hA : (S.erase v).filter (fun x => x ∈ N v) = S ∩ N v := by
    ext x
    simp only [Finset.mem_filter,Finset.mem_erase,Finset.mem_inter]
    constructor
    · tauto
    · intro hh
      exact ⟨⟨fun he => hn (he ▸ hh.2),hh.1⟩,hh.2⟩
  have hB : ((S.erase v).filter (fun x => x ∈ N v)).card +
      ((S.erase v).filter (fun x => x ∉ N v)).card = (S.erase v).card :=
    Finset.card_filter_add_card_filter_not _
  rw [hA] at hB ⊢
  have hc : (S.erase v).card = S.card-1 := Finset.card_erase_of_mem hv
  have hSc : 1 ≤ S.card := Finset.card_pos.mpr ⟨v,hv⟩
  have hh : h + ((S.erase v).filter (fun x => x ∉ N v)).card + 1 = S.card := by
    change h + _ + 1 = _
    dsimp [h,remain] at *
    omega
  have hhQ : (h : ℚ) + (((S.erase v).filter (fun x => x ∉ N v)).card : ℚ) + 1 = S.card := by exact_mod_cast hh
  have hs := mass_step (r v) (a v) h
  change (h : ℚ)*M + _*m + indicator (r v) (a v) = _*m
  change ((h : ℚ)+1)*m = indicator (r v) (a v) + (h : ℚ)*M at hs
  rw [← hhQ]
  linarith [hs]

def nextPotential (S : Finset V) (x : V) : ℚ :=
  indicator (r x) (a x) + potential N r (advance N a x) (S.erase x)

theorem sum_local_next (S : Finset V) (x : V) (hx : x ∈ S) :
    ∑ v ∈ S, localNext N r a S x v = nextPotential N r a S x := by
  rw [← Finset.sum_erase_add _ _ hx]
  unfold nextPotential potential
  rw [add_comm]
  congr 1
  · simp [localNext]
  · apply Finset.sum_congr rfl
    intro v hv
    unfold localNext
    rw [if_neg (Finset.mem_erase.mp hv).1.symm]

theorem sum_next (S : Finset V) (hn : ∀ v ∈ S, v ∉ N v) :
    ∑ x ∈ S, nextPotential N r a S x = (S.card : ℚ) * potential N r a S := by
  calc
    _ = ∑ x ∈ S, ∑ v ∈ S, localNext N r a S x v :=
      Finset.sum_congr rfl (fun x hx => (sum_local_next N r a S x hx).symm)
    _ = ∑ v ∈ S, ∑ x ∈ S, localNext N r a S x v := Finset.sum_comm
    _ = ∑ v ∈ S, (S.card : ℚ) * mass (r v) (a v) (remain N S v) :=
      Finset.sum_congr rfl (fun v hv => local_sum N r a S v hv (hn v hv))
    _ = _ := by rw [potential,Finset.mul_sum]

theorem exists_next (S : Finset V) (hS : S.Nonempty) (hn : ∀ v ∈ S, v ∉ N v) :
    ∃ x ∈ S, nextPotential N r a S x ≤ potential N r a S := by
  obtain ⟨x,hx,hmin⟩ := Finset.exists_min_image S (nextPotential N r a S) hS
  refine ⟨x,hx,?_⟩
  have hsum : (∑ _v ∈ S, nextPotential N r a S x) ≤ ∑ v ∈ S, nextPotential N r a S v :=
    Finset.sum_le_sum (fun v hv => hmin v hv)
  rw [Finset.sum_const,nsmul_eq_mul,sum_next N r a S hn] at hsum
  exact le_of_mul_le_mul_left hsum (by exact_mod_cast Finset.card_pos.mpr hS)

def orderCost (N : V → Finset V) (r : V → ℕ) : (V → ℕ) → List V → ℚ
  | _, [] => 0
  | a, x::xs => indicator (r x) (a x) + orderCost N r (advance N a x) xs

theorem order_exists (S : Finset V) (hn : ∀ v ∈ S, v ∉ N v) :
    ∃ xs : List V, xs.Nodup ∧ xs.toFinset = S ∧
      orderCost N r a xs ≤ potential N r a S := by
  induction S using Finset.strongInductionOn generalizing a with
  | _ S ih =>
    by_cases hS : S.Nonempty
    · obtain ⟨x,hx,hnext⟩ := exists_next N r a S hS hn
      have hlt : S.erase x ⊂ S := Finset.erase_ssubset hx
      obtain ⟨xs,hnd,hcover,hcost⟩ := ih (S.erase x) hlt (advance N a x)
        (fun v hv => hn v (Finset.mem_of_mem_erase hv))
      refine ⟨x::xs,?_,?_,?_⟩
      · apply List.nodup_cons.mpr
        refine ⟨?_,hnd⟩
        intro h
        have hh : x ∈ xs.toFinset := List.mem_toFinset.mpr h
        rw [hcover] at hh
        exact Finset.notMem_erase x S hh
      · simp [hcover,Finset.insert_erase hx]
      · rw [orderCost]
        unfold nextPotential at hnext
        linarith
    · have he : S = ∅ := Finset.not_nonempty_iff_eq_empty.mp hS
      subst S
      exact ⟨[],by simp,by simp,by simp [orderCost,potential]⟩

def advanceAlong (N : V → Finset V) : (V → ℕ) → List V → V → ℕ
  | a, [] => a
  | a, x::xs => advanceAlong N (advance N a x) xs

theorem advanceAlong_count (xs : List V) (a : V → ℕ) (v : V) :
    advanceAlong N a xs v = a v + (xs.filter (fun x => decide (x ∈ N v))).length := by
  induction xs generalizing a with
  | nil => simp [advanceAlong]
  | cons x xs ih =>
    rw [advanceAlong,ih]
    by_cases hx : x ∈ N v <;> simp [advance,hx,Nat.add_assoc,Nat.add_comm ]

def orderSeedList (N : V → Finset V) (r : V → ℕ) : (V → ℕ) → List V → List V
  | _, [] => []
  | a, x::xs => if a x < r x then x :: orderSeedList N r (advance N a x) xs
                 else orderSeedList N r (advance N a x) xs

theorem cost_seed_length (xs : List V) (a : V → ℕ) :
    orderCost N r a xs = ((orderSeedList N r a xs).length : ℚ) := by
  induction xs generalizing a with
  | nil => simp [orderCost,orderSeedList]
  | cons x xs ih =>
    rw [orderCost,ih]
    rw [orderSeedList]
    unfold indicator
    by_cases h : a x < r x <;> simp [h,add_comm]

theorem exact_order_bound (S : Finset V) (b : V → ℕ)
    (hn : ∀ v ∈ S, v ∉ N v) (hsub : ∀ v ∈ S, N v ⊆ S) :
    ∃ xs : List V, xs.Nodup ∧ xs.toFinset = S ∧
      ((orderSeedList N (fun v => 2*b v+1) (fun _ => 0) xs).length : ℚ) ≤
        ∑ v ∈ S, min 1 (((2*b v+1 : ℕ) : ℚ) / ((N v).card+1 : ℕ)) := by
  obtain ⟨xs,hnd,hcov,hcost⟩ := order_exists N (fun v => 2*b v+1) (fun _ => 0) S hn
  refine ⟨xs,hnd,hcov,?_⟩
  rw [← cost_seed_length]
  apply hcost.trans
  unfold potential
  apply Finset.sum_le_sum
  intro v hv
  have he : S ∩ N v = N v := Finset.inter_eq_right.mpr (hsub v hv)
  unfold remain mass
  rw [he,Nat.sub_zero]
  push_cast
  have hpos : 0 < ((N v).card : ℚ)+1 := by positivity
  by_cases hh : (N v).card+1 ≤ 2*b v+1
  · have hq : ((N v).card : ℚ)+1 ≤ 2*(b v : ℚ)+1 := by exact_mod_cast hh
    rw [min_eq_left hq,div_self hpos.ne',min_eq_left]
    exact (le_div_iff₀ hpos).mpr (by simpa using hq)
  · have hq : 2*(b v : ℚ)+1 ≤ ((N v).card : ℚ)+1 := by exact_mod_cast le_of_not_ge hh
    rw [min_eq_right hq,min_eq_right]
    exact (div_le_iff₀ hpos).mpr (by simpa using hq)

theorem seed_membership_prefix (pre post : List V) (v : V) (a : V → ℕ)
    (hnd : (pre ++ v::post).Nodup) :
    v ∈ orderSeedList N r a (pre ++ v::post) ↔
      a v + (pre.filter (fun x => decide (x ∈ N v))).length < r v := by
  have subset : ∀ xs : List V, ∀ a : V → ℕ, ∀ x,
      x ∈ orderSeedList N r a xs → x ∈ xs := by
    intro xs
    induction xs with
    | nil => intro a x hx; simp [orderSeedList] at hx
    | cons y ys ih =>
      intro a x hx
      rw [orderSeedList] at hx
      by_cases h : a y < r y
      · simp only [h,if_true,List.mem_cons] at hx
        exact List.mem_cons.mpr (hx.imp_right (ih (advance N a y) x))
      · rw [if_neg h] at hx
        exact List.mem_cons_of_mem y (ih (advance N a y) x hx)
  induction pre generalizing a with
  | nil =>
    simp only [List.nil_append,List.filter_nil,List.length_nil,Nat.add_zero] at hnd ⊢
    rw [orderSeedList]
    have hn : v ∉ orderSeedList N r (advance N a v) post :=
      fun h => (List.nodup_cons.mp hnd).1 (subset _ _ _ h)
    by_cases h : a v < r v <;> simp [h,hn]
  | cons x pre ih =>
    simp only [List.cons_append] at hnd ⊢
    rw [orderSeedList]
    have hneq : v ≠ x := fun he => (List.nodup_cons.mp hnd).1 (by simp [← he])
    have htail := ih (advance N a x) (List.nodup_cons.mp hnd).2
    by_cases h : a x < r x <;> simp only [h,if_true,if_false,List.mem_cons,hneq,false_or,htail]
    all_goals
      by_cases hx : x ∈ N v <;> simp [advance,hx,Nat.add_assoc,Nat.add_comm]

end Order
end WeightedSeed




#print axioms WeightedSeed.mem_seeds
#print axioms WeightedSeed.priorFail_nonneg
#print axioms WeightedSeed.local_feasible
#print axioms WeightedSeed.priorFail_congr
#print axioms WeightedSeed.distinct_labels_budget
#print axioms WeightedSeed.unique_local
#print axioms WeightedSeed.seed_determines
#print axioms WeightedSeed.feasible_count
#print axioms WeightedSeed.chooseLocal_correct
#print axioms WeightedSeed.step_correct
#print axioms WeightedSeed.sweep_reconstruct
#print axioms WeightedSeed.sweep_recovers_all
#print axioms WeightedSeed.decode_iff
#print axioms WeightedSeed.product_nonneg
#print axioms WeightedSeed.product_union_bound
#print axioms WeightedSeed.weighted_seed_surrogate
#print axioms WeightedSeed.mass_step
#print axioms WeightedSeed.remain_erase
#print axioms WeightedSeed.local_sum
#print axioms WeightedSeed.sum_local_next
#print axioms WeightedSeed.sum_next
#print axioms WeightedSeed.exists_next
#print axioms WeightedSeed.order_exists
#print axioms WeightedSeed.advanceAlong_count
#print axioms WeightedSeed.cost_seed_length
#print axioms WeightedSeed.exact_order_bound
#print axioms WeightedSeed.seed_membership_prefix
