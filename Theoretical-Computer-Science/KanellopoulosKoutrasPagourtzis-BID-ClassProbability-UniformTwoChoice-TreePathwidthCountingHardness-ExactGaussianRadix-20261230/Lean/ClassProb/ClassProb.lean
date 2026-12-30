import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.Algebra.Polynomial.Eval.Coeff
import Mathlib.Algebra.MvPolynomial.Eval
import Mathlib.Algebra.MvPolynomial.CommRing
import Mathlib.Tactic
open scoped BigOperators
namespace ClassProb

structure CapFlow (l : ℕ) where
  spine : Fin (l+1) → ℕ
  link : Fin l → ℕ
  exit : Fin l → ℕ
  entry : Fin l → ℕ

def legal {l : ℕ} (F : CapFlow l) : Prop :=
  (∀ j, F.spine j ≤ 1) ∧ (∀ j, F.link j ≤ 1) ∧
  (∀ j, F.exit j ≤ 1) ∧ (∀ j, F.entry j ≤ 1) ∧
  ∀ j, 2*F.spine j.castSucc = F.link j + F.exit j ∧
    F.link j + F.entry j = 2*F.spine j.succ

def constFlow (l b : ℕ) : CapFlow l := ⟨fun _=>b,fun _=>b,fun _=>b,fun _=>b⟩

theorem local_cap_two {a b c d e : ℕ}
    (_ha:a≤1) (hb:b≤1) (hc:c≤1) (hd:d≤1) (_he:e≤1)
    (h1:2*a=b+c) (h2:b+d=2*e) :
    a=b ∧ a=c ∧ a=d ∧ a=e := by omega

theorem legal_local {l : ℕ} {F : CapFlow l} (h:legal F) (j:Fin l) :
    F.spine j.castSucc=F.link j ∧ F.spine j.castSucc=F.exit j ∧
    F.spine j.castSucc=F.entry j ∧ F.spine j.castSucc=F.spine j.succ := by
  exact local_cap_two (h.1 _) (h.2.1 _) (h.2.2.1 _) (h.2.2.2.1 _) (h.1 _)
    ((h.2.2.2.2 j).1) ((h.2.2.2.2 j).2)

theorem legal_spine_constant {l : ℕ} {F : CapFlow l} (h:legal F) (i:Fin (l+1)) :
    F.spine i=F.spine 0 := by
  induction i using Fin.induction with
  | zero => rfl
  | succ j ih =>
    exact ((legal_local h j).2.2.2).symm.trans ih

theorem legal_constant {l : ℕ} {F : CapFlow l} (h:legal F) :
    F = constFlow l (F.spine 0) := by
  cases F with
  | mk a b c d =>
    congr 1
    · exact funext (legal_spine_constant h)
    · funext i
      exact (legal_local h i).1.symm.trans (legal_spine_constant h i.castSucc)
    · funext i
      exact (legal_local h i).2.1.symm.trans (legal_spine_constant h i.castSucc)
    · funext i
      exact (legal_local h i).2.2.1.symm.trans (legal_spine_constant h i.castSucc)

theorem const_legal (l b : ℕ) (hb:b≤1) : legal (constFlow l b) := by
  unfold legal constFlow
  simp only
  grind

theorem legal_iff_two {l : ℕ} (F : CapFlow l) :
    legal F ↔ F=constFlow l 0 ∨ F=constFlow l 1 := by
  constructor
  · intro h
    have hb:=h.1 0
    have ht := legal_constant h
    rcases (show F.spine 0=0 ∨ F.spine 0=1 by omega) with h0|h1
    · left; rwa [h0] at ht
    · right; rwa [h1] at ht
  · rintro (rfl|rfl) <;> apply const_legal <;> omega

def outMass {l : ℕ} (F:CapFlow l) : ℕ := 2*F.spine 0+∑ i,F.entry i
def inMass {l : ℕ} (F:CapFlow l) : ℕ := 2*F.spine (Fin.last l)+∑ i,F.exit i

theorem const_endpoints (l b : ℕ) :
    outMass (constFlow l b)=(l+2)*b ∧ inMass (constFlow l b)=(l+2)*b := by
  simp [outMass,inMass,constFlow,add_mul,Nat.add_comm]

