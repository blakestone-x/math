import Mathlib.Tactic
namespace InnerDiagonal
theorem falling_add (n : ℕ) : n*(n-1)+n=n*n := by
  cases n with
  | zero => decide
  | succ n => simp; ring
theorem choose2_le_falling (n : ℕ) : n.choose 2≤n*(n-1) := by
  rw [Nat.choose_two_right]
  exact Nat.div_le_self _ _
theorem choose2_plus_le_square (n : ℕ) : n.choose 2+n≤n*n := by
  have h := choose2_le_falling n
  have he := falling_add n
  omega
theorem choose2_le_square (n : ℕ) : n.choose 2≤n*n := by have := choose2_plus_le_square n; omega
theorem choose2_B_cap (r : ℕ) (hr : 2≤r) : r.choose 2≤(r-1)*(r-1) := by
  rw [Nat.choose_two_right]
  have h1 : r*(r-1)≤2*((r-1)*(r-1)) := by
    have h := Nat.mul_le_mul_right (r-1) (show r≤2*(r-1) by omega)
    nlinarith
  omega
theorem choose2_D_cap (r : ℕ) (hr : 4≤r) : r.choose 2≤(r-1)*(r-2) := by
  rw [Nat.choose_two_right]
  have h1 : r*(r-1)≤2*((r-1)*(r-2)) := by
    have h := Nat.mul_le_mul_right (r-1) (show r≤2*(r-2) by omega)
    nlinarith
  omega
theorem squares_small {I : Type*} (S : Finset I) (p : I→ℕ) (m : ℕ)
    (h : ∀ i∈S,p i≤m) : (∑ i∈S,p i*p i)≤(∑ i∈S,p i)*m := by
  rw [Finset.sum_mul]
  exact Finset.sum_le_sum (fun i hi => Nat.mul_le_mul_left _ (h i hi))
theorem squares_cap {I : Type*} (S : Finset I) (p : I→ℕ) (r : ℕ)
    (hr : 2≤r) (hs : ∑ i∈S,p i=r) (hcap : ∀ i∈S,p i≤r-1) :
    ∑ i∈S,p i*p i≤(r-1)*(r-1)+1 := by
  classical
  by_cases he : ∃ i∈S,p i=r-1
  · obtain ⟨i,hi,heq⟩ := he
    have hsum := Finset.sum_erase_add S p hi
    rw [hs,heq] at hsum
    have hrest : ∑ j∈S.erase i,p j=1 := by omega
    have hr1 : ∀ j∈S.erase i,p j≤1 := by
      intro j hj
      have h := Finset.single_le_sum (f:=p) (fun _ _ => Nat.zero_le _) hj
      omega
    have hb := squares_small (S.erase i) p 1 hr1
    rw [hrest] at hb
    have hsquares := Finset.sum_erase_add S (fun i => p i*p i) hi
    dsimp only at hsquares
    rw [heq] at hsquares
    omega
  · have hsmall : ∀ i∈S,p i≤r-2 := by
      intro i hi
      have := hcap i hi
      have hne : p i≠r-1 := by intro h; exact he ⟨i,hi,h⟩
      omega
    have hb := squares_small S p (r-2) hsmall
    rw [hs] at hb
    have hr' : r*(r-2)≤(r-1)*(r-1)+1 := by
      zify [hr,show 1≤r by omega]
      nlinarith
    exact hb.trans hr'
