import MSVCGraph

namespace MSVCForest
open MSVC MSVCGraph Finset
open scoped BigOperators
variable {I:Type*} [Fintype I] [DecidableEq I] (t a:I→ℕ) (b:∀ i:I,Fin (t i)→ℕ)

abbrev V := Σ i:I,Vertices (a i) (b i)
abbrev E := Σ i:I,Edges (a i) (b i)

def left : E t a b→V t a b:=fun e=>⟨e.1,Gleft (a e.1) (b e.1) e.2⟩
def right : E t a b→V t a b:=fun e=>⟨e.1,Gright (a e.1) (b e.1) e.2⟩
def assign (S:∀ i:I,Finset (Fin (t i))) : E t a b→Bool:=fun e=>Gassign (a e.1) (b e.1) (S e.1) e.2

theorem local_load (u:E t a b→Bool) (v:V t a b):
    loads (left t a b) (right t a b) u v =
      loads (Gleft (a v.1) (b v.1)) (Gright (a v.1) (b v.1)) (fun e=>u ⟨v.1,e⟩) v.2 := by
  classical
  rcases v with ⟨k,v⟩
  rw [load_count_sum,load_count_sum,Fintype.sum_sigma]
  rw [sum_eq_single k]
  · apply sum_congr rfl
    intro e he
    simp [endpoint,left,right]
    split <;> simp
  · intro i hi hne
    apply sum_eq_zero
    intro e he
    simp [endpoint,left,right]
    split <;> simp [hne]
  · simp

theorem normalized_load (S:∀ i:I,Finset (Fin (t i))) (v:V t a b):
    loads (left t a b) (right t a b) (assign t a b S) v =
      gadgetLoads (a v.1) (b v.1) (S v.1) (fun _=>0) v.2:=by
  rw [local_load]
  exact congrFun (actual_gadget_loads (a v.1) (b v.1) (S v.1)) v.2

omit [Fintype I] in
theorem forest_pendant (i:I) (x:Leaves (a i) (b i)):
    pendant (left t a b) (right t a b) ⟨i,Sum.inr x⟩:=by
  have hp:=gadget_pendants (a i) (b i) x
  constructor
  · simp [left,right,hp.1]
  · intro e he
    rcases e with ⟨j,y⟩
    by_cases hj:j=i
    · subst j
      have hy:y≠Sum.inr x:=fun h=>he (by subst y; rfl)
      simpa [left,right] using hp.2 y hy
    · simp [left,right,hj]

theorem forest_normalize (u:E t a b→Bool):
    ∃ S:∀ i:I,Finset (Fin (t i)),
      twiceCost (Fintype.card (E t a b)) (loads (left t a b) (right t a b) (assign t a b S))≤
      twiceCost (Fintype.card (E t a b)) (loads (left t a b) (right t a b) u):=by
  classical
  let P:Finset (E t a b):=univ.filter fun e=>e.2.isRight
  let S:∀ i:I,Finset (Fin (t i)):=fun i=>univ.filter fun e=>u ⟨i,Sum.inl e⟩=true
  have hp:∀ e∈P,pendant (left t a b) (right t a b) e:=by
    intro e he
    rcases e with ⟨i,x⟩
    rcases x with j|x
    · simp [P] at he
    · exact forest_pendant t a b i x
  have hh:MSVCGraph.normalize u P=assign t a b S:=by
    funext e
    rcases e with ⟨i,x⟩
    rcases x with j|x
    · cases h:u ⟨i,Sum.inl j⟩ <;> simp [MSVCGraph.normalize,P,assign,Gassign,S,h]
    · simp [MSVCGraph.normalize,P,assign,Gassign]
  exact ⟨S,hh ▸ MSVCGraph.normalize_pendants (left t a b) (right t a b) u P hp⟩

def background (S:∀ i:I,Finset (Fin (t i))) (i:I) (v:V t a b):ℕ :=
  if v.1=i then 0 else gadgetLoads (a v.1) (b v.1) (S v.1) (fun _=>0) v.2

