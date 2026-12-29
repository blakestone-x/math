import Mathlib.Tactic
namespace IntegerHullFormal
noncomputable def hull (k : Nat) (lo hi : Fin k → ℤ) : Finset ℤ :=
 Finset.univ.biUnion (fun i => Finset.Icc (lo i) (hi i))
noncomputable def endStrip (a b : ℤ) (D : Nat) : Finset ℤ :=
 Finset.Icc a (a+D) ∪ Finset.Icc (b-D) b
noncomputable def stripHull (k : Nat) (lo hi : Fin k → ℤ) (D : Nat) : Finset ℤ :=
 Finset.univ.biUnion (fun i => endStrip (lo i) (hi i) D)
theorem mem_hull_iff {k lo hi x} :
 x ∈ hull k lo hi ↔ ∃ i : Fin k, lo i ≤ x ∧ x ≤ hi i := by
 simp [hull,Finset.mem_biUnion,Finset.mem_Icc]
theorem end_strip_card (a b : ℤ) (D : Nat) :
 (endStrip a b D).card ≤ 2*D+2 := by
 unfold endStrip
 have h := Finset.card_union_le (Finset.Icc a (a+D)) (Finset.Icc (b-D) b)
 rw [Int.card_Icc,Int.card_Icc] at h
 omega
theorem strip_hull_card (k : Nat) (lo hi : Fin k → ℤ) (D : Nat) :
 (stripHull k lo hi D).card ≤ (2*D+2)*k := by
 unfold stripHull
 apply le_trans Finset.card_biUnion_le
 calc
  ∑ j ∈ Finset.univ, (endStrip (lo j) (hi j) D).card ≤
    ∑ _j : Fin k, (2*D+2) := Finset.sum_le_sum (fun i _ => end_strip_card (lo i) (hi i) D)
  _ = (2*D+2)*k := by simp [Finset.sum_const,mul_comm]
theorem anchored_boundary {k lo hi} {D : Nat} (A : Finset ℤ)
 (hA : A ⊆ hull k lo hi)
 (hout : ∀ x ∈ A, ∃ y : ℤ, y ∉ hull k lo hi ∧ -(D:ℤ) ≤ y-x ∧ y-x ≤ D) :
 A.card ≤ (2*D+2)*k := by
 apply le_trans (Finset.card_le_card (t:=stripHull k lo hi D) ?_) (strip_hull_card k lo hi D)
 intro x hx
 obtain ⟨i,hil,hih⟩ := mem_hull_iff.mp (hA hx)
 obtain ⟨y,hy,hyL,hyU⟩ := hout x hx
 have hn : ¬(lo i ≤ y ∧ y ≤ hi i) := fun h => hy (mem_hull_iff.mpr ⟨i,h⟩)
 have hstrip : x ∈ endStrip (lo i) (hi i) D := by
   unfold endStrip
   rw [Finset.mem_union,Finset.mem_Icc,Finset.mem_Icc]
   omega
 exact Finset.mem_biUnion.mpr ⟨i,Finset.mem_univ _,hstrip⟩
theorem interval_merge (a b l h x : ℤ) (hx1 : a ≤ x ∧ x ≤ b) (hx2 : l ≤ x ∧ x ≤ h) :
 Finset.Icc (min l a) (max h b)=Finset.Icc l h ∪ Finset.Icc a b := by
 ext y
 simp only [Finset.mem_Icc,Finset.mem_union,min_le_iff,le_max_iff]
 omega
def mergeLo {k : Nat} (lo : Fin k → ℤ) (i : Fin k) (a : ℤ) (j : Fin k) : ℤ :=
 if j=i then min (lo i) a else lo j
def mergeHi {k : Nat} (hi : Fin k → ℤ) (i : Fin k) (b : ℤ) (j : Fin k) : ℤ :=
 if j=i then max (hi i) b else hi j
