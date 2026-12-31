import Mathlib.Tactic
import Mathlib.Data.Finset.Card
open scoped BigOperators
namespace OddCliqueTree
variable {V:Type*} [DecidableEq V]
def incidence (v:V) (e:V×V) : ℕ := (if e.1=v then 1 else 0)+(if e.2=v then 1 else 0)
def degree (E:List (V×V)) (v:V) : ℕ := (E.map (incidence v)).sum
@[simp] theorem degree_nil (v:V) : degree [] v=0 := rfl
@[simp] theorem degree_cons (v:V) (e:V×V) (E:List (V×V)) :
    degree (e::E) v=incidence v e+degree E v := rfl
inductive TreeOn : Finset V→List (V×V)→Prop
  | single (v:V) : TreeOn {v} []
  | leaf {S:Finset V} {E:List (V×V)} (old:TreeOn S E) (v w:V) (hv:v∉S) (hw:w∈S) :
      TreeOn (insert v S) ((v,w)::E)
theorem tree_nonempty {S:Finset V} {E:List (V×V)} (h:TreeOn S E) : S.Nonempty := by
  induction h <;> simp
theorem edge_supported {S:Finset V} {E:List (V×V)} (h:TreeOn S E) :
    ∀ e∈E,e.1∈S ∧ e.2∈S ∧ e.1≠e.2 := by
  induction h with
  | single v => simp
  | @leaf S E h v w hv hw ih =>
    intro e he
    rcases List.mem_cons.1 he with rfl|he
    · exact ⟨Finset.mem_insert_self _ _,Finset.mem_insert_of_mem hw,fun h=>hv (by simpa [show v=w from h] using hw)⟩
    · obtain ⟨h1,h2,h3⟩:=ih e he
      exact ⟨Finset.mem_insert_of_mem h1,Finset.mem_insert_of_mem h2,h3⟩
theorem degree_outside {S:Finset V} {E:List (V×V)} (h:TreeOn S E) (v:V) (hv:v∉S) : degree E v=0 := by
  induction h with
  | single => rfl
  | @leaf S E h x y hx hy ih =>
    have hvs:v∉S := fun hh=>hv (Finset.mem_insert_of_mem hh)
    have hvx:x≠v := fun hh=>hv (hh ▸ Finset.mem_insert_self x S)
    have hvy:y≠v := fun hh=>hvs (hh ▸ hy)
    simp [incidence,hvx,hvy,ih hvs]
theorem tree_edge_count {S:Finset V} {E:List (V×V)} (h:TreeOn S E) : E.length+1=S.card := by
  induction h with
  | single => simp
  | @leaf S E h v w hv hw ih => simp [Finset.card_insert_of_notMem hv,←ih]
