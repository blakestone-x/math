import Mathlib.Tactic
open scoped BigOperators
namespace ThickenedStar
noncomputable section
variable {I:Type*} [DecidableEq I]
def energy (w:I→ℝ) (S:Finset I) : ℝ := ∑i∈S,w i
def valid (R A:Finset I) (w:I→ℝ) (S:Finset I) : Prop :=
  S⊆A ∧ energy w S≤energy w (R\S)
def mismatches (R A:Finset I) (w:I→ℝ) : Finset (Finset I) := by
  classical exact R.powerset.filter (valid R A w)
def states (R A:Finset I) (w:I→ℝ) : Finset (Bool×Finset I) :=
  Finset.univ ×ˢ mismatches R A w
theorem state_count (R A:Finset I) (w:I→ℝ) : (states R A w).card=2*(mismatches R A w).card := by
  simp [states]
theorem energy_complement (w:I→ℝ) {R S:Finset I} (hs:S⊆R) :
    energy w (R\S)+energy w S=energy w R := Finset.sum_sdiff hs
theorem valid_iff_half (R A:Finset I) (w:I→ℝ) {S:Finset I} (hs:S⊆R) :
    valid R A w S ↔ S⊆A ∧ 2*energy w S≤energy w R := by
  unfold valid
  have h:=energy_complement w hs
  constructor
  · rintro ⟨h1,h2⟩
    exact ⟨h1,by linarith⟩
  · rintro ⟨h1,h2⟩
    exact ⟨h1,by linarith⟩
theorem mismatch_subset (R A:Finset I) (w:I→ℝ) (hA:A⊆R) :
    mismatches R A w=A.powerset.filter (fun S=>2*energy w S≤energy w R) := by
  classical
  ext S
  simp only [mismatches,Finset.mem_filter,Finset.mem_powerset]
  constructor
  · rintro ⟨hs,hv⟩
    exact (valid_iff_half R A w hs).mp hv
  · intro hv
    have hs:=hv.1.trans hA
    exact ⟨hs,(valid_iff_half R A w hs).mpr hv⟩
theorem complement_half_count (A:Finset I) (w:I→ℝ)
    (hnt:∀S⊆A,2*energy w S≠energy w A) :
    2*(A.powerset.filter (fun S=>2*energy w S≤energy w A)).card=2^A.card := by
  classical
  let good:=A.powerset.filter (fun S=>2*energy w S≤energy w A)
  let bad:=A.powerset.filter (fun S=>¬2*energy w S≤energy w A)
  have hcard:good.card=bad.card := by
    apply Finset.card_bij' (fun S _=>A\S) (fun S _=>A\S)
    · intro S hs
      simp only [good,Finset.mem_filter,Finset.mem_powerset] at hs
      simp only [bad,Finset.mem_filter,Finset.mem_powerset]
      refine ⟨Finset.sdiff_subset,?_⟩
      have he:=energy_complement w hs.1
      have hne:=hnt S hs.1
      intro h
      apply hne
      linarith [hs.2]
    · intro S hs
      simp only [bad,Finset.mem_filter,Finset.mem_powerset] at hs
      simp only [good,Finset.mem_filter,Finset.mem_powerset]
      refine ⟨Finset.sdiff_subset,?_⟩
      have he:=energy_complement w hs.1
      linarith [lt_of_not_ge hs.2]
    · intro S hs
      exact Finset.sdiff_sdiff_eq_self ((Finset.mem_powerset.mp (Finset.mem_filter.mp hs).1))
    · intro S hs
      exact Finset.sdiff_sdiff_eq_self ((Finset.mem_powerset.mp (Finset.mem_filter.mp hs).1))
  have hh:=Finset.card_filter_add_card_filter_not (s:=A.powerset) (fun S=>2*energy w S≤energy w A)
  change good.card+bad.card=A.powerset.card at hh
  rw [Finset.card_powerset,←hcard] at hh
  change 2*good.card=2^A.card
  omega
