import Potential
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Finset.Max
namespace OP44
open Finset
open scoped BigOperators
variable {V E J:Type*} [DecidableEq V] [DecidableEq E] [Fintype E] [DecidableEq J] [Fintype J]
variable {G:SimpleGraph V} (D:Orientation G) [DecidableRel D.arc] [DecidableRel G.Adj]
variable (U:Finset V) (lab:V → J) (endp:E → Bool → V)

def matchCount (j:J):ℕ:=(univ.filter (fun e=>lab (endp e false)=j)).card

omit [DecidableEq V] [DecidableEq E] in theorem W_eq_class_counts :
    W (fun f=>(classWeight U lab endp f:ℝ))=
      ∑ j:J,((group U lab j).card:ℝ)*matchCount lab endp j:=by
  have hcard(j:J):((matchCount lab endp j):ℝ)=∑ f:E,if lab (endp f false)=j then (1:ℝ) else 0:=by
    unfold matchCount
    rw [←sum_filter]
    simp
  simp_rw [hcard,mul_sum]
  rw [sum_comm]
  unfold W classWeight
  apply sum_congr rfl
  intro f _
  simp [mul_ite]

theorem pot_nonneg (m:ℕ):0≤pot m:=by
  by_cases h:m=0
  · simp [pot,h]
  · unfold pot
    have hm:1≤(m:ℝ):=by exact_mod_cast (show 1≤m by omega)
    exact div_nonneg (mul_nonneg (Nat.cast_nonneg _) (sub_nonneg.mpr hm)) (by norm_num)

theorem pair_weight_ge_pot (m:ℕ):pot m≤(m:ℝ)*(↑(m/2):ℝ):=by
  have h:m≤2*(m/2)+1:=by omega
  have hr:(m:ℝ)≤2*(↑(m/2):ℝ)+1:=by exact_mod_cast h
  unfold pot
  have hm:0≤(m:ℝ):=Nat.cast_nonneg _
  nlinarith

omit [DecidableEq V] [DecidableEq E] in theorem W_ge_potential
    (hfull:∀ j:J,matchCount lab endp j=(group U lab j).card/2):
    potential U lab≤W (fun f=>(classWeight U lab endp f:ℝ)):=by
  rw [W_eq_class_counts U lab endp]
  unfold potential
  apply sum_le_sum
  intro j _
  rw [hfull j]
  exact pair_weight_ge_pot _

omit [DecidableEq E] [Fintype E] [Fintype J] in theorem weight_ge_two (e:E) (hU:∀ e i,endp e i∈U)
    (hlabel:∀e,lab (endp e false)=lab (endp e true))
    (hinj:Function.Injective (fun p:E×Bool=>endp p.1 p.2)):
    2≤classWeight U lab endp e:=by
  unfold classWeight
  have hf:endp e false∈group U lab (lab (endp e false)):=mem_filter.mpr ⟨hU _ _,rfl⟩
  have ht:endp e true∈group U lab (lab (endp e false)):=mem_filter.mpr ⟨hU _ _,(hlabel e).symm⟩
  have hne:endp e false≠endp e true:=by
    intro he
    have hp:(e,false)=(e,true):=hinj (show endp e false=endp e true from he)
    exact Bool.noConfusion (congrArg Prod.snd hp)
  have hsub:({endp e false,endp e true}:Finset V)⊆group U lab (lab (endp e false)):=by
    intro v hv
    simp at hv
    rcases hv with rfl|rfl <;> assumption
  have hcard:=card_le_card hsub
  simpa [hne] using hcard

omit [DecidableEq E] [Fintype E] in theorem weight_sq_le_four_potential (e:E) (hU:∀ e i,endp e i∈U)
    (hlabel:∀e,lab (endp e false)=lab (endp e true))
    (hinj:Function.Injective (fun p:E×Bool=>endp p.1 p.2)):
    (classWeight U lab endp e:ℝ)^2≤4*potential U lab:=by
  have h2:=weight_ge_two U lab endp e hU hlabel hinj
  have h2r:2≤(classWeight U lab endp e:ℝ):=by exact_mod_cast h2
  have hPot:pot (classWeight U lab endp e)≤potential U lab:=by
    unfold classWeight potential
    exact single_le_sum (f:=fun j:J=>pot (group U lab j).card) (fun j _=>pot_nonneg _) (mem_univ (lab (endp e false)))
  unfold pot at hPot
  nlinarith