theorem cap_flow_exact {l : ℕ} (F:CapFlow l) (h:legal F) :
    ∃! b : ℕ, b≤1 ∧ outMass F=(l+2)*b ∧ inMass F=(l+2)*b ∧
       F=constFlow l b := by
  have hf := legal_constant h
  refine ⟨F.spine 0,⟨h.1 0,?_,?_,hf⟩,?_⟩
  · nth_rw 1 [hf]
    exact (const_endpoints l _).1
  · nth_rw 1 [hf]
    exact (const_endpoints l _).2
  · intro b hb
    exact (congrArg (fun G : CapFlow l => G.spine 0) hb.2.2.2).symm

section World
variable {E V : Type*} [Fintype E] [Fintype V] [DecidableEq V]

def world (tail head : E → V) (flow : E → Bool) : E → V :=
  fun e => if flow e then head e else tail e

def allowedWorld (tail head : E → V) (w : E → V) : Prop :=
  ∀ e, w e=tail e ∨ w e=head e

omit [Fintype E] [Fintype V] [DecidableEq V] in
theorem world_allowed (tail head : E → V) (flow : E → Bool) :
    allowedWorld tail head (world tail head flow) := by
  intro e
  cases h:flow e <;> simp [world,h]

def toFlow (head : E → V) (w : E → V) : E → Bool := fun e => decide (w e=head e)

omit [Fintype E] [Fintype V] in
theorem world_reconstruct {tail head : E → V} {w : E → V}
    (h:allowedWorld tail head w) : world tail head (toFlow head w)=w := by
  funext e
  rcases h e with hw|hw
  · simp [world,toFlow,hw]
    intro he
    exact he.symm
  · simp [world,toFlow,hw]

omit [Fintype E] [Fintype V] in
theorem flow_reconstruct {tail head : E → V}
    (h:∀e,tail e≠head e) (f:E→Bool) : toFlow head (world tail head f)=f := by
  funext e
  cases he:f e <;> simp [world,toFlow,he,h e]