theorem zero_unattained_count (R A:Finset I) (w:I→ℝ) (hA:A⊆R)
    (hz:∀i∈R\A,w i=0) (hnt:∀S⊆A,2*energy w S≠energy w A) :
    (states R A w).card=2^A.card := by
  have he:energy w R=energy w A := by
    have hh:=energy_complement w hA
    have h0:energy w (R\A)=0 := Finset.sum_eq_zero hz
    linarith
  rw [state_count,mismatch_subset R A w hA,he]
  exact complement_half_count A w hnt
theorem no_attained_count (R:Finset I) (w:I→ℝ) (hw:0≤energy w R) :
    (states R ∅ w).card=2 := by
  rw [state_count,mismatch_subset R ∅ w (Finset.empty_subset _)]
  simp only [Finset.powerset_empty]
  have h0:2*energy w (∅:Finset I)≤energy w R := by simpa [energy] using hw
  rw [Finset.filter_eq_self.mpr (fun S hS=>by have he:=Finset.mem_singleton.mp hS; subst S; exact h0)]
  simp
theorem all_attained_count (R:Finset I) (w:I→ℝ)
    (hnt:∀S⊆R,2*energy w S≠energy w R) :
    (states R R w).card=2^R.card := by
  exact zero_unattained_count R R w (Finset.Subset.refl _) (by simp) hnt
def binarySum (S:Finset Nat) : Nat := ∑i∈S,2^i
theorem binary_total (r:Nat) : binarySum (Finset.range r)+1=2^r := by
  induction r with
  | zero=>simp [binarySum]
  | succ r ih=>unfold binarySum at *; rw [Finset.sum_range_succ,pow_succ]; omega
theorem binary_lt {r:Nat} {S:Finset Nat} (hs:S⊆Finset.range r) :
    binarySum S<2^r := by
  have h:=Finset.sum_le_sum_of_subset_of_nonneg hs (fun i hi hn=>Nat.zero_le (2^i))
  have hh:=binary_total r
  change binarySum S≤binarySum (Finset.range r) at h
  omega
theorem binary_erase {r:Nat} {S:Finset Nat} (hr:r∈S) :
    binarySum S=binarySum (S.erase r)+2^r := by
  unfold binarySum
  symm
  exact Finset.sum_erase_add _ _ hr
theorem erase_range_subset {r:Nat} {S:Finset Nat} (hs:S⊆Finset.range (r+1)) :
    S.erase r⊆Finset.range r := by
  intro i hi
  have h1:=Finset.mem_erase.mp hi
  have h2:=Finset.mem_range.mp (hs h1.2)
  exact Finset.mem_range.mpr (by omega)
theorem binary_injective (r:Nat) :
    Set.InjOn binarySum (↑((Finset.range r).powerset):Set (Finset Nat)) := by
  intro S hs T ht he
  have hs':S⊆Finset.range r := Finset.mem_powerset.mp hs
  have ht':T⊆Finset.range r := Finset.mem_powerset.mp ht
  clear hs ht
  induction r generalizing S T with
  | zero=>
    have h1:S=∅ := by simpa using hs'
    have h2:T=∅ := by simpa using ht'
    rw [h1,h2]
  | succ r ih=>
    have hs0:=erase_range_subset hs'
    have ht0:=erase_range_subset ht'
    have hsl:=binary_lt hs0
    have htl:=binary_lt ht0
    by_cases hs:r∈S <;> by_cases ht:r∈T
    · have h1:=binary_erase hs
      have h2:=binary_erase ht
      have hh:binarySum (S.erase r)=binarySum (T.erase r) := by omega
      have hEq:=ih hh hs0 ht0
      rw [←Finset.insert_erase hs,←Finset.insert_erase ht,hEq]
    · have h1:=binary_erase hs
      have h2:T.erase r=T := Finset.erase_eq_of_notMem ht
      rw [h2] at htl
      omega
    · have h1:=binary_erase ht
      have h2:S.erase r=S := Finset.erase_eq_of_notMem hs
      rw [h2] at hsl
      omega
    · have hs0':S⊆Finset.range r := by simpa [Finset.erase_eq_of_notMem hs] using hs0
      have ht0':T⊆Finset.range r := by simpa [Finset.erase_eq_of_notMem ht] using ht0
      exact ih he hs0' ht0'
