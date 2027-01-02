import RunPolynomial
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
import Mathlib.LinearAlgebra.Matrix.Charpoly.Basic
import Mathlib.LinearAlgebra.Matrix.SchurComplement




open Matrix
open scoped Matrix
namespace ThresholdBorder
section
variable {R : Type*} [CommRing R]
variable {ι : Type*} [Fintype ι] [DecidableEq ι]
def border (M : Matrix ι ι R) (q r z : R) : Matrix (ι⊕Unit) (ι⊕Unit) R :=
  Matrix.fromBlocks M (fun _ _=>q) (fun _ _=>r) (fun _ _=>z)
def ones : Matrix ι ι R := fun _ _=>1

omit [Fintype ι] in
theorem border_row (M : Matrix ι ι R) (q r z : R) :
    border M q r z = (border M q 0 0).updateRow (Sum.inr ()) (Sum.elim (fun _=>r) (fun _=>z)) := by
  ext i j
  cases i <;> cases j <;> simp [border,Matrix.updateRow]

theorem border_add (M : Matrix ι ι R) (q r z r' z' : R) :
    (border M q (r+r') (z+z')).det=(border M q r z).det+(border M q r' z').det := by
  rw [border_row M q (r+r') (z+z'),border_row M q r z,border_row M q r' z']
  have he : Sum.elim (fun _ : ι=>r+r') (fun _ : Unit=>z+z') =
      Sum.elim (fun _ : ι=>r) (fun _ : Unit=>z)+Sum.elim (fun _ : ι=>r') (fun _ : Unit=>z') := by
    funext x; cases x <;> rfl
  rw [he,Matrix.det_updateRow_add]

theorem border_smul (M : Matrix ι ι R) (q r z t : R) :
    (border M q (t*r) (t*z)).det=t*(border M q r z).det := by
  rw [border_row M q (t*r) (t*z),border_row M q r z]
  have he : Sum.elim (fun _ : ι=>t*r) (fun _ : Unit=>t*z) =
      t • Sum.elim (fun _ : ι=>r) (fun _ : Unit=>z) := by
    funext x; cases x <;> rfl
  rw [he,Matrix.det_updateRow_smul]

theorem border_zero (M : Matrix ι ι R) (q z : R) :
    (border M q 0 z).det=M.det*z := by
  change (Matrix.fromBlocks M (fun _ _=>q) (0:Matrix Unit ι R) (fun _ _ : Unit=>z)).det=_
  rw [Matrix.det_fromBlocks_zero₂₁,Matrix.det_unique (fun _ _ : Unit=>z)]
theorem border_one (M : Matrix ι ι R) (q r : R) :
    (border M q r 1).det=(M-(q*r)•ones).det := by
  have hunit : (fun _ _ : Unit=>(1:R))=(1:Matrix Unit Unit R) := by ext i j; simp
  unfold border
  rw [hunit,Matrix.det_fromBlocks_one₂₂]
  congr 1
  ext i j
  simp [Matrix.mul_apply,ones]
theorem border_general (M : Matrix ι ι R) (q r z : R) :
    (border M q r z).det=(z+1)*M.det-(M+(q*r)•ones).det := by
  have h := border_add M q r z (-r) 1
  rw [add_neg_cancel, border_zero, border_one] at h
  have hh : M-(q*(-r))•ones=M+(q*r)•ones := by simp [sub_eq_add_neg]
  rw [hh] at h
  linear_combination -h
theorem rank_one_affine (M : Matrix ι ι R) (t : R) :
    (M+t•ones).det=(1-t)*M.det+t*(M+ones).det := by
  have h := border_add M 1 (t*(-1)) (t*1) ((1-t)*0) ((1-t)*1)
  rw [border_smul M 1 (-1) 1 t, border_smul M 1 0 1 (1-t)] at h
  simp only [mul_neg,mul_one,mul_zero,add_zero] at h
  have ht : t+(1-t)=1 := by ring
  rw [ht] at h
  have h1 : (border M 1 (-t) 1).det=(M+t•ones).det := by rw [border_one]; simp [sub_eq_add_neg]
  have h2 : (border M 1 (-1) 1).det=(M+ones).det := by rw [border_one]; simp [sub_eq_add_neg]
  rw [h1,h2,border_zero,mul_one] at h
  linear_combination h
end
end ThresholdBorder



open scoped Matrix
open Polynomial Matrix
namespace ThresholdActual
noncomputable section
@[reducible] def Vertex : List Bool → Type
  | [] => PEmpty
  | _::t => Vertex t ⊕ Unit

@[reducible] def vertexFintype : (l : List Bool) → Fintype (Vertex l)
  | [] => inferInstanceAs (Fintype PEmpty)
  | _::t => by
    letI := vertexFintype t
    exact inferInstanceAs (Fintype (Vertex t ⊕ Unit))

attribute [instance] vertexFintype

@[reducible] def vertexDecEq : (l : List Bool) → DecidableEq (Vertex l)
  | [] => inferInstanceAs (DecidableEq PEmpty)
  | _::t => by
    letI := vertexDecEq t
    exact inferInstanceAs (DecidableEq (Vertex t ⊕ Unit))

attribute [instance] vertexDecEq

