import Mathlib.Tactic
open scoped BigOperators
namespace SchedulingClip
noncomputable section
variable {I:Type*} [Fintype I]
def clip (B a:Nat) : Nat := min a (B+1)
def sumAtoms (a m:I→Nat) : Nat := ∑i,a i*m i
theorem clip_le (B a:Nat) : clip B a≤a := min_le_left _ _
theorem clip_bound (B a:Nat) : clip B a≤B+1 := min_le_right _ _
theorem clip_zero_iff (B a:Nat) : clip B a=0↔a=0 := by
  unfold clip
  omega
theorem sum_clip_le (a m:I→Nat) (B:Nat) : sumAtoms (fun i=>clip B (a i)) m≤sumAtoms a m := by
  exact Finset.sum_le_sum (fun i _=>Nat.mul_le_mul_right _ (clip_le _ _))
theorem sum_clip_eq_of_selected (a m:I→Nat) (B:Nat) (h:∀i,m i>0→a i≤B+1) :
    sumAtoms (fun i=>clip B (a i)) m=sumAtoms a m := by
  apply Finset.sum_congr rfl
  intro i hi
  by_cases hm:m i=0
  · simp [hm]
  · dsimp only
    rw [clip,min_eq_left (h i (Nat.pos_of_ne_zero hm))]
theorem selected_le_sum (a m:I→Nat) (i:I) (hi:0<m i) : a i≤sumAtoms a m := by
  calc a i=a i*1:=by simp
    _≤a i*m i:=Nat.mul_le_mul_left _ hi
    _≤sumAtoms a m:=Finset.single_le_sum (f:=fun i=>a i*m i) (fun _ _=>Nat.zero_le _) (Finset.mem_univ i)
theorem clip_window (a m:I→Nat) (B:Nat) :
    sumAtoms a m≤B ↔ sumAtoms (fun i=>clip B (a i)) m≤B := by
  constructor
  · exact fun h=>(sum_clip_le a m B).trans h
  · intro h
    have hsel:∀i,m i>0→a i≤B+1 := by
      intro i hi
      by_contra! hn
      have hh:=selected_le_sum (fun i=>clip B (a i)) m i hi
      dsimp only at hh
      rw [clip,min_eq_right hn.le] at hh
      omega
    rw [sum_clip_eq_of_selected a m B hsel] at h
    exact h
theorem clip_exact (a m:I→Nat) (B:Nat) (h:sumAtoms a m≤B) :
    sumAtoms (fun i=>clip B (a i)) m=sumAtoms a m :=
  sum_clip_eq_of_selected a m B (fun i hi=>(selected_le_sum a m i hi).trans (h.trans (Nat.le_succ _)))
