import BC.Complete
namespace BC
noncomputable section
open Classical

def v2 (r : ℕ) : ℕ := if h : 0<r then Nat.find (dyadic_factor r h) else 0

theorem v2_factor (r : ℕ) (hr : 0<r) : ∃ a, r=2^(v2 r)*(2*a+1) := by
  rw [v2,dif_pos hr]
  exact Nat.find_spec (dyadic_factor r hr)

theorem pow_factor_unique {k l a b : ℕ} (h : 2^k*(2*a+1)=2^l*(2*b+1)) : k=l := by
  have hnot {k l a b : ℕ} (hlt : k<l) (he : 2^k*(2*a+1)=2^l*(2*b+1)) : False := by
    have hp : 0<2^k := by positivity
    have hpow : 2^l=2^k*2^(l-k) := by rw [← pow_add,show k+(l-k)=l by omega]
    rw [hpow,mul_assoc] at he
    have he' := Nat.eq_of_mul_eq_mul_left hp he
    rw [show l-k=(l-k-1)+1 by omega,pow_succ,show 2^(l-k-1)*2*(2*b+1)=2*(2^(l-k-1)*(2*b+1)) by ring] at he'
    omega
  by_contra hn
  rcases lt_or_gt_of_ne hn with hlt | hgt
  · exact hnot hlt h
  · exact hnot hgt h.symm

theorem v2_eq_of_factor {r k a : ℕ} (h : r=2^k*(2*a+1)) : v2 r=k := by
  have hr : 0<r := by rw [h]; positivity
  obtain ⟨b,hb⟩ := v2_factor r hr
  exact pow_factor_unique (hb.symm.trans h)

theorem v2_dvd (r : ℕ) (hr : 0<r) : 2^(v2 r)∣r := by
  obtain ⟨a,ha⟩ := v2_factor r hr
  exact ⟨2*a+1,ha⟩

theorem dvd_v2_le {r j : ℕ} (hr : 0<r) (hd : 2^j∣r) : j≤v2 r := by
  obtain ⟨a,ha⟩ := v2_factor r hr
  obtain ⟨b,hb⟩ := hd
  by_contra! hn
  have hp : 0<2^(v2 r) := by positivity
  have hpow : 2^j=2^(v2 r)*2^(j-v2 r) := by rw [← pow_add,show v2 r+(j-v2 r)=j by omega]
  have he := ha.symm.trans hb
  rw [hpow,mul_assoc] at he
  have he' := Nat.eq_of_mul_eq_mul_left hp he
  rw [show j-v2 r=(j-v2 r-1)+1 by omega,pow_succ,
    show 2^(j-v2 r-1)*2*b=2*(2^(j-v2 r-1)*b) by ring] at he'
  omega

theorem v2_pow (k : ℕ) : v2 (2^k)=k := by apply v2_eq_of_factor (a:=0); simp

theorem v2_lt_of_lt_pow {r n : ℕ} (hr : 0<r) (h : r<2^n) : v2 r<n := by
  obtain ⟨a,ha⟩ := v2_factor r hr
  have hP : 2^(v2 r)≤r := (le_mul_of_one_le_right (show 0≤2^(v2 r) by positivity) (show 1≤2*a+1 by omega)).trans_eq ha.symm
  by_contra! hn
  have hpow := Nat.pow_le_pow_right (by decide : 0<2) hn
  omega

theorem pow_dvd_of_le {j k : ℕ} (h : j≤k) : 2^j∣2^k :=
  ⟨2^(k-j),by rw [← pow_add,show j+(k-j)=k by omega]⟩

theorem pop_factor (k a : ℕ) : pop (2^k*a)=pop a := by
  have h := pop_aligned k a 0 (by positivity)
  simpa [mul_comm,pop_zero] using h

/-- Ceil characterization: divisible, not below m, and less than one full
block above m. -/
theorem round_iff (m j r : ℕ) :
    r=round m j ↔ 2^j∣r ∧ m≤r ∧ r<m+2^j := by
  constructor
  · rintro rfl
    refine ⟨⟨_,rfl⟩,round_ge m j,?_⟩
    have h : 2^j*((m+2^j-1)/2^j)≤m+2^j-1 := Nat.mul_div_le _ _
    have hp : 0<2^j := by positivity
    unfold round
    omega
  · rintro ⟨⟨a,rfl⟩,hm,hr⟩
    have hp : 0<2^j := by positivity
    have hq : (m+2^j-1)/2^j=a := by
      apply Nat.div_eq_of_lt_le
      · rw [mul_comm]; omega
      · rw [Nat.add_mul,one_mul,mul_comm a]; omega
    simp [round,hq]