theorem binary_image (r:Nat) :
    ((Finset.range r).powerset.image binarySum)=Finset.range (2^r) := by
  apply Finset.eq_of_subset_of_card_le
  · intro n hn
    obtain ⟨S,hs,rfl⟩:=Finset.mem_image.mp hn
    exact Finset.mem_range.mpr (binary_lt (Finset.mem_powerset.mp hs))
  · rw [Finset.card_range,Finset.card_image_iff.mpr (binary_injective r),Finset.card_powerset,Finset.card_range]
theorem binary_initial_count (r N:Nat) (hN:N≤2^r) :
    (((Finset.range r).powerset.filter (fun S=>binarySum S<N))).card=N := by
  let P:Finset (Finset Nat):=(Finset.range r).powerset.filter (fun S=>binarySum S<N)
  have hi:P.image binarySum=Finset.range N := by
    ext n
    constructor
    · intro hn
      obtain ⟨S,hs,rfl⟩:=Finset.mem_image.mp hn
      exact Finset.mem_range.mpr (Finset.mem_filter.mp hs).2
    · intro hn
      have h: n∈Finset.range (2^r) := Finset.mem_range.mpr ((Finset.mem_range.mp hn).trans_le hN)
      rw [←binary_image] at h
      obtain ⟨S,hs,he⟩:=Finset.mem_image.mp h
      exact Finset.mem_image.mpr ⟨S,Finset.mem_filter.mpr ⟨hs,by simpa [he] using (Finset.mem_range.mp hn)⟩,he⟩
  have hinj:Set.InjOn binarySum (↑P:Set (Finset Nat)) := by
    intro S hs T ht he
    exact binary_injective r (Finset.mem_filter.mp hs).1 (Finset.mem_filter.mp ht).1 he
  have hc:=congrArg Finset.card hi
  rw [Finset.card_image_iff.mpr hinj,Finset.card_range] at hc
  exact hc
theorem binary_energy_cast (S:Finset Nat) (ε:ℝ) :
    energy (fun i=>ε*(2:ℝ)^i) S=ε*(binarySum S:ℝ) := by
  unfold energy binarySum
  rw [Nat.cast_sum,Finset.mul_sum]
  push_cast
  rfl
theorem uniform_binary_error {r:Nat} (hr:0<r) (w:Nat→ℝ) {ε:ℝ} (he:0<ε)
    (hw:∀ i<r,|w i-ε*(2:ℝ)^i|≤ε/(8*r)) {S:Finset Nat} (hs:S⊆Finset.range r) :
    |energy w S-ε*(binarySum S:ℝ)|≤ε/8 := by
  rw [←binary_energy_cast]
  unfold energy
  rw [←Finset.sum_sub_distrib]
  calc |∑i∈S,(w i-ε*(2:ℝ)^i)|≤∑i∈S,|w i-ε*(2:ℝ)^i| := Finset.abs_sum_le_sum_abs _ _
    _≤∑_i∈S,ε/(8*r) := Finset.sum_le_sum (fun i hi=>hw i (Finset.mem_range.mp (hs hi)))
    _≤ε/8 := by
      rw [Finset.sum_const,nsmul_eq_mul]
      have hcard:S.card≤r := by simpa using Finset.card_le_card hs
      have hcard':(S.card:ℝ)≤r := by exact_mod_cast hcard
      have hpos:0<(r:ℝ) := by exact_mod_cast hr
      have h1:0≤ε/(8*r) := by positivity
      calc (S.card:ℝ)*(ε/(8*r))≤r*(ε/(8*r)) := mul_le_mul_of_nonneg_right hcard' h1
        _=ε/8 := by field_simp
