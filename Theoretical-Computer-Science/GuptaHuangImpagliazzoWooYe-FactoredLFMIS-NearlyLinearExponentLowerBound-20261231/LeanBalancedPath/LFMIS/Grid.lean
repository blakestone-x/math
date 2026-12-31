import LFMIS.Final
namespace LFMIS
variable {b : ℕ} {S : Type*}
inductive GridFormula (b : ℕ) (S : Type*) where
  | cartState : Formula b → (S → S → Prop) → GridFormula b S
  | tensorState : Formula b → (S → S → Prop) → GridFormula b S
  | union : GridFormula b S → GridFormula b S → GridFormula b S
def gridArity : GridFormula b S → ℕ
  | .cartState f _ | .tensorState f _ => arity f
  | .union f _ => gridArity f
def gridLeaves : GridFormula b S → ℕ
  | .cartState f _ | .tensorState f _ => leaves f + 1
  | .union f g => gridLeaves f + gridLeaves g
def gridWF : GridFormula b S → Prop
  | .cartState f _ | .tensorState f _ => wellFormed f
  | .union f g => gridWF f ∧ gridWF g ∧ gridArity f = gridArity g
def gridVertices (f : GridFormula b S) : Set (List (Fin b) × S) :=
  {x | x.1.length = gridArity f}
def gridEdge : GridFormula b S → (List (Fin b) × S) → (List (Fin b) × S) → Prop
  | .cartState f R, (x,s), (y,t) =>
      x.length = arity f ∧ y.length = arity f ∧
      ((edge f x y ∧ s=t) ∨ (x=y ∧ R s t))
  | .tensorState f R, (x,s), (y,t) =>
      x.length = arity f ∧ y.length = arity f ∧ edge f x y ∧ R s t
  | .union f g, x, y => gridEdge f x y ∨ gridEdge g x y
