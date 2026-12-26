import Mathlib.Data.Finset.Max
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Real.Basic
import Mathlib.Topology.Order.MonotoneConvergence
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Data.Fintype.Pi
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
open scoped BigOperators
namespace SRMP
noncomputable section
set_option maxHeartbeats 2000000
set_option linter.unusedVariables false
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false

def minV {X : Type*} [Fintype X] [Nonempty X] (f : X→ℝ) : ℝ := by
  classical
  exact (Finset.univ.image f).min' (Finset.univ_nonempty.image f)

theorem minV_le {X : Type*} [Fintype X] [Nonempty X] (f : X→ℝ) (x : X) :
    minV f≤f x := by
  classical
  unfold minV
  exact Finset.min'_le _ _ (Finset.mem_image.mpr ⟨x,Finset.mem_univ _,rfl⟩)

theorem minV_attained {X : Type*} [Fintype X] [Nonempty X] (f : X→ℝ) :
    ∃ x, f x=minV f := by
  classical
  unfold minV
  exact Finset.mem_image.mp (Finset.min'_mem _ _) |>.elim fun x hx => ⟨x,hx.2⟩

theorem le_minV {X : Type*} [Fintype X] [Nonempty X] (f : X→ℝ) (r : ℝ)
    (h : ∀ x,r≤f x) : r≤minV f := by
  obtain ⟨x,hx⟩ := minV_attained f
  rw [← hx]
  exact h x

theorem minV_eq {X : Type*} [Fintype X] [Nonempty X] (f : X→ℝ) (r : ℝ)
    (h : ∀ x,r≤f x) (ha : ∃ x,f x=r) : minV f=r := by
  obtain ⟨x,hx⟩ := ha
  exact le_antisymm (hx ▸ minV_le f x) (le_minV f r h)

def fiberMin {X Y : Type*} [Fintype Y] [DecidableEq X] (p : Y→X) (hp : Function.Surjective p)
    (f : Y→ℝ) (x : X) : ℝ :=
  letI : Nonempty {y : Y // p y=x} := ⟨⟨Classical.choose (hp x),Classical.choose_spec (hp x)⟩⟩
  minV (fun y : {y : Y // p y=x} => f y.val)

theorem fiberMin_le {X Y : Type*} [Fintype Y] [DecidableEq X] (p : Y→X) (hp : Function.Surjective p)
    (f : Y→ℝ) (y : Y) : fiberMin p hp f (p y)≤f y := by
  letI : Nonempty {z : Y // p z=p y} := ⟨⟨y,rfl⟩⟩
  unfold fiberMin
  exact minV_le (fun z : {z : Y // p z=p y} => f z.val) ⟨y,rfl⟩

theorem fiberMin_attained {X Y : Type*} [Fintype Y] [DecidableEq X] (p : Y→X) (hp : Function.Surjective p)
    (f : Y→ℝ) (x : X) : ∃ y,p y=x ∧ f y=fiberMin p hp f x := by
  letI : Nonempty {y : Y // p y=x} := ⟨⟨Classical.choose (hp x),Classical.choose_spec (hp x)⟩⟩
  obtain ⟨y,hy⟩ := minV_attained (fun y : {y : Y // p y=x} => f y.val)
  exact ⟨y.val,y.property,hy⟩

theorem minV_le_fiberMin {X Y : Type*} [Fintype Y] [Nonempty Y] [DecidableEq X]
    (p : Y→X) (hp : Function.Surjective p) (f : Y→ℝ) (x : X) :
    minV f≤fiberMin p hp f x := by
  obtain ⟨y,_,he⟩ := fiberMin_attained p hp f x
  rw [← he]
  exact minV_le f y

theorem minV_fiberMin {X Y : Type*} [Fintype Y] [Nonempty Y] [Fintype X] [Nonempty X] [DecidableEq X]
    (p : Y→X) (hp : Function.Surjective p) (f : Y→ℝ) :
    minV (fiberMin p hp f)=minV f := by
  apply minV_eq
  · exact minV_le_fiberMin p hp f
  · obtain ⟨y,hy⟩ := minV_attained f
    refine ⟨p y,le_antisymm ?_ (minV_le_fiberMin p hp f _)⟩
    rw [← hy]
    exact fiberMin_le p hp f y

section Blocks
variable {I X : Type*} {Y : I→Type*} [Fintype I] [Fintype X] [Nonempty X] [DecidableEq X]
  [∀ i,Fintype (Y i)] [∀ i,Nonempty (Y i)] [∀ i,DecidableEq (Y i)]

def amsdH (p : ∀ i,Y i→X) (hp : ∀ i,Function.Surjective (p i))
    (child : X→ℝ) (parent : ∀ i,Y i→ℝ) (x : X) : ℝ :=
  child x + ∑ i,fiberMin (p i) (hp i) (parent i) x

def amsdChild (p : ∀ i,Y i→X) (hp : ∀ i,Function.Surjective (p i))
    (child : X→ℝ) (parent : ∀ i,Y i→ℝ) (w0 : ℝ) : X→ℝ :=
  fun x => w0*amsdH p hp child parent x

def amsdParent (p : ∀ i,Y i→X) (hp : ∀ i,Function.Surjective (p i))
    (child : X→ℝ) (parent : ∀ i,Y i→ℝ) (w : I→ℝ) (i : I) : Y i→ℝ :=
  fun y => parent i y-fiberMin (p i) (hp i) (parent i) (p i y)+w i*amsdH p hp child parent (p i y)

theorem amsdH_min (p : ∀ i,Y i→X) (hp : ∀ i,Function.Surjective (p i))
    (child : X→ℝ) (parent : ∀ i,Y i→ℝ) :
    minV child+∑ i,minV (parent i)≤minV (amsdH p hp child parent) := by
  apply le_minV
  intro x
  exact add_le_add (minV_le child x) (Finset.sum_le_sum fun i _ => minV_le_fiberMin (p i) (hp i) (parent i) x)

theorem amsdChild_min (p : ∀ i,Y i→X) (hp : ∀ i,Function.Surjective (p i))
    (child : X→ℝ) (parent : ∀ i,Y i→ℝ) (w0 : ℝ) (hw : 0≤w0) :
    minV (amsdChild p hp child parent w0)=w0*minV (amsdH p hp child parent) := by
  apply minV_eq
  · intro x
    exact mul_le_mul_of_nonneg_left (minV_le _ x) hw
  · obtain ⟨x,hx⟩ := minV_attained (amsdH p hp child parent)
    exact ⟨x,by unfold amsdChild; rw [hx]⟩

theorem amsdParent_min (p : ∀ i,Y i→X) (hp : ∀ i,Function.Surjective (p i))
    (child : X→ℝ) (parent : ∀ i,Y i→ℝ) (w : I→ℝ) (hw : ∀ i,0≤w i) (i : I) :
    minV (amsdParent p hp child parent w i)=w i*minV (amsdH p hp child parent) := by
  apply minV_eq
  · intro y
    unfold amsdParent
    have h1 := fiberMin_le (p i) (hp i) (parent i) y
    have h2 := mul_le_mul_of_nonneg_left (minV_le (amsdH p hp child parent) (p i y)) (hw i)
    linarith
  · obtain ⟨x,hx⟩ := minV_attained (amsdH p hp child parent)
    obtain ⟨y,hy,he⟩ := fiberMin_attained (p i) (hp i) (parent i) x
    refine ⟨y,?_⟩
    unfold amsdParent
    rw [hy,he,sub_self,zero_add,hx]

theorem amsd_energy (p : ∀ i,Y i→X) (hp : ∀ i,Function.Surjective (p i))
    (child : X→ℝ) (parent : ∀ i,Y i→ℝ) (w0 : ℝ) (w : I→ℝ) (hs : w0+∑ i,w i=1)
    (x : X) (y : ∀ i,Y i) (hcompat : ∀ i,p i (y i)=x) :
    amsdChild p hp child parent w0 x+∑ i,amsdParent p hp child parent w i (y i)=child x+∑ i,parent i (y i) := by
  unfold amsdChild amsdParent
  simp_rw [hcompat,Finset.sum_add_distrib,Finset.sum_sub_distrib,← Finset.sum_mul]
  have hh : w0*amsdH p hp child parent x+(∑ i,w i)*amsdH p hp child parent x=amsdH p hp child parent x := by rw [← add_mul,hs,one_mul]
  unfold amsdH at hh ⊢
  linarith

end Blocks

section ParentBlock
variable {I X : Type*} {Y : I→Type*} [Fintype I] [Fintype X] [Nonempty X] [DecidableEq X]
  [∀ i,Fintype (Y i)] [∀ i,Nonempty (Y i)] [∀ i,DecidableEq (Y i)]

def amplpH (p : ∀ i,X→Y i) (parent : X→ℝ) (child : ∀ i,Y i→ℝ) (x : X) : ℝ :=
  parent x+∑ i,child i (p i x)

def amplpChild (p : ∀ i,X→Y i) (hp : ∀ i,Function.Surjective (p i))
    (parent : X→ℝ) (child : ∀ i,Y i→ℝ) (w : I→ℝ) (i : I) : Y i→ℝ :=
  fun y => w i*fiberMin (p i) (hp i) (amplpH p parent child) y

def amplpParent (p : ∀ i,X→Y i) (hp : ∀ i,Function.Surjective (p i))
    (parent : X→ℝ) (child : ∀ i,Y i→ℝ) (w : I→ℝ) : X→ℝ :=
  fun x => amplpH p parent child x-∑ i,w i*fiberMin (p i) (hp i) (amplpH p parent child) (p i x)

theorem amplpH_min (p : ∀ i,X→Y i) (parent : X→ℝ) (child : ∀ i,Y i→ℝ) :
    minV parent+∑ i,minV (child i)≤minV (amplpH p parent child) := by
  apply le_minV
  intro x
  exact add_le_add (minV_le parent x) (Finset.sum_le_sum fun i _ => minV_le (child i) (p i x))

theorem amplpChild_min (p : ∀ i,X→Y i) (hp : ∀ i,Function.Surjective (p i))
    (parent : X→ℝ) (child : ∀ i,Y i→ℝ) (w : I→ℝ) (hw : ∀ i,0≤w i) (i : I) :
    minV (amplpChild p hp parent child w i)=w i*minV (amplpH p parent child) := by
  apply minV_eq
  · intro y
    exact mul_le_mul_of_nonneg_left (minV_le_fiberMin (p i) (hp i) (amplpH p parent child) y) (hw i)
  · obtain ⟨y,hy⟩ := minV_attained (fiberMin (p i) (hp i) (amplpH p parent child))
    refine ⟨y,?_⟩
    unfold amplpChild
    rw [hy,minV_fiberMin]

theorem amplpParent_min (p : ∀ i,X→Y i) (hp : ∀ i,Function.Surjective (p i))
    (parent : X→ℝ) (child : ∀ i,Y i→ℝ) (w0 : ℝ) (w : I→ℝ)
    (hw0 : 0≤w0) (hw : ∀ i,0≤w i) (hs : w0+∑ i,w i=1) :
    minV (amplpParent p hp parent child w)=w0*minV (amplpH p parent child) := by
  apply minV_eq
  · intro x
    unfold amplpParent
    have h1 : ∑ i,w i*fiberMin (p i) (hp i) (amplpH p parent child) (p i x)≤
        ∑ i,w i*amplpH p parent child x :=
      Finset.sum_le_sum fun i _ => mul_le_mul_of_nonneg_left (fiberMin_le (p i) (hp i) (amplpH p parent child) x) (hw i)
    rw [← Finset.sum_mul] at h1
    have h2 := mul_le_mul_of_nonneg_left (minV_le (amplpH p parent child) x) hw0
    have he : amplpH p parent child x-(∑ i,w i)*amplpH p parent child x=w0*amplpH p parent child x := by
      rw [show w0=1-(∑ i,w i) by linarith]; ring
    linarith
  · obtain ⟨x,hx⟩ := minV_attained (amplpH p parent child)
    refine ⟨x,?_⟩
    have h1 : ∀ i,fiberMin (p i) (hp i) (amplpH p parent child) (p i x)=minV (amplpH p parent child) := by
      intro i
      refine le_antisymm ?_ (minV_le_fiberMin (p i) (hp i) (amplpH p parent child) _)
      rw [← hx]
      exact fiberMin_le (p i) (hp i) (amplpH p parent child) x
    unfold amplpParent
    simp_rw [h1,← Finset.sum_mul,hx]
    rw [show w0=1-(∑ i,w i) by linarith]; ring

theorem amplp_energy (p : ∀ i,X→Y i) (hp : ∀ i,Function.Surjective (p i))
    (parent : X→ℝ) (child : ∀ i,Y i→ℝ) (w : I→ℝ)
    (x : X) (y : ∀ i,Y i) (hcompat : ∀ i,p i x=y i) :
    amplpParent p hp parent child w x+∑ i,amplpChild p hp parent child w i (y i)=parent x+∑ i,child i (y i) := by
  unfold amplpParent amplpChild amplpH
  simp_rw [hcompat]
  ring

end ParentBlock

def negMass (c : ℝ) : ℝ := max 0 (-c)

theorem negMass_nonneg (c : ℝ) : 0≤negMass c := le_max_left _ _
theorem negMass_ge (c : ℝ) : -c≤negMass c := le_max_right _ _
theorem negMass_antitone {a b : ℝ} (h : a≤b) : negMass b≤negMass a := max_le_max le_rfl (by linarith)
theorem negMass_add_le (a b : ℝ) : negMass (a+b)≤negMass a+negMass b := by
  apply max_le
  · exact add_nonneg (negMass_nonneg _) (negMass_nonneg _)
  · linarith [negMass_ge a,negMass_ge b]

theorem negMass_mul (w c : ℝ) (hw : 0≤w) : negMass (w*c)=w*negMass c := by
  by_cases hc : 0≤c
  · have hp : 0≤w*c := mul_nonneg hw hc
    simp [negMass,show -c≤0 by linarith,show -(w*c)≤0 by linarith]
  · have hn : w*c≤0 := mul_nonpos_of_nonneg_of_nonpos hw (le_of_not_ge hc)
    simp [negMass,show 0≤-c by linarith,show 0≤ -(w*c) by linarith]

theorem negMass_sum_le {I : Type*} (S : Finset I) (c : I→ℝ) :
    negMass (∑ i∈S,c i)≤∑ i∈S,negMass (c i) := by
  classical
  induction S using Finset.induction_on with
  | empty => simp [negMass]
  | insert i S hi ih =>
    rw [Finset.sum_insert hi,Finset.sum_insert hi]
    exact (negMass_add_le _ _).trans (add_le_add le_rfl ih)

section Global
variable {F Ω : Type*} {L : F→Type*} [Fintype F] [DecidableEq F]
  [∀ a,Fintype (L a)] [∀ a,Nonempty (L a)] [∀ a,DecidableEq (L a)]

abbrev State (L : F→Type*) := ∀ a,L a→ℝ

def energy (res : ∀ a,Ω→L a) (θ : State L) (x : Ω) : ℝ :=
  ∑ a,θ a (res a x)

def dual (θ : State L) : ℝ := ∑ a,minV (θ a)
def potential (θ : State L) : ℝ := ∑ a,negMass (minV (θ a))

structure AMSDData (res : ∀ a,Ω→L a) (θ θ' : State L) where
  center : F
  others : Finset F
  center_out : center∉others
  proj : ∀ i : {a // a∈others}, L i.val→L center
  surj : ∀ i,Function.Surjective (proj i)
  compat : ∀ i x,proj i (res i.val x)=res center x
  w0 : ℝ
  w : {a // a∈others}→ℝ
  hw0 : 0≤w0
  hw : ∀ i,0≤w i
  hs : w0+∑ i,w i=1
  center_eq : θ' center=amsdChild proj surj (θ center) (fun i => θ i.val) w0
  others_eq : ∀ i : {a // a∈others},θ' i.val=amsdParent proj surj (θ center) (fun i => θ i.val) w i
  outside_eq : ∀ a, a≠center → a∉others → θ' a=θ a

structure AMPLPData (res : ∀ a,Ω→L a) (θ θ' : State L) where
  center : F
  others : Finset F
  center_out : center∉others
  proj : ∀ i : {a // a∈others}, L center→L i.val
  surj : ∀ i,Function.Surjective (proj i)
  compat : ∀ i x,proj i (res center x)=res i.val x
  w0 : ℝ
  w : {a // a∈others}→ℝ
  hw0 : 0≤w0
  hw : ∀ i,0≤w i
  hs : w0+∑ i,w i=1
  center_eq : θ' center=amplpParent proj surj (θ center) (fun i => θ i.val) w
  others_eq : ∀ i : {a // a∈others},θ' i.val=amplpChild proj surj (θ center) (fun i => θ i.val) w i
  outside_eq : ∀ a, a≠center → a∉others → θ' a=θ a

def Step (res : ∀ a,Ω→L a) (θ θ' : State L) : Prop :=
  Nonempty (AMSDData res θ θ') ∨ Nonempty (AMPLPData res θ θ')

theorem sum_block (b : F) (P : Finset F) (hb : b∉P) (f : F→ℝ) :
    ∑ a∈insert b P,f a=f b+∑ i : {a // a∈P},f i.val := by
  rw [Finset.sum_insert hb,Finset.sum_subtype P (fun _ => Iff.rfl)]

theorem sum_global_split (b : F) (P : Finset F) (hb : b∉P) (f : F→ℝ) :
    ∑ a,f a=(∑ a∈insert b P,f a)+∑ a∈Finset.univ\(insert b P),f a := by
  rw [add_comm,Finset.sum_sdiff (Finset.subset_univ _)]

theorem block_mass_law (b : F) (P : Finset F) (hb : b∉P) (c c' : F→ℝ) (w0 : ℝ) (w : {a // a∈P}→ℝ)
    (hw0 : 0≤w0) (hw : ∀ i,0≤w i) (hs : w0+∑ i,w i=1)
    (H : ℝ) (hH : c b+∑ i : {a // a∈P},c i.val≤H)
    (hc0 : c' b=w0*H) (hc : ∀ i : {a // a∈P},c' i.val=w i*H)
    (hout : ∀ a,a≠b→a∉P→c' a=c a) :
    (∑ a,c a)≤∑ a,c' a ∧
      (∑ a,negMass (c' a))≤∑ a,negMass (c a) := by
  have hsum : ∑ a∈insert b P,c' a=H := by
    rw [sum_block b P hb,hc0]
    simp_rw [hc,← Finset.sum_mul,← add_mul,hs,one_mul]
  have hmass : ∑ a∈insert b P,negMass (c' a)=negMass H := by
    rw [sum_block b P hb,hc0,negMass_mul _ _ hw0]
    simp_rw [hc]
    have he : (∑ i : {a // a∈P},negMass (w i*H))=∑ i,w i*negMass H :=
      Finset.sum_congr rfl (fun i _ => negMass_mul _ _ (hw i))
    rw [he,← Finset.sum_mul,← add_mul,hs,one_mul]
  have hout' : ∀ a∈Finset.univ\(insert b P),c' a=c a := by
    intro a ha
    have hh := (Finset.mem_sdiff.mp ha).2
    exact hout a (by intro he; subst a; exact hh (Finset.mem_insert_self _ _))
      (by intro he; exact hh (Finset.mem_insert_of_mem he))
  have ho : (∑ a∈Finset.univ\(insert b P),c' a)=∑ a∈Finset.univ\(insert b P),c a :=
    Finset.sum_congr rfl hout'
  have hom : (∑ a∈Finset.univ\(insert b P),negMass (c' a))=∑ a∈Finset.univ\(insert b P),negMass (c a) :=
    Finset.sum_congr rfl (fun a ha => congrArg negMass (hout' a ha))
  have hbound : ∑ a∈insert b P,c a≤H := by rw [sum_block b P hb]; exact hH
  constructor
  · rw [sum_global_split b P hb c,sum_global_split b P hb c',ho,hsum]
    linarith
  · rw [sum_global_split b P hb (fun a => negMass (c' a)),
      sum_global_split b P hb (fun a => negMass (c a)),hom,hmass]
    exact add_le_add ((negMass_antitone hbound).trans (negMass_sum_le _ c)) le_rfl

theorem AMSDData.laws {res : ∀ a,Ω→L a} {θ θ' : State L} (d : AMSDData res θ θ') :
    (∀ x,energy res θ' x=energy res θ x) ∧ dual θ≤dual θ' ∧ potential θ'≤potential θ := by
  let H := minV (amsdH d.proj d.surj (θ d.center) (fun i => θ i.val))
  have hmin : minV (θ d.center)+∑ i : {a // a∈d.others},minV (θ i.val)≤H :=
    amsdH_min d.proj d.surj _ _
  have hc0 : minV (θ' d.center)=d.w0*H := by rw [d.center_eq]; exact amsdChild_min d.proj d.surj _ _ _ d.hw0
  have hc : ∀ i : {a // a∈d.others}, minV (θ' i.val)=d.w i*H := by
    intro i
    rw [d.others_eq i]
    exact amsdParent_min d.proj d.surj _ _ _ d.hw i
  have hblock := block_mass_law d.center d.others d.center_out
    (fun a => minV (θ a)) (fun a => minV (θ' a)) d.w0 d.w d.hw0 d.hw d.hs H hmin hc0 hc
    (fun a ha hP => congrArg minV (d.outside_eq a ha hP))
  refine ⟨?_,hblock.1,hblock.2⟩
  intro x
  unfold energy
  rw [sum_global_split d.center d.others d.center_out (fun a => θ' a (res a x)),
    sum_global_split d.center d.others d.center_out (fun a => θ a (res a x))]
  have hout : (∑ a∈Finset.univ\(insert d.center d.others),θ' a (res a x))=
      ∑ a∈Finset.univ\(insert d.center d.others),θ a (res a x) := by
    apply Finset.sum_congr rfl
    intro a ha
    have hh := (Finset.mem_sdiff.mp ha).2
    rw [d.outside_eq a (by intro he; subst a; exact hh (Finset.mem_insert_self _ _))
      (by intro he; exact hh (Finset.mem_insert_of_mem he))]
  rw [hout,sum_block d.center d.others d.center_out,sum_block d.center d.others d.center_out,d.center_eq]
  simp_rw [d.others_eq]
  rw [amsd_energy d.proj d.surj _ _ _ _ d.hs _ _ (fun i => d.compat i x)]

theorem AMPLPData.laws {res : ∀ a,Ω→L a} {θ θ' : State L} (d : AMPLPData res θ θ') :
    (∀ x,energy res θ' x=energy res θ x) ∧ dual θ≤dual θ' ∧ potential θ'≤potential θ := by
  let H := minV (amplpH d.proj (θ d.center) (fun i => θ i.val))
  have hmin : minV (θ d.center)+∑ i : {a // a∈d.others},minV (θ i.val)≤H :=
    amplpH_min d.proj _ _
  have hc0 : minV (θ' d.center)=d.w0*H := by rw [d.center_eq]; exact amplpParent_min d.proj d.surj _ _ _ _ d.hw0 d.hw d.hs
  have hc : ∀ i : {a // a∈d.others}, minV (θ' i.val)=d.w i*H := by
    intro i
    rw [d.others_eq i]
    exact amplpChild_min d.proj d.surj _ _ _ d.hw i
  have hblock := block_mass_law d.center d.others d.center_out
    (fun a => minV (θ a)) (fun a => minV (θ' a)) d.w0 d.w d.hw0 d.hw d.hs H hmin hc0 hc
    (fun a ha hP => congrArg minV (d.outside_eq a ha hP))
  refine ⟨?_,hblock.1,hblock.2⟩
  intro x
  unfold energy
  rw [sum_global_split d.center d.others d.center_out (fun a => θ' a (res a x)),
    sum_global_split d.center d.others d.center_out (fun a => θ a (res a x))]
  have hout : (∑ a∈Finset.univ\(insert d.center d.others),θ' a (res a x))=
      ∑ a∈Finset.univ\(insert d.center d.others),θ a (res a x) := by
    apply Finset.sum_congr rfl
    intro a ha
    have hh := (Finset.mem_sdiff.mp ha).2
    rw [d.outside_eq a (by intro he; subst a; exact hh (Finset.mem_insert_self _ _))
      (by intro he; exact hh (Finset.mem_insert_of_mem he))]
  rw [hout,sum_block d.center d.others d.center_out,sum_block d.center d.others d.center_out,d.center_eq]
  simp_rw [d.others_eq]
  rw [amplp_energy d.proj d.surj _ _ _ _ _ (fun i => d.compat i x)]

theorem Step.laws {res : ∀ a,Ω→L a} {θ θ' : State L} (h : Step res θ θ') :
    (∀ x,energy res θ' x=energy res θ x) ∧ dual θ≤dual θ' ∧ potential θ'≤potential θ := by
  unfold Step at h
  rcases h with h|h
  · exact h.elim (fun d => d.laws)
  · exact h.elim (fun d => d.laws)

theorem potential_nonneg (θ : State L) : 0≤potential θ :=
  Finset.sum_nonneg (fun a _ => negMass_nonneg _)

theorem factor_lower (θ : State L) (a : F) (y : L a) :
    -potential θ≤θ a y := by
  have h1 : negMass (minV (θ a))≤potential θ := by
    unfold potential
    exact Finset.single_le_sum (f:=fun b => negMass (minV (θ b))) (fun b _ => negMass_nonneg _) (Finset.mem_univ a)
  have h2 := minV_le (θ a) y
  have h3 := negMass_ge (minV (θ a))
  linarith

theorem factor_upper {res : ∀ a,Ω→L a} (hsurj : ∀ a,Function.Surjective (res a))
    (θ : State L) (M : ℝ) (hM : ∀ x,energy res θ x≤M) (a : F) (y : L a) :
    θ a y≤M+potential θ := by
  obtain ⟨x,hx⟩ := hsurj a y
  have hE := hM x
  unfold energy at hE
  rw [← Finset.sum_erase_add _ _ (Finset.mem_univ a),hx] at hE
  have hsum : -(∑ b∈Finset.univ.erase a,negMass (minV (θ b))) ≤
      ∑ b∈Finset.univ.erase a,θ b (res b x) := by
    rw [← Finset.sum_neg_distrib]
    apply Finset.sum_le_sum
    intro b hb
    have h1 := minV_le (θ b) (res b x)
    have h2 := negMass_ge (minV (θ b))
    linarith
  have hN : (∑ b∈Finset.univ.erase a,negMass (minV (θ b)))≤potential θ := by
    unfold potential
    exact Finset.sum_le_sum_of_subset_of_nonneg (Finset.erase_subset _ _) (fun b _ _ => negMass_nonneg _)
  linarith

theorem dual_le_energy (res : ∀ a,Ω→L a) (θ : State L) (x : Ω) :
    dual θ≤energy res θ x := by
  exact Finset.sum_le_sum (fun a _ => minV_le (θ a) (res a x))

theorem sequence_laws (res : ∀ a,Ω→L a) (θ : ℕ→State L) (hs : ∀ t,Step res (θ t) (θ (t+1))) :
    (∀ t x,energy res (θ t) x=energy res (θ 0) x) ∧
    Monotone (fun t => dual (θ t)) ∧
    Antitone (fun t => potential (θ t)) := by
  refine ⟨?_,?_,?_⟩
  · intro t
    induction t with
    | zero => simp
    | succ t ih =>
      intro x
      exact ((hs t).laws.1 x).trans (ih x)
  · exact monotone_nat_of_le_succ (fun t => (hs t).laws.2.1)
  · exact antitone_nat_of_succ_le (fun t => (hs t).laws.2.2)

theorem uniform_bounds (res : ∀ a,Ω→L a) (hsurj : ∀ a,Function.Surjective (res a))
    (θ : ℕ→State L) (hs : ∀ t,Step res (θ t) (θ (t+1)))
    (M : ℝ) (hM : ∀ x,energy res (θ 0) x≤M) :
    ∀ t a y,-potential (θ 0)≤θ t a y ∧ θ t a y≤M+potential (θ 0) := by
  obtain ⟨hE,hD,hN⟩ := sequence_laws res θ hs
  intro t a y
  have hpot := hN (Nat.zero_le t)
  constructor
  · have hlo := factor_lower (θ t) a y
    linarith
  · have hhi := factor_upper hsurj (θ t) M (fun x => by rw [hE t x]; exact hM x) a y
    linarith

def maxEnergy [Fintype Ω] [Nonempty Ω] (res : ∀ a,Ω→L a) (θ : State L) : ℝ :=
  -minV (fun x => -energy res θ x)

theorem maxEnergy_upper [Fintype Ω] [Nonempty Ω] (res : ∀ a,Ω→L a) (θ : State L) (x : Ω) :
    energy res θ x≤maxEnergy res θ := by
  unfold maxEnergy
  have h := minV_le (fun x => -energy res θ x) x
  linarith

/-- Actual arbitrary AMSD/AMPLP update sequence boundedness:
    finite factors, finite local assignments, compatible onto projections,
    exact update equations and any nonnegative weights with sum one. -/
theorem srmp_uniform_boundedness [Fintype Ω] [Nonempty Ω]
    (res : ∀ a,Ω→L a) (hsurj : ∀ a,Function.Surjective (res a))
    (θ : ℕ→State L) (hs : ∀ t,Step res (θ t) (θ (t+1))) :
    (∀ t,potential (θ t)≤potential (θ 0)) ∧
    (∀ t a y,-potential (θ 0)≤θ t a y ∧ θ t a y≤maxEnergy res (θ 0)+potential (θ 0)) ∧
    Monotone (fun t => dual (θ t)) ∧
    ∀ t,dual (θ t)≤minV (energy res (θ 0)) := by
  obtain ⟨hE,hD,hN⟩ := sequence_laws res θ hs
  refine ⟨fun t => hN (Nat.zero_le t),uniform_bounds res hsurj θ hs _ (maxEnergy_upper res (θ 0)),hD,?_⟩
  intro t
  apply le_minV
  intro x
  rw [← hE t x]
  exact dual_le_energy res (θ t) x

theorem srmp_dual_converges [Fintype Ω] [Nonempty Ω]
    (res : ∀ a,Ω→L a) (hsurj : ∀ a,Function.Surjective (res a))
    (θ : ℕ→State L) (hs : ∀ t,Step res (θ t) (θ (t+1))) :
    ∃ l : ℝ,Filter.Tendsto (fun t => dual (θ t)) Filter.atTop (nhds l) := by
  obtain ⟨_,_,hm,hb⟩ := srmp_uniform_boundedness res hsurj θ hs
  have hB : BddAbove (Set.range (fun t => dual (θ t))) := ⟨minV (energy res (θ 0)),by rintro _ ⟨t,rfl⟩; exact hb t⟩
  exact ⟨⨆ t,dual (θ t),tendsto_atTop_ciSup hm hB⟩

end Global

section ProductModel
variable {V F : Type*} [Fintype V] [DecidableEq V] [Fintype F] [DecidableEq F]
  (A : V→Type*) [∀ v,Fintype (A v)] [∀ v,Nonempty (A v)] [∀ v,DecidableEq (A v)]

abbrev GlobalLabels := ∀ v,A v
abbrev LocalLabels (S : Finset V) := ∀ v : {v // v∈S},A v.val

def restrictGlobal (S : Finset V) (x : GlobalLabels A) : LocalLabels A S :=
  fun v => x v.val

theorem restrictGlobal_surj (S : Finset V) : Function.Surjective (restrictGlobal A S) := by
  intro y
  let x : GlobalLabels A := fun v => if hv : v∈S then y ⟨v,hv⟩ else Classical.choice (inferInstance : Nonempty (A v))
  refine ⟨x,?_⟩
  funext v
  simp [restrictGlobal,x,v.property]

def restrictLocal {S T : Finset V} (h : T⊆S) (x : LocalLabels A S) : LocalLabels A T :=
  fun v => x ⟨v.val,h v.property⟩

theorem restrictLocal_surj {S T : Finset V} (h : T⊆S) :
    Function.Surjective (restrictLocal A h) := by
  intro y
  let x : LocalLabels A S := fun v => if hv : v.val∈T then y ⟨v.val,hv⟩ else Classical.choice (inferInstance : Nonempty (A v.val))
  refine ⟨x,?_⟩
  funext v
  simp [restrictLocal,x,v.property]

theorem restrict_comp {S T : Finset V} (h : T⊆S) (x : GlobalLabels A) :
    restrictLocal A h (restrictGlobal A S x)=restrictGlobal A T x := rfl

variable (vars : F→Finset V)
def factorProjection (a : F) : GlobalLabels A→LocalLabels A (vars a) := restrictGlobal A (vars a)

theorem factorProjection_surj (a : F) : Function.Surjective (factorProjection A vars a) :=
  restrictGlobal_surj A _

/-- Product-label specialization: the extension property required for
the global bound is proved for actual subset factors without an extra
surjectivity hypothesis. -/
theorem product_srmp_uniform_boundedness
    (θ : ℕ→State (fun a => LocalLabels A (vars a)))
    (hs : ∀ t,Step (factorProjection A vars) (θ t) (θ (t+1))) :
    (∀ t,potential (θ t)≤potential (θ 0)) ∧
    (∀ t a y,-potential (θ 0)≤θ t a y ∧ θ t a y≤maxEnergy (factorProjection A vars) (θ 0)+potential (θ 0)) ∧
    Monotone (fun t => dual (θ t)) ∧
    ∀ t,dual (θ t)≤minV (energy (factorProjection A vars) (θ 0)) :=
  srmp_uniform_boundedness (factorProjection A vars) (factorProjection_surj A vars) θ hs

end ProductModel
end
end SRMP

#print axioms SRMP.minV_le
#print axioms SRMP.minV_attained
#print axioms SRMP.le_minV
#print axioms SRMP.minV_eq
#print axioms SRMP.fiberMin_le
#print axioms SRMP.fiberMin_attained
#print axioms SRMP.minV_le_fiberMin
#print axioms SRMP.minV_fiberMin
#print axioms SRMP.amsdH_min
#print axioms SRMP.amsdChild_min
#print axioms SRMP.amsdParent_min
#print axioms SRMP.amsd_energy
#print axioms SRMP.amplpH_min
#print axioms SRMP.amplpChild_min
#print axioms SRMP.amplpParent_min
#print axioms SRMP.amplp_energy
#print axioms SRMP.negMass_nonneg
#print axioms SRMP.negMass_ge
#print axioms SRMP.negMass_antitone
#print axioms SRMP.negMass_add_le
#print axioms SRMP.negMass_mul
#print axioms SRMP.negMass_sum_le
#print axioms SRMP.sum_block
#print axioms SRMP.sum_global_split
#print axioms SRMP.block_mass_law
#print axioms SRMP.AMSDData.laws
#print axioms SRMP.AMPLPData.laws
#print axioms SRMP.Step.laws
#print axioms SRMP.potential_nonneg
#print axioms SRMP.factor_lower
#print axioms SRMP.factor_upper
#print axioms SRMP.dual_le_energy
#print axioms SRMP.sequence_laws
#print axioms SRMP.uniform_bounds
#print axioms SRMP.maxEnergy_upper
#print axioms SRMP.srmp_uniform_boundedness
#print axioms SRMP.srmp_dual_converges
#print axioms SRMP.restrictGlobal_surj
#print axioms SRMP.restrictLocal_surj
#print axioms SRMP.restrict_comp
#print axioms SRMP.factorProjection_surj
#print axioms SRMP.product_srmp_uniform_boundedness
