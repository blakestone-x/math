import CylinderInjectiveGraph
import CylinderDomaticCompose

namespace CylinderInjective
open CylinderETD
section Minimum
variable {m n : ℕ} [NeZero n]

def Inj {C : Type*} (f : Site m n → C) : Prop :=
  ∀ v x y, (actualCylinder m n).Adj v x → (actualCylinder m n).Adj v y → x≠y → f x≠f y

def QuadDistinct {C : Type*} (a b c d : C) : Prop :=
  a≠b ∧ a≠c ∧ a≠d ∧ b≠c ∧ b≠d ∧ c≠d

theorem restrict_torus_pattern {r : ℕ} [NeZero r] {C : Type*}
    (hn : 3≤n) (F : ZMod r → ZMod n → C)
    (hF : ∀ i j, QuadDistinct (F i (j-1)) (F i (j+1)) (F (i-1) j) (F (i+1) j)) :
    ∃ f : Site m n → C, Inj f := by
  let f : Site m n → C := fun q=>F (q.1.val:ZMod r) q.2
  refine ⟨f,?_⟩
  intro v x y hx hy hxy
  let i := v.1
  let j := v.2
  let u : ZMod r := i.val
  have slots (q : Site m n) (hq : (actualCylinder m n).Adj v q) :
      (q.1=i ∧ q.2=j-1 ∧ f q=F u (j-1)) ∨
      (q.1=i ∧ q.2=j+1 ∧ f q=F u (j+1)) ∨
      (q.1.val+1=i.val ∧ q.2=j ∧ f q=F (u-1) j) ∨
      (i.val+1=q.1.val ∧ q.2=j ∧ f q=F (u+1) j) := by
    have h := (actualCylinder_adj hn v q).mp hq
    rw [neighbors_member] at h
    rcases h with ⟨hi,hj|hj⟩ | ⟨hi|hi,hj⟩
    · exact Or.inl ⟨hi,hj,by dsimp [f,u]; rw [hi,hj]⟩
    · exact Or.inr (Or.inl ⟨hi,hj,by dsimp [f,u]; rw [hi,hj]⟩)
    · refine Or.inr (Or.inr (Or.inl ⟨hi,hj,?_⟩))
      have he : (q.1.val:ZMod r)=u-1 := by
        dsimp [u]
        have h := congrArg (fun a:ℕ=>(a:ZMod r)) hi
        push_cast at h
        linear_combination h
      dsimp [f]
      rw [he,hj]
    · refine Or.inr (Or.inr (Or.inr ⟨hi,hj,?_⟩))
      have he : (q.1.val:ZMod r)=u+1 := by
        dsimp [u]
        have h := congrArg (fun a:ℕ=>(a:ZMod r)) hi
        push_cast at h
        exact h.symm
      dsimp [f]
      rw [he,hj]
  obtain ⟨hLR,hLN,hLS,hRN,hRS,hNS⟩ := hF u j
  rcases slots x hx with ⟨hx1,hx2,hx3⟩|⟨hx1,hx2,hx3⟩|⟨hx1,hx2,hx3⟩|⟨hx1,hx2,hx3⟩ <;>
    rcases slots y hy with ⟨hy1,hy2,hy3⟩|⟨hy1,hy2,hy3⟩|⟨hy1,hy2,hy3⟩|⟨hy1,hy2,hy3⟩ <;>
    rw [hx3,hy3]
  all_goals first
    | exact hLR
    | exact hLR.symm
    | exact hLN
    | exact hLN.symm
    | exact hRN
    | exact hRN.symm
    | exact hLS
    | exact hLS.symm
    | exact hRS
    | exact hRS.symm
    | exact hNS
    | exact hNS.symm
    | exfalso
      apply hxy
      apply Prod.ext
      · apply Fin.ext
        first | rw [hx1,hy1] | omega
      · rw [hx2,hy2]

def zeroStep (n t : ℕ) : Prop := t<2*(n%5) ∧ t%2=0

instance (n t : ℕ) : Decidable (zeroStep n t) := by unfold zeroStep; infer_instance

def columnCount (n t : ℕ) : ℕ := t-min (n%5) ((t+1)/2)