theorem atom_zero_real (B a:Nat) (x:ℝ) (h:(a:ℝ)*x=0) : (clip B a:ℝ)*x=0 := by
  rcases mul_eq_zero.mp h with ha|hx
  · have ha':a=0 := by exact_mod_cast ha
    simp [ha',clip]
  · simp [hx]
section GraphAtoms
variable {V E:Type*} [Fintype V] [Fintype E] [DecidableEq V]
variable (u v:E→V)
def weight (r:V→Nat) (y:E→Nat) (i:V) : Nat :=
  r i+∑e,((if u e=i then y e else 0)+(if v e=i then y e else 0))
def objective (w:V→Nat) (x:V→ℝ) : ℝ := ∑i,(w i:ℝ)*x i
def baseline (y:E→Nat) : ℝ := ∑e,(y e:ℝ)
def feasible (x:V→ℝ) : Prop := (∀i,0≤x i)∧∀e,1≤x (u e)+x (v e)
def realGap (r:V→Nat) (y:E→Nat) (x:V→ℝ) : ℝ :=
  (∑i,(r i:ℝ)*x i)+(∑e,(y e:ℝ)*(x (u e)+x (v e)-1))
theorem objective_identity (r:V→Nat) (y:E→Nat) (x:V→ℝ) :
    objective (weight u v r y) x-baseline y=realGap u v r y x := by
  classical
  unfold objective baseline realGap weight
  push_cast
  simp only [add_mul,Finset.sum_add_distrib,Finset.sum_mul]
  have h1: (∑i:V,∑e:E,(if u e=i then (y e:ℝ) else 0)*x i)=∑e:E,(y e:ℝ)*x (u e) := by
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro e he
    simp only [ite_mul,zero_mul]
    rw [Finset.sum_ite_eq,if_pos (Finset.mem_univ _)]
  have h2: (∑i:V,∑e:E,(if v e=i then (y e:ℝ) else 0)*x i)=∑e:E,(y e:ℝ)*x (v e) := by
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro e he
    simp only [ite_mul,zero_mul]
    rw [Finset.sum_ite_eq,if_pos (Finset.mem_univ _)]
  rw [h1,h2]
  simp only [mul_sub,mul_add,Finset.sum_sub_distrib,Finset.sum_add_distrib,mul_one]
  ring
omit [DecidableEq V] in
theorem realGap_nonneg (r:V→Nat) (y:E→Nat) (x:V→ℝ) (hx:feasible u v x) :
    0≤realGap u v r y x := by
  exact add_nonneg (Finset.sum_nonneg (fun i _=>mul_nonneg (Nat.cast_nonneg _) (hx.1 i)))
    (Finset.sum_nonneg (fun e _=>mul_nonneg (Nat.cast_nonneg _) (by linarith [hx.2 e])))
theorem primal_optimum (r:V→Nat) (y:E→Nat) (x:V→ℝ) (_hx:feasible u v x)
    (he:realGap u v r y x=0) :
    objective (weight u v r y) x=baseline y ∧
    ∀z,feasible u v z→ objective (weight u v r y) x≤objective (weight u v r y) z := by
  have h:=objective_identity u v r y x
  rw [he] at h
  have hh:=sub_eq_zero.mp h
  refine ⟨hh,?_⟩
  intro z hz
  rw [hh]
  have h0:=realGap_nonneg u v r y z hz
  rw [←objective_identity] at h0
  linarith
theorem clip_preserves_optimizer (r:V→Nat) (y:E→Nat) (x:V→ℝ) (hx:feasible u v x)
    (he:realGap u v r y x=0) (B:Nat) :
    objective (weight u v (fun i=>clip B (r i)) (fun e=>clip B (y e))) x=baseline (fun e=>clip B (y e)) ∧
    ∀z,feasible u v z→ objective (weight u v (fun i=>clip B (r i)) (fun e=>clip B (y e))) x≤
        objective (weight u v (fun i=>clip B (r i)) (fun e=>clip B (y e))) z := by
  have h1:∀i,0≤(r i:ℝ)*x i := fun i=>mul_nonneg (Nat.cast_nonneg _) (hx.1 i)
  have h2:∀e,0≤(y e:ℝ)*(x (u e)+x (v e)-1) := fun e=>mul_nonneg (Nat.cast_nonneg _) (by linarith [hx.2 e])
  unfold realGap at he
  have hsum1:∑i,(r i:ℝ)*x i=0 := by
    have h1':0≤∑i,(r i:ℝ)*x i := Finset.sum_nonneg (fun i _=>h1 i)
    have h2':0≤∑e,(y e:ℝ)*(x (u e)+x (v e)-1) := Finset.sum_nonneg (fun e _=>h2 e)
    linarith
  have hsum2:∑e,(y e:ℝ)*(x (u e)+x (v e)-1)=0 := by linarith
  have ha:∀i,(r i:ℝ)*x i=0 := fun i=>(Finset.sum_eq_zero_iff_of_nonneg (fun i _=>h1 i)).mp hsum1 i (Finset.mem_univ i)
  have hb:∀e,(y e:ℝ)*(x (u e)+x (v e)-1)=0 := fun e=>(Finset.sum_eq_zero_iff_of_nonneg (fun e _=>h2 e)).mp hsum2 e (Finset.mem_univ e)
  apply primal_optimum u v _ _ x hx
  unfold realGap
  rw [Finset.sum_eq_zero (fun i _=>atom_zero_real B _ _ (ha i)),Finset.sum_eq_zero (fun e _=>atom_zero_real B _ _ (hb e)),add_zero]
theorem size_weight_identity (r:V→Nat) (y:E→Nat) :
    ∑i,weight u v r y i=(∑i,r i)+2*(∑e,y e) := by
  classical
  unfold weight
  rw [Finset.sum_add_distrib]
  congr 1
  simp only [Finset.sum_add_distrib]
  rw [Finset.sum_comm,Finset.sum_comm (s:=(Finset.univ:Finset V))]
  simp [Finset.sum_ite_eq,two_mul]
theorem size_bound (r:V→Nat) (y:E→Nat) (B:Nat) :
    ∑i,weight u v (fun i=>clip B (r i)) (fun e=>clip B (y e)) i≤
      (Fintype.card V+2*Fintype.card E)*(B+1) := by
  rw [size_weight_identity]
  have h1:(∑i,clip B (r i))≤Fintype.card V*(B+1) := by
    exact (Finset.sum_le_sum (fun i _=>clip_bound B (r i))).trans (by simp)
  have h2:(∑e,clip B (y e))≤Fintype.card E*(B+1) := by
    exact (Finset.sum_le_sum (fun e _=>clip_bound B (y e))).trans (by simp)
  nlinarith
def cover (C:Finset V) : Prop := ∀e,u e∈C∨v e∈C
def indicator (C:Finset V) (i:V) : Nat := if i∈C then 1 else 0
def coverCost (w:V→Nat) (C:Finset V) : Nat := ∑i∈C,w i
def atomVector (r:V→Nat) (y:E→Nat) : V⊕E→Nat := Sum.elim r y
def multiplicity (C:Finset V) : V⊕E→Nat :=
  Sum.elim (indicator C) (fun e=>indicator C (u e)+indicator C (v e)-1)
def coverGap (r:V→Nat) (y:E→Nat) (C:Finset V) : Nat :=
  sumAtoms (atomVector r y) (multiplicity u v C)
omit [Fintype V] [Fintype E] in
theorem indicator_cover (C:Finset V) (hc:cover u v C) (e:E) :
    1 ≤ indicator C (u e)+indicator C (v e) := by
  rcases hc e with h|h
  · simp [indicator,h]
  · simp [indicator,h]
theorem coverCost_obj (w:V→Nat) (C:Finset V) :
    objective w (fun i=>(indicator C i:ℝ))=(coverCost w C:ℝ) := by
  unfold objective coverCost indicator
  rw [Nat.cast_sum]
  simp only [Nat.cast_ite,Nat.cast_one,Nat.cast_zero,mul_ite,mul_one,mul_zero]
  rw [←Finset.sum_filter]
  congr 1
  ext i
  simp
theorem coverGap_real (r:V→Nat) (y:E→Nat) (C:Finset V) (hc:cover u v C) :
    (coverGap u v r y C:ℝ)=realGap u v r y (fun i=>(indicator C i:ℝ)) := by
  unfold coverGap sumAtoms atomVector multiplicity realGap
  rw [Fintype.sum_sum_type]
  simp only [Sum.elim_inl,Sum.elim_inr]
  push_cast
  congr 1
  apply Finset.sum_congr rfl
  intro e he
  rw [Nat.cast_sub (indicator_cover u v C hc e),Nat.cast_add,Nat.cast_one]
theorem cover_gap_identity (r:V→Nat) (y:E→Nat) (C:Finset V) (hc:cover u v C) :
    (coverGap u v r y C:ℝ)=(coverCost (weight u v r y) C:ℝ)-baseline y := by
  rw [coverGap_real u v r y C hc,←objective_identity,coverCost_obj]
theorem clip_cover_gap (r:V→Nat) (y:E→Nat) (C:Finset V) (B:Nat) :
    coverGap u v r y C≤B ↔ coverGap u v (fun i=>clip B (r i)) (fun e=>clip B (y e)) C≤B := by
  unfold coverGap
  have h: (fun i=>clip B (atomVector r y i))=atomVector (fun i=>clip B (r i)) (fun e=>clip B (y e)) := by
    funext i
    cases i <;> rfl
  rw [←h]
  exact clip_window _ _ _
theorem clip_cover_gap_exact (r:V→Nat) (y:E→Nat) (C:Finset V) (B:Nat)
    (hwin:coverGap u v r y C≤B) :
    coverGap u v (fun i=>clip B (r i)) (fun e=>clip B (y e)) C=coverGap u v r y C := by
  unfold coverGap at *
  have h: (fun i=>clip B (atomVector r y i))=atomVector (fun i=>clip B (r i)) (fun e=>clip B (y e)) := by
    funext i
    cases i <;> rfl
  rw [←h]
  exact clip_exact _ _ _ hwin
theorem clip_budget_iff (r:V→Nat) (y:E→Nat) (C:Finset V) (hc:cover u v C) (B:Nat) :
    (coverCost (weight u v r y) C:ℝ)-baseline y≤B ↔
      (coverCost (weight u v (fun i=>clip B (r i)) (fun e=>clip B (y e))) C:ℝ)-baseline (fun e=>clip B (y e))≤B := by
  rw [←cover_gap_identity u v r y C hc,←cover_gap_identity u v _ _ C hc]
  exact_mod_cast clip_cover_gap u v r y C B
theorem clip_budget_exact (r:V→Nat) (y:E→Nat) (C:Finset V) (hc:cover u v C) (B:Nat)
    (hh:(coverCost (weight u v r y) C:ℝ)-baseline y≤B) :
    (coverCost (weight u v (fun i=>clip B (r i)) (fun e=>clip B (y e))) C:ℝ)-baseline (fun e=>clip B (y e))=
      (coverCost (weight u v r y) C:ℝ)-baseline y := by
  rw [←cover_gap_identity u v r y C hc] at hh
  rw [←cover_gap_identity u v r y C hc,←cover_gap_identity u v _ _ C hc]
  exact_mod_cast clip_cover_gap_exact u v r y C B (by exact_mod_cast hh)
section Blowup
variable (w:V→Nat)
abbrev Twin := Σi:V,Fin (w i)
abbrev BlowEdge := Σe:E,Fin (w (u e))×Fin (w (v e))
def blowU (p:BlowEdge u v w) : Twin w := ⟨u p.1,p.2.1⟩
def blowV (p:BlowEdge u v w) : Twin w := ⟨v p.1,p.2.2⟩
def liftCover (C:Finset V) : Finset (Twin w) := Finset.univ.filter (fun p=>p.1∈C)
def projectCover (C:Finset (Twin w)) : Finset V := by
  classical exact Finset.univ.filter (fun i=>∀j:Fin (w i),(⟨i,j⟩:Twin w)∈C)
theorem lift_mem (C:Finset V) (p:Twin w) : p∈liftCover w C↔p.1∈C := by simp [liftCover]
theorem project_mem (C:Finset (Twin w)) (i:V) :
    i∈projectCover w C↔∀j:Fin (w i),(⟨i,j⟩:Twin w)∈C := by simp [projectCover]
omit [Fintype E] in
theorem lift_cover (C:Finset V) (hc:cover u v C) :
    cover (blowU u v w) (blowV u v w) (liftCover w C) := by
  intro p
  rcases hc p.1 with h|h
  · exact Or.inl ((lift_mem w C (blowU u v w p)).mpr h)
  · exact Or.inr ((lift_mem w C (blowV u v w p)).mpr h)
omit [Fintype E] in
theorem project_cover (C:Finset (Twin w)) (hc:cover (blowU u v w) (blowV u v w) C) :
    cover u v (projectCover w C) := by
  classical
  intro e
  by_contra! hn
  have hu:¬(∀j:Fin (w (u e)),(⟨u e,j⟩:Twin w)∈C) := fun h=>hn.1 ((project_mem w C (u e)).mpr h)
  have hv:¬(∀j:Fin (w (v e)),(⟨v e,j⟩:Twin w)∈C) := fun h=>hn.2 ((project_mem w C (v e)).mpr h)
  push Not at hu hv
  obtain ⟨i,hi⟩:=hu
  obtain ⟨j,hj⟩:=hv
  exact (hc ⟨e,i,j⟩).elim hi hj
theorem lift_project_subset (C:Finset (Twin w)) : liftCover w (projectCover w C)⊆C := by
  intro p hp
  exact ((project_mem w C p.1).mp ((lift_mem w _ p).mp hp)) p.2
theorem lift_card (C:Finset V) : (liftCover w C).card=coverCost w C := by
  classical
  unfold liftCover coverCost
  rw [Finset.card_filter,Fintype.sum_sigma]
  simp only
  have h:(∑i:V,∑j:Fin (w i),if i∈C then 1 else 0)=(∑i:V,if i∈C then w i else 0) := by
    apply Finset.sum_congr rfl
    intro i hi
    by_cases h:i∈C <;> simp [h]
  rw [h,←Finset.sum_filter]
  congr 1
  ext i
  simp
theorem project_cost_le (C:Finset (Twin w)) :
    coverCost w (projectCover w C)≤C.card := by
  rw [←lift_card]
  exact Finset.card_le_card (lift_project_subset w C)
omit [Fintype E] in
theorem cover_budget_equiv (B:Nat) :
    (∃C:Finset V,cover u v C∧coverCost w C≤B) ↔
    ∃C:Finset (Twin w),cover (blowU u v w) (blowV u v w) C∧C.card≤B := by
  constructor
  · rintro ⟨C,hC,hb⟩
    exact ⟨liftCover w C,lift_cover u v w C hC,by rwa [lift_card]⟩
  · rintro ⟨C,hC,hb⟩
    exact ⟨projectCover w C,project_cover u v w C hC,(project_cost_le w C).trans hb⟩
omit [DecidableEq V] in
theorem blow_card : Fintype.card (Twin w)=∑i,w i := by
  simp [Twin,Fintype.card_sigma]
omit [Fintype V] [Fintype E] [DecidableEq V] in
theorem no_blow_loop (h:∀e,u e≠v e) (p:BlowEdge u v w) :
    blowU u v w p≠blowV u v w p := by
  intro he
  exact h p.1 (congrArg Sigma.fst he)
def fracLift (x:V→ℝ) (p:Twin w) : ℝ := x p.1
def fracProject (z:Twin w→ℝ) (i:V) : ℝ :=
  if w i=0 then 1 else (∑j:Fin (w i),z ⟨i,j⟩)/(w i:ℝ)
omit [Fintype V] [Fintype E] [DecidableEq V] in
theorem fracLift_feasible (x:V→ℝ) (hx:feasible u v x) :
    feasible (blowU u v w) (blowV u v w) (fracLift w x) := by
  exact ⟨fun p=>hx.1 p.1,fun e=>hx.2 e.1⟩
omit [DecidableEq V] in
theorem fracLift_obj (x:V→ℝ) :
    objective (fun _ :Twin w=>1) (fracLift w x)=objective w x := by
  unfold objective fracLift
  simp only [Nat.cast_one,one_mul]
  rw [Fintype.sum_sigma]
  simp
omit [Fintype V] [DecidableEq V] in
theorem fracProject_nonneg (z:Twin w→ℝ) (hz:∀p,0≤z p) (i:V) :
    0≤fracProject w z i := by
  unfold fracProject
  split
  · norm_num
  · exact div_nonneg (Finset.sum_nonneg (fun j _=>hz ⟨i,j⟩)) (Nat.cast_nonneg _)
omit [DecidableEq V] in
theorem fracProject_obj (z:Twin w→ℝ) :
    objective w (fracProject w z)=objective (fun _:Twin w=>1) z := by
  unfold objective fracProject
  simp only [Nat.cast_one,one_mul]
  rw [Fintype.sum_sigma]
  apply Finset.sum_congr rfl
  intro i hi
  by_cases hw:w i=0
  · simp [hw]
    symm
    apply Finset.sum_eq_zero
    intro j hj
    have hj':j.val<w i := j.isLt
    omega
  · rw [if_neg hw]
    have hw':(w i:ℝ)≠0 := by exact_mod_cast hw
    field_simp
omit [Fintype V] [Fintype E] [DecidableEq V] in
theorem fracProject_feasible (z:Twin w→ℝ) (hz:feasible (blowU u v w) (blowV u v w) z) :
    feasible u v (fracProject w z) := by
  refine ⟨fracProject_nonneg w z hz.1,?_⟩
  intro e
  by_cases hu:w (u e)=0
  · have h1:fracProject w z (u e)=1 := by simp [fracProject,hu]
    rw [h1]
    linarith [fracProject_nonneg w z hz.1 (v e)]
  by_cases hv:w (v e)=0
  · have h1:fracProject w z (v e)=1 := by simp [fracProject,hv]
    rw [h1]
    linarith [fracProject_nonneg w z hz.1 (u e)]
  let U:=w (u e)
  let W:=w (v e)
  have hU:(0:ℝ)<U := by exact_mod_cast (Nat.pos_of_ne_zero hu)
  have hW:(0:ℝ)<W := by exact_mod_cast (Nat.pos_of_ne_zero hv)
  have hsum:(∑i:Fin U,∑j:Fin W,(1:ℝ))≤∑i:Fin U,∑j:Fin W,(z ⟨u e,i⟩+z ⟨v e,j⟩) := by
    apply Finset.sum_le_sum
    intro i hi
    apply Finset.sum_le_sum
    intro j hj
    exact hz.2 (⟨e,i,j⟩:BlowEdge u v w)
  have heq:(∑i:Fin U,∑j:Fin W,(z ⟨u e,i⟩+z ⟨v e,j⟩))=
      (W:ℝ)*(∑i:Fin U,z ⟨u e,i⟩)+(U:ℝ)*(∑j:Fin W,z ⟨v e,j⟩) := by
    simp only [Finset.sum_add_distrib,Finset.sum_const,Finset.card_univ,Fintype.card_fin,nsmul_eq_mul,Finset.mul_sum]
  rw [heq] at hsum
  simp only [Finset.sum_const,Finset.card_univ,Fintype.card_fin,nsmul_eq_mul,mul_one] at hsum
  unfold fracProject
  rw [if_neg hu,if_neg hv]
  change 1≤(∑i:Fin U,z ⟨u e,i⟩)/(U:ℝ)+(∑j:Fin W,z ⟨v e,j⟩)/(W:ℝ)
  rw [div_add_div _ _ hU.ne' hW.ne']
  apply (le_div_iff₀ (mul_pos hU hW)).mpr
  linarith
omit [Fintype E] [DecidableEq V] in
theorem fractional_optimum_transfer (x:V→ℝ) (hx:feasible u v x)
    (hopt:∀z,feasible u v z→ objective w x≤objective w z) :
    feasible (blowU u v w) (blowV u v w) (fracLift w x)∧
    objective (fun _:Twin w=>1) (fracLift w x)=objective w x∧
    ∀z,feasible (blowU u v w) (blowV u v w) z→
      objective (fun _:Twin w=>1) (fracLift w x)≤objective (fun _:Twin w=>1) z := by
  refine ⟨fracLift_feasible u v w x hx,fracLift_obj w x,?_⟩
  intro z hz
  rw [fracLift_obj,←fracProject_obj]
  exact hopt _ (fracProject_feasible u v w z hz)
theorem fractional_optimum_preserved_under_clipping_and_blowup
    (r:V→Nat) (y:E→Nat) (x:V→ℝ) (hx:feasible u v x) (he:realGap u v r y x=0) (B:Nat) :
    let w':=weight u v (fun i=>clip B (r i)) (fun e=>clip B (y e))
    let L':=baseline (fun e=>clip B (y e))
    feasible (blowU u v w') (blowV u v w') (fracLift w' x) ∧
      objective (fun _:Twin w'=>1) (fracLift w' x)=L' ∧
      ∀z,feasible (blowU u v w') (blowV u v w') z →
        L' ≤ objective (fun _:Twin w'=>1) z := by
  dsimp only
  obtain ⟨he',hopt⟩:=clip_preserves_optimizer u v r y x hx he B
  obtain ⟨hf,ho,hm⟩:=fractional_optimum_transfer u v _ x hx hopt
  exact ⟨hf,ho.trans he',fun z hz=>((ho.trans he').symm ▸ hm z hz)⟩