theorem merge_one_slot {k lo hi} (i : Fin k) (a b x : ℤ)
 (hx : a ≤ x ∧ x ≤ b) (hiX : lo i ≤ x ∧ x ≤ hi i) :
 hull k (mergeLo lo i a) (mergeHi hi i b)=hull k lo hi ∪ Finset.Icc a b := by
 ext y
 rw [Finset.mem_union,mem_hull_iff,mem_hull_iff,Finset.mem_Icc]
 constructor
 · rintro ⟨j,hj⟩
   by_cases he : j=i
   · subst j
     simp [mergeLo,mergeHi] at hj
     have hh : (lo i ≤ y ∧ y ≤ hi i) ∨ (a ≤ y ∧ y ≤ b) := by omega
     rcases hh with h | h
     · left; exact ⟨i,h⟩
     · right; exact h
   · simp only [mergeLo,mergeHi,if_neg he] at hj
     left; exact ⟨j,hj⟩
 · rintro (⟨j,hj⟩ | hj)
   · refine ⟨j,?_⟩
     by_cases he : j=i
     · subst j
       simp [mergeLo,mergeHi]
       omega
     · simpa only [mergeLo,mergeHi,if_neg he] using hj
   · refine ⟨i,?_⟩
     simp [mergeLo,mergeHi]
     omega
theorem hull_add_card (H : Finset ℤ) (a b x : ℤ) (D : Nat)
 (hxH : x ∈ H) (hax : a ≤ x) (hxb : x ≤ b) (hlen : b-a ≤ D) :
 (H ∪ Finset.Icc a b).card ≤ H.card+2*D := by
 by_cases hD : D=0
 · have he : a=b := by omega
   subst b
   have hx : x=a := by omega
   subst x
   have hs : Finset.Icc a a ⊆ H := by
     intro y hy
     have hy' := Finset.mem_Icc.mp hy
     have hEq : y=a := by omega
     simpa [hEq] using hxH
   rw [Finset.union_eq_left.mpr hs]
   omega
 · have h := Finset.card_union_le H (Finset.Icc a b)
   rw [Int.card_Icc] at h
   omega
def near (H Z : Finset ℤ) (S : Nat) : Prop :=
 ∀ x ∈ H, ∃ z ∈ Z, -(S:ℤ) ≤ x-z ∧ x-z ≤ S
theorem near_union (H Z : Finset ℤ) (a b x : ℤ) (S D : Nat)
 (hnear : near H Z S) (hxH : x ∈ H) (ha : a ≤ x) (hb : x ≤ b) (hD : b-a ≤ D) :
 near (H∪Finset.Icc a b) Z (S+D) := by
 intro y hy
 rcases Finset.mem_union.mp hy with hy | hy
 · obtain ⟨z,hz,hl,hu⟩ := hnear y hy
   exact ⟨z,hz,by omega,by omega⟩
 · obtain ⟨z,hz,hl,hu⟩ := hnear x hxH
   have hh := Finset.mem_Icc.mp hy
   exact ⟨z,hz,by omega,by omega⟩
structure Expansion where
 a : ℤ
 b : ℤ
 D : Nat
noncomputable def extend (H : Finset ℤ) (e : Expansion) : Finset ℤ := H∪Finset.Icc e.a e.b
def fits (H : Finset ℤ) (e : Expansion) : Prop :=
 (∃ x ∈ H, e.a ≤ x ∧ x ≤ e.b) ∧ e.b-e.a ≤ e.D
def legal (H : Finset ℤ) : List Expansion → Prop
 | [] => True
 | e::es => fits H e ∧ legal (extend H e) es
noncomputable def result (H : Finset ℤ) : List Expansion → Finset ℤ
 | [] => H
 | e::es => result (extend H e) es
def cost : List Expansion → Nat
 | [] => 0
 | e::es => e.D+cost es
theorem legal_chain_card_near (es : List Expansion) (H Z : Finset ℤ) (S : Nat)
 (hn : near H Z S) (hl : legal H es) :
 (result H es).card ≤ H.card+2*cost es ∧ near (result H es) Z (S+cost es) := by
 induction es generalizing H S with
 | nil => simpa [result,cost] using hn
 | cons e es ih =>
   have hh : fits H e ∧ legal (extend H e) es := hl
   obtain ⟨x,hx,hxa,hxb⟩ := hh.1.1
   have hc := hull_add_card H e.a e.b x e.D hx hxa hxb hh.1.2
   have hnear := near_union H Z e.a e.b x S e.D hn hx hxa hxb hh.1.2
   have hnxt := ih (extend H e) (S+e.D) hnear hh.2
   refine ⟨?_,?_⟩
   · simp only [result,cost]
     change (extend H e).card ≤ H.card+2*e.D at hc
     omega
   · simpa [result,cost,Nat.add_assoc] using hnxt.2
