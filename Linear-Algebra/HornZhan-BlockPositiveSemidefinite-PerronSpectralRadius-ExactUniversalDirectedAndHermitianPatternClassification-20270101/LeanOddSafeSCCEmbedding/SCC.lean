import Mathlib.Logic.Relation
import Mathlib.Data.List.Chain
import Mathlib.Tactic
namespace HornSCC
variable {V : Type*} (R : V → V → Prop)
inductive SPath : V → V → List V → Prop
  | nil (a : V) : SPath a a [a]
  | cons {a b c : V} {l : List V} (hab : R a b) (p : SPath b c l) (ha : a ∉ l) : SPath a c (a::l)
theorem path_start {a b : V} {l : List V} (p : SPath R a b l) : a∈l := by
  cases p <;> simp
theorem path_end {a b : V} {l : List V} (p : SPath R a b l) : b∈l := by
  induction p <;> simp_all
theorem path_nodup {a b : V} {l : List V} (p : SPath R a b l) : l.Nodup := by
  induction p <;> simp_all
theorem path_chain {a b : V} {l : List V} (p : SPath R a b l) : l.IsChain R := by
  induction p with
  | nil a => simp
  | @cons a b c l hab p ha ih =>
    cases p
    · exact List.IsChain.cons_cons hab ih
    · exact List.IsChain.cons_cons hab ih
theorem path_suffix {a b : V} {l : List V} (p : SPath R a b l) {x : V} (hx : x∈l) :
  ∃ m, SPath R x b m := by
  induction p with
  | nil a =>
    have he : x=a := by simpa using hx
    subst x
    exact ⟨[a],SPath.nil a⟩
  | @cons a b c l hab p ha ih =>
    rcases List.mem_cons.mp hx with he|hx
    · subst x
      exact ⟨a::l,SPath.cons hab p ha⟩
    · exact ih hx
theorem exists_simple_path {a b : V} (h : Relation.ReflTransGen R a b) : ∃ l, SPath R a b l := by
  classical
  induction h using Relation.ReflTransGen.head_induction_on with
  | refl => exact ⟨[b],SPath.nil _⟩
  | @head a c hac h ih =>
    obtain ⟨l,p⟩ := ih
    by_cases ha : a∈l
    · exact path_suffix R p ha
    · exact ⟨a::l,SPath.cons hac p ha⟩
theorem path_reach {a b : V} {l : List V} (p : SPath R a b l) : Relation.ReflTransGen R a b := by
  induction p with
  | nil a => exact .refl
  | cons hab p ha ih => exact ih.head hab
theorem path_short {a b : V} {l : List V} (p : SPath R a b l) (h : l.length≤2) : a=b ∨ R a b := by
  cases p with
  | nil a => exact Or.inl rfl
  | cons hab p ha =>
    cases p with
    | nil b => exact Or.inr hab
    | cons hbc p hb =>
      have H := path_start R p
      have hl := List.length_pos_of_mem H
      simp only [List.length_cons] at h
      exfalso
      omega
def Mutual (a b : V) : Prop := Relation.ReflTransGen R a b ∧ Relation.ReflTransGen R b a
def NoLongCycle : Prop := ∀ a b l, SPath R a b l → 3≤l.length → ¬R b a
def NoStar : Prop := ∀ a b c, a≠b → b≠c → a≠c → R a b → R b a → R b c → R c b → False
def NoLoopedPair : Prop := ∀ a b, a≠b → R a b → R b a → ¬R a a ∧ ¬R b b
theorem reverse_inside (H : NoLongCycle R) (a b : V) (hab : a≠b) (h : R a b)
  (hr : Relation.ReflTransGen R b a) : R b a := by
  obtain ⟨l,p⟩ := exists_simple_path R hr
  have hl : l.length≤2 := by
    by_contra! he
    exact H b a l p (by omega) h
  exact (path_short R p hl).resolve_left hab.symm
theorem simple_mutual_path_short (H : NoLongCycle R) (HS : NoStar R)
  {a b : V} {l : List V} (p : SPath R a b l) (hback : Relation.ReflTransGen R b a) :
  l.length≤2 := by
  cases p with
  | nil a => simp
  | @cons a u b l hau p ha =>
    cases p with
    | nil u => simp
    | @cons u v b l huv q hu =>
      have hav : a≠v := fun he => ha (by simp [he,path_start R q])
      have hau' : a≠u := fun he => ha (by simp [he])
      have huv' : u≠v := fun he => hu (he ▸ path_start R q)
      have hvb := path_reach R q
      have hva := hvb.trans hback
      have hua := hva.head huv
      have hvu := hva.tail hau
      have h1 := reverse_inside R H a u hau' hau hua
      have h2 := reverse_inside R H u v huv' huv hvu
      exact (HS a u v hau' huv' hav hau h1 huv h2).elim