def rel : (l : List Bool) → Vertex l → Vertex l → Bool
  | [], i, _ => PEmpty.elim i
  | b::t, i, j =>
    match i,j with
    | .inl x,.inl y => rel t x y
    | .inl _,.inr _ => b
    | .inr _,.inl _ => b
    | .inr _,.inr _ => false

theorem rel_symm (l : List Bool) : ∀ i j : Vertex l, rel l i j=rel l j i := by
  induction l with
  | nil => intro i; exact PEmpty.elim i
  | cons b t ih =>
    intro i j
    cases i <;> cases j <;> simp [rel,ih]
theorem rel_loopless (l : List Bool) : ∀ i : Vertex l, rel l i i=false := by
  induction l with
  | nil => intro i; exact PEmpty.elim i
  | cons b t ih =>
    intro i; cases i <;> simp [rel,ih]

def graph (l : List Bool) : SimpleGraph (Vertex l) where
  Adj i j := rel l i j=true
  symm := by intro i j h; rwa [rel_symm] at h
  loopless := ⟨fun i=>by simp [rel_loopless]⟩

instance (l : List Bool) : DecidableRel (graph l).Adj := fun _ _ => inferInstanceAs (Decidable (_=true))

def adjacency (l : List Bool) : Matrix (Vertex l) (Vertex l) ℝ := (graph l).adjMatrix ℝ

theorem adjacency_apply (l : List Bool) (i j : Vertex l) :
    adjacency l i j=if rel l i j then 1 else 0 := by
  simp [adjacency,SimpleGraph.adjMatrix,graph]

theorem adjacency_append (b : Bool) (l : List Bool) :
    adjacency (b::l)=ThresholdBorder.border (adjacency l) (if b then 1 else 0) (if b then 1 else 0) 0 := by
  apply Matrix.ext
  intro i j
  cases i <;> cases j <;> simp [adjacency_apply,ThresholdBorder.border,rel]

def FY (l : List Bool) : ℝ[X]×ℝ[X] :=
  ((adjacency l).charpoly, ((adjacency l)-ThresholdBorder.ones).charpoly)
theorem shifted_charmatrix (l : List Bool) (s : ℝ) :
    (adjacency l+s•ThresholdBorder.ones).charmatrix=(adjacency l).charmatrix-C s•ThresholdBorder.ones := by
  apply Matrix.ext
  intro i j
  simp [Matrix.charmatrix,ThresholdBorder.ones]
  ring
theorem graph_generalized (l : List Bool) (s : ℝ) :
    (adjacency l+s•ThresholdBorder.ones).charpoly=ThresholdRun.generalized (C s) (FY l) := by
  rw [Matrix.charpoly,shifted_charmatrix,sub_eq_add_neg,←neg_smul,ThresholdBorder.rank_one_affine]
  have hy : (((adjacency l)-ThresholdBorder.ones).charmatrix) =
      (adjacency l).charmatrix+ThresholdBorder.ones := by
    apply Matrix.ext
    intro i j
    simp [Matrix.charmatrix,ThresholdBorder.ones]
    ring
  unfold ThresholdRun.generalized FY
  rw [Matrix.charpoly,Matrix.charpoly,hy]
  ring
end
end ThresholdActual
namespace ThresholdActual
noncomputable section
open ThresholdBorder ThresholdRun
theorem charmatrix_append (b : Bool) (l : List Bool) :
    (adjacency (b::l)).charmatrix =
      border (adjacency l).charmatrix (if b then (-1:ℝ[X]) else 0) (if b then -1 else 0) X := by
  rw [adjacency_append]
  apply Matrix.ext
  intro i j
  cases i <;> cases j <;> cases b <;>
    simp [Matrix.charmatrix,border,Matrix.scalar_apply,Matrix.diagonal_apply,Sum.inl.injEq]

theorem y_charmatrix (l : List Bool) :
    ((adjacency l)-ones).charmatrix=(adjacency l).charmatrix+ones := by
  apply Matrix.ext
  intro i j
  simp [Matrix.charmatrix,ones]
  ring

theorem y_append (b : Bool) (l : List Bool) :
    ((adjacency (b::l))-ones).charmatrix =
      border ((adjacency l)-ones).charmatrix (if b then (0:ℝ[X]) else 1)
        (if b then 0 else 1) (X+1) := by
  rw [y_charmatrix,charmatrix_append,y_charmatrix]
  apply Matrix.ext
  intro i j
  cases i <;> cases j <;> cases b <;> simp [border,ones,Matrix.add_apply]

def bitUpdate (b : Bool) (v : ℝ[X]×ℝ[X]) : ℝ[X]×ℝ[X] :=
  if b then ((X+1)*v.1-v.2,(X+1)*v.2) else (X*v.1,X*v.2+v.1)

theorem FY_nil : FY []=(1,1) := by
  unfold FY Matrix.charpoly
  haveI : IsEmpty (Vertex []) := inferInstanceAs (IsEmpty PEmpty)
  simp [Matrix.det_isEmpty]