theorem robust_threshold {r N:Nat} (hr:0<r) (w:Nat→ℝ) {ε:ℝ} (he:0<ε)
    (hw:∀ i<r,|w i-ε*(2:ℝ)^i|≤ε/(8*r))
    (hb:w r=ε*(2*(N:ℝ)-(2:ℝ)^r)) {S:Finset Nat} (hs:S⊆Finset.range r) :
    2*energy w S≤energy w (Finset.range (r+1)) ↔ binarySum S<N := by
  have h0:=abs_le.mp (uniform_binary_error hr w he hw hs)
  have h1:=abs_le.mp (uniform_binary_error hr w he hw (Finset.Subset.refl (Finset.range r)))
  have htotal : (binarySum (Finset.range r):ℝ)+1=(2:ℝ)^r := by exact_mod_cast binary_total r
  have hsum:energy w (Finset.range (r+1))=energy w (Finset.range r)+w r := Finset.sum_range_succ _ _
  rw [hsum,hb]
  constructor
  · intro h
    by_contra! hn
    have hn':(N:ℝ)≤binarySum S := by exact_mod_cast hn
    nlinarith [mul_le_mul_of_nonneg_left hn' he.le]
  · intro h
    have hN:binarySum S+1≤N := h
    have hN':(binarySum S:ℝ)+1≤N := by exact_mod_cast hN
    nlinarith [mul_le_mul_of_nonneg_left hN' he.le]
theorem robust_count {r N:Nat} (hr:0<r) (hN:N≤2^r) (w:Nat→ℝ) {ε:ℝ} (he:0<ε)
    (hw:∀ i<r,|w i-ε*(2:ℝ)^i|≤ε/(8*r)) (hb:w r=ε*(2*(N:ℝ)-(2:ℝ)^r)) :
    (states (Finset.range (r+1)) (Finset.range r) w).card=2*N := by
  rw [state_count,mismatch_subset _ _ _ (Finset.range_mono (by omega : r≤r+1))]
  have hset:((Finset.range r).powerset.filter (fun S=>2*energy w S≤energy w (Finset.range (r+1))))=
      ((Finset.range r).powerset.filter (fun S=>binarySum S<N)) := by
    ext S
    simp only [Finset.mem_filter,Finset.mem_powerset]
    exact and_congr_right (fun h=>robust_threshold hr w he hw hb h)
  rw [hset,binary_initial_count r N hN]
theorem positive_binary_weights {r N:Nat} (hr:0<r) (hN:2^r<2*N) (hN2:N≤2^r) :
    ∃ ε:ℝ,0<ε ∧ 0<ε*(2*(N:ℝ)-(2:ℝ)^r) ∧ ε*(2*(N:ℝ)-(2:ℝ)^r)≤1/4 ∧
      ∀w:Nat→ℝ,(∀ i<r,|w i-ε*(2:ℝ)^i|≤ε/(8*r)) →
      w r=ε*(2*(N:ℝ)-(2:ℝ)^r) →
      (states (Finset.range (r+1)) (Finset.range r) w).card=2*N := by
  let ε:ℝ:=1/(4*(2:ℝ)^r)
  have he:0<ε := by dsimp [ε]; positivity
  have hpos:0<2*(N:ℝ)-(2:ℝ)^r := by
    have h':(2:ℝ)^r<2*(N:ℝ) := by exact_mod_cast hN
    linarith
  have hN':(N:ℝ)≤(2:ℝ)^r := by exact_mod_cast hN2
  refine ⟨ε,he,mul_pos he hpos,?_,fun w hw hb=>robust_count hr hN2 w he hw hb⟩
  have hle:2*(N:ℝ)-(2:ℝ)^r≤(2:ℝ)^r := by linarith
  calc ε*(2*(N:ℝ)-(2:ℝ)^r)≤ε*(2:ℝ)^r := mul_le_mul_of_nonneg_left hle he.le
    _=1/4 := by dsimp [ε]; field_simp
theorem suitable_r {N:Nat} (hN:1<N) : ∃r:Nat,0<r∧2^r<2*N∧N≤2^r := by
  have h:∃r:Nat,N≤2^r := by
    obtain ⟨r,hr⟩:=pow_unbounded_of_one_lt N (by decide :1<(2:Nat))
    exact ⟨r,hr.le⟩
  let r:=Nat.find h
  have hr:N≤2^r := Nat.find_spec h
  have hr0:0<r := by
    by_contra! hh
    have he:r=0 := by omega
    rw [he,pow_zero] at hr
    omega
  refine ⟨r,hr0,?_,hr⟩
  have hpred:r-1<r := by omega
  have hbad:=Nat.find_min h hpred
  have hlt:2^(r-1)<N := lt_of_not_ge hbad
  have he:r=r-1+1 := by omega
  rw [he,pow_succ]
  omega
theorem every_even_count (N:Nat) (hN:0<N) :
    ∃ R A:Finset Nat,∃w:Nat→ℝ,A⊆R∧(∀i∈R,0<w i)∧(states R A w).card=2*N := by
  by_cases h:N=1
  · subst N
    refine ⟨{0},∅,fun _=>1,Finset.empty_subset _,by simp,?_⟩
    simpa using no_attained_count ({0}:Finset Nat) (fun _=>1) (by simp [energy])
  · obtain ⟨r,hr,hlt,hle⟩:=suitable_r (by omega :1<N)
    obtain ⟨ε,he,hpos,hupper,hrob⟩:=positive_binary_weights hr hlt hle
    let w:Nat→ℝ:=fun i=>if i=r then ε*(2*(N:ℝ)-(2:ℝ)^r) else ε*(2:ℝ)^i
    refine ⟨Finset.range (r+1),Finset.range r,w,Finset.range_mono (by omega),?_,?_⟩
    · intro i hi
      unfold w
      split
      · exact hpos
      · positivity
    · apply hrob w
      · intro i hi
        have hn:i≠r := by omega
        simp [w,hn]
        positivity
      · simp [w]
def endMismatch (R T:Finset I) (s:Bool) : Finset I := if s then R\T else T
def endValid (R A:Finset I) (w:I→ℝ) (s:Bool) (T:Finset I) : Prop :=
  T⊆R ∧ endMismatch R T s⊆A ∧ energy w (endMismatch R T s)≤energy w (endMismatch R T (!s))
def endStates (R A:Finset I) (w:I→ℝ) : Finset (Bool×Finset I) := by
  classical exact (Finset.univ ×ˢ R.powerset).filter (fun p=>endValid R A w p.1 p.2)
theorem end_complement (R T:Finset I) (s:Bool) (h:T⊆R) :
    endMismatch R T (!s)=R\endMismatch R T s := by
  cases s <;> simp [endMismatch,Finset.sdiff_sdiff_eq_self h]
theorem end_valid_iff (R A:Finset I) (w:I→ℝ) (s:Bool) (T:Finset I) :
    endValid R A w s T ↔ T⊆R∧valid R A w (endMismatch R T s) := by
  constructor
  · rintro ⟨h,hA,hcost⟩
    exact ⟨h,hA,by rwa [end_complement _ _ _ h] at hcost⟩
  · rintro ⟨h,hA,hcost⟩
    exact ⟨h,hA,by rwa [end_complement _ _ _ h]⟩
theorem mismatch_involution (R T:Finset I) (s:Bool) (h:T⊆R) :
    endMismatch R (endMismatch R T s) s=T := by
  cases s <;> simp [endMismatch,Finset.sdiff_sdiff_eq_self h]
theorem end_mismatch_subset (R T:Finset I) (s:Bool) (h:T⊆R) :
    endMismatch R T s⊆R := by
  cases s <;> simp [endMismatch,h,Finset.sdiff_subset]
theorem end_states_card (R A:Finset I) (w:I→ℝ) :
    (endStates R A w).card=(states R A w).card := by
  classical
  apply Finset.card_bij' (fun p _=>(p.1,endMismatch R p.2 p.1)) (fun p _=>(p.1,endMismatch R p.2 p.1))
  · intro p hp
    simp only [endStates,Finset.mem_filter,Finset.mem_product,Finset.mem_univ,true_and,Finset.mem_powerset] at hp
    simp only [states,mismatches,Finset.mem_product,Finset.mem_univ,true_and,Finset.mem_filter,Finset.mem_powerset]
    exact ⟨end_mismatch_subset _ _ _ hp.1,((end_valid_iff R A w p.1 p.2).mp hp.2).2⟩
  · intro p hp
    simp only [states,mismatches,Finset.mem_product,Finset.mem_univ,true_and,Finset.mem_filter,Finset.mem_powerset] at hp
    simp only [endStates,Finset.mem_filter,Finset.mem_product,Finset.mem_univ,true_and,Finset.mem_powerset,end_valid_iff]
    exact ⟨end_mismatch_subset _ _ _ hp.1,end_mismatch_subset _ _ _ hp.1,by rw [mismatch_involution _ _ _ hp.1]; exact hp.2⟩
  · intro p hp
    simp only [endStates,Finset.mem_filter,Finset.mem_product,Finset.mem_univ,true_and,Finset.mem_powerset] at hp
    exact Prod.ext rfl (mismatch_involution _ _ _ hp.1)
  · intro p hp
    simp only [states,mismatches,Finset.mem_product,Finset.mem_univ,true_and,Finset.mem_filter,Finset.mem_powerset] at hp
    exact Prod.ext rfl (mismatch_involution _ _ _ hp.1)
theorem no_two_orientation_ties (R A:Finset I) (w:I→ℝ)
    (hnt:∀S⊆R,2*energy w S≠energy w R) {T:Finset I}
    (hf:endValid R A w false T) (ht:endValid R A w true T) : False := by
  have h1:=hf.2.2
  have h2:=ht.2.2
  simp [endMismatch] at h1 h2
  have hh:=energy_complement w hf.1
  exact (hnt T hf.1) (by linarith)
theorem end_every_even_count (N:Nat) (hN:0<N) :
    ∃ R A:Finset Nat,∃w:Nat→ℝ,A⊆R∧(∀i∈R,0<w i)∧(endStates R A w).card=2*N := by
  obtain ⟨R,A,w,hA,hw,hc⟩:=every_even_count N hN
  exact ⟨R,A,w,hA,hw,by rw [end_states_card,hc]⟩
theorem end_count_power (R A:Finset I) (w:I→ℝ) (hA:A⊆R)
    (hz:∀i∈R\A,w i=0)
    (hnt: A.Nonempty→∀S⊆A,2*energy w S≠energy w A) :
    (endStates R A w).card=2^max 1 A.card := by
  rw [end_states_card]
  by_cases h:A.Nonempty
  · rw [zero_unattained_count R A w hA hz (hnt h),max_eq_right (Finset.card_pos.mpr h)]
  · have he:A=∅ := Finset.not_nonempty_iff_eq_empty.mp h
    subst A
    have hzero:energy w R=0 := Finset.sum_eq_zero (by simpa using hz)
    rw [no_attained_count R w (by rw [hzero]),Finset.card_empty]
    decide
theorem end_robust_count {r N:Nat} (hr:0<r) (hN:N≤2^r) (w:Nat→ℝ) {ε:ℝ} (he:0<ε)
    (hw:∀ i<r,|w i-ε*(2:ℝ)^i|≤ε/(8*r)) (hb:w r=ε*(2*(N:ℝ)-(2:ℝ)^r)) :
    (endStates (Finset.range (r+1)) (Finset.range r) w).card=2*N := by
  rw [end_states_card,robust_count hr hN w he hw hb]
end
end ThickenedStar

#print axioms ThickenedStar.state_count
#print axioms ThickenedStar.energy_complement
#print axioms ThickenedStar.valid_iff_half
#print axioms ThickenedStar.mismatch_subset
#print axioms ThickenedStar.complement_half_count
#print axioms ThickenedStar.zero_unattained_count
#print axioms ThickenedStar.no_attained_count
#print axioms ThickenedStar.all_attained_count
#print axioms ThickenedStar.binary_total
#print axioms ThickenedStar.binary_lt
#print axioms ThickenedStar.binary_erase
#print axioms ThickenedStar.erase_range_subset
#print axioms ThickenedStar.binary_injective
#print axioms ThickenedStar.binary_image
#print axioms ThickenedStar.binary_initial_count
#print axioms ThickenedStar.binary_energy_cast
#print axioms ThickenedStar.uniform_binary_error
#print axioms ThickenedStar.robust_threshold
#print axioms ThickenedStar.robust_count
#print axioms ThickenedStar.positive_binary_weights
#print axioms ThickenedStar.suitable_r
#print axioms ThickenedStar.every_even_count
#print axioms ThickenedStar.end_complement
#print axioms ThickenedStar.end_valid_iff
#print axioms ThickenedStar.mismatch_involution
#print axioms ThickenedStar.end_mismatch_subset
#print axioms ThickenedStar.end_states_card
#print axioms ThickenedStar.no_two_orientation_ties
#print axioms ThickenedStar.end_every_even_count
#print axioms ThickenedStar.end_count_power
#print axioms ThickenedStar.end_robust_count