theorem mutual_edge (H : NoLongCycle R) (HS : NoStar R) {a b : V}
  (hab : Mutual R a b) (hne : a≠b) : R a b ∧ R b a := by
  obtain ⟨p,hp⟩ := exists_simple_path R hab.1
  obtain ⟨q,hq⟩ := exists_simple_path R hab.2
  exact ⟨(path_short R hp (simple_mutual_path_short R H HS hp hab.2)).resolve_left hne,
    (path_short R hq (simple_mutual_path_short R H HS hq hab.1)).resolve_left hne.symm⟩
theorem component_classification (H : NoLongCycle R) (HS : NoStar R) (HL : NoLoopedPair R) (a : V) :
  (∀ b, Mutual R a b → b=a) ∨
  (∃ b, b≠a ∧ Mutual R a b ∧ R a b ∧ R b a ∧ ¬R a a ∧ ¬R b b ∧
    ∀ c, Mutual R a c → c=a ∨ c=b) := by
  classical
  by_cases he : ∀ b, Mutual R a b → b=a
  · exact Or.inl he
  · push Not at he
    obtain ⟨b,hm,hb⟩ := he
    obtain ⟨hab,hba⟩ := mutual_edge R H HS hm hb.symm
    obtain ⟨hla,hlb⟩ := HL a b hb.symm hab hba
    refine Or.inr ⟨b,hb,hm,hab,hba,hla,hlb,?_⟩
    intro c hc
    by_cases ha : c=a
    · exact Or.inl ha
    · by_cases hcb : c=b
      · exact Or.inr hcb
      · obtain ⟨hac,hca⟩ := mutual_edge R H HS hc (Ne.symm ha)
        exact (HS b a c hb (Ne.symm ha) (Ne.symm hcb) hba hab hac hca).elim
theorem path_reach_mem {a b : V} {l : List V} (p : SPath R a b l) :
  ∀ x ∈ l, Relation.ReflTransGen R a x := by
  induction p with
  | nil a =>
    intro x hx
    have he : x=a := by simpa using hx
    subst x
    exact .refl
  | cons hab p ha ih =>
    intro x hx
    rcases List.mem_cons.mp hx with he|hm
    · subst x
      exact .refl
    · exact (ih x hm).head hab
def SafeComponents : Prop := ∀ a,
  (∀ b, Mutual R a b → b=a) ∨
  (∃ b, b≠a ∧ Mutual R a b ∧ R a b ∧ R b a ∧ ¬R a a ∧ ¬R b b ∧
    ∀ c, Mutual R a c → c=a ∨ c=b)
theorem safe_no_long (HS : SafeComponents R) : NoLongCycle R := by
  classical
  intro a b l p hl hclose
  have hm : ∀ x ∈ l, Mutual R a x := by
    intro x hx
    obtain ⟨m,hp⟩ := path_suffix R p hx
    exact ⟨path_reach_mem R p x hx,(path_reach R hp).tail hclose⟩
  have Hnd := path_nodup R p
  rcases HS a with ha|⟨d,hd,hm',hab,hba,hla,hlb,hall⟩
  · have Hsub : l.toFinset ⊆ ({a}:Finset V) := by
      intro x hx
      exact Finset.mem_singleton.mpr (ha x (hm x (List.mem_toFinset.mp hx)))
    have H := Finset.card_le_card Hsub
    rw [List.toFinset_card_of_nodup Hnd,Finset.card_singleton] at H
    omega
  · have Hsub : l.toFinset ⊆ ({a,d}:Finset V) := by
      intro x hx
      exact Finset.mem_insert.mpr ((hall x (hm x (List.mem_toFinset.mp hx))).imp_right Finset.mem_singleton.mpr)
    have H := Finset.card_le_card Hsub
    rw [List.toFinset_card_of_nodup Hnd] at H
    simp [Ne.symm hd] at H
    omega
theorem safe_no_star (HS : SafeComponents R) : NoStar R := by
  intro a b c hab hbc hac h1 h2 h3 h4
  have ha : Mutual R b a := ⟨.single h2,.single h1⟩
  have hc : Mutual R b c := ⟨.single h3,.single h4⟩
  rcases HS b with H|⟨d,hd,hm,hbd,hdb,hl1,hl2,hall⟩
  · exact hab (H a ha)
  · have hda := (hall a ha).resolve_left hab
    have hdc := (hall c hc).resolve_left hbc.symm
    exact hac (hda.trans hdc.symm)
theorem safe_no_looped_pair (HS : SafeComponents R) : NoLoopedPair R := by
  intro a b hab h1 h2
  have hm : Mutual R a b := ⟨.single h1,.single h2⟩
  rcases HS a with H|⟨d,hd,hm',ha,hd',hla,hld,hall⟩
  · exact (hab.symm (H b hm)).elim
  · have he := (hall b hm).resolve_left hab.symm
    rw [he]
    exact ⟨hla,hld⟩
