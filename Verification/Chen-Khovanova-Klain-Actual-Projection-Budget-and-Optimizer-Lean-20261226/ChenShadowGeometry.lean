import ChenShadow
open scoped BigOperators
open Finset
namespace ChenShadow

theorem hidden_support_budget {m : ℕ} (hm : 3 ≤ m)
    (K : (Fin m → ℝ) → Prop) (a b : ℝ) (hK : Hidden K)
    (ha : ∀ i, ∃ x, K x ∧ x i = -a)
    (hb : ∀ i j, i ≠ j → ∃ x, K x ∧ x i+x j = -b) :
    ((m:ℝ)-2)*a+b ≤ 1 := by
  classical
  let i : Fin m := ⟨0, by omega⟩
  let j : Fin m := ⟨1, by omega⟩
  have hij : i ≠ j := by
    intro h
    have h' := congrArg Fin.val h
    dsimp [i,j] at h'
    omega
  let w : Fin m → ℝ := fun k => (if k=i then 1 else 0)-(if k=j then 1 else 0)
  have hsum : ∑ k, w k = 0 := by
    simp [w,sum_sub_distrib]
  have hn : w ≠ 0 := by
    intro h
    have hh := congrFun h i
    simp [w,hij] at hh
  obtain ⟨c,hc,hcx⟩ := hK w hsum hn
  have hcis : ∀ k, k ≠ i → k ≠ j → a ≤ c k := by
    intro k hki hkj
    obtain ⟨x,hx,hxk⟩ := ha k
    obtain ⟨τ,hτ⟩ := hcx x hx
    have hh := hτ k
    simp [w,hki,hkj,hxk] at hh
    linarith
  have hcij : b ≤ c i+c j := by
    obtain ⟨x,hx,hxij⟩ := hb i j hij
    obtain ⟨τ,hτ⟩ := hcx x hx
    have h1 := hτ i
    have h2 := hτ j
    simp [w,hij] at h1
    simp [w,Ne.symm hij] at h2
    linarith
  let S := (univ.erase i : Finset (Fin m)).erase j
  have hiU : i ∈ (univ : Finset (Fin m)) := mem_univ _
  have hjU : j ∈ (univ.erase i : Finset (Fin m)) := by simp [Ne.symm hij]
  have hcard : S.card = m-2 := by
    dsimp [S]
    rw [card_erase_of_mem hjU,card_erase_of_mem hiU,card_univ,Fintype.card_fin]
    omega
  have hbound : ∑ _k ∈ S, a ≤ ∑ k ∈ S, c k := by
    apply sum_le_sum
    intro k hk
    have hjk := (mem_erase.mp hk).1
    have hik := (mem_erase.mp (mem_erase.mp hk).2).1
    exact hcis k hik hjk
  have hs1 := sum_erase_add univ c hiU
  have hs2 := sum_erase_add (univ.erase i) c hjU
  change ∑ k ∈ S, c k+c j = ∑ k ∈ univ.erase i, c k at hs2
  rw [sum_const,hcard,nsmul_eq_mul] at hbound
  have hcast : ((m-2:ℕ):ℝ)=(m:ℝ)-2 := by rw [Nat.cast_sub (show 2 ≤ m by omega)]; norm_num
  rw [hcast] at hbound
  linarith

