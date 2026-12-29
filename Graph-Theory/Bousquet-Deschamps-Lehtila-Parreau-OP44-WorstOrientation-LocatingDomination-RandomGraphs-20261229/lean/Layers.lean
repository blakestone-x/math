import Charge
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
namespace OP44
open Finset
open scoped BigOperators
variable {V E:Type*} [DecidableEq E] [Fintype E]
variable {G:SimpleGraph V} [DecidableRel G.Adj]
variable (endp:E → Bool → V)

def layer (w:E → ℕ) (z:ℕ):Finset E:=univ.filter (fun e=>z<w e)
def hit (w:E → ℕ) (z:ℕ) (e:E):ℝ:=if z<w e then 1 else 0
def Ccount (A B:Finset E):ℝ:=∑ e∈A,∑ f∈B,(ind (conflict (G:=G) endp e f):ℝ)

omit [DecidableEq E] [Fintype E] in theorem hit_sum (w:E → ℕ) (M:ℕ) (e:E) (hw:w e≤M):
    ∑ z∈range M,hit w z e=(w e:ℝ):=by
  unfold hit
  rw [←sum_filter]
  have he:(range M).filter (fun z=>z<w e)=range (w e):=by ext z; simp; omega
  rw [he]
  simp

omit [DecidableEq E] in theorem layer_card (w:E → ℕ) (z:ℕ):
    ((layer w z).card:ℝ)=∑ e,hit w z e:=by
  unfold layer hit
  rw [←sum_filter]
  simp

omit [DecidableEq E] in theorem layer_card_sum (w:E → ℕ) (M:ℕ) (hw:∀ e,w e≤M):
    (∑ z∈range M,((layer w z).card:ℝ))=W (fun e=>(w e:ℝ)):=by
  simp_rw [layer_card]
  rw [sum_comm]
  unfold W
  exact sum_congr rfl (fun e _=>hit_sum w M e (hw e))

omit [Fintype E] in theorem Ccount_nonneg (A B:Finset E):0≤Ccount (G:=G) endp A B:=by
  unfold Ccount
  exact sum_nonneg (fun e _=>sum_nonneg (fun f _=>Nat.cast_nonneg _))

theorem Ccount_layer (w:E → ℕ) (z y:ℕ):
    Ccount (G:=G) endp (layer w z) (layer w y)=
      ∑ e,∑ f,hit w z e*hit w y f*(ind (conflict (G:=G) endp e f):ℝ):=by
  unfold Ccount layer
  rw [sum_filter]
  apply sum_congr rfl
  intro e _
  rw [sum_filter]
  by_cases hz:z<w e
  · simp [hz,hit]
  · simp [hz,hit]

theorem weighted_layer_identity (w:E → ℕ) (M:ℕ) (hw:∀e,w e≤M):
    Q (G:=G) endp (fun e=>(w e:ℝ))=
      ∑ z∈range M,∑ y∈range M,Ccount (G:=G) endp (layer w z) (layer w y):=by
  simp_rw [Ccount_layer]
  let F :=fun z y e f=>hit w z e*hit w y f*(ind (conflict (G:=G) endp e f):ℝ)
  change Q (G:=G) endp (fun e=>(w e:ℝ))=∑ z∈range M,∑ y∈range M,∑ e,∑ f,F z y e f
  symm
  calc
    _ = ∑ z∈range M,∑ e,∑ y∈range M,∑ f,F z y e f := by
      apply sum_congr rfl
      intro z _
      rw [sum_comm]
    _ = ∑ e,∑ z∈range M,∑ y∈range M,∑ f,F z y e f := sum_comm
    _ = ∑ e,∑ z∈range M,∑ f,∑ y∈range M,F z y e f := by
      apply sum_congr rfl
      intro e _
      apply sum_congr rfl
      intro z _
      rw [sum_comm]
    _ = ∑ e,∑ f,∑ z∈range M,∑ y∈range M,F z y e f := by
      apply sum_congr rfl
      intro e _
      rw [sum_comm]
    _ = Q (G:=G) endp (fun e=>(w e:ℝ)) := by
      unfold Q
      apply sum_congr rfl
      intro e _
      apply sum_congr rfl
      intro f _
      dsimp [F]
      simp_rw [←sum_mul,←mul_sum]
      rw [hit_sum w M f (hw f),←sum_mul,hit_sum w M e (hw e)]

def goodLayers (w:E → ℕ) (M L:ℕ):Finset ℕ:=(range M).filter (fun z=>L≤(layer w z).card)
def badLayers (w:E → ℕ) (M L:ℕ):Finset ℕ:=(range M).filter (fun z=>¬L≤(layer w z).card)

omit [DecidableEq E] in theorem layer_partition (w:E → ℕ) (M L:ℕ):
    (∑ z∈goodLayers w M L,((layer w z).card:ℝ))+
    (∑ z∈badLayers w M L,((layer w z).card:ℝ))=
    ∑ z∈range M,((layer w z).card:ℝ):=by
  unfold goodLayers badLayers
  rw [sum_filter,sum_filter,←sum_add_distrib]
  apply sum_congr rfl
  intro z _
  by_cases h:L≤(layer w z).card <;> simp [h]

