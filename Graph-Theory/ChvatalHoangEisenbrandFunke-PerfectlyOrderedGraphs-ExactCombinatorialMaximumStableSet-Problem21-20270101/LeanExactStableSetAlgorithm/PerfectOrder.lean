import Blowup
namespace PerfectOrder
open Finset
variable {V:Type*} [Fintype V] [DecidableEq V]
def inducedP4 (G:SimpleGraph V) (a b c d:V) : Prop :=
  a≠b ∧ a≠c ∧ a≠d ∧ b≠c ∧ b≠d ∧ c≠d ∧
  G.Adj a b ∧ G.Adj b c ∧ G.Adj c d ∧ ¬G.Adj a c ∧ ¬G.Adj a d ∧ ¬G.Adj b d
def perfectOrder (G:SimpleGraph V) (lt:V→V→Prop) : Prop :=
  ∀ a b c d,inducedP4 G a b c d→lt a b→lt d c→False
def cloneOrder (lt:V→V→Prop) {w:V→ℕ} (x y:Clone w) : Prop :=
  lt x.1 y.1 ∨ (x.1=y.1 ∧ x.2.val<y.2.val)
omit [Fintype V] [DecidableEq V] in theorem blowup_adj_of_different (G:SimpleGraph V) (w:V→ℕ) {x y:Clone w} (h:x.1≠y.1) :
    (blowup G w).Adj x y↔G.Adj x.1 y.1 := by
  change ((x.1=y.1 ∧ x≠y) ∨ G.Adj x.1 y.1)↔G.Adj x.1 y.1
  simp [h]
omit [Fintype V] [DecidableEq V] in theorem blowup_adj_of_same (G:SimpleGraph V) (w:V→ℕ) {x y:Clone w} (h:x.1=y.1) (hne:x≠y) :
    (blowup G w).Adj x y := Or.inl ⟨h,hne⟩
omit [Fintype V] [DecidableEq V] in theorem blowup_inducedP4_project (G:SimpleGraph V) (w:V→ℕ) (a b c d:Clone w)
    (hp:inducedP4 (blowup G w) a b c d) :
    inducedP4 G a.1 b.1 c.1 d.1 := by
  obtain ⟨hab,hac,had,hbc,hbd,hcd,eab,ebc,ecd,nac,nad,nbd⟩:=hp
  have ac:a.1≠c.1:=fun h=>nac (blowup_adj_of_same G w h hac)
  have ad:a.1≠d.1:=fun h=>nad (blowup_adj_of_same G w h had)
  have bd:b.1≠d.1:=fun h=>nbd (blowup_adj_of_same G w h hbd)
  have ab:a.1≠b.1:=by
    intro h
    have bc:b.1≠c.1:=by simpa [←h] using ac
    have eh: G.Adj b.1 c.1:=(blowup_adj_of_different G w bc).mp ebc
    exact nac ((blowup_adj_of_different G w ac).mpr (by simpa [h] using eh))
  have bc:b.1≠c.1:=by
    intro h
    have eh:G.Adj a.1 b.1:=(blowup_adj_of_different G w ab).mp eab
    exact nac ((blowup_adj_of_different G w ac).mpr (by simpa [h] using eh))
  have cd:c.1≠d.1:=by
    intro h
    have eh:G.Adj b.1 c.1:=(blowup_adj_of_different G w bc).mp ebc
    exact nbd ((blowup_adj_of_different G w bd).mpr (by simpa [h] using eh))
  exact ⟨ab,ac,ad,bc,bd,cd,(blowup_adj_of_different G w ab).mp eab,
    (blowup_adj_of_different G w bc).mp ebc,(blowup_adj_of_different G w cd).mp ecd,
    fun h=>nac ((blowup_adj_of_different G w ac).mpr h),
    fun h=>nad ((blowup_adj_of_different G w ad).mpr h),
    fun h=>nbd ((blowup_adj_of_different G w bd).mpr h)⟩
omit [Fintype V] [DecidableEq V] in theorem perfectOrder_blowup (G:SimpleGraph V) (lt:V→V→Prop) (w:V→ℕ)
    (h:perfectOrder G lt) : perfectOrder (blowup G w) (cloneOrder lt) := by
  intro a b c d hp hab hdc
  have hproj:=blowup_inducedP4_project G w a b c d hp
  apply h _ _ _ _ hproj
  · exact hab.resolve_right (fun he=>hproj.1 he.1)
  · exact hdc.resolve_right (fun he=>hproj.2.2.2.2.2.1 he.1.symm)
end PerfectOrder

#print axioms PerfectOrder.inducedP4
#print axioms PerfectOrder.perfectOrder
#print axioms PerfectOrder.cloneOrder
#print axioms PerfectOrder.blowup_adj_of_different
#print axioms PerfectOrder.blowup_adj_of_same
#print axioms PerfectOrder.blowup_inducedP4_project
#print axioms PerfectOrder.perfectOrder_blowup
