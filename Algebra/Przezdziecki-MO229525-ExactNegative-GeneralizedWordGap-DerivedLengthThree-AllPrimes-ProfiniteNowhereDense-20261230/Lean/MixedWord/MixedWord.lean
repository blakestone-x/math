import Mathlib.GroupTheory.Solvable
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Fintype.Card
import Mathlib.Tactic
open scoped BigOperators commutatorElement
noncomputable section
namespace MixedWord
universe u v

/-- Six upper-diagonal coordinates of an actual unitriangular 4×4 group. -/
@[ext] structure UT4 (F:Type u) where
  a:F
  b:F
  c:F
  d:F
  e:F
  f:F
  deriving DecidableEq, Fintype

variable {F:Type u} [CommRing F]

def unitUT (F:Type u) [CommRing F]:UT4 F:=⟨0,0,0,0,0,0⟩
def prodUT (x y:UT4 F):UT4 F :=
  ⟨x.a+y.a,x.b+y.b+x.a*y.d,x.c+y.c+x.a*y.e+x.b*y.f,
   x.d+y.d,x.e+y.e+x.d*y.f,x.f+y.f⟩
def invUT (x:UT4 F):UT4 F :=
  ⟨-x.a,-x.b+x.a*x.d,-x.c+x.a*x.e+x.b*x.f-x.a*x.d*x.f,
   -x.d,-x.e+x.d*x.f,-x.f⟩

instance : Group (UT4 F) where
  one:=unitUT F
  mul:=prodUT
  inv:=invUT
  mul_assoc x y z:=by
    change prodUT (prodUT x y) z=prodUT x (prodUT y z)
    ext <;> simp [prodUT] <;> ring
  one_mul x:=by change prodUT (unitUT F) x=x; ext <;> simp [unitUT,prodUT]
  mul_one x:=by change prodUT x (unitUT F)=x; ext <;> simp [unitUT,prodUT]
  inv_mul_cancel x:=by
    change prodUT (invUT x) x=unitUT F
    ext <;> simp [unitUT,prodUT,invUT]
    all_goals ring

def lampB (F:Type u) [CommRing F]:UT4 F:=⟨1,0,0,1,0,0⟩
def conjugate (x g:UT4 F):UT4 F:=x*g*x⁻¹

theorem conjugate_lamp_coords (x:UT4 F) :
    conjugate x (lampB F)=⟨1,x.a-x.d,-x.e-(x.a-x.d)*x.f,1,-x.f,0⟩:=by
  ext <;> simp [conjugate,lampB,show (fun x y:UT4 F=>x*y)=prodUT by rfl,
    show (fun x:UT4 F=>x⁻¹)=invUT by rfl,prodUT,invUT] <;> ring

theorem lamp_commute_iff (x:UT4 F):Commute (conjugate x (lampB F)) (lampB F) ↔ x.f=0:=by
  rw [conjugate_lamp_coords]
  constructor
  · intro h
    have he:=congrArg UT4.c h.eq
    change (prodUT ⟨1,x.a-x.d,-x.e-(x.a-x.d)*x.f,1,-x.f,0⟩ (lampB F)).c=
      (prodUT (lampB F) ⟨1,x.a-x.d,-x.e-(x.a-x.d)*x.f,1,-x.f,0⟩).c at he
    simp [prodUT,lampB] at he
    linear_combination he
  · intro hf
    show (prodUT _ _)=(prodUT _ _)
    ext <;> simp [prodUT,lampB,hf]

section Wreath
variable {G:Type u} {T:Type v} [Group G] [AddCommGroup T]

/-- The unrestricted regular wreath product, in explicit base/shift coordinates. -/
@[ext] structure Wreath (G:Type u) (T:Type v) where
  base:T→G
  shift:T
  
instance [Fintype G] [Fintype T] [DecidableEq T] : Fintype (Wreath G T) :=
  Fintype.ofEquiv ((T→G)×T) ⟨fun z=>⟨z.1,z.2⟩,fun x=>(x.base,x.shift),fun _=>rfl,fun _=>rfl⟩