theorem polytope_support_attainment {m : ℕ} (hm : 3 ≤ m)
    (a b : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b)
    (hab : b ≤ 2*a) (hl : ((m:ℝ)-2)*a ≤ ((m:ℝ)-1)*b)
    (i j : Fin m) (hij : i ≠ j) :
    ∃ x, P a b x ∧ x i = -a ∧ x i+x j = -b := by
  classical
  have hden : 0 < (m:ℝ)-2 := by
    have h : (3:ℝ) ≤ m := by exact_mod_cast hm
    linarith
  let d := b/((m:ℝ)-2)
  have hd : 0 ≤ d := div_nonneg hb hden.le
  have hda : a ≤ b+d := by
    have h : (a-b)*((m:ℝ)-2) ≤ b := by nlinarith
    have hh := (le_div_iff₀ hden).mpr h
    linarith
  let x : Fin m → ℝ := fun k => if k=i then -a else if k=j then a-b else d
  have hxi : x i=-a := by simp [x]
  have hxj : x j=a-b := by simp [x,Ne.symm hij]
  have hxo : ∀ k, k ≠ i → k ≠ j → x k=d := fun k hki hkj => by simp [x,hki,hkj]
  refine ⟨x,⟨?_,?_,?_⟩,hxi,by linarith⟩
  · let S := (univ.erase i : Finset (Fin m)).erase j
    have hiU : i ∈ (univ : Finset (Fin m)) := mem_univ _
    have hjU : j ∈ (univ.erase i : Finset (Fin m)) := by simp [Ne.symm hij]
    have hcard : S.card=m-2 := by
      dsimp [S]
      rw [card_erase_of_mem hjU,card_erase_of_mem hiU,card_univ,Fintype.card_fin]
      omega
    have hs : ∑ k ∈ S, x k = ((m:ℝ)-2)*d := by
      calc
        _ = ∑ _k ∈ S, d := by
          apply sum_congr rfl
          intro k hk
          exact hxo k (mem_erase.mp (mem_erase.mp hk).2).1 (mem_erase.mp hk).1
        _ = _ := by
          rw [sum_const,hcard,nsmul_eq_mul,Nat.cast_sub (show 2 ≤ m by omega)]
          norm_num
    have hs1 := sum_erase_add univ x hiU
    have hs2 := sum_erase_add (univ.erase i) x hjU
    change ∑ k ∈ S, x k+x j = ∑ k ∈ univ.erase i, x k at hs2
    have hdc : ((m:ℝ)-2)*d=b := by dsimp [d]; field_simp
    linarith
  · intro k
    by_cases hki : k=i
    · subst k; rw [hxi]
    by_cases hkj : k=j
    · subst k; rw [hxj]; linarith
    rw [hxo _ hki hkj]
    linarith
  · intro k l hne
    by_cases hki : k=i
    · subst k
      rw [hxi]
      by_cases hlj : l=j
      · subst l; rw [hxj]; linarith
      rw [hxo l (Ne.symm hne) hlj]; linarith
    by_cases hli : l=i
    · subst l
      rw [hxi]
      by_cases hkj : k=j
      · subst k; rw [hxj]; linarith
      rw [hxo k hki hkj]; linarith
    by_cases hkj : k=j
    · subst k
      rw [hxj,hxo l hli (Ne.symm hne)]; linarith
    by_cases hlj : l=j
    · subst l
      rw [hxj,hxo k hki hkj]; linarith
    rw [hxo k hki hkj,hxo l hli hlj]; linarith

theorem actual_polytope_hidden_iff_budget {m : ℕ} (hm : 3 ≤ m)
    (a b : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b)
    (hab : b ≤ 2*a) (hl : ((m:ℝ)-2)*a ≤ ((m:ℝ)-1)*b) :
    Hidden (P (m:=m) a b) ↔ ((m:ℝ)-2)*a+b ≤ 1 := by
  refine ⟨fun h => ?_,actual_polytope_hidden hm a b hab⟩
  apply hidden_support_budget hm _ a b h
  · intro i
    have hj : ∃ j : Fin m, i ≠ j := by
      by_cases h0 : i.val=0
      · refine ⟨⟨1,by omega⟩,fun he => ?_⟩
        have h := congrArg Fin.val he
        simp [h0] at h
      · refine ⟨⟨0,by omega⟩,fun he => ?_⟩
        exact h0 (congrArg Fin.val he)
    obtain ⟨j,hij⟩ := hj
    obtain ⟨x,hx,hxi,_⟩ := polytope_support_attainment hm a b ha hb hab hl i j hij
    exact ⟨x,hx,hxi⟩
  · intro i j hij
    obtain ⟨x,hx,_,hxij⟩ := polytope_support_attainment hm a b ha hb hab hl i j hij
    exact ⟨x,hx,hxij⟩

theorem simplex_upper_coordinate {m : ℕ} (hm : 3 ≤ m) (x : Fin m → ℝ)
    (hxsum : (∑ k, x k)=0) (hx : ∀ k, -(1/(m:ℝ)) ≤ x k) (i : Fin m) :
    x i ≤ ((m:ℝ)-1)/m := by
  have hi : i ∈ (univ : Finset (Fin m)) := mem_univ _
  have h := sum_erase_add univ x hi
  have hl : ∑ _k ∈ univ.erase i, -(1/(m:ℝ)) ≤ ∑ k ∈ univ.erase i, x k :=
    sum_le_sum (fun k _ => hx k)
  rw [sum_const,card_erase_of_mem hi,card_univ,Fintype.card_fin,nsmul_eq_mul,
    Nat.cast_sub (show 1 ≤ m by omega)] at hl
  norm_num at hl
  rw [div_eq_mul_inv]
  linarith

