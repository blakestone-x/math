import Mathlib.Algebra.MonoidAlgebra.Basic
import Mathlib.RingTheory.TwoSidedIdeal.Operations
import Mathlib.GroupTheory.Perm.Basic
import Mathlib.Tactic
namespace Spin
set_option linter.unusedSectionVars false
variable {ι G : Type*} [DecidableEq ι] [Group G]

structure Carrier (θ : G→*Equiv.Perm ι) where
  set : Finset ι
  lift : G
  fixes : ∀ x∉set,θ lift x=x

@[ext] theorem carrier_ext (θ : G→*Equiv.Perm ι) (a b : Carrier θ)
    (hset : a.set=b.set) (hlift : a.lift=b.lift) : a=b := by
  cases a; cases b; simp_all

instance (θ : G→*Equiv.Perm ι) : One (Carrier θ) :=
  ⟨⟨∅,1,by simp⟩⟩

instance (θ : G→*Equiv.Perm ι) : Mul (Carrier θ) :=
  ⟨fun a b=>⟨a.set∪b.set,a.lift*b.lift,by
      intro x hx
      have h := not_or.mp (by simpa only [Finset.mem_union] using hx)
      rw [map_mul,Equiv.Perm.mul_apply,b.fixes x h.2,a.fixes x h.1]⟩⟩

@[simp] theorem one_set (θ : G→*Equiv.Perm ι) : (1 : Carrier θ).set=∅ := rfl
@[simp] theorem one_lift (θ : G→*Equiv.Perm ι) : (1 : Carrier θ).lift=1 := rfl
@[simp] theorem mul_set (θ : G→*Equiv.Perm ι) (a b : Carrier θ) : (a*b).set=a.set∪b.set := rfl
@[simp] theorem mul_lift (θ : G→*Equiv.Perm ι) (a b : Carrier θ) : (a*b).lift=a.lift*b.lift := rfl

instance (θ : G→*Equiv.Perm ι) : Monoid (Carrier θ) where
  one_mul a := by ext <;> simp
  mul_one a := by ext <;> simp
  mul_assoc a b c := by ext <;> simp [Finset.union_assoc,mul_assoc]

def centralCarrier (θ : G→*Equiv.Perm ι) (z : G) (hz : θ z=1) : Carrier θ :=
  ⟨∅,z,by simp [hz]⟩

theorem centralCarrier_comm (θ : G→*Equiv.Perm ι) (z : G) (hz : θ z=1)
    (hc : ∀ g,z*g=g*z) (a : Carrier θ) :
    centralCarrier θ z hz*a=a*centralCarrier θ z hz := by
  ext
  · simp [centralCarrier]
  · exact hc _

theorem centralCarrier_sq (θ : G→*Equiv.Perm ι) (z : G) (hz : θ z=1) (hsq : z*z=1) :
    centralCarrier θ z hz*centralCarrier θ z hz=1 := by
  ext <;> simp [centralCarrier,hsq]

theorem centralCarrier_free (θ : G→*Equiv.Perm ι) (z : G) (hz : θ z=1) (hne : z≠1)
    (a : Carrier θ) : centralCarrier θ z hz*a≠a := by
  intro h
  have hh := congrArg Carrier.lift h
  change z*a.lift=a.lift at hh
  exact hne (mul_right_cancel (show z*a.lift=1*a.lift by simpa using hh))

def forget (θ : G→*Equiv.Perm ι) : Carrier θ→*G where
  toFun := Carrier.lift
  map_one' := rfl
  map_mul' _ _ := rfl

def moved {ι G : Type*} [DecidableEq ι] [Group G] {θ : G→*Equiv.Perm ι}
    (a : Carrier θ) : Finset ι := a.set.filter (fun x=>θ a.lift x≠x)

def degree {θ : G→*Equiv.Perm ι} (a : Carrier θ) : ℕ := 2*a.set.card-(moved a).card

theorem moved_subset {θ : G→*Equiv.Perm ι} (a : Carrier θ) : moved a⊆a.set := Finset.filter_subset _ _

