import BC.SourceTheorem
namespace BC
noncomputable section
open Classical
open scoped BigOperators

theorem pop_aligned (k a j : ℕ) (hj : j<2^k) :
    pop (a*2^k+j)=pop a+pop j := by
  induction k generalizing j with
  | zero =>
    have he : j=0 := by simpa using hj
    subst j; simp [pop_zero]
  | succ k ih =>
    have hpow : 2^(k+1)=2*2^k := by rw [pow_succ]; ring
    by_cases h : j%2=0
    · obtain ⟨r,rfl⟩ : ∃ r, j=2*r := ⟨j/2,by omega⟩
      have hr : r<2^k := by rw [hpow] at hj; omega
      rw [hpow,show a*(2*2^k)+2*r=2*(a*2^k+r) by ring,pop_even,pop_even,ih r hr]
    · obtain ⟨r,rfl⟩ : ∃ r, j=2*r+1 := ⟨j/2,by omega⟩
      have hr : r<2^k := by rw [hpow] at hj; omega
      rw [hpow,show a*(2*2^k)+(2*r+1)=2*(a*2^k+r)+1 by ring,pop_odd,pop_odd,ih r hr]
      omega

theorem E_aligned (k a x : ℕ) (hx : x≤2^k) :
    E (a*2^k+x)=E (a*2^k)+x*pop a+E x := by
  induction x with
  | zero => simp [E_zero]
  | succ x ih =>
    rw [Nat.add_succ,E_succ,ih (by omega),pop_aligned k a x (by omega),E_succ,Nat.succ_mul]
    omega

def xiZ (n r : ℕ) : ℤ := (n:ℤ)*r-2*(E r)

theorem xiZ_eq (n r : ℕ) (hr : r≤2^n) : xiZ n r=(xi n r : ℤ) := by
  have h:=xi_nonneg_exact n r hr
  unfold xiZ xi
  rw [Nat.cast_sub h]
  push_cast
  ring

/-- Parent's strict aligned block identity, over integers so all slopes are literal. -/
theorem chord_identity (n k a x : ℕ) (hx : x≤2^k) :
    xiZ n (a*2^k+x)=xiZ n (a*2^k)+((n:ℤ)-2*pop a-k)*x+xiZ k x := by
  unfold xiZ
  rw [E_aligned k a x hx]
  push_cast
  ring

/-- At the internal midpoint the profile lies strictly above endpoint average.
This suffices to exclude every non-ceiling minimizer. -/
theorem midpoint_identity (n k a : ℕ) :
    2*xiZ n (a*2^(k+1)+2^k)=
      xiZ n (a*2^(k+1))+xiZ n (a*2^(k+1)+2^(k+1))+2*(2^k:ℕ) := by
  have hp : 2^k≤2^(k+1) := Nat.pow_le_pow_right (by decide) (by omega)
  unfold xiZ
  rw [E_aligned (k+1) a (2^k) hp,E_aligned (k+1) a (2^(k+1)) le_rfl,E_pow_succ]
  push_cast
  rw [show (2:ℤ)^(k+1)=2*(2:ℤ)^k by rw [pow_succ]; ring]
  ring

theorem dyadic_factor (r : ℕ) (hr : 0<r) : ∃ k a, r=2^k*(2*a+1) := by
  induction r using Nat.strong_induction_on with
  | h r ih =>
    by_cases he : r%2=0
    · have hpos : 0<r/2 := by omega
      obtain ⟨k,a,ha⟩ := ih (r/2) (by omega) hpos
      exact ⟨k+1,a,by calc
        r=2*(r/2) := by omega
        _=2^(k+1)*(2*a+1) := by rw [ha,pow_succ]; ring⟩
    · exact ⟨0,r/2,by simp; omega⟩

def round (m j : ℕ) : ℕ := 2^j*((m+2^j-1)/2^j)

def candidates (n m : ℕ) : Finset ℕ :=
  (Finset.range n).image (round m)

theorem candidates_card (n m : ℕ) : (candidates n m).card≤n := by
  unfold candidates
  exact (Finset.card_image_le).trans (by simp)

