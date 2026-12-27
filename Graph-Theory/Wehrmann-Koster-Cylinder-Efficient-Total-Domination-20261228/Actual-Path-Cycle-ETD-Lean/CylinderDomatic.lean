import CylinderETDGraph
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic

noncomputable section
namespace CylinderDomatic

abbrev Color := Fin 3

def full3 (a b c : Color) : Prop := ∀ x : Color, a=x ∨ b=x ∨ c=x
def full4 (a b c d : Color) : Prop := ∀ x : Color, a=x ∨ b=x ∨ c=x ∨ d=x

def missing (a b : Color) : Color :=
  if a≠0 ∧ b≠0 then 0 else if a≠1 ∧ b≠1 then 1 else 2

theorem full3_iff (a b c : Color) :
    full3 a b c ↔ a≠b ∧ a≠c ∧ b≠c := by
  unfold full3
  fin_cases a <;> fin_cases b <;> fin_cases c <;> decide

theorem missing_spec (a b c : Color) :
    full3 a b c ↔ a≠b ∧ c=missing a b := by
  unfold full3
  fin_cases a <;> fin_cases b <;> fin_cases c <;> decide

theorem missing_symm (a b : Color) : missing a b=missing b a := by
  fin_cases a <;> fin_cases b <;> decide

theorem missing_ne_left (a b : Color) (h : a≠b) : missing a b≠a := by
  fin_cases a <;> fin_cases b <;> revert h <;> decide

theorem missing_ne_right (a b : Color) (h : a≠b) : missing a b≠b := by
  fin_cases a <;> fin_cases b <;> revert h <;> decide

theorem missing_involution (a b : Color) (h : a≠b) : missing a (missing a b)=b := by
  fin_cases a <;> fin_cases b <;> revert h <;> decide

theorem full4_repeat (a b c : Color) : full4 a b b c ↔ full3 a b c := by
  simp [full4,full3]

theorem full4_ends_repeat (a b c : Color) : full4 a b c c ↔ full3 a b c := by
  simp [full4,full3]

def Boundary (a b : ZMod n → Color) : Prop :=
  ∀ j, full3 (a (j-1)) (a (j+1)) (b j)

def Middle (a b c : ZMod n → Color) : Prop :=
  ∀ j, full4 (a j) (b (j-1)) (b (j+1)) (c j)

def HeightFour (a b c d : ZMod n → Color) : Prop :=
  Boundary a b ∧ Middle a b c ∧ Middle b c d ∧ Boundary d c

theorem boundary_distinct {a b : ZMod n → Color} (h : Boundary a b) (j : ZMod n) :
    a j≠a (j+2) := by
  have he := ((full3_iff _ _ _).mp (h (j+1))).1
  have h1 : j+1-1=j := by ring
  have h2 : j+1+1=j+2 := by ring
  rwa [h1,h2] at he

theorem boundary_missing {a b : ZMod n → Color} (h : Boundary a b) (j : ZMod n) :
    b j=missing (a (j-1)) (a (j+1)) :=
  ((missing_spec _ _ _).mp (h j)).2

theorem height4_width4_impossible (a b c d : ZMod 4 → Color) :
    ¬HeightFour a b c d := by
  rintro ⟨ha,hb,hc,hd⟩
  have he (j : ZMod 4) : j+2+1=j-1 := by fin_cases j <;> decide
  have hper (x y : ZMod 4 → Color) (h : Boundary x y) (j : ZMod 4) : y j=y (j+2) := by
    rw [boundary_missing h,boundary_missing h,he,show j+2-1=j+1 by ring,missing_symm]
  have hperB := hper a b ha
  have hperC := hper d c hd
  have hEq (j : ZMod 4) : b (j-1)=b (j+1) := by
    have h := hperB (j-1)
    rwa [show j-1+2=j+1 by ring] at h
  have hfull (j : ZMod 4) : full3 (a j) (b (j+1)) (c j) := by
    have h := hb j
    rw [hEq] at h
    exact (full4_repeat _ _ _).mp h
  have hA (j : ZMod 4) : a j=missing (b (j+1)) (c j) := by
    have h : full3 (b (j+1)) (c j) (a j) := by
      have h := hfull j
      unfold full3 at *
      intro x
      rcases h x with ha|hb|hc
      · exact Or.inr (Or.inr ha)
      · exact Or.inl hb
      · exact Or.inr (Or.inl hc)
    exact ((missing_spec _ _ _).mp h).2
  have hcontr : a 0=a 2 := by
    rw [hA 0,hA 2]
    change missing (b 1) (c 0)=missing (b 3) (c 2)
    have hB := hperB 1
    change b 1=b 3 at hB
    rw [hB]
    have hC := hperC 0
    change c 0=c 2 at hC
    rw [hC]
  exact boundary_distinct ha 0 hcontr

