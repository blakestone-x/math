import Mathlib.Data.Real.Basic
import Mathlib.Data.Finset.Lattice.Fold
import Mathlib.Data.Fintype.Card
import Mathlib.Data.Fintype.Prod
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.Linarith
import Lean.Elab.Tactic.Omega
open BigOperators
set_option maxHeartbeats 500000
set_option linter.unusedSectionVars false
namespace TropicalMedianPartition
variable {E I : Type*} [Fintype E] [DecidableEq E] [Nonempty E]
variable [Fintype I] [DecidableEq I]
noncomputable def dtr (x w : E→ℝ) : ℝ :=
  (Finset.univ : Finset (E×E)).sup' (by simp) (fun p => (x p.1-w p.1)-(x p.2-w p.2))
def site (part : E→I) (w:E→ℝ) (ε:ℝ) (i:I) (e:E) : ℝ :=
  w e - if part e=i then ε else 0
noncomputable def objective (part:E→I) (w:E→ℝ) (ε:ℝ) (x:E→ℝ) : ℝ :=
  ∑ i:I, dtr x (site part w ε i)
lemma le_dtr (x w : E→ℝ) (a b:E) :
    (x a-w a)-(x b-w b) ≤ dtr x w := by
  unfold dtr
  exact Finset.le_sup' (fun p:E×E => (x p.1-w p.1)-(x p.2-w p.2)) (Finset.mem_univ (a,b))
lemma attain_dtr (x w : E→ℝ) :
    ∃ a b:E, dtr x w=(x a-w a)-(x b-w b) := by
  unfold dtr
  obtain ⟨p,_,hp⟩ := Finset.exists_mem_eq_sup' (s := (Finset.univ : Finset (E×E))) (by simp) (fun p => (x p.1-w p.1)-(x p.2-w p.2))
  exact ⟨p.1,p.2,hp⟩
lemma third_of_card (h:3≤Fintype.card I) (a b:I) : ∃ k:I, k≠a ∧ k≠b := by
  by_contra! hn
  have hs : (Finset.univ : Finset I) ⊆ {a,b} := by
    intro k _
    have hkb : k=a ∨ k=b := by
      by_cases hk:k=a
      · exact Or.inl hk
      · exact Or.inr (hn k hk)
    simpa using hkb
  have hh := Finset.card_le_card hs
  have hc : ({a,b}:Finset I).card ≤ 2 := by
    exact (Finset.card_insert_le _ _).trans (by simp)
  simp only [Finset.card_univ] at hh
  omega

theorem partition_strong_bound (part:E→I) (surj:Function.Surjective part)
    (hc:3≤Fintype.card I) (w x:E→ℝ) (ε:ℝ) :
    (Fintype.card I:ℝ)*ε+dtr x w ≤ objective part w ε x := by
  classical
  obtain ⟨emax,emin,hm⟩ := attain_dtr x w
  let a := part emin
  let b := part emax
  obtain ⟨k,hka,hkb⟩ := third_of_card hc a b
  have hmin (e:E) : x emin-w emin≤x e-w e := by
    have hh:=le_dtr x w emax e
    rw [hm] at hh
    linarith
  let r : I→E := fun i => if i=b then emax else Classical.choose (surj i)
  have hr (i:I) : part (r i)=i := by
    unfold r
    split
    · rename_i h
      simpa [b,h]
    · exact Classical.choose_spec (surj i)
  have hrb : r b=emax := by simp [r]
  let t : I→ℝ := fun i => (x (r i)-w (r i))-(x emin-w emin)
  have ht (i:I) : 0≤t i := sub_nonneg.mpr (hmin (r i))
  have htb : t b=dtr x w := by simp only [t,hrb,hm]
  have hbnd (i:I) : ε+t i-(if i=a then t k else 0)≤dtr x (site part w ε i) := by
    by_cases hi:i=a
    · subst i
      have hh:=le_dtr x (site part w ε a) (r a) (r k)
      simp [site,hr,hka,t] at hh ⊢
      linarith
    · have hh:=le_dtr x (site part w ε i) (r i) emin
      have hai : part emin≠i := Ne.symm hi
      simp [site,hr,hi,hai,t] at hh ⊢
      linarith
  have hsum:=Finset.sum_le_sum (s:=Finset.univ) (fun i _ => hbnd i)
  simp only [Finset.sum_sub_distrib,Finset.sum_add_distrib,Finset.sum_const,Finset.card_univ,nsmul_eq_mul] at hsum
  have hite : (∑ i:I, if i=a then t k else 0)=t k := by
    rw [Finset.sum_eq_single a]
    · simp
    · intro i _ hi
      simp [hi]
    · intro ha
      exact (ha (Finset.mem_univ a)).elim
  simp at hsum
  rw [hite] at hsum
  have hk : t b≤((Finset.univ : Finset I).erase k).sum t :=
    Finset.single_le_sum (f:=t) (fun i _ => ht i) (by simp [hkb.symm])
  have he:=Finset.sum_erase_add (s:=(Finset.univ:Finset I)) t (Finset.mem_univ k)
  unfold objective
  linarith