theorem component_hist (S:∀ i:I,Finset (Fin (t i))) (i:I) (j:ℕ) (hj:0<j):
    hist (loads (left t a b) (right t a b) (assign t a b S)) j=
      hist (gadgetLoads (a i) (b i) (S i) (background t a b S i)) j:=by
  classical
  simp_rw [hist_sum,normalized_load]
  rw [Fintype.sum_sigma,Fintype.sum_sum_type,Fintype.sum_sigma]
  have hlocal:(∑ v:Vertices (a i) (b i),if j≤gadgetLoads (a i) (b i) (S i) (fun _=>0) v then (1:ℤ) else 0)=
      ∑ v:Option (Fin (t i)),if j≤gadgetLoads (a i) (b i) (S i) (background t a b S i) (Sum.inl v) then 1 else 0:=by
    rw [Fintype.sum_sum_type]
    simp [gadgetLoads,show ¬j≤0 by omega]
    rfl
  rw [←sum_erase_add _ _ (mem_univ i),←sum_erase_add _ _ (mem_univ i)]
  have hrest:(∑ k∈univ.erase i,∑ v:Vertices (a k) (b k),if j≤gadgetLoads (a k) (b k) (S k) (fun _=>0) v then (1:ℤ) else 0)=
      ∑ k∈univ.erase i,∑ v:Vertices (a k) (b k),
        if j≤gadgetLoads (a i) (b i) (S i) (background t a b S i) (Sum.inr ⟨k,v⟩) then 1 else 0:=by
    apply sum_congr rfl
    intro k hk
    simp only [gadgetLoads,background,if_neg (mem_erase.mp hk).1]
    rfl
  rw [hrest,hlocal]
  have hzero:(∑ v:Vertices (a i) (b i),if j≤gadgetLoads (a i) (b i) (S i) (background t a b S i) (Sum.inr ⟨i,v⟩) then (1:ℤ) else 0)=0:=by
    apply sum_eq_zero
    intro v hv
    simp [gadgetLoads,background,show ¬j≤0 by omega]
  rw [hzero]
  ring

omit [Fintype I] in
theorem background_update (S:∀ i:I,Finset (Fin (t i))) (i:I) (D:Finset (Fin (t i))):
    background t a b (Function.update S i D) i=background t a b S i:=by
  funext v
  unfold background
  by_cases hv:v.1=i
  · simp [hv]
  · simp [hv]

theorem component_cost (S:∀ i:I,Finset (Fin (t i))) (i:I) (M:ℕ):
    twiceCost M (loads (left t a b) (right t a b) (assign t a b S))=
      twiceCost M (gadgetLoads (a i) (b i) (S i) (background t a b S i)):=by
  unfold twiceCost
  apply sum_congr rfl
  intro j hj
  rw [component_hist t a b S i (j+1) (by omega)]

omit [DecidableEq I] in
theorem global_edge_count:
    Fintype.card (E t a b)=∑ i:I,(t i+a i+∑ j:Fin (t i),b i j):=by
  rw [Fintype.card_sigma]
  simp_rw [edge_count]

omit [DecidableEq I] in
theorem local_cap_center (i:I):a i+t i≤Fintype.card (E t a b):=by
  rw [global_edge_count]
  have hh:(t i+a i+∑ j:Fin (t i),b i j)≤∑ k:I,(t k+a k+∑ j:Fin (t k),b k j):=
    single_le_sum (f:=fun k:I=>t k+a k+∑ j:Fin (t k),b k j) (fun _ _=>Nat.zero_le _) (mem_univ i)
  omega

omit [DecidableEq I] in
theorem local_cap_child (i:I) (j:Fin (t i)):b i j+1≤Fintype.card (E t a b):=by
  rw [global_edge_count]
  have hh:(t i+a i+∑ j:Fin (t i),b i j)≤∑ k:I,(t k+a k+∑ j:Fin (t k),b k j):=
    single_le_sum (f:=fun k:I=>t k+a k+∑ j:Fin (t k),b k j) (fun _ _=>Nat.zero_le _) (mem_univ i)
  have h:b i j≤∑ j:Fin (t i),b i j:=single_le_sum (fun _ _=>Nat.zero_le _) (mem_univ j)
  have hj:=j.isLt
  omega

theorem component_extreme (S:∀ i:I,Finset (Fin (t i))) (i:I)
    (hb:Monotone (b i)) (hg:∀ j:ℕ,∀ h:j+1<t i,b i ⟨j+1,h⟩≤b i ⟨j,by omega⟩+1):
    ∃ D:Finset (Fin (t i)),(D=∅∨D=univ) ∧
    twiceCost (Fintype.card (E t a b)) (loads (left t a b) (right t a b) (assign t a b (Function.update S i D)))≤
      twiceCost (Fintype.card (E t a b)) (loads (left t a b) (right t a b) (assign t a b S)):=by
  have h:=gadget_extremes (Fintype.card (E t a b)) (a i) (b i) (S i) (background t a b S i)
    hb hg (local_cap_center t a b i) (local_cap_child t a b i)
  rcases min_le_iff.mp h with h|h
  · refine ⟨∅,Or.inl rfl,?_⟩
    rw [component_cost t a b _ i,component_cost t a b S i,background_update,Function.update_self]
    exact h
  · refine ⟨univ,Or.inr rfl,?_⟩
    rw [component_cost t a b _ i,component_cost t a b S i,background_update,Function.update_self]
    exact h

