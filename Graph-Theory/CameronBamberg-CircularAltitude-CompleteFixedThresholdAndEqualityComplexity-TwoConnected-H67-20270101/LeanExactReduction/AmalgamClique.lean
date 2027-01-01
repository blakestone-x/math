import AmalgamUpper
namespace H67
open SimpleGraph Classical
noncomputable section
variable {V : Type*}
theorem clique_alt_lower {G : SimpleGraph V} {k : ℕ} (S : Finset V)
    (hc : ∀ a∈S,∀ b∈S,a≠b → G.Adj a b) (hS:2≤S.card) (h : AltLE G k) : S.card≤k := by
  obtain ⟨r,hr⟩ := h
  letI : LinearOrder V := LinearOrder.lift' r r.injective
  let xs := S.sort (·≤·)
  have hl:xs.length=S.card := Finset.length_sort _
  have ho : xs.Pairwise (fun a b=>r a<r b) := S.sortedLT_sort.pairwise
  have memS : ∀ a, a∈xs → a∈S := by
    intro a ha
    rw [← Finset.sort_toFinset S (·≤·)]
    exact List.mem_toFinset.mpr ha
  have hc' : xs.IsChain G.Adj := by
    apply List.IsChain.imp_of_mem_imp _ ho.isChain
    intro a b ha hb hab
    exact hc a (memS _ ha) b (memS _ hb) (fun h=>by subst b; exact (lt_irrefl _) hab)
  have hne:xs≠[] := by intro h; simp [h] at hl; omega
  let a := xs.head hne
  let b := xs.getLast hne
  have ha:xs.head?=some a := List.head?_eq_some_head hne
  have hb:xs.getLast?=some b := List.getLast?_eq_some_getLast hne
  have hab : a≠b := endpoints_ne_of_order ho (by omega) ha hb
  have Hamem:a∈xs := List.head_mem hne
  have Hbmem:b∈xs := List.getLast_mem hne
  have H : G.Adj a b := hc a (memS _ Hamem) b (memS _ Hbmem) hab
  rw [← hl]
  exact hr xs ⟨ho,hc',⟨a,b,ha,hb,H⟩⟩

def amalgamClique (u v : V) (t : ℕ) : Finset (V⊕Fin t) :=
  insert (Sum.inl u) (insert (Sum.inl v) (Finset.univ.map Function.Embedding.inr))
theorem amalgamClique_card {u v : V} (h : u≠v) (t:ℕ) : (amalgamClique u v t).card=t+2 := by
  have h1 : Sum.inl v ∉ (Finset.univ : Finset (Fin t)).map (Function.Embedding.inr : Fin t↪V⊕Fin t) := by simp
  have h2 : Sum.inl u ∉ insert (Sum.inl v) ((Finset.univ : Finset (Fin t)).map (Function.Embedding.inr : Fin t↪V⊕Fin t)) := by simp [h]
  rw [amalgamClique,Finset.card_insert_of_notMem h2,Finset.card_insert_of_notMem h1,Finset.card_map,Finset.card_univ,Fintype.card_fin]
theorem amalgamClique_clique {G : SimpleGraph V} {u v : V} (he : G.Adj u v) (t:ℕ) :
    ∀ a∈amalgamClique u v t,∀ b∈amalgamClique u v t,a≠b→(edgeAmalgam G u v t).Adj a b := by
  intro a ha b hb hn
  cases a with
  | inl a =>
    have ha':a=u∨a=v := by simpa [amalgamClique] using ha
    cases b with
    | inl b =>
      have hb':b=u∨b=v := by simpa [amalgamClique] using hb
      rcases ha' with rfl|rfl <;> rcases hb' with rfl|rfl
      · exact False.elim (hn rfl)
      · exact he
      · exact he.symm
      · exact False.elim (hn rfl)
    | inr j => exact ha'
  | inr i =>
    cases b with
    | inl b => simpa [amalgamClique] using hb
    | inr j => exact fun h=>hn (congrArg Sum.inr h)

theorem amalgam_alt_exact [Fintype V] {G : SimpleGraph V} {u v : V} (he : G.Adj u v)
    (hG:AltLE G 2) (t k:ℕ) : AltLE (edgeAmalgam G u v t) k ↔ t+2≤k := by
  constructor
  · intro h
    have H := clique_alt_lower (amalgamClique u v t) (amalgamClique_clique he t) (by rw [amalgamClique_card he.ne]; omega) h
    rwa [amalgamClique_card he.ne] at H
  · intro hk
    obtain ⟨r,hr⟩ := amalgam_alt_upper he hG t
    exact ⟨r,fun xs h=>le_trans (hr xs h) hk⟩
end
end H67

#print axioms H67.clique_alt_lower
#print axioms H67.amalgamClique
#print axioms H67.amalgamClique_card
#print axioms H67.amalgamClique_clique
#print axioms H67.amalgam_alt_exact
