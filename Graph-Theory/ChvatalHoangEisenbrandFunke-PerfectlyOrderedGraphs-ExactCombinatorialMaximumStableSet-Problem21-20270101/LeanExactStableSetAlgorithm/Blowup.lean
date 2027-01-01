import RoundedValue
namespace PerfectOrder
open Finset
variable {V:Type*} [Fintype V] [DecidableEq V]
abbrev Clone (w:V→ℕ):=Σ v:V,Fin (w v)
def blowup (G:SimpleGraph V) (w:V→ℕ) : SimpleGraph (Clone w) where
  Adj x y := (x.1=y.1 ∧ x≠y) ∨ G.Adj x.1 y.1
  symm := by
    intro x y h
    rcases h with h|h
    · exact Or.inl ⟨h.1.symm,h.2.symm⟩
    · exact Or.inr h.symm
  loopless := by
    constructor
    intro x h
    rcases h with h|h
    · exact h.2 rfl
    · exact G.loopless.irrefl x.1 h
def allClones (w:V→ℕ) (S:Finset V):Finset (Clone w):=univ.filter (fun x=>x.1∈S)
omit [Fintype V] in theorem clone_project_clique (G:SimpleGraph V) (w:V→ℕ) (Q:Finset (Clone w))
    (hQ:clique (blowup G w) Q) : clique G (Q.image Sigma.fst) := by
  intro u hu v hv huv
  obtain ⟨x,hx,rfl⟩:=mem_image.mp hu
  obtain ⟨y,hy,rfl⟩:=mem_image.mp hv
  have hxy:=hQ x hx y hy (fun e=>huv (congrArg Sigma.fst e))
  rcases hxy with h|h
  · exact False.elim (huv h.1)
  · exact h
theorem allClones_clique (G:SimpleGraph V) (w:V→ℕ) (S:Finset V) (hS:clique G S) :
    clique (blowup G w) (allClones w S) := by
  intro x hx y hy hxy
  have hx':x.1∈S:=(mem_filter.mp hx).2
  have hy':y.1∈S:=(mem_filter.mp hy).2
  by_cases h:x.1=y.1
  · exact Or.inl ⟨h,hxy⟩
  · exact Or.inr (hS _ hx' _ hy' h)
theorem allClones_card (w:V→ℕ) (S:Finset V) : (allClones w S).card=∑ v∈S,w v := by
  classical
  have he:allClones w S=S.sigma (fun v=>univ) := by
    ext x
    simp [allClones]
  rw [he,card_sigma]
  simp
theorem clone_card_upper (w:V→ℕ) (Q:Finset (Clone w)) : Q.card≤∑ v∈Q.image Sigma.fst,w v := by
  rw [←allClones_card]
  apply card_le_card
  intro x hx
  exact mem_filter.mpr ⟨mem_univ _,mem_image_of_mem _ hx⟩
theorem blowup_exact_optimum (G:SimpleGraph V) (w:V→ℕ) (S:Finset V) (hS:clique G S)
    (hmax:∀ D,clique G D→∑ v∈D,w v≤∑ v∈S,w v) :
    clique (blowup G w) (allClones w S) ∧ (allClones w S).card=∑ v∈S,w v ∧
      ∀ Q,clique (blowup G w) Q→Q.card≤(allClones w S).card := by
  refine ⟨allClones_clique G w S hS,allClones_card w S,?_⟩
  intro Q hQ
  rw [allClones_card]
  exact (clone_card_upper w Q).trans (hmax _ (clone_project_clique G w Q hQ))
end PerfectOrder

#print axioms PerfectOrder.Clone
#print axioms PerfectOrder.blowup
#print axioms PerfectOrder.allClones
#print axioms PerfectOrder.clone_project_clique
#print axioms PerfectOrder.allClones_clique
#print axioms PerfectOrder.allClones_card
#print axioms PerfectOrder.clone_card_upper
#print axioms PerfectOrder.blowup_exact_optimum
