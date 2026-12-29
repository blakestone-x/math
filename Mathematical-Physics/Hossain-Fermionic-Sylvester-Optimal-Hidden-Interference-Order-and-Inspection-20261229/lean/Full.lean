import Mathlib.Tactic
import Mathlib.Data.ZMod.Basic

open scoped BigOperators

namespace FermionCircuitFormal

abbrev F := ZMod 2

def pairs : Finset (Fin 6 × Fin 6) :=
  {(0,1),(0,2),(0,3),(0,4),(0,5),(1,2),(1,3),(1,4),(1,5),
   (2,3),(2,4),(2,5),(3,4),(3,5),(4,5)}

theorem pairs_card : pairs.card=15 := by decide

theorem pair_exact : ∀ p : Fin 6 × Fin 6, p ∈ pairs ↔ p.1 < p.2 := by decide

theorem scalar_parity (x e : Fin 6 → F) (hx : ∑ i,x i=0) :
    ∑ p ∈ pairs, (x p.1+x p.2)*(e p.1+e p.2)=0 := by
  simp [pairs,Fin.sum_univ_succ] at hx ⊢
  linear_combination (norm := ring_nf) (e 0+e 1+e 2+e 3+e 4+e 5)*hx
  have h4 : (4:F)=0 := by decide
  simp [h4]

variable {I : Type*} [Fintype I]

def dot (x e : I → F) : F := ∑ k,x k*e k

def rule (x e : Fin 6 → I → F) (p : Fin 6 × Fin 6) : F :=
  dot (x p.1+x p.2) (e p.1+e p.2)

theorem circuit_parity (x e : Fin 6 → I → F) (hx : ∑ i,x i=0) :
    ∑ p ∈ pairs, rule x e p=0 := by
  unfold rule dot
  rw [Finset.sum_comm]
  apply Finset.sum_eq_zero
  intro k hk
  have hh : ∑ i,x i k=0 := by
    have h := congrFun hx k
    simpa only [Finset.sum_apply,Pi.zero_apply] using h
  exact scalar_parity (fun i => x i k) (fun i => e i k) hh

theorem circuit_violation (x e : Fin 6 → I → F) (hx : ∑ i,x i=0) :
    ∃ p ∈ pairs, rule x e p ≠ 1 := by
  by_contra h
  push Not at h
  have hsum : ∑ p ∈ pairs, rule x e p=(1:F) := by
    calc
      _ = ∑ _ ∈ pairs,(1:F) := Finset.sum_congr rfl h
      _ = 1 := by rw [Finset.sum_const,pairs_card]; decide
  rw [circuit_parity x e hx] at hsum
  exact zero_ne_one hsum

section Blocks

abbrev Local := Fin 3 → F

def bit (i : Fin 3) : Local := fun j => if j=i then 1 else 0

def qzero : Finset Local := {0,bit 1,bit 2,bit 0+bit 1+bit 2}
def qone : Finset Local := {bit 0,bit 0+bit 1,bit 0+bit 2,bit 1+bit 2}

theorem qzero_card : qzero.card=4 := by decide
theorem qone_card : qone.card=4 := by decide
theorem q_disjoint : Disjoint qzero qone := by decide
theorem q_partition : qzero ∪ qone = Finset.univ := by decide
theorem qzero_sum : ∑ x ∈ qzero,x=bit 0 := by decide
theorem qone_sum : ∑ x ∈ qone,x=bit 0 := by decide

def block (a : Bool) : Finset Local := if a then qone else qzero

theorem block_card (a : Bool) : (block a).card=4 := by cases a <;> simp [block,qzero_card,qone_card]
theorem block_sum (a : Bool) : ∑ x ∈ block a,x=bit 0 := by cases a <;> simp [block,qzero_sum,qone_sum]

variable {J : Type*} [DecidableEq J]

def liftedBlock (z : J) (a : Bool) : Finset (J×Local) :=
  (block a).image (fun x => (z,x))

theorem lifted_card (z : J) (a : Bool) : (liftedBlock z a).card=4 := by
  unfold liftedBlock
  rw [Finset.card_image_of_injective]
  · exact block_card a
  · intro x y h
    exact congrArg Prod.snd h

theorem lifted_disjoint (z w : J) (a b : Bool) (h : z≠w ∨ a≠b) :
    Disjoint (liftedBlock z a) (liftedBlock w b) := by
  rw [Finset.disjoint_left]
  intro p hp hq
  obtain ⟨x,hx,he⟩ := Finset.mem_image.mp hp
  obtain ⟨y,hy,hf⟩ := Finset.mem_image.mp hq
  have hz : z=w := congrArg Prod.fst (he.trans hf.symm)
  have hxy : x=y := congrArg Prod.snd (he.trans hf.symm)
  rcases h with h|h
  · exact h hz
  · subst y
    cases a <;> cases b <;> simp [block] at hx hy h
    · exact Finset.disjoint_left.mp q_disjoint hx hy
    · exact Finset.disjoint_left.mp q_disjoint hy hx


variable [AddCommGroup J] [Module F J]

theorem lifted_sum (z : J) (a : Bool) :
    ∑ x ∈ liftedBlock z a,x=(0,bit 0) := by
  unfold liftedBlock
  rw [Finset.sum_image (by intro x hx y hy h; exact congrArg Prod.snd h)]
  apply Prod.ext
  · rw [Prod.fst_sum,Finset.sum_const,block_card]
    have h4 : (4:F)=0 := by decide
    rw [←Nat.cast_smul_eq_nsmul F,show ((4:ℕ):F)=4 by rfl,h4,zero_smul]
  · rw [Prod.snd_sum]
    exact block_sum a

