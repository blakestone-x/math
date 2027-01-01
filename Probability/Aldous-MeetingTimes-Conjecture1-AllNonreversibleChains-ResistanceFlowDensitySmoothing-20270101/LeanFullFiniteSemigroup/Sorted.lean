import Layers
namespace AldousMeeting
open scoped BigOperators
variable {V : Type*} [Fintype V] [DecidableEq V]

omit [Fintype V] [DecidableEq V] in
theorem prefix_layers (m : ℕ) (d : ℕ→ℝ) (rank : V→ℕ) (i : V)
    (h : rank i≤m) :
    layerPotential (Finset.range m) d rank i=∑ k∈Finset.range (rank i),d k := by
  unfold layerPotential threshold
  simp_rw [mul_ite,mul_one,mul_zero]
  rw [←Finset.sum_filter]
  congr 1
  ext k
  simp
  omega

omit [DecidableEq V] in
theorem sorted_layers (f : V→ℝ) (x : V) :
    ∃ (m : ℕ) (d : ℕ→ℝ) (r : V→ℕ) (base : ℝ),
      m+1≤Fintype.card V ∧ (∀k∈Finset.range m,0≤d k) ∧
      (∀i,f i=base+layerPotential (Finset.range m) d r i) ∧
      (∀ (i j : V), f i ≤ f j → r i ≤ r j) := by
  classical
  let A : Finset ℝ := Finset.univ.image f
  have hA : 0<A.card := Finset.card_pos.mpr ⟨f x,Finset.mem_image.mpr ⟨x,Finset.mem_univ _,rfl⟩⟩
  let e : Fin A.card ≃o A := A.orderIsoOfFin rfl
  let r : V→ℕ := fun i=>(e.symm ⟨f i,Finset.mem_image.mpr ⟨i,Finset.mem_univ _,rfl⟩⟩).val
  let v : ℕ→ℝ := fun k=>if hk : k<A.card then (e ⟨k,hk⟩).val else 0
  let m:=A.card-1
  have hr (i : V) : r i<A.card := (e.symm ⟨f i,Finset.mem_image.mpr ⟨i,Finset.mem_univ _,rfl⟩⟩).isLt
  have hv (i : V) : v (r i)=f i := by
    unfold v
    rw [dif_pos (hr i)]
    unfold r
    change (e (e.symm _)).val=f i
    simp
  have hvm {k l : ℕ} (hkl : k≤l) (hl : l<A.card) : v k≤v l := by
    have hk : k<A.card := lt_of_le_of_lt hkl hl
    unfold v
    rw [dif_pos hk,dif_pos hl]
    exact e.monotone (show (⟨k,hk⟩:Fin A.card)≤⟨l,hl⟩ from hkl)
  let d : ℕ→ℝ := fun k=>v (k+1)-v k
  refine ⟨m,d,r,v 0,?_,?_,?_,?_⟩
  · have hc : A.card≤Fintype.card V := by
      have H:=Finset.card_image_le (s:=(Finset.univ : Finset V)) (f:=f)
      simpa [A] using H
    unfold m
    omega
  · intro k hk
    have hk' : k<m := Finset.mem_range.mp hk
    unfold d
    apply sub_nonneg.mpr
    apply hvm (by omega)
    unfold m at hk'
    omega
  · intro i
    rw [prefix_layers m d r i (by unfold m; have H:=hr i; omega)]
    unfold d
    rw [Finset.sum_range_sub]
    rw [hv]
    ring
  · intro i j hij
    have hh : (⟨f i,Finset.mem_image.mpr ⟨i,Finset.mem_univ _,rfl⟩⟩:A)≤
                ⟨f j,Finset.mem_image.mpr ⟨j,Finset.mem_univ _,rfl⟩⟩ := hij
    exact e.symm.monotone hh

