import Lines
import Mathlib.Data.Finset.Powerset
import Mathlib.Data.Finset.Prod
namespace Rhombus
noncomputable section
open Classical

def incidences (P : Finset Pt) (L : Finset Line) : Finset (Pt × Line) := (P ×ˢ L).filter (fun x => on x.2 x.1)

theorem mem_incidences {P : Finset Pt} {L : Finset Line} {p : Pt} {l : Line} : (p,l) ∈ incidences P L ↔ p∈P ∧ l∈L ∧ on l p := by
  simp [incidences,and_assoc]

def base (L : Finset Line) (p : Pt) : Line := if h : ∃ l ∈ L, on l p then h.choose else .vertical 0

theorem base_spec {L : Finset Line} {p : Pt} {l : Line} (hl : l∈L) (hp : on l p) : base L p ∈ L ∧ on (base L p) p := by
  have h : ∃ l ∈ L, on l p := ⟨l,hl,hp⟩
  rw [base, dif_pos h]
  exact h.choose_spec

theorem incidence_count (P : Finset Pt) (L : Finset Line) : (incidences P L).card ≤ P.card + L.card.choose 2 := by
  let F := incidences P L
  let A := F.filter (fun x => x.2 = base L x.1)
  let D := F.filter (fun x => x.2 ≠ base L x.1)
  have hA : A.card ≤ P.card := by
    apply Finset.card_le_card_of_injOn Prod.fst
    · intro x hx
      exact (mem_incidences.mp (Finset.mem_filter.mp hx).1).1
    · intro x hx y hy he
      have h1 := (Finset.mem_filter.mp hx).2
      have h2 := (Finset.mem_filter.mp hy).2
      exact Prod.ext he (h1.trans ((congrArg (base L) he).trans h2.symm))
  have hD : D.card ≤ (L.powersetCard 2).card := by
    apply Finset.card_le_card_of_injOn (fun x => ({base L x.1,x.2} : Finset Line))
    · intro x hx
      have hxF := mem_incidences.mp (Finset.mem_filter.mp hx).1
      have hxN := (Finset.mem_filter.mp hx).2
      have hb := base_spec hxF.2.1 hxF.2.2
      apply Finset.mem_powersetCard.mpr
      constructor
      · intro l hl; simp only [Finset.mem_insert,Finset.mem_singleton] at hl
        rcases hl with rfl|rfl
        · exact hb.1
        · exact hxF.2.1
      · rw [Finset.card_insert_of_notMem (by simpa using hxN.symm),Finset.card_singleton]
    · intro x hx y hy he
      change ({base L x.1,x.2} : Finset Line) = {base L y.1,y.2} at he
      have hxF := mem_incidences.mp (Finset.mem_filter.mp hx).1
      have hyF := mem_incidences.mp (Finset.mem_filter.mp hy).1
      have hxN := (Finset.mem_filter.mp hx).2
      have hyN := (Finset.mem_filter.mp hy).2
      have hb := base_spec hxF.2.1 hxF.2.2
      have hb' := base_spec hyF.2.1 hyF.2.2
      have hline : ∀ l ∈ ({base L y.1,y.2} : Finset Line), on l y.1 := by
        intro l hl; simp only [Finset.mem_insert,Finset.mem_singleton] at hl
        rcases hl with rfl|rfl
        · exact hb'.2
        · exact hyF.2.2
      have hx1 : on (base L x.1) y.1 := hline _ (he ▸ Finset.mem_insert_self _ _)
      have hx2 : on x.2 y.1 := hline _ (he ▸ Finset.mem_insert_of_mem (Finset.mem_singleton_self _))
      have hp : x.1=y.1 := by
        by_contra hn
        exact hxN (two_points_line hn hxF.2.2 hx2 hb.2 hx1)
      have hbase : base L x.1 = base L y.1 := congrArg (base L) hp
      have hm : x.2 ∈ ({base L y.1,y.2} : Finset Line) := he ▸ Finset.mem_insert_of_mem (Finset.mem_singleton_self _)
      simp only [Finset.mem_insert,Finset.mem_singleton] at hm
      exact Prod.ext hp (hm.resolve_left (fun h => hxN (h.trans hbase.symm)))
  have hsum : A.card+D.card = F.card := Finset.card_filter_add_card_filter_not (s := F) _
  rw [Finset.card_powersetCard] at hD
  exact hsum ▸ Nat.add_le_add hA hD

-- A bad rhombus has an actual cyclic order with its two opposite vertices on one of L's lines.
def bad (P : Finset Pt) (L : Finset Line) (R : Finset Pt) : Prop :=
  ∃ l ∈ L, ∃ a ∈ P, ∃ b ∈ P, ∃ c d, Cyclic a b c d ∧ on l a ∧ on l c ∧ R = {a,b,c,d}

theorem bad_count (P : Finset Pt) (L : Finset Line) (F : Finset (Finset Pt))
    (h : ∀ R ∈ F, bad P L R) : F.card ≤ (incidences P L).card * P.card := by
  have hpick : ∀ R ∈ F, ∃ x : (Pt × Line) × Pt, x ∈ incidences P L ×ˢ P ∧
      ∃ c d, Cyclic x.1.1 x.2 c d ∧ on x.1.2 c ∧ R = {x.1.1,x.2,c,d} := by
    intro R hR
    obtain ⟨l,hl,a,ha,b,hb,c,d,hcy,hal,hcl,he⟩ := h R hR
    exact ⟨((a,l),b),Finset.mem_product.mpr ⟨mem_incidences.mpr ⟨ha,hl,hal⟩,hb⟩,c,d,hcy,hcl,he⟩
  let f : Finset Pt → (Pt × Line) × Pt := fun R => if hR : R∈F then (hpick R hR).choose else ((0,Line.vertical 0),0)
  have hf : ∀ R ∈ F, f R ∈ incidences P L ×ˢ P ∧ ∃ c d, Cyclic (f R).1.1 (f R).2 c d ∧ on (f R).1.2 c ∧ R = {(f R).1.1,(f R).2,c,d} := by
    intro R hR; rw [show f R = (hpick R hR).choose from dif_pos hR]; exact (hpick R hR).choose_spec
  have hc : F.card ≤ (incidences P L ×ˢ P).card := by
    apply Finset.card_le_card_of_injOn f
    · intro R hR; exact (hf R hR).1
    · intro R hR T hT he
      obtain ⟨c,d,hcy,hcl,hR'⟩ := (hf R hR).2
      obtain ⟨e,g,hcy',hel,hT'⟩ := (hf T hT).2
      rw [← he] at hcy' hel hT'
      have ha := (mem_incidences.mp (Finset.mem_product.mp (hf R hR).1).1).2.2
      obtain ⟨hc,hd⟩ := fixed_diagonal_unique hcy hcy' ha hcl hel
      exact hR'.trans (by rw [hc,hd]; exact hT'.symm)
  simpa using hc

theorem bad_rich_incidence_bound (P : Finset Pt) (L : Finset Line) (F : Finset (Finset Pt))
    (h : ∀ R ∈ F, bad P L R) : F.card ≤ (P.card + L.card.choose 2) * P.card :=
  (bad_count P L F h).trans (Nat.mul_le_mul_right _ (incidence_count P L))
end
end Rhombus

#print axioms Rhombus.incidences
#print axioms Rhombus.mem_incidences
#print axioms Rhombus.base
#print axioms Rhombus.base_spec
#print axioms Rhombus.incidence_count
#print axioms Rhombus.bad
#print axioms Rhombus.bad_count
#print axioms Rhombus.bad_rich_incidence_bound