theorem forest_extremes (S:∀ i:I,Finset (Fin (t i)))
    (hb:∀ i,Monotone (b i)) (hg:∀ i j,∀ h:j+1<t i,b i ⟨j+1,h⟩≤b i ⟨j,by omega⟩+1):
    ∃ T:∀ i:I,Finset (Fin (t i)),(∀ i,T i=∅∨T i=univ) ∧
    twiceCost (Fintype.card (E t a b)) (loads (left t a b) (right t a b) (assign t a b T))≤
      twiceCost (Fintype.card (E t a b)) (loads (left t a b) (right t a b) (assign t a b S)):=by
  classical
  have h:∀ P:Finset I,∃ T:∀ i:I,Finset (Fin (t i)),(∀ i∈P,T i=∅∨T i=univ) ∧
      twiceCost (Fintype.card (E t a b)) (loads (left t a b) (right t a b) (assign t a b T))≤
      twiceCost (Fintype.card (E t a b)) (loads (left t a b) (right t a b) (assign t a b S)):=by
    intro P
    induction P using Finset.induction_on with
    | empty=>exact ⟨S,by simp,le_rfl⟩
    | insert i P hi ih=>
      obtain ⟨T,hT,hcost⟩:=ih
      obtain ⟨D,hD,hcost'⟩:=component_extreme t a b T i (hb i) (hg i)
      refine ⟨Function.update T i D,?_,hcost'.trans hcost⟩
      intro k hk
      rcases mem_insert.mp hk with rfl|hk
      · simpa using hD
      · have hn:k≠i:=fun h=>hi (h ▸ hk)
        rw [Function.update_of_ne hn]
        exact hT k hk
  obtain ⟨T,hT,hcost⟩:=h univ
  exact ⟨T,fun i=>hT i (mem_univ i),hcost⟩

/-- Actual disjoint forest of arbitrarily many heterogeneous stars-of-stars:
    every ordering budget has an equivalent all-extreme endpoint assignment. -/
theorem forest_budget_iff (B:ℤ)
    (hb:∀ i,Monotone (b i)) (hg:∀ i j,∀ h:j+1<t i,b i ⟨j+1,h⟩≤b i ⟨j,by omega⟩+1):
    (∃ σ:V t a b≃Fin (Fintype.card (V t a b)),twiceMSVC (left t a b) (right t a b) σ≤B) ↔
    ∃ T:∀ i:I,Finset (Fin (t i)),(∀ i,T i=∅∨T i=univ) ∧
    twiceCost (Fintype.card (E t a b)) (loads (left t a b) (right t a b) (assign t a b T))≤B:=by
  rw [msvc_histogram_equiv]
  constructor
  · rintro ⟨u,hu⟩
    obtain ⟨S,hS⟩:=forest_normalize t a b u
    obtain ⟨T,hT,hcost⟩:=forest_extremes t a b S hb hg
    exact ⟨T,hT,hcost.trans (hS.trans hu)⟩
  · rintro ⟨T,hT,hB⟩
    exact ⟨assign t a b T,hB⟩

end MSVCForest

namespace MSVCX3C
open MSVC MSVCGraph MSVCForest Finset
open scoped BigOperators
variable {s:ℕ}

set_option linter.unnecessarySeqFocus false in
def childIndex (s:ℕ): Fin (4*s)≃Fin s×Bool×Bool where
  toFun j := (⟨j.val/4,by have h:=j.isLt; omega⟩,decide (2≤j.val%4),decide (j.val%2=1))
  invFun x := ⟨4*x.1.val+(if x.2.1 then 2 else 0)+(if x.2.2 then 1 else 0),by
    have h:=x.1.isLt
    split_ifs <;> omega⟩
  left_inv j := by
    apply Fin.ext
    change 4*(j.val/4)+(if decide (2≤j.val%4) then 2 else 0)+(if decide (j.val%2=1) then 1 else 0)=j.val
    simp only [decide_eq_true_eq]
    split_ifs <;> omega
  right_inv x := by
    rcases x with ⟨i,h,c⟩
    apply Prod.ext
    · apply Fin.ext
      change (4*i.val+(if h then 2 else 0)+(if c then 1 else 0))/4=i.val
      cases h <;> cases c <;> simp <;> omega
    · apply Prod.ext
      · change decide (2≤(4*i.val+(if h then 2 else 0)+(if c then 1 else 0))%4)=h
        cases h <;> cases c <;> simp <;> omega
      · change decide ((4*i.val+(if h then 2 else 0)+(if c then 1 else 0))%2=1)=c
        cases h <;> cases c <;> simp <;> omega

