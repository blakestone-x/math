import Mixed
import Mathlib.Tactic.IntervalCases

/-! Count unordered two-term sums, including a zero for direct edges,
and discard the pairs with zero target. -/
namespace Sharp
open Finset SimpleGraph
set_option maxHeartbeats 1400000
variable {N m D : ℕ} [NeZero N] {T : Finset (ZMod N)}

def Outage (T : Finset (ZMod N)) (m : ℕ) : Prop :=
  ∀ F : Finset (ZMod N), F.card < m →
    (circulantGraph {x | x ∈ T ∧ x ∉ F ∧ -x ∉ F}).ediam ≤ 2

def ordered (S : Finset (ZMod N)) :=
  (S ×ˢ S).filter (fun p => p.1.val ≤ p.2.val ∧ p.1+p.2 ≠ 0)

private theorem count_ordered (S : Finset (ZMod N)) (zero : 0 ∈ S) (sym : ∀ x ∈ S, -x ∈ S) :
    2*(ordered S).card+1 ≤ S.card^2 := by
  let A := ordered S
  let B := A.image Prod.swap
  let C := S.image fun x => (x,-x)
  let L := (S.erase 0).image fun x => (x,x)
  have t : B.card = A.card := card_image_of_injective _ (fun _ _ => Prod.swap_inj.mp)
  have c : C.card = S.card :=
    card_image_of_injective _ (fun _ _ e => congrArg Prod.fst e)
  have u : A ∩ B ⊆ L := by
    intro p hp
    obtain ⟨a,b⟩ := mem_inter.mp hp
    obtain ⟨⟨x,y⟩,h,rfl⟩ := mem_image.mp b
    have hy : x=y := ZMod.val_injective N
      (le_antisymm (mem_filter.mp h).2.1 (mem_filter.mp a).2.1)
    subst y
    have nx : x ≠ 0 := by
      intro eq
      exact (mem_filter.mp h).2.2 (show x+x=0 by rw [eq,zero_add])
    exact mem_image.mpr ⟨x,mem_erase.mpr ⟨nx,(mem_product.mp (mem_filter.mp h).1).1⟩,rfl⟩
  have v : A ∪ B ⊆ (S ×ˢ S) \ C := by
    intro p hp
    have g : p ∈ S ×ˢ S ∧ p.1+p.2 ≠ 0 := by
      rcases mem_union.mp hp with a|b
      · exact ⟨(mem_filter.mp a).1,(mem_filter.mp a).2.2⟩
      obtain ⟨⟨x,y⟩,h,rfl⟩ := mem_image.mp b
      obtain ⟨w,_,f⟩ := mem_filter.mp h
      exact ⟨mem_product.mpr (mem_product.mp w).symm,by
        change y+x ≠ 0
        rw [add_comm]
        exact f⟩
    refine mem_sdiff.mpr ⟨g.1,?_⟩
    intro h
    obtain ⟨x,_,rfl⟩ := mem_image.mp h
    exact g.2 (add_neg_cancel x)
  have sub : C ⊆ S ×ˢ S := by
    intro a ha
    obtain ⟨x,hx,rfl⟩ := mem_image.mp ha
    exact mem_product.mpr ⟨hx,sym _ hx⟩
  have w := card_le_card v
  have d := card_sdiff_add_card_eq_card sub
  rw [card_product,← sq,c] at d
  have i : (A ∩ B).card ≤ (S.erase 0).card := (card_le_card u).trans card_image_le
  have := card_union_add_card_inter A B
  rw [card_erase_of_mem zero] at i
  have := card_pos.mpr ⟨0,zero⟩
  change 2*A.card+1 ≤ _
  omega

