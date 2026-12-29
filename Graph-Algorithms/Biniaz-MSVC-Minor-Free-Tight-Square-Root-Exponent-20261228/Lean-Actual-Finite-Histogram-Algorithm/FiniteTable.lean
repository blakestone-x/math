import Join
import Mathlib.Data.Finset.Image
namespace MSVC
variable {V : Type*} [DecidableEq V]
noncomputable section
open Classical

-- All transitions represented by literal finite sets, with duplicate states merged.
def finiteTable : {B F : Finset V} → {E : Finset (Edge V)} → Trace B F E → Finset (State V)
  | _,_,_,.leaf => {zeroState}
  | _,_,_,.vertex _ _ t => finiteTable t
  | _,_,_,.edge e _ _ _ _ t => (finiteTable t).image (fun s => incState s e.1) ∪ (finiteTable t).image (fun s => incState s e.2)
  | _,_,_,.forget v _ _ t => (finiteTable t).image (fun s => forgetState s v)
  | _,_,_,.join _ _ _ _ t u => ((finiteTable t) ×ˢ (finiteTable u)).image (fun x => joinState x.1 x.2)

theorem finiteTable_correct {B F : Finset V} {E : Finset (Edge V)} (t : Trace B F E) (s : State V) : s∈finiteTable t ↔ table t s := by
  induction t generalizing s with
  | leaf => simp [finiteTable,table]
  | vertex v hn t ih => exact ih s
  | edge e he h1 h2 hBF t ih =>
    simp only [finiteTable,table,Finset.mem_union,Finset.mem_image,ih]
    constructor
    · rintro (⟨u,hu,he⟩|⟨u,hu,he⟩)
      · exact ⟨u,hu,Or.inl he.symm⟩
      · exact ⟨u,hu,Or.inr he.symm⟩
    · rintro ⟨u,hu,he|he⟩
      · exact Or.inl ⟨u,hu,he.symm⟩
      · exact Or.inr ⟨u,hu,he.symm⟩
  | forget v hv hn t ih =>
    simp only [finiteTable,table,Finset.mem_image,ih]
    constructor <;> rintro ⟨u,hu,he⟩ <;> exact ⟨u,hu,he.symm⟩
  | join hEH hFG hF hG t u iht ihu =>
    simp only [finiteTable,table,Finset.mem_image,Finset.mem_product,iht,ihu]
    constructor
    · rintro ⟨⟨p,q⟩,⟨hp,hq⟩,he⟩; exact ⟨p,q,hp,hq,he.symm⟩
    · rintro ⟨p,q,hp,hq,he⟩; exact ⟨(p,q),⟨hp,hq⟩,he.symm⟩

theorem finiteTable_exact {B F : Finset V} {E : Finset (Edge V)} (t : Trace B F E) (s : State V) : s∈finiteTable t ↔ Realizable B F E s :=
  (finiteTable_correct t s).trans (table_exact t s)

theorem forget_table_bound {B F : Finset V} {E : Finset (Edge V)} (v : V) (hv : v∈B) (hn : v∉F) (t : Trace B F E) :
    (finiteTable (.forget v hv hn t)).card ≤ (finiteTable t).card := Finset.card_image_le

theorem edge_table_bound {B F : Finset V} {E : Finset (Edge V)} (e : Edge V) (he : e∉E) (h1 : e.1∈B) (h2 : e.2∈B) (hBF : Disjoint B F) (t : Trace B F E) :
    (finiteTable (.edge e he h1 h2 hBF t)).card ≤ 2*(finiteTable t).card := by
  change ((finiteTable t).image (fun s => incState s e.1) ∪ (finiteTable t).image (fun s => incState s e.2)).card ≤ _
  have h := Finset.card_union_le ((finiteTable t).image (fun s => incState s e.1)) ((finiteTable t).image (fun s => incState s e.2))
  have h1' := Finset.card_image_le (s:=finiteTable t) (f:=fun s => incState s e.1)
  have h2' := Finset.card_image_le (s:=finiteTable t) (f:=fun s => incState s e.2)
  omega

theorem join_table_bound {B F G : Finset V} {E H : Finset (Edge V)}
    (hEH : Disjoint E H) (hFG : Disjoint F G) (hF : ∀ v∈F,noIncident H v) (hG : ∀ v∈G,noIncident E v)
    (t : Trace B F E) (u : Trace B G H) : (finiteTable (.join hEH hFG hF hG t u)).card ≤ (finiteTable t).card*(finiteTable u).card := by
  change (((finiteTable t) ×ˢ (finiteTable u)).image (fun x => joinState x.1 x.2)).card ≤ _
  exact Finset.card_image_le.trans (by rw [Finset.card_product])
end
end MSVC

#print axioms MSVC.finiteTable
#print axioms MSVC.finiteTable_correct
#print axioms MSVC.finiteTable_exact
#print axioms MSVC.forget_table_bound
#print axioms MSVC.edge_table_bound
#print axioms MSVC.join_table_bound
