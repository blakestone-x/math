import Blocks
namespace SoukupDiamond
open Vertex Block SoukupBlocks SoukupCancel
variable {Q:Type*} [PartialOrder Q] [Fintype Q]

def encodePlus : Block Q×Bool ≃ Vertex Q where
  toFun
    | (bottom,false)=>a
    | (bottom,true)=>b
    | (leaf,false)=>c
    | (leaf,true)=>d
    | (core q,false)=>low q
    | (core q,true)=>high q
  invFun
    | a=>(bottom,false)
    | b=>(bottom,true)
    | c=>(leaf,false)
    | d=>(leaf,true)
    | low q=>(core q,false)
    | high q=>(core q,true)
  left_inv x:=by obtain ⟨u,s⟩:=x; cases u <;> cases s <;> rfl
  right_inv x:=by cases x <;> rfl

def encodeMinus : Block Q×Bool ≃ Vertex Q where
  toFun
    | (bottom,false)=>a
    | (bottom,true)=>c
    | (leaf,false)=>b
    | (leaf,true)=>d
    | (core q,false)=>low q
    | (core q,true)=>high q
  invFun
    | a=>(bottom,false)
    | c=>(bottom,true)
    | b=>(leaf,false)
    | d=>(leaf,true)
    | low q=>(core q,false)
    | high q=>(core q,true)
  left_inv x:=by obtain ⟨u,s⟩:=x; cases u <;> cases s <;> rfl
  right_inv x:=by cases x <;> rfl

def code (side:Bool):Block Q×Bool ≃ Vertex Q := if side then encodeMinus else encodePlus
def collapse (side:Bool):Vertex Q→Block Q := if side then collapseMinus else collapsePlus
def matching (side:Bool):Vertex Q→Vertex Q := if side then minus else plus
def leafAt (p₀ p₁:Q) (side:Bool) :Q := if side then p₀ else p₁

omit [PartialOrder Q] [Fintype Q] in
theorem collapse_code (side:Bool) (u:Block Q) (s:Bool):collapse side (code side (u,s))=u := by
  cases side <;> cases u <;> cases s <;> rfl

omit [PartialOrder Q] [Fintype Q] in
theorem mate_code (side:Bool) (u:Block Q) (s:Bool):
    matching side (code side (u,s))=code side (u,!s) := by
  cases side <;> cases u <;> cases s <;> rfl

omit [Fintype Q] in
theorem code_pair_rel (p₀ p₁:Q) (side:Bool) (u:Block Q):
    rel p₀ p₁ (code side (u,false)) (code side (u,true)) := by
  cases side <;> cases u <;> simp [code,encodePlus,encodeMinus,rel]

omit [Fintype Q] in
theorem code_pair_orientation (p₀ p₁:Q) (side:Bool) (u:Block Q) (s t:Bool)
    (h:rel p₀ p₁ (code side (u,s)) (code side (u,t))) : s=false ∧ t=true := by
  cases side <;> cases u <;> cases s <;> cases t <;> simp [code,encodePlus,encodeMinus,rel] at *

omit [Fintype Q] in
theorem quotient_side (p₀ p₁:Q) (side:Bool) (u w:Block Q):
    quotientRel p₀ p₁ (collapse side) u w↔rawLeaf (leafAt p₀ p₁ side) u w := by
  cases side
  · exact quotient_plus p₀ p₁ u w
  · exact quotient_minus p₀ p₁ u w

noncomputable def assemble {n:ℕ} (side:Bool) (σ:Fin n≃Block Q):Fin (2*n)≃Vertex Q :=
  (pairEquiv n).symm.trans ((Equiv.prodCongr σ (Equiv.refl Bool)).trans (code side))

omit [PartialOrder Q] [Fintype Q] in
theorem assemble_pair {n:ℕ} (side:Bool) (σ:Fin n≃Block Q) (k:Fin n) (s:Bool):
    assemble side σ (pairEquiv n (k,s))=code side (σ k,s) := by simp [assemble]

def orderValid {n:ℕ} (p₀ p₁:Q) (γ:Fin (2*n)≃Vertex Q):Prop :=
  ∀i j,rel p₀ p₁ (γ i) (γ j)→i<j

def blockOrderValid {n:ℕ} (p:Q) (σ:Fin n≃Block Q):Prop :=
  ∀i j,expectedLeaf p (σ i) (σ j)→i<j

theorem pair_val {n:ℕ} (k:Fin n) (s:Bool):
    (pairEquiv n (k,s)).val=2*k.val+(if s then 1 else 0) := by cases s <;> rfl

omit [Fintype Q] in
theorem assemble_valid {n:ℕ} (p₀ p₁:Q) (side:Bool) (σ:Fin n≃Block Q)
    (hv:blockOrderValid (leafAt p₀ p₁ side) σ):
    orderValid p₀ p₁ (assemble side σ) := by
  intro i j h
  obtain ⟨⟨k,s⟩,rfl⟩:=(pairEquiv n).surjective i
  obtain ⟨⟨l,t⟩,rfl⟩:=(pairEquiv n).surjective j
  rw [assemble_pair,assemble_pair] at h
  by_cases hkl:k=l
  · subst l
    obtain ⟨rfl,rfl⟩:=code_pair_orientation p₀ p₁ side (σ k) s t h
    change (pairEquiv n (k,false)).val<(pairEquiv n (k,true)).val
    rw [pair_val,pair_val]; simp
  · have hne:σ k≠σ l:=fun H=>hkl (σ.injective H)
    have hraw:rawLeaf (leafAt p₀ p₁ side) (σ k) (σ l):=
      (quotient_side p₀ p₁ side _ _).1 ⟨hne,_,_,h,collapse_code side _ _,collapse_code side _ _⟩
    have hex:expectedLeaf (leafAt p₀ p₁ side) (σ k) (σ l):=by
      cases hK:σ k <;> cases hL:σ l <;> simp [hK,hL,rawLeaf,expectedLeaf] at *
      all_goals first | exact hraw | exact hraw.lt
    have H:=hv k l hex
    change (pairEquiv n (k,s)).val<(pairEquiv n (l,t)).val
    rw [pair_val,pair_val]
    cases s <;> cases t <;> simp at * <;> omega

end SoukupDiamond

#print axioms SoukupDiamond.collapse_code
#print axioms SoukupDiamond.mate_code
#print axioms SoukupDiamond.code_pair_rel
#print axioms SoukupDiamond.code_pair_orientation
#print axioms SoukupDiamond.quotient_side
#print axioms SoukupDiamond.assemble_pair
#print axioms SoukupDiamond.pair_val
#print axioms SoukupDiamond.assemble_valid