def fiveUnion (a b' c d e : GridFormula b S) : GridFormula b S :=
  .union a (.union b' (.union c (.union d e)))
theorem fiveUnion_edge (a b' c d e : GridFormula b S) (x y : List (Fin b) × S) :
    gridEdge (fiveUnion a b' c d e) x y ↔
      gridEdge a x y ∨ gridEdge b' x y ∨ gridEdge c x y ∨ gridEdge d x y ∨ gridEdge e x y := Iff.rfl
def historyGrid (d : ℕ) (K RV RH RR RL : S → S → Prop) : GridFormula b S :=
  fiveUnion (.cartState (.cart (emptyFormula d) (emptyFormula d)) K)
    (.tensorState (.cart (pathFormula d) (emptyFormula d)) RV)
    (.tensorState (.cart (emptyFormula d) (pathFormula d)) RH)
    (.tensorState (.tensor (pathFormula d) (pathFormula d)) RR)
    (.tensorState (.tensor (pathFormula d) (reverse (pathFormula d))) RL)
theorem grid_arity (d : ℕ) (hd : 0<d) (K RV RH RR RL : S → S → Prop) :
    gridArity (historyGrid (b := b) d K RV RH RR RL) = 2*d := by
  simp [historyGrid,fiveUnion,gridArity,arity,empty_arity d hd]; omega
theorem grid_wf (d : ℕ) (hd : 0<d) (K RV RH RR RL : S → S → Prop) :
    gridWF (historyGrid (b := b) d K RV RH RR RL) := by
  simp [historyGrid,fiveUnion,gridWF,gridArity,wellFormed,arity,empty_wf,path_wf,reverse_wf _ (path_wf d),
    empty_arity d hd,path_arity d hd,reverse_arity]
theorem grid_count (d : ℕ) (hd : 0<d) (K RV RH RR RL : S → S → Prop) :
    gridLeaves (historyGrid (b := b) d K RV RH RR RL) = 4*d + 6*leaves (pathFormula (b := b) d)+5 := by
  simp only [historyGrid,fiveUnion,gridLeaves,leaves,empty_leaves d hd,reverse_leaves]
  omega
theorem grid_bound (d : ℕ) (hd : 0<d) (K RV RH RR RL : S → S → Prop) :
    gridLeaves (historyGrid (b := b) d K RV RH RR RL) ≤ 10*d+6*d*Nat.clog 2 d+5 := by
  rw [grid_count d hd]
  have ht := path_leaves_bound (b := b) d hd
  calc
    _ ≤ 4*d+6*(d*(1+Nat.clog 2 d))+5 := by omega
    _ = _ := by ring
theorem cart_state_edge (f : Formula b) (R : S → S → Prop) (x y : List (Fin b)) (s t : S)
    (hx : x.length = arity f) (hy : y.length = arity f) :
    gridEdge (.cartState f R) (x,s) (y,t) ↔ (edge f x y ∧ s=t) ∨ (x=y ∧ R s t) := by
  simp only [gridEdge,hx,hy,true_and]
theorem tensor_state_edge (f : Formula b) (R : S → S → Prop) (x y : List (Fin b)) (s t : S)
    (hx : x.length = arity f) (hy : y.length = arity f) :
    gridEdge (.tensorState f R) (x,s) (y,t) ↔ edge f x y ∧ R s t := by
  simp only [gridEdge,hx,hy,true_and]
theorem grid_ee (d : ℕ) (hd : 0<d) (K : S → S → Prop)
    (x y u v : List (Fin b)) (s t : S)
    (hx : x.length=d) (hy : y.length=d) (hu : u.length=d) (hv : v.length=d) :
    gridEdge (.cartState (.cart (emptyFormula d) (emptyFormula d)) K) (x++y,s) (u++v,t) ↔
      x=u ∧ y=v ∧ K s t := by
  have he : x++y=u++v ↔ x=u ∧ y=v := by
    constructor
    · intro h
      have h1 := congrArg (List.take d) h
      have h2 := congrArg (List.drop d) h
      rw [← hx,List.take_left,hx,← hu,List.take_left] at h1
      rw [← hx,List.drop_left,hx,← hu,List.drop_left] at h2
      exact ⟨h1,h2⟩
    · rintro ⟨rfl,rfl⟩; rfl
  have ha := empty_arity (b := b) d hd
  rw [cart_state_edge _ _ _ _ _ _ (by simp [arity,ha,hx,hy]) (by simp [arity,ha,hu,hv])]
  rw [cart_append (emptyFormula d) (emptyFormula d) x y u v
    (hx.trans ha.symm) (hy.trans ha.symm) (hu.trans ha.symm) (hv.trans ha.symm)]
  simp only [empty_no_edges,false_and,and_false,false_or,he]
  tauto
theorem grid_pe (hb : 2 ≤ b) (d : ℕ) (hd : 0<d) (R : S → S → Prop)
    (x y u v : List (Fin b)) (s t : S)
    (hx : x.length=d) (hy : y.length=d) (hu : u.length=d) (hv : v.length=d) :
    gridEdge (.tensorState (.cart (pathFormula d) (emptyFormula d)) R) (x++y,s) (u++v,t) ↔
      lexSuccessor x u ∧ y=v ∧ R s t := by
  have ha := path_arity (b := b) d hd
  have he := empty_arity (b := b) d hd
  rw [tensor_state_edge _ _ _ _ _ _ (by simp [arity,ha,he,hx,hy]) (by simp [arity,ha,he,hu,hv])]
  rw [cart_append (pathFormula d) (emptyFormula d) x y u v
    (hx.trans ha.symm) (hy.trans he.symm) (hu.trans ha.symm) (hv.trans he.symm)]
  simp only [empty_no_edges,and_false,or_false]
  rw [(path_exact (by omega : 0<b) d hd x u hx hu).trans
    (immediate_lex_iff (by omega) x u (hx.trans hu.symm))]
  simp only [lexSuccessor,and_assoc]
theorem grid_ep (hb : 2 ≤ b) (d : ℕ) (hd : 0<d) (R : S → S → Prop)
    (x y u v : List (Fin b)) (s t : S)
    (hx : x.length=d) (hy : y.length=d) (hu : u.length=d) (hv : v.length=d) :
    gridEdge (.tensorState (.cart (emptyFormula d) (pathFormula d)) R) (x++y,s) (u++v,t) ↔
      x=u ∧ lexSuccessor y v ∧ R s t := by
  have ha := path_arity (b := b) d hd
  have he := empty_arity (b := b) d hd
  rw [tensor_state_edge _ _ _ _ _ _ (by simp [arity,ha,he,hx,hy]) (by simp [arity,ha,he,hu,hv])]
  rw [cart_append (emptyFormula d) (pathFormula d) x y u v
    (hx.trans he.symm) (hy.trans ha.symm) (hu.trans he.symm) (hv.trans ha.symm)]
  simp only [empty_no_edges,false_and,false_or]
  rw [(path_exact (by omega : 0<b) d hd y v hy hv).trans
    (immediate_lex_iff (by omega) y v (hy.trans hv.symm))]
  simp only [lexSuccessor,and_assoc]
theorem grid_pp (hb : 2 ≤ b) (d : ℕ) (hd : 0<d) (R : S → S → Prop)
    (x y u v : List (Fin b)) (s t : S)
    (hx : x.length=d) (hy : y.length=d) (hu : u.length=d) (hv : v.length=d) :
    gridEdge (.tensorState (.tensor (pathFormula d) (pathFormula d)) R) (x++y,s) (u++v,t) ↔
      lexSuccessor x u ∧ lexSuccessor y v ∧ R s t := by
  have ha := path_arity (b := b) d hd
  rw [tensor_state_edge _ _ _ _ _ _ (by simp [arity,ha,hx,hy]) (by simp [arity,ha,hu,hv])]
  rw [tensor_append (pathFormula d) (pathFormula d) x y u v
    (hx.trans ha.symm) (hy.trans ha.symm) (hu.trans ha.symm) (hv.trans ha.symm)]
  rw [(path_exact (by omega : 0<b) d hd x u hx hu).trans
    (immediate_lex_iff (by omega) x u (hx.trans hu.symm)),
    (path_exact (by omega : 0<b) d hd y v hy hv).trans
    (immediate_lex_iff (by omega) y v (hy.trans hv.symm))]
  simp only [lexSuccessor,and_assoc]
theorem grid_pr (hb : 2 ≤ b) (d : ℕ) (hd : 0<d) (R : S → S → Prop)
    (x y u v : List (Fin b)) (s t : S)
    (hx : x.length=d) (hy : y.length=d) (hu : u.length=d) (hv : v.length=d) :
    gridEdge (.tensorState (.tensor (pathFormula d) (reverse (pathFormula d))) R) (x++y,s) (u++v,t) ↔
      lexSuccessor x u ∧ lexSuccessor v y ∧ R s t := by
  have ha := path_arity (b := b) d hd
  have hr := (reverse_arity (pathFormula (b := b) d)).trans ha
  rw [tensor_state_edge _ _ _ _ _ _ (by simp [arity,ha,hr,hx,hy]) (by simp [arity,ha,hr,hu,hv])]
  rw [tensor_append (pathFormula d) (reverse (pathFormula d)) x y u v
    (hx.trans ha.symm) (hy.trans hr.symm) (hu.trans ha.symm) (hv.trans hr.symm),reverse_edge]
  rw [(path_exact (by omega : 0<b) d hd x u hx hu).trans
    (immediate_lex_iff (by omega) x u (hx.trans hu.symm)),
    (path_exact (by omega : 0<b) d hd v y hv hy).trans
    (immediate_lex_iff (by omega) v y (hv.trans hy.symm))]
  simp only [lexSuccessor,and_assoc]
theorem grid_union_edge (f g : GridFormula b S) (x y : List (Fin b) × S) :
    gridEdge (.union f g) x y ↔ gridEdge f x y ∨ gridEdge g x y := Iff.rfl
theorem grid_literal (hb : 2 ≤ b) (d : ℕ) (hd : 0<d) (K RV RH RR RL : S → S → Prop)
    (x y u v : List (Fin b)) (s t : S)
    (hx : x.length=d) (hy : y.length=d) (hu : u.length=d) (hv : v.length=d) :
    gridEdge (historyGrid d K RV RH RR RL) (x++y,s) (u++v,t) ↔
       (x=u ∧ y=v ∧ K s t) ∨
       (lexSuccessor x u ∧ y=v ∧ RV s t) ∨
       (x=u ∧ lexSuccessor y v ∧ RH s t) ∨
       (lexSuccessor x u ∧ lexSuccessor y v ∧ RR s t) ∨
       (lexSuccessor x u ∧ lexSuccessor v y ∧ RL s t) := by
  have h1 := grid_ee d hd K x y u v s t hx hy hu hv
  have h2 := grid_pe hb d hd RV x y u v s t hx hy hu hv
  have h3 := grid_ep hb d hd RH x y u v s t hx hy hu hv
  have h4 := grid_pp hb d hd RR x y u v s t hx hy hu hv
  have h5 := grid_pr hb d hd RL x y u v s t hx hy hu hv
  rw [historyGrid, fiveUnion_edge]
  exact or_congr h1 (or_congr h2 (or_congr h3 (or_congr h4 h5)))
end LFMIS

#print axioms LFMIS.GridFormula
#print axioms LFMIS.gridArity
#print axioms LFMIS.gridLeaves
#print axioms LFMIS.gridWF
#print axioms LFMIS.gridVertices
#print axioms LFMIS.gridEdge
#print axioms LFMIS.fiveUnion
#print axioms LFMIS.fiveUnion_edge
#print axioms LFMIS.historyGrid
#print axioms LFMIS.grid_arity
#print axioms LFMIS.grid_wf
#print axioms LFMIS.grid_count
#print axioms LFMIS.grid_bound
#print axioms LFMIS.cart_state_edge
#print axioms LFMIS.tensor_state_edge
#print axioms LFMIS.grid_ee
#print axioms LFMIS.grid_pe
#print axioms LFMIS.grid_ep
#print axioms LFMIS.grid_pp
#print axioms LFMIS.grid_pr
#print axioms LFMIS.grid_union_edge
#print axioms LFMIS.grid_literal