def sortedBase (T:Finset (Fin s)) (j:Fin (4*s)):ℕ :=
  gadgetThreshold T (childIndex s j)-1

theorem sortedBase_formula (T:Finset (Fin s)) (j:Fin (4*s)):
    sortedBase T j=s+2+2*(j.val/4)+
      (if 2≤j.val%4 ∨ (j.val%2=1 ∧ (childIndex s j).1∈T) then 1 else 0):=by
  unfold sortedBase gadgetThreshold baseThreshold childIndex
  simp only [Equiv.coe_fn_mk,Bool.or_eq_true,Bool.and_eq_true,decide_eq_true_eq]
  split_ifs <;> omega

theorem sortedBase_monotone (T:Finset (Fin s)):Monotone (sortedBase T):=by
  intro j k hjk
  rw [sortedBase_formula,sortedBase_formula]
  have hj:j.val≤k.val:=hjk
  by_cases hd:j.val/4=k.val/4
  · have he:(childIndex s j).1=(childIndex s k).1:=Fin.ext hd
    rw [he]
    by_cases hk:2≤k.val%4 ∨ (k.val%2=1 ∧ (childIndex s k).1∈T)
    · rw [if_pos hk]
      split_ifs <;> omega
    · have hk2:k.val%4<2:=by
        by_contra! h
        exact hk (Or.inl h)
      have hjn:¬(2≤j.val%4 ∨ (j.val%2=1 ∧ (childIndex s k).1∈T)):=by
        intro hh
        rcases hh with hh|⟨hmod,hmem⟩
        · omega
        · apply hk
          exact Or.inr ⟨by omega,hmem⟩
      rw [if_neg hk,if_neg hjn]
      omega
  · split_ifs <;> omega

theorem sortedBase_gap (T:Finset (Fin s)) (j:ℕ) (hj:j+1<4*s):
    sortedBase T ⟨j+1,hj⟩≤sortedBase T ⟨j,by omega⟩+1:=by
  rw [sortedBase_formula,sortedBase_formula]
  change s+2+2*((j+1)/4)+(if 2≤(j+1)%4 ∨ ((j+1)%2=1 ∧ (childIndex s ⟨j+1,hj⟩).1∈T) then 1 else 0)≤
    s+2+2*(j/4)+(if 2≤j%4 ∨ (j%2=1 ∧ (childIndex s ⟨j,by omega⟩).1∈T) then 1 else 0)+1
  split_ifs <;> omega

theorem sortedBase_bounds (T:Finset (Fin s)) (j:Fin (4*s)):
    s+2≤sortedBase T j ∧ sortedBase T j+1≤3*s+2:=by
  rw [sortedBase_formula]
  have hj:=j.isLt
  split_ifs <;> omega

theorem gadget0_hist (T:Finset (Fin s)) (j:ℕ) (hj:0<j):
    hist (gadgetLoads 2 (sortedBase T) ∅ (fun (_:Leaves 2 (sortedBase T))=>0)) j=gadgetHist0 T j:=by
  classical
  rw [hist_sum,Fintype.sum_sum_type,Fintype.sum_option]
  unfold gadgetHist0 childHist
  rw [←sum_boole]
  have hsum:(∑ i:Fin (4*s),if j≤gadgetLoads 2 (sortedBase T) ∅ (fun (_:Leaves 2 (sortedBase T))=>0) (Sum.inl (some i)) then (1:ℤ) else 0)=
    ∑ x:Fin s×Bool×Bool,if j≤gadgetThreshold T x then 1 else 0:=by
    have hh:=Equiv.sum_comp (childIndex s) (fun x=>if j≤gadgetThreshold T x then (1:ℤ) else 0)
    rw [←hh]
    apply sum_congr rfl
    intro i hi
    have hp:0<gadgetThreshold T (childIndex s i):=by unfold gadgetThreshold baseThreshold; omega
    simp [gadgetLoads,sortedBase,show gadgetThreshold T (childIndex s i)-1+1=gadgetThreshold T (childIndex s i) by omega]
  rw [hsum]
  simp [gadgetLoads,show ¬j≤0 by omega]

