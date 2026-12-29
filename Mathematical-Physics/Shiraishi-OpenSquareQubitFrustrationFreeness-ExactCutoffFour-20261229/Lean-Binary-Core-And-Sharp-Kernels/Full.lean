import Mathlib.Data.Int.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Fintype.Pi
import Mathlib.Tactic
namespace PU2

structure Rel where
  r00 : Bool
  r01 : Bool
  r10 : Bool
  r11 : Bool

def allows (R : Rel) : Bool → Bool → Bool
  | false,false => R.r00
  | false,true => R.r01
  | true,false => R.r10
  | true,true => R.r11

def walk4 (R : Rel) (a b c d : Bool) : Prop :=
  allows R a b=true ∧ allows R b c=true ∧ allows R c d=true

def loops (R : Rel) : Prop := R.r00=true ∧ R.r11=true
def crosses (R : Rel) : Prop := R.r01=true ∧ R.r10=true

theorem row_classification (R : Rel) :
    (∃a b c d,walk4 R a b c d) →
    loops R ∨ crosses R ∨
    ∃s : Bool,allows R s s=true ∧
      ∀a b c d,walk4 R a b c d → b=s ∧ c=s := by
  unfold walk4 loops crosses
  rcases R with ⟨a,b,c,d⟩
  cases a <;> cases b <;> cases c <;> cases d <;> decide

abbrev OpenGrid (D : ℕ) := Fin D→Fin 4

def step4 {D : ℕ} (p : OpenGrid D) (i : Fin D) : OpenGrid D :=
    Function.update p i (p i+1)

def openValid {D : ℕ} (R : Fin D→Rel) (v : OpenGrid D→Bool) : Prop :=
    ∀p i,p i≠3 → allows (R i) (v p) (v (step4 p i))=true

theorem row_valid {D : ℕ} (R : Fin D→Rel) (v : OpenGrid D→Bool)
    (h : openValid R v) (p : OpenGrid D) (i : Fin D) :
    walk4 (R i) (v (Function.update p i 0)) (v (Function.update p i 1))
      (v (Function.update p i 2)) (v (Function.update p i 3)) := by
  refine ⟨?_,?_,?_⟩
  · have he := h (Function.update p i 0) i (by simp)
    simpa [step4,Function.update_idem] using he
  · have he := h (Function.update p i 1) i (by simp)
    simpa [step4,Function.update_idem] using he
  · have he := h (Function.update p i 2) i (by simp)
    simpa [step4,Function.update_idem] using he

/- If one direction lacks both pairs, four-site paths force a
   constant interior slab, giving a loop in every other direction. -/
theorem forced_slab_constant {D : ℕ} (R : Fin D→Rel) (v : OpenGrid D→Bool)
    (h : openValid R v) (i : Fin D) (hL : ¬loops (R i)) (hC : ¬crosses (R i)) :
    ∃s : Bool,∀j : Fin D,allows (R j) s s=true := by
  let p0 : OpenGrid D := fun _ => 0
  have hw := row_valid R v h p0 i
  have hclass := row_classification (R i) ⟨_,_,_,_,hw⟩
  rcases hclass with hbad|hbad|⟨s,hs,hrow⟩
  · exact False.elim (hL hbad)
  · exact False.elim (hC hbad)
  · have slab : ∀p : OpenGrid D,p i=1 → v p=s := by
      intro p hp
      have he := (hrow _ _ _ _ (row_valid R v h p i)).1
      have hup : Function.update p i 1=p := by rw [←hp,Function.update_eq_self]
      simpa [hup] using he
    refine ⟨s,?_⟩
    intro j
    by_cases he : j=i
    · simpa [he] using hs
    · let p := Function.update p0 i 1
      have hi : p i=1 := by simp [p]
      have hj : p j≠3 := by simp [p,p0,Function.update_of_ne he]
      have hnext : (step4 p j) i=1 := by simp [step4,Function.update_of_ne (Ne.symm he),hi]
      have he := h p j hj
      rw [slab p hi,slab _ hnext] at he
      exact he

abbrev Lattice (D : ℕ) := Fin D→ℤ

def stepZ {D : ℕ} (p : Lattice D) (i : Fin D) (s : ℤ) : Lattice D :=
  Function.update p i (p i+s)

def infiniteValid {D : ℕ} (R : Fin D→Rel) (v : Lattice D→Bool) : Prop :=
    ∀p i,allows (R i) (v p) (v (stepZ p i 1))=true

def periodTwo {D : ℕ} (v : Lattice D→Bool) : Prop :=
    ∀p i,v (stepZ p i 2)=v p