theorem round_ge (m j : ℕ) : m≤round m j := by
  have hp : 0<2^j := by positivity
  have hdiv := Nat.mod_add_div (m+2^j-1) (2^j)
  have hmod := Nat.mod_lt (m+2^j-1) hp
  unfold round
  omega

theorem round_le (N m j : ℕ) (hm : m≤N) (hd : 2^j∣N) : round m j≤N := by
  obtain ⟨a,rfl⟩ := hd
  have hp : 0<2^j := by positivity
  have hdiv : 2^j*((m+2^j-1)/2^j)≤m+2^j-1 := Nat.mul_div_le _ _
  by_contra! hc
  have hq : a<(m+2^j-1)/2^j := by
    by_contra! hh
    exact (not_lt_of_ge (Nat.mul_le_mul_left (2^j) hh)) hc
  have he := Nat.mul_le_mul_left (2^j) (show a+1≤(m+2^j-1)/2^j by omega)
  rw [Nat.mul_succ] at he
  omega

theorem endpoint_candidate (n m : ℕ) (hn : 0<n) (hm : 0<m) (hs : m≤2^(n-1)) :
    2^(n-1)∈candidates n m := by
  unfold candidates
  refine Finset.mem_image.mpr ⟨n-1,Finset.mem_range.mpr (by omega),?_⟩
  unfold round
  have hp : 0<2^(n-1) := by positivity
  have hq : (m+2^(n-1)-1)/2^(n-1)=1 :=
    Nat.div_eq_of_lt_le (by simp; omega) (by simp;omega)
  rw [hq,mul_one]

/-- Every non-ceiling internal integer is the midpoint of a full aligned
dyadic block inside the admissible interval. -/
theorem noncandidate_block (n m r : ℕ) (hn : 0<n) (hm : 0<m)
    (hr : m≤r) (hs : r≤2^(n-1)) (hnot : r∉candidates n m) :
    ∃ k a, r=a*2^(k+1)+2^k ∧ m≤a*2^(k+1) ∧ a*2^(k+1)+2^(k+1)≤2^(n-1) := by
  have hlt : r<2^(n-1) := by
    by_contra! hge
    have he : r=2^(n-1) := by omega
    exact hnot (he ▸ endpoint_candidate n m hn hm (by omega))
  obtain ⟨k,a,hra⟩ := dyadic_factor r (by omega)
  have hP : 0<2^k := by positivity
  have hP_le : 2^k≤r := by
    rw [hra]
    exact le_mul_of_one_le_right (by positivity) (by omega)
  have hk : k<n-1 := by
    by_contra! hc
    have hpow := Nat.pow_le_pow_right (by decide : 0<2) hc
    omega
  have hmid : r=a*2^(k+1)+2^k := by rw [hra,pow_succ]; ring
  have hstart : m≤a*2^(k+1) := by
    by_contra! hc
    have hq : (m+2^k-1)/2^k=2*a+1 := by
      apply Nat.div_eq_of_lt_le
      · have he : (2*a+1)*2^k=a*2^(k+1)+2^k := by rw [pow_succ]; ring
        rw [he]; omega
      · have he : (2*a+1+1)*2^k=a*2^(k+1)+2^k+2^k := by rw [pow_succ]; ring
        rw [he]; omega
    have hround : round m k=r := by unfold round; rw [hq,← hra]
    exact hnot (Finset.mem_image.mpr ⟨k,Finset.mem_range.mpr (by omega),hround⟩)
  have hN : 2^(n-1)=2^(k+1)*2^(n-1-(k+1)) := by
    rw [← pow_add,show k+1+(n-1-(k+1))=n-1 by omega]
  have ha : a<2^(n-1-(k+1)) := by
    by_contra! hge
    have he := Nat.mul_le_mul_right (2^(k+1)) hge
    rw [mul_comm (2^(n-1-(k+1))) _,← hN] at he
    omega
  have hend : a*2^(k+1)+2^(k+1)≤2^(n-1) := by
    have he := Nat.mul_le_mul_right (2^(k+1)) (show a+1≤2^(n-1-(k+1)) by omega)
    rw [Nat.add_mul,one_mul,mul_comm (2^(n-1-(k+1))) _,← hN] at he
    exact he
  exact ⟨k,a,hmid,hstart,hend⟩

