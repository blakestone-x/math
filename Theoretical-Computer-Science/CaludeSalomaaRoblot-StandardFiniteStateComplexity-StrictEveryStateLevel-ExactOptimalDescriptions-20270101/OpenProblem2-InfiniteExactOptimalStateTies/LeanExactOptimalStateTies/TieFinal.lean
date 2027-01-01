import TieWitness
import TieBudget
import TieDominant
import TieRefined
import TieOptimal
namespace CSR.Tie
open scoped BigOperators

theorem nat_L_ge (t : ℕ) : 12791≤an t := by
  have h:=L_ge t
  have ha : (an t:ℤ)=L t := Int.toNat_of_nonneg (by omega)
  omega

theorem other_unused_remainder_zero {s : ℕ} (T : Table s) (p w : List Bool)
    (hopt : Optimal w T p) (e0 e1 : Edge s) (hne : e0≠e1)
    (hr : ( (trace T 0 p).map (otherStep e0 e1)).sum=0) :
    dictionary T-((label T e0).length+(label T e1).length)=0 := by
  classical
  have hall:∀ e∈trace T 0 p,e=e0∨e=e1 := (otherStep_zero_iff e0 e1 _).mp hr
  have hsum : ∑ e∈({e0,e1}:Finset (Edge s)),(label T e).length =
      ∑ e : Edge s,(label T e).length := by
    apply Finset.sum_subset (by simp)
    intro e _ he
    by_contra! H
    have hp : 0<(label T e).length := by omega
    have hu:=optimal_nonempty_used T p w hopt e hp
    rcases hall e hu with h|h <;> simp [h] at he
  rw [←dictionary_edges] at hsum
  simp [Finset.sum_insert,hne] at hsum
  omega