def Proper4 (A : ZMod 4 → Color) : Prop := ∀ j, A j≠A (j+1)

def Sector (A B C D : ZMod 4 → Color) : Prop :=
  Proper4 A ∧ Proper4 D ∧
  (∀ j, B j=missing (A j) (A (j+1))) ∧
  (∀ j, C j=missing (D (j-1)) (D j)) ∧
  (∀ j, full4 (A j) (B (j-1)) (B j) (C j)) ∧
  ∀ j, full4 (B j) (C j) (C (j+1)) (D j)

theorem unique_third (a b x y : Color) (hab : a≠b)
    (hxa : x≠a) (hxb : x≠b) (hya : y≠a) (hyb : y≠b) : x=y := by
  have hx := ((missing_spec a b x).mp ((full3_iff a b x).mpr ⟨hab,Ne.symm hxa,Ne.symm hxb⟩)).2
  have hy := ((missing_spec a b y).mp ((full3_iff a b y).mpr ⟨hab,Ne.symm hya,Ne.symm hyb⟩)).2
  exact hx.trans hy.symm

theorem proper_opposite (a b c d : Color)
    (h1 : a≠b) (h2 : b≠c) (h3 : c≠d) (h4 : d≠a) : a=c ∨ b=d := by
  revert h1 h2 h3 h4
  fin_cases a <;> fin_cases b <;> fin_cases c <;> fin_cases d <;> decide

theorem sector_C_forced {A B C D : ZMod 4 → Color} (h : Sector A B C D) (j : ZMod 4)
    (he : A (j-1)=A (j+1)) : C j=A (j-1) := by
  obtain ⟨hA,hD,hB,hC,h2,h3⟩ := h
  have hl := hB (j-1)
  rw [show j-1+1=j by ring] at hl
  have hr := hB j
  rw [← he,missing_symm] at hr
  have hEq : B (j-1)=B j := hl.trans hr.symm
  have hf := h2 j
  rw [hEq] at hf
  have hc := ((missing_spec _ _ _).mp ((full4_repeat _ _ _).mp hf)).2
  rw [hr,missing_symm (A (j-1)) (A j),missing_involution] at hc
  · exact hc
  · have h := hA (j-1)
    rw [show j-1+1=j by ring] at h
    exact Ne.symm h