theorem legal_chain_same_slots (k : Nat) (es : List Expansion) (lo hi : Fin k → ℤ)
 (hl : legal (hull k lo hi) es) :
 ∃ l h : Fin k → ℤ, result (hull k lo hi) es = hull k l h := by
 induction es generalizing lo hi with
 | nil => exact ⟨lo,hi,rfl⟩
 | cons e es ih =>
   have hh : fits (hull k lo hi) e ∧ legal (extend (hull k lo hi) e) es := hl
   obtain ⟨x,hx,hxa,hxb⟩ := hh.1.1
   obtain ⟨i,hiX⟩ := mem_hull_iff.mp hx
   have hm := merge_one_slot i e.a e.b x ⟨hxa,hxb⟩ hiX
   have hn : hull k (mergeLo lo i e.a) (mergeHi hi i e.b) = extend (hull k lo hi) e := hm
   obtain ⟨l,h,he⟩ := ih (mergeLo lo i e.a) (mergeHi hi i e.b) (by rw [hn]; exact hh.2)
   exact ⟨l,h,by simpa [result,hn] using he⟩
theorem all_chain_invariants (k : Nat) (lo hi : Fin k → ℤ) (es : List Expansion)
 (hl : legal (hull k lo hi) es) :
 (result (hull k lo hi) es).card ≤ (hull k lo hi).card+2*cost es ∧
 near (result (hull k lo hi) es) (hull k lo hi) (cost es) ∧
 ∃ l h : Fin k → ℤ, result (hull k lo hi) es = hull k l h := by
 have hn : near (hull k lo hi) (hull k lo hi) 0 := by
   intro x hx
   exact ⟨x,hx,by omega,by omega⟩
 have h := legal_chain_card_near es (hull k lo hi) (hull k lo hi) 0 hn hl
 exact ⟨h.1,by simpa using h.2,legal_chain_same_slots k es lo hi hl⟩
theorem singleton_hull_image (k : Nat) (z : Fin k → ℤ) :
 hull k z z = Finset.univ.image z := by
 ext x
 rw [mem_hull_iff,Finset.mem_image]
 simp only [Finset.mem_univ,true_and]
 constructor
 · rintro ⟨i,h1,h2⟩
   exact ⟨i,le_antisymm h1 h2⟩
 · rintro ⟨i,hi⟩
   exact ⟨i,by omega,by omega⟩
theorem singleton_hull_card (k : Nat) (z : Fin k → ℤ) (hz : Function.Injective z) :
 (hull k z z).card = k := by
 rw [singleton_hull_image,Finset.card_image_of_injective _ hz]
 simp
theorem seed_chain_invariants (k : Nat) (z : Fin k → ℤ) (hz : Function.Injective z)
 (es : List Expansion) (hl : legal (hull k z z) es) :
 (result (hull k z z) es).card ≤ k+2*cost es ∧
 near (result (hull k z z) es) (hull k z z) (cost es) ∧
 ∃ lo hi : Fin k → ℤ, result (hull k z z) es = hull k lo hi := by
 have h := all_chain_invariants k z z es hl
 rw [singleton_hull_card k z hz] at h
 exact h
end IntegerHullFormal
#print axioms IntegerHullFormal.mem_hull_iff
#print axioms IntegerHullFormal.end_strip_card
#print axioms IntegerHullFormal.strip_hull_card
#print axioms IntegerHullFormal.anchored_boundary
#print axioms IntegerHullFormal.interval_merge
#print axioms IntegerHullFormal.merge_one_slot
#print axioms IntegerHullFormal.hull_add_card
#print axioms IntegerHullFormal.near_union
#print axioms IntegerHullFormal.legal_chain_card_near
#print axioms IntegerHullFormal.legal_chain_same_slots
#print axioms IntegerHullFormal.all_chain_invariants
#print axioms IntegerHullFormal.singleton_hull_image
#print axioms IntegerHullFormal.singleton_hull_card
#print axioms IntegerHullFormal.seed_chain_invariants