theorem FY_cons (b : Bool) (l : List Bool) : FY (b::l)=bitUpdate b (FY l) := by
  rcases b with _|_
  · unfold FY bitUpdate Matrix.charpoly
    simp only [Bool.false_eq_true,if_false]
    rw [charmatrix_append,y_append]
    simp only [Bool.false_eq_true,if_false]
    rw [border_zero,border_general,y_charmatrix]
    have hh : (adjacency l).charmatrix+ones+(((1:ℝ[X])*1)•ones) =
        (adjacency l).charmatrix+(2:ℝ[X])•ones := by
      apply Matrix.ext
      intro i j
      simp [ones]
      ring
    rw [hh,rank_one_affine]
    apply Prod.ext <;> simp <;> ring
  · unfold FY bitUpdate Matrix.charpoly
    simp only [if_true]
    rw [charmatrix_append,y_append]
    simp only [if_true]
    rw [border_general,border_zero,y_charmatrix]
    apply Prod.ext <;> simp
    all_goals ring
end
end ThresholdActual

namespace ThresholdActual
noncomputable section
open ThresholdRun
def scale (t : ℝ[X]) (v : ℝ[X]×ℝ[X]) : ℝ[X]×ℝ[X] := (t*v.1,t*v.2)
theorem scale_scale (t u : ℝ[X]) (v : ℝ[X]×ℝ[X]) : scale t (scale u v)=scale (t*u) v := by
  apply Prod.ext <;> simp [scale] <;> ring

theorem lo_scale (z l t : ℝ[X]) (v : ℝ[X]×ℝ[X]) : lo z l (scale t v)=scale t (lo z l v) := by
  apply Prod.ext <;> simp [lo,scale] <;> ring
theorem hi_scale (z l t : ℝ[X]) (v : ℝ[X]×ℝ[X]) : hi z l (scale t v)=scale t (hi z l v) := by
  apply Prod.ext <;> simp [hi,scale] <;> ring
theorem generalized_scale (s t : ℝ[X]) (v : ℝ[X]×ℝ[X]) : generalized s (scale t v)=t*generalized s v := by
  unfold generalized scale
  ring
theorem zero_run (n : ℕ) (l : List Bool) :
    FY (List.replicate (n+1) false++l)=scale (X^n) (lo X (C ((n+1:ℕ):ℝ)) (FY l)) := by
  induction n with
  | zero =>
    simp [List.replicate_succ,FY_cons,bitUpdate,scale,lo]
  | succ n ih =>
    rw [show n+1+1=n+1+1 by rfl,List.replicate_succ,List.cons_append,FY_cons,ih]
    apply Prod.ext <;> simp [bitUpdate,scale,lo,pow_succ,Nat.cast_add] <;> ring
theorem one_run (n : ℕ) (l : List Bool) :
    FY (List.replicate (n+1) true++l)=scale ((X+1)^n) (hi X (C ((n+1:ℕ):ℝ)) (FY l)) := by
  induction n with
  | zero =>
    simp [List.replicate_succ,FY_cons,bitUpdate,scale,hi]
  | succ n ih =>
    rw [List.replicate_succ,List.cons_append,FY_cons,ih]
    apply Prod.ext <;> simp [bitUpdate,scale,hi,pow_succ,Nat.cast_add] <;> ring

theorem positive_zero_run (n : ℕ) (hn : 0<n) (l : List Bool) :
    FY (List.replicate n false++l)=scale (X^(n-1)) (lo X (C (n:ℝ)) (FY l)) := by
  obtain ⟨m,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.ne_of_gt hn)
  simpa using zero_run m l
theorem positive_one_run (n : ℕ) (hn : 0<n) (l : List Bool) :
    FY (List.replicate n true++l)=scale ((X+1)^(n-1)) (hi X (C (n:ℝ)) (FY l)) := by
  obtain ⟨m,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.ne_of_gt hn)
  simpa using one_run m l

def fourBits (a b c d : ℕ) :=
  List.replicate d true ++ (List.replicate c false ++ (List.replicate b true ++ (List.replicate a false ++ [])))

theorem actual_four (a b c d : ℕ) (s : ℝ)
    (ha : 0<a) (hb : 0<b) (hc : 0<c) (hd : 0<d) :
    (adjacency (fourBits a b c d)+s•ThresholdBorder.ones).charpoly=fullPoly a b c d s := by
  rw [graph_generalized]
  unfold fourBits
  rw [positive_one_run d hd,positive_zero_run c hc,positive_one_run b hb,positive_zero_run a ha,FY_nil]
  simp only [lo_scale,hi_scale,scale_scale,generalized_scale]
  unfold fullPoly poly four pair
  have hz : c-1+(a-1)=a+c-2 := by omega
  have ho : d-1+(b-1)=b+d-2 := by omega
  have he : (X+1:ℝ[X])^(d-1)*(X^(c-1)*((X+1)^(b-1)*X^(a-1))) =
    X^(a+c-2)*(X+1)^(b+d-2) := by
    rw [←hz,←ho,pow_add,pow_add]
    ring
  rw [he]

end
end ThresholdActual

namespace ThresholdActual
noncomputable section
def universal (l : List Bool) (v : Vertex l) : Prop := ∀ w : Vertex l, w≠v → rel l v w=true

