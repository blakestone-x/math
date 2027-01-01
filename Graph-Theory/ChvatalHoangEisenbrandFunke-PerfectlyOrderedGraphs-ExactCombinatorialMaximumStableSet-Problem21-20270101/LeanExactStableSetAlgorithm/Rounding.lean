import StableValue
namespace PerfectOrder
open Finset
variable {V:Type*} [Fintype V] [DecidableEq V]
def roundedWeight (M U:ℕ) (u:V→ℕ) (v:V) : ℕ := M*u v/U
omit [Fintype V] [DecidableEq V] in theorem roundedWeight_bounds (M U:ℕ) (hM:0<M) (hU:0<U) (u:V→ℕ) (v:V) :
    (roundedWeight M U u v:ℝ)/(M:ℝ)≤(u v:ℝ)/(U:ℝ) ∧
    (u v:ℝ)/(U:ℝ)≤((roundedWeight M U u v:ℝ)+1)/(M:ℝ) := by
  have h1:roundedWeight M U u v*U≤M*u v:=Nat.div_mul_le_self _ _
  have h2:M*u v<(roundedWeight M U u v+1)*U:=Nat.lt_mul_of_div_lt (by omega : M*u v/U<M*u v/U+1) hU
  have h1':(roundedWeight M U u v:ℝ)*U≤M*u v:=by exact_mod_cast h1
  have h2':(M:ℝ)*u v≤((roundedWeight M U u v:ℝ)+1)*U:=by exact_mod_cast h2.le
  constructor
  · apply (div_le_div_iff₀ (by positivity) (by positivity)).mpr
    simpa [mul_comm] using h1'
  · apply (div_le_div_iff₀ (by positivity) (by positivity)).mpr
    simpa [mul_comm] using h2'
noncomputable def roundedMass (M U:ℕ) (u:V→ℕ) (S:Finset V) : ℝ :=
    ∑ v∈S,(roundedWeight M U u v:ℝ)/(M:ℝ)
noncomputable def relativeMass (U:ℕ) (u:V→ℕ) (S:Finset V) : ℝ := ∑ v∈S,(u v:ℝ)/(U:ℝ)
omit [Fintype V] [DecidableEq V] in theorem roundedMass_bounds (M U:ℕ) (hM:0<M) (hU:0<U) (u:V→ℕ) (S:Finset V) :
    roundedMass M U u S≤relativeMass U u S ∧
    relativeMass U u S≤roundedMass M U u S+(S.card:ℝ)/(M:ℝ) := by
  constructor
  · exact sum_le_sum fun v _=>(roundedWeight_bounds M U hM hU u v).1
  · unfold relativeMass roundedMass
    calc
      (∑ v∈S,(u v:ℝ)/(U:ℝ))≤∑ v∈S,((roundedWeight M U u v:ℝ)+1)/(M:ℝ) :=
        sum_le_sum fun v _=>(roundedWeight_bounds M U hM hU u v).2
      _=_ := by simp [sum_add_distrib,div_eq_mul_inv,add_mul]
omit [DecidableEq V] in theorem rounded_replication_budget (M:ℕ) (hM:0<M) (u:V→ℕ) (hU:0<∑ v,u v) :
    ∑ v,roundedWeight M (∑ v,u v) u v≤M := by
  let U:=∑ v,u v
  have h:roundedMass M U u univ≤relativeMass U u univ:=(roundedMass_bounds M U hM hU u univ).1
  unfold roundedMass relativeMass at h
  rw [←sum_div,←sum_div] at h
  have hu : (∑ v,(u v:ℝ))=U:=by simp [U]
  rw [hu,div_self (by positivity)] at h
  have hf: (∑ v,(roundedWeight M U u v:ℝ))≤M := by
    exact (div_le_one (by positivity)).mp h
  exact_mod_cast hf
omit [DecidableEq V] in theorem rounded_max_loss (G:SimpleGraph V) (M U:ℕ) (hM:0<M) (hU:0<U) (u:V→ℕ)
    (C D:Finset V) (hD:clique G D)
    (hmax:∀ S,clique G S→∑ v∈S,roundedWeight M U u v≤∑ v∈C,roundedWeight M U u v) :
    relativeMass U u D-(Fintype.card V:ℝ)/(M:ℝ)≤relativeMass U u C := by
  have hS : (∑ v∈D,(roundedWeight M U u v:ℝ))≤∑ v∈C,(roundedWeight M U u v:ℝ) := by
    exact_mod_cast hmax D hD
  have hr : roundedMass M U u D≤roundedMass M U u C := by
    unfold roundedMass
    rw [←sum_div,←sum_div]
    exact div_le_div_of_nonneg_right hS (Nat.cast_nonneg M)
  have h1:=(roundedMass_bounds M U hM hU u D).2
  have h2:=(roundedMass_bounds M U hM hU u C).1
  have hcard : (D.card:ℝ)/(M:ℝ)≤Fintype.card V/(M:ℝ) := by
    exact div_le_div_of_nonneg_right (by exact_mod_cast card_le_univ D) (Nat.cast_nonneg M)
  linarith
end PerfectOrder

#print axioms PerfectOrder.roundedWeight
#print axioms PerfectOrder.roundedWeight_bounds
#print axioms PerfectOrder.roundedMass
#print axioms PerfectOrder.relativeMass
#print axioms PerfectOrder.roundedMass_bounds
#print axioms PerfectOrder.rounded_replication_budget
#print axioms PerfectOrder.rounded_max_loss
