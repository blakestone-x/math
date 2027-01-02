import CographGraph
open scoped Matrix
namespace RegularCograph
def P4Free {α : Type*} (g : SimpleGraph α) : Prop :=
  ∀ a b c d : α, a ≠ c → b ≠ d →
    g.Adj a b → g.Adj b c → g.Adj c d →
    ¬g.Adj a c → ¬g.Adj a d → ¬g.Adj b d → False
theorem local_p4free (b : Fin 4) (a c d e : Fin 12)
    (hac : a ≠ d) (_hce : c ≠ e)
    (h1 : localAdj b a c = true) (h2 : localAdj b c d = true)
    (h3 : localAdj b d e = true) (h4 : localAdj b a d = false)
    (h5 : localAdj b a e = false) : False := by
  unfold localAdj at *
  split at h1 <;> rename_i hb
  · simp [hb, Bool.and_eq_true] at h1 h2 h3 h4 h5
    exact h4 hac (h1.2.trans h2.2)
  · simp [hb, Bool.and_eq_true] at h1 h2 h3 h4 h5
    have h : a.val % 2 ≠ e.val % 2 := by omega
    exact h (h5 (h1.1.trans (h2.1.trans h3.1)))
theorem comp_of_adj (r : Bool) (x y : V) (h : adj r x y = true) :
    compLabel r x.1 = compLabel r y.1 := by
  by_contra hn
  simp [diff_comp_nonadj r x y hn] at h
theorem adj_of_comp_diff (r : Bool) (x y : V)
    (h : compLabel r x.1 = compLabel r y.1) (hne : x.1 ≠ y.1) :
    adj r x y = true := by
  cases r <;> simp_all [adj, compLabel, mateP, mateR]
theorem block_eq_of_comp_nonadj (r : Bool) (x y : V)
    (h : compLabel r x.1 = compLabel r y.1) (hn : ¬ adj r x y = true) : x.1 = y.1 := by
  by_contra hne
  exact hn (adj_of_comp_diff r x y h hne)
theorem graph_p4free (r : Bool) : P4Free (graph r) := by
  intro a b c d hac hbd h1 h2 h3 h4 h5 h6
  change adj r a b = true at h1
  change adj r b c = true at h2
  change adj r c d = true at h3
  change ¬ adj r a c = true at h4
  change ¬ adj r a d = true at h5
  change ¬ adj r b d = true at h6
  have e1 := comp_of_adj r a b h1
  have e2 := comp_of_adj r b c h2
  have e3 := comp_of_adj r c d h3
  have ac := block_eq_of_comp_nonadj r a c (e1.trans e2) h4
  have ad := block_eq_of_comp_nonadj r a d (e1.trans (e2.trans e3)) h5
  have bd := block_eq_of_comp_nonadj r b d (e2.trans e3) h6
  have ab := ad.trans bd.symm
  have a2c2 : a.2 ≠ c.2 := fun h => hac (Prod.ext ac h)
  have b2d2 : b.2 ≠ d.2 := fun h => hbd (Prod.ext bd h)
  apply local_p4free a.1 a.2 b.2 c.2 d.2 a2c2 b2d2
  · simpa [adj, ab] using h1
  · simpa [adj, ←ab, ←ac] using h2
  · simpa [adj, ←ac, ←ad] using h3
  · simpa [adj, ac] using h4
  · simpa [adj, ad] using h5
theorem p4free_compl {α : Type*} {g : SimpleGraph α} (h : P4Free g) : P4Free gᶜ := by
  intro a b c d hac hbd h1 h2 h3 h4 h5 h6
  rw [SimpleGraph.compl_adj] at h1 h2 h3 h4 h5 h6
  have had : a ≠ d := by
    intro e
    subst d
    exact h6 ⟨Ne.symm h1.1, fun hh => h1.2 hh.symm⟩
  exact h c a d b h3.1 h1.1
    (by by_contra hn; exact h4 ⟨hac, fun hh => hn hh.symm⟩)
    (by by_contra hn; exact h5 ⟨had, hn⟩)
    (by by_contra hn; exact h6 ⟨hbd, fun hh => hn hh.symm⟩)
    h3.2 (fun hh => h2.2 hh.symm) h1.2
end RegularCograph
#print axioms RegularCograph.local_p4free
#print axioms RegularCograph.comp_of_adj
#print axioms RegularCograph.adj_of_comp_diff
#print axioms RegularCograph.block_eq_of_comp_nonadj
#print axioms RegularCograph.graph_p4free
#print axioms RegularCograph.p4free_compl