theorem tree_no_duplicate {S:Finset V} {E:List (V×V)} (h:TreeOn S E) :
    E.Nodup ∧ ∀ e∈E,e.swap∉E := by
  induction h with
  | single => simp
  | @leaf S E h v w hv hw ih =>
    have h1:(v,w)∉E := fun hh=>hv (edge_supported h _ hh).1
    have h2:(w,v)∉E := fun hh=>hv (edge_supported h _ hh).2.1
    have hne:v≠w := fun he=>hv (he.symm ▸ hw)
    refine ⟨List.nodup_cons.2 ⟨h1,ih.1⟩,?_⟩
    intro e he hf
    rcases List.mem_cons.1 he with rfl|he
    · rcases List.mem_cons.1 hf with hh|hh
      · exact hne (congrArg Prod.snd hh)
      · exact h2 hh
    · rcases List.mem_cons.1 hf with hh|hh
      · have hh' : e=(w,v) := by cases e;simpa using congrArg Prod.swap hh
        exact h2 (hh' ▸ he)
      · exact ih.2 e he hh
inductive Walk (E:List (V×V)) : V→V→Prop
  | nil (v:V) : Walk E v v
  | cons {u v w:V} (he:(u,v)∈E∨(v,u)∈E) (tail:Walk E v w) : Walk E u w
omit [DecidableEq V] in
theorem walk_mono {E F:List (V×V)} {u v:V} (h:Walk E u v) (hEF:∀ e∈E,e∈F) : Walk F u v := by
  induction h with
  | nil => exact Walk.nil _
  | cons he _ ih => exact Walk.cons (he.imp (hEF _) (hEF _)) ih
omit [DecidableEq V] in
theorem walk_trans {E:List (V×V)} {u v w:V} (h:Walk E u v) (h':Walk E v w) : Walk E u w := by
  induction h with
  | nil => exact h'
  | cons he _ ih => exact Walk.cons he (ih h')
theorem tree_connected {S:Finset V} {E:List (V×V)} (h:TreeOn S E) :
    ∀ u∈S,∀ v∈S,Walk E u v := by
  induction h with
  | single x =>
    intro u hu v hv
    have h1:u=x:=Finset.mem_singleton.1 hu
    have h2:v=x:=Finset.mem_singleton.1 hv
    rw [h1,h2];exact Walk.nil _
  | @leaf S E h x y hx hy ih =>
    intro u hu v hv
    by_cases hux:u=x
    · subst u
      by_cases hvx:v=x
      · subst v;exact Walk.nil _
      · exact Walk.cons (Or.inl (List.mem_cons_self ..)) (walk_mono (ih y hy v ((Finset.mem_insert.1 hv).resolve_left hvx)) (fun _=>List.mem_cons_of_mem _))
    · have hu':u∈S:=(Finset.mem_insert.1 hu).resolve_left hux
      by_cases hvx:v=x
      · subst v
        exact walk_trans (walk_mono (ih u hu' y hy) (fun _=>List.mem_cons_of_mem _)) (Walk.cons (Or.inr (List.mem_cons_self ..)) (Walk.nil _))
      · exact walk_mono (ih u hu' v ((Finset.mem_insert.1 hv).resolve_left hvx)) (fun _=>List.mem_cons_of_mem _)
theorem tree_positive_degree {S:Finset V} {E:List (V×V)} (h:TreeOn S E) (hs:2≤S.card) (v:V) (hv:v∈S) : 0<degree E v := by
  obtain ⟨w,hw,hwv⟩:=Finset.exists_mem_ne (by omega : 1<S.card) v
  have hwalk:=tree_connected h v hv w hw
  cases hwalk with
  | nil => exact (hwv rfl).elim
  | cons he _ =>
    have hmem : ∃ e∈E,0 < incidence v e := by
      rcases he with he|he
      · exact ⟨_,he,by simp [incidence]⟩
      · exact ⟨_,he,by simp [incidence]⟩
    obtain ⟨e,he,hi⟩:=hmem
    unfold degree
    exact lt_of_lt_of_le hi (List.single_le_sum (fun _ _=>Nat.zero_le _) _ (List.mem_map.2 ⟨e,he,rfl⟩))
theorem degree_sum {S:Finset V} {E:List (V×V)} (h:TreeOn S E) :
    ∑ v∈S,degree E v=2*E.length := by
  induction h with
  | single => simp
  | @leaf S E h x y hx hy ih =>
    have hxy:x≠y := fun hh=>hx (hh.symm ▸ hy)
    change ∑ v∈insert x S,(incidence v (x,y)+degree E v)=2*(E.length+1)
    rw [Finset.sum_add_distrib,Finset.sum_insert hx,Finset.sum_insert hx,degree_outside h x hx,zero_add,ih]
    unfold incidence
    rw [Finset.sum_add_distrib,Finset.sum_ite_eq,Finset.sum_ite_eq]
    simp [hy,hx,hxy.symm]
    omega
omit [DecidableEq V] in
theorem degree_one_exists (S:Finset V) (d:V→ℕ) (hs:2≤S.card)
    (hpos:∀ x∈S,0<d x) (hdeg:∑ x∈S,d x=2*S.card-2) :
    ∃ x∈S,d x=1 := by
  by_contra hn
  push Not at hn
  have hh : ∑ x∈S,2≤∑ x∈S,d x := Finset.sum_le_sum (fun x hx=>by have hp:=hpos x hx;have hne:=hn x hx;omega)
  simp at hh
  omega
omit [DecidableEq V] in
theorem degree_large_exists (S:Finset V) (d:V→ℕ) (hs:3≤S.card)
    (hdeg:∑ x∈S,d x=2*S.card-2) :
    ∃ x∈S,2≤d x := by
  by_contra hn
  push Not at hn
  have hh : ∑ x∈S,d x≤∑ x∈S,1 := Finset.sum_le_sum (fun x hx=>by have hlt:=hn x hx;omega)
  simp at hh
  omega
theorem prescribed_degree_tree (S:Finset V) (d:V→ℕ) (hs:2≤S.card)
    (hpos:∀ x∈S,0<d x) (hdeg:∑ x∈S,d x=2*S.card-2) :
    ∃ E:List (V×V),TreeOn S E ∧ ∀ x∈S,degree E x=d x := by
  generalize hN:S.card=n
  induction n using Nat.strong_induction_on generalizing S d with
  | h n ih =>
    by_cases hn:n=2
    · obtain ⟨x,y,hxy,rfl⟩:=Finset.card_eq_two.1 (hN.trans hn)
      have hx: x∈({x,y}:Finset V):=Finset.mem_insert_self _ _
      have hy: y∈({x,y}:Finset V):=by simp
      have hdx:=hpos x hx
      have hdy:=hpos y hy
      have hsum:d x+d y=2 := by simpa [Finset.sum_insert (show x∉({y}:Finset V) by simpa using hxy),hN,hn] using hdeg
      refine ⟨[(x,y)],TreeOn.leaf (TreeOn.single y) x y (by simpa using hxy) (by simp),?_⟩
      intro z hz
      rcases Finset.mem_insert.1 hz with rfl|hz
      · simp [incidence,hxy.symm];omega
      · have he:z=y:=Finset.mem_singleton.1 hz
        subst z
        simp [incidence,hxy];omega
    · have h3:3≤S.card:=by omega
      obtain ⟨x,hx,hxd⟩:=degree_one_exists S d hs hpos hdeg
      obtain ⟨y,hy,hyd⟩:=degree_large_exists S d h3 hdeg
      have hxy:x≠y:=by intro he;rw [he] at hxd;omega
      let T:=S.erase x
      have hT:T.card=S.card-1:=Finset.card_erase_of_mem hx
      have hyT:y∈T:=Finset.mem_erase.2 ⟨hxy.symm,hy⟩
      have hxT:x∉T:=Finset.notMem_erase _ _
      let d' (z:V):=if z=y then d z-1 else d z
      have hpos':∀ z∈T,0<d' z:=by
        intro z hz
        dsimp [d']
        split_ifs with he
        · subst z;omega
        · exact hpos z (Finset.mem_erase.1 hz).2
      have hd':∀ z∈T,d z=d' z+(if z=y then 1 else 0):=by
        intro z hz
        dsimp [d']
        split_ifs with he
        · subst z;omega
        · omega
      have hsum:=Finset.sum_erase_add S d hx
      change (∑ z∈T,d z)+d x=∑ z∈S,d z at hsum
      have hsum':∑ z∈T,d z=(∑ z∈T,d' z)+1 := by
        calc _=∑ z∈T,(d' z+(if z=y then 1 else 0)) := Finset.sum_congr rfl hd'
          _=_ := by rw [Finset.sum_add_distrib,Finset.sum_ite_eq'];simp [hyT]
      have hdeg':∑ z∈T,d' z=2*T.card-2 := by omega
      obtain ⟨E,hE,hdE⟩:=ih T.card (by omega) T d' (by omega) hpos' hdeg' rfl
      have heq:insert x T=S:=Finset.insert_erase hx
      refine ⟨(x,y)::E,heq ▸ TreeOn.leaf hE x y hxT hyT,?_⟩
      intro z hz
      by_cases hzX:z=x
      · subst z
        rw [degree_cons,degree_outside hE x hxT]
        simp [incidence,hxy.symm,hxd]
      · have hzT:z∈T:=Finset.mem_erase.2 ⟨hzX,hz⟩
        rw [degree_cons,hdE z hzT]
        have hxz:x≠z:=Ne.symm hzX
        by_cases hzy:z=y
        · subst z
          simp [incidence,hxy,d']
          omega
        · simp [incidence,hxz,Ne.symm hzy,d',hzy]

theorem degree_append (E F:List (V×V)) (v:V) : degree (E++F) v=degree E v+degree F v := by
  induction E with
  | nil => simp
  | cons e E ih => simp [ih,Nat.add_assoc]
theorem edge_of_positive_degree (E:List (V×V)) (v:V) (h:0<degree E v) :
    ∃ e∈E,e.1=v∨e.2=v := by
  induction E with
  | nil => simp at h
  | cons e E ih =>
    by_cases he:e.1=v∨e.2=v
    · exact ⟨e,List.mem_cons_self ..,he⟩
    · have h1:e.1≠v:=fun hh=>he (Or.inl hh)
      have h2:e.2≠v:=fun hh=>he (Or.inr hh)
      have hE:0<degree E v:=by simpa [incidence,h1,h2] using h
      obtain ⟨e,he,hi⟩:=ih hE
      exact ⟨e,List.mem_cons_of_mem _ he,hi⟩
section Blocks
variable [Fintype V]
def flags (left right:V→Bool) (b:V):ℕ := (left b).toNat+(right b).toNat
def minDegree (left right:V→Bool) (b:V):ℕ := if flags left right b=1 then 1 else 2
def oddBlocks (left right:V→Bool) : Finset V := Finset.univ.filter (fun b=>flags left right b=1)
omit [DecidableEq V] [Fintype V] in
theorem min_positive (left right:V→Bool) (b:V) : 0<minDegree left right b := by unfold minDegree;split_ifs <;> decide
omit [DecidableEq V] [Fintype V] in
theorem min_parity (left right:V→Bool) (b:V) : minDegree left right b%2=flags left right b%2 := by
  unfold minDegree flags
  cases left b <;> cases right b <;> decide
omit [DecidableEq V] in
theorem min_sum (left right:V→Bool) :
    (∑ b:V,minDegree left right b)+(oddBlocks left right).card=2*Fintype.card V := by
  have he:∀ b:V,minDegree left right b+(if flags left right b=1 then 1 else 0)=2 := by
    intro b;unfold minDegree;split_ifs <;> decide
  have hc : (oddBlocks left right).card = ∑ b:V,(if flags left right b=1 then 1 else 0) := by
    unfold oddBlocks
    rw [←Finset.sum_filter]
    simp
  calc _=(∑ b:V,minDegree left right b)+(∑ b:V,(if flags left right b=1 then 1 else 0)) := by rw [hc]
    _=∑ b:V,(minDegree left right b+(if flags left right b=1 then 1 else 0)) := by rw [Finset.sum_add_distrib]
    _=2*Fintype.card V := by simp [he,Nat.mul_comm]
theorem parity_degree_tree (left right:V→Bool) (hcard:2≤Fintype.card V)
    (ht:2≤(oddBlocks left right).card) (he:(oddBlocks left right).card%2=0) :
    ∃ E:List (V×V),TreeOn Finset.univ E ∧ ∀ b,degree E b%2=flags left right b%2 := by
  have hNE:Nonempty V:=Fintype.card_pos_iff.1 (by omega)
  let b0:V:=Classical.choice hNE
  let d(b:V):=minDegree left right b+(if b=b0 then (oddBlocks left right).card-2 else 0)
  have hsum : ∑ b:V,d b=2*Fintype.card V-2 := by
    have hm:=min_sum left right
    simp only [d,Finset.sum_add_distrib,Finset.sum_ite_eq',Finset.mem_univ,if_true]
    omega
  obtain ⟨E,hE,hd⟩:=prescribed_degree_tree Finset.univ d (by simpa using hcard)
    (fun b _=>lt_of_lt_of_le (min_positive left right b) (Nat.le_add_right ..)) (by simpa using hsum)
  refine ⟨E,hE,fun b=>?_⟩
  rw [hd b (Finset.mem_univ _)]
  unfold d
  have hm:=min_parity left right b
  split_ifs <;> omega
end Blocks
end OddCliqueTree

#print axioms OddCliqueTree.degree_nil
#print axioms OddCliqueTree.degree_cons
#print axioms OddCliqueTree.tree_nonempty
#print axioms OddCliqueTree.edge_supported
#print axioms OddCliqueTree.degree_outside
#print axioms OddCliqueTree.tree_edge_count
#print axioms OddCliqueTree.tree_no_duplicate
#print axioms OddCliqueTree.walk_mono
#print axioms OddCliqueTree.walk_trans
#print axioms OddCliqueTree.tree_connected
#print axioms OddCliqueTree.tree_positive_degree
#print axioms OddCliqueTree.degree_sum
#print axioms OddCliqueTree.degree_one_exists
#print axioms OddCliqueTree.degree_large_exists
#print axioms OddCliqueTree.prescribed_degree_tree
#print axioms OddCliqueTree.degree_append
#print axioms OddCliqueTree.edge_of_positive_degree
#print axioms OddCliqueTree.min_positive
#print axioms OddCliqueTree.min_parity
#print axioms OddCliqueTree.min_sum
#print axioms OddCliqueTree.parity_degree_tree