theorem falling_cap {I : Type*} (S : Finset I) (p : I→ℕ) (r : ℕ)
    (hr : 2≤r) (hs : ∑ i∈S,p i=r) (hcap : ∀ i∈S,p i≤r-1) :
    ∑ i∈S,p i*(p i-1)≤(r-1)*(r-2) := by
  have hsq := squares_cap S p r hr hs hcap
  have he : (∑ i∈S,p i*(p i-1))+(∑ i∈S,p i)=∑ i∈S,p i*p i := by
    rw [← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl (fun i _ => falling_add (p i))
  rw [hs] at he
  have hr' : (r-1)*(r-1)+1=(r-1)*(r-2)+r := by
    zify [hr,show 1≤r by omega]
    ring
  omega
section Parts
variable {I : Type*} [Fintype I]
def parts (a b : ℕ) (c : I→ℕ) : Fin 2 ⊕ I → ℕ
  | .inl i => if i=0 then a else b
  | .inr i => c i
theorem parts_sum (a b : ℕ) (c : I→ℕ) (f : ℕ→ℕ) :
    ∑ i,f (parts a b c i)=f a+f b+∑ i,f (c i) := by
  rw [Fintype.sum_sum_type,Fin.sum_univ_two]
  simp [parts]
omit [Fintype I] in
theorem parts_cap (a b : ℕ) (c : I→ℕ) (m : ℕ)
    (ha : a≤m) (hb : b≤m) (hc : ∀ i,c i≤m) :
    ∀ i,parts a b c i≤m := by
  rintro (i|i)
  · fin_cases i <;> simp [parts,ha,hb]
  · exact hc i
theorem all_parts_square_cap (a b r : ℕ) (c : I→ℕ) (hr : 2≤r)
    (hs : a+b+∑ i,c i=r) (ha : a≤r-1) (hb : b≤r-1) (hc : ∀ i,c i≤r-1) :
    a*a+b*b+∑ i,c i*c i≤(r-1)*(r-1)+1 := by
  have hsum : ∑ i,parts a b c i=r := (parts_sum a b c id).trans hs
  have h := squares_cap Finset.univ (parts a b c) r hr hsum
    (fun i _ => parts_cap a b c (r-1) ha hb hc i)
  rw [show (∑ i,parts a b c i*parts a b c i) =
      a*a+b*b+∑ i,c i*c i from parts_sum a b c (fun x => x*x)] at h
  exact h
theorem all_parts_falling_cap (a b r : ℕ) (c : I→ℕ) (hr : 2≤r)
    (hs : a+b+∑ i,c i=r) (ha : a≤r-1) (hb : b≤r-1) (hc : ∀ i,c i≤r-1) :
    a*(a-1)+b*(b-1)+∑ i,c i*(c i-1)≤(r-1)*(r-2) := by
  have hsum : ∑ i,parts a b c i=r := (parts_sum a b c id).trans hs
  have h := falling_cap Finset.univ (parts a b c) r hr hsum
    (fun i _ => parts_cap a b c (r-1) ha hb hc i)
  rw [show (∑ i,parts a b c i*(parts a b c i-1))=
      a*(a-1)+b*(b-1)+∑ i,c i*(c i-1) from parts_sum a b c (fun x => x*(x-1))] at h
  exact h
theorem all_parts_le_total (a b r : ℕ) (c : I→ℕ) (hs : a+b+∑ i,c i=r) :
    a≤r ∧ b≤r ∧ ∀ i,c i≤r := by
  refine ⟨by omega,by omega,?_⟩
  intro i
  have h := Finset.single_le_sum (s:=Finset.univ) (f:=c) (fun _ _ => Nat.zero_le _) (Finset.mem_univ i)
  omega
theorem sole_large_c (a b r : ℕ) (c : I→ℕ) (hs : a+b+∑ i,c i=r)
    (j : I) (hj : c j=r) :
    a=0 ∧ b=0 ∧ (∑ i,(c i).choose 2)=r.choose 2 := by
  classical
  have h := Finset.sum_erase_add Finset.univ c (Finset.mem_univ j)
  rw [hj] at h
  have hz : ∑ i∈Finset.univ.erase j,c i=0 := by omega
  have h0 : ∀ i∈Finset.univ.erase j,c i=0 :=
    (Finset.sum_eq_zero_iff_of_nonneg (fun _ _ => Nat.zero_le _)).mp hz
  have he : ∑ i∈Finset.univ.erase j,(c i).choose 2=0 := by
    apply Finset.sum_eq_zero
    intro i hi
    rw [h0 i hi]
    decide
  have hchoose := Finset.sum_erase_add Finset.univ (fun i => (c i).choose 2) (Finset.mem_univ j)
  dsimp only at hchoose
  rw [he,hj,zero_add] at hchoose
  exact ⟨by omega,by omega,hchoose.symm⟩
def rootsC (a b : ℕ) (c : I→ℕ) : ℕ := a*a+b*b+∑ i,(c i).choose 2
def rootsB (a b : ℕ) (c : I→ℕ) : ℕ := a*a+b*(b-1)+∑ i,(c i).choose 2
def rootsD (a b : ℕ) (c : I→ℕ) : ℕ := a*(a-1)+b*(b-1)+∑ i,(c i).choose 2
theorem C_root_cap (a b r : ℕ) (c : I→ℕ) (hr : 2≤r)
    (hs : a+b+∑ i,c i=r) (ha : a≠r) (hb : b≠r) :
    rootsC a b c≤(r-1)*(r-1)+1 := by
  obtain ⟨ha',hb',hc'⟩ := all_parts_le_total a b r c hs
  by_cases he : ∃ j,c j=r
  · obtain ⟨j,hj⟩ := he
    obtain ⟨rfl,rfl,hc⟩ := sole_large_c a b r c hs j hj
    unfold rootsC
    simp only [Nat.zero_mul,zero_add,hc]
    have := choose2_B_cap r hr
    omega
  · have hc : ∀ j,c j≤r-1 := fun j => by have := hc' j; have hne : c j≠r := fun h => he ⟨j,h⟩; omega
    have hsq := all_parts_square_cap a b r c hr hs (by omega) (by omega) hc
    unfold rootsC
    have hchoose : (∑ i,(c i).choose 2)≤∑ i,c i*c i := Finset.sum_le_sum (fun i _ => choose2_le_square (c i))
    omega
theorem B_root_cap (a b r : ℕ) (c : I→ℕ) (hr : 2≤r)
    (hs : a+b+∑ i,c i=r) (ha : a≠r) (hb : b≠r) :
    rootsB a b c≤(r-1)*(r-1) := by
  obtain ⟨ha',hb',hc'⟩ := all_parts_le_total a b r c hs
  by_cases he : ∃ j,c j=r
  · obtain ⟨j,hj⟩ := he
    obtain ⟨rfl,rfl,hc⟩ := sole_large_c a b r c hs j hj
    unfold rootsB
    simp only [Nat.zero_mul,zero_add,hc]
    exact choose2_B_cap r hr
  · have hc : ∀ j,c j≤r-1 := fun j => by have := hc' j; have hne : c j≠r := fun h => he ⟨j,h⟩; omega
    have hsq := all_parts_square_cap a b r c hr hs (by omega) (by omega) hc
    have hchoose : (∑ i,(c i).choose 2)+(∑ i,c i)≤∑ i,c i*c i := by
      rw [← Finset.sum_add_distrib]
      exact Finset.sum_le_sum (fun i _ => choose2_plus_le_square (c i))
    have hfall := falling_add b
    unfold rootsB
    omega
theorem D_root_cap (a b r : ℕ) (c : I→ℕ) (hr : 4≤r)
    (hs : a+b+∑ i,c i=r) (ha : a≠r) (hb : b≠r) :
    rootsD a b c≤(r-1)*(r-2) := by
  obtain ⟨ha',hb',hc'⟩ := all_parts_le_total a b r c hs
  by_cases he : ∃ j,c j=r
  · obtain ⟨j,hj⟩ := he
    obtain ⟨rfl,rfl,hc⟩ := sole_large_c a b r c hs j hj
    unfold rootsD
    simp only [Nat.zero_mul,zero_add,hc]
    exact choose2_D_cap r hr
  · have hc : ∀ j,c j≤r-1 := fun j => by have := hc' j; have hne : c j≠r := fun h => he ⟨j,h⟩; omega
    have hfall := all_parts_falling_cap a b r c (by omega) hs (by omega) (by omega) hc
    unfold rootsD
    have hchoose : (∑ i,(c i).choose 2)≤∑ i,c i*(c i-1) := Finset.sum_le_sum (fun i _ => choose2_le_falling (c i))
    omega
theorem C_gap (a b r : ℕ) (c : I→ℕ) (hr : 2≤r)
    (hs : a+b+∑ i,c i=r) (ha : a≠r) (hb : b≠r) :
    rootsC a b c+(2*r-2)≤r*r := by
  have h := C_root_cap a b r c hr hs ha hb
  have hh : (r-1)*(r-1)+1+(2*r-2)=r*r := by
    zify [show 1≤r by omega,show 2≤2*r by omega]
    ring
  omega
theorem B_gap (a b r : ℕ) (c : I→ℕ) (hr : 2≤r)
    (hs : a+b+∑ i,c i=r) (ha : a≠r) (hb : b≠r) :
    rootsB a b c+(2*r-1)≤r*r := by
  have h := B_root_cap a b r c hr hs ha hb
  have hh : (r-1)*(r-1)+(2*r-1)=r*r := by
    zify [show 1≤r by omega,show 1≤2*r by omega]
    ring
  omega
theorem D_gap (a b r : ℕ) (c : I→ℕ) (hr : 4≤r)
    (hs : a+b+∑ i,c i=r) (ha : a≠r) (hb : b≠r) :
    rootsD a b c+(2*r-2)≤r*(r-1) := by
  have h := D_root_cap a b r c hr hs ha hb
  have hh : (r-1)*(r-2)+(2*r-2)=r*(r-1) := by
    zify [show 1≤r by omega,show 2≤r by omega,show 2≤2*r by omega]
    ring
  omega
theorem B_exception_gap (a r : ℕ) (c : I→ℕ) (hs : a+r+∑ i,c i=r) :
    rootsB a r c+r=r*r := by
  have ha : a=0 := by omega
  have hc : ∑ i,c i=0 := by omega
  have hc0 : ∀ i,c i=0 := fun i =>
    (Finset.sum_eq_zero_iff_of_nonneg (fun _ _ => Nat.zero_le _)).mp hc i (Finset.mem_univ i)
  unfold rootsB
  simp [ha,hc0,falling_add]
theorem C2_exception (c : I→ℕ) (hs : 1+1+∑ i,c i=2) : rootsC 1 1 c=2 := by
  have hc : ∑ i,c i=0 := by omega
  have hc0 : ∀ i,c i=0 := fun i =>
    (Finset.sum_eq_zero_iff_of_nonneg (fun _ _ => Nat.zero_le _)).mp hc i (Finset.mem_univ i)
  simp [rootsC,hc0]
theorem C2_ordinary (a b : ℕ) (c : I→ℕ) (hs : a+b+∑ i,c i=2)
    (ha : a≠2) (hb : b≠2) (hex : ¬(a=1 ∧ b=1)) :
    rootsC a b c≤1 := by
  obtain ⟨ha',hb',hc'⟩ := all_parts_le_total a b 2 c hs
  by_cases he : ∃ j,c j=2
  · obtain ⟨j,hj⟩ := he
    obtain ⟨rfl,rfl,hc⟩ := sole_large_c a b 2 c hs j hj
    simp [rootsC,hc]
  · have hc : ∀ j,c j≤1 := fun j => by have := hc' j; have hne : c j≠2 := fun h => he ⟨j,h⟩; omega
    have hchoose : ∀ i,(c i).choose 2=0 := by
      intro i
      have := hc i
      interval_cases (c i) <;> decide
    unfold rootsC
    simp [hchoose]
    interval_cases a <;> interval_cases b <;> simp_all
end Parts
theorem ratio_bound (q : ℕ) (hq : 1≤q) (e gap N : ℕ) (he : e+gap≤N) :
    (q:ℚ)^e/(q:ℚ)^N≤1/(q:ℚ)^gap := by
  have hq1 : (1:ℚ)≤q := by exact_mod_cast hq
  have hq0 : (0:ℚ)<q := by linarith
  apply (div_le_div_iff₀ (by positivity) (by positivity)).mpr
  rw [← pow_add,one_mul]
  exact pow_le_pow_right₀ hq1 he
theorem class_ratio_bound {A : Type*} (S : Finset A) (e : A→ℕ)
    (q d rank gap N : ℕ) (hq : 1≤q) (hgap : rank≤gap)
    (hcount : S.card≤d*q^rank) (he : ∀ i∈S,e i+gap≤N) :
    (∑ i∈S,(q:ℚ)^(e i)/(q:ℚ)^N)≤(d:ℚ)/(q:ℚ)^(gap-rank) := by
  have hq0 : (0:ℚ)<q := by exact_mod_cast (show 0<q by omega)
  calc
    _ ≤ ∑ _i∈S,1/(q:ℚ)^gap := Finset.sum_le_sum (fun i hi => ratio_bound q hq (e i) gap N (he i hi))
    _ = (S.card:ℚ)*(1/(q:ℚ)^gap) := by simp
    _ ≤ ((d:ℚ)*(q:ℚ)^rank)*(1/(q:ℚ)^gap) := mul_le_mul_of_nonneg_right (by exact_mod_cast hcount) (by positivity)
    _ = _ := by
      rw [show gap=rank+(gap-rank) by omega,pow_add]
      field_simp
      rw [show rank+(gap-rank)-rank=gap-rank by omega]
theorem ratio_q3 (q d k : ℕ) (hq : 3≤q) (hk : 1≤k) :
    (d:ℚ)/(q:ℚ)^k≤(d:ℚ)/3 := by
  have hq' : (3:ℚ)≤q := by exact_mod_cast hq
  have hp := pow_le_pow_right₀ (show (1:ℚ)≤q by linarith) hk
  rw [pow_one] at hp
  exact div_le_div_of_nonneg_left (by positivity) (by norm_num) (hq'.trans hp)
theorem ratio_q3_square (q d k : ℕ) (hq : 3≤q) (hk : 2≤k) :
    (d:ℚ)/(q:ℚ)^k≤(d:ℚ)/9 := by
  have hq' : (3:ℚ)≤q := by exact_mod_cast hq
  have hp := pow_le_pow_right₀ (show (1:ℚ)≤q by linarith) hk
  have hp' : (9:ℚ)≤(q:ℚ)^2 := by nlinarith
  exact div_le_div_of_nonneg_left (by positivity) (by norm_num) (hp'.trans hp)
theorem C_large_class_bound {A I : Type*} [Fintype I] (S : Finset A)
    (a b : A→ℕ) (c : A→I→ℕ) (q r : ℕ)
    (hq : 3≤q) (hr : 3≤r) (hcount : S.card≤2*q^r)
    (hs : ∀ j∈S,a j+b j+∑ i,c j i=r)
    (ha : ∀ j∈S,a j≠r) (hb : ∀ j∈S,b j≠r) :
    (∑ j∈S,(q:ℚ)^(rootsC (a j) (b j) (c j))/(q:ℚ)^(r*r))≤2/3 := by
  have h := class_ratio_bound S (fun j => rootsC (a j) (b j) (c j)) q 2 r (2*r-2) (r*r)
    (by omega) (by omega) hcount (fun j hj => C_gap (a j) (b j) r (c j) (by omega) (hs j hj) (ha j hj) (hb j hj))
  exact h.trans (ratio_q3 q 2 _ hq (by omega))
theorem D_class_bound {A I : Type*} [Fintype I] (S : Finset A)
    (a b : A→ℕ) (c : A→I→ℕ) (q r : ℕ)
    (hq : 3≤q) (hr : 4≤r) (hcount : S.card≤4*q^r)
    (hs : ∀ j∈S,a j+b j+∑ i,c j i=r)
    (ha : ∀ j∈S,a j≠r) (hb : ∀ j∈S,b j≠r) :
    (∑ j∈S,(q:ℚ)^(rootsD (a j) (b j) (c j))/(q:ℚ)^(r*(r-1)))≤4/9 := by
  have h := class_ratio_bound S (fun j => rootsD (a j) (b j) (c j)) q 4 r (2*r-2) (r*(r-1))
    (by omega) (by omega) hcount (fun j hj => D_gap (a j) (b j) r (c j) hr (hs j hj) (ha j hj) (hb j hj))
  exact h.trans (ratio_q3_square q 4 _ hq (by omega))
theorem B_exceptional_class_bound {A I : Type*} [Fintype I] (E S : Finset A)
    (a b : A→ℕ) (c : A→I→ℕ) (q r : ℕ)
    (hq : 3≤q) (hr : 2≤r) (hE : E.card≤2) (hS : S.card≤2*q^r)
    (hse : ∀ j∈E,a j+r+∑ i,c j i=r) (hbe : ∀ j∈E,b j=r)
    (hs : ∀ j∈S,a j+b j+∑ i,c j i=r)
    (ha : ∀ j∈S,a j≠r) (hb : ∀ j∈S,b j≠r) :
    (∑ j∈E,(q:ℚ)^(rootsB (a j) (b j) (c j))/(q:ℚ)^(r*r))+
    (∑ j∈S,(q:ℚ)^(rootsB (a j) (b j) (c j))/(q:ℚ)^(r*r))≤8/9 := by
  have he := class_ratio_bound E (fun j => rootsB (a j) (b j) (c j)) q 2 0 r (r*r)
    (by omega) (by omega) (by simpa using hE) (fun j hj => by dsimp only; rw [hbe j hj]; exact (B_exception_gap (a j) r (c j) (hse j hj)).le)
  have hs' := class_ratio_bound S (fun j => rootsB (a j) (b j) (c j)) q 2 r (2*r-1) (r*r)
    (by omega) (by omega) hS (fun j hj => B_gap (a j) (b j) r (c j) hr (hs j hj) (ha j hj) (hb j hj))
  have he' := he.trans (ratio_q3_square q 2 _ hq (by omega))
  have hs'' := hs'.trans (ratio_q3 q 2 _ hq (by omega))
  linarith
theorem C2_exceptional_class_bound {A I : Type*} [Fintype I] (E S : Finset A)
    (a b : A→ℕ) (c : A→I→ℕ) (q : ℕ)
    (hq : 3≤q) (hE : E.card≤2) (hS : S.card≤2*q^2)
    (hse : ∀ j∈E,1+1+∑ i,c j i=2) (hae : ∀ j∈E,a j=1) (hbe : ∀ j∈E,b j=1)
    (hs : ∀ j∈S,a j+b j+∑ i,c j i=2)
    (ha : ∀ j∈S,a j≠2) (hb : ∀ j∈S,b j≠2) (hex : ∀ j∈S,¬(a j=1 ∧ b j=1)) :
    (∑ j∈E,(q:ℚ)^(rootsC (a j) (b j) (c j))/(q:ℚ)^4)+
    (∑ j∈S,(q:ℚ)^(rootsC (a j) (b j) (c j))/(q:ℚ)^4)≤8/9 := by
  have he := class_ratio_bound E (fun j => rootsC (a j) (b j) (c j)) q 2 0 2 4
    (by omega) (by omega) (by simpa using hE) (fun j hj => by dsimp only; rw [hae j hj,hbe j hj,C2_exception (c j) (hse j hj)])
  have hs' := class_ratio_bound S (fun j => rootsC (a j) (b j) (c j)) q 2 2 3 4
    (by omega) (by omega) hS (fun j hj => by dsimp only; have := C2_ordinary (a j) (b j) (c j) (hs j hj) (ha j hj) (hb j hj) (hex j hj); omega)
  have he' := he.trans (ratio_q3_square q 2 _ hq (by omega))
  have hs'' := hs'.trans (ratio_q3 q 2 _ hq (by omega))
  linarith
inductive ADE where
  | A : ℕ→ADE
  | D : ℕ→ADE
  | E6
  | E7
  | E8
deriving DecidableEq
def rank : ADE→ℕ
  | .A n => n
  | .D n => n
  | .E6 => 6
  | .E7 => 7
  | .E8 => 8
def positiveRoots : ADE→ℕ
  | .A n => n*(n+1)/2
  | .D n => n*(n-1)
  | .E6 => 36
  | .E7 => 63
  | .E8 => 120
def E6Allowed : ADE→Prop
  | .A n => 1≤n ∧ n≤6
  | .D n => 4≤n ∧ n≤5
  | _ => False
def E7Allowed : ADE→Prop
  | .A n => 1≤n ∧ n≤7
  | .D n => 4≤n ∧ n≤7
  | .E6 => True
  | _ => False
theorem E6_det_obstruction (i : ℕ) : 3*i*i≠4 := by
  intro h
  have hdiv : 3∣4 := ⟨i*i,by rw [← h]; ring⟩
  exact (by decide : ¬3∣4) hdiv
theorem E6_component_small (a : ADE) (ha : E6Allowed a) (hr : rank a≤1) :
    positiveRoots a≤rank a := by
  cases a <;> simp [E6Allowed,rank,positiveRoots] at *
  · interval_cases ‹ℕ› <;> decide
  · omega
theorem E6_component_ratio (a : ADE) (ha : E6Allowed a) (hne : a≠.D 5) :
    2*positiveRoots a≤7*rank a := by
  cases a with
  | A n =>
    simp only [E6Allowed] at ha
    change 2*(n*(n+1)/2)≤7*n
    have hh := Nat.div_mul_le_self (n*(n+1)) 2
    have h := Nat.mul_le_mul_left n (show n+1≤7 by omega)
    omega
  | D n =>
    simp only [E6Allowed] at ha
    have he : n≠5 := fun h => hne (congrArg ADE.D h)
    have hn : n=4 := by omega
    subst n
    decide
  | E6 | E7 | E8 => simp [E6Allowed] at ha
theorem E6_components {I : Type*} (S : Finset I) (a : I→ADE)
    (hallowed : ∀ i∈S,E6Allowed (a i)) (hr : ∑ i∈S,rank (a i)≤6) :
    ∑ i∈S,positiveRoots (a i)≤21 := by
  classical
  by_cases he : ∃ j∈S,a j=.D 5
  · obtain ⟨j,hj,he⟩ := he
    have hrj : rank (a j)=5 := by rw [he]; rfl
    have hpj : positiveRoots (a j)=20 := by rw [he]; rfl
    have hrs := Finset.sum_erase_add S (fun i => rank (a i)) hj
    dsimp only at hrs
    rw [hrj] at hrs
    have hrest : ∑ i∈S.erase j,rank (a i)≤1 := by omega
    have hsmall : ∀ i∈S.erase j,rank (a i)≤1 := by
      intro i hi
      have hh := Finset.single_le_sum (s:=S.erase j) (f:=fun i => rank (a i)) (fun _ _ => Nat.zero_le _) hi
      change rank (a i)≤∑ i∈S.erase j,rank (a i) at hh
      omega
    have hp := Finset.sum_le_sum (s:=S.erase j) (fun i hi =>
      E6_component_small (a i) (hallowed i (Finset.mem_erase.mp hi).2) (hsmall i hi))
    have hps := Finset.sum_erase_add S (fun i => positiveRoots (a i)) hj
    dsimp only at hps
    rw [hpj] at hps
    omega
  · have hsum : ∑ i∈S,2*positiveRoots (a i)≤∑ i∈S,7*rank (a i) :=
      Finset.sum_le_sum (fun i hi => E6_component_ratio (a i) (hallowed i hi) (fun h => he ⟨i,hi,h⟩))
    rw [← Finset.mul_sum,← Finset.mul_sum] at hsum
    omega
theorem E7_component_ratio (a : ADE) (ha : E7Allowed a) :
    positiveRoots a≤6*rank a := by
  cases a with
  | A n =>
    simp only [E7Allowed] at ha
    change n*(n+1)/2≤6*n
    have hh := Nat.div_le_self (n*(n+1)) 2
    have h : n*(n+1)≤(6*n)*2 := by
      have := Nat.mul_le_mul_left n (show n+1≤12 by omega)
      nlinarith
    omega
  | D n =>
    simp only [E7Allowed] at ha
    unfold rank positiveRoots
    have hh := Nat.mul_le_mul_left n (show n-1≤6 by omega)
    simpa [Nat.mul_comm] using hh
  | E6 => decide
  | E7 | E8 => simp [E7Allowed] at ha
theorem E7_components {I : Type*} (S : Finset I) (a : I→ADE)
    (hallowed : ∀ i∈S,E7Allowed (a i)) (hr : ∑ i∈S,rank (a i)≤7) :
    ∑ i∈S,positiveRoots (a i)≤42 := by
  have hsum : ∑ i∈S,positiveRoots (a i)≤∑ i∈S,6*rank (a i) :=
    Finset.sum_le_sum (fun i hi => E7_component_ratio (a i) (hallowed i hi))
  rw [← Finset.mul_sum] at hsum
  omega
theorem ratio_q2 (q d k : ℕ) (hq : 2≤q) :
    (d:ℚ)/(q:ℚ)^k≤(d:ℚ)/(2:ℚ)^k := by
  have hq' : (2:ℚ)≤q := by exact_mod_cast hq
  exact div_le_div_of_nonneg_left (by positivity) (by positivity) (pow_le_pow_left₀ (by norm_num) hq' k)
theorem E6_class_bound {A I : Type*} (C : Finset A) (S : A→Finset I) (a : A→I→ADE) (q : ℕ)
    (hq : 2≤q) (hcount : C.card≤3*q^6)
    (hallowed : ∀ j∈C,∀ i∈S j,E6Allowed (a j i))
    (hr : ∀ j∈C,∑ i∈S j,rank (a j i)≤6) :
    (∑ j∈C,(q:ℚ)^(∑ i∈S j,positiveRoots (a j i))/(q:ℚ)^36)≤3/512 := by
  have h := class_ratio_bound C (fun j => ∑ i∈S j,positiveRoots (a j i)) q 3 6 15 36
    (by omega) (by decide) hcount (fun j hj => by dsimp only; have := E6_components (S j) (a j) (hallowed j hj) (hr j hj); omega)
  exact h.trans (by simpa using ratio_q2 q 3 9 hq)
theorem E7_class_bound {A I : Type*} (C : Finset A) (S : A→Finset I) (a : A→I→ADE) (q : ℕ)
    (hq : 2≤q) (hcount : C.card≤2*q^7)
    (hallowed : ∀ j∈C,∀ i∈S j,E7Allowed (a j i))
    (hr : ∀ j∈C,∑ i∈S j,rank (a j i)≤7) :
    (∑ j∈C,(q:ℚ)^(∑ i∈S j,positiveRoots (a j i))/(q:ℚ)^63)≤2/16384 := by
  have h := class_ratio_bound C (fun j => ∑ i∈S j,positiveRoots (a j i)) q 2 7 21 63
    (by omega) (by decide) hcount (fun j hj => by dsimp only; have := E7_components (S j) (a j) (hallowed j hj) (hr j hj); omega)
  exact h.trans (by simpa using ratio_q2 q 2 14 hq)
theorem A6_small_weight (w3 w33 w5 : ℝ) (h3 : |w3|≤4) (h33 : |w33|≤4) (h5 : |w5|≤1) :
    0<16+w3+w33+2*w5 := by
  linarith [(abs_le.mp h3).1,(abs_le.mp h33).1,(abs_le.mp h5).1]
theorem Tits_small_weight {A : Type*} (S : Finset A) (w : A→ℝ)
    (hS : S.card≤18) (h : ∀ a∈S,(w a)^2≤11232) :
    0<2048+∑ a∈S,w a := by
  have h106 : ∀ a∈S,-106≤w a := by
    intro a ha
    by_contra! hbad
    have hh := mul_nonneg (show 0≤-106-w a by linarith) (show 0≤106-w a by linarith)
    nlinarith [h a ha]
  have hsum : -(S.card:ℝ)*106≤∑ a∈S,w a := by
    calc
      _ = ∑ _a∈S,(-106:ℝ) := by simp
      _ ≤ _ := Finset.sum_le_sum h106
  have hcard : (S.card:ℝ)≤18 := by exact_mod_cast hS
  linarith
end InnerDiagonal

#print axioms InnerDiagonal.falling_add
#print axioms InnerDiagonal.choose2_le_falling
#print axioms InnerDiagonal.choose2_plus_le_square
#print axioms InnerDiagonal.choose2_le_square
#print axioms InnerDiagonal.choose2_B_cap
#print axioms InnerDiagonal.choose2_D_cap
#print axioms InnerDiagonal.squares_small
#print axioms InnerDiagonal.squares_cap
#print axioms InnerDiagonal.falling_cap
#print axioms InnerDiagonal.parts_sum
#print axioms InnerDiagonal.parts_cap
#print axioms InnerDiagonal.all_parts_square_cap
#print axioms InnerDiagonal.all_parts_falling_cap
#print axioms InnerDiagonal.all_parts_le_total
#print axioms InnerDiagonal.sole_large_c
#print axioms InnerDiagonal.C_root_cap
#print axioms InnerDiagonal.B_root_cap
#print axioms InnerDiagonal.D_root_cap
#print axioms InnerDiagonal.C_gap
#print axioms InnerDiagonal.B_gap
#print axioms InnerDiagonal.D_gap
#print axioms InnerDiagonal.B_exception_gap
#print axioms InnerDiagonal.C2_exception
#print axioms InnerDiagonal.C2_ordinary
#print axioms InnerDiagonal.ratio_bound
#print axioms InnerDiagonal.class_ratio_bound
#print axioms InnerDiagonal.ratio_q3
#print axioms InnerDiagonal.ratio_q3_square
#print axioms InnerDiagonal.C_large_class_bound
#print axioms InnerDiagonal.D_class_bound
#print axioms InnerDiagonal.B_exceptional_class_bound
#print axioms InnerDiagonal.C2_exceptional_class_bound
#print axioms InnerDiagonal.E6_det_obstruction
#print axioms InnerDiagonal.E6_component_small
#print axioms InnerDiagonal.E6_component_ratio
#print axioms InnerDiagonal.E6_components
#print axioms InnerDiagonal.E7_component_ratio
#print axioms InnerDiagonal.E7_components
#print axioms InnerDiagonal.ratio_q2
#print axioms InnerDiagonal.E6_class_bound
#print axioms InnerDiagonal.E7_class_bound
#print axioms InnerDiagonal.A6_small_weight
#print axioms InnerDiagonal.Tits_small_weight
