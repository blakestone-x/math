import Mathlib.Combinatorics.SimpleGraph.Basic
import Mathlib.Data.Finset.Card
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Logic.Equiv.Fintype
import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic

open scoped BigOperators

namespace GreedyClawFree

variable {n : Nat}

/-- The actual chronological greedy independent set, reading vertex index
k at step k+1. Inputs after n are ignored. -/
noncomputable def greedy (G : SimpleGraph (Fin n)) : Nat → Finset (Fin n)
  | 0 => ∅
  | k+1 => by
    classical
    exact if h:k<n then
      if ∃ u ∈ greedy G k, G.Adj ⟨k,h⟩ u then greedy G k
      else insert ⟨k,h⟩ (greedy G k)
    else greedy G k

def Independent (G : SimpleGraph (Fin n)) (S : Finset (Fin n)) : Prop :=
  ∀ u∈S, ∀ v∈S, ¬ G.Adj u v

theorem greedy_subset_succ (G : SimpleGraph (Fin n)) (k : Nat) :
    greedy G k ⊆ greedy G (k+1) := by
  classical
  rw [greedy]
  split
  · split
    · exact Finset.Subset.rfl
    · exact Finset.subset_insert _ _
  · exact Finset.Subset.rfl

theorem greedy_before (G : SimpleGraph (Fin n)) (k : Nat) :
    ∀ v∈greedy G k, v.val<k := by
  classical
  induction k with
  | zero => simp [greedy]
  | succ k ih =>
    intro v hv
    rw [greedy] at hv
    split at hv
    · split at hv
      · exact (ih v hv).trans (by omega)
      · rcases Finset.mem_insert.mp hv with rfl | h
        · simp
        · exact (ih v h).trans (by omega)
    · exact (ih v hv).trans (by omega)

theorem greedy_independent (G : SimpleGraph (Fin n)) (k : Nat) :
    Independent G (greedy G k) := by
  classical
  induction k with
  | zero => simp [Independent,greedy]
  | succ k ih =>
    unfold Independent at *
    rw [greedy]
    split
    · rename_i hk
      split
      · exact ih
      · rename_i hb
        intro u hu v hv
        rcases Finset.mem_insert.mp hu with rfl | hu'
        · rcases Finset.mem_insert.mp hv with rfl | hv'
          · exact G.loopless.irrefl _
          · exact fun h => hb ⟨v,hv',h⟩
        · rcases Finset.mem_insert.mp hv with rfl | hv'
          · exact fun h => hb ⟨u,hu',h.symm⟩
          · exact ih u hu' v hv'
    · exact ih

/-- Every rejection inside the prefix has a strictly earlier accepted
neighbor in the actual greedy graph. -/
theorem blocker (G : SimpleGraph (Fin n)) (k : Nat) (v : Fin n)
    (hv : v.val<k) (hnot : v∉greedy G k) :
    ∃ u ∈ greedy G k, u.val<v.val ∧ G.Adj v u := by
  classical
  induction k with
  | zero => omega
  | succ k ih =>
    by_cases hlt : v.val < k
    · have hprev : v∉greedy G k := fun hm=>hnot (greedy_subset_succ G k hm)
      obtain ⟨u,hu,huv,ha⟩ := ih hlt hprev
      exact ⟨u,greedy_subset_succ G k hu,huv,ha⟩
    · have he : v.val=k := by omega
      have hk : k<n := by omega
      have heq : v = ⟨k,hk⟩ := Fin.ext he
      subst v
      have hb : ∃ u ∈ greedy G k, G.Adj ⟨k,hk⟩ u := by
        by_contra h
        apply hnot
        simp [greedy,hk,h]
      obtain ⟨u,hu,ha⟩ := hb
      exact ⟨u,greedy_subset_succ G k hu,greedy_before G k u hu,ha⟩