omit [DecidableEq E] in theorem bad_mass_le (w:E → ℕ) (M L:ℕ):
    (∑ z∈badLayers w M L,((layer w z).card:ℝ))≤(L:ℝ)*M:=by
  calc
    _ ≤ ∑ z∈badLayers w M L,(L:ℝ) := by
      apply sum_le_sum
      intro z hz
      have h:¬ L≤(layer w z).card:=(mem_filter.mp hz).2
      exact_mod_cast (le_of_lt (lt_of_not_ge h))
    _ ≤ ∑ z∈range M,(L:ℝ) := sum_le_sum_of_subset_of_nonneg (filter_subset _ _) (fun _ _ _=>Nat.cast_nonneg _)
    _ = (L:ℝ)*M := by simp [mul_comm]

def mass (w:E → ℕ) (M L:ℕ):ℝ:=∑ z∈goodLayers w M L,((layer w z).card:ℝ)

omit [DecidableEq E] in theorem good_mass_lower (w:E → ℕ) (M L:ℕ) (hw:∀e,w e≤M):
    W (fun e=>(w e:ℝ))-(L:ℝ)*M≤mass w M L:=by
  have hp:=layer_partition w M L
  rw [layer_card_sum w M hw] at hp
  have hb:=bad_mass_le w M L
  unfold mass
  linarith

theorem good_conflict_lower (w:E → ℕ) (M L:ℕ) (β:ℝ) (_hβ:0≤β)
    (hprop:∀ A B:Finset E,L≤A.card → L≤B.card → β*(A.card:ℝ)*B.card≤Ccount (G:=G) endp A B)
    (hw:∀e,w e≤M):
    β*(mass w M L)^2≤Q (G:=G) endp (fun e=>(w e:ℝ)):=by
  rw [weighted_layer_identity endp w M hw]
  have hs:(∑ z∈goodLayers w M L,∑ y∈goodLayers w M L,
      Ccount (G:=G) endp (layer w z) (layer w y))≤
      ∑ z∈range M,∑ y∈range M,Ccount (G:=G) endp (layer w z) (layer w y):=by
    have hsub:goodLayers w M L⊆range M:=filter_subset _ _
    calc
      _ ≤ ∑ z∈goodLayers w M L,∑ y∈range M,Ccount (G:=G) endp (layer w z) (layer w y) :=
        sum_le_sum (fun z _=>sum_le_sum_of_subset_of_nonneg hsub (fun y _ _=>Ccount_nonneg endp _ _))
      _ ≤ _ := sum_le_sum_of_subset_of_nonneg hsub (fun z _ _=>sum_nonneg (fun y _=>Ccount_nonneg endp _ _))
  have hl:∑ z∈goodLayers w M L,∑ y∈goodLayers w M L,
      β*((layer w z).card:ℝ)*(layer w y).card≤
      ∑ z∈goodLayers w M L,∑ y∈goodLayers w M L,Ccount (G:=G) endp (layer w z) (layer w y):=by
    apply sum_le_sum
    intro z hz
    apply sum_le_sum
    intro y hy
    exact hprop _ _ (mem_filter.mp hz).2 (mem_filter.mp hy).2
  have he:(∑ z∈goodLayers w M L,∑ y∈goodLayers w M L,
      β*((layer w z).card:ℝ)*(layer w y).card)=β*(mass w M L)^2:=by
    unfold mass
    simp_rw [←mul_sum]
    rw [←sum_mul,←mul_sum]
    ring
  rw [he] at hl
  exact hl.trans hs

theorem weighted_dense_lower (w:E → ℕ) (M L:ℕ) (β:ℝ) (hβ:0≤β)
    (hprop:∀ A B:Finset E,L≤A.card → L≤B.card → β*(A.card:ℝ)*B.card≤Ccount (G:=G) endp A B)
    (hw:∀e,w e≤M)
    (hbig:2*(L:ℝ)*M≤W (fun e=>(w e:ℝ))):
    β*(W (fun e=>(w e:ℝ)))^2/4≤Q (G:=G) endp (fun e=>(w e:ℝ)):=by
  have hm:=good_mass_lower w M L hw
  have hhalf:W (fun e=>(w e:ℝ))/2≤mass w M L:=by linarith
  have hW:0≤W (fun e=>(w e:ℝ)):=sum_nonneg (fun _ _=>Nat.cast_nonneg _)
  have hm2: (W (fun e=>(w e:ℝ))/2)^2≤(mass w M L)^2:=by nlinarith
  have hh:=mul_le_mul_of_nonneg_left hm2 hβ
  have hq:=good_conflict_lower endp w M L β hβ hprop hw
  nlinarith

end OP44

#print axioms OP44.hit_sum
#print axioms OP44.layer_card
#print axioms OP44.layer_card_sum
#print axioms OP44.Ccount_nonneg
#print axioms OP44.Ccount_layer
#print axioms OP44.weighted_layer_identity
#print axioms OP44.layer_partition
#print axioms OP44.bad_mass_le
#print axioms OP44.good_mass_lower
#print axioms OP44.good_conflict_lower
#print axioms OP44.weighted_dense_lower