omit [DecidableEq V] in
theorem energy_add_constant (c : V→V→ℝ) (f : V→ℝ) (b : ℝ) :
    energy c (fun i=>b+f i)=energy c f := by
  unfold energy
  congr 1
  apply Finset.sum_congr rfl
  intro i _
  apply Finset.sum_congr rfl
  intro j _
  ring

omit [DecidableEq V] in
theorem energy_nonnegative (c : V→V→ℝ) (hc : ∀ i j,0≤c i j) (f : V→ℝ) :
    0≤energy c f := by
  unfold energy
  exact div_nonneg (Finset.sum_nonneg (fun i _=>Finset.sum_nonneg (fun j _=>mul_nonneg (hc i j) (sq_nonneg _)))) (by norm_num)

theorem finite_resistance_ordered (J c : V→V→ℝ) (C : ℝ) (x y : V) (f : V→ℝ)
    (hc : ∀ i j,0≤c i j) (hC : 0≤C)
    (hanti : ∀ i j,J j i= -J i j) (hdiv : ∀ i,∑ j,J i j=source x y i)
    (hcap : ∀ i j,|J i j|≤C*c i j) (h : f y≤f x) :
    (f x-f y)^2≤((Fintype.card V-1:ℕ):ℝ)*C*energy c f := by
  obtain ⟨m,d,r,b,hm,hd,hf,hr⟩:=sorted_layers f x
  have H:=layered_resistance J c C x y (Finset.range m) d r hc hC hd hanti hdiv hcap (hr y x h)
  let g:=layerPotential (Finset.range m) d r
  have hf' : f=fun i=>b+g i := funext hf
  rw [hf',energy_add_constant]
  simp only [add_sub_add_left_eq_sub]
  change (g x-g y)^2≤_
  simp only [Finset.card_range] at H
  have hnonneg:=mul_nonneg hC (energy_nonnegative c hc g)
  have hm' : (m:ℝ)≤((Fintype.card V-1:ℕ):ℝ) := by exact_mod_cast (show m≤Fintype.card V-1 by omega)
  calc
    _ ≤ (m:ℝ)*C*energy c g := H
    _ = (m:ℝ)*(C*energy c g) := by ring
    _ ≤ ((Fintype.card V-1:ℕ):ℝ)*(C*energy c g) := mul_le_mul_of_nonneg_right hm' hnonneg
    _ = _ := by ring

theorem finite_resistance (J c : V→V→ℝ) (C : ℝ) (x y : V) (f : V→ℝ)
    (hc : ∀ i j,0≤c i j) (hC : 0≤C)
    (hanti : ∀ i j,J j i= -J i j) (hdiv : ∀ i,∑ j,J i j=source x y i)
    (hcap : ∀ i j,|J i j|≤C*c i j) :
    (f x-f y)^2≤((Fintype.card V-1:ℕ):ℝ)*C*energy c f := by
  by_cases h : f y≤f x
  · exact finite_resistance_ordered J c C x y f hc hC hanti hdiv hcap h
  · have ha : ∀ i j,-J j i= -(-J i j) := by intro i j; rw [hanti i j]
    have hv : ∀ i,∑ j,-J i j=source y x i := by
      intro i
      rw [Finset.sum_neg_distrib,hdiv]
      unfold source
      ring
    have hp : ∀ i j,|-J i j|≤C*c i j := by intro i j; simpa using hcap i j
    have H:=finite_resistance_ordered (fun i j=> -J i j) c C y x f hc hC ha hv hp (le_of_lt (lt_of_not_ge h))
    have heq : (f x-f y)^2=(f y-f x)^2 := by ring
    rwa [heq]

end AldousMeeting

#print axioms AldousMeeting.prefix_layers
#print axioms AldousMeeting.sorted_layers
#print axioms AldousMeeting.energy_add_constant
#print axioms AldousMeeting.energy_nonnegative
#print axioms AldousMeeting.finite_resistance_ordered
#print axioms AldousMeeting.finite_resistance
