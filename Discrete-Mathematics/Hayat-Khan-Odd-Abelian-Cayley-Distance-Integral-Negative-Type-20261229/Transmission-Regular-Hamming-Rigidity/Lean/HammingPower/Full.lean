import Mathlib.Tactic

namespace HammingPower

theorem odd_prime_power_boundary (p h u : ℕ) (hp : Nat.Prime p) (hp3 : 3 ≤ p)
    (hu : 0 < u) (hU : u < p^h)
    (hd : p^h ∣ (u-1)*(u+1)) :
    u=1 ∨ u+1=p^h := by
  let M := p^h
  have hn : ¬(p ∣ u-1 ∧ p ∣ u+1) := by
    rintro ⟨h1,h2⟩
    have hh := Nat.dvd_sub h2 h1
    have he : u+1-(u-1)=2 := by omega
    rw [he] at hh
    have := Nat.le_of_dvd (by decide : 0 < 2) hh
    omega
  by_cases h1 : p ∣ u-1
  · have h2 : ¬p ∣ u+1 := fun h => hn ⟨h1,h⟩
    have hcop := ((hp.coprime_iff_not_dvd).2 h2).pow_left h
    have hdiv := hcop.dvd_of_dvd_mul_right hd
    by_cases hz : u-1=0
    · left; omega
    · have hle := Nat.le_of_dvd (Nat.pos_of_ne_zero hz) hdiv
      omega
  · have hcop := ((hp.coprime_iff_not_dvd).2 h1).pow_left h
    have hdiv := hcop.dvd_of_dvd_mul_left hd
    have hle := Nat.le_of_dvd (by omega : 0 < u+1) hdiv
    right; omega

