import ArslanDualRows
open scoped BigOperators
namespace ArslanCert
open ArslanTwo ArslanDualRows

/-- Canonical binary encoding: first coordinate is the high bit. -/
def word (m : ℕ) : Fin 8 → Bool := fun a => m.testBit (7-a.val)

def loadI (w : Fin 8→Bool) (i : ℕ) (p : Bool) (a : Fin 8) : ℤ :=
  if a.val < i ∧ w a=p then 1 else 0

def deltaI (i : ℕ) (a : Fin 8) : ℤ := if a.val=i then 1 else 0

def compI (w : Fin 8→Bool) (i a : Fin 8) : ℤ :=
  loadI w i (w i) a-loadI w i (!w i) a

def baseI (l j : Fin 8→Bool) : BaseRow→Fin 8→ℤ
  | Sum.inl i,a => deltaI (i+1) a-deltaI i a
  | Sum.inr (Sum.inl i),a => compI l i a
  | Sum.inr (Sum.inr i),a =>
      if jobs (wordExtend j) i (!j i)≤jobs (wordExtend j) i (j i) then compI j i a else 0

def makeAI (l j : Fin 8→Bool) : MakespanRow→Fin 8→ℤ
  | Sum.inl r,a => baseI l j r a
  | Sum.inr p,a => loadI j 8 p a

def makeBI : MakespanRow→ℤ
  | Sum.inl _ => 0
  | Sum.inr _ => 1

def makeCI (l : Fin 8→Bool) (p : Bool) : Fin 8→ℤ := loadI l 8 p

def minAI (l j : Fin 8→Bool) (target : Bool) : MinloadRow→MinloadCol→ℤ
  | Sum.inl r,Sum.inl a => baseI l j r a
  | Sum.inl _,Sum.inr _ => 0
  | Sum.inr (Sum.inl p),Sum.inl a => -loadI j 8 p a
  | Sum.inr (Sum.inl _),Sum.inr _ => 1
  | Sum.inr (Sum.inr _),Sum.inl a => loadI l 8 target a
  | Sum.inr (Sum.inr _),Sum.inr _ => 0

def minBI : MinloadRow→ℤ
  | Sum.inl _ => 0
  | Sum.inr (Sum.inl _) => 0
  | Sum.inr (Sum.inr _) => 1

def minCI : MinloadCol→ℤ
  | Sum.inl _ => 0
  | Sum.inr _ => 1

theorem loadI_cast (w : Fin 8→Bool) (i : ℕ) (p : Bool) (a : Fin 8) :
    (loadI w i p a:ℝ)=loadCoeff (wordExtend w) i p a := by
  simp [loadI,loadCoeff,wordExtend,a.isLt,apply_ite]

theorem deltaI_cast (i : ℕ) (a : Fin 8) :
    (deltaI i a:ℝ)=deltaCoeff i a := by simp [deltaI,deltaCoeff,apply_ite]

theorem compI_cast (w : Fin 8→Bool) (i a : Fin 8) :
    (compI w i a:ℝ)=compCoeff (wordExtend w) i a := by
  simp [compI,compCoeff,loadI_cast,wordExtend,i.isLt]

theorem baseI_cast (l j : Fin 8→Bool) (r : BaseRow) (a : Fin 8) :
    (baseI l j r a:ℝ)=baseA (wordExtend l) (wordExtend j) r a := by
  rcases r with i|i
  · simp [baseI,baseA,deltaI_cast]
  · rcases i with i|i
    · simp [baseI,baseA,compI_cast]
    · have he : wordExtend j i=j i := by simp [wordExtend,i.isLt]
      simp only [baseI,baseA,he,apply_ite,compI_cast,Int.cast_zero]
      split <;> simp_all

theorem makeAI_cast (l j : Fin 8→Bool) (r : MakespanRow) (a : Fin 8) :
    (makeAI l j r a:ℝ)=makeA (wordExtend l) (wordExtend j) r a := by
  rcases r with r|r <;> simp [makeAI,makeA,baseI_cast,loadI_cast]

theorem makeBI_cast (r : MakespanRow) : (makeBI r:ℝ)=makeB r := by
  rcases r with r|r <;> simp [makeBI,makeB]