theorem sector_B_forced {A B C D : ZMod 4 → Color} (h : Sector A B C D) (j : ZMod 4)
    (he : D (j-1)=D (j+1)) : B j=D (j-1) := by
  obtain ⟨hA,hD,hB,hC,h2,h3⟩ := h
  have hl := hC j
  have hr := hC (j+1)
  rw [show j+1-1=j by ring,← he,missing_symm] at hr
  have hEq : C j=C (j+1) := hl.trans hr.symm
  have hf := h3 j
  rw [hEq] at hf
  have hf' : full3 (D j) (C (j+1)) (B j) := by
    have he := (full4_repeat _ _ _).mp hf
    unfold full3 at *
    intro x
    rcases he x with h|h|h <;> aesop
  have hb := ((missing_spec _ _ _).mp hf').2
  rw [hr,missing_symm (D (j-1)) (D j),missing_involution] at hb
  · exact hb
  · have h := hD (j-1)
    rw [show j-1+1=j by ring] at h
    exact Ne.symm h

theorem sector_shift {A B C D : ZMod 4 → Color} (h : Sector A B C D) :
    Sector (fun j => A (j+1)) (fun j => B (j+1)) (fun j => C (j+1)) (fun j => D (j+1)) := by
  obtain ⟨hA,hD,hB,hC,h2,h3⟩ := h
  refine ⟨?_,?_,?_,?_,?_,?_⟩ <;> intro j
  · exact hA (j+1)
  · exact hD (j+1)
  · exact hB (j+1)
  · have he := hC (j+1)
    simpa only [show j+1-1=j by ring,show j-1+1=j by ring] using he
  · have he := h2 (j+1)
    simpa only [show j+1-1=j by ring,show j-1+1=j by ring] using he
  · exact h3 (j+1)

theorem sector_no_equal02 {A B C D : ZMod 4 → Color} (h : Sector A B C D)
    (he : A 0=A 2) : False := by
  have hcopy := h
  obtain ⟨hA,hD,hB,hC,h2,h3⟩ := h
  have hA01 := hA 0
  have hA01' : A 0≠A 1 := by simpa using hA01
  have hC1 := sector_C_forced hcopy 1 (by simpa using he)
  have hC3 := sector_C_forced hcopy 3 (by
    rw [show (3:ZMod 4)-1=2 by decide,show (3:ZMod 4)+1=0 by decide]
    exact he.symm)
  have hc1 : C 1=A 0 := by simpa using hC1
  have hc3 : C 3=A 0 := by simpa [show (3:ZMod 4)-1=2 by decide] using hC3.trans he.symm
  by_cases h13 : A 1=A 3
  · have hC0 := sector_C_forced hcopy 0 (by
      rw [show (0:ZMod 4)-1=3 by decide,show (0:ZMod 4)+1=1 by decide]
      exact h13.symm)
    have hc0 : C 0=A 1 := by rw [show (0:ZMod 4)-1=3 by decide] at hC0; exact hC0.trans h13.symm
    have hC2 := sector_C_forced hcopy 2 (by
      rw [show (2:ZMod 4)-1=1 by decide,show (2:ZMod 4)+1=3 by decide]
      exact h13)
    have hc2 : C 2=A 1 := by simpa using hC2
    have hD01 : D 0≠D 1 := by simpa using hD 0
    have hD12 : D 1≠D 2 := by simpa using hD 1
    have hD30 : D 3≠D 0 := by
      simpa [show (3:ZMod 4)+1=0 by decide] using hD 3
    have h0 := hC 0
    have h1 := hC 1
    have h2 := hC 2
    rw [show (0:ZMod 4)-1=3 by decide,hc0] at h0
    rw [show (1:ZMod 4)-1=0 by decide,hc1] at h1
    rw [show (2:ZMod 4)-1=1 by decide,hc2] at h2
    have hD0x : D 0≠A 0 := by rw [h1]; exact Ne.symm (missing_ne_left _ _ hD01)
    have hD0y : D 0≠A 1 := by rw [h0]; exact Ne.symm (missing_ne_right _ _ hD30)
    have hD1x : D 1≠A 0 := by rw [h1]; exact Ne.symm (missing_ne_right _ _ hD01)
    have hD1y : D 1≠A 1 := by rw [h2]; exact Ne.symm (missing_ne_left _ _ hD12)
    exact hD01 (unique_third _ _ _ _ hA01' hD0x hD0y hD1x hD1y)
  · have h1 := hC 1
    have h3' := hC 3
    rw [show (1:ZMod 4)-1=0 by decide,hc1] at h1
    rw [show (3:ZMod 4)-1=2 by decide,hc3] at h3'
    have hD01 : D 0≠D 1 := by simpa using hD 0
    have hD12 : D 1≠D 2 := by simpa using hD 1
    have hD23 : D 2≠D 3 := by simpa using hD 2
    have hD30 : D 3≠D 0 := by simpa [show (3:ZMod 4)+1=0 by decide] using hD 3
    have hD0x : D 0≠A 0 := by rw [h1]; exact Ne.symm (missing_ne_left _ _ hD01)
    have hD1x : D 1≠A 0 := by rw [h1]; exact Ne.symm (missing_ne_right _ _ hD01)
    have hD2x : D 2≠A 0 := by rw [h3']; exact Ne.symm (missing_ne_left _ _ hD23)
    have hD3x : D 3≠A 0 := by rw [h3']; exact Ne.symm (missing_ne_right _ _ hD23)
    have hD02 := unique_third (A 0) (D 1) (D 0) (D 2) (Ne.symm hD1x) hD0x hD01 hD2x (Ne.symm hD12)
    have hD13 := unique_third (A 0) (D 0) (D 1) (D 3) (Ne.symm hD0x) hD1x (Ne.symm hD01) hD3x hD30
    have hB0 := sector_B_forced hcopy 0 (by
      rw [show (0:ZMod 4)-1=3 by decide,show (0:ZMod 4)+1=1 by decide]
      exact hD13.symm)
    have hB1 := sector_B_forced hcopy 1 (by
      rw [show (1:ZMod 4)-1=0 by decide,show (1:ZMod 4)+1=2 by decide]
      exact hD02)
    have hb0 : B 0=D 3 := by simpa [show (0:ZMod 4)-1=3 by decide] using hB0
    have hb1 : B 1=D 0 := by simpa using hB1
    have hEq : B 0=B 1 := by
      rw [hB 0,hB 1,show (0:ZMod 4)+1=1 by decide,show (1:ZMod 4)+1=2 by decide,← he,missing_symm]
    rw [hb0,hb1] at hEq
    exact hD30 hEq

theorem sector_impossible (A B C D : ZMod 4 → Color) : ¬Sector A B C D := by
  intro h
  have hA := h.1
  have h01 : A 0≠A 1 := by simpa using hA 0
  have h12 : A 1≠A 2 := by simpa using hA 1
  have h23 : A 2≠A 3 := by simpa using hA 2
  have h30 : A 3≠A 0 := by simpa [show (3:ZMod 4)+1=0 by decide] using hA 3
  rcases proper_opposite _ _ _ _ h01 h12 h23 h30 with he|he
  · exact sector_no_equal02 h he
  · apply sector_no_equal02 (sector_shift h)
    simpa using he

def evenSite (j : ZMod 4) : ZMod 8 := (2*j.val:ℕ)
def oddSite (j : ZMod 4) : ZMod 8 := evenSite j+1

theorem evenSite_succ (j : ZMod 4) : evenSite (j+1)=evenSite j+2 := by
  fin_cases j <;> decide

theorem evenSite_pred (j : ZMod 4) : evenSite (j-1)=evenSite j-2 := by
  fin_cases j <;> decide

theorem oddSite_succ (j : ZMod 4) : oddSite (j+1)=oddSite j+2 := by
  fin_cases j <;> decide

theorem oddSite_pred (j : ZMod 4) : oddSite (j-1)=evenSite j-1 := by
  fin_cases j <;> decide

theorem oddSite_left (j : ZMod 4) : oddSite j-1=evenSite j := by simp [oddSite]

theorem oddSite_right (j : ZMod 4) : oddSite j+1=evenSite (j+1) := by
  rw [evenSite_succ,oddSite]
  ring

theorem height4_width8_impossible (a b c d : ZMod 8 → Color) :
    ¬HeightFour a b c d := by
  intro h
  obtain ⟨ha,hb,hc,hd⟩ := h
  let A := a ∘ evenSite
  let B := b ∘ oddSite
  let C := c ∘ evenSite
  let D := d ∘ oddSite
  apply sector_impossible A B C D
  refine ⟨?_,?_,?_,?_,?_,?_⟩
  · intro j
    have he := boundary_distinct ha (evenSite j)
    simpa [A,evenSite_succ] using he
  · intro j
    have he := boundary_distinct hd (oddSite j)
    simpa [D,oddSite_succ] using he
  · intro j
    have he := boundary_missing ha (oddSite j)
    simpa [A,B,oddSite_left,oddSite_right] using he
  · intro j
    have he := boundary_missing hd (evenSite j)
    rw [← oddSite_pred,show evenSite j+1=oddSite j from rfl] at he
    exact he
  · intro j
    have he := hb (evenSite j)
    rw [← oddSite_pred,show evenSite j+1=oddSite j from rfl] at he
    exact he
  · intro j
    have he := hc (oddSite j)
    rw [oddSite_left,oddSite_right] at he
    exact he

open CylinderETD

def Coupon (m n : ℕ) [NeZero n] (color : Site m n → Color) : Prop :=
  ∀ p x, ∃ q, (actualCylinder m n).Adj p q ∧ color q=x

theorem row0_neighbors (j : ZMod n) :
    neighbors (m:=4) (0,j) = {(0,j-1),(0,j+1),(1,j)} := by
  ext p
  rcases p with ⟨r,z⟩
  fin_cases r <;> simp [neighbors_member,Finset.mem_insert,Prod.ext_iff]

theorem row1_neighbors (j : ZMod n) :
    neighbors (m:=4) (1,j) = {(0,j),(1,j-1),(1,j+1),(2,j)} := by
  ext p
  rcases p with ⟨r,z⟩
  fin_cases r <;> simp [neighbors_member,Finset.mem_insert,Prod.ext_iff]

theorem row2_neighbors (j : ZMod n) :
    neighbors (m:=4) (2,j) = {(1,j),(2,j-1),(2,j+1),(3,j)} := by
  ext p
  rcases p with ⟨r,z⟩
  fin_cases r <;> simp [neighbors_member,Finset.mem_insert,Prod.ext_iff]

theorem row3_neighbors (j : ZMod n) :
    neighbors (m:=4) (3,j) = {(3,j-1),(3,j+1),(2,j)} := by
  ext p
  rcases p with ⟨r,z⟩
  fin_cases r <;> simp [neighbors_member,Finset.mem_insert,Prod.ext_iff]

theorem coupon_height4 {n : ℕ} [NeZero n] (hn : 3≤n) (f : Site 4 n → Color)
    (h : Coupon 4 n f) :
    HeightFour (fun j => f (0,j)) (fun j => f (1,j)) (fun j => f (2,j)) (fun j => f (3,j)) := by
  refine ⟨?_,?_,?_,?_⟩
  · intro j x
    obtain ⟨q,hq,hx⟩ := h (0,j) x
    rw [actualCylinder_adj hn,row0_neighbors] at hq
    simp only [Finset.mem_insert,Finset.mem_singleton] at hq
    rcases hq with hq|hq|hq <;> subst q
    · exact Or.inl hx
    · exact Or.inr (Or.inl hx)
    · exact Or.inr (Or.inr hx)
  · intro j x
    obtain ⟨q,hq,hx⟩ := h (1,j) x
    rw [actualCylinder_adj hn,row1_neighbors] at hq
    simp only [Finset.mem_insert,Finset.mem_singleton] at hq
    rcases hq with hq|hq|hq|hq <;> subst q
    · exact Or.inl hx
    · exact Or.inr (Or.inl hx)
    · exact Or.inr (Or.inr (Or.inl hx))
    · exact Or.inr (Or.inr (Or.inr hx))
  · intro j x
    obtain ⟨q,hq,hx⟩ := h (2,j) x
    rw [actualCylinder_adj hn,row2_neighbors] at hq
    simp only [Finset.mem_insert,Finset.mem_singleton] at hq
    rcases hq with hq|hq|hq|hq <;> subst q
    · exact Or.inl hx
    · exact Or.inr (Or.inl hx)
    · exact Or.inr (Or.inr (Or.inl hx))
    · exact Or.inr (Or.inr (Or.inr hx))
  · intro j x
    obtain ⟨q,hq,hx⟩ := h (3,j) x
    rw [actualCylinder_adj hn,row3_neighbors] at hq
    simp only [Finset.mem_insert,Finset.mem_singleton] at hq
    rcases hq with hq|hq|hq <;> subst q
    · exact Or.inl hx
    · exact Or.inr (Or.inl hx)
    · exact Or.inr (Or.inr hx)

theorem actual_height4_width4_no_coupon (f : Site 4 4 → Color) : ¬Coupon 4 4 f := by
  intro h
  exact height4_width4_impossible _ _ _ _ (coupon_height4 (by decide) f h)

theorem actual_height4_width8_no_coupon (f : Site 4 8 → Color) : ¬Coupon 4 8 f := by
  intro h
  exact height4_width8_impossible _ _ _ _ (coupon_height4 (by decide) f h)

def templateColor (rows : List (List ℕ)) (p : Site m n) : Color :=
  Fin.ofNat 3 ((rows.getD p.1.val []).getD p.2.val 0)

theorem check_to_coupon {m n : ℕ} [NeZero n] (hn : 3≤n) (f : Site m n → Color)
    (h : ∀ p x, ∃ q∈neighbors p, f q=x) : Coupon m n f := by
  intro p x
  obtain ⟨q,hq,hx⟩ := h p x
  exact ⟨q,(actualCylinder_adj hn p q).mpr hq,hx⟩

theorem template_m4_n3 : Coupon 4 3 (templateColor [[1,2,0],[1,2,0],[0,1,2],[0,1,2]]) := by
  apply check_to_coupon (by decide)
  decide

def SharedFront {m n p : ℕ} (a : Site m n → Color) (b : Site m p → Color) : Prop :=
  ∀ i : Fin m, a (i,0)=b (i,0) ∧ a (i,1)=b (i,1)

theorem template_4_7 : Coupon 4 7 (templateColor [[1,2,0,1,2,0,0],[1,2,0,1,2,1,2],[0,1,0,1,0,1,2],[0,1,2,2,0,1,2]]) := by
  apply check_to_coupon (by decide)
  decide

theorem template_4_5 : Coupon 4 5 (templateColor [[0,1,1,2,2],[0,2,0,0,1],[0,2,0,0,1],[0,1,1,2,2]]) := by
  apply check_to_coupon (by decide)
  decide

theorem template_4_11 : Coupon 4 11 (templateColor [[0,1,1,2,2,0,1,1,0,2,2],[0,2,0,0,1,0,2,2,0,1,1],[0,2,0,0,1,0,2,2,0,1,1],[0,1,1,2,2,0,1,1,0,2,2]]) := by
  apply check_to_coupon (by decide)
  decide

theorem template_5_5 : Coupon 5 5 (templateColor [[1,2,0,0,1],[0,2,1,2,2],[0,2,1,0,1],[0,2,0,0,1],[0,1,1,2,2]]) := by
  apply check_to_coupon (by decide)
  decide

theorem template_5_6 : Coupon 5 6 (templateColor [[1,2,0,0,2,1],[0,2,1,1,2,0],[0,2,1,0,2,1],[0,2,2,0,1,1],[0,1,1,0,2,2]]) := by
  apply check_to_coupon (by decide)
  decide

theorem template_5_6_second : Coupon 5 6 (templateColor [[0,2,2,0,1,1],[0,1,1,0,2,2],[0,1,1,0,2,2],[0,2,2,0,1,1],[0,1,1,0,2,2]]) := by
  apply check_to_coupon (by decide)
  decide

theorem template_5_7 : Coupon 5 7 (templateColor [[0,2,2,0,0,1,1],[0,1,1,1,2,2,2],[0,1,0,0,0,0,2],[0,2,2,2,1,1,1],[0,1,1,0,0,2,2]]) := by
  apply check_to_coupon (by decide)
  decide

theorem template_6_4 : Coupon 6 4 (templateColor [[2,2,1,0],[1,0,1,0],[1,0,2,2],[1,2,0,1],[0,2,0,2],[0,1,1,2]]) := by
  apply check_to_coupon (by decide)
  decide

theorem template_6_5 : Coupon 6 5 (templateColor [[2,2,1,1,0],[1,0,0,2,0],[1,0,1,2,2],[1,2,1,0,1],[0,2,0,0,1],[0,1,1,2,2]]) := by
  apply check_to_coupon (by decide)
  decide

theorem template_6_6 : Coupon 6 6 (templateColor [[2,2,1,1,0,0],[1,0,0,2,2,1],[1,0,0,1,0,2],[1,2,2,1,0,2],[0,2,2,0,1,1],[0,1,1,0,2,2]]) := by
  apply check_to_coupon (by decide)
  decide

theorem template_6_7 : Coupon 6 7 (templateColor [[2,2,1,0,2,1,0],[1,0,1,0,2,1,0],[1,0,2,2,2,0,2],[1,2,0,1,1,0,2],[0,2,0,2,0,1,2],[0,1,1,2,0,1,2]]) := by
  apply check_to_coupon (by decide)
  decide

theorem template_7_5 : Coupon 7 5 (templateColor [[0,1,1,2,0],[2,2,0,2,1],[1,1,0,2,1],[0,0,1,2,0],[2,2,1,0,1],[2,1,1,0,1],[0,0,2,2,1]]) := by
  apply check_to_coupon (by decide)
  decide

theorem template_7_6 : Coupon 7 6 (templateColor [[0,1,1,2,2,0],[2,2,0,0,1,1],[1,1,1,2,2,0],[0,0,0,2,2,0],[2,2,0,1,1,1],[2,1,1,0,0,2],[0,0,2,2,1,1]]) := by
  apply check_to_coupon (by decide)
  decide

theorem template_7_6_second : Coupon 7 6 (templateColor [[2,2,1,1,0,0],[1,0,0,2,2,1],[2,2,0,1,1,2],[0,1,0,2,0,0],[2,1,0,2,1,1],[2,0,0,1,1,2],[1,1,2,2,0,0]]) := by
  apply check_to_coupon (by decide)
  decide

theorem template_7_7 : Coupon 7 7 (templateColor [[2,2,1,1,2,0,0],[1,0,0,0,2,1,1],[2,2,2,1,1,2,2],[0,1,0,0,0,0,0],[2,1,1,2,2,1,1],[2,0,0,0,1,2,2],[1,1,2,2,1,0,0]]) := by
  apply check_to_coupon (by decide)
  decide

theorem seam_m4pair_7 : SharedFront (m:=4) (n:=3) (p:=7)
    (templateColor [[1,2,0],[1,2,0],[0,1,2],[0,1,2]]) (templateColor [[1,2,0,1,2,0,0],[1,2,0,1,2,1,2],[0,1,0,1,0,1,2],[0,1,2,2,0,1,2]]) := by
  unfold SharedFront
  decide

theorem seam_m5pair56_6 : SharedFront (m:=5) (n:=5) (p:=6)
    (templateColor [[1,2,0,0,1],[0,2,1,2,2],[0,2,1,0,1],[0,2,0,0,1],[0,1,1,2,2]]) (templateColor [[1,2,0,0,2,1],[0,2,1,1,2,0],[0,2,1,0,2,1],[0,2,2,0,1,1],[0,1,1,0,2,2]]) := by
  unfold SharedFront
  decide

theorem seam_m5pair67_7 : SharedFront (m:=5) (n:=6) (p:=7)
    (templateColor [[0,2,2,0,1,1],[0,1,1,0,2,2],[0,1,1,0,2,2],[0,2,2,0,1,1],[0,1,1,0,2,2]]) (templateColor [[0,2,2,0,0,1,1],[0,1,1,1,2,2,2],[0,1,0,0,0,0,2],[0,2,2,2,1,1,1],[0,1,1,0,0,2,2]]) := by
  unfold SharedFront
  decide

theorem seam_m6blocks_5 : SharedFront (m:=6) (n:=4) (p:=5)
    (templateColor [[2,2,1,0],[1,0,1,0],[1,0,2,2],[1,2,0,1],[0,2,0,2],[0,1,1,2]]) (templateColor [[2,2,1,1,0],[1,0,0,2,0],[1,0,1,2,2],[1,2,1,0,1],[0,2,0,0,1],[0,1,1,2,2]]) := by
  unfold SharedFront
  decide

theorem seam_m6blocks_6 : SharedFront (m:=6) (n:=4) (p:=6)
    (templateColor [[2,2,1,0],[1,0,1,0],[1,0,2,2],[1,2,0,1],[0,2,0,2],[0,1,1,2]]) (templateColor [[2,2,1,1,0,0],[1,0,0,2,2,1],[1,0,0,1,0,2],[1,2,2,1,0,2],[0,2,2,0,1,1],[0,1,1,0,2,2]]) := by
  unfold SharedFront
  decide

theorem seam_m6blocks_7 : SharedFront (m:=6) (n:=4) (p:=7)
    (templateColor [[2,2,1,0],[1,0,1,0],[1,0,2,2],[1,2,0,1],[0,2,0,2],[0,1,1,2]]) (templateColor [[2,2,1,0,2,1,0],[1,0,1,0,2,1,0],[1,0,2,2,2,0,2],[1,2,0,1,1,0,2],[0,2,0,2,0,1,2],[0,1,1,2,0,1,2]]) := by
  unfold SharedFront
  decide

theorem seam_m7pair56_6 : SharedFront (m:=7) (n:=5) (p:=6)
    (templateColor [[0,1,1,2,0],[2,2,0,2,1],[1,1,0,2,1],[0,0,1,2,0],[2,2,1,0,1],[2,1,1,0,1],[0,0,2,2,1]]) (templateColor [[0,1,1,2,2,0],[2,2,0,0,1,1],[1,1,1,2,2,0],[0,0,0,2,2,0],[2,2,0,1,1,1],[2,1,1,0,0,2],[0,0,2,2,1,1]]) := by
  unfold SharedFront
  decide

theorem seam_m7pair67_7 : SharedFront (m:=7) (n:=6) (p:=7)
    (templateColor [[2,2,1,1,0,0],[1,0,0,2,2,1],[2,2,0,1,1,2],[0,1,0,2,0,0],[2,1,0,2,1,1],[2,0,0,1,1,2],[1,1,2,2,0,0]]) (templateColor [[2,2,1,1,2,0,0],[1,0,0,0,2,1,1],[2,2,2,1,1,2,2],[0,1,0,0,0,0,0],[2,1,1,2,2,1,1],[2,0,0,0,1,2,2],[1,1,2,2,1,0,0]]) := by
  unfold SharedFront
  decide

end CylinderDomatic

#print axioms CylinderDomatic.full3_iff
#print axioms CylinderDomatic.missing_spec
#print axioms CylinderDomatic.missing_symm
#print axioms CylinderDomatic.missing_ne_left
#print axioms CylinderDomatic.missing_ne_right
#print axioms CylinderDomatic.missing_involution
#print axioms CylinderDomatic.full4_repeat
#print axioms CylinderDomatic.full4_ends_repeat
#print axioms CylinderDomatic.boundary_distinct
#print axioms CylinderDomatic.boundary_missing
#print axioms CylinderDomatic.height4_width4_impossible
#print axioms CylinderDomatic.unique_third
#print axioms CylinderDomatic.proper_opposite
#print axioms CylinderDomatic.sector_C_forced
#print axioms CylinderDomatic.sector_B_forced
#print axioms CylinderDomatic.sector_shift
#print axioms CylinderDomatic.sector_no_equal02
#print axioms CylinderDomatic.sector_impossible
#print axioms CylinderDomatic.evenSite_succ
#print axioms CylinderDomatic.evenSite_pred
#print axioms CylinderDomatic.oddSite_succ
#print axioms CylinderDomatic.oddSite_pred
#print axioms CylinderDomatic.oddSite_left
#print axioms CylinderDomatic.oddSite_right
#print axioms CylinderDomatic.height4_width8_impossible
#print axioms CylinderDomatic.row0_neighbors
#print axioms CylinderDomatic.row1_neighbors
#print axioms CylinderDomatic.row2_neighbors
#print axioms CylinderDomatic.row3_neighbors
#print axioms CylinderDomatic.coupon_height4
#print axioms CylinderDomatic.actual_height4_width4_no_coupon
#print axioms CylinderDomatic.actual_height4_width8_no_coupon
#print axioms CylinderDomatic.check_to_coupon
#print axioms CylinderDomatic.template_m4_n3
#print axioms CylinderDomatic.template_4_7
#print axioms CylinderDomatic.template_4_5
#print axioms CylinderDomatic.template_4_11
#print axioms CylinderDomatic.template_5_5
#print axioms CylinderDomatic.template_5_6
#print axioms CylinderDomatic.template_5_6_second
#print axioms CylinderDomatic.template_5_7
#print axioms CylinderDomatic.template_6_4
#print axioms CylinderDomatic.template_6_5
#print axioms CylinderDomatic.template_6_6
#print axioms CylinderDomatic.template_6_7
#print axioms CylinderDomatic.template_7_5
#print axioms CylinderDomatic.template_7_6
#print axioms CylinderDomatic.template_7_6_second
#print axioms CylinderDomatic.template_7_7
#print axioms CylinderDomatic.seam_m4pair_7
#print axioms CylinderDomatic.seam_m5pair56_6
#print axioms CylinderDomatic.seam_m5pair67_7
#print axioms CylinderDomatic.seam_m6blocks_5
#print axioms CylinderDomatic.seam_m6blocks_6
#print axioms CylinderDomatic.seam_m6blocks_7
#print axioms CylinderDomatic.seam_m7pair56_6
#print axioms CylinderDomatic.seam_m7pair67_7