def Interpolation {m : ℕ} (u v : ℝ) (z : Fin m → ℝ) : Prop :=
  ∃ x y : Fin m → ℝ, (∑ k, x k)=0 ∧ (∑ k,y k)=0 ∧
     (∀ k, -(1/(m:ℝ)) ≤ x k) ∧ (∀ k, -(1/(m:ℝ)) ≤ y k) ∧
     ∀ k, z k=u*x k-v*y k

theorem strict_interpolation_witness {m : ℕ} (hm : 4 ≤ m) (u v : ℝ)
    (hu : 0 ≤ u) (hv : 0 < v) :
    let a := (u+((m:ℝ)-1)*v)/m
    let b := (2*u+((m:ℝ)-2)*v)/m
    ∃ z, P (m:=m) a b z ∧ ¬Interpolation u v z := by
  classical
  dsimp
  let a := (u+((m:ℝ)-1)*v)/m
  let b := (2*u+((m:ℝ)-2)*v)/m
  have hm4 : (4:ℝ) ≤ m := by exact_mod_cast hm
  have hmpos : 0 < (m:ℝ) := by linarith
  have hb : 0 ≤ b := by
    apply div_nonneg _ hmpos.le
    nlinarith
  have hba : b/2 ≤ a := by
    dsimp [a,b]
    apply (le_div_iff₀ hmpos).mpr
    field_simp
    nlinarith
  let i : Fin m := ⟨0,by omega⟩
  let z : Fin m → ℝ := fun k => if k=i then ((m:ℝ)-1)*b/2 else -b/2
  have hzi : z i=((m:ℝ)-1)*b/2 := by simp [z]
  have hzo (k : Fin m) (hk : k ≠ i) : z k=-b/2 := by simp [z,hk]
  refine ⟨z,⟨?_,?_,?_⟩,?_⟩
  · have hi : i ∈ (univ : Finset (Fin m)) := mem_univ _
    have hh := sum_erase_add univ z hi
    have hs : ∑ k ∈ univ.erase i, z k = ((m:ℝ)-1)*(-b/2) := by
      calc
        _ = ∑ _k ∈ univ.erase i, -b/2 := by
          apply sum_congr rfl
          intro k hk
          exact hzo k (mem_erase.mp hk).1
        _ = _ := by
          rw [sum_const,card_erase_of_mem hi,card_univ,Fintype.card_fin,
            nsmul_eq_mul,Nat.cast_sub (show 1 ≤ m by omega)]
          norm_num
    rw [hs,hzi] at hh
    linarith
  · intro k
    by_cases hk : k=i
    · subst k; rw [hzi]; nlinarith
    rw [hzo k hk]; linarith
  · intro k l hne
    by_cases hk : k=i
    · subst k; rw [hzi,hzo l (Ne.symm hne)]; nlinarith
    by_cases hl : l=i
    · subst l; rw [hzo k hk,hzi]; nlinarith
    rw [hzo k hk,hzo l hl]; linarith
  · rintro ⟨x,y,hxsum,hysum,hx,hy,hz⟩
    have hxu := simplex_upper_coordinate (show 3 ≤ m by omega) x hxsum hx i
    have hyl := hy i
    have hupper := mul_le_mul_of_nonneg_left hxu hu
    have hlower := mul_le_mul_of_nonneg_left hyl hv.le
    have hzi' := hz i
    rw [hzi] at hzi'
    have hgap : ((m:ℝ)-1)*b/2 - (u*(((m:ℝ)-1)/m)+v*(1/m)) =
        ((m:ℝ)-3)*v/2 := by dsimp [b]; field_simp; ring
    have hstrict : 0 < ((m:ℝ)-3)*v/2 := div_pos (mul_pos (by linarith) hv) (by norm_num)
    linarith

