import Mathlib.Combinatorics.SimpleGraph.Basic
import Mathlib.Data.Fintype.Card
import Mathlib.Data.Bool.Basic
import Mathlib.Tactic

namespace SignedNeighborhood

structure GraphBits (V : Type*) where
  edge : V→V→Bool
  symm : ∀ u v,edge u v=edge v u
  loopless : ∀ u,edge u u=false

@[ext] theorem GraphBits.ext {V : Type*} {A B : GraphBits V}
    (h : ∀u v,A.edge u v=B.edge u v) : A=B := by
  cases A
  cases B
  congr
  exact funext (fun u=>funext (h u))

def GraphBits.graph {V : Type*} (A : GraphBits V) : SimpleGraph V where
  Adj u v := A.edge u v=true
  symm := fun {u v} h=>by
    change A.edge v u=true
    rw [A.symm v u]; exact h
  loopless := ⟨fun u h=>by rw [A.loopless u] at h; contradiction⟩

theorem GraphBits.graph_iff {V : Type*} (A : GraphBits V) (u v : V) :
    A.graph.Adj u v ↔ A.edge u v=true := Iff.rfl

theorem xor_solve : ∀ a b c : Bool,((a ^^ b)=c) ↔ a=(b ^^ c) := by decide

theorem xor_row_cancel : ∀ a b c d e : Bool,
    ((a ^^ c ^^ e) ^^ (b ^^ d ^^ e))=(a ^^ b ^^ c ^^ d) := by decide

theorem xor_rearrange : ∀ a b c : Bool, (a ^^ b ^^ c)=(a ^^ c ^^ b) := by decide

theorem xor_cancel_right2 : ∀ a b c d : Bool,
    ((a ^^ c ^^ d)=(b ^^ c ^^ d)) ↔ a=b := by decide

theorem xor_switch : ∀ x y a b c d : Bool,
    ((x ^^ a ^^ c ^^ b ^^ d)=(y ^^ a ^^ b) ) ↔
      x=(y ^^ c ^^ d) := by decide

def rowDiff {V : Type*} (A : GraphBits V) (u v : V) (c : Bool) : Prop :=
  ∀ w,(A.edge u w ^^ A.edge v w)=c

def constrained {V B : Type*} (A : GraphBits V) (block : V→B) (sign : V→Bool) : Prop :=
  ∀ u v,block u=block v → rowDiff A u v (sign u ^^ sign v)

theorem forced_inside {V B : Type*} (A : GraphBits V) (block : V→B) (sign : V→Bool)
    (h : constrained A block sign) {u v : V} (huv : block u=block v) :
    A.edge u v=(sign u ^^ sign v) := by
  simpa [A.loopless, Bool.xor_false] using h u v huv v

/-- Actual graph with one free bit for each unordered pair of different
blocks, with simple-graph symmetry and diagonal enforced automatically. -/
def inflate {V B : Type*} (block : V→B) (sign : V→Bool) (x : GraphBits B) : GraphBits V where
  edge u v := x.edge (block u) (block v) ^^ sign u ^^ sign v
  symm u v := by rw [x.symm (block v) (block u),xor_rearrange]
  loopless u := by rw [x.loopless]; cases sign u <;> decide

def restrict {V B : Type*} (rep : B→V) (A : GraphBits V) : GraphBits B where
  edge b c := A.edge (rep b) (rep c)
  symm _ _ := A.symm _ _
  loopless _ := A.loopless _

theorem inflate_constrained {V B : Type*} (block : V→B) (sign : V→Bool) (x : GraphBits B) :
    constrained (inflate block sign x) block sign := by
  intro u v h w
  change ((x.edge (block u) (block w) ^^ sign u ^^ sign w) ^^
    (x.edge (block v) (block w) ^^ sign v ^^ sign w))=(sign u ^^ sign v)
  rw [h,xor_row_cancel,Bool.xor_self,Bool.false_xor]