theorem universal_true_left (l : List Bool) (v : Vertex l) :
    universal (true::l) (Sum.inl v) ↔ universal l v := by
  constructor
  · intro h w hw
    exact h (Sum.inl w) (fun e=>hw (Sum.inl.inj e))
  · intro h w hw
    cases w with
    | inl w => exact h w (fun e=>hw (congrArg Sum.inl e))
    | inr w => rfl

theorem universal_true_right (l : List Bool) : universal (true::l) (Sum.inr ()) := by
  intro w hw
  cases w with
  | inl w => rfl
  | inr w => exact (hw (by cases w; rfl)).elim

def universalEquiv (l : List Bool) :
    {v : Vertex (true::l) // universal (true::l) v} ≃ ({v : Vertex l // universal l v}⊕Unit) where
  toFun x := by
    rcases x with ⟨v,hv⟩
    cases v with
    | inl v => exact Sum.inl ⟨v,(universal_true_left l v).mp hv⟩
    | inr v => exact Sum.inr v
  invFun x := by
    cases x with
    | inl v => exact ⟨Sum.inl v.1,(universal_true_left l v.1).mpr v.2⟩
    | inr v => exact ⟨Sum.inr v,by cases v; exact universal_true_right l⟩
  left_inv x := by
    rcases x with ⟨v,hv⟩
    cases v <;> rfl
  right_inv x := by cases x <;> rfl

noncomputable def uniCount (l : List Bool) : ℕ := by
  classical
  exact Fintype.card {v : Vertex l // universal l v}

theorem uni_true (l : List Bool) : uniCount (true::l)=uniCount l+1 := by
  classical
  unfold uniCount
  rw [Fintype.card_congr (universalEquiv l),Fintype.card_sum,Fintype.card_unit]

theorem uni_false (l : List Bool) (h : Nonempty (Vertex l)) : uniCount (false::l)=0 := by
  classical
  unfold uniCount
  apply Fintype.card_eq_zero_iff.mpr
  refine ⟨?_⟩
  intro v
  obtain ⟨v,hv⟩ := v
  cases v with
  | inl v =>
    have hh := hv (Sum.inr ()) (by simp)
    cases hh
  | inr v =>
    obtain ⟨w⟩ := h
    have hh := hv (Sum.inl w) (by simp)
    cases hh

theorem tail_nonempty (b : Bool) (l : List Bool) : Nonempty (Vertex (b::l)) := ⟨Sum.inr ()⟩
theorem uni_prefix (n : ℕ) (l : List Bool) :
    uniCount (List.replicate n true++l)=n+uniCount l := by
  induction n with
  | zero => simp
  | succ n ih => rw [List.replicate_succ,List.cons_append,uni_true,ih]; omega

theorem uni_iso (l m : List Bool) (e : graph l ≃g graph m) : uniCount l=uniCount m := by
  classical
  unfold uniCount
  apply Fintype.card_congr
  refine e.toEquiv.subtypeEquiv (fun v=>?_ )
  constructor
  · intro hv w hw
    have he : e.symm w≠v := by intro h; apply hw; simpa using congrArg e h
    have hh : (graph l).Adj v (e.symm w) := hv (e.symm w) he
    have hh' := (e.map_rel_iff).mpr hh
    have hew : e (e.symm w)=w := e.apply_symm_apply w
    rw [hew] at hh'
    exact hh'
  · intro hv w hw
    have he : e w≠e v := fun h=>hw (e.injective h)
    exact (e.map_rel_iff).mp (hv (e w) he)

theorem uni_four (a b c d : ℕ) (hb : 0<b) (hc : 0<c) :
    uniCount (fourBits a b c d)=d := by
  unfold fourBits
  rw [uni_prefix]
  obtain ⟨c',rfl⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.ne_of_gt hc)
  rw [List.replicate_succ,List.cons_append,uni_false]
  · simp
  · cases c' with
    | zero =>
      obtain ⟨b',rfl⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.ne_of_gt hb)
      simp only [List.replicate_zero,List.nil_append,List.replicate_succ,List.cons_append]
      exact tail_nonempty _ _
    | succ c' =>
      simp only [List.replicate_succ,List.cons_append]
      exact tail_nonempty _ _
end
end ThresholdActual
namespace ThresholdActual
open ThresholdRun ThresholdBorder
theorem actual_four_iff (a b c d A B C' D : ℕ) (s : ℝ)
    (ha : 2≤a) (hA : 2≤A) (hb : 1≤b) (hc : 1≤c) (hd : 1≤d)
    (hB : 1≤B) (hC : 1≤C') (hD : 1≤D)
    (hs1 : s≠ -1) (hs2 : s≠ -(1/2)) :
    (adjacency (fourBits a b c d)+s•ones).charpoly =
      (adjacency (fourBits A B C' D)+s•ones).charpoly ↔
    (a=A ∧ b=B ∧ c=C' ∧ d=D) ∨
    (b≠B ∧ b+d=B+D ∧ ∃ r : ℝ, 0<r ∧ (c:ℝ)=r*B ∧ (C':ℝ)=r*b ∧ (a:ℝ)=r*D+1 ∧ (A:ℝ)=r*d+1 ∧ s*(r-1)=1) := by
  rw [actual_four a b c d s (by omega) (by omega) (by omega) (by omega),
    actual_four A B C' D s (by omega) (by omega) (by omega) (by omega)]
  exact full_complete a b c d A B C' D s ha hA hb hc hd hB hC hD hs1 hs2

theorem exterior_family (p q k : ℕ) (hp : 0<p) (hq : 0<q) (hneq : p≠q) (hk : 2≤k) :
    let s : ℝ := (q:ℝ)/((p:ℝ)-q)
    let l := fourBits (k*p+1) (k*q) p q
    let m := fourBits (p+1) q (k*p) (k*q)
    (adjacency l+s•ones).charpoly=(adjacency m+s•ones).charpoly ∧
      ¬Nonempty (graph l ≃g graph m) := by
  dsimp only
  have hp' : (0:ℝ)<p := by exact_mod_cast hp
  have hq' : (0:ℝ)<q := by exact_mod_cast hq
  have hneq' : (p:ℝ)≠q := by exact_mod_cast hneq
  let s : ℝ := (q:ℝ)/((p:ℝ)-q)
  let r : ℝ := (p:ℝ)/q
  have hr : 0<r := div_pos hp' hq'
  have hs : s*(r-1)=1 := by
    dsimp [s,r]
    field_simp [sub_ne_zero.mpr hneq',ne_of_gt hq']
  have hs1 : s≠ -1 := by
    intro he
    rw [he] at hs
    linarith
  have hs2 : s≠ -(1/2) := by
    intro he
    rw [he] at hs
    linarith
  have hkp : 0<k*p := Nat.mul_pos (by omega) hp
  have hkq : 0<k*q := Nat.mul_pos (by omega) hq
  have hgt : q<k*q := by
    calc q=1*q := by simp
         _<k*q := Nat.mul_lt_mul_of_pos_right (by omega) hq
  constructor
  · apply (actual_four_iff (k*p+1) (k*q) p q (p+1) q (k*p) (k*q) s
      (by omega) (by omega) (by omega) (by omega) (by omega) (by omega) (by omega) (by omega) hs1 hs2).mpr
    right
    refine ⟨by omega,by omega,r,hr,?_,?_,?_,?_,hs⟩ <;> push_cast <;> dsimp [r] <;> field_simp
  · rintro ⟨e⟩
    have hh := uni_iso _ _ e
    rw [uni_four _ _ _ _ hkq hp,uni_four _ _ _ _ hq hkp] at hh
    omega
end ThresholdActual
namespace ThresholdActual
open ThresholdRun ThresholdBorder
noncomputable section
def positivePairBits (a b : ℕ) (l : List Bool) :=
  List.replicate b true++(List.replicate a false++l)
theorem positive_pair_run (a b : ℕ) (ha : 0<a) (hb : 0<b) (l : List Bool) :
    FY (positivePairBits a b l)=scale (X^(a-1)*(X+1)^(b-1)) (pair X (C (a:ℝ)) (C (b:ℝ)) (FY l)) := by
  unfold positivePairBits pair
  rw [positive_one_run b hb,positive_zero_run a ha,hi_scale,scale_scale,mul_comm ((X+1)^(b-1))]

def innerBitsG (R : ℕ) :=
  positivePairBits (R+1) (R*(R+1)) (positivePairBits (R+1) R (positivePairBits (R+1) (2*R) []))
def innerBitsH (R : ℕ) :=
  positivePairBits 1 R (positivePairBits (R+1) (R*(R+1)) (positivePairBits (2*R) R (positivePairBits 1 R [])))

theorem innerG_FY (R : ℕ) (hR : 0<R) :
    FY (innerBitsG R)=scale (X^(3*R)*(X+1)^(R*R+4*R-3)) (innerG X (C (R:ℝ))) := by
  have hmul : 0<R*(R+1) := Nat.mul_pos hR (by omega)
  unfold innerBitsG innerG pair
  rw [positive_pair_run _ _ (by omega) hmul,positive_pair_run _ _ (by omega) hR,
    positive_pair_run _ _ (by omega) (by omega),FY_nil]
  unfold pair
  simp only [lo_scale,hi_scale,scale_scale]
  have he : (X:ℝ[X])^(R+1-1)*(X+1)^(R*(R+1)-1)*
      (X^(R+1-1)*(X+1)^(R-1)*(X^(R+1-1)*(X+1)^(2*R-1)))=
      X^(3*R)*(X+1)^(R*R+4*R-3) := by
    have hZ : (R+1-1)+(R+1-1)+(R+1-1)=3*R := by omega
    have hO : (R*(R+1)-1)+(R-1)+(2*R-1)=R*R+4*R-3 := by
      rw [Nat.mul_add,Nat.mul_one] at *
      omega
    rw [←hZ,←hO,pow_add,pow_add,pow_add,pow_add]
    ring
  rw [he]
  push_cast
  simp [C_ofNat]

theorem innerH_FY (R : ℕ) (hR : 1<R) :
    FY (innerBitsH R)=scale (X^(3*R-1)*(X+1)^(R*R+4*R-4)) (innerH X (C (R:ℝ))) := by
  have hmul : 0<R*(R+1) := Nat.mul_pos (by omega) (by omega)
  unfold innerBitsH innerH pair
  rw [positive_pair_run _ _ (by omega) (by omega),positive_pair_run _ _ (by omega) hmul,
    positive_pair_run _ _ (by omega) (by omega),positive_pair_run _ _ (by omega) (by omega),FY_nil]
  unfold pair
  simp only [lo_scale,hi_scale,scale_scale]
  have he : (X:ℝ[X])^(1-1)*(X+1)^(R-1)*
      (X^(R+1-1)*(X+1)^(R*(R+1)-1)*(X^(2*R-1)*(X+1)^(R-1)*(X^(1-1)*(X+1)^(R-1))))=
      X^(3*R-1)*(X+1)^(R*R+4*R-4) := by
    have hZ : (1-1)+(R+1-1)+(2*R-1)+(1-1)=3*R-1 := by omega
    have hO : (R-1)+(R*(R+1)-1)+(R-1)+(R-1)=R*R+4*R-4 := by
      rw [Nat.mul_add,Nat.mul_one] at *
      omega
    rw [←hZ,←hO]
    simp only [pow_add]
    ring
  rw [he]
  push_cast
  simp [C_ofNat]

theorem generalized_interior (r : ℝ) (hr : r≠ -1) (v : ℝ[X]×ℝ[X]) :
    C (r+1)*generalized (C (-r/(r+1))) v=v.1+C r*v.2 := by
  have h : r+1≠0 := by intro h; apply hr; linarith
  have he : (r+1)*(1+(-r/(r+1)))=1 := by field_simp; ring
  have he' : (r+1)*(-r/(r+1))=-r := by field_simp
  have hC : C (r+1)*(1+C (-r/(r+1)))=1 := by
    simpa only [map_mul,map_add,map_one] using congrArg C he
  have hC' : C (r+1)*C (-r/(r+1))= -C r := by
    simpa only [map_mul,map_neg] using congrArg C he'
  unfold generalized
  rw [mul_sub,←mul_assoc,←mul_assoc,hC,hC']
  ring

theorem interior_graph_cospectral (R : ℕ) (hR : 2≤R) :
    let s : ℝ := -(R:ℝ)/(R+1)
    (adjacency (innerBitsG R)+s•ones).charpoly=(adjacency (innerBitsH R)+s•ones).charpoly := by
  dsimp only
  rw [graph_generalized,graph_generalized,innerG_FY R (by omega),innerH_FY R (by omega)]
  simp only [generalized_scale]
  have hR' : (0:ℝ)<R := by exact_mod_cast (show 0<R by omega)
  apply mul_left_cancel₀ (a:=C ((R:ℝ)+1)) (by exact C_ne_zero.mpr (by linarith))
  rw [mul_left_comm (C _),mul_left_comm (C _),generalized_interior _ (by linarith),generalized_interior _ (by linarith),
    interior_symbolic]
  have hZ : 3*R=(3*R-1)+1 := by omega
  have hO : R*R+4*R-3=(R*R+4*R-4)+1 := by omega
  nth_rw 1 [hZ]
  nth_rw 1 [hO]
  rw [pow_succ,pow_succ]
  ring
end
end ThresholdActual
namespace ThresholdActual
open ThresholdBorder
theorem positive_pair_nonempty (a b : ℕ) (hb : 0<b) (l : List Bool) :
    Nonempty (Vertex (positivePairBits a b l)) := by
  unfold positivePairBits
  obtain ⟨m,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.ne_of_gt hb)
  simp only [List.replicate_succ,List.cons_append]
  exact tail_nonempty _ _

theorem uni_pair (a b : ℕ) (ha : 0<a) (l : List Bool) (hl : Nonempty (Vertex l)) :
    uniCount (positivePairBits a b l)=b := by
  unfold positivePairBits
  rw [uni_prefix]
  obtain ⟨m,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.ne_of_gt ha)
  rw [List.replicate_succ,List.cons_append,uni_false]
  · simp
  · cases m with
    | zero => simpa using hl
    | succ m =>
      simp only [List.replicate_succ,List.cons_append]
      exact tail_nonempty _ _

theorem interior_graph_distinct (R : ℕ) (hR : 2≤R) :
    ¬Nonempty (graph (innerBitsG R) ≃g graph (innerBitsH R)) := by
  rintro ⟨e⟩
  have hh := uni_iso _ _ e
  unfold innerBitsG innerBitsH at hh
  rw [uni_pair _ _ (by omega) _ (positive_pair_nonempty _ _ (by omega) _),
      uni_pair _ _ (by omega) _ (positive_pair_nonempty _ _ (Nat.mul_pos (by omega) (by omega)) _)] at hh
  have he : R<R*(R+1) := by
    calc R=R*1 := by simp
         _<R*(R+1) := Nat.mul_lt_mul_of_pos_left (by omega) (by omega)
  omega

theorem all_interior_family (R : ℕ) (hR : 2≤R) :
    let s : ℝ := -(R:ℝ)/(R+1)
    (adjacency (innerBitsG R)+s•ones).charpoly=(adjacency (innerBitsH R)+s•ones).charpoly ∧
    ¬Nonempty (graph (innerBitsG R) ≃g graph (innerBitsH R)) :=
  ⟨interior_graph_cospectral R hR,interior_graph_distinct R hR⟩
end ThresholdActual
namespace ThresholdActual
theorem vertex_card (l : List Bool) : Fintype.card (Vertex l)=l.length := by
  induction l with
  | nil => simp [Vertex]
  | cons b l ih =>
    change Fintype.card (Vertex l ⊕ Unit)=_
    rw [Fintype.card_sum,Fintype.card_unit,ih,List.length_cons]

theorem true_connected (l : List Bool) : (graph (true::l)).Connected := by
  rw [SimpleGraph.connected_iff_exists_forall_reachable]
  refine ⟨Sum.inr (),?_⟩
  intro w
  cases w with
  | inl v => exact SimpleGraph.Adj.reachable (show (graph (true::l)).Adj (Sum.inr ()) (Sum.inl v) from rfl)
  | inr v =>
    cases v
    exact SimpleGraph.Reachable.refl _

theorem four_connected (a b c d : ℕ) (hd : 0<d) : (graph (fourBits a b c d)).Connected := by
  unfold fourBits
  obtain ⟨m,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.ne_of_gt hd)
  simp only [List.replicate_succ,List.cons_append]
  exact true_connected _
theorem pair_connected (a b : ℕ) (hb : 0<b) (l : List Bool) : (graph (positivePairBits a b l)).Connected := by
  unfold positivePairBits
  obtain ⟨m,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.ne_of_gt hb)
  simp only [List.replicate_succ,List.cons_append]
  exact true_connected _

theorem four_order (a b c d : ℕ) : Fintype.card (Vertex (fourBits a b c d))=a+b+c+d := by
  rw [vertex_card]
  simp [fourBits]
  omega
theorem interior_order (R : ℕ) :
    Fintype.card (Vertex (innerBitsG R))=R*R+7*R+3 ∧
    Fintype.card (Vertex (innerBitsH R))=R*R+7*R+3 := by
  rw [vertex_card,vertex_card]
  simp [innerBitsG,innerBitsH,positivePairBits,Nat.mul_add]
  omega

end ThresholdActual
namespace ThresholdActual
open ThresholdRun ThresholdBorder
theorem exterior_all_rational (s : ℚ) (hs : s< -1 ∨ 0<s) :
    ∃ p q : ℕ, 0<p ∧ 0<q ∧ p≠q ∧ ∀ k : ℕ, 2≤k →
      let l := fourBits (k*p+1) (k*q) p q
      let m := fourBits (p+1) q (k*p) (k*q)
      (graph l).Connected ∧ (graph m).Connected ∧
      (adjacency l+(s:ℝ)•ones).charpoly=(adjacency m+(s:ℝ)•ones).charpoly ∧
      ¬Nonempty (graph l ≃g graph m) ∧
      Fintype.card (Vertex l)=1+(k+1)*(p+q) ∧ Fintype.card (Vertex m)=1+(k+1)*(p+q) := by
  obtain ⟨p,q,hp,hq,hneq,hs'⟩ := rational_exterior_representation s hs
  refine ⟨p,q,hp,hq,hneq,?_⟩
  intro k hk
  dsimp only
  have hkq : 0<k*q := Nat.mul_pos (by omega) hq
  have he := exterior_family p q k hp hq hneq hk
  dsimp only at he
  rw [←hs'] at he
  refine ⟨four_connected _ _ _ _ hq,four_connected _ _ _ _ hkq,he.1,he.2,?_,?_⟩
  · rw [four_order]; ring
  · rw [four_order]; ring

theorem interior_complete_connected (R : ℕ) (hR : 2≤R) :
    let s : ℝ := -(R:ℝ)/(R+1)
    (graph (innerBitsG R)).Connected ∧ (graph (innerBitsH R)).Connected ∧
    (adjacency (innerBitsG R)+s•ones).charpoly=(adjacency (innerBitsH R)+s•ones).charpoly ∧
    ¬Nonempty (graph (innerBitsG R) ≃g graph (innerBitsH R)) ∧
    Fintype.card (Vertex (innerBitsG R))=R*R+7*R+3 ∧
    Fintype.card (Vertex (innerBitsH R))=R*R+7*R+3 := by
  dsimp only
  have hmul : 0<R*(R+1) := Nat.mul_pos (by omega) (by omega)
  exact ⟨pair_connected _ _ hmul _,pair_connected _ _ (by omega) _,interior_graph_cospectral R hR,
      interior_graph_distinct R hR,(interior_order R).1,(interior_order R).2⟩

theorem genuine_four_no_interior (a b c d A B C' D : ℕ) (s : ℝ)
    (ha : 2≤a) (hA : 2≤A) (hb : 1≤b) (hc : 1≤c) (hd : 1≤d)
    (hB : 1≤B) (hC : 1≤C') (hD : 1≤D)
    (hslo : -1<s) (hshi : s<0) (hs2 : s≠ -(1/2))
    (h : (adjacency (fourBits a b c d)+s•ones).charpoly =
      (adjacency (fourBits A B C' D)+s•ones).charpoly) :
    a=A ∧ b=B ∧ c=C' ∧ d=D := by
  have hh := (actual_four_iff a b c d A B C' D s ha hA hb hc hd hB hC hD (by linarith) hs2).mp h
  rcases hh with hsame|⟨_,_,r,hr,_,_,_,_,hs⟩
  · exact hsame
  · rcases positive_r_exterior r s hr hs with hlo|hhi <;> linarith
end ThresholdActual
namespace ThresholdActual
open ThresholdRun ThresholdBorder
theorem actual_four_rational_iff (a b c d A B C' D : ℕ) (s : ℝ)
    (ha : 2≤a) (hA : 2≤A) (hb : 1≤b) (hc : 1≤c) (hd : 1≤d)
    (hB : 1≤B) (hC : 1≤C') (hD : 1≤D)
    (hs1 : s≠ -1) (hs2 : s≠ -(1/2)) :
    (adjacency (fourBits a b c d)+s•ones).charpoly =
      (adjacency (fourBits A B C' D)+s•ones).charpoly ↔
    (a=A ∧ b=B ∧ c=C' ∧ d=D) ∨
    (b≠B ∧ b+d=B+D ∧ ∃ r : ℚ, 0<r ∧ r≠1 ∧ (c:ℝ)=(r:ℝ)*B ∧
      (C':ℝ)=(r:ℝ)*b ∧ (a:ℝ)=(r:ℝ)*D+1 ∧ (A:ℝ)=(r:ℝ)*d+1 ∧ s=1/((r:ℝ)-1)) := by
  rw [actual_four_iff a b c d A B C' D s ha hA hb hc hd hB hC hD hs1 hs2]
  constructor
  · rintro (h|⟨hne,ho,r,hr,hcr,hCr,har,hAr,hs⟩)
    · exact Or.inl h
    · obtain ⟨q,hq,hqr,hq1⟩ := rationalize_parameter c B s r (by omega) hr hcr hs
      right
      refine ⟨hne,ho,q,hq,hq1,?_,?_,?_,?_,?_⟩
      · rwa [hqr]
      · rwa [hqr]
      · rwa [hqr]
      · rwa [hqr]
      · rw [hqr]
        apply (eq_div_iff (show r-1≠0 from by intro h; rw [h,mul_zero] at hs; norm_num at hs)).mpr
        exact hs
  · rintro (h|⟨hne,ho,q,hq,hq1,hcr,hCr,har,hAr,hs⟩)
    · exact Or.inl h
    · right
      refine ⟨hne,ho,(q:ℝ),by exact_mod_cast hq,hcr,hCr,har,hAr,?_⟩
      have hq1' : (q:ℝ)≠1 := by exact_mod_cast hq1
      rw [hs]
      field_simp [sub_ne_zero.mpr hq1']
end ThresholdActual

#print axioms ThresholdBorder.border_row
#print axioms ThresholdBorder.border_add
#print axioms ThresholdBorder.border_smul
#print axioms ThresholdBorder.border_zero
#print axioms ThresholdBorder.border_one
#print axioms ThresholdBorder.border_general
#print axioms ThresholdBorder.rank_one_affine
#print axioms ThresholdActual.rel_symm
#print axioms ThresholdActual.rel_loopless
#print axioms ThresholdActual.adjacency_apply
#print axioms ThresholdActual.adjacency_append
#print axioms ThresholdActual.shifted_charmatrix
#print axioms ThresholdActual.graph_generalized
#print axioms ThresholdActual.charmatrix_append
#print axioms ThresholdActual.y_charmatrix
#print axioms ThresholdActual.y_append
#print axioms ThresholdActual.FY_nil
#print axioms ThresholdActual.FY_cons
#print axioms ThresholdActual.scale_scale
#print axioms ThresholdActual.lo_scale
#print axioms ThresholdActual.hi_scale
#print axioms ThresholdActual.generalized_scale
#print axioms ThresholdActual.zero_run
#print axioms ThresholdActual.one_run
#print axioms ThresholdActual.positive_zero_run
#print axioms ThresholdActual.positive_one_run
#print axioms ThresholdActual.actual_four
#print axioms ThresholdActual.universal_true_left
#print axioms ThresholdActual.universal_true_right
#print axioms ThresholdActual.uni_true
#print axioms ThresholdActual.uni_false
#print axioms ThresholdActual.tail_nonempty
#print axioms ThresholdActual.uni_prefix
#print axioms ThresholdActual.uni_iso
#print axioms ThresholdActual.uni_four
#print axioms ThresholdActual.actual_four_iff
#print axioms ThresholdActual.exterior_family
#print axioms ThresholdActual.positive_pair_run
#print axioms ThresholdActual.innerG_FY
#print axioms ThresholdActual.innerH_FY
#print axioms ThresholdActual.generalized_interior
#print axioms ThresholdActual.interior_graph_cospectral
#print axioms ThresholdActual.positive_pair_nonempty
#print axioms ThresholdActual.uni_pair
#print axioms ThresholdActual.interior_graph_distinct
#print axioms ThresholdActual.all_interior_family
#print axioms ThresholdActual.vertex_card
#print axioms ThresholdActual.true_connected
#print axioms ThresholdActual.four_connected
#print axioms ThresholdActual.pair_connected
#print axioms ThresholdActual.four_order
#print axioms ThresholdActual.interior_order
#print axioms ThresholdActual.exterior_all_rational
#print axioms ThresholdActual.interior_complete_connected
#print axioms ThresholdActual.genuine_four_no_interior
#print axioms ThresholdActual.actual_four_rational_iff