theorem columnCount_succ (n t : ℕ) :
    columnCount n (t+1)=columnCount n t+(if zeroStep n t then 0 else 1) := by
  unfold columnCount zeroStep
  split_ifs <;> omega

omit [NeZero n] in
theorem columnCount_end (hn : 5≤n) : columnCount n n=n-n%5 := by
  unfold columnCount
  omega

theorem no_adjacent_zero (hn : 5≤n) (j : ZMod n) :
    ¬ (zeroStep n j.val ∧ zeroStep n (j+1).val) := by
  have hj := ZMod.val_lt j
  haveI : Fact (1<n) := ⟨by omega⟩
  rw [ZMod.val_add,ZMod.val_one]
  by_cases h : j.val+1<n
  · rw [Nat.mod_eq_of_lt h]
    unfold zeroStep
    omega
  · have he : j.val+1=n := by omega
    rw [he,Nat.mod_self]
    unfold zeroStep
    have hr : n%5<5 := Nat.mod_lt _ (by decide)
    have hn' : 5+n%5≤n := by omega
    omega

def col5 (j : ZMod n) : ZMod 5 := (columnCount n j.val:ℕ)

theorem col5_step (hn : 5≤n) (j : ZMod n) :
    col5 (j+1)-col5 j=(if zeroStep n j.val then 0 else 1) := by
  have hj := ZMod.val_lt j
  letI : Fact (1<n) := ⟨by omega⟩
  have hh : (j+1).val=(j.val+1)%n := by rw [ZMod.val_add,ZMod.val_one]
  unfold col5
  rw [hh]
  by_cases h : j.val+1<n
  · rw [Nat.mod_eq_of_lt h,columnCount_succ,Nat.cast_add]
    split_ifs <;> simp
  · have he : j.val+1=n := by omega
    have hc := columnCount_succ n j.val
    rw [he,columnCount_end hn] at hc
    have hz : ((n-n%5:ℕ):ZMod 5)=0 := by
      have h5 : 5∣n-n%5 := by omega
      exact (ZMod.natCast_eq_zero_iff _ _).mpr h5
    have hc' := congrArg (fun t:ℕ=>(t:ZMod 5)) hc
    change ((n-n%5:ℕ):ZMod 5)=((columnCount n j.val+(if zeroStep n j.val then 0 else 1):ℕ):ZMod 5) at hc'
    rw [hz,Nat.cast_add] at hc'
    rw [he,Nat.mod_self]
    have h0 : columnCount n 0=0 := by simp [columnCount]
    rw [h0,Nat.cast_zero]
    split_ifs at hc' ⊢ <;> push_cast at hc' <;> linear_combination hc'

def f5 (i : ZMod 5) (j : ZMod n) : ZMod 5 := 2*i+col5 j

theorem offset_quad (x y : ZMod 5) (hx : x=0 ∨ x=1) (hy : y=0 ∨ y=1)
    (hn : ¬ (x=0 ∧ y=0)) : QuadDistinct (-x) y (-2) 2 := by
  rcases hx with rfl|rfl <;> rcases hy with rfl|rfl
  · exact False.elim (hn ⟨rfl,rfl⟩)
  · unfold QuadDistinct; decide
  · unfold QuadDistinct; decide
  · unfold QuadDistinct; decide

theorem f5_quad (hn : 5≤n) (i : ZMod 5) (j : ZMod n) :
    QuadDistinct (f5 i (j-1)) (f5 i (j+1)) (f5 (i-1) j) (f5 (i+1) j) := by
  let x := if zeroStep n (j-1).val then (0:ZMod 5) else 1
  let y := if zeroStep n j.val then (0:ZMod 5) else 1
  have hx : x=0 ∨ x=1 := by dsimp [x]; split_ifs <;> simp
  have hy : y=0 ∨ y=1 := by dsimp [y]; split_ifs <;> simp
  have hxy : ¬ (x=0 ∧ y=0) := by
    have h := no_adjacent_zero hn (j-1)
    rw [sub_add_cancel] at h
    dsimp [x,y]
    split_ifs <;> simp_all <;> decide
  have h := offset_quad x y hx hy hxy
  have h1 := col5_step hn (j-1)
  rw [sub_add_cancel] at h1
  have h2 := col5_step hn j
  change col5 j-col5 (j-1)=x at h1
  change col5 (j+1)-col5 j=y at h2
  let z := f5 i j
  have hL : f5 i (j-1)=z-x := by dsimp [f5,z]; linear_combination -h1
  have hR : f5 i (j+1)=z+y := by dsimp [f5,z]; linear_combination h2
  have hN : f5 (i-1) j=z-2 := by dsimp [f5,z]; ring
  have hS : f5 (i+1) j=z+2 := by dsimp [f5,z]; ring
  rw [hL,hR,hN,hS]
  unfold QuadDistinct at h ⊢
  simpa [sub_eq_add_neg] using h