theorem multiples_gap {P r s : ℕ} (hp : 0<P) (hr : P∣r) (hs : P∣s) (h : r<s) :
    r+P≤s := by
  obtain ⟨a,rfl⟩ := hr
  obtain ⟨b,rfl⟩ := hs
  have hab : a<b := (Nat.mul_lt_mul_left hp).mp h
  have he := Nat.mul_le_mul_left P (show a+1≤b by omega)
  simpa [Nat.mul_succ] using he

theorem round_mono (m j k : ℕ) (hjk : j≤k) : round m j≤round m k := by
  obtain ⟨hdj,hmj,hj⟩ := (round_iff m j (round m j)).mp rfl
  obtain ⟨hdk,hmk,hk⟩ := (round_iff m k (round m k)).mp rfl
  by_contra! hlt
  have hd : 2^j∣round m k := (pow_dvd_of_le hjk).trans hdk
  have hgap := multiples_gap (by positivity : 0<2^j) hd hdj hlt
  omega

theorem candidate_round_v2 {n m r : ℕ} (hm : 0<m) (hr : r∈candidates n m) :
    r=round m (v2 r) := by
  obtain ⟨j,hj,he⟩ := Finset.mem_image.mp hr
  obtain ⟨hd,hmr,hrm⟩ := (round_iff m j r).mp he.symm
  have hpos : 0<r := hm.trans_le hmr
  have hjk := dvd_v2_le hpos hd
  have hpow := Nat.pow_le_pow_right (by decide : 0<2) hjk
  exact (round_iff _ _ _).mpr ⟨v2_dvd r hpos,hmr,by omega⟩

theorem candidate_valuation_increasing {n m r s : ℕ} (hm : 0<m)
    (hr : r∈candidates n m) (hs : s∈candidates n m) (hrs : r<s) : v2 r<v2 s := by
  obtain ⟨j,hj,he⟩ := Finset.mem_image.mp hs
  obtain ⟨hd,hms,_⟩ := (round_iff m j s).mp he.symm
  have hjv := dvd_v2_le (hm.trans_le hms) hd
  by_contra! hc
  have hmono := round_mono m j (v2 r) (hjv.trans hc)
  rw [he,← candidate_round_v2 hm hr] at hmono
  omega

theorem next_candidate {n m r : ℕ} (hn : 0<n) (hm : 0<m)
    (hr : r∈candidates n m) (hlt : r<2^(n-1)) :
    r+2^(v2 r)∈candidates n m := by
  have he := candidate_round_v2 hm hr
  obtain ⟨_,hmr,hrm⟩ := (round_iff m (v2 r) r).mp he
  have hpos : 0<r := hm.trans_le hmr
  have hk : v2 r+1<n := by have := v2_lt_of_lt_pow hpos hlt; omega
  obtain ⟨a,ha⟩ := v2_factor r hpos
  have hs : r+2^(v2 r)=round m (v2 r+1) := by
    apply (round_iff _ _ _).mpr
    refine ⟨?_,hmr.trans (Nat.le_add_right _ _),?_⟩
    · refine ⟨a+1,?_⟩
      calc
        r+2^(v2 r) = 2^(v2 r)*(2*a+1)+2^(v2 r) := congrArg (fun z => z+2^(v2 r)) ha
        _ = _ := by rw [pow_succ]; ring
    · rw [two_pow_succ]; omega
  exact Finset.mem_image.mpr ⟨v2 r+1,Finset.mem_range.mpr hk,hs.symm⟩

