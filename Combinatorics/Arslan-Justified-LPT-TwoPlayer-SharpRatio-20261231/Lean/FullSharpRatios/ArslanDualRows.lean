import ArslanTwo
open scoped BigOperators
namespace ArslanDualRows
open ArslanTwo
noncomputable section
abbrev BaseRow := Fin 7 ⊕ (Fin 8 ⊕ Fin 8)
abbrev MakespanRow := BaseRow ⊕ Bool
abbrev MinloadRow := BaseRow ⊕ (Bool ⊕ Unit)
abbrev MinloadCol := Fin 8 ⊕ Unit
def loadCoeff (w:ℕ→Bool) (i:ℕ) (p:Bool) (a:Fin 8) : ℝ := if (a:ℕ) < i ∧ w a=p then 1 else 0
def deltaCoeff (i:ℕ) (a:Fin 8) : ℝ := if (a:ℕ)=i then 1 else 0
def compCoeff (w:ℕ→Bool) (i:Fin 8) (a:Fin 8) : ℝ :=
    loadCoeff w i (w i) a-loadCoeff w i (!w i) a
def baseA (l j:ℕ→Bool) : BaseRow→Fin 8→ℝ
  | Sum.inl i,a => deltaCoeff (i+1) a-deltaCoeff i a
  | Sum.inr (Sum.inl i),a => compCoeff l i a
  | Sum.inr (Sum.inr i),a => if jobs j i (!j i)≤jobs j i (j i) then compCoeff j i a else 0
theorem loadCoeff_eval (x:ℕ→ℝ) (w:ℕ→Bool) (i:ℕ) (p:Bool) (hi:i ≤ 8) :
    ∑ a:Fin 8,loadCoeff w i p a*x a=load x w i p := by
  unfold loadCoeff load
  calc
    _=∑ a:Fin 8,(if (a:ℕ) < i then (if w a=p then x a else 0) else 0) := by
      apply Finset.sum_congr rfl
      intro a _
      by_cases h:(a:ℕ) < i <;> by_cases hw:w a=p <;> simp [h,hw]
    _=∑ a∈Finset.range 8,(if a < i then (if w a=p then x a else 0) else 0) :=
      Fin.sum_univ_eq_sum_range (fun a=>if a < i then (if w a=p then x a else 0) else 0) 8
    _=∑ a∈Finset.range i,(if w a=p then x a else 0) := by
      have he:(Finset.range 8).filter (fun a=>a < i)=Finset.range i:=by ext a;simp;omega
      rw [←Finset.sum_filter,he]