theorem simplex_upper_pair {m : ℕ} (hm : 3 ≤ m) (y : Fin m → ℝ)
    (hsum : (∑ k,y k)=0) (hy : ∀ k, -(1/(m:ℝ)) ≤ y k)
    (i j : Fin m) (hij : i ≠ j) :
    y i+y j ≤ ((m:ℝ)-2)/m := by
  classical
  let S := (univ.erase i : Finset (Fin m)).erase j
  have hi : i ∈ (univ : Finset (Fin m)) := mem_univ _
  have hj : j ∈ (univ.erase i : Finset (Fin m)) := by simp [Ne.symm hij]
  have hcard : S.card=m-2 := by
    dsimp [S]
    rw [card_erase_of_mem hj,card_erase_of_mem hi,card_univ,Fintype.card_fin]
    omega
  have h : ∑ _k ∈ S, -(1/(m:ℝ)) ≤ ∑ k ∈ S, y k := sum_le_sum (fun k _ => hy k)
  rw [sum_const,hcard,nsmul_eq_mul,Nat.cast_sub (show 2 ≤ m by omega)] at h
  norm_num at h
  have hs1 := sum_erase_add univ y hi
  have hs2 := sum_erase_add (univ.erase i) y hj
  change ∑ k ∈ S, y k+y j = ∑ k ∈ univ.erase i,y k at hs2
  rw [div_eq_mul_inv]
  linarith

theorem interpolation_subset_polytope {m : ℕ} (hm : 3 ≤ m) (u v : ℝ)
    (hu : 0 ≤ u) (hv : 0 ≤ v) :
    let a := (u+((m:ℝ)-1)*v)/m
    let b := (2*u+((m:ℝ)-2)*v)/m
    ∀ z, Interpolation (m:=m) u v z → P a b z := by
  dsimp
  intro z hz
  obtain ⟨x,y,hxs,hys,hx,hy,hz⟩ := hz
  refine ⟨?_,?_,?_⟩
  · simp [hz,sum_sub_distrib,←mul_sum,hxs,hys]
  · intro i
    have h1 := mul_le_mul_of_nonneg_left (hx i) hu
    have h2 := mul_le_mul_of_nonneg_left (simplex_upper_coordinate hm y hys hy i) hv
    rw [hz]
    have he : -((u+((m:ℝ)-1)*v)/m) =
      u*(-(1/(m:ℝ)))-v*(((m:ℝ)-1)/m) := by ring
    rw [he]; linarith
  · intro i j hij
    have h1 := mul_le_mul_of_nonneg_left (hx i) hu
    have h2 := mul_le_mul_of_nonneg_left (hx j) hu
    have h3 := mul_le_mul_of_nonneg_left (simplex_upper_pair hm y hys hy i j hij) hv
    rw [hz,hz]
    have he : -((2*u+((m:ℝ)-2)*v)/m) =
      u*(-(1/(m:ℝ)))+u*(-(1/(m:ℝ)))-v*(((m:ℝ)-2)/m) := by ring
    rw [he]; nlinarith

theorem actual_strict_hidden_interpolation_enlargement {m : ℕ} (hm : 4 ≤ m) (u v : ℝ)
    (hu : 0 ≤ u) (hv : 0 < v) (hbudget : u+((m:ℝ)-2)*v ≤ 1) :
    let a := (u+((m:ℝ)-1)*v)/m
    let b := (2*u+((m:ℝ)-2)*v)/m
    Hidden (P (m:=m) a b) ∧
    (∀ z : Fin m → ℝ, Interpolation u v z → P a b z) ∧
    ∃ z : Fin m → ℝ, P a b z ∧ ¬Interpolation u v z := by
  dsimp
  have hm3 : 3 ≤ m := by omega
  have hmpos : 0 < (m:ℝ) := by exact_mod_cast (show 0 < m by omega)
  refine ⟨?_,interpolation_subset_polytope hm3 u v hu hv.le,
    strict_interpolation_witness hm u v hu hv⟩
  apply actual_polytope_hidden hm3
  · have h : 2*((u+((m:ℝ)-1)*v)/m)-(2*u+((m:ℝ)-2)*v)/m=v := by field_simp;ring
    linarith
  · have h : ((m:ℝ)-2)*((u+((m:ℝ)-1)*v)/m)+(2*u+((m:ℝ)-2)*v)/m=
        u+((m:ℝ)-2)*v := by field_simp;ring
    linarith

#print axioms simplex_upper_pair
#print axioms interpolation_subset_polytope
#print axioms actual_strict_hidden_interpolation_enlargement
#print axioms simplex_upper_coordinate
#print axioms strict_interpolation_witness
#print axioms hidden_support_budget
#print axioms polytope_support_attainment
#print axioms actual_polytope_hidden_iff_budget
end ChenShadow
