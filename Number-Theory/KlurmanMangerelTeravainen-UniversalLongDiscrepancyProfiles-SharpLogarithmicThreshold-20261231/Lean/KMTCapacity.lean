import Mathlib.Tactic
import Mathlib.Data.Fintype.BigOperators
namespace KMTCapacity
open scoped BigOperators
noncomputable section
def sign (b:Bool) : ℤ := if b then 1 else -1
theorem sign_abs (b:Bool) : |sign b|=1 := by cases b <;> decide
theorem sign_mod (b:Bool) : sign b%2=1 := by cases b <;> decide
def signSum {m:ℕ} (s:Fin m→Bool) : ℤ := ∑ i,sign (s i)
theorem signSum_formula {m:ℕ} (s:Fin m→Bool) :
    signSum s=2*((Finset.univ.filter (fun i=>s i=true)).card:ℤ)-m := by
  classical
  have h : ∀ i,sign (s i)=2*(if s i=true then (1:ℤ) else 0)-1 := by intro i;cases s i <;> decide
  unfold signSum
  simp_rw [h,Finset.sum_sub_distrib,←Finset.mul_sum]
  have hh := congrArg (fun n:ℕ=>(n:ℤ)) (Finset.card_filter (fun i:Fin m=>s i=true) Finset.univ)
  push_cast at hh
  rw [←hh]
  simp
theorem signSum_parity {m:ℕ} (s:Fin m→Bool) : signSum s%2=(m:ℤ)%2 := by
  rw [signSum_formula]
  omega
theorem prefix_signSum (m k:ℕ) (hk:k≤m) :
    signSum (fun i:Fin m=>decide (i.val<k))=2*(k:ℤ)-m := by
  unfold signSum
  have h : ∀ i:Fin m,sign (decide (i.val<k))=(if i.val<k then (1:ℤ) else -1) := by
    intro i;by_cases hi:i.val<k <;> simp [sign,hi]
  simp_rw [h]
  rw [Fin.sum_univ_eq_sum_range (fun i:ℕ=>if i<k then (1:ℤ) else -1) m]
  calc
    (∑ i∈Finset.range m,if i<k then (1:ℤ) else -1)=
      ∑ i∈Finset.range (k+(m-k)),if i<k then (1:ℤ) else -1 := by rw [Nat.add_sub_of_le hk]
    _ = _ := by
      rw [Finset.sum_range_add]
      have h1 : (∑ i∈Finset.range k,if i<k then (1:ℤ) else -1)=k := by
        calc
          _ = ∑ _i∈Finset.range k,(1:ℤ) := by
            apply Finset.sum_congr rfl
            intro i hi
            rw [if_pos (Finset.mem_range.1 hi)]
          _ = _ := by simp
      have h2 : (∑ i∈Finset.range (m-k),if k+i<k then (1:ℤ) else -1)=-(m-k:ℕ) := by
        calc
          _ = ∑ _i∈Finset.range (m-k),(-1:ℤ) := by
            apply Finset.sum_congr rfl
            intro i _
            rw [if_neg (by omega)]
          _ = _ := by simp
      rw [h1,h2,Nat.cast_sub hk]
      ring
