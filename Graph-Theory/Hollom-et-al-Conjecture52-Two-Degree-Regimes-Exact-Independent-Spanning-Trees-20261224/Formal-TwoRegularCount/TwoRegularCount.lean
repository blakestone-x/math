import TwoRegularRelay
import Mathlib.Logic.Function.Iterate
import Mathlib.Tactic

open Finset Function
namespace TwoRegularRelay
namespace TwoRegular
variable {V : Type*} [DecidableEq V] [Fintype V]
variable (H : TwoRegular V)

def ParentTree (r : V) (p : V → V) : Prop :=
    p r=r ∧ (∀ v≠r,H.GAdj (p v) v) ∧ ∀ v,∃ k : ℕ,(p^[k]) v=r

def Ancestors (p : V → V) (r v : V) : Set V :=
  {x | x≠r ∧ x≠v ∧ ∃ k : ℕ, (p^[k]) v=x}

def IndependentFamily {I : Type*} (r : V) (P : I → V → V) : Prop :=
  (∀ i,H.ParentTree r (P i)) ∧ ∀ i j, i≠j → ∀ v, Disjoint (Ancestors (P i) r v) (Ancestors (P j) r v)

theorem iterate_four_eq (p : V → V) (v : V) : (p^[4]) v=p (p (p (p v))) := by
  rfl

theorem ancestors_eq_interior4 (p : V → V) (r v : V) (hr : p r=r)
    (h4 : p (p (p (p v)))=r) : Ancestors p r v = ↑(interior4 p r v) := by
  ext x
  simp only [Ancestors,Set.mem_setOf_eq,Finset.mem_coe,interior4,mem_sdiff,mem_insert,mem_singleton,not_or]
  constructor
  · rintro ⟨hx,hy,k,hk⟩
    refine ⟨?_,hx,hy⟩
    have hlt : k<4 := by
      by_contra hk4
      obtain ⟨m,hm⟩ := Nat.exists_eq_add_of_le (le_of_not_gt hk4)
      rw [hm,Nat.add_comm,Function.iterate_add_apply,iterate_four_eq,h4,Function.iterate_fixed hr] at hk
      exact hx hk.symm
    interval_cases k
    · exact False.elim (hy hk.symm)
    · exact Or.inl hk.symm
    · exact Or.inr (Or.inl hk.symm)
    · exact Or.inr (Or.inr hk.symm)
  · rintro ⟨(h|h|h),hx,hy⟩
    · exact ⟨hx,hy,1,h.symm⟩
    · exact ⟨hx,hy,2,h.symm⟩
    · exact ⟨hx,hy,3,h.symm⟩

theorem independent_non4 (r : V) (h4 : ¬H.C4Root r) :
    ∃ P : Fin (Fintype.card V-3) → V → V,H.IndependentFamily r P := by
  obtain ⟨P,hp,hi⟩ := H.indexed_root_family_non4 r h4
  refine ⟨P,?_,?_⟩
  · intro i
    exact ⟨(hp i).1,(hp i).2.1,fun v => ⟨4,(hp i).2.2 v⟩⟩
  · intro i j hne v
    rw [ancestors_eq_interior4 (P i) r v (hp i).1 ((hp i).2.2 v),
      ancestors_eq_interior4 (P j) r v (hp j).1 ((hp j).2.2 v)]
    exact Finset.disjoint_coe.mpr (hi i j hne v)