theorem next_candidate_le {n m r s : ℕ} (hm : 0<m)
    (hr : r∈candidates n m) (hs : s∈candidates n m) (hrs : r<s) :
    r+2^(v2 r)≤s := by
  obtain ⟨j,hj,he⟩ := Finset.mem_image.mp hs
  obtain ⟨hd,hms,_⟩ := (round_iff m j s).mp he.symm
  have hjk : v2 r<j := by
    by_contra! hc
    have hh := round_mono m j (v2 r) hc
    rw [he,← candidate_round_v2 hm hr] at hh
    omega
  have hd' : 2^(v2 r+1)∣s := (pow_dvd_of_le (by omega : v2 r+1≤j)).trans hd
  have hpos : 0<r := hm.trans_le ((round_iff m (v2 r) r).mp (candidate_round_v2 hm hr)).2.1
  obtain ⟨a,ha⟩ := v2_factor r hpos
  obtain ⟨b,hb⟩ := hd'
  have hab : a<b := by
    by_contra! hc
    have he := Nat.mul_le_mul_left (2^(v2 r+1)) hc
    rw [← hb,pow_succ] at he
    have hh : 2^(v2 r)*2*a<r := by rw [ha]; nlinarith [show 0<2^(v2 r) by positivity]
    omega
  have he := Nat.mul_le_mul_left (2^(v2 r+1)) (show a+1≤b by omega)
  have he' : 2^(v2 r+1)*(a+1)=r+2^(v2 r) := by
    calc
      _ = 2^(v2 r)*(2*a+1)+2^(v2 r) := by rw [pow_succ]; ring
      _ = _ := (congrArg (fun z => z+2^(v2 r)) ha).symm
  rwa [he',← hb] at he

theorem slope_step (n r : ℕ) (hr : 0<r) :
    xiZ n (r+2^(v2 r))-xiZ n r =
      (2^(v2 r):ℕ)*((n:ℤ)-2*pop r-v2 r) := by
  obtain ⟨a,ha⟩ := v2_factor r hr
  have hA : r=(2*a+1)*2^(v2 r) := by simpa [mul_comm] using ha
  have hpop : pop r=pop (2*a+1) := by rw [ha,pop_factor]
  have hE := E_aligned (v2 r) (2*a+1) (2^(v2 r)) le_rfl
  rw [← hA,← hpop] at hE
  have hD := E_pow_double (v2 r)
  have hEz : (E (r+2^(v2 r)):ℤ)=E r+(2^(v2 r):ℕ)*pop r+E (2^(v2 r)) := by exact_mod_cast hE
  have hDz : 2*(E (2^(v2 r)):ℤ)=(v2 r:ℤ)*(2^(v2 r):ℕ) := by exact_mod_cast hD
  unfold xiZ
  push_cast
  rw [hEz]
  linarith

theorem pop_same_of_gap_one (r : ℕ) (hr : 0<r)
    (hgap : v2 (r+2^(v2 r))=v2 r+1) :
    pop (r+2^(v2 r))=pop r := by
  obtain ⟨a,ha⟩ := v2_factor r hr
  have hs : r+2^(v2 r)=2^(v2 r+1)*(a+1) := by
    calc
      r+2^(v2 r) = 2^(v2 r)*(2*a+1)+2^(v2 r) := congrArg (fun z => z+2^(v2 r)) ha
      _ = _ := by rw [pow_succ]; ring
  obtain ⟨b,hb⟩ := v2_factor (r+2^(v2 r)) (by positivity)
  rw [hgap] at hb
  have he : a+1=2*b+1 :=
    Nat.eq_of_mul_eq_mul_left (by positivity) (hs.symm.trans hb)
  have hae : a=2*b := by omega
  rw [hs,pop_factor,ha,pop_factor,pop_odd,hae,pop_even,pop_odd]

end
#print axioms BC.v2_factor
#print axioms BC.pow_factor_unique
#print axioms BC.v2_eq_of_factor
#print axioms BC.v2_dvd
#print axioms BC.dvd_v2_le
#print axioms BC.v2_pow
#print axioms BC.v2_lt_of_lt_pow
#print axioms BC.pow_dvd_of_le
#print axioms BC.pop_factor
#print axioms BC.round_iff
#print axioms BC.multiples_gap
#print axioms BC.round_mono
#print axioms BC.candidate_round_v2
#print axioms BC.candidate_valuation_increasing
#print axioms BC.next_candidate
#print axioms BC.next_candidate_le
#print axioms BC.slope_step
#print axioms BC.pop_same_of_gap_one

end BC