/-- Exact parent Theorem 3's mathematical candidate containment, for every
actual minimum cut's smaller-component order. -/
theorem optimal_in_candidates (n m r : ℕ) (hn : 0<n) (hm : 0<m)
    (h : OptimalOrder n m r) : r∈candidates n m := by
  have hhalf := half_pow n hn
  obtain ⟨hr,hs,hopt⟩ := h
  rw [hhalf] at hs hopt
  by_contra hnot
  obtain ⟨k,a,hmid,hstart,hend⟩ := noncandidate_block n m r hn hm hr hs hnot
  have hlN : a*2^(k+1)≤2^(n-1) := (Nat.le_add_right _ _).trans hend
  have hrm : m≤a*2^(k+1)+2^(k+1) := hstart.trans (Nat.le_add_right _ _)
  have hlo := hopt (a*2^(k+1)) hstart hlN
  have hhi := hopt (a*2^(k+1)+2^(k+1)) hrm hend
  have hN : 2^(n-1)≤2^n := Nat.pow_le_pow_right (by decide) (by omega)
  have h1 := xiZ_eq n r (hs.trans hN)
  have h2 := xiZ_eq n (a*2^(k+1)) (hlN.trans hN)
  have h3 := xiZ_eq n (a*2^(k+1)+2^(k+1)) (hend.trans hN)
  have he := midpoint_identity n k a
  rw [← hmid,h1,h2,h3] at he
  have hp : 0<2^k := by positivity
  omega

theorem candidates_in_range (n m r : ℕ) (hn : 0<n) (hm : m≤2^(n-1))
    (hr : r∈candidates n m) : m≤r ∧ r≤2^(n-1) := by
  obtain ⟨j,hj,rfl⟩ := Finset.mem_image.mp hr
  have hj' := Finset.mem_range.mp hj
  exact ⟨round_ge _ _,round_le _ _ _ hm
    ⟨2^(n-1-j),by rw [← pow_add,show j+(n-1-j)=n-1 by omega]⟩⟩

theorem all_minimizing_candidates (n m r : ℕ) (hn : 0<n) (hm : 0<m)
    (hN : m≤2^(n-1)) :
    OptimalOrder n m r ↔ r∈candidates n m ∧
    ∀ s∈candidates n m, xi n r≤xi n s := by
  constructor
  · intro h
    refine ⟨optimal_in_candidates n m r hn hm h,?_⟩
    intro s hs
    obtain ⟨h1,h2⟩ := candidates_in_range n m s hn hN hs
    exact h.2.2 s h1 (by rwa [half_pow n hn])
  · rintro ⟨hr,hmin⟩
    obtain ⟨h1,h2⟩ := candidates_in_range n m r hn hN hr
    refine ⟨h1,by rwa [half_pow n hn],?_⟩
    intro s hmS hNS
    -- There is a true minimizer over the full interval, and it is a candidate.
    have hNS' : m≤2^n/2 := by rwa [half_pow n hn]
    let vals := profileValues n m
    let val := vals.min' (profile_nonempty n m hNS')
    have hval : val∈vals := Finset.min'_mem _ _
    obtain ⟨t,ht,he⟩ := Finset.mem_image.mp hval
    have ht' := Finset.mem_Icc.mp ht
    have hopt : OptimalOrder n m t := by
      refine ⟨ht'.1,ht'.2,?_⟩
      intro u hu huN
      rw [he]
      exact Finset.min'_le _ _ (Finset.mem_image.mpr ⟨u,Finset.mem_Icc.mpr ⟨hu,huN⟩,rfl⟩)
    have htC := optimal_in_candidates n m t hn hm hopt
    exact (hmin t htC).trans (hopt.2.2 s hmS hNS)

end
#print axioms BC.pop_aligned
#print axioms BC.E_aligned
#print axioms BC.xiZ_eq
#print axioms BC.chord_identity
#print axioms BC.midpoint_identity
#print axioms BC.dyadic_factor
#print axioms BC.candidates_card
#print axioms BC.round_ge
#print axioms BC.round_le
#print axioms BC.endpoint_candidate
#print axioms BC.noncandidate_block
#print axioms BC.optimal_in_candidates
#print axioms BC.candidates_in_range
#print axioms BC.all_minimizing_candidates

end BC