theorem deltaCoeff_eval (x:ℕ→ℝ) (i:ℕ) (hi:i < 8) : ∑ a:Fin 8,deltaCoeff i a*x a=x i := by
  unfold deltaCoeff
  calc
    _=∑ a:Fin 8,(if (a:ℕ)=i then x a else 0) := by
      apply Finset.sum_congr rfl
      intro a _
      split_ifs <;> simp
    _=∑ a∈Finset.range 8,(if a=i then x a else 0) :=
      Fin.sum_univ_eq_sum_range (fun a=>if a=i then x a else 0) 8
    _=x i := by rw [Finset.sum_ite_eq'];simp [hi]
theorem compCoeff_eval (x:ℕ→ℝ) (w:ℕ→Bool) (i:Fin 8) :
    ∑ a:Fin 8,compCoeff w i a*x a=load x w i (w i)-load x w i (!w i) := by
  unfold compCoeff
  simp only [sub_mul,Finset.sum_sub_distrib,loadCoeff_eval _ _ _ _ i.isLt.le]
theorem base_feasible (x:ℕ→ℝ) (l j:ℕ→Bool) (hd:Decreasing x 8) (hl:LPT x l 8) (hj:Justified x j 8) :
    ∀ r:BaseRow,∑ a:Fin 8,baseA l j r a*x a≤0 := by
  intro r
  rcases r with i|i
  · simp only [baseA,sub_mul,Finset.sum_sub_distrib]
    rw [deltaCoeff_eval _ _ (by have := i.isLt;omega),deltaCoeff_eval _ _ (by have := i.isLt;omega)]
    exact sub_nonpos.2 (hd i (i+1) (by omega) (by have := i.isLt;omega))
  · rcases i with i|i
    · simp only [baseA,compCoeff_eval]
      exact sub_nonpos.2 (hl i i.isLt)
    · simp only [baseA]
      split_ifs with h
      · rw [compCoeff_eval]
        exact sub_nonpos.2 (hj i i.isLt h)
      · simp
def makeA (l j:ℕ→Bool) : MakespanRow→Fin 8→ℝ
  | Sum.inl r,a => baseA l j r a
  | Sum.inr p,a => loadCoeff j 8 p a
def makeB : MakespanRow→ℝ
  | Sum.inl _ => 0
  | Sum.inr _ => 1
def makeC (l:ℕ→Bool) (p:Bool) : Fin 8→ℝ := loadCoeff l 8 p
theorem make_feasible (x:ℕ→ℝ) (l j:ℕ→Bool) (hd:Decreasing x 8) (hl:LPT x l 8) (hj:Justified x j 8)
    (hcap:∀ p,load x j 8 p≤1) :
    ∀ r:MakespanRow,∑ a:Fin 8,makeA l j r a*x a≤makeB r := by
  rintro (r|p)
  · exact base_feasible x l j hd hl hj r
  · change ∑ a:Fin 8,loadCoeff j 8 p a*x a≤1
    rw [loadCoeff_eval _ _ _ _ (le_refl _)]
    exact hcap p
def minA (l j:ℕ→Bool) (target:Bool) : MinloadRow→MinloadCol→ℝ
  | Sum.inl r,Sum.inl a => baseA l j r a
  | Sum.inl _,Sum.inr _ => 0
  | Sum.inr (Sum.inl p),Sum.inl a => -loadCoeff j 8 p a
  | Sum.inr (Sum.inl _),Sum.inr _ => 1
  | Sum.inr (Sum.inr _),Sum.inl a => loadCoeff l 8 target a
  | Sum.inr (Sum.inr _),Sum.inr _ => 0
def minB : MinloadRow→ℝ
  | Sum.inl _ => 0
  | Sum.inr (Sum.inl _) => 0
  | Sum.inr (Sum.inr _) => 1
def minC : MinloadCol→ℝ
  | Sum.inl _ => 0
  | Sum.inr _ => 1
def minVec (x:ℕ→ℝ) (t:ℝ) : MinloadCol→ℝ
  | Sum.inl a => x a
  | Sum.inr _ => t
theorem min_feasible (x:ℕ→ℝ) (l j:ℕ→Bool) (r:Bool) (t:ℝ)
    (hd:Decreasing x 8) (hl:LPT x l 8) (hj:Justified x j 8)
    (ht:∀ p,t≤load x j 8 p) (hcap:load x l 8 r≤1) :
    ∀ s:MinloadRow,∑ a:MinloadCol,minA l j r s a*minVec x t a≤minB s := by
  intro s
  rcases s with s|s
  · simp only [Fintype.sum_sum_type,minA,minVec,minB,zero_mul,Finset.sum_const_zero,add_zero]
    exact base_feasible x l j hd hl hj s
  · rcases s with p|u
    · simp only [Fintype.sum_sum_type,minA,minVec,minB,neg_mul,one_mul,Finset.sum_neg_distrib,Fintype.sum_unique]
      rw [loadCoeff_eval _ _ _ _ (le_refl _)]
      linarith [ht p]
    · simp only [Fintype.sum_sum_type,minA,minVec,minB,zero_mul,Finset.sum_const_zero,add_zero]
      rw [loadCoeff_eval _ _ _ _ (le_refl _)]
      exact hcap
theorem min_objective (x:ℕ→ℝ) (t:ℝ) : ∑ a:MinloadCol,minC a*minVec x t a=t := by
  simp [Fintype.sum_sum_type,minC,minVec]
def MakespanDualFamily : Prop :=
  ∀ (l j:ℕ→Bool) (r:Bool),l 0=false→j 0=false→(∀ p,jobs j 8 p=4)→
    ∃ y:MakespanRow→ℝ,(∀ i,0≤y i)∧(∀ a,makeC l r a≤∑ i:MakespanRow,y i*makeA l j i a)∧
      (∑ i:MakespanRow,y i*makeB i)≤(11/10:ℝ)
def MinloadDualFamily : Prop :=
  ∀ (l j:ℕ→Bool) (r:Bool),l 0=false→j 0=false→(∀ p,jobs j 8 p=4)→
    ∃ y:MinloadRow→ℝ,(∀ i,0≤y i)∧(∀ a,minC a≤∑ i:MinloadRow,y i*minA l j r i a)∧
      (∑ i:MinloadRow,y i*minB i)≤(10/9:ℝ)
theorem makespan_dual_sound (H:MakespanDualFamily) : MakespanCertificate := by
  intro x l j r hx hd hl hj h0l h0j hcount hcap
  obtain ⟨y,hy,hA,hB⟩:=H l j r h0l h0j hcount
  have hh:=weak_duality (makeA l j) makeB y (makeC l r) (fun a:Fin 8=>x a)
      (fun a=>hx a a.isLt) hy (make_feasible x l j hd hl hj hcap) hA
  unfold makeC at hh
  rw [loadCoeff_eval _ _ _ _ (le_refl _)] at hh
  exact hh.trans hB
theorem minload_dual_sound (H:MinloadDualFamily) : MinloadCertificate := by
  intro x l j r t hx hd hl hj h0l h0j hcount ht hload hcap
  obtain ⟨y,hy,hA,hB⟩:=H l j r h0l h0j hcount
  have hvec:∀ a,0≤minVec x t a:=by
    rintro (a|u)
    · exact hx a a.isLt
    · exact ht
  have hh:=weak_duality (minA l j r) minB y minC (minVec x t)
      hvec hy (min_feasible x l j r t hd hl hj hload hcap) hA
  rw [min_objective] at hh
  exact hh.trans hB
theorem all_makespan_duals (H:MakespanDualFamily) (n:ℕ)
    (x:ℕ→ℝ) (l j:ℕ→Bool) (hx:Nonnegative x n) (hd:Decreasing x n) (hl:LPT x l n) (hj:Justified x j n) :
    high x l n≤(11/10:ℝ)*high x j n :=
  makespan_from_certificate (makespan_dual_sound H) n x l j hx hd hl hj
theorem all_minload_duals (H:MinloadDualFamily) (n:ℕ)
    (x:ℕ→ℝ) (l j:ℕ→Bool) (hx:Nonnegative x n) (hd:Decreasing x n) (hl:LPT x l n) (hj:Justified x j n) :
    low x j n≤(10/9:ℝ)*low x l n :=
  minload_from_certificate (minload_dual_sound H) n x l j hx hd hl hj

def wordExtend (w:Fin 8→Bool) (i:ℕ) : Bool := if h:i < 8 then w ⟨i,h⟩ else false
theorem wordExtend_restrict (w:ℕ→Bool) (i:ℕ) (hi:i < 8) :
    wordExtend (fun a:Fin 8=>w a) i=w i := by simp [wordExtend,hi]
theorem loadCoeff_congr (w w':ℕ→Bool) (hw:∀ i < 8,w i=w' i) (i:ℕ) (p:Bool) (a:Fin 8) :
    loadCoeff w i p a=loadCoeff w' i p a := by simp [loadCoeff,hw a a.isLt]
theorem compCoeff_congr (w w':ℕ→Bool) (hw:∀ i < 8,w i=w' i) (i a:Fin 8) :
    compCoeff w i a=compCoeff w' i a := by
  simp only [compCoeff,loadCoeff_congr w w' hw,hw i i.isLt]
theorem baseA_congr (l l' j j':ℕ→Bool) (hl:∀ i < 8,l i=l' i) (hj:∀ i < 8,j i=j' i) :
    baseA l j=baseA l' j' := by
  funext r a
  rcases r with i|i
  · rfl
  · rcases i with i|i
    · exact compCoeff_congr l l' hl i a
    · simp only [baseA]
      rw [jobs_congr j j' i (!j i) (fun k hk=>hj k (by have := i.isLt;omega)),
        jobs_congr j j' i (j i) (fun k hk=>hj k (by have := i.isLt;omega)),hj i i.isLt,compCoeff_congr j j' hj]
theorem makeA_congr (l l' j j':ℕ→Bool) (hl:∀ i < 8,l i=l' i) (hj:∀ i < 8,j i=j' i) :
    makeA l j=makeA l' j' := by
  funext r a;rcases r with r|p
  · exact congrFun (congrFun (baseA_congr l l' j j' hl hj) r) a
  · exact loadCoeff_congr j j' hj 8 p a
theorem makeC_congr (l l':ℕ→Bool) (hl:∀ i < 8,l i=l' i) (p:Bool) :
    makeC l p=makeC l' p := by funext a;exact loadCoeff_congr l l' hl 8 p a
theorem minA_congr (l l' j j':ℕ→Bool) (hl:∀ i < 8,l i=l' i) (hj:∀ i < 8,j i=j' i) (p:Bool) :
    minA l j p=minA l' j' p := by
  funext r a
  rcases r with r|r <;> rcases a with a|a
  · exact congrFun (congrFun (baseA_congr l l' j j' hl hj) r) a
  · rfl
  · rcases r with q|u
    · simp only [minA,loadCoeff_congr j j' hj]
    · exact loadCoeff_congr l l' hl 8 p a
  · rcases r <;> rfl
def FirstZero (w:Fin 8→Bool) : Prop := w 0=false
def Balanced (w:Fin 8→Bool) : Prop := jobs (wordExtend w) 8 false=4 ∧ jobs (wordExtend w) 8 true=4
def FiniteMakespanDualFamily : Prop :=
  ∀ (l j:Fin 8→Bool) (r:Bool),FirstZero l→FirstZero j→Balanced j→
    ∃ y:MakespanRow→ℝ,(∀ i,0≤y i)∧
      (∀ a,makeC (wordExtend l) r a≤∑ i:MakespanRow,y i*makeA (wordExtend l) (wordExtend j) i a)∧
      (∑ i:MakespanRow,y i*makeB i)≤(11/10:ℝ)
def FiniteMinloadDualFamily : Prop :=
  ∀ (l j:Fin 8→Bool) (r:Bool),FirstZero l→FirstZero j→Balanced j→
    ∃ y:MinloadRow→ℝ,(∀ i,0≤y i)∧
      (∀ a,minC a≤∑ i:MinloadRow,y i*minA (wordExtend l) (wordExtend j) r i a)∧
      (∑ i:MinloadRow,y i*minB i)≤(10/9:ℝ)
theorem finite_makespan_family (H:FiniteMakespanDualFamily) : MakespanDualFamily := by
  intro l j r h0l h0j hc
  let l':Fin 8→Bool:=fun a=>l a
  let j':Fin 8→Bool:=fun a=>j a
  have hl:∀ i < 8,wordExtend l' i=l i:=wordExtend_restrict l
  have hj:∀ i < 8,wordExtend j' i=j i:=wordExtend_restrict j
  have hb:Balanced j':=by
    unfold Balanced
    rw [jobs_congr _ _ _ _ hj,jobs_congr _ _ _ _ hj]
    exact ⟨hc false,hc true⟩
  obtain ⟨y,hy,hA,hB⟩:=H l' j' r h0l h0j hb
  rw [makeA_congr _ _ _ _ hl hj,makeC_congr _ _ hl] at hA
  exact ⟨y,hy,hA,hB⟩
theorem finite_minload_family (H:FiniteMinloadDualFamily) : MinloadDualFamily := by
  intro l j r h0l h0j hc
  let l':Fin 8→Bool:=fun a=>l a
  let j':Fin 8→Bool:=fun a=>j a
  have hl:∀ i < 8,wordExtend l' i=l i:=wordExtend_restrict l
  have hj:∀ i < 8,wordExtend j' i=j i:=wordExtend_restrict j
  have hb:Balanced j':=by
    unfold Balanced
    rw [jobs_congr _ _ _ _ hj,jobs_congr _ _ _ _ hj]
    exact ⟨hc false,hc true⟩
  obtain ⟨y,hy,hA,hB⟩:=H l' j' r h0l h0j hb
  rw [minA_congr _ _ _ _ hl hj] at hA
  exact ⟨y,hy,hA,hB⟩
theorem all_makespan_finite_duals (H:FiniteMakespanDualFamily) (n:ℕ)
    (x:ℕ→ℝ) (l j:ℕ→Bool) (hx:Nonnegative x n) (hd:Decreasing x n) (hl:LPT x l n) (hj:Justified x j n) :
    high x l n≤(11/10:ℝ)*high x j n :=
  all_makespan_duals (finite_makespan_family H) n x l j hx hd hl hj
theorem all_minload_finite_duals (H:FiniteMinloadDualFamily) (n:ℕ)
    (x:ℕ→ℝ) (l j:ℕ→Bool) (hx:Nonnegative x n) (hd:Decreasing x n) (hl:LPT x l n) (hj:Justified x j n) :
    low x j n≤(10/9:ℝ)*low x l n :=
  all_minload_duals (finite_minload_family H) n x l j hx hd hl hj

set_option maxRecDepth 20000 in
set_option maxHeartbeats 2000000 in
theorem first_word_count :
    (Finset.univ.filter (fun w:Fin 8→Bool=>w 0=false)).card=128 := by decide
set_option maxRecDepth 20000 in
set_option maxHeartbeats 2000000 in
theorem balanced_word_count :
    (Finset.univ.filter (fun w:Fin 8→Bool=>w 0=false∧
      jobs (wordExtend w) 8 false=4∧jobs (wordExtend w) 8 true=4)).card=35 := by decide
theorem certificate_case_count :
    (Finset.univ.filter (fun w:Fin 8→Bool=>w 0=false)).card *
      (Finset.univ.filter (fun w:Fin 8→Bool=>w 0=false∧jobs (wordExtend w) 8 false=4∧jobs (wordExtend w) 8 true=4)).card *
      Fintype.card Bool=8960 := by rw [first_word_count,balanced_word_count,Fintype.card_bool]
end
end ArslanDualRows

#print axioms ArslanDualRows.loadCoeff_eval
#print axioms ArslanDualRows.deltaCoeff_eval
#print axioms ArslanDualRows.compCoeff_eval
#print axioms ArslanDualRows.base_feasible
#print axioms ArslanDualRows.make_feasible
#print axioms ArslanDualRows.min_feasible
#print axioms ArslanDualRows.min_objective
#print axioms ArslanDualRows.makespan_dual_sound
#print axioms ArslanDualRows.minload_dual_sound
#print axioms ArslanDualRows.all_makespan_duals
#print axioms ArslanDualRows.all_minload_duals
#print axioms ArslanDualRows.wordExtend_restrict
#print axioms ArslanDualRows.loadCoeff_congr
#print axioms ArslanDualRows.compCoeff_congr
#print axioms ArslanDualRows.baseA_congr
#print axioms ArslanDualRows.makeA_congr
#print axioms ArslanDualRows.makeC_congr
#print axioms ArslanDualRows.minA_congr
#print axioms ArslanDualRows.finite_makespan_family
#print axioms ArslanDualRows.finite_minload_family
#print axioms ArslanDualRows.all_makespan_finite_duals
#print axioms ArslanDualRows.all_minload_finite_duals
#print axioms ArslanDualRows.first_word_count
#print axioms ArslanDualRows.balanced_word_count
#print axioms ArslanDualRows.certificate_case_count