def unitW (G:Type u) (T:Type v) [Group G] [AddCommGroup T] : Wreath G T:=⟨fun _=>1,0⟩
def prodW (x y:Wreath G T):Wreath G T :=
  ⟨fun i=>x.base i*y.base (i-x.shift),x.shift+y.shift⟩
def invW (x:Wreath G T):Wreath G T :=
  ⟨fun i=>(x.base (i+x.shift))⁻¹,-x.shift⟩

instance : Group (Wreath G T) where
  one:=unitW G T
  mul:=prodW
  inv:=invW
  mul_assoc x y z:=by
    change prodW (prodW x y) z=prodW x (prodW y z)
    apply Wreath.ext
    · funext i
      simp only [prodW]
      rw [mul_assoc,show i-(x.shift+y.shift)=i-x.shift-y.shift by abel]
    · simp [prodW,add_assoc]
  one_mul x:=by
    change prodW (unitW G T) x=x
    apply Wreath.ext
    · funext i
      simp [prodW,unitW]
    · simp [prodW,unitW]
  mul_one x:=by
    change prodW x (unitW G T)=x
    apply Wreath.ext
    · funext i
      simp [prodW,unitW]
    · simp [prodW,unitW]
  inv_mul_cancel x:=by
    change prodW (invW x) x=unitW G T
    apply Wreath.ext
    · funext i
      simp [prodW,invW,unitW,sub_neg_eq_add]
    · simp [prodW,invW,unitW]

variable [DecidableEq T]
def lamp (b:G):Wreath G T :=⟨fun i=>if i=0 then b else 1,0⟩
def conjLamp (x:Wreath G T) (b:G):Wreath G T:=x*lamp b*x⁻¹

theorem conjLamp_shift (x:Wreath G T) (b:G) : (conjLamp x b).shift=0:=by
  change (prodW (prodW x (lamp b)) (invW x)).shift=0
  simp [prodW,invW,lamp]

theorem conjLamp_base (x:Wreath G T) (b:G) (i:T) :
    (conjLamp x b).base i=if i=x.shift then x.base i*b*(x.base i)⁻¹ else 1:=by
  change (prodW (prodW x (lamp b)) (invW x)).base i=_
  simp only [prodW,invW,lamp,add_zero,sub_eq_zero,sub_add_cancel]
  split <;> simp

theorem commute_conjLamp_iff (x:Wreath G T) (b:G) :
    Commute (conjLamp x b) (lamp b) ↔ x.shift≠0 ∨ Commute (x.base 0*b*(x.base 0)⁻¹) b := by
  constructor
  · intro hc
    by_cases ht:x.shift=0
    · right
      have h:=congrArg (fun z:Wreath G T=>z.base 0) hc.eq
      change (prodW (conjLamp x b) (lamp b)).base 0=(prodW (lamp b) (conjLamp x b)).base 0 at h
      simpa only [prodW,conjLamp_shift,lamp,sub_zero,if_pos rfl,conjLamp_base,ht] using h
    · exact Or.inl ht
  · intro hh
    show prodW (conjLamp x b) (lamp b)=prodW (lamp b) (conjLamp x b)
    apply Wreath.ext
    · funext i
      simp only [prodW,lamp,conjLamp_shift,sub_zero,conjLamp_base]
      by_cases hi:i=0
      · subst i
        by_cases ht:x.shift=0
        · have hc:Commute (x.base 0*b*(x.base 0)⁻¹) b:=hh.resolve_left (by simp [ht])
          simpa only [ht,if_pos rfl] using hc.eq
        · simp [Ne.symm ht]
      · simp [hi]
    · simp [prodW,lamp,conjLamp_shift]

end Wreath
section Counting
variable {T:Type v} [AddCommGroup T] [DecidableEq T]

def mixedWord {K:Type*} [Group K] (x g:K):K:=⁅x*g*x⁻¹,g⁆

theorem mixedWord_failure_iff (x:Wreath (UT4 F) T) :
    mixedWord x (lamp (lampB F))≠1 ↔ x.shift=0 ∧ (x.base 0).f≠0:=by
  change ¬(⁅x*lamp (lampB F)*x⁻¹,lamp (lampB F)⁆=1) ↔ _
  rw [commutatorElement_eq_one_iff_commute]
  change ¬ Commute (conjLamp x (lampB F)) (lamp (lampB F)) ↔ _
  rw [commute_conjLamp_iff]
  change ¬(x.shift≠0 ∨ Commute (conjugate (x.base 0) (lampB F)) (lampB F)) ↔ _
  rw [lamp_commute_iff,not_or,not_ne_iff]