theorem gadget1_hist (T:Finset (Fin s)) (j:ℕ) (hj:0<j):
    hist (gadgetLoads 2 (sortedBase T) univ (fun (_:Leaves 2 (sortedBase T))=>0)) j=gadgetHist1 T j:=by
  classical
  rw [hist_sum,Fintype.sum_sum_type,Fintype.sum_option]
  unfold gadgetHist1 childBaseHist
  rw [←sum_boole]
  have hsum:(∑ i:Fin (4*s),if j≤gadgetLoads 2 (sortedBase T) univ (fun (_:Leaves 2 (sortedBase T))=>0) (Sum.inl (some i)) then (1:ℤ) else 0)=
    ∑ x:Fin s×Bool×Bool,if j≤gadgetThreshold T x-1 then 1 else 0:=by
    have hh:=Equiv.sum_comp (childIndex s) (fun x=>if j≤gadgetThreshold T x-1 then (1:ℤ) else 0)
    rw [←hh]
    apply sum_congr rfl
    intro i hi
    simp [gadgetLoads,sortedBase]
  rw [hsum]
  simp [gadgetLoads,show ¬j≤0 by omega,add_comm]

def noChildren : Fin 0→ℕ := fun i=>Fin.elim0 i

theorem star_hist (l:ℕ) (S:Finset (Fin 0)) (j:ℕ) (hj:0<j):
    hist (gadgetLoads l noChildren S (fun (_:Leaves l noChildren)=>0)) j=starPrefix l j:=by
  classical
  have he:S=∅:=by ext i; exact Fin.elim0 i
  subst S
  rw [hist_sum,Fintype.sum_sum_type,Fintype.sum_option]
  simp [gadgetLoads,starPrefix,show ¬j≤0 by omega,show 1≤j by omega]

section Actual
variable {J:Type*} [Fintype J] [DecidableEq J] (F:J→Finset (Fin s)) (q:ℕ) (L:ℤ)
def initial (j:ℕ):ℤ := if j=0 then 0 else ∑ i:J,gadgetHist0 (F i) j

def equalCount (e:Fin s):ℕ := (L-dot s (initial F) (vVector s e)).toNat
def plusCount :ℕ := (max (correction s q (initial F) L) 0).toNat
def minusCount :ℕ := (max (-correction s q (initial F) L) 0).toNat

abbrev Index := Sum J (Sum (Σ e:Fin s,Fin (equalCount F L e)) (Sum (Fin (plusCount F q L)) (Fin (minusCount F q L))))

def Tcount : Index F q L→ℕ
  | .inl _=>4*s
  | .inr _=>0

def Acount : Index F q L→ℕ
  | .inl _=>2
  | .inr (.inl x)=>baseThreshold s x.1 false
  | .inr (.inr (.inl _))=>3
  | .inr (.inr (.inr _))=>4*s+1

def Bcount : (i:Index F q L)→Fin (Tcount F q L i)→ℕ
  | .inl i=>sortedBase (F i)
  | .inr _=>noChildren

omit [DecidableEq J] in
theorem B_mono (i:Index F q L):Monotone (Bcount F q L i):=by
  cases i with
  | inl i=>exact sortedBase_monotone (F i)
  | inr i=>intro _ x; exact Fin.elim0 x

omit [DecidableEq J] in
theorem B_gap (i:Index F q L) (j:ℕ) (h:j+1<Tcount F q L i):
    Bcount F q L i ⟨j+1,h⟩≤Bcount F q L i ⟨j,by omega⟩+1:=by
  cases i with
  | inl i=>exact sortedBase_gap (F i) j h
  | inr i=>change j+1<0 at h; omega

omit [DecidableEq J] in
theorem initial_zero : initial F 0=0:=by simp [initial]

theorem chosen_Hist (S:Finset J) :
    ∀ j:ℕ, j>0 →
      initial F j+∑ i∈S,(gadgetHist1 (F i) j-gadgetHist0 (F i) j)=
        ∑ i:J,if i∈S then gadgetHist1 (F i) j else gadgetHist0 (F i) j:=by
  classical
  intro j hj
  unfold initial
  rw [if_neg (by omega)]
  have hf:univ.filter (fun i:J=>i∈S)=S:=by ext i; simp
  rw [←hf,sum_filter]
  rw [←sum_add_distrib]
  apply sum_congr rfl
  intro i hi
  by_cases h:i∈S <;> simp [h]

def selectExtremes (S:Finset J) : ∀ i:Index F q L,Finset (Fin (Tcount F q L i))
  | .inl i=>if i∈S then univ else ∅
  | .inr _=>∅

theorem selection_extreme (S:Finset J) : ∀ i:Index F q L,
    selectExtremes F q L S i=∅∨selectExtremes F q L S i=univ:=by
  intro i
  cases i with
  | inl i=>by_cases h:i∈S <;> simp [selectExtremes,h]
  | inr i=>exact Or.inl rfl