def alt {D : ℕ} (R : Fin D→Rel) (i : Fin D) : Bool :=
    !(R i).r00 || !(R i).r11

def phase {D : ℕ} (R : Fin D→Rel) (p : Lattice D) : ℤ :=
    ∑ i : Fin D, if alt R i then p i else 0

def periodicAssignment {D : ℕ} (R : Fin D→Rel) (p : Lattice D) : Bool :=
    decide (phase R p %2=1)

theorem phase_step {D : ℕ} (R : Fin D→Rel) (p : Lattice D) (i : Fin D) (s : ℤ) :
    phase R (stepZ p i s)=phase R p+(if alt R i then s else 0) := by
  unfold phase
  have h1 := Finset.sum_erase_add (Finset.univ : Finset (Fin D)) (fun j => if alt R j then (stepZ p i s) j else 0) (Finset.mem_univ i)
  have h2 := Finset.sum_erase_add (Finset.univ : Finset (Fin D)) (fun j => if alt R j then p j else 0) (Finset.mem_univ i)
  rw [←h1,←h2]
  have he : (∑ j ∈ (Finset.univ : Finset (Fin D)).erase i, if alt R j then (stepZ p i s) j else 0)=
      ∑ j ∈ (Finset.univ : Finset (Fin D)).erase i, if alt R j then p j else 0 := by
    apply Finset.sum_congr rfl
    intro j hj
    simp [stepZ,Function.update_of_ne (Finset.mem_erase.mp hj).1]
  rw [he]
  cases h : alt R i <;> simp [h,stepZ]; omega

theorem periodic_two {D : ℕ} (R : Fin D→Rel) :
    periodTwo (periodicAssignment R) := by
  intro p i
  unfold periodicAssignment
  rw [phase_step]
  cases alt R i <;> simp

theorem periodic_valid {D : ℕ} (R : Fin D→Rel)
    (h : ∀i,loops (R i) ∨ crosses (R i)) :
    infiniteValid R (periodicAssignment R) := by
  intro p i
  have hp := phase_step R p i 1
  by_cases ha : alt R i=true
  · have hc : crosses (R i) := by
      rcases h i with hl|hc
      · unfold loops at hl
        simp [alt,hl.1,hl.2] at ha
      · exact hc
    have hdiff : periodicAssignment R (stepZ p i 1) ≠ periodicAssignment R p := by
      unfold periodicAssignment
      simp only [hp,ha,if_true]
      by_cases hz : phase R p%2=1
      · have hz2 : (phase R p+1)%2≠1 := by omega
        simp [hz,hz2]
      · have hz2 : (phase R p+1)%2=1 := by omega
        simp [hz,hz2]
    unfold crosses at hc
    revert hdiff
    generalize h1 : periodicAssignment R p=a
    generalize h2 : periodicAssignment R (stepZ p i 1)=b
    cases a <;> cases b <;> simp [allows,hc.1,hc.2]
  · have he : alt R i=false := Bool.eq_false_of_not_eq_true ha
    have hl : loops (R i) := by
      simp [alt] at he
      exact he
    have hs : periodicAssignment R (stepZ p i 1)=periodicAssignment R p := by
      unfold periodicAssignment
      simp [hp,he]
    rw [hs]
    unfold loops at hl
    cases (periodicAssignment R p) <;> simp [allows,hl.1,hl.2]

theorem binary_open_four_extension {D : ℕ} (R : Fin D→Rel) (v : OpenGrid D→Bool)
    (h : openValid R v) : ∃w : Lattice D→Bool,infiniteValid R w ∧ periodTwo w := by
  classical
  by_cases he : ∀i,loops (R i) ∨ crosses (R i)
  · exact ⟨periodicAssignment R,periodic_valid R he,periodic_two R⟩
  · push Not at he
    obtain ⟨i,hL,hC⟩ := he
    obtain ⟨s,hs⟩ := forced_slab_constant R v h i hL hC
    exact ⟨fun _ => s,fun _ i => hs i,fun _ _ => rfl⟩


/- Odd periodic binary torus: the entire vertex count is odd. Every
   forbidden loop injects sites of one color into the other across its
   cyclic step. Opposite exclusions force equal cardinalities, impossible. -/
abbrev Torus (D L : ℕ) := Fin D→Fin L

def cyclicNext {L : ℕ} (x : Fin L) : Fin L :=
    if h : x.val+1<L then ⟨x.val+1,h⟩ else ⟨0,by omega⟩

theorem cyclicNext_val {L : ℕ} (x : Fin L) :
    (cyclicNext x).val=if x.val+1<L then x.val+1 else 0 := by
  unfold cyclicNext
  split <;> rfl