def worldEquiv (tail head : E→V) (h:∀e,tail e≠head e) :
    (E→Bool) ≃ {w:E→V // allowedWorld tail head w} where
  toFun f := ⟨world tail head f,world_allowed tail head f⟩
  invFun w := toFlow head w.1
  left_inv := flow_reconstruct h
  right_inv w := Subtype.ext (world_reconstruct (w:=w.1) w.2)

def occupancy (w:E→V) (v:V) : ℤ := ∑e, if w e=v then 1 else 0
def outDegree (tail:E→V) (v:V) : ℤ := ∑e, if tail e=v then 1 else 0
def divergence (tail head:E→V) (f:E→Bool) (v:V) : ℤ :=
  ∑e, if f e then ((if tail e=v then 1 else 0)-(if head e=v then 1 else 0)) else 0

omit [Fintype V] in
theorem occupancy_identity (tail head:E→V) (f:E→Bool) (v:V) :
    occupancy (world tail head f) v = outDegree tail v - divergence tail head f v := by
  unfold occupancy outDegree divergence
  rw [← Finset.sum_sub_distrib]
  apply Finset.sum_congr rfl
  intro e _
  cases h:f e <;> simp [world,h]

theorem divergence_total (tail head:E→V) (f:E→Bool) :
    ∑ v, divergence tail head f v=0 := by
  unfold divergence
  rw [Finset.sum_comm]
  apply Finset.sum_eq_zero
  intro e _
  cases h:f e
  · simp
  · simp only [ite_true,Finset.sum_sub_distrib]
    simp

theorem occupancy_total (w:E→V) : ∑v,occupancy w v=Fintype.card E := by
  unfold occupancy
  rw [Finset.sum_comm]
  simp

omit [Fintype V] in
theorem occupancy_iff_flow (tail head:E→V) (f:E→Bool) (d:V→ℤ) :
    (∀v, occupancy (world tail head f) v=outDegree tail v-d v) ↔
    (∀v, divergence tail head f v=d v) := by
  constructor
  · intro h v
    have e:=h v
    rw [occupancy_identity] at e
    omega
  · intro h v
    rw [occupancy_identity,h]

def constrainedWorldEquiv (tail head:E→V) (h:∀e,tail e≠head e) (d:V→ℤ) :
    {f:E→Bool // ∀v, divergence tail head f v=d v} ≃
    {w:E→V // allowedWorld tail head w ∧ ∀v,occupancy w v=outDegree tail v-d v} where
  toFun f := ⟨world tail head f,world_allowed tail head f,
    (occupancy_iff_flow tail head f d).mpr f.2⟩
  invFun w := ⟨toFlow head w, (occupancy_iff_flow tail head _ d).mp
    (by rw [world_reconstruct w.2.1]; exact w.2.2)⟩
  left_inv f := Subtype.ext (flow_reconstruct h f.1)
  right_inv w := Subtype.ext (world_reconstruct w.2.1)

end World
section Gaussian
open Polynomial
variable {A : Type*} [CommRing A]

noncomputable def plusQ : Polynomial A := 2*(1+X^2)+X
noncomputable def minusQ : Polynomial A := 2*(1+X^2)-X

theorem imaginary_plus (i:A) (hi:i*i=-1) : plusQ.eval i=i := by
  simp [plusQ,pow_two,hi]

theorem imaginary_minus (i:A) (hi:i*i=-1) : minusQ.eval i=-i := by
  simp [minusQ,pow_two,hi]

theorem gaussian_factor (x y i : A) (hi:i*i=-1) :
    (x+i*y)*(x-i*y)=x^2+y^2 := by
  linear_combination -y^2*hi

theorem gaussian_polynomial_factor (x y i:A) (hi:i*i=-1) :
    ((C x+plusQ*C y)*(C x+minusQ*C y)).eval i=x^2+y^2 := by
  simp only [eval_mul,eval_add,eval_C,imaginary_plus i hi,imaginary_minus i hi,neg_mul,← sub_eq_add_neg]
  exact gaussian_factor x y i hi

noncomputable def factor (x y:A) (cap:Bool) : Polynomial A :=
  if cap then (C x+plusQ*C y)*(C x+minusQ*C y) else C x+C y

def originalFactor (x y:A) (cap:Bool) : A := if cap then x^2+y^2 else x+y

theorem eval_factor (x y i:A) (hi:i*i=-1) (cap:Bool) :
    (factor x y cap).eval i=originalFactor x y cap := by
  cases cap <;> simp [factor,originalFactor,gaussian_polynomial_factor x y i hi]

theorem eval_factor_product {J : Type*} (S:Finset J) (x y:J→A) (cap:J→Bool)
    (i:A) (hi:i*i=-1) :
    (∏ j∈S,factor (x j) (y j) (cap j)).eval i =
      ∏ j∈S,originalFactor (x j) (y j) (cap j) := by
  classical
  rw [eval_prod]
  exact Finset.prod_congr rfl fun j _ => eval_factor _ _ i hi _

theorem positive_weights (z:ℤ) :
    0 < plusQ.eval z ∧ 0 < minusQ.eval z := by
  simp [plusQ,minusQ]
  constructor <;> nlinarith [sq_nonneg (2*z-1),sq_nonneg (2*z+1)]

end Gaussian

section Radix

def encode (R:ℤ) : List ℤ → ℤ
  | [] => 0
  | a::as => a+R*encode R as

theorem encode_shift (R M:ℤ) (cs:List ℤ) :
    encode R (cs.map (·+M)) = encode R cs+M*encode R (cs.map fun _=>1) := by
  induction cs with
  | nil => simp [encode]
  | cons a as ih =>
    simp only [List.map_cons,encode,ih]
    ring

theorem digit_head {R a:ℤ} (ha:0≤a) (hb:a<R) (as:List ℤ) :
    encode R (a::as)%R=a := by
  simp [encode,Int.add_emod,Int.emod_eq_of_lt ha hb]

theorem digit_tail {R a:ℤ} (ha:0≤a) (hb:a<R) (as:List ℤ) :
    encode R (a::as)/R=encode R as := by
  have hR : R≠0 := by omega
  rw [encode,Int.mul_comm R _,Int.add_mul_ediv_right _ _ hR,Int.ediv_eq_zero_of_lt ha hb,
    zero_add]

theorem digit_at (R:ℤ) (ds:List ℤ) (h:∀d∈ds,0≤d ∧ d<R) (j:ℕ) (hj:j<ds.length) :
    encode R ds / R^j % R=ds[j] := by
  induction ds generalizing j with
  | nil => simp at hj
  | cons a as ih =>
    have ha:=h a (by simp)
    have hs:∀d∈as,0≤d ∧ d<R := fun d hd=> h d (List.mem_cons_of_mem _ hd)
    cases j with
    | zero => simpa using digit_head ha.1 ha.2 as
    | succ j =>
      have hR:0<R := by omega
      rw [pow_succ,Int.mul_comm,← Int.ediv_ediv_of_nonneg (by omega : 0≤R),
        digit_tail ha.1 ha.2]
      exact ih hs j (by simpa using hj)

theorem decode_coeff (M:ℤ) (_hM:0≤M) (cs:List ℤ)
    (h:∀c∈cs,-M≤c ∧ c≤M) (j:ℕ) (hj:j<cs.length) :
    (encode (2*M+1) cs+M*encode (2*M+1) (cs.map fun _=>1)) / (2*M+1)^j % (2*M+1)-M =
      cs[j] := by
  rw [← encode_shift]
  have hd : ∀ d ∈ cs.map (·+M), 0≤d ∧ d<2*M+1 := by
    intro d hm
    obtain ⟨c,hc,rfl⟩:=List.mem_map.mp hm
    have := h c hc
    omega
  rw [digit_at _ _ hd j (by simpa using hj)]
  simp

end Radix
section PolynomialRadix
open Polynomial

theorem encode_ofFn (R:ℤ) (n:ℕ) (c:Fin n→ℤ) :
    encode R (List.ofFn c) = ∑ i,c i*R^(i:ℕ) := by
  induction n with
  | zero => simp [encode]
  | succ n ih =>
    rw [List.ofFn_succ,encode,Fin.sum_univ_succ,ih,Finset.mul_sum]
    simp only [Fin.val_zero,pow_zero,mul_one,Fin.val_succ,pow_succ]
    congr 1
    apply Finset.sum_congr rfl
    intro i _
    ring

theorem eval_encode (P:Polynomial ℤ) (R:ℤ) :
    P.eval R=encode R (List.ofFn fun i:Fin (P.natDegree+1)=>P.coeff i) := by
  rw [encode_ofFn,Polynomial.eval_eq_sum_range]
  exact (Fin.sum_univ_eq_sum_range (fun i : ℕ => P.coeff i*R^i) _).symm

theorem decode_polynomial_coeff (P:Polynomial ℤ) (M:ℤ) (hM:0≤M)
    (h:∀i:ℕ,i≤P.natDegree→ -M≤P.coeff i ∧ P.coeff i≤M)
    (j:ℕ) (hj:j≤P.natDegree) :
    (P.eval (2*M+1)+M*encode (2*M+1) (List.ofFn fun _ : Fin (P.natDegree+1)=>1)) /
      (2*M+1)^j % (2*M+1)-M=P.coeff j := by
  rw [eval_encode]
  let cs : List ℤ := List.ofFn fun i : Fin (P.natDegree+1)=>P.coeff i
  have hc : ∀c∈cs,-M≤c ∧ c≤M := by
    intro c hm
    obtain ⟨i,rfl⟩:=List.mem_ofFn.mp hm
    exact h i (by omega)
  have e:=decode_coeff M hM cs hc j (by simp [cs]; omega)
  simpa only [cs,List.map_ofFn,List.getElem_ofFn,Function.comp_apply] using e

end PolynomialRadix

section MV
variable {V A : Type*} [CommRing A]
open Polynomial

noncomputable def weightFactor (x y:V) (cap:Bool) : MvPolynomial V (Polynomial ℤ) :=
  if cap then
    (MvPolynomial.X x+MvPolynomial.C plusQ*MvPolynomial.X y)*
      (MvPolynomial.X x+MvPolynomial.C minusQ*MvPolynomial.X y)
  else MvPolynomial.X x+MvPolynomial.X y

noncomputable def weightEval (i:A) : Polynomial ℤ →+* A :=
  Polynomial.eval₂RingHom (Int.castRingHom A) i

theorem eval_plus_weight (i:A) (hi:i*i=-1) : weightEval i plusQ=i := by
  simp [weightEval,plusQ,pow_two,hi]

theorem eval_minus_weight (i:A) (hi:i*i=-1) : weightEval i minusQ=-i := by
  simp [weightEval,minusQ,pow_two,hi]

theorem map_factor (i:A) (hi:i*i=-1) (x y:V) (cap:Bool) :
    MvPolynomial.map (weightEval i) (weightFactor x y cap) =
      originalFactor (MvPolynomial.X x : MvPolynomial V A) (MvPolynomial.X y) cap := by
  cases cap
  · simp [weightFactor,originalFactor]
  · simp only [weightFactor,originalFactor,ite_true,
      map_mul,map_add,MvPolynomial.map_X,MvPolynomial.map_C,eval_plus_weight i hi,
      eval_minus_weight i hi,map_neg,neg_mul,← sub_eq_add_neg]
    apply gaussian_factor _ _ (MvPolynomial.C i)
    rw [← map_mul,hi,map_neg,map_one]

theorem gaussian_coefficient {J:Type*} (S:Finset J) (u v:J→V) (cap:J→Bool)
    (i:A) (hi:i*i=-1) (k:V→₀ℕ) :
    weightEval i (MvPolynomial.coeff k (∏ j∈S,weightFactor (u j) (v j) (cap j))) =
      MvPolynomial.coeff k
        (∏ j∈S,originalFactor (MvPolynomial.X (u j) : MvPolynomial V A)
          (MvPolynomial.X (v j)) (cap j)) := by
  rw [← MvPolynomial.coeff_map,map_prod]
  congr 1
  apply Finset.prod_congr rfl
  intro j _
  exact map_factor i hi _ _ _

theorem coefficient_is_integer {J:Type*} (S:Finset J) (u v:J→V) (cap:J→Bool)
    (i:A) (hi:i*i=-1) (k:V→₀ℕ) :
    weightEval i (MvPolynomial.coeff k (∏ j∈S,weightFactor (u j) (v j) (cap j))) =
      Int.cast (MvPolynomial.coeff k
        (∏ j∈S,originalFactor (A:=MvPolynomial V ℤ) (MvPolynomial.X (u j))
          (MvPolynomial.X (v j)) (cap j))) := by
  rw [gaussian_coefficient S u v cap i hi k]
  change _ = (Int.castRingHom A) (MvPolynomial.coeff k _)
  rw [← MvPolynomial.coeff_map]
  congr 1
  rw [map_prod]
  apply Finset.prod_congr rfl
  intro j _
  cases cap j <;> simp [originalFactor]

noncomputable def decode (P:Polynomial ℤ) (M:ℤ) (j:ℕ) : ℤ :=
  (P.eval (2*M+1)+M*encode (2*M+1) (List.ofFn fun _ : Fin (P.natDegree+1)=>1)) /
        (2*M+1)^j % (2*M+1)-M

theorem decode_eval (i:A) (P:Polynomial ℤ) (M:ℤ) (hM:0≤M)
    (h:∀j:ℕ,j≤P.natDegree→ -M≤P.coeff j ∧ P.coeff j≤M) :
    ∑ j∈Finset.range (P.natDegree+1), (decode P M j:A)*i^j = weightEval i P := by
  change _ = Polynomial.eval₂ (Int.castRingHom A) i P
  rw [Polynomial.eval₂_eq_sum_range]
  apply Finset.sum_congr rfl
  intro j hj
  have hj' : j≤P.natDegree := by simp at hj; omega
  rw [decode,decode_polynomial_coeff P M hM h j hj']
  rfl

theorem exact_gaussian_radix {J:Type*} (S:Finset J) (u v:J→V) (cap:J→Bool)
    (i:A) (hi:i*i=-1) (k:V→₀ℕ) (M:ℤ) (hM:0≤M)
    (P:Polynomial ℤ) (hP:P=MvPolynomial.coeff k
      (∏ j∈S,weightFactor (u j) (v j) (cap j)))
    (h:∀j:ℕ,j≤P.natDegree→ -M≤P.coeff j ∧ P.coeff j≤M) :
    ∑ j∈Finset.range (P.natDegree+1), (decode P M j:A)*i^j =
      Int.cast (MvPolynomial.coeff k
        (∏ j∈S,originalFactor (A:=MvPolynomial V ℤ) (MvPolynomial.X (u j))
          (MvPolynomial.X (v j)) (cap j))) := by
  rw [decode_eval i P M hM h,hP,coefficient_is_integer S u v cap i hi k]

end MV

section PathCount
inductive Vertex where
  | source
  | y : ℕ → Vertex
  | branch : ℕ → Bool → Vertex
  deriving DecidableEq

-- Walks in the source DAG, with its two actual distinct intermediate vertices
-- between successive y-vertices. Every constructor is one allowed directed arc.
inductive Path (bits:ℕ→Bool) : Vertex → Type
  | root : Path bits .source
  | initial : Path bits .source → Path bits (.y 0)
  | fan (j:ℕ) : bits j=true → Path bits .source → Path bits (.y (j+1))
  | step (j:ℕ) (b:Bool) : Path bits (.y j) → Path bits (.branch j b)
  | join (j:ℕ) (b:Bool) : Path bits (.branch j b) → Path bits (.y (j+1))

theorem source_path_unique (bits:ℕ→Bool) (p:Path bits .source) : p=Path.root := by
  cases p
  rfl

def zeroEquiv (bits:ℕ→Bool) : Path bits (.y 0) ≃ Unit where
  toFun _ := ()
  invFun _ := Path.initial Path.root
  left_inv p := by
    cases p with
    | initial s => rw [source_path_unique bits s]
  right_inv p := by cases p; rfl

def succEquiv (bits:ℕ→Bool) (j:ℕ) :
    Path bits (.y (j+1)) ≃ (Path bits (.y j) × Bool) ⊕ {_u:Unit // bits j=true} where
  toFun p := by
    cases p with
    | fan _ h s => exact Sum.inr ⟨(),h⟩
    | join _ b w =>
      cases w with
      | step _ _ q => exact Sum.inl (q,b)
  invFun p := match p with
    | Sum.inl (q,b) => Path.join j b (Path.step j b q)
    | Sum.inr h => Path.fan j h.2 Path.root
  left_inv p := by
    cases p with
    | fan _ h s => rw [source_path_unique bits s]; rfl
    | join _ b w => cases w; rfl
  right_inv p := by
    cases p with
    | inl p => cases p; rfl
    | inr p => cases p with | mk u h => cases u; rfl

@[reducible] noncomputable def pathFintype (bits:ℕ→Bool) : (j:ℕ) → Fintype (Path bits (.y j))
  | 0 => Fintype.ofEquiv Unit (zeroEquiv bits).symm
  | j+1 => by
    letI := pathFintype bits j
    exact Fintype.ofEquiv _ (succEquiv bits j).symm

def binaryValue (bits:ℕ→Bool) : ℕ→ℕ
  | 0 => 1
  | j+1 => 2*binaryValue bits j+(if bits j then 1 else 0)

theorem bit_card (b:Bool) : Fintype.card {_u:Unit // b=true} = (if b then 1 else 0) := by
  cases b <;> decide

theorem compact_path_count (bits:ℕ→Bool) (j:ℕ) :
    @Fintype.card _ (pathFintype bits j)=binaryValue bits j := by
  induction j with
  | zero =>
    letI := pathFintype bits 0
    rw [binaryValue]
    exact Fintype.card_congr (zeroEquiv bits)
  | succ j ih =>
    letI := pathFintype bits j
    letI := pathFintype bits (j+1)
    calc
      Fintype.card (Path bits (.y (j+1))) =
          Fintype.card ((Path bits (.y j) × Bool) ⊕ {_u:Unit // bits j=true}) :=
        Fintype.card_congr (succEquiv bits j)
      _ = 2*binaryValue bits j+(if bits j then 1 else 0) := by
        rw [Fintype.card_sum,Fintype.card_prod,Fintype.card_bool,ih,bit_card,Nat.mul_comm]
      _ = binaryValue bits (j+1) := rfl

def vertexRank : Vertex→ℕ
  | .source => 0
  | .y j => 2*j+1
  | .branch j _ => 2*j+2

def visited {bits:ℕ→Bool} : {v:Vertex}→Path bits v→List Vertex
  | _, .root => [.source]
  | _, .initial p => .y 0 :: visited p
  | _, .fan j _ p => .y (j+1) :: visited p
  | _, .step j b p => .branch j b :: visited p
  | _, .join j _ p => .y (j+1) :: visited p

theorem visited_rank {bits:ℕ→Bool} {v:Vertex} (p:Path bits v) :
    ∀ w∈visited p,vertexRank w≤vertexRank v := by
  induction p with
  | root => simp [visited]
  | initial p ih =>
    intro w hw
    simp only [visited,List.mem_cons] at hw
    rcases hw with rfl|hw
    · exact le_rfl
    · have e:=ih w hw
      simp [vertexRank] at e ⊢
      omega
  | fan j h p ih =>
    intro w hw
    simp only [visited,List.mem_cons] at hw
    rcases hw with rfl|hw
    · exact le_rfl
    · have e:=ih w hw
      simp [vertexRank] at e ⊢
      omega
  | step j b p ih =>
    intro w hw
    simp only [visited,List.mem_cons] at hw
    rcases hw with rfl|hw
    · exact le_rfl
    · have e:=ih w hw
      simp only [vertexRank] at e ⊢
      omega
  | join j b p ih =>
    intro w hw
    simp only [visited,List.mem_cons] at hw
    rcases hw with rfl|hw
    · exact le_rfl
    · have e:=ih w hw
      simp only [vertexRank] at e ⊢
      omega

theorem actual_finite_prefix_count (bits:ℕ→Bool) (j:ℕ) :
    (∀ p:Path bits (.y j),∀w∈visited p,vertexRank w≤2*j+1) ∧
    @Fintype.card _ (pathFintype bits j)=binaryValue bits j :=
  ⟨fun p=>visited_rank p,compact_path_count bits j⟩

end PathCount
end ClassProb



#print axioms ClassProb.local_cap_two
#print axioms ClassProb.legal_local
#print axioms ClassProb.legal_spine_constant
#print axioms ClassProb.legal_constant
#print axioms ClassProb.const_legal
#print axioms ClassProb.legal_iff_two
#print axioms ClassProb.const_endpoints
#print axioms ClassProb.cap_flow_exact
#print axioms ClassProb.world_allowed
#print axioms ClassProb.world_reconstruct
#print axioms ClassProb.flow_reconstruct
#print axioms ClassProb.occupancy_identity
#print axioms ClassProb.divergence_total
#print axioms ClassProb.occupancy_total
#print axioms ClassProb.occupancy_iff_flow
#print axioms ClassProb.imaginary_plus
#print axioms ClassProb.imaginary_minus
#print axioms ClassProb.gaussian_factor
#print axioms ClassProb.gaussian_polynomial_factor
#print axioms ClassProb.eval_factor
#print axioms ClassProb.eval_factor_product
#print axioms ClassProb.positive_weights
#print axioms ClassProb.encode_shift
#print axioms ClassProb.digit_head
#print axioms ClassProb.digit_tail
#print axioms ClassProb.digit_at
#print axioms ClassProb.decode_coeff
#print axioms ClassProb.encode_ofFn
#print axioms ClassProb.eval_encode
#print axioms ClassProb.decode_polynomial_coeff
#print axioms ClassProb.eval_plus_weight
#print axioms ClassProb.eval_minus_weight
#print axioms ClassProb.map_factor
#print axioms ClassProb.gaussian_coefficient
#print axioms ClassProb.coefficient_is_integer
#print axioms ClassProb.decode_eval
#print axioms ClassProb.exact_gaussian_radix
#print axioms ClassProb.source_path_unique
#print axioms ClassProb.bit_card
#print axioms ClassProb.compact_path_count
#print axioms ClassProb.visited_rank
#print axioms ClassProb.actual_finite_prefix_count