theorem exact_aboveLP_transfer (r:V→Nat) (y:E→Nat) (B:Nat) :
    let w':=weight u v (fun i=>clip B (r i)) (fun e=>clip B (y e))
    let L':Nat:=∑e,clip B (y e)
    (∃C:Finset V,cover u v C∧(coverCost (weight u v r y) C:ℝ)-baseline y≤B) ↔
    ∃C:Finset (Twin w'),cover (blowU u v w') (blowV u v w') C∧C.card≤L'+B := by
  dsimp only
  rw [←cover_budget_equiv]
  constructor
  · rintro ⟨C,hc,hgap⟩
    refine ⟨C,hc,?_⟩
    have hh:=(clip_budget_iff u v r y C hc B).mp hgap
    unfold baseline at hh
    have h:(coverCost (weight u v (fun i=>clip B (r i)) (fun e=>clip B (y e))) C:ℝ)≤
        (∑e,(clip B (y e):ℝ))+(B:ℝ) := by linarith
    exact_mod_cast h
  · rintro ⟨C,hc,hgap⟩
    refine ⟨C,hc,(clip_budget_iff u v r y C hc B).mpr ?_⟩
    unfold baseline
    have h:(coverCost (weight u v (fun i=>clip B (r i)) (fun e=>clip B (y e))) C:ℝ)≤
        (∑e,(clip B (y e):ℝ))+(B:ℝ) := by exact_mod_cast hgap
    linarith
theorem compressed_twin_count (r:V→Nat) (y:E→Nat) (B:Nat) :
    Fintype.card (Twin (weight u v (fun i=>clip B (r i)) (fun e=>clip B (y e))))≤
      (Fintype.card V+2*Fintype.card E)*(B+1) := by
  rw [blow_card]
  exact size_bound u v r y B
end Blowup
section DoubleCover
def doubleFeasible (l r:V→ℝ) : Prop :=
  (∀i,0≤l i)∧(∀i,0≤r i)∧∀e,1≤l (u e)+r (v e)∧1≤l (v e)+r (u e)
def avg (l r:V→ℝ) (i:V) : ℝ := (l i+r i)/2
omit [Fintype V] [Fintype E] [DecidableEq V] in
theorem avg_feasible (l r:V→ℝ) (h:doubleFeasible u v l r) :
    feasible u v (avg l r) := by
  refine ⟨fun i=>by unfold avg; linarith [h.1 i,h.2.1 i],?_⟩
  intro e
  unfold avg
  linarith [(h.2.2 e).1,(h.2.2 e).2]
omit [Fintype V] [Fintype E] [DecidableEq V] in
theorem double_lift_feasible (x:V→ℝ) (hx:feasible u v x) : doubleFeasible u v x x :=
  ⟨hx.1,hx.1,fun e=>⟨hx.2 e,by simpa [add_comm] using hx.2 e⟩⟩
omit [DecidableEq V] in
theorem avg_objective (w:V→Nat) (l r:V→ℝ) :
    2*objective w (avg l r)=objective w l+objective w r := by
  unfold objective avg
  rw [Finset.mul_sum,←Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro i hi
  ring
omit [Fintype E] [DecidableEq V] in
theorem double_optimum (w:V→Nat) (l r:V→ℝ) (h:doubleFeasible u v l r)
    (hopt:∀l' r',doubleFeasible u v l' r'→ objective w l+objective w r≤objective w l'+objective w r') :
    feasible u v (avg l r) ∧ ∀x,feasible u v x→ objective w (avg l r)≤objective w x := by
  refine ⟨avg_feasible u v l r h,?_⟩
  intro x hx
  have hh:=hopt x x (double_lift_feasible u v x hx)
  rw [←avg_objective] at hh
  linarith
end DoubleCover
end GraphAtoms
end
end SchedulingClip

#print axioms SchedulingClip.clip_le
#print axioms SchedulingClip.clip_bound
#print axioms SchedulingClip.clip_zero_iff
#print axioms SchedulingClip.sum_clip_le
#print axioms SchedulingClip.sum_clip_eq_of_selected
#print axioms SchedulingClip.selected_le_sum
#print axioms SchedulingClip.clip_window
#print axioms SchedulingClip.clip_exact
#print axioms SchedulingClip.atom_zero_real
#print axioms SchedulingClip.objective_identity
#print axioms SchedulingClip.realGap_nonneg
#print axioms SchedulingClip.primal_optimum
#print axioms SchedulingClip.clip_preserves_optimizer
#print axioms SchedulingClip.size_weight_identity
#print axioms SchedulingClip.size_bound
#print axioms SchedulingClip.indicator_cover
#print axioms SchedulingClip.coverCost_obj
#print axioms SchedulingClip.coverGap_real
#print axioms SchedulingClip.cover_gap_identity
#print axioms SchedulingClip.clip_cover_gap
#print axioms SchedulingClip.clip_cover_gap_exact
#print axioms SchedulingClip.clip_budget_iff
#print axioms SchedulingClip.clip_budget_exact
#print axioms SchedulingClip.lift_mem
#print axioms SchedulingClip.project_mem
#print axioms SchedulingClip.lift_cover
#print axioms SchedulingClip.project_cover
#print axioms SchedulingClip.lift_project_subset
#print axioms SchedulingClip.lift_card
#print axioms SchedulingClip.project_cost_le
#print axioms SchedulingClip.cover_budget_equiv
#print axioms SchedulingClip.blow_card
#print axioms SchedulingClip.no_blow_loop
#print axioms SchedulingClip.fracLift_feasible
#print axioms SchedulingClip.fracLift_obj
#print axioms SchedulingClip.fracProject_nonneg
#print axioms SchedulingClip.fracProject_obj
#print axioms SchedulingClip.fracProject_feasible
#print axioms SchedulingClip.fractional_optimum_transfer
#print axioms SchedulingClip.fractional_optimum_preserved_under_clipping_and_blowup
#print axioms SchedulingClip.exact_aboveLP_transfer
#print axioms SchedulingClip.compressed_twin_count
#print axioms SchedulingClip.avg_feasible
#print axioms SchedulingClip.double_lift_feasible
#print axioms SchedulingClip.avg_objective
#print axioms SchedulingClip.double_optimum