theorem exact_scc_obstruction_iff :
  SafeComponents R ↔ NoLongCycle R ∧ NoStar R ∧ NoLoopedPair R :=
  ⟨fun h => ⟨safe_no_long R h,safe_no_star R h,safe_no_looped_pair R h⟩,
    fun h a => component_classification R h.1 h.2.1 h.2.2 a⟩
section Finite
variable [Fintype V] [Nonempty V]
noncomputable def reachSet (a : V) : Finset V := by
  classical
  exact Finset.univ.filter fun b => Relation.ReflTransGen R a b
omit [Nonempty V] in
theorem mem_reachSet (a b : V) : b∈reachSet R a ↔ Relation.ReflTransGen R a b := by
  classical
  simp [reachSet]
theorem sink_scc_exists : ∃ a, ∀ b, Relation.ReflTransGen R a b → Mutual R a b := by
  classical
  obtain ⟨a,ha,H⟩ := Finset.exists_min_image (Finset.univ : Finset V) (fun a => (reachSet R a).card) Finset.univ_nonempty
  refine ⟨a,fun b hab => ⟨hab,?_⟩⟩
  have hin : reachSet R b ⊆ reachSet R a := fun c hc =>
    (mem_reachSet R a c).mpr (hab.trans ((mem_reachSet R b c).mp hc))
  have he : reachSet R b = reachSet R a := Finset.eq_of_subset_of_card_le hin (H b (Finset.mem_univ b))
  have hm : a∈reachSet R a := (mem_reachSet R a a).mpr .refl
  rw [← he] at hm
  exact (mem_reachSet R b a).mp hm
end Finite
def restrictRel (p : V→Prop) : Subtype p → Subtype p → Prop := fun a b => R a.1 b.1
theorem mutual_restrict_lift (p : V→Prop) (a b : Subtype p) (h : Mutual (restrictRel R p) a b) :
  Mutual R a.1 b.1 := by
  exact ⟨h.1.lift Subtype.val (fun x y h => h),h.2.lift Subtype.val (fun x y h => h)⟩
theorem safe_restrict (p : V→Prop) (H : SafeComponents R) : SafeComponents (restrictRel R p) := by
  classical
  intro a
  by_cases ha : ∀ b, Mutual (restrictRel R p) a b → b=a
  · exact Or.inl ha
  · push Not at ha
    obtain ⟨b,hm,hb⟩ := ha
    have hM := mutual_restrict_lift R p a b hm
    rcases H a.1 with H0|⟨d,hd,hdm,h1,h2,h3,h4,hall⟩
    · exact (hb (Subtype.ext (H0 b.1 hM))).elim
    · have hbd : b.1=d := (hall b.1 hM).resolve_left (fun h => hb (Subtype.ext h))
      refine Or.inr ⟨b,hb,hm,?_,?_,?_,?_,?_⟩
      · change R a.1 b.1
        rw [hbd]
        exact h1
      · change R b.1 a.1
        rw [hbd]
        exact h2
      · exact h3
      · change ¬R b.1 b.1
        rw [hbd]
        exact h4
      · intro c hc
        rcases hall c.1 (mutual_restrict_lift R p a c hc) with h|h
        · exact Or.inl (Subtype.ext h)
        · exact Or.inr (Subtype.ext (h.trans hbd.symm))
end HornSCC


#print axioms HornSCC.SPath
#print axioms HornSCC.path_start
#print axioms HornSCC.path_end
#print axioms HornSCC.path_nodup
#print axioms HornSCC.path_chain
#print axioms HornSCC.path_suffix
#print axioms HornSCC.exists_simple_path
#print axioms HornSCC.path_reach
#print axioms HornSCC.path_short
#print axioms HornSCC.Mutual
#print axioms HornSCC.NoLongCycle
#print axioms HornSCC.NoStar
#print axioms HornSCC.NoLoopedPair
#print axioms HornSCC.reverse_inside
#print axioms HornSCC.simple_mutual_path_short
#print axioms HornSCC.mutual_edge
#print axioms HornSCC.component_classification
#print axioms HornSCC.path_reach_mem
#print axioms HornSCC.SafeComponents
#print axioms HornSCC.safe_no_long
#print axioms HornSCC.safe_no_star
#print axioms HornSCC.safe_no_looped_pair
#print axioms HornSCC.exact_scc_obstruction_iff
#print axioms HornSCC.reachSet
#print axioms HornSCC.mem_reachSet
#print axioms HornSCC.sink_scc_exists
#print axioms HornSCC.restrictRel
#print axioms HornSCC.mutual_restrict_lift
#print axioms HornSCC.safe_restrict
