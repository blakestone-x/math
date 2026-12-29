import Large
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic.Positivity
namespace OP44
open Finset
open scoped BigOperators

noncomputable def ent (m:ℕ):ℝ:=(m:ℝ)*Real.log m

theorem ent_nonneg (m:ℕ):0≤ent m:=by
  unfold ent
  by_cases hm:m=0
  · simp [hm]
  · have h:1≤(m:ℝ):=by exact_mod_cast (show 1≤m by omega)
    exact mul_nonneg (Nat.cast_nonneg _) (Real.log_nonneg h)

theorem ent_mono {a b:ℕ} (h:a≤b):ent a≤ent b:=by
  by_cases ha:a=0
  · simp [ha,ent]; exact ent_nonneg b
  · have ha1:1≤(a:ℝ):=by exact_mod_cast (show 1≤a by omega)
    have hr:(a:ℝ)≤b:=by exact_mod_cast h
    have hp:0<(a:ℝ):=by linarith
    unfold ent
    exact mul_le_mul hr (Real.log_le_log hp hr) (Real.log_nonneg ha1) (Nat.cast_nonneg _)

theorem ent_le_pot (m:ℕ):ent m≤2*pot m:=by
  by_cases h:m=0
  · simp [h,ent,pot]
  · have hm:0<(m:ℝ):=by exact_mod_cast (show 0<m by omega)
    have hh:=Real.log_le_sub_one_of_pos hm
    unfold ent pot
    nlinarith [mul_le_mul_of_nonneg_left hh hm.le]

theorem ent_split_lower_left (a b q:ℕ) (ha:0<a) (hab:a≤b) (hq:q≤a):
    Real.log 2*(q:ℝ)≤ent (a+b)-ent a-ent b:=by
  have hb:0<b:=ha.trans_le hab
  have har:0<(a:ℝ):=by exact_mod_cast ha
  have hbr:0<(b:ℝ):=by exact_mod_cast hb
  have hsum:0<(a:ℝ)+(b:ℝ):=by positivity
  have habr:(a:ℝ)≤b:=by exact_mod_cast hab
  have hqr:(q:ℝ)≤a:=by exact_mod_cast hq
  have h2:2≤((a:ℝ)+b)/a:=(le_div_iff₀ har).2 (by linarith)
  have h1:1≤((a:ℝ)+b)/b:=(le_div_iff₀ hbr).2 (by linarith)
  have hl2:=Real.log_le_log (by norm_num:0<(2:ℝ)) h2
  have hl1:=Real.log_nonneg h1
  have he:ent (a+b)-ent a-ent b=(a:ℝ)*Real.log (((a:ℝ)+b)/a)+(b:ℝ)*Real.log (((a:ℝ)+b)/b):=by
    unfold ent
    push_cast
    rw [Real.log_div hsum.ne' har.ne',Real.log_div hsum.ne' hbr.ne']
    ring
  rw [he]
  have hlog:0≤Real.log 2:=Real.log_nonneg (by norm_num)
  calc
    _ ≤ Real.log 2*(a:ℝ):=mul_le_mul_of_nonneg_left hqr hlog
    _ ≤ _ := by
      have hL:=mul_le_mul_of_nonneg_left hl2 har.le
      have hR:=mul_nonneg hbr.le hl1
      nlinarith

theorem ent_split_lower (a b q:ℕ) (ha:q≤a) (hb:q≤b):
    Real.log 2*(q:ℝ)≤ent (a+b)-ent a-ent b:=by
  by_cases hq:q=0
  · subst q
    by_cases h0:a=0
    · simp [h0,ent]
    · by_cases h1:b=0
      · simp [h1,ent]
      · by_cases hab:a≤b
        · exact ent_split_lower_left a b 0 (by omega) hab (Nat.zero_le _)
        · have h:=ent_split_lower_left b a 0 (by omega) (by omega) (Nat.zero_le _)
          rw [add_comm b a] at h
          linarith
  · by_cases hab:a≤b
    · exact ent_split_lower_left a b q (by omega) hab ha
    · have h:=ent_split_lower_left b a q (by omega) (by omega) hb
      rw [add_comm b a] at h
      linarith

theorem scalar_entropy_drop (m a b q:ℕ) (removed:Bool)
    (hm:m=a+b+(if removed then 1 else 0)) (ha:q≤a) (hb:q≤b):
    Real.log 2*(q:ℝ)≤ent m-ent a-ent b:=by
  have hp:a+b≤m:=by rw [hm]; omega
  have hmono:=ent_mono hp
  have h:=ent_split_lower a b q ha hb
  linarith

variable {V E J:Type*} [DecidableEq V] [DecidableEq E] [Fintype E] [DecidableEq J] [Fintype J]
variable {G:SimpleGraph V} (D:Orientation G) [DecidableRel D.arc] [DecidableRel G.Adj]
variable (U:Finset V) (lab:V → J) (endp:E → Bool → V)

noncomputable def entropy:ℝ:=∑ j:J,ent (group U lab j).card
noncomputable def afterEntropy (s:V):ℝ:=∑ j:J,(ent (splitGroup D U lab s j false).card+ent (splitGroup D U lab s j true).card)

omit [DecidableEq V] in theorem entropy_le_twice_potential:entropy U lab≤2*potential U lab:=by
  unfold entropy potential
  rw [mul_sum]
  exact sum_le_sum (fun _ _=>ent_le_pot _)