theorem exists_predecessor_of_root (p : V → V) (r v : V) (hvr : v≠r)
    (k : ℕ) (hk : (p^[k]) v=r) :
    ∃ m : ℕ, (p^[m]) v≠r ∧ p ((p^[m]) v)=r := by
  induction k with
  | zero => exact False.elim (hvr hk)
  | succ k ih =>
    rw [Function.iterate_succ_apply'] at hk
    by_cases h : (p^[k]) v=r
    · exact ih h
    · exact ⟨k,h,hk⟩

theorem ancestor_root_neighbor {r v : V} (p : V → V) (hp : H.ParentTree r p)
    (hvr : v≠r) (hv : v∈H.B r) :
    ∃ x, x∈H.A r ∧ x∈Ancestors p r v := by
  obtain ⟨k,hk⟩ := hp.2.2 v
  obtain ⟨m,hm,hp'⟩ := exists_predecessor_of_root p r v hvr k hk
  have he := hp.2.1 ((p^[m]) v) hm
  rw [hp'] at he
  have hx : (p^[m]) v∈H.A r := H.mem_A.2 ⟨hm,fun h => he.2 ((H.symm _ _).1 h)⟩
  have hne : (p^[m]) v≠v := fun h => (H.mem_A.1 hx).2 (by rw [h]; exact hv)
  exact ⟨(p^[m]) v,hx,hm,hne,m,rfl⟩

theorem independent_upper {I : Type*} [Fintype I] (r : V) (P : I → V → V)
    (hP : H.IndependentFamily r P) : Fintype.card I≤Fintype.card V-3 := by
  classical
  have hB : (H.B r).Nonempty := card_pos.mp (by rw [B,H.deg]; decide)
  obtain ⟨v,hv⟩ := hB
  have hvr : v≠r := fun h => H.loopless r (h ▸ hv)
  let x : I → V := fun i => Classical.choose (H.ancestor_root_neighbor (P i) (hP.1 i) hvr hv)
  have hx : ∀ i,x i∈H.A r ∧ x i∈Ancestors (P i) r v := fun i =>
    Classical.choose_spec (H.ancestor_root_neighbor (P i) (hP.1 i) hvr hv)
  let f : I → ↥(H.A r) := fun i=>⟨x i,(hx i).1⟩
  have hf : Function.Injective f := by
    intro i j h
    by_contra hne
    have he : x i=x j := congrArg Subtype.val h
    exact (Set.disjoint_left.mp (hP.2 i j hne v)) (hx i).2 (he ▸ (hx j).2)
  have h := Fintype.card_le_of_injective f hf
  simpa [H.A_card] using h

theorem cycle4_nodup {r a b c : V} (h : ({r,a,b,c}:Finset V).card=4) : [r,a,b,c].Nodup := by
  have h' : [r,a,b,c].dedup.length=4 := by rw [← List.card_toFinset]; simpa using h
  exact List.dedup_eq_self.mp ((List.dedup_sublist [r,a,b,c]).eq_of_length (by simpa using h'))

theorem c4_ancestor_outside {r a b c : V} (p : V → V) (hp : H.ParentTree r p)
    (hcard : ({r,a,b,c}:Finset V).card=4)
    (hNa : H.nbr a={r,b}) (hNc : H.nbr c={b,r}) :
    ∃ x, x∉({r,a,b,c}:Finset V) ∧ x∈Ancestors p r a := by
  have hn := cycle4_nodup hcard
  simp only [List.nodup_cons,List.mem_cons,List.mem_singleton,List.not_mem_nil,or_false,true_and,not_or,and_true] at hn
  have hra : r≠a := by tauto
  have hrb : r≠b := by tauto
  have hrc : r≠c := by tauto
  have hab : a≠b := by tauto
  have hac : a≠c := by tauto
  have hbc : b≠c := by tauto
  by_contra hh
  push Not at hh
  have hout : ∀ k : ℕ, (p^[k]) a ∈ ({r,a,b,c}:Finset V) := by
    intro k
    by_contra hk
    have hkr : (p^[k]) a≠r := fun h=>hk (by simp [h])
    have hka : (p^[k]) a≠a := fun h=>hk (by simp [h])
    exact hh _ hk ⟨hkr,hka,k,rfl⟩
  have hinder : ∀ k : ℕ,(p^[k]) a ∈ ({a,c}:Finset V) := by
    intro k
    induction k with
    | zero => simp
    | succ k ih =>
      have hn' := hout (k+1)
      rw [Function.iterate_succ_apply'] at hn' ⊢
      have hprev : (p^[k]) a≠r := by
        intro h
        rw [h] at ih
        simp [hra,hrc] at ih
      have he := hp.2.1 ((p^[k]) a) hprev
      simp only [mem_insert,mem_singleton] at ih hn' ⊢
      rcases ih with ha|hc
      · rw [ha] at he hn' ⊢
        have hbad := he.2
        rw [hNa] at hbad
        simp only [mem_insert,mem_singleton,not_or] at hbad
        tauto
      · rw [hc] at he hn' ⊢
        have hbad := he.2
        rw [hNc] at hbad
        simp only [mem_insert,mem_singleton,not_or] at hbad
        tauto
  obtain ⟨k,hk⟩ := hp.2.2 a
  have h := hinder k
  rw [hk] at h
  simp [hra,hrc] at h

theorem independent_c4_upper {I : Type*} [Fintype I] (r : V) (P : I → V → V)
    (hP : H.IndependentFamily r P) (h4 : H.C4Root r) : Fintype.card I≤Fintype.card V-4 := by
  classical
  obtain ⟨a,b,c,hcard,hNr,hNa,hNb,hNc⟩ := h4
  let x : I → V := fun i => Classical.choose (H.c4_ancestor_outside (P i) (hP.1 i) hcard hNa hNc)
  have hx : ∀ i,x i∉({r,a,b,c}:Finset V) ∧ x i∈Ancestors (P i) r a := fun i =>
    Classical.choose_spec (H.c4_ancestor_outside (P i) (hP.1 i) hcard hNa hNc)
  let f : I → ↥((univ : Finset V) \ {r,a,b,c}) := fun i=>⟨x i,by simp [(hx i).1]⟩
  have hf : Function.Injective f := by
    intro i j h
    by_contra hne
    have he : x i=x j := congrArg Subtype.val h
    exact (Set.disjoint_left.mp (hP.2 i j hne a)) (hx i).2 (he ▸ (hx j).2)
  have h := Fintype.card_le_of_injective f hf
  rw [Fintype.card_coe,card_sdiff_of_subset (subset_univ _),card_univ,hcard] at h
  exact h

def colors (r : V) (R : Finset V) : Finset V := univ \ insert r R
def misses (r : V) (R : Finset V) (v : V) : Finset V := H.nbr v ∩ colors r R

theorem mem_colors {r i : V} {R : Finset V} : i∈colors r R ↔ i≠r ∧ i∉R := by simp [colors]

def RelayPlan (r : V) (R : Finset V) (f : V → V → V) : Prop :=
    ∀ v≠r, Set.InjOn (f v) ↑(H.misses r R v) ∧
      ∀ i∈H.misses r R v, f v i∈R ∧ f v i≠v ∧ f v i∉H.nbr v ∧ f v i∉H.nbr i

theorem plan_parent_relay {r i v : V} {R : Finset V} (hr : r∉R)
    (f : V → V → V) (hi : i∈colors r R) (hv : v≠r) (hiv : i∈H.nbr v) (hf : H.RelayPlan r R f) :
    H.parent r i f (f v i)=i := by
  have hm : i∈H.misses r R v := mem_inter.mpr ⟨hiv,hi⟩
  obtain ⟨hb,hbv,hnv,hni⟩ := (hf v hv).2 i hm
  have hbr : f v i≠r := fun h=>hr (h ▸ hb)
  have hbi : f v i≠i := fun h=>(mem_colors.1 hi).2 (h ▸ hb)
  have hin : i∉H.nbr (f v i) := fun h=>hni ((H.symm _ _).1 h)
  simp [parent,hbr,hbi,hin]

theorem plan_parent_edge {r i : V} {R : Finset V} (hR : H.B r⊆R)
    (f : V → V → V) (hi : i∈colors r R) (hf : H.RelayPlan r R f) :
    ∀ v≠r,H.GAdj (H.parent r i f v) v := by
  intro v hvr
  by_cases hvi : v=i
  · subst v
    rw [parent_color]
    exact ⟨hvr.symm,fun h=>(mem_colors.1 hi).2 (hR ((H.symm _ _).1 h))⟩
  · by_cases hiv : i∈H.nbr v
    · have hm : i∈H.misses r R v := mem_inter.mpr ⟨hiv,hi⟩
      obtain ⟨hb,hbv,hnv,hni⟩ := (hf v hvr).2 i hm
      simp [parent,hvr,hvi,hiv,GAdj,hbv,hnv]
    · simp [parent,hvr,hvi,hiv,GAdj,Ne.symm hvi]

theorem plan_parent_depth {r i : V} {R : Finset V} (hr : r∉R)
    (f : V → V → V) (hi : i∈colors r R) (hf : H.RelayPlan r R f) (v : V) :
    H.parent r i f (H.parent r i f (H.parent r i f v))=r := by
  by_cases hvr : v=r
  · subst v; simp [parent_root]
  · by_cases hvi : v=i
    · subst v; rw [parent_color,parent_root,parent_root]
    · by_cases hiv : i∈H.nbr v
      · have he : H.parent r i f v=f v i := by simp [parent,hvr,hvi,hiv]
        rw [he,H.plan_parent_relay hr f hi hvr hiv hf,parent_color]
      · have he : H.parent r i f v=i := by simp [parent,hvr,hvi,hiv]
        rw [he,parent_color,parent_root]

theorem plan_interior_formula {r i : V} {R : Finset V} (hr : r∉R)
    (f : V → V → V) (hi : i∈colors r R) (hf : H.RelayPlan r R f) (v : V) :
    interior4 (H.parent r i f) r v =
    if v=r ∨ v=i then ∅ else if i∈H.nbr v then {i,f v i} else {i} := by
  by_cases hvr : v=r
  · subst v; simp [interior4,parent_root]
  · by_cases hvi : v=i
    · subst v; simp [interior4,parent_root,parent_color]
    · by_cases hiv : i∈H.nbr v
      · have hm : i∈H.misses r R v := mem_inter.mpr ⟨hiv,hi⟩
        obtain ⟨hb,hbv,hnv,hni⟩ := (hf v hvr).2 i hm
        have hbr : f v i≠r := fun h=>hr (h ▸ hb)
        have he : H.parent r i f v=f v i := by simp [parent,hvr,hvi,hiv]
        rw [if_neg (not_or.mpr ⟨hvr,hvi⟩),if_pos hiv]
        unfold interior4
        rw [he,H.plan_parent_relay hr f hi hvr hiv hf,parent_color]
        have hir := (mem_colors.1 hi).1
        ext x
        by_cases hx : x=r
        · subst x; simp [hir.symm,hbr.symm]
        · by_cases hxv : x=v
          · subst x; simp [hvi,hbv.symm]
          · simp [hx,hxv,or_comm]
      · have he : H.parent r i f v=i := by simp [parent,hvr,hvi,hiv]
        rw [if_neg (not_or.mpr ⟨hvr,hvi⟩),if_neg hiv]
        unfold interior4
        rw [he,parent_color,parent_root]
        have hir := (mem_colors.1 hi).1
        ext x
        by_cases hx : x=r
        · subst x; simp [hir.symm]
        · by_cases hxv : x=v
          · subst x; simp [hvi]
          · simp [hx,hxv]

theorem plan_independence {r i j : V} {R : Finset V} (hr : r∉R)
    (f : V → V → V) (hi : i∈colors r R) (hj : j∈colors r R) (hij : i≠j)
    (hf : H.RelayPlan r R f) (v : V) :
    Disjoint (interior4 (H.parent r i f) r v) (interior4 (H.parent r j f) r v) := by
  rw [H.plan_interior_formula hr f hi hf,H.plan_interior_formula hr f hj hf]
  by_cases hvr : v=r
  · simp [hvr]
  · by_cases hvi : v=i
    · simp [hvi]
    · by_cases hvj : v=j
      · simp [hvj]
      · rw [if_neg (not_or.mpr ⟨hvr,hvi⟩),if_neg (not_or.mpr ⟨hvr,hvj⟩)]
        by_cases hiv : i∈H.nbr v <;> by_cases hjv : j∈H.nbr v
        · rw [if_pos hiv,if_pos hjv]
          have him : i∈H.misses r R v := mem_inter.mpr ⟨hiv,hi⟩
          have hjm : j∈H.misses r R v := mem_inter.mpr ⟨hjv,hj⟩
          have hir := ((hf v hvr).2 i him).1
          have hjr := ((hf v hvr).2 j hjm).1
          have hne : f v i≠f v j := fun h=>hij ((hf v hvr).1 him hjm h)
          have hijr : i≠f v j := fun h=>(mem_colors.1 hi).2 (h ▸ hjr)
          have hjir : j≠f v i := fun h=>(mem_colors.1 hj).2 (h ▸ hir)
          simp [hij.symm,hjir,hijr.symm,hne.symm]
        · rw [if_pos hiv,if_neg hjv]
          have him : i∈H.misses r R v := mem_inter.mpr ⟨hiv,hi⟩
          have hir := ((hf v hvr).2 i him).1
          have hjir : j≠f v i := fun h=>(mem_colors.1 hj).2 (h ▸ hir)
          simp [hij.symm,hjir]
        · rw [if_neg hiv,if_pos hjv]
          have hjm : j∈H.misses r R v := mem_inter.mpr ⟨hjv,hj⟩
          have hjr := ((hf v hvr).2 j hjm).1
          have hijr : i≠f v j := fun h=>(mem_colors.1 hi).2 (h ▸ hjr)
          simp [hij,hijr]
        · simp [hiv,hjv,hij]

theorem plan_family {r : V} {R : Finset V} (hr : r∉R) (hR : H.B r⊆R)
    (f : V → V → V) (hf : H.RelayPlan r R f) :
    ∃ P : ↥(colors r R) → V → V, H.IndependentFamily r P := by
  refine ⟨fun i=>H.parent r i f,?_,?_⟩
  · intro i
    exact ⟨H.parent_root r i f,H.plan_parent_edge hR f i.property hf,
      fun v=>⟨3,H.plan_parent_depth hr f i.property hf v⟩⟩
  · intro i j hne v
    have hd : ∀ k : ↥(colors r R), H.parent r k f (H.parent r k f (H.parent r k f (H.parent r k f v)))=r := by
      intro k
      rw [H.plan_parent_depth hr f k.property hf v,H.parent_root]
    rw [ancestors_eq_interior4 (H.parent r i f) r v (H.parent_root r i f) (hd i),
      ancestors_eq_interior4 (H.parent r j f) r v (H.parent_root r j f) (hd j)]
    exact Finset.disjoint_coe.mpr (H.plan_independence hr f i.property j.property
      (fun h=>hne (Subtype.ext h)) hf v)

theorem inject_two_relays (S : Finset V) (hS : S.card≤2) (a c : V) (hac : a≠c) :
    ∃ f : V → V, Set.InjOn f ↑S ∧ ∀ i∈S,f i=a ∨ f i=c := by
  have hh : S.card=0 ∨ S.card=1 ∨ S.card=2 := by omega
  rcases hh with h0|h1|h2
  · have hS' := card_eq_zero.mp h0
    exact ⟨fun _=>a,by simp [Set.InjOn,hS']⟩
  · obtain ⟨i,hi⟩ := card_eq_one.mp h1
    refine ⟨fun _=>a,?_ ,fun _ _=>Or.inl rfl⟩
    intro x hx y hy _
    have hx' : x=i := by simpa [hi] using hx
    have hy' : y=i := by simpa [hi] using hy
    exact hx'.trans hy'.symm
  · obtain ⟨i,j,hij,hS'⟩ := card_eq_two.mp h2
    refine ⟨fun x=>if x=i then a else c,?_ ,?_⟩
    · intro x hx y hy he
      have hx' : x=i ∨ x=j := by simpa [hS'] using hx
      have hy' : y=i ∨ y=j := by simpa [hS'] using hy
      rcases hx' with rfl|rfl <;> rcases hy' with rfl|rfl
      · rfl
      · simp [hij.symm,hac] at he
      · simp [hij.symm,hac.symm] at he
      · rfl
    · intro x _
      change (if x=i then a else c)=a ∨ (if x=i then a else c)=c
      split
      · exact Or.inl rfl
      · exact Or.inr rfl

theorem c4_extra_relay_lower (r : V) (hn : 5≤Fintype.card V) (h4 : H.C4Root r) :
    ∃ P : Fin (Fintype.card V-4) → V → V,H.IndependentFamily r P := by
  classical
  obtain ⟨a,b,c,hcard,hNr,hNa,hNb,hNc⟩ := h4
  have hnodup := cycle4_nodup hcard
  simp only [List.nodup_cons,List.mem_cons,List.mem_singleton,List.not_mem_nil,or_false,true_and,not_or,and_true] at hnodup
  have hra : r≠a := by tauto
  have hrb : r≠b := by tauto
  have hrc : r≠c := by tauto
  have hab : a≠b := by tauto
  have hac : a≠c := by tauto
  have hbc : b≠c := by tauto
  have hB : H.B r={a,c} := hNr
  have hw : ∃ w : V,w∉({r,a,b,c}:Finset V) := by
    by_contra h
    push Not at h
    have he : ({r,a,b,c}:Finset V)=univ := eq_univ_of_forall h
    rw [he,card_univ] at hcard
    omega
  obtain ⟨w,hw⟩ := hw
  simp only [mem_insert,mem_singleton,not_or] at hw
  obtain ⟨hwr,hwa,hwb,hwc⟩ := hw
  let R : Finset V := insert w (H.B r)
  have hR : H.B r⊆R := subset_insert _ _
  have hr : r∉R := by simp [R,hB,Ne.symm hwr,hra,hrc]
  have hcR : R.card=3 := by
    dsimp [R]
    rw [card_insert_of_notMem (by simp [hB,hwa,hwc]),B,H.deg]
  have hcolorcard : (colors r R).card=Fintype.card V-4 := by
    rw [colors,card_sdiff_of_subset (subset_univ _),card_univ,card_insert_of_notMem hr,hcR]
  have hlocal : ∀ v≠r, ∃ f : V→V, Set.InjOn f ↑(H.misses r R v) ∧
      ∀ i∈H.misses r R v, f i∈R ∧ f i≠v ∧ f i∉H.nbr v ∧ f i∉H.nbr i := by
    intro v hvr
    by_cases hva : v=a
    · subst v
      have hM : ∀ i∈H.misses r R a,i=b := by
        intro i hi
        have hh : i=r ∨ i=b := by simpa [hNa] using (mem_inter.1 hi).1
        exact hh.resolve_left (mem_colors.1 (mem_inter.1 hi).2).1
      refine ⟨fun _ => w,fun i hi j hj _ => (hM i hi).trans (hM j hj).symm,?_⟩
      intro i hi
      rw [hM i hi]
      simp [R,hwa,hNa,hNb,hwr,hwb,hwc]
    · by_cases hvc : v=c
      · subst v
        have hM : ∀ i∈H.misses r R c,i=b := by
          intro i hi
          have hh : i=b ∨ i=r := by simpa [hNc] using (mem_inter.1 hi).1
          exact hh.resolve_right (mem_colors.1 (mem_inter.1 hi).2).1
        refine ⟨fun _=>w,fun i hi j hj _ => (hM i hi).trans (hM j hj).symm,?_⟩
        intro i hi
        rw [hM i hi]
        simp [R,hwc,hNc,hNb,hwr,hwb,hwa]
      · by_cases hvb : v=b
        · subst v
          have he : H.misses r R b=∅ := by
            ext i
            simp only [misses,mem_inter,Finset.notMem_empty,iff_false]
            intro hi
            have hh : i=a ∨ i=c := by simpa [hNb] using hi.1
            exact (mem_colors.1 hi.2).2 (by rcases hh with rfl|rfl <;> simp [R,hB])
          exact ⟨fun _=>a,by simp [he,Set.InjOn]⟩
        · have hM : (H.misses r R v).card≤2 := by
            rw [← H.deg v]
            exact card_le_card inter_subset_left
          obtain ⟨f,hfi,hf⟩ := inject_two_relays (H.misses r R v) hM a c hac
          refine ⟨f,hfi,?_⟩
          intro i hi
          have hir : i≠r := (mem_colors.1 (mem_inter.1 hi).2).1
          have hib : i≠b := by
            intro he
            subst i
            have h := (H.symm _ _).1 (mem_inter.1 hi).1
            simp [hNb,hva,hvc] at h
          rcases hf i hi with hfa|hfc
          · refine ⟨by simp [hfa,R,hB],by simp [hfa,Ne.symm hva],?_,?_⟩
            · intro h
              have h' := (H.symm _ _).1 h
              rw [hfa,hNa] at h'
              simp [hvr,hvb] at h'
            · intro h
              have h' := (H.symm _ _).1 h
              rw [hfa,hNa] at h'
              simp [hir,hib] at h'
          · refine ⟨by simp [hfc,R,hB],by simp [hfc,Ne.symm hvc],?_,?_⟩
            · intro h
              have h' := (H.symm _ _).1 h
              rw [hfc,hNc] at h'
              simp [hvr,hvb] at h'
            · intro h
              have h' := (H.symm _ _).1 h
              rw [hfc,hNc] at h'
              simp [hir,hib] at h'
  let f : V→V→V := fun v => if hv:v≠r then Classical.choose (hlocal v hv) else fun _=>r
  have hf : H.RelayPlan r R f := by
    intro v hv
    simpa [f,hv] using Classical.choose_spec (hlocal v hv)
  obtain ⟨P,hP⟩ := H.plan_family hr hR f hf
  let e : Fin (Fintype.card V-4) ≃ ↥(colors r R) :=
      (Fintype.equivFinOfCardEq (by rw [Fintype.card_coe,hcolorcard])).symm
  exact ⟨fun i=>P (e i),fun i=>hP.1 (e i),fun i j hne=>hP.2 _ _ (fun h=>hne (e.injective h))⟩

noncomputable def exactRootCount (r : V) : ℕ := by
  classical
  exact if H.C4Root r then Fintype.card V-4 else Fintype.card V-3

theorem rootwise_exact_count (r : V) (hn : 5≤Fintype.card V) :
    (∃ P : Fin (H.exactRootCount r) → V → V,H.IndependentFamily r P) ∧
    (∀ (I : Type*) [Fintype I] (P : I → V → V), H.IndependentFamily r P →
      Fintype.card I≤H.exactRootCount r) := by
  classical
  by_cases h4 : H.C4Root r
  · have he : H.exactRootCount r = Fintype.card V-4 := by unfold exactRootCount; rw [if_pos h4]
    rw [he]
    exact ⟨H.c4_extra_relay_lower r hn h4,fun I _ P hp=>H.independent_c4_upper r P hp h4⟩
  · have he : H.exactRootCount r = Fintype.card V-3 := by unfold exactRootCount; rw [if_neg h4]
    rw [he]
    exact ⟨H.independent_non4 r h4,fun I _ P hp=>H.independent_upper r P hp⟩

end TwoRegular
end TwoRegularRelay

#print axioms TwoRegularRelay.TwoRegular.ParentTree
#print axioms TwoRegularRelay.TwoRegular.Ancestors
#print axioms TwoRegularRelay.TwoRegular.IndependentFamily
#print axioms TwoRegularRelay.TwoRegular.iterate_four_eq
#print axioms TwoRegularRelay.TwoRegular.ancestors_eq_interior4
#print axioms TwoRegularRelay.TwoRegular.independent_non4
#print axioms TwoRegularRelay.TwoRegular.exists_predecessor_of_root
#print axioms TwoRegularRelay.TwoRegular.ancestor_root_neighbor
#print axioms TwoRegularRelay.TwoRegular.independent_upper
#print axioms TwoRegularRelay.TwoRegular.cycle4_nodup
#print axioms TwoRegularRelay.TwoRegular.c4_ancestor_outside
#print axioms TwoRegularRelay.TwoRegular.independent_c4_upper
#print axioms TwoRegularRelay.TwoRegular.colors
#print axioms TwoRegularRelay.TwoRegular.misses
#print axioms TwoRegularRelay.TwoRegular.mem_colors
#print axioms TwoRegularRelay.TwoRegular.RelayPlan
#print axioms TwoRegularRelay.TwoRegular.plan_parent_relay
#print axioms TwoRegularRelay.TwoRegular.plan_parent_edge
#print axioms TwoRegularRelay.TwoRegular.plan_parent_depth
#print axioms TwoRegularRelay.TwoRegular.plan_interior_formula
#print axioms TwoRegularRelay.TwoRegular.plan_independence
#print axioms TwoRegularRelay.TwoRegular.plan_family
#print axioms TwoRegularRelay.TwoRegular.inject_two_relays
#print axioms TwoRegularRelay.TwoRegular.c4_extra_relay_lower
#print axioms TwoRegularRelay.TwoRegular.exactRootCount
#print axioms TwoRegularRelay.TwoRegular.rootwise_exact_count