theorem large_step (L:ℕ) (hL:0<L) (β:ℝ) (hβ:0≤β)
    (hprop:∀ A B:Finset E,L≤A.card → L≤B.card → β*(A.card:ℝ)*B.card≤Ccount (G:=G) endp A B)
    (hfull:∀ j:J,matchCount lab endp j=(group U lab j).card/2)
    (hU:∀ e i,endp e i∈U) (hlabel:∀ e,lab (endp e false)=lab (endp e true))
    (hinj:Function.Injective (fun p:E×Bool=>endp p.1 p.2))
    (hlarge:16*(L:ℝ)^2≤potential U lab):
    ∃ e:E,∃ i:Bool,afterPotential D U lab (endp e i)≤(1-β/32)*potential U lab:=by
  classical
  let w:=classWeight U lab endp
  let P:=potential U lab
  let Wt:=W (fun e=>(w e:ℝ))
  have hPW:P≤Wt:=W_ge_potential U lab endp hfull
  have hLr:0<(L:ℝ):=by exact_mod_cast hL
  have hP:0<P:=lt_of_lt_of_le (by positivity) hlarge
  have hW:0<Wt:=hP.trans_le hPW
  have hnon:Nonempty E:=by
    by_contra h
    have huniv:(univ:Finset E)=∅:=by
      apply eq_empty_iff_forall_notMem.mpr
      intro e _
      exact h ⟨e⟩
    unfold Wt W at hW
    rw [huniv,sum_empty] at hW
    linarith
  letI:=hnon
  obtain ⟨eMax,_,hmax⟩:=exists_max_image (univ:Finset E) w univ_nonempty
  let M:=w eMax
  have hM:∀e,w e≤M:=fun e=>hmax e (mem_univ _)
  have hM2:(M:ℝ)^2≤4*P:=weight_sq_le_four_potential U lab endp eMax hU hlabel hinj
  have hA:(2*(L:ℝ)*(M:ℝ))^2≤16*(L:ℝ)^2*P:=by
    have hh:=mul_le_mul_of_nonneg_left hM2 (show 0≤4*(L:ℝ)^2 by positivity)
    nlinarith
  have hB:16*(L:ℝ)^2*P≤P^2:=by nlinarith [mul_le_mul_of_nonneg_right hlarge hP.le]
  have hbig:2*(L:ℝ)*M≤Wt:=by
    have hM0:0≤(M:ℝ):=Nat.cast_nonneg _
    have hC: (2*(L:ℝ)*(M:ℝ))^2≤P^2:=hA.trans hB
    have hD:2*(L:ℝ)*(M:ℝ)≤P:=by nlinarith
    exact hD.trans hPW
  have hQ:=weighted_dense_lower endp w M L β hβ hprop hM hbig
  obtain ⟨e,i,hq⟩:=exists_large_score D endp (fun e=>(w e:ℝ)) (fun _=>Nat.cast_nonneg _) hW
  change β*Wt^2/4≤Q (G:=G) endp (fun e=>(w e:ℝ)) at hQ
  change Q (G:=G) endp (fun e=>(w e:ℝ))≤4*Wt*T D endp (fun e=>(w e:ℝ)) e i at hq
  have hT:β*Wt/16≤T D endp (fun e=>(w e:ℝ)) e i:=by
    have hh:=hQ.trans hq
    by_contra hn
    have hlt:=lt_of_not_ge hn
    have hmult:=mul_lt_mul_of_pos_left hlt (show 0<4*Wt by positivity)
    nlinarith
  have hT2:β*P/16≤T D endp (fun e=>(w e:ℝ)) e i:=by
    have hh:=mul_le_mul_of_nonneg_left hPW hβ
    linarith
  have hdrop:=score_half_drop D U lab endp e i hU hlabel hinj
  change T D endp (fun e=>(w e:ℝ)) e i/2≤P-afterPotential D U lab (endp e i) at hdrop
  refine ⟨e,i,?_⟩
  change afterPotential D U lab (endp e i)≤(1-β/32)*P
  nlinarith

end OP44

#print axioms OP44.W_eq_class_counts
#print axioms OP44.pot_nonneg
#print axioms OP44.pair_weight_ge_pot
#print axioms OP44.W_ge_potential
#print axioms OP44.weight_ge_two
#print axioms OP44.weight_sq_le_four_potential
#print axioms OP44.large_step