omit [NeZero N] in
private theorem two_steps (no : 0 ∉ T) (sym : ∀ x ∈ T, -x ∈ T)
    (h : Outage T m) (z : ZMod N) (hz : z ≠ 0)
    (F : Finset (ZMod N)) (hf : F.card < m) :
    ∃ x ∈ insert 0 T, ∃ y ∈ insert 0 T, x+y=z ∧ (x=0 ∨ x ∉ F) ∧ (y=0 ∨ y ∉ F) := by
  let U := T.filter fun x => x ∉ F ∧ -x ∉ F
  have u0 : 0 ∉ U := fun e => no (mem_filter.mp e).1
  have us : ∀ x ∈ U, -x ∈ U := by
    intro x hx
    obtain ⟨a,b,c⟩ := mem_filter.mp hx
    exact mem_filter.mpr ⟨sym _ a,c,by rwa [neg_neg]⟩
  let G := circulantGraph (U : Set (ZMod N))
  have g : G.ediam ≤ 2 := by
    have e : ↑U = {x | x ∈ T ∧ x ∉ F ∧ -x ∉ F} := by ext; simp [U]
    unfold G
    rw [e]
    exact h F hf
  have item (x) (hx : x ∈ U) : x ∈ insert 0 T ∧ x ∉ F :=
    ⟨mem_insert_of_mem (mem_filter.mp hx).1,(mem_filter.mp hx).2.1⟩
  have e : G.edist 0 z ≤ 2 := edist_le_ediam.trans g
  have nt : G.edist 0 z ≠ ⊤ := ne_of_lt (lt_of_le_of_lt e (lt_top_iff_ne_top.mpr (by simp)))
  have le : (G.edist 0 z).toNat ≤ 2 := by
    simpa using ENat.toNat_le_toNat e (by simp)
  have cases : G.edist 0 z = 0 ∨ G.edist 0 z = 1 ∨ G.edist 0 z = 2 := by
    rw [← ENat.natCast_toNat nt]
    interval_cases t : (G.edist 0 z).toNat <;> simp
  rcases cases with a|a|a
  · exact False.elim (hz (edist_eq_zero_iff.mp a).symm)
  · have u := (adjacent u0 us _ _).mp (edist_eq_one_iff_adj.mp a)
    rw [sub_zero] at u
    exact ⟨0,mem_insert_self _ _,z,(item _ u).1,zero_add _,.inl rfl,.inr (item _ u).2⟩
  obtain ⟨x,hx⟩ := (edist_eq_two_iff.mp a).2.2
  obtain ⟨b,d⟩ := (mem_commonNeighbors _).mp hx
  have ux := (adjacent u0 us _ _).mp b
  rw [sub_zero] at ux
  have uy := (adjacent u0 us _ _).mp d.symm
  exact ⟨x,(item _ ux).1,z-x,(item _ uy).1,add_sub_cancel _ _,.inr (item _ ux).2,.inr (item _ uy).2⟩

theorem jump_cap (no : 0 ∉ T) (sym : ∀ x ∈ T, -x ∈ T)
    (sz : T.card = D) (h : Outage T m) :
    2*m*(N-1) ≤ D*(D+2) := by
  let S := insert 0 T
  let A := ordered S
  let sum (p : ZMod N × ZMod N) := p.1+p.2
  let Z := univ.erase (0:ZMod N)
  have atLeast (z) (hz : z ∈ Z) : m ≤ (A.filter (fun p => sum p = z)).card := by
    have nz := (mem_erase.mp hz).1
    let B := A.filter (fun p => sum p = z)
    let F := B.image (fun p => if p.2=0 then p.1 else p.2)
    by_contra! short
    have hf : F.card < m := card_image_le.trans_lt short
    obtain ⟨x,hx,y,hy,e,a,b⟩ := two_steps no sym h z nz F hf
    have kill (u v : ZMod N) (hu : u ∈ S) (hv : v ∈ S) (g : u+v=z)
        (f : u=0 ∨ u ∉ F) (w : v=0 ∨ v ∉ F) (le : u.val ≤ v.val) : False := by
      have mem : (u,v) ∈ B := mem_filter.mpr ⟨mem_filter.mpr
        ⟨mem_product.mpr ⟨hu,hv⟩,le,fun eq => nz (g.symm.trans eq)⟩,g⟩
      have bad : (if v=0 then u else v) ∈ F := mem_image_of_mem _ mem
      by_cases q : v=0
      · rw [ite_eq_left q] at bad
        exact nz (by rw [← g,q,add_zero];exact f.resolve_right (not_not.mpr bad))
      rw [ite_eq_right q] at bad
      exact (w.resolve_left q) bad
    rcases le_total x.val y.val with le|le
    · exact kill x y hx hy e a b le
    · exact kill y x hy hx ((add_comm _ _).trans e) b a le
  have c := sum_le_sum atLeast
  rw [sum_const,smul_eq_mul,sum_card_fiberwise_eq_card_filter] at c
  have u := c.trans (card_filter_le _ _)
  have d : Z.card = N-1 := by unfold Z;rw [card_erase_of_mem (mem_univ _),card_univ,ZMod.card]
  rw [d] at u
  have sy : ∀ x ∈ S, -x ∈ S := by
    intro x hx
    rcases mem_insert.mp hx with rfl|a
    · simp [S]
    · exact mem_insert_of_mem (sym x a)
  have v := count_ordered S (mem_insert_self _ _) sy
  have t : S.card = D+1 := by unfold S;rw [card_insert_of_notMem no,sz]
  rw [t] at v
  change 2*A.card+1 ≤ _ at v
  nlinarith

#print axioms jump_cap
end Sharp