def NeighborhoodBound (H : SimpleGraph (Fin n)) (m : Nat) : Prop :=
  ∀ v (C : Finset (Fin n)), Independent H C → (∀ u∈C, H.Adj v u) → C.card≤m

/-- Charge each B-only accepted vertex to an earlier blocker in A.
A shared blocker is impossible since B is independent in H. -/
noncomputable def charge (G H : SimpleGraph (Fin n)) (k : Nat) (v : Fin n) : Fin n :=
  if h : v ∈ greedy H k ∧ v∉greedy G k then
    Classical.choose (blocker G k v (greedy_before H k v h.1) h.2)
  else v

theorem charge_property (G H : SimpleGraph (Fin n)) (hGH : G≤H) (k : Nat)
    (v : Fin n) (hv : v ∈ greedy H k \ greedy G k) :
    charge G H k v ∈ greedy G k \ greedy H k ∧
    (charge G H k v).val < v.val ∧ H.Adj v (charge G H k v) := by
  classical
  obtain ⟨hb,ha⟩ := Finset.mem_sdiff.mp hv
  unfold charge
  rw [dif_pos ⟨hb,ha⟩]
  obtain ⟨hmem,hlt,hadj⟩ := Classical.choose_spec (blocker G k v
    (greedy_before H k v hb) ha)
  have hH := hGH hadj
  refine ⟨Finset.mem_sdiff.mpr ⟨hmem,?_⟩,hlt,hH⟩
  intro hm
  exact greedy_independent H k v hb _ hm hH

theorem charge_fiber_bound (G H : SimpleGraph (Fin n)) (hGH : G≤H) (k m : Nat)
    (hbound : NeighborhoodBound H m) (a : Fin n)
    (ha : a∈greedy G k \ greedy H k) :
    ((greedy H k \ greedy G k).filter (fun v=>charge G H k v=a)).card+1≤m := by
  classical
  let C := (greedy H k \ greedy G k).filter (fun v=>charge G H k v=a)
  obtain ⟨ham,han⟩ := Finset.mem_sdiff.mp ha
  obtain ⟨b,hb,hba,hab⟩ := blocker H k a (greedy_before G k a ham) han
  have hC (v : Fin n) (hv : v∈C) : v∈greedy H k ∧ H.Adj a v ∧ a.val<v.val := by
    obtain ⟨hv,hf⟩ := Finset.mem_filter.mp hv
    obtain ⟨_,hlt,hH⟩ := charge_property G H hGH k v hv
    rw [hf] at hlt hH
    exact ⟨(Finset.mem_sdiff.mp hv).1,hH.symm,hlt⟩
  have hnot : b∉C := by
    intro hm
    have hh := (hC b hm).2.2
    omega
  have hsub : insert b C ⊆ greedy H k := by
    intro v hv
    rcases Finset.mem_insert.mp hv with rfl | hv
    · exact hb
    · exact (hC v hv).1
  have hind : Independent H (insert b C) :=
    fun u hu v hv=>greedy_independent H k u (hsub hu) v (hsub hv)
  have hadj : ∀ v∈insert b C, H.Adj a v := by
    intro v hv
    rcases Finset.mem_insert.mp hv with rfl | hv
    · exact hab
    · exact (hC v hv).2.1
  have hcard := hbound a (insert b C) hind hadj
  rw [Finset.card_insert_of_notMem hnot] at hcard
  exact hcard

theorem charge_total (G H : SimpleGraph (Fin n)) (hGH : G≤H) (k m : Nat)
    (hbound : NeighborhoodBound H m) :
    (greedy H k \ greedy G k).card ≤ (m-1)*(greedy G k \ greedy H k).card := by
  classical
  have hf : ∀ v ∈ greedy H k \ greedy G k, charge G H k v ∈ greedy G k \ greedy H k :=
    fun v hv=>(charge_property G H hGH k v hv).1
  rw [Finset.card_eq_sum_card_fiberwise hf]
  calc
    _ ≤ ∑ a ∈ greedy G k \ greedy H k, (m-1) := by
      apply Finset.sum_le_sum
      intro a ha
      have hh := charge_fiber_bound G H hGH k m hbound a ha
      omega
    _ = _ := by simp [mul_comm]