theorem normalized_prime_power (p e f h u : ℕ)
    (hp : Nat.Prime p) (hp3 : 3 ≤ p)
    (_he : 0 < e) (_hf : 0 < f) (hh : 2*h=e+f)
    (hu : 0 < u) (hU : u < p^h)
    (eq : u*(p^h-u)=p^f-1) :
    f=e ∧ h=e ∧ (u=1 ∨ u+1=p^e) := by
  have hMp : 0 < p^h := pow_pos hp.pos _
  have hmp : 0 < p^f := pow_pos hp.pos _
  have hgeom : p^h-1 ≤ u*(p^h-u) := by
    have hu' : (1:ℤ) ≤ u := by exact_mod_cast (show 1≤u by omega)
    have h1 : 0 ≤ (u:ℤ)-1 := by omega
    have h2 : 0 ≤ ((p^h:ℕ):ℤ)-(u:ℤ)-1 := by
      have : u+1≤p^h := by omega
      have hh : (u:ℤ)+1 ≤ (p^h:ℕ) := by exact_mod_cast this
      omega
    have h3 := mul_nonneg h1 h2
    have heq : ((p^h-u : ℕ):ℤ)=((p^h:ℕ):ℤ)-(u:ℤ) := by exact_mod_cast (Nat.cast_sub hU.le : ((p^h-u:ℕ):ℤ)=_ )
    have hh' : ((p^h-1:ℕ):ℤ)=((p^h:ℕ):ℤ)-1 := by exact_mod_cast (Nat.cast_sub (by omega : 1≤p^h) : ((p^h-1:ℕ):ℤ)=_)
    exact_mod_cast (show ((p^h-1:ℕ):ℤ) ≤ ((u*(p^h-u):ℕ):ℤ) by
      push_cast
      rw [heq,hh']
      nlinarith)
  have hfe : e≤f := by
    by_contra hh'
    have hfh : f < h := by omega
    have hlt := Nat.pow_lt_pow_right hp.one_lt hfh
    omega
  have hhf : h≤f := by omega
  have hdiv : p^h ∣ p^f := (Nat.pow_dvd_pow_iff_le_right hp.one_lt).2 hhf
  have hh' : (u-1)*(u+1)+p^f=u*p^h := by
    have he1 : u*(p^h-u)+u*u=u*p^h := by
      rw [← Nat.mul_add,Nat.sub_add_cancel hU.le]
    have he2 : (u-1)*(u+1)+1=u*u := by
      obtain ⟨k,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : u≠0)
      simp only [Nat.succ_eq_add_one,Nat.add_sub_cancel]
      ring
    omega
  have hd : p^h ∣ (u-1)*(u+1) := by
    have hdiv' : p^h ∣ u*p^h := dvd_mul_left _ _
    have ht := Nat.dvd_sub hdiv' hdiv
    rwa [← hh',Nat.add_sub_cancel] at ht
  have hb := odd_prime_power_boundary p h u hp hp3 hu hU hd
  have heq : p^h=p^f := by
    rcases hb with rfl|hb
    · simp at eq
      omega
    · have heq' : p^h-u=1 := by omega
      rw [heq',mul_one] at eq
      omega
  have hhf' : h=f := by
    by_contra hc
    rcases lt_or_gt_of_ne hc with hl|hl
    · exact (ne_of_lt (Nat.pow_lt_pow_right hp.one_lt hl)) heq
    · exact (ne_of_gt (Nat.pow_lt_pow_right hp.one_lt hl)) heq
  have hf' : f=e := by omega
  exact ⟨hf',by omega,by simpa [show h=e by omega] using hb⟩

theorem prime_power_covariance (p e n m K : ℕ)
    (hp : Nat.Prime p) (hp3 : 3 ≤ p) (he : 0 < e) (hen : e≤n)
    (hm : 2≤m) (hK : 0 < K) (hKN : K < p^n)
    (eq : m*K*(p^n-K)=p^(2*n-e)*(m-1)) :
    m=p^e ∧ (K=p^(n-e) ∨ K+p^(n-e)=p^n) := by
  letI : Fact (Nat.Prime p) := ⟨hp⟩
  have hmdvd : m ∣ p^(2*n-e)*(m-1) := by rw [← eq]; exact dvd_mul_of_dvd_left (dvd_mul_right _ _) _
  have hcop : m.Coprime (m-1) := (Nat.coprime_self_sub_right (by omega : 1≤m)).2 (by simp)
  obtain ⟨f,hf,hmf⟩ := (Nat.dvd_prime_pow hp).1 (hcop.dvd_of_dvd_mul_right hmdvd)
  have hfpos : 0 < f := by
    by_contra h
    have h0 : f=0 := by omega
    simp [h0] at hmf
    omega
  let r := padicValNat p K
  obtain ⟨u,hu⟩ := pow_padicValNat_dvd (p:=p) (n:=K)
  change K=p^r*u at hu
  have hupos : 0 < u := by
    by_contra h
    have h0 : u=0 := by omega
    simp [h0] at hu
    omega
  have hrn : r < n := by
    by_contra hh
    have hle := Nat.pow_le_pow_right hp.pos (le_of_not_gt hh)
    have hk' : p^r ≤ K := by rw [hu]; exact Nat.le_mul_of_pos_right _ hupos
    omega
  have hpR : 0 < p^r := pow_pos hp.pos _
  have hpu : ¬p ∣ u := by
    intro hd
    have hh : p^(r+1) ∣ K := by
      rw [hu,pow_succ]
      exact Nat.mul_dvd_mul_left _ hd
    have H := (padicValNat_dvd_iff (r+1) K).1 hh
    change K=0 ∨ r+1≤r at H
    omega
  let h := n-r
  have hpN : p^n=p^r*p^h := by rw [← pow_add]; congr 1; dsimp [h]; omega
  have huM : u < p^h := by
    rw [hu,hpN] at hKN
    exact Nat.lt_of_mul_lt_mul_left hKN
  have hpSub : p^n-K=p^r*(p^h-u) := by rw [hpN,hu,Nat.mul_sub]
  have hph : p ∣ p^h := by
    have hh : 0 < h := by dsimp [h]; omega
    exact dvd_pow_self p (by omega : h≠0)
  have hpSub' : ¬p ∣ p^h-u := by
    intro hd
    have hh := Nat.dvd_sub hph hd
    rw [Nat.sub_sub_self huM.le] at hh
    exact hpu hh
  have hpf : p ∣ p^f := dvd_pow_self p (by omega)
  have hpM : ¬p ∣ m-1 := by
    intro hd
    rw [hmf] at hd
    have hh := Nat.dvd_sub hpf hd
    rw [Nat.sub_sub_self (by have := pow_pos hp.pos f; omega : 1≤p^f)] at hh
    exact hp.not_dvd_one hh
  have hvK : padicValNat p K=r := rfl
  have hvSub : padicValNat p (p^n-K)=r := by
    rw [hpSub,padicValNat.mul (by positivity) (by omega),padicValNat.prime_pow,padicValNat.eq_zero_of_not_dvd hpSub',add_zero]
  have hvM : padicValNat p m=f := by rw [hmf,padicValNat.prime_pow]
  have hv := congrArg (padicValNat p) eq
  rw [padicValNat.mul (by positivity) (by omega),padicValNat.mul (by omega) (by omega),hvM,hvK,hvSub,
    padicValNat.mul (by positivity) (by omega),padicValNat.prime_pow,padicValNat.eq_zero_of_not_dvd hpM,add_zero] at hv
  have hEq : 2*h=e+f := by dsimp [h]; omega
  have hL : m*K*(p^n-K)=p^(f+r+r)*(u*(p^h-u)) := by
    rw [hpSub,hmf,hu,pow_add,pow_add]
    ring
  have hnorm : u*(p^h-u)=p^f-1 := by
    rw [hL,hmf,← hv] at eq
    exact Nat.mul_left_cancel (by positivity) eq
  obtain ⟨hfe,hhe,hu'⟩ := normalized_prime_power p e f h u hp hp3 he hfpos hEq hupos huM hnorm
  have hre : r=n-e := by dsimp [h] at hhe; omega
  refine ⟨by rw [hmf,hfe],?_⟩
  rcases hu' with h1|h2
  · left; rw [hu,h1,mul_one,hre]
  · right
    rw [hu,← hre]
    calc
      _ = p^r*(u+1) := by ring
      _ = _ := by rw [h2,← hhe,← hpN]

open Finset

theorem odd_marginal_count (q L w : ℕ) (hq : 3≤q) (hodd : Odd q)
    (hL : L≤q) (eq : q*w=q+L*(q-2)) :
    (L=0 ∧ w=1) ∨ (L=q ∧ w=q-1) := by
  have hcop : q.Coprime (q-2) :=
    (Nat.coprime_self_sub_right (by omega : 2≤q)).2 (Nat.coprime_two_right.mpr hodd)
  have hd : q ∣ L*(q-2) := by
    have hh := Nat.dvd_sub (dvd_mul_right q w) (dvd_refl q)
    rwa [eq,Nat.add_sub_cancel_left] at hh
  have hdiv := hcop.dvd_of_dvd_mul_right hd
  by_cases he : L=q
  · right
    refine ⟨he,?_⟩
    rw [he] at eq
    have heq : q*w=q*(q-1) := by
      have h1 : q-1=1+(q-2) := by omega
      rw [h1,Nat.mul_add,mul_one]
      exact eq
    exact Nat.mul_left_cancel (by omega) heq
  · left
    have h0 := Nat.eq_zero_of_dvd_of_lt hdiv (lt_of_le_of_ne hL he)
    refine ⟨h0,?_⟩
    rw [h0,zero_mul,add_zero] at eq
    exact Nat.mul_left_cancel (by omega) (by simpa using eq : q*w=q*1)

def countOnes {I : Type*} [Fintype I] (z : I → Bool) : ℕ := ∑ i, if z i then 1 else 0

theorem one_hot {I : Type*} [Fintype I] (z : I → Bool) (h : countOnes z=1) :
    ∃ i, ∀ j, z j=true ↔ j=i := by
  classical
  unfold countOnes at h
  rw [sum_boole] at h
  obtain ⟨i,hi⟩ := card_eq_one.mp h
  refine ⟨i,?_⟩
  intro j
  have hh : j ∈ univ.filter (fun k => z k=true) ↔ j=i := by rw [hi,mem_singleton]
  simpa using hh

theorem one_cold {I : Type*} [Fintype I] (z : I → Bool)
    (h : countOnes z=Fintype.card I-1) (hn : 0 < Fintype.card I) :
    ∃ i, ∀ j, z j=false ↔ j=i := by
  classical
  have hc : countOnes (fun j => !(z j)) = 1 := by
    have he : countOnes z+countOnes (fun j => !(z j))=Fintype.card I := by
      unfold countOnes
      rw [← sum_add_distrib]
      have hh : ∀ j : I, (if z j then (1:ℕ) else 0)+(if !(z j) then 1 else 0)=1 := by intro j; cases z j <;> simp
      simp_rw [hh]
      simp
    omega
  obtain ⟨i,hi⟩ := one_hot _ hc
  exact ⟨i,fun j => by simpa using hi j⟩

theorem binary_component_simplex {V I : Type*} [Fintype V] [Fintype I]
    (z : V → I → Bool) (q L0 w : ℕ) (hq : 3≤q) (hodd : Odd q)
    (hIc : Fintype.card I=q) (hVc : Fintype.card V=q*L0)
    (hL : 0 < L0)
    (hrow : ∀ v, countOnes (z v)=w)
    (hcol : ∀ i, (countOnes (fun v => z v i)=L0) ∨
      (countOnes (fun v => z v i)=(q-1)*L0)) :
    (∀ v, ∃ i, ∀ j, z v j=true ↔ j=i) ∨
    (∀ v, ∃ i, ∀ j, z v j=false ↔ j=i) := by
  classical
  let C : I → ℕ := fun i => countOnes (fun v => z v i)
  let H := univ.filter (fun i : I => C i=(q-1)*L0)
  let L := H.card
  have hLq : L≤q := by
    rw [← hIc]
    exact card_filter_le _ _
  have he : ∀ i, C i=L0+(if i∈H then (q-2)*L0 else 0) := by
    intro i
    rcases hcol i with h|h
    · change C i=L0 at h
      have hn : i∉H := by
        intro hi
        have h' : C i=(q-1)*L0 := (mem_filter.mp hi).2
        have hh : 1=q-1 := Nat.mul_right_cancel hL (by calc
          1*L0 = L0 := one_mul _
          _ = C i := h.symm
          _ = (q-1)*L0 := h')
        omega
      simp [h,hn]
    · change C i=(q-1)*L0 at h
      have hi : i∈H := mem_filter.mpr ⟨mem_univ _,h⟩
      simp [h,hi]
      have hh : q-1=1+(q-2) := by omega
      rw [hh,Nat.add_mul,one_mul]
  have hsum : ∑ i,C i = (Fintype.card V)*w := by
    unfold C countOnes
    rw [sum_comm]
    have hh : ∀ v, (∑ i, if z v i then (1:ℕ) else 0)=w := hrow
    simp_rw [hh]
    simp
  have hsum' : ∑ i,C i = q*L0+L*((q-2)*L0) := by
    simp_rw [he,sum_add_distrib]
    simp only [sum_const,nsmul_eq_mul,card_univ,hIc]
    rw [← sum_filter]
    have hh : univ.filter (fun i => i∈H)=H := by ext i; simp
    rw [hh]
    simp [L]
  have hEq : q*w=q+L*(q-2) := by
    rw [hVc] at hsum
    have h : L0*(q*w)=L0*(q+L*(q-2)) := by
      calc
        _ = (q*L0)*w := by ring
        _ = q*L0+L*((q-2)*L0) := hsum.symm.trans hsum'
        _ = _ := by ring
    exact Nat.mul_left_cancel hL h
  rcases odd_marginal_count q L w hq hodd hLq hEq with ⟨_,hw⟩|⟨_,hw⟩
  · left; intro v; exact one_hot _ ((hrow v).trans hw)
  · right; intro v; apply one_cold; rw [hrow,hw,hIc]; rw [hIc]; omega

theorem covariance_forces_simplex {V I : Type*} [Fintype V] [Fintype I]
    (z : V → I → Bool) (p e n w : ℕ)
    (hp : Nat.Prime p) (hp3 : 3≤p) (he : 0 < e) (hen : e≤n)
    (hm : 2≤Fintype.card I) (hV : Fintype.card V=p^n)
    (hrow : ∀ v, countOnes (z v)=w)
    (hcol : ∀ i, let K := countOnes (fun v => z v i)
      0 < K ∧ K < p^n ∧ Fintype.card I*K*(p^n-K)=p^(2*n-e)*(Fintype.card I-1)) :
    Fintype.card I=p^e ∧
      ((∀ v, ∃ i, ∀ j, z v j=true ↔ j=i) ∨
       (∀ v, ∃ i, ∀ j, z v j=false ↔ j=i)) := by
  classical
  have hi : Nonempty I := Fintype.card_pos_iff.mp (by omega)
  let C : I → ℕ := fun i => countOnes (fun v => z v i)
  have hmain : ∀ i, Fintype.card I=p^e ∧ (C i=p^(n-e) ∨ C i+p^(n-e)=p^n) := by
    intro i
    have h := hcol i
    exact prime_power_covariance p e n _ (C i) hp hp3 he hen hm h.1 h.2.1 h.2.2
  have hIc := (hmain (Classical.choice hi)).1
  refine ⟨hIc,?_⟩
  have hq : 3≤p^e := by
    have hle := Nat.pow_le_pow_right hp.pos (by omega : 1≤e)
    simpa using le_trans hp3 (by simpa using hle : p≤p^e)
  have hodd : Odd (p^e) := (hp.odd_of_ne_two (by omega)).pow
  have hV' : Fintype.card V=p^e*p^(n-e) := by
    rw [hV,← pow_add]
    congr 1
    omega
  apply binary_component_simplex z (p^e) (p^(n-e)) w hq hodd hIc hV' (pow_pos hp.pos _) hrow
  intro i
  rcases (hmain i).2 with h|h
  · exact Or.inl h
  · right
    have hN : p^n=p^e*p^(n-e) := by rw [← pow_add]; congr 1; omega
    have hh : (p^e-1)*p^(n-e)+p^(n-e)=p^n := by
      calc
        _ = ((p^e-1)+1)*p^(n-e) := by ring
        _ = _ := by rw [Nat.sub_add_cancel (by omega : 1≤p^e),← hN]
    change C i=(p^e-1)*p^(n-e)
    omega

theorem all_tuples {V : Type*} [Fintype V] (q d : ℕ)
    (label : V → Fin d → Fin q) (hinj : Function.Injective label)
    (hcard : Fintype.card V=q^d) :
    Function.Bijective label := by
  apply (Fintype.bijective_iff_injective_and_card label).mpr
  exact ⟨hinj,by rw [hcard,Fintype.card_fun,Fintype.card_fin,Fintype.card_fin]⟩

end HammingPower
#print axioms HammingPower.odd_prime_power_boundary
#print axioms HammingPower.normalized_prime_power
#print axioms HammingPower.prime_power_covariance
#print axioms HammingPower.odd_marginal_count
#print axioms HammingPower.one_hot
#print axioms HammingPower.one_cold
#print axioms HammingPower.binary_component_simplex
#print axioms HammingPower.covariance_forces_simplex
#print axioms HammingPower.all_tuples