theorem moved_iff {θ : G→*Equiv.Perm ι} (a : Carrier θ) (x : ι) :
    x∈moved a ↔ θ a.lift x≠x := by
  unfold moved
  rw [Finset.mem_filter]
  exact ⟨And.right,fun h=>⟨by by_contra hn; exact h (a.fixes x hn),h⟩⟩

theorem moved_mul_outside_inter {θ : G→*Equiv.Perm ι} (a b : Carrier θ) (x : ι)
    (h : x∉a.set∩b.set) :
    (x∈moved (a*b) ↔ x∈moved a ∨ x∈moved b) ∧ ¬(x∈moved a ∧ x∈moved b) := by
  simp only [Finset.mem_inter,not_and_or] at h
  simp only [moved_iff,mul_lift,map_mul,Equiv.Perm.mul_apply]
  rcases h with ha|hb
  · rw [a.fixes x ha]
    have he : θ a.lift (θ b.lift x)≠x ↔ θ b.lift x≠x := by
      have h0 := a.fixes x ha
      constructor
      · intro h1 h2; exact h1 (h2.symm ▸ h0)
      · intro h1 h2; exact h1 ((θ a.lift).injective (h2.trans h0.symm))
    simp [he]
  · rw [b.fixes x hb]
    simp

theorem source_support_loss {θ : G→*Equiv.Perm ι} (a b : Carrier θ) :
    (moved a).card+(moved b).card≤(moved (a*b)).card+2*(a.set∩b.set).card := by
  classical
  let U:=a.set∪b.set
  have hcard (s : Finset ι) (hs : s⊆U) : s.card=∑ x∈U,if x∈s then 1 else 0 := by
    rw [←Finset.card_filter]
    congr 1
    ext x
    simp only [Finset.mem_filter]
    exact ⟨fun h=>⟨hs h,h⟩,fun h=>h.2⟩
  rw [hcard (moved a) ((moved_subset a).trans Finset.subset_union_left),
      hcard (moved b) ((moved_subset b).trans Finset.subset_union_right),
      hcard (moved (a*b)) (moved_subset (a*b)),
      hcard (a.set∩b.set) (Finset.inter_subset_left.trans Finset.subset_union_left),
      ←Finset.sum_add_distrib,Finset.mul_sum,←Finset.sum_add_distrib]
  apply Finset.sum_le_sum
  intro x hx
  by_cases h : x∈a.set∩b.set
  · simp [h]
    split <;> split <;> omega
  · obtain ⟨he,hn⟩ := moved_mul_outside_inter a b x h
    simp only [h,if_false,mul_zero,add_zero,he]
    by_cases ha : x∈moved a <;> by_cases hb : x∈moved b <;> simp_all

theorem source_degree_subadditive {θ : G→*Equiv.Perm ι} (a b : Carrier θ) :
    degree (a*b)≤degree a+degree b := by
  have hl := source_support_loss a b
  have hcard := Finset.card_union_add_card_inter a.set b.set
  have ha := Finset.card_le_card (moved_subset a)
  have hb := Finset.card_le_card (moved_subset b)
  have hc := Finset.card_le_card (moved_subset (a*b))
  unfold degree
  rw [mul_set] at hc ⊢
  omega

theorem source_degree_fixed_points {θ : G→*Equiv.Perm ι} (a : Carrier θ) :
    degree a=a.set.card+(a.set.filter (fun x=>θ a.lift x=x)).card := by
  have h : (a.set.filter (fun x=>θ a.lift x=x)).card+(moved a).card=a.set.card :=
    Finset.card_filter_add_card_filter_not (s:=a.set) (fun x=>θ a.lift x=x)
  unfold degree
  omega

end Spin

#print axioms Spin.carrier_ext
#print axioms Spin.one_set
#print axioms Spin.one_lift
#print axioms Spin.mul_set
#print axioms Spin.mul_lift
#print axioms Spin.centralCarrier_comm
#print axioms Spin.centralCarrier_sq
#print axioms Spin.centralCarrier_free
#print axioms Spin.moved_subset
#print axioms Spin.moved_iff
#print axioms Spin.moved_mul_outside_inter
#print axioms Spin.source_support_loss
#print axioms Spin.source_degree_subadditive
#print axioms Spin.source_degree_fixed_points