theorem objective_at_target (part:E→I) (surj:Function.Surjective part)
    (hc:3≤Fintype.card I) (w:E→ℝ) (ε:ℝ) (he:0≤ε) :
    objective part w ε w=(Fintype.card I:ℝ)*ε := by
  unfold objective
  have hdist (i:I) : dtr w (site part w ε i)=ε := by
    obtain ⟨k,hki,_⟩ := third_of_card hc i i
    obtain ⟨a,ha⟩ := surj i
    obtain ⟨b,hb⟩ := surj k
    have hle := le_dtr w (site part w ε i) a b
    have hle' : ε≤dtr w (site part w ε i) := by
      simpa [site,ha,hb,hki] using hle
    apply le_antisymm _ hle'
    unfold dtr
    apply Finset.sup'_le
    intro p _
    by_cases hp:part p.1=i <;> by_cases hq:part p.2=i <;>
      simp [site,hp,hq] <;> linarith
  simp [hdist]

theorem unique_mod_constants (part:E→I) (surj:Function.Surjective part)
    (hc:3≤Fintype.card I) (w x:E→ℝ) (ε:ℝ) (he:0≤ε)
    (h:objective part w ε x≤objective part w ε w) :
    ∃ c:ℝ, ∀ e, x e-w e=c := by
  have hb:=partition_strong_bound part surj hc w x ε
  rw [objective_at_target part surj hc w ε he] at h
  have hz:dtr x w≤0 := by linarith
  let e0:E := Classical.choice inferInstance
  refine ⟨x e0-w e0,?_⟩
  intro e
  have h1:=le_dtr x w e e0
  have h2:=le_dtr x w e0 e
  linarith
lemma dtr_nonneg (x w : E→ℝ) : 0≤dtr x w := by
  let e:E:=Classical.choice inferInstance
  have h:=le_dtr x w e e
  simpa using h
lemma dtr_self (x:E→ℝ) : dtr x x=0 := by
  apply le_antisymm _ (dtr_nonneg _ _)
  unfold dtr
  exact Finset.sup'_le _ _ (by intro p _; simp)
lemma dtr_triangle (x y z:E→ℝ) : dtr x z≤dtr x y+dtr y z := by
  rw [dtr]
  apply Finset.sup'_le
  intro p _
  have h1:=le_dtr x y p.1 p.2
  have h2:=le_dtr y z p.1 p.2
  linarith
lemma dtr_symm (x y:E→ℝ) : dtr x y=dtr y x := by
  suffices h : ∀ x y:E→ℝ, dtr x y≤dtr y x from le_antisymm (h x y) (h y x)
  intro u v
  rw [dtr]
  apply Finset.sup'_le
  intro p _
  have h:=le_dtr v u p.2 p.1
  linarith