set_option maxHeartbeats 0 in
theorem every_tie_optimum (t : ℕ) {s : ℕ} (T : Table s) (p : List Bool)
    (hopt : Optimal (tieWord t) T p) :
    cost T p=8*an t+15 ∧ (s=0∨s=1) := by
  classical
  let a:=an t
  have ha : 12791≤a:=nat_L_ge t
  have haL : (a:ℤ)=L t := Int.toNat_of_nonneg (by have H:=L_ge t; omega)
  have hwit:=actual_two_descriptions t
  have hcap:=hopt.2 0 (oneTable (an t) (bn t))
    (List.replicate (2*an t) false++List.replicate (cn t) true) hwit.1
  rw [hwit.2.2.1] at hcap
  change cost T p≤8*a+15 at hcap
  have hcap' : 2*dictionary T+p.length≤8*a+15 := by unfold cost at hcap; omega
  have hA : dictionary T≤23*a := by omega
  have hp : p.length≤23*a := by omega
  let l:=trace T 0 p
  have hlen : l.length=p.length:=trace_length T 0 p
  have ht : l.flatMap (label T)=tieWord t := (emit_trace T 0 p).symm.trans hopt.1
  have hs : monotoneWord (l.flatMap (label T)) := by rw [ht]; exact two_run_monotone _ _
  have hzero : (l.flatMap (label T)).count false=2*a*a := by
    rw [ht,tieWord]; simp [List.count_append,List.count_replicate,a]
  have hone : (l.flatMap (label T)).count true=2*a*a+1 := by
    rw [ht,tieWord]; simp [List.count_append,List.count_replicate,a]
  obtain ⟨e0,hp0,hm0,hda0⟩:=dominant_exists T l a false ha hA (hlen.trans_le hp) hs (by omega)
  obtain ⟨e1,hp1,hm1,hda1⟩:=dominant_exists T l a true ha hA (hlen.trans_le hp) hs (by omega)
  have hne:=distinct_pure T e0 e1 hp0 hp1
  let a0:=(label T e0).length
  let a1:=(label T e1).length
  let E:=dictionary T-(a0+a1)
  have hAeq : dictionary T=a0+a1+E := by
    have H:=sum_pair_edges T e0 e1 hne
    change a0+a1≤dictionary T at H
    unfold E; omega
  let n0:=(l.map (fun e=>pureStep false (label T e))).sum
  let n1:=(l.map (fun e=>pureStep true (label T e))).sum
  let f0:=(l.map (fun e=>mixedBits false (label T e))).sum
  let f1:=(l.map (fun e=>mixedBits true (label T e))).sum
  let d0:=(l.map (stepOf e0)).sum
  let d1:=(l.map (stepOf e1)).sum
  let r:=(l.map (otherStep e0 e1)).sum
  let eps0:=(l.map (fun e=>otherBits (label T) e0 e1 e false)).sum
  let eps1:=(l.map (fun e=>otherBits (label T) e0 e1 e true)).sum
  have hthird : ∀e,e≠e0→e≠e1→(label T e).length≤E :=
    fun e h0 h1=>third_edge_le_remainder T e0 e1 e hne h0 h1
  have hmixed : ∀ e∈l,mixed (label T e)→(label T e).length≤E := by
    intro e he heM
    apply hthird e
    · intro H; subst e; exact hp0.2 heM.2
    · intro H; subst e; exact hp1.2 heM.1
  have hf : f0+f1≤E := mixed_bits_sum_bound _ _ _ hs hmixed
  have hn : n0+n1≤p.length := (pure_steps_sum (label T) l).trans_eq hlen
  have hc0:=count_partition_sum (label T) l false
  have hc1:=count_partition_sum (label T) l true
  have hpl0:=pure_length_bound (label T) l false a0 (fun f _ hf=>hm0 f hf)
  have hpl1:=pure_length_bound (label T) l true a1 (fun f _ hf=>hm1 f hf)
  have h0 : 2*a*a≤a0*n0+f0 := by
    rw [hzero] at hc0
    change 2*a*a=(l.map (fun e=>pureLen false (label T e))).sum+f0 at hc0
    change (l.map (fun e=>pureLen false (label T e))).sum≤a0*n0 at hpl0
    omega
  have h1 : 2*a*a≤a1*n1+f1 := by
    rw [hone] at hc1
    change 2*a*a+1=(l.map (fun e=>pureLen true (label T e))).sum+f1 at hc1
    change (l.map (fun e=>pureLen true (label T e))).sum≤a1*n1 at hpl1
    omega
  have hd : d0+d1+r=p.length := (step_partition e0 e1 hne l).trans hlen
  have hrc:=refined_counts (label T) e0 e1 hp0 hp1 hne l
  rw [hzero,hone] at hrc
  have hd0 : 2*a*a=a0*d0+eps0 := hrc.1
  have hd1 : 2*a*a+1=a1*d1+eps1 := hrc.2
  have hEps : eps0+eps1≤E*r := other_bits_bound _ _ _ _ _ (fun e _ h0 h1=>hthird e h0 h1)
  rw [hAeq] at hcap'
  have hround:=two_run_rounding (a:ℤ) (a0:ℤ) (a1:ℤ) (E:ℤ) (p.length:ℤ)
    (n0:ℤ) (n1:ℤ) (f0:ℤ) (f1:ℤ) (d0:ℤ) (d1:ℤ) (r:ℤ) (eps0:ℤ) (eps1:ℤ)
    (by exact_mod_cast ha) (by exact_mod_cast hda0) (by exact_mod_cast hda1)
    (by positivity) (by positivity) (by positivity) (by positivity)
    (by exact_mod_cast hf) (by exact_mod_cast hn) (by exact_mod_cast h0) (by exact_mod_cast h1)
    (by exact_mod_cast hd) (by positivity) (by positivity) (by exact_mod_cast hEps)
    (by exact_mod_cast hd0.le) (by exact_mod_cast (show 2*a*a≤a1*d1+eps1 by omega))
    (by exact_mod_cast hcap')
  have hroundN : 8*a+2*E+r≤2*(a0+a1+E)+p.length := by exact_mod_cast hround.2.2
  by_cases he : E=0
  · have heps : eps0=0∧eps1=0 := by rw [he,zero_mul] at hEps; omega
    have hprod0 : a0*d0=2*a*a := by omega
    have hprod1 : a1*d1=2*a*a+1 := by omega
    have h0low := integer_budget_lower a0 d0 a (by omega)
    have hb : 0<a1 := by omega
    have hc : 0<d1 := by
      by_contra! H
      have H' : d1=0:=by omega
      rw [H',mul_zero] at hprod1
      omega
    have hprodI : (a1:ℤ)*(d1:ℤ)=M t+1 := by
      have H : (a1:ℤ)*(d1:ℤ)=2*(a:ℤ)*(a:ℤ)+1 := by exact_mod_cast hprod1
      rw [haL] at H
      unfold M; nlinarith
    have h1lowI:=exact_odd_factor_lower t a1 d1 (by exact_mod_cast hb) (by exact_mod_cast hc) hprodI
    rw [←haL] at h1lowI
    have h1low : 4*a+11≤2*a1+d1 := by exact_mod_cast h1lowI
    unfold cost at hcap ⊢
    rw [hAeq,he] at hcap ⊢
    omega
  · have hr : 0<r := by
      by_contra! H
      have H' : r=0 := by omega
      exact he (other_unused_remainder_zero T p _ hopt e0 e1 hne H')
    have hused0:=optimal_nonempty_used T p _ hopt e0 (nonempty_pure hp0)
    have hused1:=optimal_nonempty_used T p _ hopt e1 (nonempty_pure hp1)
    have hex : ∃ e2∈l,e2≠e0 ∧ e2≠e1 := by
      by_contra! H
      have H' : ∀e∈l,e=e0∨e=e1 := by
        intro e he'
        by_cases h0 : e=e0
        · exact Or.inl h0
        · exact Or.inr (H e he' h0)
      have Hr := (otherStep_zero_iff e0 e1 l).2 H'
      change r=0 at Hr
      omega
    obtain ⟨e2,hused2,h20,h21⟩:=hex
    obtain ⟨b,hb⟩:=first_nonloop_exists T p e0 e1 e2 hused0 hused1 hused2 hne h20 h21
    have hdest:=destination_ge_two T b hb
    have hs1 : 1≤s := by
      by_contra! H
      have H' : s=0:=by omega
      subst s
      apply hb
      apply Fin.ext
      rw [Fin.val_zero]
      have Hlt:=(T 0 b).1.isLt
      omega
    unfold cost at hcap ⊢
    rw [hAeq] at hcap ⊢
    omega

end CSR.Tie
#print axioms CSR.Tie.nat_L_ge
#print axioms CSR.Tie.other_unused_remainder_zero
#print axioms CSR.Tie.every_tie_optimum