theorem extract_selection (U:∀ i:Index F q L,Finset (Fin (Tcount F q L i)))
    (hU:∀ i,U i=∅∨U i=univ):
    ∃ S:Finset J,U=selectExtremes F q L S:=by
  classical
  let S:Finset J:=univ.filter fun i=>U (Sum.inl i)=univ
  refine ⟨S,?_⟩
  funext i
  cases i with
  | inl i=>
    by_cases h:U (Sum.inl i)=univ
    · simp [selectExtremes,S,h]
    · have h0:U (Sum.inl i)=∅:=(hU (Sum.inl i)).resolve_right h
      simp [selectExtremes,S,h0]
  | inr i=>
    ext x
    exact Fin.elim0 x

abbrev RV := MSVCForest.V (Tcount F q L) (Acount F q L) (Bcount F q L)
abbrev RE := MSVCForest.E (Tcount F q L) (Acount F q L) (Bcount F q L)

def rLeft : RE F q L→RV F q L:=MSVCForest.left _ _ _
def rRight : RE F q L→RV F q L:=MSVCForest.right _ _ _
def rAssign (S:Finset J):RE F q L→Bool:=MSVCForest.assign _ _ _ (selectExtremes F q L S)

def profile (S:Finset J) (i:Index F q L) (j:ℕ):ℤ :=
  hist (gadgetLoads (Acount F q L i) (Bcount F q L i) (selectExtremes F q L S i)
    (fun (_:Leaves (Acount F q L i) (Bcount F q L i))=>0)) j

theorem selected_hist (S:Finset J) (hL:∀ e:Fin s,dot s (initial F) (vVector s e)≤L)
    (j:ℕ) (hj:0<j):
    hist (loads (rLeft F q L) (rRight F q L) (rAssign F q L S)) j=
      switchHist (tuned s q (initial F) L) F S j:=by
  classical
  have hh:hist (loads (rLeft F q L) (rRight F q L) (rAssign F q L S)) j=
      ∑ i:Index F q L,profile F q L S i j:=by
    unfold profile
    simp_rw [hist_sum]
    unfold rLeft rRight rAssign
    rw [Fintype.sum_sigma]
    apply sum_congr rfl
    intro i hi
    apply sum_congr rfl
    intro v hv
    have he:=normalized_load (Tcount F q L) (Acount F q L) (Bcount F q L) (selectExtremes F q L S) ⟨i,v⟩
    exact congrArg (fun x:ℕ=>if j≤x then (1:ℤ) else 0) he
  rw [hh,Fintype.sum_sum_type,Fintype.sum_sum_type,Fintype.sum_sum_type,Fintype.sum_sigma]
  have hG:∀ i:J,profile F q L S (Sum.inl i) j=
      if i∈S then gadgetHist1 (F i) j else gadgetHist0 (F i) j:=by
    intro i
    unfold profile
    by_cases h:i∈S
    · simp only [Acount,Bcount,selectExtremes,if_pos h]
      exact gadget1_hist (F i) j hj
    · simp only [Acount,Bcount,selectExtremes,if_neg h]
      exact gadget0_hist (F i) j hj
  have hEq:∀ (e:Fin s) (k:Fin (equalCount F L e)),
      profile F q L S (Sum.inr (Sum.inl ⟨e,k⟩)) j=starPrefix (baseThreshold s e false) j:=
    fun e k=>star_hist _ _ _ hj
  have hp:∀ k:Fin (plusCount F q L),profile F q L S (Sum.inr (Sum.inr (Sum.inl k))) j=starPrefix 3 j:=
    fun k=>star_hist _ _ _ hj
  have hm:∀ k:Fin (minusCount F q L),profile F q L S (Sum.inr (Sum.inr (Sum.inr k))) j=starPrefix (4*s+1) j:=
    fun k=>star_hist _ _ _ hj
  simp_rw [hG,hEq,hp,hm,sum_const,card_univ,Fintype.card_fin,nsmul_eq_mul]
  have hc:∀ e:Fin s,(equalCount F L e:ℤ)=L-dot s (initial F) (vVector s e):=
    fun e=>Int.toNat_of_nonneg (sub_nonneg.mpr (hL e))
  simp_rw [hc]
  unfold plusCount minusCount
  rw [Int.toNat_of_nonneg (le_max_right _ _),Int.toNat_of_nonneg (le_max_right _ _),←chosen_Hist F S j hj]
  unfold switchHist tuned equalized
  ring