theorem prefix_bound (G H : SimpleGraph (Fin n)) (hGH : G≤H) (k m : Nat)
    (hbound : NeighborhoodBound H m) :
    (greedy H k).card ≤ (m-1)*(greedy G k \ greedy H k).card +
      (greedy G k ∩ greedy H k).card := by
  classical
  have h₁ := charge_total G H hGH k m hbound
  have h₂ := Finset.card_sdiff_add_card_inter (s := greedy H k) (t := greedy G k)
  rw [Finset.inter_comm] at h₂
  omega

theorem prefix_bound_add (G H : SimpleGraph (Fin n)) (hGH : G≤H) (k m : Nat)
    (hm : 2≤m) (hbound : NeighborhoodBound H m) :
    (greedy H k).card + (m-2)*(greedy G k ∩ greedy H k).card ≤
      (m-1)*(greedy G k).card := by
  classical
  have h := prefix_bound G H hGH k m hbound
  have ha := Finset.card_sdiff_add_card_inter (s := greedy G k) (t := greedy H k)
  have he : m-1=(m-2)+1 := by omega
  calc
    _ ≤ ((m-1)*(greedy G k \ greedy H k).card + (greedy G k ∩ greedy H k).card) +
          (m-2)*(greedy G k ∩ greedy H k).card := Nat.add_le_add_right h _
    _ = (m-1)*((greedy G k \ greedy H k).card + (greedy G k ∩ greedy H k).card) := by rw [he]; ring
    _ = _ := by rw [ha]

theorem prefix_monotone (G H : SimpleGraph (Fin n)) (hGH : G≤H) (k : Nat)
    (hbound : NeighborhoodBound H 2) :
    (greedy H k).card ≤ (greedy G k).card := by
  simpa using prefix_bound_add G H hGH k 2 (by decide) hbound

/-- The four distinct vertices of an induced claw (center adjacency
forces center distinct from each leaf). -/
def HasClaw (H : SimpleGraph (Fin n)) : Prop :=
  ∃ v a b c, a≠b ∧ a≠c ∧ b≠c ∧ H.Adj v a ∧ H.Adj v b ∧ H.Adj v c ∧
    ¬H.Adj a b ∧ ¬H.Adj a c ∧ ¬H.Adj b c

theorem clawfree_neighborhood (H : SimpleGraph (Fin n)) (h : ¬HasClaw H) :
    NeighborhoodBound H 2 := by
  intro v C hind hadj
  by_contra hn
  have hcard : 2<C.card := by omega
  obtain ⟨a,b,c,ha,hb,hc,hab,hac,hbc⟩ := Finset.two_lt_card_iff.mp hcard
  exact h ⟨v,a,b,c,hab,hac,hbc,hadj a ha,hadj b hb,hadj c hc,
    hind a ha b hb,hind a ha c hc,hind b hb c hc⟩

theorem clawfree_prefix (G H : SimpleGraph (Fin n)) (hGH : G≤H) (k : Nat)
    (h : ¬HasClaw H) : (greedy H k).card ≤ (greedy G k).card :=
  prefix_monotone G H hGH k (clawfree_neighborhood H h)