theorem five_large (hn : 5≤n) : ∃ c : Site m n→ZMod 5, Inj c :=
  restrict_torus_pattern (by omega) f5 (f5_quad hn)

def table3 (i : ZMod 6) (j : ZMod 3) : ZMod 5 :=
  (([[0,1,2],[0,1,3],[2,4,3],[1,4,0],[1,3,0],[4,3,2]] : List (List (ZMod 5)))[i.val]!)[j.val]!

theorem table3_quad (i : ZMod 6) (j : ZMod 3) :
    QuadDistinct (table3 i (j-1)) (table3 i (j+1)) (table3 (i-1) j) (table3 (i+1) j) := by
  unfold QuadDistinct
  fin_cases i <;> fin_cases j <;> decide

theorem five_three : ∃ c : Site m 3→ZMod 5, Inj c :=
  restrict_torus_pattern (by decide) table3 table3_quad

noncomputable def eqV4 : V ≃ Fin 4 :=
  Fintype.equivFinOfCardEq (by rw [Fintype.card_prod,ZMod.card])

theorem inj_comp {C D : Type*} (f : Site m n → C) (hf : Inj f)
    (g : C → D) (hg : Function.Injective g) : Inj (g ∘ f) := by
  intro v x y hx hy he
  exact fun h=>hf v x y hx hy he (hg h)

theorem four_fin {m n : ℕ} [NeZero n] :
    (∃ c : Site m n→Fin 4, Inj c) ↔ ∃ c : Site m n→V, GraphInjective c := by
  constructor
  · rintro ⟨c,hc⟩
    exact ⟨eqV4.symm ∘ c,inj_comp c hc eqV4.symm eqV4.symm.injective⟩
  · rintro ⟨c,hc⟩
    exact ⟨eqV4 ∘ c,inj_comp c hc eqV4 eqV4.injective⟩

theorem four_height2 {n : ℕ} [NeZero n] (hn : 3≤n) (hnd : ¬3∣n) :
    ∃ c : Site 2 n→Fin 4, Inj c := by
  have hgood : (let p := if n%2=0 then n/2 else n; p%2=0 ∨ 3<p) := by
    dsimp
    split_ifs <;> omega
  obtain ⟨c,hc⟩ := four_fin.mpr ((graph_four_classification (m:=3) (by decide) hn).mpr hgood)
  let e : Site 2 n→Site 3 n := CylinderDomatic.inTop (r:=1)
  refine ⟨c ∘ e,?_⟩
  intro v x y hx hy hxy
  have he : Function.Injective e := by
    intro a b hab
    have h1 := congrArg (fun q : Site 3 n=>q.1.val) hab
    have h2 := congrArg Prod.snd hab
    exact Prod.ext (Fin.ext h1) h2
  exact hc (e v) (e x) (e y)
    ((actualCylinder_adj hn _ _).mpr (CylinderDomatic.inTop_neighbors v x ((actualCylinder_adj hn _ _).mp hx)))
    ((actualCylinder_adj hn _ _).mpr (CylinderDomatic.inTop_neighbors v y ((actualCylinder_adj hn _ _).mp hy)))
    (fun h=>hxy (he h))