theorem selected_load_cap (S:Finset J) (hs:3≤s) (v:RV F q L):
    loads (rLeft F q L) (rRight F q L) (rAssign F q L S) v≤4*s+2:=by
  unfold rLeft rRight rAssign
  have he:=normalized_load (Tcount F q L) (Acount F q L) (Bcount F q L) (selectExtremes F q L S) v
  apply le_trans (le_of_eq he)
  rcases v with ⟨i,v⟩
  change gadgetLoads (Acount F q L i) (Bcount F q L i) (selectExtremes F q L S i) (fun (_:Leaves (Acount F q L i) (Bcount F q L i))=>0) v≤4*s+2
  apply gadget_load_cap
  · rcases i with i|i
    · simp [Tcount,Acount]
      omega
    · rcases i with x|x
      · have he:=x.1.isLt
        simp [Acount,Tcount,baseThreshold]
        omega
      · rcases x with x|x
        · simp [Acount,Tcount]; omega
        · simp [Acount,Tcount]
  · intro k
    rcases i with i|i
    · have h:sortedBase (F i) k+1≤3*s+2:=(sortedBase_bounds (F i) k).2
      exact le_trans h (by omega)
    · exact Fin.elim0 k
  · intro w
    omega

omit [DecidableEq J] in
theorem zero_profile (S:Finset J):switchHist (tuned s q (initial F) L) F S 0=0:=by
  unfold switchHist tuned equalized initial starPrefix gadgetHist0 gadgetHist1 childHist childBaseHist
  simp