theorem restrict_inflate {V B : Type*} (block : V→B) (sign : V→Bool) (rep : B→V)
    (hrep : ∀ b,block (rep b)=b) (hs : ∀ b,sign (rep b)=false) (x : GraphBits B) :
    restrict rep (inflate block sign x)=x := by
  ext b c
  simp [restrict,inflate,hrep,hs]

theorem inflate_restrict {V B : Type*} (block : V→B) (sign : V→Bool) (rep : B→V)
    (hrep : ∀ b,block (rep b)=b) (hs : ∀ b,sign (rep b)=false)
    (A : GraphBits V) (h : constrained A block sign) :
    inflate block sign (restrict rep A)=A := by
  ext u v
  have h1 := h u (rep (block u)) (hrep (block u)).symm v
  have h2 := h v (rep (block v)) (hrep (block v)).symm (rep (block u))
  rw [hs,Bool.xor_false] at h1 h2
  have he1 := (xor_solve _ _ _).1 h1
  have he2 := (xor_solve _ _ _).1 h2
  change (A.edge (rep (block u)) (rep (block v)) ^^ sign u ^^ sign v)=A.edge u v
  rw [he1,A.symm (rep (block u)) v,he2,A.symm (rep (block v)) (rep (block u)),xor_rearrange]

/-- Exact signed-constraint graph bijection, not just a count. -/
def signedGraphEquiv {V B : Type*} (block : V→B) (sign : V→Bool) (rep : B→V)
    (hrep : ∀ b,block (rep b)=b) (hs : ∀ b,sign (rep b)=false) :
    GraphBits B ≃ {A : GraphBits V // constrained A block sign} where
  toFun x := ⟨inflate block sign x,inflate_constrained block sign x⟩
  invFun A := restrict rep A
  left_inv x := restrict_inflate block sign rep hrep hs x
  right_inv A := Subtype.ext (inflate_restrict block sign rep hrep hs A A.property)

theorem xor_row_iff : ∀ a b c d e f : Bool,
    (((a ^^ c ^^ e) ^^ (b ^^ d ^^ e))=f) ↔ (a ^^ b)=(f ^^ c ^^ d) := by decide

theorem rowDiff_inflate_iff {V B : Type*} (block : V→B) (sign : V→Bool) (rep : B→V)
    (hrep : ∀ b,block (rep b)=b) (x : GraphBits B) (u v : V) (c : Bool) :
    rowDiff (inflate block sign x) u v c ↔
      rowDiff x (block u) (block v) (c ^^ sign u ^^ sign v) := by
  constructor
  · intro h w
    have he := h (rep w)
    change ((x.edge (block u) (block (rep w)) ^^ sign u ^^ sign (rep w)) ^^
        (x.edge (block v) (block (rep w)) ^^ sign v ^^ sign (rep w)))=c at he
    rw [hrep] at he
    exact (xor_row_iff _ _ _ _ _ _).1 he
  · intro h w
    exact (xor_row_iff _ _ _ _ _ _).2 (h (block w))

def isCore {B : Type*} (x : GraphBits B) : Prop :=
  ∀ b c,b≠c→∀ bit, ¬rowDiff x b c bit

/-- Exact true equal-or-complement classes of an inflated core graph. -/
theorem core_classes_exact {V B : Type*} (block : V→B) (sign : V→Bool) (rep : B→V)
    (hrep : ∀ b,block (rep b)=b) (x : GraphBits B) (hc : isCore x) (u v : V) (c : Bool) :
    rowDiff (inflate block sign x) u v c ↔ block u=block v ∧ c=(sign u ^^ sign v) := by
  constructor
  · intro h
    have hh := (rowDiff_inflate_iff block sign rep hrep x u v c).1 h
    have hsame : block u=block v := by
      by_contra hne
      exact hc _ _ hne _ hh
    have he := h v
    change ((x.edge (block u) (block v) ^^ sign u ^^ sign v) ^^
      (x.edge (block v) (block v) ^^ sign v ^^ sign v))=c at he
    rw [xor_row_cancel,hsame,Bool.xor_self,Bool.false_xor] at he
    exact ⟨hsame,he.symm⟩
  · rintro ⟨he,rfl⟩
    exact inflate_constrained block sign x u v he

def fixed {V : Type*} (A : GraphBits V) (sigma : Equiv.Perm V) : Prop :=
  ∀ u v,A.edge (sigma u) (sigma v)=A.edge u v

def twistedFixed {B : Type*} (x : GraphBits B) (pi : Equiv.Perm B) (delta : B→Bool) : Prop :=
  ∀ b c,x.edge (pi b) (pi c)=(x.edge b c ^^ delta b ^^ delta c)

/-- Exact sigma-invariant graph iff quotient edge bits satisfy induced
unordered-pair XOR rule (symmetry means no orientation dependence). -/
theorem fixed_inflate_iff {V B : Type*} (block : V→B) (sign : V→Bool) (rep : B→V)
    (hrep : ∀ b,block (rep b)=b)
    (sigma : Equiv.Perm V) (pi : Equiv.Perm B) (delta : B→Bool)
    (hblock : ∀ u,block (sigma u)=pi (block u))
    (hshift : ∀ u,sign (sigma u)=(sign u ^^ delta (block u)))
    (x : GraphBits B) :
    fixed (inflate block sign x) sigma ↔ twistedFixed x pi delta := by
  constructor
  · intro h b c
    have he := h (rep b) (rep c)
    change (x.edge (block (sigma (rep b))) (block (sigma (rep c))) ^^
      sign (sigma (rep b)) ^^ sign (sigma (rep c))) =
      (x.edge (block (rep b)) (block (rep c)) ^^ sign (rep b) ^^ sign (rep c)) at he
    rw [hblock,hblock,hshift,hshift,hrep,hrep] at he
    exact (xor_switch _ _ _ _ _ _).1 (by simpa only [Bool.xor_assoc] using he)
  · intro h u v
    change (x.edge (block (sigma u)) (block (sigma v)) ^^ sign (sigma u) ^^ sign (sigma v)) =
      (x.edge (block u) (block v) ^^ sign u ^^ sign v)
    rw [hblock,hblock,hshift,hshift]
    have hh := (xor_switch _ _ (sign u) (sign v) _ _).2 (h (block u) (block v))
    simpa only [Bool.xor_assoc] using hh

def iter {P : Type*} (sigma : P→P) (a : P) : ℕ→P
  | 0=>a
  | k+1=>sigma (iter sigma a k)

def parity {P : Type*} (sigma : P→P) (delta : P→Bool) (a : P) : ℕ→Bool
  | 0=>false
  | k+1=>parity sigma delta a k ^^ delta (iter sigma a k)

def orbitSolution {P : Type*} (sigma : P→P) (delta : P→Bool) (x : P→Bool) : Prop :=
  ∀ p,x (sigma p)=(x p ^^ delta p)

theorem orbit_recurrence {P : Type*} (sigma : P→P) (delta : P→Bool) (a : P)
    (x : P→Bool) (hx : orbitSolution sigma delta x) (k : ℕ) :
    x (iter sigma a k)=(x a ^^ parity sigma delta a k) := by
  induction k with
  | zero => simp [iter,parity]
  | succ k ih => rw [iter,parity,hx,ih,Bool.xor_assoc]

theorem orbit_parity_necessary {P : Type*} (sigma : P→P) (delta : P→Bool) (a : P)
    (l : ℕ) (hc : iter sigma a l=a) (x : P→Bool)
    (hx : orbitSolution sigma delta x) :
    parity sigma delta a l=false := by
  have he := orbit_recurrence sigma delta a x hx l
  rw [hc] at he
  exact (show ∀ u v : Bool,u=(u ^^ v)↔v=false by decide) _ _ |>.1 he

def orbitIndex {P : Type*} (sigma : P→P) (a : P) (l : ℕ) : Fin l→P :=
  fun i=>iter sigma a i.val

noncomputable def orbitEquiv {P : Type*} (sigma : P→P) (delta : P→Bool) (a : P)
    (l : ℕ) (hl : 0<l) (hbij : Function.Bijective (orbitIndex sigma a l))
    (hcycle : iter sigma a l=a) (hpar : parity sigma delta a l=false) :
    Bool ≃ {x : P→Bool // orbitSolution sigma delta x} := by
  let E := Equiv.ofBijective (orbitIndex sigma a l) hbij
  have h0 : E ⟨0,hl⟩=a := rfl
  have hstep (i : Fin l) (hi : i.val+1<l) :
      E ⟨i.val+1,hi⟩=sigma (E i) := rfl
  have hlast (i : Fin l) (hi : i.val+1=l) :
      sigma (E i)=a := by
    change iter sigma a (i.val+1)=a
    rw [hi,hcycle]
  have hval (i : Fin l) : E i=iter sigma a i.val := rfl
  refine
    { toFun := fun b=>⟨fun p=>b ^^ parity sigma delta a (E.symm p).val,?_⟩
      invFun := fun x=>x.val a
      left_inv := ?_
      right_inv := ?_ }
  · intro p
    change (b ^^ parity sigma delta a (E.symm (sigma p)).val)=
      ((b ^^ parity sigma delta a (E.symm p).val) ^^ delta p)
    let i := E.symm p
    have he : E i=p := E.apply_symm_apply _
    by_cases hi : i.val+1<l
    · have hnext : E.symm (sigma p)=⟨i.val+1,hi⟩ := by
        apply E.injective
        rw [E.apply_symm_apply,hstep,he]
      rw [hnext]
      change (b ^^ parity sigma delta a (i.val+1))=
        ((b ^^ parity sigma delta a i.val) ^^ delta p)
      rw [parity,←hval,he,Bool.xor_assoc]
    · have hil : i.val+1=l := by omega
      have hnext : E.symm (sigma p)=⟨0,hl⟩ := by
        apply E.injective
        rw [E.apply_symm_apply,h0,←he,hlast i hil]
      rw [hnext]
      change (b ^^ parity sigma delta a 0)=
        ((b ^^ parity sigma delta a i.val) ^^ delta p)
      rw [Bool.xor_assoc,←he,hval,←parity,show i.val.succ=l from hil,hpar,parity,Bool.xor_false]
  · intro b
    change (b ^^ parity sigma delta a (E.symm a).val)=b
    rw [←h0,E.symm_apply_apply,parity,Bool.xor_false]
  · intro x
    apply Subtype.ext
    funext p
    change (x.val a ^^ parity sigma delta a (E.symm p).val)=x.val p
    rw [←orbit_recurrence sigma delta a x.val x.property,←hval,E.apply_symm_apply]

theorem orbit_no_solution {P : Type*} (sigma : P→P) (delta : P→Bool) (a : P)
    (l : ℕ) (hc : iter sigma a l=a) (hpar : parity sigma delta a l=true) :
    ¬∃ x : P→Bool,orbitSolution sigma delta x := by
  rintro ⟨x,hx⟩
  have h := orbit_parity_necessary sigma delta a l hc x hx
  rw [hpar] at h
  contradiction

theorem orbit_has_exact_two {P : Type*} [Fintype P] (sigma : P→P) (delta : P→Bool) (a : P)
    (l : ℕ) (hl : 0<l) (hbij : Function.Bijective (orbitIndex sigma a l))
    (hcycle : iter sigma a l=a) (hpar : parity sigma delta a l=false) :
    Nat.card {x : P→Bool // orbitSolution sigma delta x}=2 := by
  rw [Nat.card_congr (orbitEquiv sigma delta a l hl hbij hcycle hpar).symm]
  rw [Nat.card_eq_fintype_card]
  decide

-- Actual unordered distinct block pairs, represented by an ordered
-- representative. This is a bijection, not an oriented-edge model.
def Pair (B : Type*) [LT B] := {p : B×B // p.1<p.2}

def pairBits {B : Type*} [LinearOrder B] (x : GraphBits B) : Pair B→Bool :=
  fun p=>x.edge p.val.1 p.val.2

def fromPairBits {B : Type*} [LinearOrder B] (f : Pair B→Bool) : GraphBits B where
  edge u v := if h : u<v then f ⟨(u,v),h⟩ else if h : v<u then f ⟨(v,u),h⟩ else false
  symm u v := by
    by_cases h : u<v
    · rw [dif_pos h,dif_neg (not_lt.mpr h.le),dif_pos h]
    · by_cases h' : v<u
      · rw [dif_neg h,dif_pos h',dif_pos h']
      · rw [dif_neg h,dif_neg h',dif_neg h',dif_neg h]
  loopless u := by simp

theorem pairBits_from {B : Type*} [LinearOrder B] (f : Pair B→Bool) :
    pairBits (fromPairBits f)=f := by
  funext p
  simp [pairBits,fromPairBits,p.property]

theorem from_pairBits {B : Type*} [LinearOrder B] (x : GraphBits B) :
    fromPairBits (pairBits x)=x := by
  ext u v
  change (if h : u<v then x.edge u v else if h : v<u then x.edge v u else false)=x.edge u v
  split
  · rfl
  · rename_i h
    split
    · exact x.symm _ _
    · rename_i h'
      have he : u=v := le_antisymm (le_of_not_gt h') (le_of_not_gt h)
      subst v
      exact (x.loopless u).symm

def unorderedPairEquiv {B : Type*} [LinearOrder B] : GraphBits B ≃ (Pair B→Bool) :=
  ⟨pairBits,fromPairBits,from_pairBits,pairBits_from⟩

def orderPair {B : Type*} [LinearOrder B] (u v : B) (h : u≠v) : Pair B :=
  if hl : u<v then ⟨(u,v),hl⟩ else ⟨(v,u),lt_of_le_of_ne (le_of_not_gt hl) (Ne.symm h)⟩

theorem orderPair_edge {B : Type*} [LinearOrder B] (x : GraphBits B) (u v : B) (h : u≠v) :
    pairBits x (orderPair u v h)=x.edge u v := by
  unfold orderPair
  split
  · rfl
  · exact x.symm _ _

def pairAction {B : Type*} [LinearOrder B] (pi : Equiv.Perm B) (p : Pair B) : Pair B :=
  orderPair (pi p.val.1) (pi p.val.2) (fun h=>p.property.ne (pi.injective h))

def pairDelta {B : Type*} [LinearOrder B] (delta : B→Bool) (p : Pair B) : Bool :=
  delta p.val.1 ^^ delta p.val.2

theorem pairAction_edge {B : Type*} [LinearOrder B] (x : GraphBits B) (pi : Equiv.Perm B)
    (p : Pair B) : pairBits x (pairAction pi p)=x.edge (pi p.val.1) (pi p.val.2) :=
  orderPair_edge _ _ _ _

theorem unordered_twisted_iff {B : Type*} [LinearOrder B] (pi : Equiv.Perm B) (delta : B→Bool)
    (x : GraphBits B) :
    twistedFixed x pi delta ↔ orbitSolution (pairAction pi) (pairDelta delta) (pairBits x) := by
  constructor
  · intro h p
    rw [pairAction_edge]
    simpa only [pairBits,pairDelta,Bool.xor_assoc] using h p.val.1 p.val.2
  · intro h b c
    rcases lt_trichotomy b c with hlt|heq|hlt
    · have hh := h ⟨(b,c),hlt⟩
      rw [pairAction_edge] at hh
      simpa only [pairBits,pairDelta,Bool.xor_assoc] using hh
    · subst c
      rw [x.loopless,x.loopless,Bool.false_xor,Bool.xor_self]
    · have hh := h ⟨(c,b),hlt⟩
      rw [pairAction_edge] at hh
      change x.edge (pi c) (pi b)=(x.edge c b ^^ (delta c ^^ delta b)) at hh
      rw [x.symm (pi c) (pi b),x.symm c b,Bool.xor_comm (delta c),←Bool.xor_assoc] at hh
      exact hh

-- The entire invariant-sign-constraint bijection to actual unordered
-- block-pair bit solutions.
def fixedSignedGraphEquiv {V B : Type*} [LinearOrder B]
    (block : V→B) (sign : V→Bool) (rep : B→V)
    (hrep : ∀ b,block (rep b)=b) (hs : ∀ b,sign (rep b)=false)
    (sigma : Equiv.Perm V) (pi : Equiv.Perm B) (delta : B→Bool)
    (hblock : ∀ u,block (sigma u)=pi (block u))
    (hshift : ∀ u,sign (sigma u)=(sign u ^^ delta (block u))) :
    {A : GraphBits V // constrained A block sign ∧ fixed A sigma} ≃
    {f : Pair B→Bool // orbitSolution (pairAction pi) (pairDelta delta) f} where
  toFun A := ⟨pairBits (restrict rep A),by
    apply (unordered_twisted_iff pi delta _).1
    apply (fixed_inflate_iff block sign rep hrep sigma pi delta hblock hshift _).1
    rw [inflate_restrict block sign rep hrep hs A A.property.1]
    exact A.property.2⟩
  invFun f := ⟨inflate block sign (fromPairBits f),inflate_constrained block sign _,by
    apply (fixed_inflate_iff block sign rep hrep sigma pi delta hblock hshift _).2
    apply (unordered_twisted_iff pi delta _).2
    rw [pairBits_from]
    exact f.property⟩
  left_inv A := by
    apply Subtype.ext
    change inflate block sign (fromPairBits (pairBits (restrict rep A)))=A
    rw [from_pairBits,inflate_restrict block sign rep hrep hs A A.property.1]
  right_inv f := by
    apply Subtype.ext
    change pairBits (restrict rep (inflate block sign (fromPairBits f)))=f
    rw [restrict_inflate block sign rep hrep hs,pairBits_from]

-- Any actual decomposition into disjoint invariant orbits gives an independent
-- product of orbit solution spaces. We explicitly construct the bijection.
def Fiber {P O : Type*} (idx : P→O) (o : O) := {p : P // idx p=o}

def fiberAction {P O : Type*} (sigma : P→P) (idx : P→O)
    (hidx : ∀ p,idx (sigma p)=idx p) (o : O) : Fiber idx o→Fiber idx o :=
  fun p=>⟨sigma p.val,(hidx p.val).trans p.property⟩

def fiberDelta {P O : Type*} (delta : P→Bool) (idx : P→O) (o : O) :
    Fiber idx o→Bool := fun p=>delta p.val

theorem dependent_eval_eq {P O : Type*} (idx : P→O)
    (xs : ∀ o,Fiber idx o→Bool) (p : P) (o : O) (h : idx p=o) :
    xs (idx p) ⟨p,rfl⟩=xs o ⟨p,h⟩ := by
  subst o
  rfl

def splitOrbitEquiv {P O : Type*} (sigma : P→P) (delta : P→Bool) (idx : P→O)
    (hidx : ∀ p,idx (sigma p)=idx p) :
    {x : P→Bool // orbitSolution sigma delta x} ≃
      (∀ o,{x : Fiber idx o→Bool // orbitSolution (fiberAction sigma idx hidx o) (fiberDelta delta idx o) x}) where
  toFun x o := ⟨fun p=>x.val p.val,fun p=>x.property p.val⟩
  invFun xs := ⟨fun p=>(xs (idx p)).val ⟨p,rfl⟩,by
    intro p
    have he := (xs (idx p)).property ⟨p,rfl⟩
    change (xs (idx p)).val ⟨sigma p,hidx p⟩=
      ((xs (idx p)).val ⟨p,rfl⟩ ^^ delta p) at he
    change (xs (idx (sigma p))).val ⟨sigma p,rfl⟩=
      ((xs (idx p)).val ⟨p,rfl⟩ ^^ delta p)
    rw [dependent_eval_eq idx (fun o=>(xs o).val) (sigma p) (idx p) (hidx p)]
    exact he⟩
  left_inv x := by
    apply Subtype.ext
    funext p
    rfl
  right_inv xs := by
    funext o
    apply Subtype.ext
    funext p
    obtain ⟨p,hp⟩ := p
    subst o
    rfl

-- The hypotheses are the actual return cycles of a supplied orbit
-- decomposition, not assumptions about how many solutions it has.
theorem all_orbits_count {P O : Type*} [Fintype O]
    (sigma : P→P) (delta : P→Bool) (idx : P→O)
    (hidx : ∀ p,idx (sigma p)=idx p)
    (a : ∀ o,Fiber idx o) (l : O→ℕ) (hl : ∀ o,0<l o)
    (hbij : ∀ o,Function.Bijective (orbitIndex (fiberAction sigma idx hidx o) (a o) (l o)))
    (hcycle : ∀ o,iter (fiberAction sigma idx hidx o) (a o) (l o)=a o)
    (hpar : ∀ o,parity (fiberAction sigma idx hidx o) (fiberDelta delta idx o) (a o) (l o)=false) :
    Nat.card {x : P→Bool // orbitSolution sigma delta x}=2^(Fintype.card O) := by
  classical
  let E := (splitOrbitEquiv sigma delta idx hidx).trans
    (Equiv.piCongrRight fun o=>
      (orbitEquiv (fiberAction sigma idx hidx o) (fiberDelta delta idx o) (a o)
        (l o) (hl o) (hbij o) (hcycle o) (hpar o)).symm)
  rw [Nat.card_congr E]
  rw [Nat.card_eq_fintype_card,Fintype.card_fun]
  rfl

theorem inconsistent_orbit_global_none {P O : Type*}
    (sigma : P→P) (delta : P→Bool) (idx : P→O)
    (hidx : ∀ p,idx (sigma p)=idx p) (o : O)
    (a : Fiber idx o) (l : ℕ)
    (hcycle : iter (fiberAction sigma idx hidx o) a l=a)
    (hpar : parity (fiberAction sigma idx hidx o) (fiberDelta delta idx o) a l=true) :
    ¬∃ x : P→Bool,orbitSolution sigma delta x := by
  rintro ⟨x,hx⟩
  exact orbit_no_solution (fiberAction sigma idx hidx o) (fiberDelta delta idx o)
    a l hcycle hpar ⟨fun p=>x p.val,fun p=>hx p.val⟩

-- Exact unweighted fixed-graph factor 2^(number of compatible unordered
-- block-pair orbits), with any incompatible orbit giving no fixed graphs.
theorem fixed_signed_graph_orbit_count {V B O : Type*} [LinearOrder B] [Fintype O]
    (block : V→B) (sign : V→Bool) (rep : B→V)
    (hrep : ∀ b,block (rep b)=b) (hs : ∀ b,sign (rep b)=false)
    (sigma : Equiv.Perm V) (pi : Equiv.Perm B) (delta : B→Bool)
    (hblock : ∀ u,block (sigma u)=pi (block u))
    (hshift : ∀ u,sign (sigma u)=(sign u ^^ delta (block u)))
    (idx : Pair B→O) (hidx : ∀ p,idx (pairAction pi p)=idx p)
    (a : ∀ o,Fiber idx o) (l : O→ℕ) (hl : ∀ o,0<l o)
    (hbij : ∀ o,Function.Bijective (orbitIndex (fiberAction (pairAction pi) idx hidx o) (a o) (l o)))
    (hcycle : ∀ o,iter (fiberAction (pairAction pi) idx hidx o) (a o) (l o)=a o)
    (hpar : ∀ o,parity (fiberAction (pairAction pi) idx hidx o) (fiberDelta (pairDelta delta) idx o)
      (a o) (l o)=false) :
    Nat.card {A : GraphBits V // constrained A block sign ∧ fixed A sigma}=
      2^(Fintype.card O) := by
  rw [Nat.card_congr (fixedSignedGraphEquiv block sign rep hrep hs sigma pi delta hblock hshift)]
  exact all_orbits_count (pairAction pi) (pairDelta delta) idx hidx a l hl hbij hcycle hpar

theorem pairAction_inverse {B : Type*} [LinearOrder B] (pi : Equiv.Perm B) (p : Pair B) :
    pairAction pi.symm (pairAction pi p)=p := by
  obtain ⟨⟨u,v⟩,hp⟩ := p
  unfold pairAction
  unfold orderPair
  split
  · rename_i he
    simp only [Equiv.symm_apply_apply]
    rw [dif_pos hp]
  · rename_i he
    simp only [Equiv.symm_apply_apply]
    rw [dif_neg (not_lt.mpr hp.le)]

theorem pairAction_bijective {B : Type*} [LinearOrder B] (pi : Equiv.Perm B) :
    Function.Bijective (pairAction pi) :=
  ⟨(fun a b h=>by
      have h' := congrArg (pairAction pi.symm) h
      simpa only [pairAction_inverse] using h'),
    fun b=>⟨pairAction pi.symm b,by
      have h := pairAction_inverse pi.symm b
      simpa only [Equiv.symm_symm] using h⟩⟩

theorem fixed_signed_graph_orbit_none {V B O : Type*} [LinearOrder B]
    (block : V→B) (sign : V→Bool) (rep : B→V)
    (hrep : ∀ b,block (rep b)=b) (hs : ∀ b,sign (rep b)=false)
    (sigma : Equiv.Perm V) (pi : Equiv.Perm B) (delta : B→Bool)
    (hblock : ∀ u,block (sigma u)=pi (block u))
    (hshift : ∀ u,sign (sigma u)=(sign u ^^ delta (block u)))
    (idx : Pair B→O) (hidx : ∀ p,idx (pairAction pi p)=idx p) (o : O)
    (a : Fiber idx o) (l : ℕ)
    (hcycle : iter (fiberAction (pairAction pi) idx hidx o) a l=a)
    (hpar : parity (fiberAction (pairAction pi) idx hidx o) (fiberDelta (pairDelta delta) idx o)
      a l=true) :
    ¬∃ A : GraphBits V,constrained A block sign ∧ fixed A sigma := by
  rintro ⟨A,hA⟩
  have hE := fixedSignedGraphEquiv block sign rep hrep hs sigma pi delta hblock hshift ⟨A,hA⟩
  exact inconsistent_orbit_global_none (pairAction pi) (pairDelta delta) idx hidx o a l hcycle hpar
    ⟨hE.val,hE.property⟩

#print axioms GraphBits.graph_iff
#print axioms xor_solve
#print axioms xor_row_cancel
#print axioms xor_rearrange
#print axioms xor_cancel_right2
#print axioms xor_switch
#print axioms forced_inside
#print axioms inflate_constrained
#print axioms restrict_inflate
#print axioms inflate_restrict
#print axioms xor_row_iff
#print axioms rowDiff_inflate_iff
#print axioms core_classes_exact
#print axioms fixed_inflate_iff
#print axioms orbit_recurrence
#print axioms orbit_parity_necessary
#print axioms orbit_no_solution
#print axioms orbit_has_exact_two
#print axioms pairBits_from
#print axioms from_pairBits
#print axioms orderPair_edge
#print axioms pairAction_edge
#print axioms unordered_twisted_iff
#print axioms dependent_eval_eq
#print axioms all_orbits_count
#print axioms inconsistent_orbit_global_none
#print axioms fixed_signed_graph_orbit_count
#print axioms pairAction_inverse
#print axioms pairAction_bijective
#print axioms fixed_signed_graph_orbit_none
#print axioms GraphBits.ext

end SignedNeighborhood