theorem makeCI_cast (l : Fin 8→Bool) (p : Bool) (a : Fin 8) :
    (makeCI l p a:ℝ)=makeC (wordExtend l) p a := by exact loadI_cast _ _ _ _

theorem minAI_cast (l j : Fin 8→Bool) (p : Bool) (r : MinloadRow) (a : MinloadCol) :
    (minAI l j p r a:ℝ)=minA (wordExtend l) (wordExtend j) p r a := by
  rcases r with r|r <;> rcases a with a|a
  · simp [minAI,minA,baseI_cast]
  · simp [minAI,minA]
  · rcases r with r|r <;> simp [minAI,minA,loadI_cast]
  · rcases r with r|r <;> simp [minAI,minA]

theorem minBI_cast (r : MinloadRow) : (minBI r:ℝ)=minB r := by
  rcases r with r|r
  · simp [minBI,minB]
  · rcases r with r|r <;> simp [minBI,minB]

theorem minCI_cast (a : MinloadCol) : (minCI a:ℝ)=minC a := by
  rcases a with a|a <;> simp [minCI,minC]

/-- Sparse nonnegative integer numerator vector over a common denominator. -/
structure Cert (R : Type) where
  den : ℕ
  entries : List (R × ℕ)

def eval {R : Type} (c : Cert R) (f : R→ℤ) : ℤ :=
  (c.entries.map fun p => (p.2:ℤ)*f p.1).sum

noncomputable def mass {R : Type} [DecidableEq R] (l : List (R×ℕ)) (r : R) : ℝ :=
  (l.map fun p => if p.1=r then (p.2:ℝ) else 0).sum

theorem mass_nonneg {R : Type} [DecidableEq R] (l : List (R×ℕ)) (r : R) :
    0≤mass l r := by
  induction l with
  | nil => simp [mass]
  | cons a l ih =>
    have h : 0≤(if a.1=r then (a.2:ℝ) else 0) := by split <;> positivity
    simpa only [mass,List.map_cons,List.sum_cons] using add_nonneg h ih


theorem mass_dot {R : Type} [Fintype R] [DecidableEq R] (l : List (R×ℕ)) (f : R→ℤ) :
    ∑ r:R,mass l r*(f r:ℝ)=((l.map fun p => (p.2:ℤ)*f p.1).sum:ℝ) := by
  induction l with
  | nil => simp [mass]
  | cons a l ih =>
    have h : ∑ r:R,(if a.1=r then (a.2:ℝ) else 0)*(f r:ℝ)=(a.2:ℝ)*f a.1 := by
      simp only [ite_mul,zero_mul]
      simp [eq_comm]
    have hm : ∀ r:R,mass (a::l) r=(if a.1=r then (a.2:ℝ) else 0)+mass l r := by intro r; rfl
    simp only [hm,add_mul,Finset.sum_add_distrib,h,ih,List.map_cons,List.sum_cons,Int.cast_add,Int.cast_mul,Int.cast_natCast]

def CheckMake (l j : Fin 8→Bool) (p : Bool) (c : Cert MakespanRow) : Prop :=
  0<c.den ∧ (∀ a:Fin 8,(c.den:ℤ)*makeCI l p a≤eval c (fun r => makeAI l j r a)) ∧
    10*eval c makeBI≤11*(c.den:ℤ)

def CheckMin (l j : Fin 8→Bool) (p : Bool) (c : Cert MinloadRow) : Prop :=
  0<c.den ∧ (∀ a:MinloadCol,(c.den:ℤ)*minCI a≤eval c (fun r => minAI l j p r a)) ∧
    9*eval c minBI≤10*(c.den:ℤ)

instance (l j : Fin 8→Bool) (p : Bool) (c : Cert MakespanRow) : Decidable (CheckMake l j p c) := by unfold CheckMake; infer_instance
instance (l j : Fin 8→Bool) (p : Bool) (c : Cert MinloadRow) : Decidable (CheckMin l j p c) := by unfold CheckMin; infer_instance