def overwrite (f:T→UT4 F) (z:F):T→UT4 F :=
  Function.update f 0 {f 0 with f:=z}

omit [CommRing F] in
theorem overwrite_zero (f:T→UT4 F) (z:F): (overwrite f z 0).f=z:=by simp [overwrite]

omit [CommRing F] in
theorem overwrite_twice (f:T→UT4 F) (z w:F):overwrite (overwrite f z) w=overwrite f w:=by
  funext i
  by_cases hi:i=0
  · subst i
    simp [overwrite]
  · simp [overwrite,Function.update_of_ne hi]

omit [CommRing F] in
theorem overwrite_self (f:T→UT4 F):overwrite f (f 0).f=f:=by
  funext i
  by_cases hi:i=0
  · subst i
    simp [overwrite]
  · simp [overwrite,Function.update_of_ne hi]

def Rest (F:Type u) (T:Type v) [Zero F] [Zero T] := {f:T→UT4 F // (f 0).f=0}

def wreath_split : Wreath (UT4 F) T ≃ T×F×Rest F T where
  toFun x:=⟨x.shift,(x.base 0).f,⟨overwrite x.base 0,overwrite_zero _ _⟩⟩
  invFun z:=⟨overwrite z.2.2.val z.2.1,z.1⟩
  left_inv x:=by
    apply Wreath.ext
    · exact (overwrite_twice _ _ _).trans (overwrite_self _)
    · rfl
  right_inv z:=by
    rcases z with ⟨t,a,r⟩
    simp only
    apply Prod.ext
    · rfl
    · apply Prod.ext
      · exact overwrite_zero _ _
      · apply Subtype.ext
        exact (overwrite_twice _ _ _).trans (by simpa only [r.prop] using overwrite_self r.val)

def failure_split : {x:Wreath (UT4 F) T // mixedWord x (lamp (lampB F))≠1} ≃
    {z:F // z≠0}×Rest F T where
  toFun x:=⟨⟨(x.val.base 0).f,((mixedWord_failure_iff x.val).1 x.prop).2⟩,
    ⟨overwrite x.val.base 0,overwrite_zero _ _⟩⟩
  invFun z:=⟨⟨overwrite z.2.val z.1.val,0⟩,(mixedWord_failure_iff _).2
    ⟨rfl,by simpa only [overwrite_zero] using z.1.prop⟩⟩
  left_inv x:=by
    apply Subtype.ext
    apply Wreath.ext
    · exact (overwrite_twice _ _ _).trans (overwrite_self _)
    · exact ((mixedWord_failure_iff x.val).1 x.prop).1.symm
  right_inv z:=by
    apply Prod.ext
    · apply Subtype.ext
      exact overwrite_zero _ _
    · apply Subtype.ext
      exact (overwrite_twice _ _ _).trans (by simpa only [z.2.prop] using overwrite_self z.2.val)

variable [Fintype F] [Fintype T]
omit [DecidableEq T] in
theorem rest_card_pos : 0<Nat.card (Rest F T):=by
  letI:Nonempty (Rest F T):=⟨⟨fun _=>1,rfl⟩⟩
  letI:Finite (Rest F T):=inferInstanceAs (Finite {f:T→UT4 F // (f 0).f=0})
  exact Nat.card_pos

theorem nonzero_card : Nat.card {z:F // z≠0}=Nat.card F-1:=by
  classical
  rw [Nat.card_eq_fintype_card,Nat.card_eq_fintype_card,
    Fintype.card_subtype_compl (fun z:F=>z=0),Fintype.card_subtype_eq]

omit [Fintype F] [Fintype T] in
theorem wreath_card : Nat.card (Wreath (UT4 F) T)=Nat.card T*Nat.card F*Nat.card (Rest F T):=by
  rw [Nat.card_congr (wreath_split (F:=F) (T:=T)),Nat.card_prod,Nat.card_prod,Nat.mul_assoc]

omit [Fintype T] in
theorem failure_card :
    Nat.card {x:Wreath (UT4 F) T // mixedWord x (lamp (lampB F))≠1}=
      (Nat.card F-1)*Nat.card (Rest F T):=by
  rw [Nat.card_congr (failure_split (F:=F) (T:=T)),Nat.card_prod,nonzero_card]

/-- Exact failure probability of the fixed mixed commutator, for any
    finite coefficient ring and any finite regular abelian shift group. -/
theorem exact_failure_ratio :
    (Nat.card {x:Wreath (UT4 F) T // mixedWord x (lamp (lampB F))≠1}:ℚ)/
        Nat.card (Wreath (UT4 F) T)=(1-1/(Nat.card F:ℚ))/(Nat.card T:ℚ) := by
  have hF:0<Nat.card F:=Nat.card_pos
  have hT:0<Nat.card T:=Nat.card_pos
  have hR:0<Nat.card (Rest F T):=rest_card_pos
  have hF':(Nat.card F:ℚ)≠0:=by exact_mod_cast hF.ne'
  have hT':(Nat.card T:ℚ)≠0:=by exact_mod_cast hT.ne'
  have hR':(Nat.card (Rest F T):ℚ)≠0:=by exact_mod_cast hR.ne'
  rw [failure_card,wreath_card]
  push_cast
  rw [Nat.cast_sub (by omega : 1≤Nat.card F)]
  push_cast
  field_simp [hF',hT',hR']

end Counting
def PrimeWreath (p m:ℕ):=Wreath (UT4 (ZMod p)) (ZMod (p^m))
instance (p m:ℕ):Group (PrimeWreath p m):=inferInstanceAs (Group (Wreath (UT4 (ZMod p)) (ZMod (p^m))))

theorem prime_failure_ratio (p m:ℕ) (hp:Nat.Prime p):
    let G:=PrimeWreath p m
    let g:G:=lamp (lampB (ZMod p))
    (Nat.card {x:G // mixedWord x g≠1}:ℚ)/Nat.card G=(1-1/(p:ℚ))/(p^m:ℕ) := by
  letI:NeZero p:=⟨hp.ne_zero⟩
  letI:NeZero (p^m):=⟨pow_ne_zero _ hp.ne_zero⟩
  dsimp only
  have hh:=exact_failure_ratio (F:=ZMod p) (T:=ZMod (p^m))
  change (Nat.card {x:Wreath (UT4 (ZMod p)) (ZMod (p^m)) // mixedWord x (lamp (lampB (ZMod p)))≠1}:ℚ)/
      Nat.card (Wreath (UT4 (ZMod p)) (ZMod (p^m)))=_
  rw [hh,Nat.card_eq_fintype_card,Nat.card_eq_fintype_card,ZMod.card,ZMod.card]

section Derived
def highUT : Subgroup (UT4 F) where
  carrier:={x|x.a=0 ∧ x.d=0 ∧ x.f=0}
  one_mem':=by change (unitUT F).a=0 ∧ (unitUT F).d=0 ∧ (unitUT F).f=0; simp [unitUT]
  mul_mem' := by
    intro x y hx hy
    change x.a=0 ∧ x.d=0 ∧ x.f=0 at hx
    change y.a=0 ∧ y.d=0 ∧ y.f=0 at hy
    change (prodUT x y).a=0 ∧ (prodUT x y).d=0 ∧ (prodUT x y).f=0
    simp [prodUT,hx,hy]
  inv_mem' := by
    intro x hx
    change x.a=0 ∧ x.d=0 ∧ x.f=0 at hx
    change (invUT x).a=0 ∧ (invUT x).d=0 ∧ (invUT x).f=0
    simp [invUT,hx]

theorem ut_comm_high (x y:UT4 F):⁅x,y⁆∈highUT (F:=F):=by
  change (prodUT (prodUT (prodUT x y) (invUT x)) (invUT y)).a=0 ∧
    (prodUT (prodUT (prodUT x y) (invUT x)) (invUT y)).d=0 ∧
    (prodUT (prodUT (prodUT x y) (invUT x)) (invUT y)).f=0
  simp [prodUT,invUT]

theorem high_commute (x y:UT4 F) (hx:x∈highUT (F:=F)) (hy:y∈highUT (F:=F)):Commute x y:=by
  change x.a=0 ∧ x.d=0 ∧ x.f=0 at hx
  change y.a=0 ∧ y.d=0 ∧ y.f=0 at hy
  show prodUT x y=prodUT y x
  ext <;> simp [prodUT,hx,hy,add_comm]

variable {G:Type u} {T:Type v} [Group G] [AddCommGroup T]
def baseOnly : Subgroup (Wreath G T) where
  carrier:={x|x.shift=0}
  one_mem':=rfl
  mul_mem' := by
    intro x y hx hy
    change x.shift=0 at hx
    change y.shift=0 at hy
    change x.shift+y.shift=0
    simp [hx,hy]
  inv_mem' := by
    intro x hx
    change x.shift=0 at hx
    change -x.shift=0
    simp [hx]

theorem comm_shift (x y:Wreath G T): ⁅x,y⁆∈baseOnly (G:=G) (T:=T):=by
  change x.shift+y.shift+(-x.shift)+(-y.shift)=0
  abel

theorem base_mul_zero (x y:Wreath G T) (hx:x.shift=0) (i:T):
    (x*y).base i=x.base i*y.base i:=by change x.base i*y.base (i-x.shift)=_; rw [hx,sub_zero]
theorem base_inv_zero (x:Wreath G T) (hx:x.shift=0) (i:T):
    (x⁻¹).base i=(x.base i)⁻¹:=by change (x.base (i+x.shift))⁻¹=_; rw [hx,add_zero]

theorem comm_base_zero (x y:Wreath G T) (hx:x.shift=0) (hy:y.shift=0) (i:T):
    (⁅x,y⁆).base i=⁅x.base i,y.base i⁆:=by
  change (prodW (prodW (prodW x y) (invW x)) (invW y)).base i=_
  simp [prodW,invW,hx,hy,commutatorElement_def]

def baseHigh (D:Subgroup G):Subgroup (Wreath G T) where
  carrier:={x|x.shift=0 ∧ ∀i,x.base i∈D}
  one_mem':=⟨rfl,fun _=>D.one_mem⟩
  mul_mem':=by
    intro x y hx hy
    change x.shift=0 ∧ ∀i,x.base i∈D at hx
    change y.shift=0 ∧ ∀i,y.base i∈D at hy
    refine ⟨by change x.shift+y.shift=0; simp [hx.1,hy.1],?_⟩
    intro i
    rw [base_mul_zero x y hx.1]
    exact D.mul_mem (hx.2 i) (hy.2 i)
  inv_mem':=by
    intro x hx
    change x.shift=0 ∧ ∀i,x.base i∈D at hx
    refine ⟨by change -x.shift=0; simp [hx.1],?_⟩
    intro i
    rw [base_inv_zero x hx.1]
    exact D.inv_mem (hx.2 i)

theorem wreath_derived_one_le :derivedSeries (Wreath G T) 1≤baseOnly (G:=G) (T:=T):=by
  rw [derivedSeries_succ,derivedSeries_zero]
  exact Subgroup.commutator_le.2 (fun x _ y _=>comm_shift x y)

theorem wreath_derived_two_le :
    derivedSeries (Wreath (UT4 F) T) 2≤baseHigh (T:=T) (highUT (F:=F)):=by
  rw [derivedSeries_succ]
  apply Subgroup.commutator_le.2
  intro x hx y hy
  have hx':x.shift=0:=wreath_derived_one_le hx
  have hy':y.shift=0:=wreath_derived_one_le hy
  refine ⟨comm_shift x y,?_⟩
  intro i
  rw [comm_base_zero x y hx' hy']
  exact ut_comm_high _ _

theorem baseHigh_commute (x y:Wreath (UT4 F) T)
    (hx:x∈baseHigh (highUT (F:=F))) (hy:y∈baseHigh (highUT (F:=F))):Commute x y:=by
  change x.shift=0 ∧ ∀i,x.base i∈highUT (F:=F) at hx
  change y.shift=0 ∧ ∀i,y.base i∈highUT (F:=F) at hy
  show prodW x y=prodW y x
  apply Wreath.ext
  · funext i
    simp only [prodW,hx.1,hy.1,sub_zero]
    exact (high_commute _ _ (hx.2 i) (hy.2 i)).eq
  · simp [prodW,hx.1,hy.1]

theorem wreath_derived_three_eq_bot :derivedSeries (Wreath (UT4 F) T) 3=⊥:=by
  rw [derivedSeries_succ,eq_bot_iff]
  apply Subgroup.commutator_le.2
  intro x hx y hy
  exact Subgroup.mem_bot.2 (commutatorElement_eq_one_iff_commute.2
    (baseHigh_commute x y (wreath_derived_two_le hx) (wreath_derived_two_le hy)))

def shiftOnly (t:T):Wreath G T:=⟨fun _=>1,t⟩

variable [DecidableEq T]
theorem comm_lamp_shift_base_zero (g:G) (t:T) (ht:t≠0):
    (⁅lamp (T:=T) g,shiftOnly (G:=G) t⁆).base 0=g:=by
  change (prodW (prodW (prodW (lamp g) (shiftOnly t)) (invW (lamp g))) (invW (shiftOnly t))).base 0=g
  simp [prodW,invW,lamp,shiftOnly,ht]

def elem12 (F:Type u) [CommRing F]:UT4 F:=⟨1,0,0,0,0,0⟩
def elem23 (F:Type u) [CommRing F]:UT4 F:=⟨0,0,0,1,0,0⟩

theorem elem_noncommute [Nontrivial F] : ¬Commute (elem12 F) (elem23 F):=by
  intro h
  have he:=congrArg UT4.b h.eq
  change (prodUT (elem12 F) (elem23 F)).b=(prodUT (elem23 F) (elem12 F)).b at he
  simp [prodUT,elem12,elem23] at he

theorem wreath_derived_two_ne_bot [Nontrivial F] (t:T) (ht:t≠0):
    derivedSeries (Wreath (UT4 F) T) 2≠⊥:=by
  let x:Wreath (UT4 F) T:=⁅lamp (T:=T) (elem12 F),shiftOnly (G:=UT4 F) t⁆
  let y:Wreath (UT4 F) T:=⁅lamp (T:=T) (elem23 F),shiftOnly (G:=UT4 F) t⁆
  have hx:x∈derivedSeries (Wreath (UT4 F) T) 1:=by
    rw [derivedSeries_succ,derivedSeries_zero]
    exact Subgroup.commutator_mem_commutator (Subgroup.mem_top _) (Subgroup.mem_top _)
  have hy:y∈derivedSeries (Wreath (UT4 F) T) 1:=by
    rw [derivedSeries_succ,derivedSeries_zero]
    exact Subgroup.commutator_mem_commutator (Subgroup.mem_top _) (Subgroup.mem_top _)
  have hcomm:⁅x,y⁆∈derivedSeries (Wreath (UT4 F) T) 2:=by
    rw [derivedSeries_succ]
    exact Subgroup.commutator_mem_commutator hx hy
  intro he
  rw [he] at hcomm
  have h1:=Subgroup.mem_bot.1 hcomm
  have h2:=congrArg (fun z:Wreath (UT4 F) T=>z.base 0) h1
  change (⁅x,y⁆).base 0=1 at h2
  rw [comm_base_zero x y (wreath_derived_one_le hx) (wreath_derived_one_le hy)] at h2
  have hx0:x.base 0=elem12 F:=comm_lamp_shift_base_zero _ _ ht
  have hy0:y.base 0=elem23 F:=comm_lamp_shift_base_zero _ _ ht
  rw [hx0,hy0] at h2
  exact elem_noncommute (commutatorElement_eq_one_iff_commute.1 h2)

end Derived
def utEquiv (F:Type u):UT4 F≃F×F×F×F×F×F where
  toFun x:=⟨x.a,x.b,x.c,x.d,x.e,x.f⟩
  invFun z:=⟨z.1,z.2.1,z.2.2.1,z.2.2.2.1,z.2.2.2.2.1,z.2.2.2.2.2⟩
  left_inv x:=by cases x; rfl
  right_inv z:=by rcases z with ⟨a,b,c,d,e,f⟩; rfl

theorem card_ut (F:Type u):Nat.card (UT4 F)=Nat.card F^6:=by
  rw [Nat.card_congr (utEquiv F)]
  simp only [Nat.card_prod]
  ring

theorem card_regular_wreath (G:Type u) (T:Type v) [Finite T] :
    Nat.card (Wreath G T)=Nat.card G^Nat.card T*Nat.card T:=by
  let e:Wreath G T≃(T→G)×T:=⟨fun x=>(x.base,x.shift),fun z=>⟨z.1,z.2⟩,fun _=>rfl,fun _=>rfl⟩
  rw [Nat.card_congr e,Nat.card_prod,Nat.card_fun]

theorem card_prime_wreath (p m:ℕ) (hp:Nat.Prime p):
    Nat.card (PrimeWreath p m)=p^(6*p^m+m):=by
  letI:NeZero (p^m):=⟨pow_ne_zero _ hp.ne_zero⟩
  unfold PrimeWreath
  rw [card_regular_wreath,card_ut,Nat.card_zmod,Nat.card_zmod,←pow_mul,←pow_add]

theorem prime_wreath_p_group (p m:ℕ) (hp:Nat.Prime p):IsPGroup p (PrimeWreath p m):=
  IsPGroup.of_card (card_prime_wreath p m hp)

theorem prime_wreath_derived_length (p m:ℕ) (hp:Nat.Prime p) (hm:0<m):
    derivedSeries (PrimeWreath p m) 3=⊥ ∧ derivedSeries (PrimeWreath p m) 2≠⊥:=by
  letI:Fact (1<p):=⟨hp.one_lt⟩
  letI:Fact (1<p^m):=⟨Nat.one_lt_pow (by omega) hp.one_lt⟩
  exact ⟨wreath_derived_three_eq_bot (F:=ZMod p) (T:=ZMod (p^m)),
    wreath_derived_two_ne_bot (F:=ZMod p) (1:ZMod (p^m)) one_ne_zero⟩

def failureFraction {K:Type*} [Group K] (g:K):ℚ:=
  (Nat.card {x:K // mixedWord x g≠1}:ℚ)/Nat.card K

/-- For every prime and every positive rational tolerance, an actual finite
    p-group of derived length exactly three and one constant give a nonlaw
    with strictly positive failure probability below that tolerance. -/
theorem all_prime_mixed_word_counterexample (p:ℕ) (hp:Nat.Prime p) (ε:ℚ) (hε:0<ε):
    ∃ m:ℕ,0<m ∧ IsPGroup p (PrimeWreath p m) ∧
      derivedSeries (PrimeWreath p m) 3=⊥ ∧ derivedSeries (PrimeWreath p m) 2≠⊥ ∧
      let g:PrimeWreath p m:=lamp (lampB (ZMod p))
      0<failureFraction g ∧ failureFraction g<ε:=by
  obtain ⟨m,hm⟩:=exists_nat_gt (1/ε+1)
  have hposm:0<m:=by
    have hh:0<(m:ℚ):=by linarith [one_div_pos.mpr hε]
    exact_mod_cast hh
  have hP:0<(p:ℚ):=by exact_mod_cast hp.pos
  have hP':1<(p:ℚ):=by exact_mod_cast hp.one_lt
  have hpm:0<(p^m:ℕ):=pow_pos hp.pos _
  have hpm':0<((p^m:ℕ):ℚ):=by exact_mod_cast hpm
  have hbig:m<p^m:=Nat.lt_pow_self hp.one_lt
  have hbig':(m:ℚ)<((p^m:ℕ):ℚ):=by exact_mod_cast hbig
  have hrec:1/((p^m:ℕ):ℚ)<ε:=by
    apply (div_lt_iff₀ hpm').2
    have hh:1/ε<((p^m:ℕ):ℚ):=by linarith [hm,hbig']
    nlinarith only [(div_lt_iff₀ hε).1 hh]
  have hnum:0<1-1/(p:ℚ):=by
    have hh:=one_div_lt_one_div_of_lt (by norm_num:0<(1:ℚ)) hP'
    norm_num at hh
    rw [←one_div] at hh
    exact sub_pos.mpr hh
  have hnum':1-1/(p:ℚ)≤1:=by linarith [one_div_pos.mpr hP]
  obtain ⟨h3,h2⟩:=prime_wreath_derived_length p m hp hposm
  refine ⟨m,hposm,prime_wreath_p_group p m hp,h3,h2,?_⟩
  dsimp only [failureFraction]
  have hh:=prime_failure_ratio p m hp
  dsimp only at hh
  rw [hh]
  exact ⟨div_pos hnum hpm',(div_le_div_of_nonneg_right hnum' hpm'.le).trans_lt hrec⟩

theorem prime_wreath_finite (p m:ℕ) (hp:Nat.Prime p):Finite (PrimeWreath p m):=by
  letI:NeZero p:=⟨hp.ne_zero⟩
  letI:NeZero (p^m):=⟨pow_ne_zero _ hp.ne_zero⟩
  exact Finite.of_fintype (Wreath (UT4 (ZMod p)) (ZMod (p^m)))

theorem no_real_uniform_gap (p:ℕ) (hp:Nat.Prime p) (ε:ℝ) (hε:0<ε):
    ∃ m:ℕ,0<m ∧ Finite (PrimeWreath p m) ∧ IsPGroup p (PrimeWreath p m) ∧
      derivedSeries (PrimeWreath p m) 3=⊥ ∧ derivedSeries (PrimeWreath p m) 2≠⊥ ∧
      let g:PrimeWreath p m:=lamp (lampB (ZMod p))
      0<(failureFraction g:ℝ) ∧ (failureFraction g:ℝ)<ε:=by
  obtain ⟨q,hq0,hqε⟩:=exists_rat_btwn hε
  obtain ⟨m,hm,hpG,h3,h2,hlo,hhi⟩:=all_prime_mixed_word_counterexample p hp q (Rat.cast_pos.1 hq0)
  exact ⟨m,hm,prime_wreath_finite p m hp,hpG,h3,h2,Rat.cast_pos.2 hlo,(Rat.cast_lt.2 hhi).trans hqε⟩

end MixedWord

#print axioms MixedWord.conjugate_lamp_coords
#print axioms MixedWord.lamp_commute_iff
#print axioms MixedWord.conjLamp_shift
#print axioms MixedWord.conjLamp_base
#print axioms MixedWord.commute_conjLamp_iff
#print axioms MixedWord.mixedWord_failure_iff
#print axioms MixedWord.overwrite_zero
#print axioms MixedWord.overwrite_twice
#print axioms MixedWord.overwrite_self
#print axioms MixedWord.rest_card_pos
#print axioms MixedWord.nonzero_card
#print axioms MixedWord.wreath_card
#print axioms MixedWord.failure_card
#print axioms MixedWord.exact_failure_ratio
#print axioms MixedWord.prime_failure_ratio
#print axioms MixedWord.ut_comm_high
#print axioms MixedWord.high_commute
#print axioms MixedWord.comm_shift
#print axioms MixedWord.base_mul_zero
#print axioms MixedWord.base_inv_zero
#print axioms MixedWord.comm_base_zero
#print axioms MixedWord.wreath_derived_one_le
#print axioms MixedWord.wreath_derived_two_le
#print axioms MixedWord.baseHigh_commute
#print axioms MixedWord.wreath_derived_three_eq_bot
#print axioms MixedWord.comm_lamp_shift_base_zero
#print axioms MixedWord.elem_noncommute
#print axioms MixedWord.wreath_derived_two_ne_bot
#print axioms MixedWord.card_ut
#print axioms MixedWord.card_regular_wreath
#print axioms MixedWord.card_prime_wreath
#print axioms MixedWord.prime_wreath_p_group
#print axioms MixedWord.prime_wreath_derived_length
#print axioms MixedWord.all_prime_mixed_word_counterexample
#print axioms MixedWord.prime_wreath_finite
#print axioms MixedWord.no_real_uniform_gap