omit [DecidableRel G.Adj] [Fintype J] in theorem class_entropy_drop (e0:E) (i0:Bool) (j:J)
    (hU:∀e i,endp e i∈U) (hlabel:∀e,lab (endp e false)=lab (endp e true))
    (hinj:Function.Injective (fun p:E×Bool=>endp p.1 p.2)):
    Real.log 2*(sepPairs D lab endp e0 i0 j).card≤ent (group U lab j).card-
      ent (splitGroup D U lab (endp e0 i0) j false).card-ent (splitGroup D U lab (endp e0 i0) j true).card:=by
  have hm:=group_split_card D U lab (endp e0 i0) j
  have h0:=sepPairs_bound D U lab endp e0 i0 j false hU hlabel hinj
  have h1:=sepPairs_bound D U lab endp e0 i0 j true hU hlabel hinj
  by_cases hs:endp e0 i0∈group U lab j
  · exact scalar_entropy_drop _ _ _ _ true (by simpa [hs] using hm) h0 h1
  · exact scalar_entropy_drop _ _ _ _ false (by simpa [hs] using hm) h0 h1

omit [DecidableEq V] [DecidableRel G.Adj] in theorem count_score_eq (e0:E) (i0:Bool):
    T D endp (fun _=>1) e0 i0=∑ j:J,((sepPairs D lab endp e0 i0 j).card:ℝ):=by
  have hcard(j:J):((sepPairs D lab endp e0 i0 j).card:ℝ)=
      ∑ f,if f≠e0∧lab (endp f false)=j∧separates D endp (endp e0 i0) f then (1:ℝ) else 0:=by
    unfold sepPairs
    rw [←sum_filter]
    simp
  simp_rw [hcard]
  rw [sum_comm]
  unfold T
  apply sum_congr rfl
  intro f _
  by_cases h:f=e0
  · simp [h]
  · by_cases hs:separates D endp (endp e0 i0) f
    · simp [h,Ne.symm h,hs,ind]
    · simp [h,Ne.symm h,hs,ind]

omit [DecidableRel G.Adj] in theorem entropy_score_drop (e0:E) (i0:Bool)
    (hU:∀e i,endp e i∈U) (hlabel:∀e,lab (endp e false)=lab (endp e true))
    (hinj:Function.Injective (fun p:E×Bool=>endp p.1 p.2)):
    Real.log 2*T D endp (fun _=>1) e0 i0≤entropy U lab-afterEntropy D U lab (endp e0 i0):=by
  rw [count_score_eq D lab endp,mul_sum]
  have hh:=sum_le_sum (s:=(univ:Finset J)) (fun j _=>class_entropy_drop D U lab endp e0 i0 j hU hlabel hinj)
  unfold entropy afterEntropy
  simp_rw [sum_sub_distrib] at hh
  rw [sum_add_distrib]
  linarith

theorem small_step (L:ℕ) (hL:0<L) (β:ℝ) (hβ:0≤β)
    (hprop:∀ A B:Finset E,L≤A.card → L≤B.card → β*(A.card:ℝ)*B.card≤Ccount (G:=G) endp A B)
    (hU:∀e i,endp e i∈U) (hlabel:∀e,lab (endp e false)=lab (endp e true))
    (hinj:Function.Injective (fun p:E×Bool=>endp p.1 p.2))
    (ht:L≤Fintype.card E):
    ∃ e:E,∃ i:Bool,afterEntropy D U lab (endp e i)≤entropy U lab-β*Real.log 2*(L:ℝ)/4:=by
  have htr:(L:ℝ)≤(Fintype.card E:ℝ):=by exact_mod_cast ht
  have hLr:0<(L:ℝ):=by exact_mod_cast hL
  let t:ℝ:=Fintype.card E
  have ht0:0<t:=hLr.trans_le htr
  have hW:W (fun _:E=>1)=t:=by simp [W,t]
  have hc:Q (G:=G) endp (fun _=>1)=Ccount (G:=G) endp univ univ:=by simp [Q,Ccount]
  have hq:β*t^2≤Q (G:=G) endp (fun _=>1):=by
    rw [hc]
    have hh:=hprop (univ:Finset E) univ (by simpa using ht) (by simpa using ht)
    simp [t] at hh ⊢
    nlinarith
  obtain ⟨e,i,hc⟩:=exists_large_score D endp (fun _=>1) (fun _=>by norm_num) (by rw [hW]; exact ht0)
  rw [hW] at hc
  have hh:β*t/4≤T D endp (fun _=>1) e i:=by
    by_contra hn
    have hlt:=lt_of_not_ge hn
    have hmult:=mul_lt_mul_of_pos_left hlt (show 0<4*t by positivity)
    nlinarith [hq.trans hc]
  have hLβ:β*(L:ℝ)/4≤T D endp (fun _=>1) e i:=by
    have hh2:=mul_le_mul_of_nonneg_left htr hβ
    change β*(L:ℝ)≤β*t at hh2
    linarith
  have hlog:0≤Real.log 2:=Real.log_nonneg (by norm_num)
  have he:=mul_le_mul_of_nonneg_left hLβ hlog
  have hdrop:=entropy_score_drop D U lab endp e i hU hlabel hinj
  exact ⟨e,i,by linarith⟩

end OP44

#print axioms OP44.ent_nonneg
#print axioms OP44.ent_mono
#print axioms OP44.ent_le_pot
#print axioms OP44.ent_split_lower_left
#print axioms OP44.ent_split_lower
#print axioms OP44.scalar_entropy_drop
#print axioms OP44.entropy_le_twice_potential
#print axioms OP44.class_entropy_drop
#print axioms OP44.count_score_eq
#print axioms OP44.entropy_score_drop
#print axioms OP44.small_step