abbrev Side (A B : Finset (Fin n)) := Sum {a : Fin n // a∈A} {b : Fin n // b∈B}

def crossRel (H : SimpleGraph (Fin n)) (A B : Finset (Fin n)) : Side A B → Side A B → Prop
  | .inl a, .inr b => a.val=b.val ∨ H.Adj a.val b.val
  | .inr b, .inl a => a.val=b.val ∨ H.Adj a.val b.val
  | _, _ => False

def sideRank (A B : Finset (Fin n)) : Side A B → Nat
  | .inl a => a.val.val
  | .inr b => b.val.val

theorem component_anchor (G H : SimpleGraph (Fin n)) (hGH : G≤H) (k : Nat)
    (s : Side (greedy G k) (greedy H k)) :
    ∃ a : {v : Fin n // v ∈ greedy G k ∩ greedy H k},
      Relation.EqvGen (crossRel H (greedy G k) (greedy H k)) s
        (.inl ⟨a.val,(Finset.mem_inter.mp a.property).1⟩) := by
  classical
  let A := greedy G k
  let B := greedy H k
  change Side A B at s
  let P (s : Side A B) : Prop :=
    ∃ a : {v : Fin n // v∈A∩B},
      Relation.EqvGen (crossRel H A B) s (.inl ⟨a.val,(Finset.mem_inter.mp a.property).1⟩)
  change P s
  have h : ∀ r : Nat, ∀ s : Side A B, sideRank A B s = r → P s := by
    intro r
    induction r using Nat.strong_induction_on with
    | h r ih =>
      intro s hr
      cases s with
      | inl a =>
        by_cases hb : a.val∈B
        · exact ⟨⟨a.val,Finset.mem_inter.mpr ⟨a.property,hb⟩⟩,Relation.EqvGen.refl _⟩
        · obtain ⟨b,hb,hba,hab⟩ := blocker H k a.val
            (greedy_before G k a.val a.property) hb
          have hlt : sideRank A B (.inr ⟨b,hb⟩)<r := by
            rw [← hr]
            exact hba
          obtain ⟨c,hc⟩ := ih _ hlt (.inr ⟨b,hb⟩) rfl
          exact ⟨c,Relation.EqvGen.trans _ _ _ (Relation.EqvGen.rel (Sum.inl a) (Sum.inr ⟨b,hb⟩) (Or.inr hab)) hc⟩
      | inr b =>
        by_cases ha : b.val∈A
        · exact ⟨⟨b.val,Finset.mem_inter.mpr ⟨ha,b.property⟩⟩,
            Relation.EqvGen.rel _ _ (Or.inl rfl)⟩
        · obtain ⟨a,ha,hab,hba⟩ := blocker G k b.val
            (greedy_before H k b.val b.property) ha
          have hlt : sideRank A B (.inl ⟨a,ha⟩)<r := by
            rw [← hr]
            exact hab
          obtain ⟨c,hc⟩ := ih _ hlt (.inl ⟨a,ha⟩) rfl
          exact ⟨c,Relation.EqvGen.trans _ _ _
            (Relation.EqvGen.rel (Sum.inr b) (Sum.inl ⟨a,ha⟩) (Or.inr (hGH hba).symm)) hc⟩
  exact h _ s rfl

def componentSetoid (H : SimpleGraph (Fin n)) (A B : Finset (Fin n)) : Setoid (Side A B) :=
  ⟨Relation.EqvGen (crossRel H A B), ⟨Relation.EqvGen.refl,
    fun h => Relation.EqvGen.symm _ _ h,
    fun h₁ h₂ => Relation.EqvGen.trans _ _ _ h₁ h₂⟩⟩

noncomputable def componentCount (H : SimpleGraph (Fin n)) (A B : Finset (Fin n)) : Nat :=
  Nat.card (Quotient (componentSetoid H A B))

theorem component_le_shared (G H : SimpleGraph (Fin n)) (hGH : G≤H) (k : Nat) :
    componentCount H (greedy G k) (greedy H k) ≤
      (greedy G k ∩ greedy H k).card := by
  classical
  let A := greedy G k
  let B := greedy H k
  let f : {v : Fin n // v∈A∩B} → Quotient (componentSetoid H A B) :=
    fun a => Quotient.mk _ (.inl ⟨a.val,(Finset.mem_inter.mp a.property).1⟩)
  have hf : Function.Surjective f := by
    intro q
    refine Quotient.inductionOn q ?_
    intro s
    obtain ⟨a,ha⟩ := component_anchor G H hGH k s
    exact ⟨a,Quotient.sound (Relation.EqvGen.symm _ _ ha)⟩
  have hh := Nat.card_le_card_of_surjective f hf
  change Nat.card (Quotient (componentSetoid H A B)) ≤ (A∩B).card
  calc
    _ ≤ Nat.card {v : Fin n // v∈A∩B} := hh
    _ = _ := by rw [Nat.card_eq_fintype_card, Fintype.card_coe]

theorem component_prefix_bound (G H : SimpleGraph (Fin n)) (hGH : G≤H) (k m : Nat)
    (hm : 2≤m) (hbound : NeighborhoodBound H m) :
    (greedy H k).card + (m-2)*componentCount H (greedy G k) (greedy H k) ≤
      (m-1)*(greedy G k).card := by
  have h := component_le_shared G H hGH k
  have hh := Nat.mul_le_mul_left (m-2) h
  exact (Nat.add_le_add_left hh _).trans (prefix_bound_add G H hGH k m hm hbound)


theorem next_accept (G : SimpleGraph (Fin n)) (k : Nat) (hk : k<n)
    (h : ∀ u ∈ greedy G k, ¬G.Adj ⟨k,hk⟩ u) :
    greedy G (k+1)=insert ⟨k,hk⟩ (greedy G k) := by
  classical
  have hb : ¬∃ u ∈ greedy G k, G.Adj ⟨k,hk⟩ u := by
    rintro ⟨u,hu,ha⟩
    exact h u hu ha
  simp [greedy,hk,hb]

theorem next_reject (G : SimpleGraph (Fin n)) (k : Nat) (hk : k<n)
    (h : ∃ u ∈ greedy G k, G.Adj ⟨k,hk⟩ u) :
    greedy G (k+1)=greedy G k := by
  classical
  simp [greedy,hk,h]

def deletePair (H : SimpleGraph (Fin n)) (a b : Fin n) : SimpleGraph (Fin n) where
  Adj u v := H.Adj u v ∧ ¬ ((u=a ∧ v=b) ∨ (u=b ∧ v=a))
  symm := by intro u v h; exact ⟨h.1.symm,by tauto⟩
  loopless := ⟨fun u h=>h.1.ne rfl⟩

theorem deletePair_le (H : SimpleGraph (Fin n)) (a b : Fin n) : deletePair H a b ≤ H :=
  fun _ _ h=>h.1

/-- Actual four-step converse for the order with a claw leaf first,
center second, and the other two leaves third and fourth. -/
theorem ordered_claw_failure (H : SimpleGraph (Fin n)) (hn : 4≤n)
    (ha : H.Adj ⟨1,by omega⟩ ⟨0,by omega⟩)
    (hb : H.Adj ⟨1,by omega⟩ ⟨2,by omega⟩)
    (hc : H.Adj ⟨1,by omega⟩ ⟨3,by omega⟩)
    (hab : ¬H.Adj ⟨0,by omega⟩ ⟨2,by omega⟩)
    (hac : ¬H.Adj ⟨0,by omega⟩ ⟨3,by omega⟩)
    (hbc : ¬H.Adj ⟨2,by omega⟩ ⟨3,by omega⟩) :
    ∃ G : SimpleGraph (Fin n), G≤H ∧ (greedy G 4).card < (greedy H 4).card := by
  classical
  let a : Fin n := ⟨0,by omega⟩
  let v : Fin n := ⟨1,by omega⟩
  let b : Fin n := ⟨2,by omega⟩
  let c : Fin n := ⟨3,by omega⟩
  let G := deletePair H a v
  have hva : v≠a := by intro h; have := congrArg Fin.val h; simp [v,a] at this
  have hba : b≠a := by intro h; have := congrArg Fin.val h; simp [b,a] at this
  have hca : c≠a := by intro h; have := congrArg Fin.val h; simp [c,a] at this
  have hcb : c≠b := by intro h; have := congrArg Fin.val h; simp [c,b] at this
  have hG1 : greedy G 1={a} := by simp [greedy,show 0<n by omega,a]
  have hH1 : greedy H 1={a} := by simp [greedy,show 0<n by omega,a]
  have hG2 : greedy G 2={v,a} := by
    rw [next_accept G 1 (by omega),hG1]
    intro u hu
    have hu' : u=a := by simpa [hG1] using hu
    subst u
    simp [G,deletePair,v,a]
  have hH2 : greedy H 2={a} := by
    rw [next_reject H 1 (by omega),hH1]
    exact ⟨a,by simp [hH1],ha⟩
  have hG3 : greedy G 3={v,a} := by
    rw [next_reject G 2 (by omega),hG2]
    refine ⟨v,by simp [hG2],?_⟩
    change H.Adj b v ∧ ¬((b=a ∧ v=v)∨(b=v ∧ v=a))
    exact ⟨hb.symm,by simp [hba,hva]⟩
  have hH3 : greedy H 3={b,a} := by
    rw [next_accept H 2 (by omega),hH2]
    intro u hu
    have hu' : u=a := by simpa [hH2] using hu
    subst u
    exact fun h => hab h.symm
  have hG4 : greedy G 4={v,a} := by
    rw [next_reject G 3 (by omega),hG3]
    refine ⟨v,by simp [hG3],?_⟩
    change H.Adj c v ∧ ¬((c=a ∧ v=v)∨(c=v ∧ v=a))
    exact ⟨hc.symm,by simp [hca,hva]⟩
  have hH4 : greedy H 4={c,b,a} := by
    rw [next_accept H 3 (by omega),hH3]
    intro u hu
    rw [hH3] at hu
    rcases Finset.mem_insert.mp hu with rfl | hu
    · exact fun h=>hbc h.symm
    · have hu' : u=a := by simpa using hu
      subst u
      exact fun h=>hac h.symm
  refine ⟨G,deletePair_le H a v,?_⟩
  rw [hG4,hH4]
  simp [Finset.card_insert_of_notMem,hva,hba,hca,hcb]


def relabel (H : SimpleGraph (Fin n)) (p : Equiv.Perm (Fin n)) : SimpleGraph (Fin n) where
  Adj a b := H.Adj (p a) (p b)
  symm := fun _ _ h=>h.symm
  loopless := ⟨fun _ h=>h.ne rfl⟩

theorem relabel_clawfree (H : SimpleGraph (Fin n)) (p : Equiv.Perm (Fin n)) (h : ¬HasClaw H) :
    ¬HasClaw (relabel H p) := by
  rintro ⟨v,a,b,c,hab,hac,hbc,hva,hvb,hvc,hna,hnb,hnc⟩
  exact h ⟨p v,p a,p b,p c,fun e=>hab (p.injective e),fun e=>hac (p.injective e),
    fun e=>hbc (p.injective e),hva,hvb,hvc,hna,hnb,hnc⟩

theorem extend_four (f : Fin 4 ↪ Fin n) :
    ∃ (hn : 4≤n) (p : Equiv.Perm (Fin n)), ∀ i : Fin 4, p (Fin.castLEEmb hn i)=f i := by
  classical
  have hn : 4≤n := by simpa using Fintype.card_le_of_injective f f.injective
  let e := Fin.castLEEmb hn
  let q := e.toEquivRange.symm.trans f.toEquivRange
  refine ⟨hn,q.extendSubtype,?_⟩
  intro i
  rw [Equiv.extendSubtype_apply_of_mem q (e i) ⟨i,rfl⟩]
  change (q ⟨e i,⟨i,rfl⟩⟩).val=f i
  have hh : (⟨e i,⟨i,rfl⟩⟩ : Set.range e) = e.toEquivRange i := by rfl
  rw [hh]
  simp [q]

theorem claw_forces_failure (H : SimpleGraph (Fin n)) (h : HasClaw H) :
    ∃ p : Equiv.Perm (Fin n), ∃ G : SimpleGraph (Fin n),
      G≤relabel H p ∧ (greedy G 4).card < (greedy (relabel H p) 4).card := by
  obtain ⟨v,a,b,c,hab,hac,hbc,hva,hvb,hvc,hna,hnb,hnc⟩ := h
  let f : Fin 4 ↪ Fin n := {
    toFun := ![a,v,b,c]
    inj' := by
      intro i j he
      fin_cases i <;> fin_cases j <;>
        simp_all [hva.ne,hvb.ne,hvc.ne,Ne.symm hva.ne,Ne.symm hvb.ne,Ne.symm hvc.ne,
          Ne.symm hab,Ne.symm hac,Ne.symm hbc] }
  obtain ⟨hn,p,hp⟩ := extend_four f
  have h0 : p ⟨0,by omega⟩=a := hp 0
  have h1 : p ⟨1,by omega⟩=v := hp 1
  have h2 : p ⟨2,by omega⟩=b := hp 2
  have h3 : p ⟨3,by omega⟩=c := hp 3
  refine ⟨p,ordered_claw_failure (relabel H p) hn ?_ ?_ ?_ ?_ ?_ ?_⟩
  · change H.Adj (p ⟨1,by omega⟩) (p ⟨0,by omega⟩); rwa [h1,h0]
  · change H.Adj (p ⟨1,by omega⟩) (p ⟨2,by omega⟩); rwa [h1,h2]
  · change H.Adj (p ⟨1,by omega⟩) (p ⟨3,by omega⟩); rwa [h1,h3]
  · change ¬H.Adj (p ⟨0,by omega⟩) (p ⟨2,by omega⟩); rwa [h0,h2]
  · change ¬H.Adj (p ⟨0,by omega⟩) (p ⟨3,by omega⟩); rwa [h0,h3]
  · change ¬H.Adj (p ⟨2,by omega⟩) (p ⟨3,by omega⟩); rwa [h2,h3]

theorem exact_clawfree_prefix (H : SimpleGraph (Fin n)) :
    ¬HasClaw H ↔ ∀ (p : Equiv.Perm (Fin n)) (G : SimpleGraph (Fin n)),
      G≤relabel H p → ∀ k, (greedy (relabel H p) k).card ≤ (greedy G k).card := by
  constructor
  · intro h p G hGH k
    exact clawfree_prefix G (relabel H p) hGH k (relabel_clawfree H p h)
  · intro h hcl
    obtain ⟨p,G,hGH,hlt⟩ := claw_forces_failure H hcl
    exact (not_lt_of_ge (h p G hGH 4)) hlt

end GreedyClawFree

#print axioms GreedyClawFree.greedy_subset_succ
#print axioms GreedyClawFree.greedy_before
#print axioms GreedyClawFree.greedy_independent
#print axioms GreedyClawFree.blocker
#print axioms GreedyClawFree.charge_property
#print axioms GreedyClawFree.charge_fiber_bound
#print axioms GreedyClawFree.charge_total
#print axioms GreedyClawFree.prefix_bound
#print axioms GreedyClawFree.prefix_bound_add
#print axioms GreedyClawFree.prefix_monotone
#print axioms GreedyClawFree.clawfree_neighborhood
#print axioms GreedyClawFree.clawfree_prefix
#print axioms GreedyClawFree.component_anchor
#print axioms GreedyClawFree.component_le_shared
#print axioms GreedyClawFree.component_prefix_bound
#print axioms GreedyClawFree.next_accept
#print axioms GreedyClawFree.next_reject
#print axioms GreedyClawFree.deletePair_le
#print axioms GreedyClawFree.ordered_claw_failure
#print axioms GreedyClawFree.relabel_clawfree
#print axioms GreedyClawFree.extend_four
#print axioms GreedyClawFree.claw_forces_failure
#print axioms GreedyClawFree.exact_clawfree_prefix