def fixedPair : Finset (J×Local) := {(0,0),(0,bit 0)}

theorem bit_nonzero : bit 0 ≠ 0 := by decide

omit [Module F J] in
theorem fixed_pair_card : (fixedPair (J := J)).card=2 := by
  have hne : ((0,0):J×Local) ≠ (0,bit 0) := fun h => bit_nonzero (congrArg Prod.snd h).symm
  simp [fixedPair,hne]

omit [Module F J] in
theorem fixed_pair_sum : ∑ x ∈ (fixedPair (J := J)),x=(0,bit 0) := by
  simp [fixedPair]

omit [Module F J] in
theorem fixed_pair_disjoint (z : J) (a : Bool) (hz : z≠0) :
    Disjoint fixedPair (liftedBlock z a) := by
  rw [Finset.disjoint_left]
  intro p hp hq
  obtain ⟨x,hx,he⟩ := Finset.mem_image.mp hq
  have hzero : p.1=0 := by
    simp only [fixedPair,Finset.mem_insert,Finset.mem_singleton] at hp
    rcases hp with rfl|rfl <;> rfl
  exact hz ((congrArg Prod.fst he).trans hzero)

def sixCircuit (z : J) (a : Bool) : Finset (J×Local) := fixedPair ∪ liftedBlock z a

omit [Module F J] in
theorem six_circuit_card (z : J) (a : Bool) (hz : z≠0) :
    (sixCircuit z a).card=6 := by
  rw [sixCircuit,Finset.card_union_of_disjoint (fixed_pair_disjoint z a hz),fixed_pair_card,lifted_card]

theorem six_circuit_sum (z : J) (a : Bool) (hz : z≠0) :
    ∑ x ∈ sixCircuit z a,x=0 := by
  rw [sixCircuit,Finset.sum_union (fixed_pair_disjoint z a hz),fixed_pair_sum,lifted_sum]
  apply Prod.ext
  · simp
  · change bit 0 + bit 0 = (0:Local)
    decide

variable [Fintype J]

def blockIndices : Finset (J×Bool) :=
  ((Finset.univ : Finset J).erase 0) ×ˢ (Finset.univ : Finset Bool)

omit [Module F J] in
theorem block_index_count : (blockIndices (J:=J)).card=2*(Fintype.card J-1) := by
  simp [blockIndices,Finset.card_product,Finset.card_erase_of_mem (Finset.mem_univ (0:J)),Nat.mul_comm]

end Blocks


def violation (u v : ℝ) := 1-u-v+2*u*v

theorem violation_nonnegative {u v : ℝ} (hu : 0≤u) (hu1 : u≤1)
    (hv : 0≤v) (hv1 : v≤1) : 0≤violation u v := by
  have ha := mul_nonneg hu hv
  have hb := mul_nonneg (sub_nonneg.mpr hu1) (sub_nonneg.mpr hv1)
  unfold violation
  nlinarith

theorem zero_violation_endpoints {u v : ℝ} (hu : 0≤u) (hu1 : u≤1)
    (hv : 0≤v) (hv1 : v≤1) (hz : violation u v=0) :
    (u=0 ∧ v=1) ∨ (u=1 ∧ v=0) := by
  have ha := mul_nonneg hu hv
  have hb := mul_nonneg (sub_nonneg.mpr hu1) (sub_nonneg.mpr hv1)
  have he1 : u*v=0 := by unfold violation at hz; nlinarith
  have he2 : (1-u)*(1-v)=0 := by unfold violation at hz; nlinarith
  rcases mul_eq_zero.mp he1 with h|h
  · left
    refine ⟨h,?_⟩
    rw [h] at he2
    linarith
  · right
    refine ⟨?_,h⟩
    rw [h] at he2
    linarith

theorem endpoint_violation_bound {u v u0 v0 : ℝ} (hu : 0≤u) (hu1 : u≤1)
    (hv : 0≤v) (hv1 : v≤1) (he : (u0=0 ∧ v0=1) ∨ (u0=1 ∧ v0=0)) :
    violation u v≤|u-u0|+|v-v0| := by
  rcases he with ⟨rfl,rfl⟩|⟨rfl,rfl⟩
  · rw [sub_zero,abs_of_nonneg hu,abs_of_nonpos (sub_nonpos.mpr hv1)]
    unfold violation
    nlinarith [mul_nonneg hu (sub_nonneg.mpr hv1)]
  · rw [sub_zero,abs_of_nonneg hv,abs_of_nonpos (sub_nonpos.mpr hu1)]
    unfold violation
    nlinarith [mul_nonneg hv (sub_nonneg.mpr hu1)]

#print axioms violation_nonnegative
#print axioms zero_violation_endpoints
#print axioms endpoint_violation_bound
#print axioms lifted_sum
#print axioms fixed_pair_card
#print axioms fixed_pair_sum
#print axioms fixed_pair_disjoint
#print axioms six_circuit_card
#print axioms six_circuit_sum
#print axioms block_index_count
#print axioms pairs_card
#print axioms pair_exact
#print axioms scalar_parity
#print axioms circuit_parity
#print axioms circuit_violation
#print axioms qzero_card
#print axioms qone_card
#print axioms q_disjoint
#print axioms q_partition
#print axioms qzero_sum
#print axioms qone_sum
#print axioms block_card
#print axioms block_sum
#print axioms lifted_card
#print axioms lifted_disjoint
end FermionCircuitFormal