theorem cyclicNext_injective (L : ℕ) : Function.Injective (@cyclicNext L) := by
  intro x y h
  apply Fin.ext
  have he := congrArg Fin.val h
  rw [cyclicNext_val,cyclicNext_val] at he
  split at he <;> split at he <;> omega

def stepT {D L : ℕ} (p : Torus D L) (i : Fin D) : Torus D L :=
  Function.update p i (cyclicNext (p i))

theorem stepT_injective {D L : ℕ} (i : Fin D) : Function.Injective (@stepT D L · i) := by
  intro p q h
  funext j
  have he := congrFun h j
  by_cases hj : j=i
  · subst j
    apply cyclicNext_injective L
    simpa [stepT] using he
  · simpa [stepT,Function.update_of_ne hj] using he

def torusValid {D L : ℕ} (R : Fin D→Rel) (v : Torus D L→Bool) : Prop :=
    ∀p i,allows (R i) (v p) (v (stepT p i))=true

theorem forbidden_loop_injects {D L : ℕ} (R : Fin D→Rel) (v : Torus D L→Bool)
    (h : torusValid R v) (i : Fin D) (b : Bool) (hb : allows (R i) b b≠true) :
    ((Finset.univ : Finset (Torus D L)).filter (fun p => v p=b)).card ≤
    ((Finset.univ : Finset (Torus D L)).filter (fun p => v p≠b)).card := by
  classical
  apply Finset.card_le_card_of_injOn (fun p => stepT p i)
  · intro p hp
    have hval := (Finset.mem_filter.mp hp).2
    apply Finset.mem_filter.mpr
    refine ⟨Finset.mem_univ _,?_⟩
    intro he
    have hstep := h p i
    rw [hval,he] at hstep
    exact hb hstep
  · intro p _ q _ he
    exact stepT_injective i he

theorem binary_odd_torus_constant {D L : ℕ} (R : Fin D→Rel) (v : Torus D L→Bool)
    (hL : Odd L) (h : torusValid R v) :
    ∃b : Bool,∀i : Fin D,allows (R i) b b=true := by
  classical
  by_contra! hn
  obtain ⟨i,hi⟩ := hn true
  obtain ⟨j,hj⟩ := hn false
  let T := (Finset.univ : Finset (Torus D L)).filter (fun p => v p=true)
  let F := (Finset.univ : Finset (Torus D L)).filter (fun p => v p≠true)
  have hTF : T.card≤F.card := forbidden_loop_injects R v h i true hi
  have hFT : F.card≤T.card := by
    have he := forbidden_loop_injects R v h j false hj
    simpa [T,F] using he
  have hcard : T.card+F.card=L^D := by
    have he := Finset.card_filter_add_card_filter_not
      (s:=(Finset.univ : Finset (Torus D L))) (fun p => v p=true)
    simpa [T,F,Fintype.card_fun] using he
  have hOdd : Odd (L^D) := hL.pow
  obtain ⟨k,hk⟩ := hOdd
  omega

/- Actual product-vector lower witness. Ordered rank-two local kernel
   span{ |0,1>, |1,+> }, with unnormalized +=(1,1).
   The product tensor belongs iff its four coordinates have shape
   (0,a,b,b). -/
abbrev Vec (K : Type*) := K×K

def nz {K : Type*} [Zero K] (x : Vec K) : Prop := x.1≠0 ∨ x.2≠0

def lowerKernel {K : Type*} [Field K] (x y : Vec K) : Prop :=
    ∃a b : K,x.1*y.1=0 ∧ x.1*y.2=a ∧ x.2*y.1=b ∧ x.2*y.2=b

theorem lower_product_arcs {K : Type*} [Field K] (x y : Vec K)
    (hx : nz x) (hy : nz y) :
    lowerKernel x y ↔ (x.2=0 ∧ y.1=0) ∨ (x.1=0 ∧ y.1=y.2) := by
  constructor
  · rintro ⟨a,b,h00,h01,h10,h11⟩
    by_cases h : x.2=0
    · left
      have hx1 : x.1≠0 := by rcases hx with hh|hh; exact hh; contradiction
      exact ⟨h,(mul_eq_zero.mp h00).resolve_left hx1⟩
    · right
      have he : y.1=y.2 := mul_left_cancel₀ h (h10.trans h11.symm)
      have hy1 : y.1≠0 := by
        intro hz
        rcases hy with hh|hh
        · exact hh hz
        · exact hh (he ▸ hz)
      exact ⟨(mul_eq_zero.mp h00).resolve_right hy1,he⟩
  · rintro (⟨hx2,hy1⟩|⟨hx1,he⟩)
    · exact ⟨x.1*y.2,0,by simp [hy1],rfl,by simp [hx2],by simp [hx2]⟩
    · exact ⟨x.1*y.2,x.2*y.1,by simp [hx1],rfl,rfl,by rw [he]⟩