theorem profile_cost (A:ℕ→ℤ) (N:ℕ) (hN:N=4*s+2) (h0:A 0=0):
    arrayCost s A=∑ j∈range N,A (j+1)*(A (j+1)+1):=by
  unfold arrayCost dot coordSum
  rw [←sum_add_distrib]
  have hn:4*s+3=N+1:=by omega
  rw [hn,sum_range_succ']
  simp [h0]
  apply sum_congr rfl
  intro j hj
  ring

theorem selected_array_cost (S:Finset J) (hs:3≤s) (hL:∀ e:Fin s,dot s (initial F) (vVector s e)≤L):
    twiceCost (Fintype.card (RE F q L)) (loads (rLeft F q L) (rRight F q L) (rAssign F q L S))=
      arrayCost s (switchHist (tuned s q (initial F) L) F S):=by
  let M:=Fintype.card (RE F q L)
  let H:=4*s+2
  have hh:twiceCost M (loads (rLeft F q L) (rRight F q L) (rAssign F q L S))=
      twiceCost H (loads (rLeft F q L) (rRight F q L) (rAssign F q L S)):=by
    rcases le_total M H with h|h
    · exact (cost_extend M H _ (loads_cap _ _ _) h).symm
    · exact cost_extend H M _ (selected_load_cap F q L S hs) h
  rw [hh,profile_cost _ H rfl (zero_profile F q L S)]
  unfold twiceCost
  apply sum_congr rfl
  intro j hj
  rw [selected_hist F q L S hL (j+1) (by omega)]

def chosenL (F:J→Finset (Fin s)):ℤ := ∑ e:Fin s,|dot s (initial F) (vVector s e)|

omit [DecidableEq J] in
theorem chosenL_le (e:Fin s):dot s (initial F) (vVector s e)≤chosenL F:=
  (le_abs_self _).trans (single_le_sum (fun e _=>abs_nonneg (dot s (initial F) (vVector s e))) (mem_univ e))

def budget : ℤ:=arrayCost s (tuned s q (initial F) L)-4*(s:ℤ)*q^2+2*(s:ℤ)

theorem literal_x3c_forest_iff (hs:s=3*q) (hp:3≤s)
    (hF:∀ i:J,(F i).card=3) (hL:∀ e:Fin s,dot s (initial F) (vVector s e)≤L):
    (∃ σ:RV F q L≃Fin (Fintype.card (RV F q L)),twiceMSVC (rLeft F q L) (rRight F q L) σ≤budget F q L) ↔
    ∃ S:Finset J,S.card=q ∧ ∀ e:Fin s,multiplicity F S e=1:=by
  constructor
  · rintro ⟨σ,hσ⟩
    have hh:=forest_budget_iff (Tcount F q L) (Acount F q L) (Bcount F q L) (budget F q L)
      (B_mono F q L) (B_gap F q L)
    obtain ⟨T,hT,hcost⟩:=hh.mp ⟨σ,hσ⟩
    obtain ⟨S,hS⟩:=extract_selection F q L T hT
    subst T
    have hc:twiceCost (Fintype.card (RE F q L)) (loads (rLeft F q L) (rRight F q L) (rAssign F q L S))≤budget F q L:=hcost
    rw [selected_array_cost F q L S hp hL] at hc
    exact ⟨S,(exact_cover_budget (initial F) q L F S hs hp (fun i _=>hF i)).mp hc⟩
  · rintro ⟨S,hS⟩
    have hc:arrayCost s (switchHist (tuned s q (initial F) L) F S)≤budget F q L:=
      (exact_cover_budget (initial F) q L F S hs hp (fun i _=>hF i)).mpr hS
    rw [←selected_array_cost F q L S hp hL] at hc
    exact (msvc_histogram_equiv (rLeft F q L) (rRight F q L) (budget F q L)).mpr ⟨rAssign F q L S,hc⟩

def rootVertex (i:Index F q L):RV F q L:=⟨i,center⟩

omit [DecidableEq J] in
theorem root_injective:Function.Injective (rootVertex F q L):=by
  intro i k h
  exact congrArg Sigma.fst h

def hubDegree : ℕ := Fintype.card (RE F q L)+2

theorem hub_degree_bound (v:RV F q L):
    incident (rLeft F q L) (rRight F q L) v+2≤hubDegree F q L:=by
  classical
  unfold incident hubDegree
  exact Nat.add_le_add_right (card_le_univ _) 2

abbrev TV := HubV (RV F q L) (hubDegree F q L)
abbrev TE := HubE (RE F q L) (Index F q L) (hubDegree F q L)

def tLeft : TE F q L→TV F q L:=hubLeft (hubDegree F q L) (rLeft F q L)
def tRight : TE F q L→TV F q L:=hubRight (hubDegree F q L) (rRight F q L) (rootVertex F q L)

def treeBudget : ℤ:=budget F q L+2*((hubDegree F q L+Fintype.card (Index F q L):ℕ):ℤ)+2*(Fintype.card (RE F q L):ℤ)

/-- Complete finite endpoint-indexed X3C to connected hub-of-stars decision
    equivalence, with all vertices/edges and tuning stars represented. -/
theorem literal_x3c_tree_budget_iff (hs:s=3*q) (hp:3≤s)
    (hF:∀ i:J,(F i).card=3) (hL:∀ e:Fin s,dot s (initial F) (vVector s e)≤L):
    (∃ σ:TV F q L≃Fin (Fintype.card (TV F q L)),twiceMSVC (tLeft F q L) (tRight F q L) σ≤treeBudget F q L) ↔
    ∃ S:Finset J,S.card=q ∧ ∀ e:Fin s,multiplicity F S e=1:=by
  have hh:=hub_budget_iff (hubDegree F q L) (rLeft F q L) (rRight F q L)
    (rootVertex F q L) (root_injective F q L) (hub_degree_bound F q L) (budget F q L)
  exact hh.trans (literal_x3c_forest_iff F q L hs hp hF hL)

theorem x3c_reduction (hs:s=3*q) (hp:3≤s) (hF:∀ i:J,(F i).card=3):
    let L:=chosenL F
    (∃ σ:TV F q L≃Fin (Fintype.card (TV F q L)),twiceMSVC (tLeft F q L) (tRight F q L) σ≤treeBudget F q L) ↔
    ∃ S:Finset J,S.card=q ∧ ∀ e:Fin s,multiplicity F S e=1:=
  literal_x3c_tree_budget_iff F q (chosenL F) hs hp hF (chosenL_le F)

end Actual
end MSVCX3C

#print axioms MSVCForest.local_load
#print axioms MSVCForest.normalized_load
#print axioms MSVCForest.forest_pendant
#print axioms MSVCForest.forest_normalize
#print axioms MSVCForest.component_hist
#print axioms MSVCForest.background_update
#print axioms MSVCForest.component_cost
#print axioms MSVCForest.global_edge_count
#print axioms MSVCForest.local_cap_center
#print axioms MSVCForest.local_cap_child
#print axioms MSVCForest.component_extreme
#print axioms MSVCForest.forest_extremes
#print axioms MSVCForest.forest_budget_iff
#print axioms MSVCX3C.sortedBase_formula
#print axioms MSVCX3C.sortedBase_monotone
#print axioms MSVCX3C.sortedBase_gap
#print axioms MSVCX3C.sortedBase_bounds
#print axioms MSVCX3C.gadget0_hist
#print axioms MSVCX3C.gadget1_hist
#print axioms MSVCX3C.star_hist
#print axioms MSVCX3C.B_mono
#print axioms MSVCX3C.B_gap
#print axioms MSVCX3C.initial_zero
#print axioms MSVCX3C.chosen_Hist
#print axioms MSVCX3C.selection_extreme
#print axioms MSVCX3C.extract_selection
#print axioms MSVCX3C.selected_hist
#print axioms MSVCX3C.selected_load_cap
#print axioms MSVCX3C.zero_profile
#print axioms MSVCX3C.profile_cost
#print axioms MSVCX3C.selected_array_cost
#print axioms MSVCX3C.chosenL_le
#print axioms MSVCX3C.literal_x3c_forest_iff
#print axioms MSVCX3C.root_injective
#print axioms MSVCX3C.hub_degree_bound
#print axioms MSVCX3C.literal_x3c_tree_budget_iff
#print axioms MSVCX3C.x3c_reduction