theorem check_make_sound (l j : Fin 8→Bool) (p : Bool) (c : Cert MakespanRow)
    (hc : CheckMake l j p c) :
    ∃ y:MakespanRow→ℝ,(∀ i,0≤y i)∧
      (∀ a,makeC (wordExtend l) p a≤∑ i:MakespanRow,y i*makeA (wordExtend l) (wordExtend j) i a)∧
      (∑ i:MakespanRow,y i*makeB i)≤(11/10:ℝ) := by
  classical
  rcases hc with ⟨hd,hcols,hval⟩
  have hdR : (0:ℝ)<c.den := by exact_mod_cast hd
  let y : MakespanRow→ℝ := fun r => mass c.entries r / c.den
  have hdot (f : MakespanRow→ℤ) : ∑ r:MakespanRow,y r*(f r:ℝ)=(eval c f:ℝ)/c.den := by
    conv=> lhs; arg 2; ext r; rw [show y r*(f r:ℝ)=mass c.entries r*(f r:ℝ)/c.den by dsimp [y]; ring]
    rw [← Finset.sum_div,mass_dot]; rfl
  refine ⟨y,fun i => div_nonneg (mass_nonneg _ _) hdR.le,?_ ,?_⟩
  · intro a
    simp only [← makeAI_cast,← makeCI_cast]
    rw [hdot]
    apply (le_div_iff₀ hdR).mpr
    have hh : (c.den:ℝ)*(makeCI l p a:ℝ)≤(eval c (fun r=>makeAI l j r a):ℝ) := by exact_mod_cast hcols a
    linarith
  · simp only [← makeBI_cast]
    rw [hdot]
    apply (div_le_iff₀ hdR).mpr
    have hh : (10:ℝ)*(eval c makeBI:ℝ)≤11*(c.den:ℝ) := by exact_mod_cast hval
    linarith

theorem check_min_sound (l j : Fin 8→Bool) (p : Bool) (c : Cert MinloadRow)
    (hc : CheckMin l j p c) :
    ∃ y:MinloadRow→ℝ,(∀ i,0≤y i)∧
      (∀ a,minC a≤∑ i:MinloadRow,y i*minA (wordExtend l) (wordExtend j) p i a)∧
      (∑ i:MinloadRow,y i*minB i)≤(10/9:ℝ) := by
  classical
  rcases hc with ⟨hd,hcols,hval⟩
  have hdR : (0:ℝ)<c.den := by exact_mod_cast hd
  let y : MinloadRow→ℝ := fun r => mass c.entries r / c.den
  have hdot (f : MinloadRow→ℤ) : ∑ r:MinloadRow,y r*(f r:ℝ)=(eval c f:ℝ)/c.den := by
    conv=> lhs; arg 2; ext r; rw [show y r*(f r:ℝ)=mass c.entries r*(f r:ℝ)/c.den by dsimp [y]; ring]
    rw [← Finset.sum_div,mass_dot]; rfl
  refine ⟨y,fun i => div_nonneg (mass_nonneg _ _) hdR.le,?_ ,?_⟩
  · intro a
    simp only [← minAI_cast,← minCI_cast]
    rw [hdot]
    apply (le_div_iff₀ hdR).mpr
    have hh : (c.den:ℝ)*(minCI a:ℝ)≤(eval c (fun r=>minAI l j p r a):ℝ) := by exact_mod_cast hcols a
    linarith
  · simp only [← minBI_cast]
    rw [hdot]
    apply (div_le_iff₀ hdR).mpr
    have hh : (9:ℝ)*(eval c minBI:ℝ)≤10*(c.den:ℝ) := by exact_mod_cast hval
    linarith

def getCert {R : Type} (l : List (Cert R)) (i : Fin 128) (p : Bool) : Cert R :=
  l.getD (2*i.val+(if p then 1 else 0)) ⟨0,[]⟩

end ArslanCert

#print axioms ArslanCert.loadI_cast
#print axioms ArslanCert.deltaI_cast
#print axioms ArslanCert.compI_cast
#print axioms ArslanCert.baseI_cast
#print axioms ArslanCert.makeAI_cast
#print axioms ArslanCert.makeBI_cast
#print axioms ArslanCert.makeCI_cast
#print axioms ArslanCert.minAI_cast
#print axioms ArslanCert.minBI_cast
#print axioms ArslanCert.minCI_cast
#print axioms ArslanCert.mass_nonneg
#print axioms ArslanCert.mass_dot
#print axioms ArslanCert.check_make_sound
#print axioms ArslanCert.check_min_sound