theorem arbitrary_sign_sum (m:ℕ) (U:ℤ)
    (hb:|U|≤m) (hp:U%2=(m:ℤ)%2) :
    ∃ s:Fin m→Bool,signSum s=U := by
  have hb' := abs_le.1 hb
  let k := ((U + m)/2).toNat
  have hk' : (k:ℤ)=(U+m)/2 := Int.toNat_of_nonneg (by omega)
  have hk : k≤m := by omega
  refine ⟨fun i=>decide (i.val<k),?_⟩
  rw [prefix_signSum m k hk,hk']
  omega
variable (π:ℕ→ℕ)
abbrev Signs := ∀ d:ℕ,Fin (π d)→Bool
def contribution (s:Signs π) (n d:ℕ) : ℤ :=
    if 0<d ∧ d∣n then (d:ℤ)*∑ i:Fin (π d),(sign (s d i))^(n/d) else 0
def lowerMoment (s:Signs π) (n:ℕ) : ℤ := ∑ d∈Finset.range n,contribution π s n d
def cap (n:ℕ) : ℤ := ∑ d∈Finset.range n,if 0<d ∧ d∣n then (d:ℤ)*π d else 0
def moment (s:Signs π) (n:ℕ) : ℤ := (n:ℤ)*signSum (s n)+lowerMoment π s n
theorem contribution_bound (s:Signs π) (n d:ℕ) :
    |contribution π s n d| ≤ (if 0<d ∧ d∣n then (d:ℤ)*π d else 0) := by
  unfold contribution
  split_ifs with h
  · rw [abs_mul,abs_of_nonneg (by positivity : 0≤(d:ℤ))]
    apply mul_le_mul_of_nonneg_left _ (by positivity)
    calc |∑ i:Fin (π d),(sign (s d i))^(n/d)|≤∑ i:Fin (π d),|(sign (s d i))^(n/d)| := Finset.abs_sum_le_sum_abs _ _
      _ = _ := by simp [abs_pow,sign_abs]
  · simp
theorem lower_bound (s:Signs π) (n:ℕ) : |lowerMoment π s n|≤cap π n :=
  (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum (fun d _=>contribution_bound π s n d))
theorem lower_congr (s t:Signs π) (n:ℕ) (h:∀ d<n,s d=t d) :
    lowerMoment π s n=lowerMoment π t n := by
  apply Finset.sum_congr rfl
  intro d hd
  unfold contribution
  rw [h d (Finset.mem_range.1 hd)]
theorem moment_congr (s t:Signs π) (n:ℕ) (h:∀ d≤n,s d=t d) :
    moment π s n=moment π t n := by rw [moment,moment,h n le_rfl,lower_congr π s t n (fun d hd=>h d hd.le)]
def recurrence (α β:ℕ→ℤ) : Prop :=
  β 0=1 ∧ ∀ n:ℕ,0<n→(n:ℤ)*β n=α n+∑ i∈Finset.range (n-1),α (i+1)*β (n-i-1)
theorem prefix_coeff (α β α' β':ℕ→ℤ)
    (h:recurrence α β) (h':recurrence α' β') (N:ℕ)
    (ha:∀ j,0<j→j<N→α j=α' j) :
    ∀ j<N, β j=β' j := by
  intro j hj
  induction j using Nat.strong_induction_on with
  | h j ih =>
    by_cases hz:j=0
    · subst j; rw [h.1,h'.1]
    · have hp:0<j := by omega
      have he : (∑ i∈Finset.range (j-1),α (i+1)*β (j-i-1))=
          ∑ i∈Finset.range (j-1),α' (i+1)*β' (j-i-1) := by
        apply Finset.sum_congr rfl
        intro i hi
        have hi' := Finset.mem_range.1 hi
        rw [ha (i+1) (by omega) (by omega),ih (j-i-1) (by omega) (by omega)]
      have hh := h.2 j hp
      rw [ha j hp hj,he,←h'.2 j hp] at hh
      exact mul_left_cancel₀ (by exact_mod_cast hz) hh
theorem alpha_delta (α β α' β':ℕ→ℤ)
    (h:recurrence α β) (h':recurrence α' β') (n:ℕ) (hn:0<n)
    (ha:∀ j,0<j→j<n→α j=α' j) :
    α n-α' n=(n:ℤ)*(β n-β' n) := by
  have hB := prefix_coeff α β α' β' h h' n ha
  have he : (∑ i∈Finset.range (n-1),α (i+1)*β (n-i-1))=
      ∑ i∈Finset.range (n-1),α' (i+1)*β' (n-i-1) := by
    apply Finset.sum_congr rfl
    intro i hi
    have hi' := Finset.mem_range.1 hi
    rw [ha (i+1) (by omega) (by omega),hB (n-i-1) (by omega)]
  have h1:=h.2 n hn
  have h2:=h'.2 n hn
  rw [he] at h1
  linear_combination h2-h1
theorem update_moment (s:Signs π) (n:ℕ) (a:Fin (π n)→Bool) :
    moment π (Function.update s n a) n=(n:ℤ)*signSum a+lowerMoment π s n := by
  rw [moment,Function.update_self,lower_congr π (Function.update s n a) s n]
  intro d hd
  exact Function.update_of_ne hd.ne a s
theorem update_lower_moment (s:Signs π) (n d:ℕ) (a:Fin (π n)→Bool) (hd:d<n) :
    moment π (Function.update s n a) d=moment π s d :=
  moment_congr π _ _ _ (fun j hj=>Function.update_of_ne (by omega) a s)
theorem capacity_step (α β:ℕ→ℤ) (h:recurrence α β)
    (γ:Signs π→ℕ→ℤ) (hγ:∀ s,recurrence (moment π s) (γ s))
    (hpar:∀ s n,β n%2=γ s n%2)
    (n:ℕ) (hn:0<n) (s:Signs π)
    (hold:∀ j,0<j→j<n→moment π s j=α j)
    (hcap:|α n|+cap π n≤(n:ℤ)*π n) :
    ∃ a:Fin (π n)→Bool,moment π (Function.update s n a) n=α n := by
  let U := signSum (s n)+β n-γ s n
  have hdelta:=alpha_delta α β (moment π s) (γ s) h (hγ s) n hn (fun j hj hjn=>(hold j hj hjn).symm)
  have hU : α n-lowerMoment π s n=(n:ℤ)*U := by
    dsimp [U]
    unfold moment at hdelta
    linarith [hdelta]
  have hparU : U%2=(π n:ℤ)%2 := by
    have h1:=signSum_parity (s n)
    have h2:=hpar s n
    dsimp [U]
    omega
  have hb : |U|≤(π n:ℤ) := by
    have hh := abs_sub_le (α n) 0 (lowerMoment π s n)
    have hlow := lower_bound π s n
    have h1 : |α n-lowerMoment π s n|≤(n:ℤ)*π n := by
      simp only [sub_zero,zero_sub,abs_neg] at hh
      linarith
    rw [hU,abs_mul,abs_of_nonneg (by positivity : 0≤(n:ℤ))] at h1
    exact le_of_mul_le_mul_left h1 (by exact_mod_cast hn)
  obtain ⟨a,ha⟩ := arbitrary_sign_sum (π n) U hb hparU
  refine ⟨a,?_⟩
  rw [update_moment,ha]
  linarith
section Infinite
variable (α β:ℕ→ℤ) (h:recurrence α β)
variable (γ:Signs π→ℕ→ℤ) (hγ:∀ s,recurrence (moment π s) (γ s))
variable (hpar:∀ s n,β n%2=γ s n%2)
variable (hcap:∀ n,0<n→|α n|+cap π n≤(n:ℤ)*π n)
structure Stage (k:ℕ) where
  s : Signs π
  ok : ∀ j,0<j→j≤k→moment π s j=α j
def step (k:ℕ) (st:Stage π α k) : Stage π α (k+1) := by
  have hh := capacity_step π α β h γ hγ hpar (k+1) (by omega) st.s
    (fun j hj hjk=>st.ok j hj (by omega)) (hcap _ (by omega))
  let a := Classical.choose hh
  refine ⟨Function.update st.s (k+1) a,?_⟩
  intro j hj hj'
  by_cases he:j=k+1
  · subst j
    exact Classical.choose_spec hh
  · rw [update_lower_moment π st.s (k+1) j a (by omega)]
    exact st.ok j hj (by omega)
theorem step_preserve (k:ℕ) (st:Stage π α k) (d:ℕ) (hd:d≤k) :
    (step π α β h γ hγ hpar hcap k st).s d=st.s d := by
  unfold step
  exact Function.update_of_ne (by omega) _ _
def history : ∀ k:ℕ,Stage π α k
  | 0=>⟨fun _ _=>true,by intro j hj hj';omega⟩
  | k+1=>step π α β h γ hγ hpar hcap k (history k)
theorem history_stable (d k:ℕ) (hdk:d≤k) :
    (history π α β h γ hγ hpar hcap k).s d=(history π α β h γ hγ hpar hcap d).s d := by
  induction k with
  | zero =>
    have he:d=0 := by omega
    subst d
    rfl
  | succ k ih =>
    by_cases he:d=k+1
    · subst d; rfl
    · rw [history,step_preserve π α β h γ hγ hpar hcap k _ d (by omega)]
      exact ih (by omega)
include h hγ hpar hcap in
theorem all_degrees_realized : ∃ s:Signs π,∀ n,0<n→moment π s n=α n := by
  let s : Signs π := fun d=>(history π α β h γ hγ hpar hcap d).s d
  refine ⟨s,?_⟩
  intro n hn
  rw [moment_congr π s (history π α β h γ hγ hpar hcap n).s n]
  · exact (history π α β h γ hγ hpar hcap n).ok n hn le_rfl
  · intro d hd
    exact (history_stable π α β h γ hγ hpar hcap d n hd).symm
include h hγ hpar hcap in
theorem all_coefficients_realized : ∃ s:Signs π,
    (∀ n,0<n→moment π s n=α n) ∧ ∀ n,γ s n=β n := by
  obtain ⟨s,hs⟩ := all_degrees_realized π α β h γ hγ hpar hcap
  exact ⟨s,hs,fun n=>prefix_coeff (moment π s) (γ s) α β (hγ s) h (n+1) (fun j hj _=>hs j hj) n (by omega)⟩
end Infinite
theorem sign_power_even (b:Bool) (e:ℕ) (he:Even e) : (sign b)^e=1 := by
  cases b
  · simp only [sign,Bool.false_eq_true,if_false,he.neg_pow,one_pow]
  · simp [sign]
theorem sign_power_odd (b:Bool) (e:ℕ) (he:Odd e) : (sign b)^e=sign b := by
  cases b
  · simp [sign,he.neg_one_pow]
  · simp [sign]
theorem moments_from_sums (s t:Signs π) (hs:∀ d,signSum (s d)=signSum (t d)) :
    ∀ n,moment π s n=moment π t n := by
  intro n
  unfold moment lowerMoment
  rw [hs n]
  congr 1
  apply Finset.sum_congr rfl
  intro d _
  unfold contribution
  split_ifs
  · rcases Nat.even_or_odd (n/d) with he|ho
    · simp_rw [sign_power_even _ _ he]
    · simp_rw [sign_power_odd _ _ ho]
      exact congrArg (fun x:ℤ=>(d:ℤ)*x) (hs d)
  · rfl
def relabel (s:Signs π) (p:∀ d,Equiv.Perm (Fin (π d))) : Signs π := fun d i=>s d (p d i)
theorem relabel_sums (s:Signs π) (p:∀ d,Equiv.Perm (Fin (π d))) (d:ℕ) :
    signSum (relabel π s p d)=signSum (s d) :=
  Fintype.sum_equiv (p d) _ _ (fun _=>rfl)
theorem relabel_moments (s:Signs π) (p:∀ d,Equiv.Perm (Fin (π d))) (n:ℕ) :
    moment π (relabel π s p) n=moment π s n :=
  moments_from_sums π _ _ (relabel_sums π s p) n
def streamRelabel (d:ℕ→ℕ) (a b:∀ k,Fin (π (d k))) (bits:ℕ→Bool) :
    ∀ n,Equiv.Perm (Fin (π n)) := by
  classical
  exact fun n=>if h:∃ k,d k=n then
    let k := Classical.choose h
    if bits k then Equiv.swap ((Classical.choose_spec h) ▸ a k) ((Classical.choose_spec h) ▸ b k) else Equiv.refl _
    else Equiv.refl _
theorem streamRelabel_at (d:ℕ→ℕ) (hd:Function.Injective d) (a b:∀ k,Fin (π (d k)))
    (bits:ℕ→Bool) (k:ℕ) :
    streamRelabel π d a b bits (d k)=if bits k then Equiv.swap (a k) (b k) else Equiv.refl _ := by
  unfold streamRelabel
  have h : ∃ j,d j=d k := ⟨k,rfl⟩
  rw [dif_pos h]
  have he : Classical.choose h=k := hd (Classical.choose_spec h)
  have ha : (Classical.choose_spec h ▸ a (Classical.choose h))=a k := by
    have aux : ∀ j (hj:d j=d k),j=k→(hj ▸ a j)=a k := by intro j hj h';subst j;rfl
    exact aux _ _ he
  have hb : (Classical.choose_spec h ▸ b (Classical.choose h))=b k := by
    have aux : ∀ j (hj:d j=d k),j=k→(hj ▸ b j)=b k := by intro j hj h';subst j;rfl
    exact aux _ _ he
  simp only [he,ha,hb]
theorem many_labelings (s:Signs π) (d:ℕ→ℕ) (hd:Function.Injective d) (a b:∀ k,Fin (π (d k)))
    (hmix:∀ k,s (d k) (a k)≠s (d k) (b k)) :
    ∃ F:(ℕ→Bool)→Signs π,Function.Injective F ∧ ∀ bits n,moment π (F bits) n=moment π s n := by
  let F := fun bits=>relabel π s (streamRelabel π d a b bits)
  refine ⟨F,?_,fun bits n=>relabel_moments π _ _ _⟩
  intro x y he
  funext k
  have h := congrFun (congrFun he (d k)) (a k)
  change s (d k) (streamRelabel π d a b x (d k) (a k))=s (d k) (streamRelabel π d a b y (d k) (a k)) at h
  rw [streamRelabel_at π d hd,streamRelabel_at π d hd] at h
  cases hx:x k <;> cases hy:y k <;> simp [hx,hy] at h ⊢
  · exact False.elim (hmix k h)
  · exact False.elim (hmix k h.symm)
theorem mixed_signs {m:ℕ} (s:Fin m→Bool) (hm:|signSum s|<m) :
    ∃ a b:Fin m,s a≠s b := by
  have hab := abs_lt.1 hm
  have hp : ∃ a:Fin m,s a=true := by
    by_contra hn
    have he : ∀ a:Fin m,s a=false := by
      intro a
      cases h:s a
      · rfl
      · exact False.elim (hn ⟨a,h⟩)
    have hh : signSum s=-(m:ℤ) := by simp [signSum,he,sign]
    linarith
  have hn : ∃ b:Fin m,s b=false := by
    by_contra hn
    have he : ∀ a:Fin m,s a=true := by
      intro a
      cases h:s a
      · exact False.elim (hn ⟨a,h⟩)
      · rfl
    have hh : signSum s=(m:ℤ) := by simp [signSum,he,sign]
    linarith
  obtain ⟨a,ha⟩:=hp
  obtain ⟨b,hb⟩:=hn
  exact ⟨a,b,by rw [ha,hb];decide⟩
theorem strict_capacity_mixed (s:Signs π) (n:ℕ) (hn:0<n)
    (hcap:|moment π s n|+cap π n<(n:ℤ)*π n) :
    ∃ a b:Fin (π n),s n a≠s n b := by
  apply mixed_signs
  have hq : (n:ℤ)*signSum (s n)=moment π s n-lowerMoment π s n := by rw [moment];ring
  have hb : |(n:ℤ)*signSum (s n)| < (n:ℤ)*π n := by
    rw [hq]
    have hh := abs_sub_le (moment π s n) 0 (lowerMoment π s n)
    simp only [sub_zero,zero_sub,abs_neg] at hh
    linarith [lower_bound π s n]
  rw [abs_mul,abs_of_nonneg (by positivity : 0≤(n:ℤ))] at hb
  exact lt_of_mul_lt_mul_left hb (by positivity)
theorem continuum_streams_of_strict_capacity (s:Signs π) (N:ℕ)
    (hcap:∀ n≥N, |moment π s n|+cap π n<(n:ℤ)*π n) :
    ∃ F:(ℕ→Bool)→Signs π,Function.Injective F ∧ ∀ bits n,moment π (F bits) n=moment π s n := by
  classical
  let d : ℕ→ℕ := fun k=>N+1+k
  have hd : Function.Injective d := by intro a b h;dsimp [d] at h;omega
  have hx : ∀ k,∃ a b:Fin (π (d k)),s (d k) a≠s (d k) b :=
    fun k=>strict_capacity_mixed π s (d k) (by dsimp [d];omega) (hcap _ (by dsimp [d];omega))
  choose a b hmix using hx
  exact many_labelings π s d hd a b hmix
theorem coefficients_and_continuum
    (α β:ℕ→ℤ) (h:recurrence α β)
    (γ:Signs π→ℕ→ℤ) (hγ:∀ s,recurrence (moment π s) (γ s))
    (hpar:∀ s n,β n%2=γ s n%2)
    (hcap:∀ n,0<n→|α n|+cap π n≤(n:ℤ)*π n)
    (N:ℕ) (hN:0<N) (hstrict:∀ n≥N, |α n|+cap π n<(n:ℤ)*π n) :
    ∃ F:(ℕ→Bool)→Signs π,Function.Injective F ∧
      ∀ bits, (∀ n,0<n→moment π (F bits) n=α n) ∧ ∀ n,γ (F bits) n=β n := by
  obtain ⟨s,hs,hB⟩ := all_coefficients_realized π α β h γ hγ hpar hcap
  have hh : ∀ n≥N, |moment π s n|+cap π n<(n:ℤ)*π n := by
    intro n hn
    rw [hs n (hN.trans_le hn)]
    exact hstrict n hn
  obtain ⟨F,hF,hM⟩ := continuum_streams_of_strict_capacity π s N hh
  refine ⟨F,hF,fun bits=>⟨fun n hn=> (hM bits n).trans (hs n hn),?_⟩⟩
  intro n
  exact prefix_coeff (moment π (F bits)) (γ (F bits)) α β (hγ _) h (n+1)
    (fun j hj _=>(hM bits j).trans (hs j hj)) n (by omega)
end
end KMTCapacity

#print axioms KMTCapacity.sign_abs
#print axioms KMTCapacity.sign_mod
#print axioms KMTCapacity.signSum_formula
#print axioms KMTCapacity.signSum_parity
#print axioms KMTCapacity.prefix_signSum
#print axioms KMTCapacity.arbitrary_sign_sum
#print axioms KMTCapacity.contribution_bound
#print axioms KMTCapacity.lower_bound
#print axioms KMTCapacity.lower_congr
#print axioms KMTCapacity.moment_congr
#print axioms KMTCapacity.prefix_coeff
#print axioms KMTCapacity.alpha_delta
#print axioms KMTCapacity.update_moment
#print axioms KMTCapacity.update_lower_moment
#print axioms KMTCapacity.capacity_step
#print axioms KMTCapacity.step_preserve
#print axioms KMTCapacity.history_stable
#print axioms KMTCapacity.all_degrees_realized
#print axioms KMTCapacity.all_coefficients_realized
#print axioms KMTCapacity.sign_power_even
#print axioms KMTCapacity.sign_power_odd
#print axioms KMTCapacity.moments_from_sums
#print axioms KMTCapacity.relabel_sums
#print axioms KMTCapacity.relabel_moments
#print axioms KMTCapacity.streamRelabel_at
#print axioms KMTCapacity.many_labelings
#print axioms KMTCapacity.mixed_signs
#print axioms KMTCapacity.strict_capacity_mixed
#print axioms KMTCapacity.continuum_streams_of_strict_capacity
#print axioms KMTCapacity.coefficients_and_continuum