theorem lower_three_chain {K : Type*} [Field K] :
    ∃x y z : Vec K,nz x ∧ nz y ∧ nz z ∧ lowerKernel x y ∧ lowerKernel y z := by
  refine ⟨(1,0),(0,1),(1,1),?_,?_,?_,?_,?_⟩
  · simp [nz]
  · simp [nz]
  · simp [nz]
  · exact ⟨1,0,by simp,by simp,by simp,by simp⟩
  · exact ⟨0,1,by simp,by simp,by simp,by simp⟩

theorem lower_no_four_chain {K : Type*} [Field K] :
    ¬∃w x y z : Vec K,nz w ∧ nz x ∧ nz y ∧ nz z ∧
      lowerKernel w x ∧ lowerKernel x y ∧ lowerKernel y z := by
  rintro ⟨w,x,y,z,hw,hx,hy,hz,h1,h2,h3⟩
  have h1' := (lower_product_arcs w x hw hx).1 h1
  have h2' := (lower_product_arcs x y hx hy).1 h2
  have h3' := (lower_product_arcs y z hy hz).1 h3
  rcases h1' with ⟨_,hx1⟩|⟨_,hxe⟩
  · rcases h2' with ⟨hx2,_⟩|⟨_,hye⟩
    · rcases hx with h|h <;> contradiction
    · rcases h3' with ⟨hy2,_⟩|⟨hy1,_⟩
      · have hy1 := hye.trans hy2
        rcases hy with h|h <;> contradiction
      · have hy2 := hye.symm.trans hy1
        rcases hy with h|h <;> contradiction
  · rcases h2' with ⟨hx2,_⟩|⟨hx1,_⟩
    · have hx1 := hxe.trans hx2
      rcases hx with h|h <;> contradiction
    · have hx2 := hxe.symm.trans hx1
      rcases hx with h|h <;> contradiction

/- Rank-two cross-only kernel (0,a,b,0), periodic 2 example. -/
def crossKernel {K : Type*} [Field K] (x y : Vec K) : Prop :=
    x.1*y.1=0 ∧ x.2*y.2=0

theorem cross_product_arcs {K : Type*} [Field K] (x y : Vec K)
    (hx : nz x) (hy : nz y) :
    crossKernel x y ↔ (x.2=0 ∧ y.1=0) ∨ (x.1=0 ∧ y.2=0) := by
  constructor
  · rintro ⟨h1,h2⟩
    by_cases h : x.1=0
    · right
      have hx2 := hx.resolve_left (not_not_intro h)
      exact ⟨h,(mul_eq_zero.mp h2).resolve_left hx2⟩
    · left
      have hy1 := (mul_eq_zero.mp h1).resolve_left h
      have hy2 := hy.resolve_left (not_not_intro hy1)
      exact ⟨(mul_eq_zero.mp h2).resolve_right hy2,hy1⟩
  · rintro (⟨h1,h2⟩|⟨h1,h2⟩) <;> simp [crossKernel,h1,h2]

theorem cross_no_constant {K : Type*} [Field K] (x : Vec K) (hx : nz x) :
    ¬crossKernel x x := by
  intro h
  rcases (cross_product_arcs x x hx hx).1 h with ⟨h2,h1⟩|⟨h1,h2⟩ <;>
    rcases hx with h|h <;> contradiction

theorem cross_period_two {K : Type*} [Field K] :
    ∃x y : Vec K,nz x ∧ nz y ∧ crossKernel x y ∧ crossKernel y x := by
  exact ⟨(1,0),(0,1),by simp [nz],by simp [nz],by simp [crossKernel],by simp [crossKernel]⟩

end PU2

#print axioms PU2.row_classification
#print axioms PU2.row_valid
#print axioms PU2.forced_slab_constant
#print axioms PU2.phase_step
#print axioms PU2.periodic_two
#print axioms PU2.periodic_valid
#print axioms PU2.binary_open_four_extension
#print axioms PU2.cyclicNext_val
#print axioms PU2.cyclicNext_injective
#print axioms PU2.stepT_injective
#print axioms PU2.forbidden_loop_injects
#print axioms PU2.binary_odd_torus_constant
#print axioms PU2.lower_product_arcs
#print axioms PU2.lower_three_chain
#print axioms PU2.lower_no_four_chain
#print axioms PU2.cross_product_arcs
#print axioms PU2.cross_no_constant
#print axioms PU2.cross_period_two