theorem datum_separated (part:E→I) (surj:Function.Surjective part)
    (w:E→ℝ) (ε:ℝ) (i j:I) (hij:i≠j) :
    2*ε≤dtr (site part w ε i) (site part w ε j) := by
  obtain ⟨a,ha⟩:=surj i
  obtain ⟨b,hb⟩:=surj j
  have h:=le_dtr (site part w ε i) (site part w ε j) b a
  simp [site,ha,hb,hij,hij.symm] at h
  linarith
theorem datum_away (part:E→I) (surj:Function.Surjective part)
    (hc:3≤Fintype.card I) (w:E→ℝ) (ε:ℝ) (i:I) :
    ε≤dtr (site part w ε i) w := by
  obtain ⟨j,hji,_⟩:=third_of_card hc i i
  obtain ⟨a,ha⟩:=surj i
  obtain ⟨b,hb⟩:=surj j
  have h:=le_dtr (site part w ε i) w b a
  simpa [site,ha,hb,hji] using h
theorem essential_deleted (part:E→I) (surj:Function.Surjective part)
    (hc:3≤Fintype.card I) (w:E→ℝ) (ε:ℝ) (he:0<ε) (i:I) :
    ((Finset.univ:Finset I).erase i).sum (fun j => dtr w (site part w ε j))
    < ((Finset.univ:Finset I).erase i).sum (fun j => dtr (site part w ε i) (site part w ε j)) := by
  have hb:=partition_strong_bound part surj hc w (site part w ε i) ε
  have ha:=datum_away part surj hc w ε i
  have hz:=dtr_nonneg w (site part w ε i)
  have hh:=objective_at_target part surj hc w ε (le_of_lt he)
  unfold objective at hb hh
  have h1:=Finset.sum_erase_add (s:=(Finset.univ:Finset I)) (fun j => dtr w (site part w ε j)) (Finset.mem_univ i)
  have h2:=Finset.sum_erase_add (s:=(Finset.univ:Finset I)) (fun j => dtr (site part w ε i) (site part w ε j)) (Finset.mem_univ i)
  simp only [dtr_self,add_zero] at h2
  linarith
theorem perturbation_stability (part:E→I) (surj:Function.Surjective part)
    (hc:3≤Fintype.card I) (w x:E→ℝ) (ε:ℝ) (he:0≤ε)
    (v':I→E→ℝ) (η:I→ℝ)
    (hη:∀ i, dtr (v' i) (site part w ε i)≤η i)
    (hmin:(∑ i:I,dtr x (v' i))≤∑ i:I,dtr w (v' i)) :
    dtr x w≤2*∑ i:I, η i := by
  have h1 : objective part w ε x ≤ (∑ i:I,dtr x (v' i)) + ∑ i:I,η i := by
    unfold objective
    rw [←Finset.sum_add_distrib]
    apply Finset.sum_le_sum
    intro i _
    have hh:=dtr_triangle x (v' i) (site part w ε i)
    linarith [hη i]
  have h2 : (∑ i:I,dtr w (v' i)) ≤ objective part w ε w + ∑ i:I,η i := by
    unfold objective
    rw [←Finset.sum_add_distrib]
    apply Finset.sum_le_sum
    intro i _
    have hh:=dtr_triangle w (site part w ε i) (v' i)
    rw [dtr_symm (site part w ε i) (v' i)] at hh
    linarith [hη i]
  have h3:=partition_strong_bound part surj hc w x ε
  rw [objective_at_target part surj hc w ε he] at h2
  linarith

end TropicalMedianPartition
#print axioms TropicalMedianPartition.partition_strong_bound
#print axioms TropicalMedianPartition.objective_at_target
#print axioms TropicalMedianPartition.unique_mod_constants

#print axioms TropicalMedianPartition.datum_separated
#print axioms TropicalMedianPartition.essential_deleted
#print axioms TropicalMedianPartition.perturbation_stability