omit [NeZero n] in
theorem neighbor_card (hn : 3≤n) (v : Site m n) :
    (neighbors v).card = 2+(if 0<v.1.val then 1 else 0)+(if v.1.val+1<m then 1 else 0) := by
  have hdis := Finset.disjoint_union_left.mpr ⟨hori_south_disjoint v,north_south_disjoint v⟩
  rw [neighbors,Finset.card_union_of_disjoint hdis,Finset.card_union_of_disjoint (hori_north_disjoint v)]
  have hH : (horizontal v).card=2 := by
    rw [horizontal,Finset.card_insert_of_notMem]
    · simp
    · simpa using horizontal_ne hn v
  have hN : (north v).card=(if 0<v.1.val then 1 else 0) := by unfold north; split_ifs <;> simp
  have hS : (south v).card=(if v.1.val+1<m then 1 else 0) := by unfold south; split_ifs <;> simp
  rw [hH,hN,hS]

theorem inj_neighbor_image {k : ℕ} {c : Site m n→Fin k} (hn : 3≤n) (hc : Inj c) (v : Site m n) :
    ((neighbors v).image c).card=(neighbors v).card := by
  apply Finset.card_image_of_injOn
  intro x hx y hy he
  by_contra hne
  exact hc v x y ((actualCylinder_adj hn _ _).mpr hx)
    ((actualCylinder_adj hn _ _).mpr hy) hne he

theorem inj_degree_lower {k : ℕ} {c : Site m n→Fin k} (hn : 3≤n) (hc : Inj c) (v : Site m n) :
    (neighbors v).card≤k := by
  have h := Finset.card_le_univ ((neighbors v).image c)
  rw [inj_neighbor_image hn hc v,Fintype.card_fin] at h
  exact h

theorem lower_three {k : ℕ} (hm : 2≤m) (hn : 3≤n) {c : Site m n→Fin k} (hc : Inj c) : 3≤k := by
  let v : Site m n := (⟨0,by omega⟩,0)
  have h := inj_degree_lower hn hc v
  rw [neighbor_card hn] at h
  dsimp [v] at h
  split_ifs at h <;> omega

theorem lower_four {k : ℕ} (hm : 3≤m) (hn : 3≤n) {c : Site m n→Fin k} (hc : Inj c) : 4≤k := by
  let v : Site m n := (⟨1,by omega⟩,0)
  have h := inj_degree_lower hn hc v
  rw [neighbor_card hn] at h
  dsimp [v] at h
  split_ifs at h <;> omega

omit [NeZero n] in
theorem height2_degree (hn : 3≤n) (v : Site 2 n) : (neighbors v).card=3 := by
  rw [neighbor_card hn]
  have := v.1.isLt
  split_ifs <;> omega

theorem height2_inj_coupon (hn : 3≤n) (c : Site 2 n→Fin 3) :
    Inj c ↔ CylinderDomatic.Coupon 2 n c := by
  constructor
  · intro hc v x
    have he := inj_neighbor_image hn hc v
    rw [height2_degree hn] at he
    have hu : (neighbors v).image c=Finset.univ := by
      apply Finset.eq_univ_of_card
      simpa using he
    have hx : x∈(neighbors v).image c := by rw [hu]; simp
    obtain ⟨q,hq,he⟩ := Finset.mem_image.mp hx
    exact ⟨q,(actualCylinder_adj hn _ _).mpr hq,he⟩
  · intro hc v x y hx hy hxy hcol
    have hfull : (neighbors v).image c=Finset.univ := by
      ext t
      simp only [Finset.mem_univ,iff_true,Finset.mem_image]
      obtain ⟨q,hq,he⟩ := hc v t
      exact ⟨q,(actualCylinder_adj hn _ _).mp hq,he⟩
    have hcard : ((neighbors v).image c).card=(neighbors v).card := by
      rw [hfull,height2_degree hn]
      simp
    have hinj := Finset.injOn_of_card_image_eq hcard
    exact hxy (hinj ((actualCylinder_adj hn _ _).mp hx) ((actualCylinder_adj hn _ _).mp hy) hcol)

theorem height2_three (hn : 3≤n) :
    (∃ c : Site 2 n→Fin 3, Inj c) ↔ 3∣n := by
  constructor
  · rintro ⟨c,hc⟩
    exact CylinderDomatic.actual_height2_necessary hn c ((height2_inj_coupon hn c).mp hc)
  · intro h
    obtain ⟨_,c,hc⟩ := CylinderDomatic.universal_three (m:=2) (by decide) hn h
    exact ⟨c,(height2_inj_coupon hn c).mpr hc⟩

noncomputable def eqZ5 : ZMod 5 ≃ Fin 5 :=
  Fintype.equivFinOfCardEq (ZMod.card 5)

theorem five_all (hm : 3≤m) (hn : 3≤n) : ∃ c : Site m n→Fin 5, Inj c := by
  by_cases h3 : n=3
  · subst n
    obtain ⟨c,hc⟩ := five_three (m:=m)
    exact ⟨eqZ5 ∘ c,inj_comp c hc eqZ5 eqZ5.injective⟩
  by_cases h4 : n=4
  · subst n
    obtain ⟨c,hc⟩ := four_fin.mpr ((graph_four_classification (n:=4) hm (by decide)).mpr (Or.inl (by decide)))
    exact ⟨Fin.castLE (by decide : 4≤5) ∘ c,inj_comp c hc _ (Fin.castLE_injective _)⟩
  · obtain ⟨c,hc⟩ := five_large (m:=m) (by omega : 5≤n)
    exact ⟨eqZ5 ∘ c,inj_comp c hc eqZ5 eqZ5.injective⟩

theorem injective_chromatic_exact (hm : 2≤m) (hn : 3≤n) :
    IsLeast {k : ℕ | ∃ c : Site m n→Fin k, Inj c}
      (if m=2 then (if 3∣n then 3 else 4)
       else (if (let p := if n%2=0 then n/2 else n; p%2=0 ∨ m<p) then 4 else 5)) := by
  classical
  by_cases h2 : m=2
  · subst m
    change IsLeast {k : ℕ | ∃ c : Site 2 n→Fin k, Inj c} (if 3∣n then 3 else 4)
    by_cases hd : 3∣n
    · rw [if_pos hd]
      refine ⟨height2_three hn |>.mpr hd,?_⟩
      rintro k ⟨c,hc⟩
      exact lower_three (by decide) hn hc
    · rw [if_neg hd]
      refine ⟨four_height2 hn hd,?_⟩
      rintro k ⟨c,hc⟩
      have hk := lower_three (by decide) hn hc
      by_contra! h
      have he : k=3 := by omega
      subst k
      exact hd ((height2_three hn).mp ⟨c,hc⟩)
  · rw [if_neg h2]
    have hm3 : 3≤m := by omega
    by_cases hg : (let p := if n%2=0 then n/2 else n; p%2=0 ∨ m<p)
    · rw [if_pos hg]
      refine ⟨four_fin.mpr ((graph_four_classification hm3 hn).mpr hg),?_⟩
      rintro k ⟨c,hc⟩
      exact lower_four hm3 hn hc
    · rw [if_neg hg]
      refine ⟨five_all hm3 hn,?_⟩
      rintro k ⟨c,hc⟩
      have hk := lower_four hm3 hn hc
      by_contra! h
      have he : k=4 := by omega
      subst k
      exact hg ((graph_four_classification hm3 hn).mp (four_fin.mp ⟨c,hc⟩))

end Minimum
end CylinderInjective

#print axioms CylinderInjective.restrict_torus_pattern
#print axioms CylinderInjective.columnCount_succ
#print axioms CylinderInjective.columnCount_end
#print axioms CylinderInjective.no_adjacent_zero
#print axioms CylinderInjective.col5_step
#print axioms CylinderInjective.offset_quad
#print axioms CylinderInjective.f5_quad
#print axioms CylinderInjective.five_large
#print axioms CylinderInjective.table3_quad
#print axioms CylinderInjective.five_three
#print axioms CylinderInjective.inj_comp
#print axioms CylinderInjective.four_fin
#print axioms CylinderInjective.four_height2
#print axioms CylinderInjective.neighbor_card
#print axioms CylinderInjective.inj_neighbor_image
#print axioms CylinderInjective.inj_degree_lower
#print axioms CylinderInjective.lower_three
#print axioms CylinderInjective.lower_four
#print axioms CylinderInjective.height2_degree
#print axioms CylinderInjective.height2_inj_coupon
#print axioms CylinderInjective.height2_three
#print axioms CylinderInjective.five_all
#print axioms CylinderInjective.injective_chromatic_exact
