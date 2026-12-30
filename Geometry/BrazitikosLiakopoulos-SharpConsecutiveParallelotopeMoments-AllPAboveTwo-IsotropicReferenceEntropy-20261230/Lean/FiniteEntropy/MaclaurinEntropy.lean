import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Group.Finset.Piecewise
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Fintype.Card
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

open scoped BigOperators
namespace MaclaurinEntropy
noncomputable section

def atom (p q : ℝ) : ℝ := p*(Real.log p-Real.log q)

theorem atom_ge (p q : ℝ) (hp : 0≤p) (hq : 0≤q) (hs : 0<p → 0<q) :
    p-q≤atom p q := by
  by_cases h : p=0
  · simp [atom,h,hq]
  · have hp' : 0<p := lt_of_le_of_ne hp (Ne.symm h)
    have hq' := hs hp'
    have hlo := Real.log_le_sub_one_of_pos (div_pos hq' hp')
    rw [Real.log_div (ne_of_gt hq') h] at hlo
    have hh := mul_le_mul_of_nonneg_left hlo hp
    have he : p*(q/p-1)=q-p := by field_simp
    rw [he] at hh
    unfold atom
    nlinarith only [hh]

theorem atom_eq_iff (p q : ℝ) (hp : 0≤p) (hq : 0≤q) (hs : 0<p → 0<q) :
    atom p q=p-q ↔ p=q := by
  constructor
  · intro he
    by_cases h : p=0
    · simp [atom,h] at he
      linarith
    · have hp' : 0<p := lt_of_le_of_ne hp (Ne.symm h)
      have hq' := hs hp'
      by_contra hne
      have hdiv : q/p≠1 := by
        intro hh
        have hh' := (div_eq_iff h).mp hh
        apply hne
        linarith
      have hlo := Real.log_lt_sub_one_of_pos (div_pos hq' hp') hdiv
      rw [Real.log_div (ne_of_gt hq') h] at hlo
      have hh := mul_lt_mul_of_pos_left hlo hp'
      have he' : p*(q/p-1)=q-p := by field_simp
      rw [he'] at hh
      unfold atom at he
      nlinarith only [hh,he]
  · rintro rfl
    simp [atom]

variable {I : Type*} [Fintype I]

def KL (p q : I → ℝ) : ℝ := ∑ i, atom (p i) (q i)

def prob (p : I → ℝ) : Prop := (∀ i,0≤p i) ∧ (∑ i,p i)=1

theorem KL_nonneg (p q : I → ℝ) (hp : prob p) (hq : prob q)
    (hs : ∀ i, 0<p i → 0<q i) : 0≤KL p q := by
  have hh := Finset.sum_le_sum (s:=Finset.univ) (fun i _=>atom_ge (p i) (q i) (hp.1 i) (hq.1 i) (hs i))
  rw [Finset.sum_sub_distrib,hp.2,hq.2,sub_self] at hh
  exact hh

theorem KL_zero_iff (p q : I → ℝ) (hp : prob p) (hq : prob q)
    (hs : ∀ i, 0<p i → 0<q i) : KL p q=0 ↔ p=q := by
  constructor
  · intro h
    have hh : ∑ i, (atom (p i) (q i)-(p i-q i))=0 := by
      rw [Finset.sum_sub_distrib,Finset.sum_sub_distrib,hp.2,hq.2,sub_self,sub_zero]
      exact h
    have he := (Finset.sum_eq_zero_iff_of_nonneg (fun i _=>sub_nonneg.mpr (atom_ge (p i) (q i) (hp.1 i) (hq.1 i) (hs i)))).mp hh
    funext i
    exact (atom_eq_iff (p i) (q i) (hp.1 i) (hq.1 i) (hs i)).mp (sub_eq_zero.mp (he i (Finset.mem_univ i)))
  · rintro rfl
    simp [KL,atom]

variable [DecidableEq I]

def mass (q : I → ℝ) (S : Finset I) := ∑ i∈S,q i

def restrict (q : I → ℝ) (S : Finset I) (i : I) : ℝ :=
  if i∈S then q i/mass q S else 0

theorem restrict_prob (q : I → ℝ) (S : Finset I) (hq : ∀ i, 0≤q i)
    (hm : 0<mass q S) : prob (restrict q S) := by
  constructor
  · intro i
    unfold restrict
    split
    · exact div_nonneg (hq i) (le_of_lt hm)
    · exact le_rfl
  · unfold restrict mass
    rw [Finset.sum_ite]
    simp only [Finset.filter_mem_eq_inter,Finset.univ_inter,Finset.sum_const_zero,add_zero]
    simp only [div_eq_mul_inv]
    rw [← Finset.sum_mul]
    exact mul_inv_cancel₀ (ne_of_gt hm)

theorem restriction_identity (p q : I → ℝ) (S : Finset I)
    (hp : prob p) (hs : ∀ i,0<p i → 0<q i)
    (hS : ∀ i,0<p i → i∈S) (hm : 0<mass q S) :
    KL p q = KL p (restrict q S)-Real.log (mass q S) := by
  have he : ∀ i, atom (p i) (q i)=atom (p i) (restrict q S i)-p i*Real.log (mass q S) := by
    intro i
    by_cases h : p i=0
    · simp [atom,h]
    · have hh : 0<p i := lt_of_le_of_ne (hp.1 i) (Ne.symm h)
      simp only [atom,restrict,if_pos (hS i hh)]
      rw [Real.log_div (ne_of_gt (hs i hh)) (ne_of_gt hm)]
      ring
  unfold KL
  simp_rw [he]
  rw [Finset.sum_sub_distrib,← Finset.sum_mul,hp.2,one_mul]

theorem KL_support_lower (p q : I → ℝ) (S : Finset I)
    (hp : prob p) (hq : prob q) (hs : ∀ i,0<p i → 0<q i)
    (hS : ∀ i,0<p i → i∈S) (hm : 0<mass q S) :
    -Real.log (mass q S) ≤ KL p q := by
  rw [restriction_identity p q S hp hs hS hm]
  have hh := KL_nonneg p (restrict q S) hp (restrict_prob q S hq.1 hm)
    (fun i hi=>by simp only [restrict,if_pos (hS i hi)]; exact div_pos (hs i hi) hm)
  linarith

theorem KL_support_eq_iff (p q : I → ℝ) (S : Finset I)
    (hp : prob p) (hq : prob q) (hs : ∀ i,0<p i → 0<q i)
    (hS : ∀ i,0<p i → i∈S) (hm : 0<mass q S) :
    KL p q = -Real.log (mass q S) ↔ p=restrict q S := by
  rw [restriction_identity p q S hp hs hS hm]
  have he := KL_zero_iff p (restrict q S) hp (restrict_prob q S hq.1 hm)
    (fun i hi=>by simp only [restrict,if_pos (hS i hi)]; exact div_pos (hs i hi) hm)
  rw [←he]
  constructor <;> intro h <;> linarith

def product (p : I → ℝ) (z : I × I) : ℝ := p z.1*p z.2

def offdiag : Finset (I × I) := Finset.univ.filter fun z=>z.1≠z.2

omit [DecidableEq I] in
theorem product_prob (p : I → ℝ) (hp : prob p) : prob (product p) := by
  constructor
  · intro z; exact mul_nonneg (hp.1 _) (hp.1 _)
  · unfold product
    rw [Fintype.sum_prod_type]
    simp_rw [← Finset.mul_sum,hp.2,mul_one]
    exact hp.2

theorem offdiag_mass (p : I → ℝ) (hp : prob p) :
    mass (product p) offdiag = 1-∑ i,p i^2 := by
  classical
  have hsplit : (∑ z : I×I,product p z)=mass (product p) offdiag + ∑ i,p i^2 := by
    unfold mass offdiag product
    rw [Fintype.sum_prod_type]
    have hf : ∑ z ∈ (Finset.univ.filter fun z : I×I=>z.1≠z.2), p z.1*p z.2 =
        ∑ i : I, ∑ j : I, if i≠j then p i*p j else 0 := by
      rw [Finset.sum_filter,Fintype.sum_prod_type]
    rw [hf, ← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro i hi
    have hh : ∑ j : I, (if i=j then p i*p j else 0)=p i^2 := by
      rw [Finset.sum_eq_single i]
      · simp [pow_two]
      · intro b hb hn; simp [Ne.symm hn]
      · simp
    rw [←hh,←Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro j hj
    by_cases h : i=j <;> simp [h]
  have htotal := (product_prob p hp).2
  linarith

omit [DecidableEq I] in
theorem square_lower (p : I → ℝ) (hp : prob p) (hN : 0<Fintype.card I) :
    1/(Fintype.card I:ℝ)≤∑ i,p i^2 := by
  have hn : (0:ℝ)<Fintype.card I := by exact_mod_cast hN
  have hh : 0≤∑ i, (p i-1/(Fintype.card I:ℝ))^2 :=
    Finset.sum_nonneg (fun i _=>sq_nonneg _)
  have he : (∑ i, (p i-1/(Fintype.card I:ℝ))^2)=
      (∑ i,p i^2)-1/(Fintype.card I:ℝ) := by
    have he' : ∑ i, (p i-1/(Fintype.card I:ℝ))^2 = ∑ i,(p i^2-(2/(Fintype.card I:ℝ))*p i+(1/(Fintype.card I:ℝ))^2) := by
      apply Finset.sum_congr rfl
      intro i hi
      ring
    rw [he',Finset.sum_add_distrib,Finset.sum_sub_distrib,←Finset.mul_sum,hp.2,Finset.sum_const,Finset.card_univ,nsmul_eq_mul]
    field_simp
    ring
  linarith

omit [DecidableEq I] in
theorem square_eq_uniform (p : I → ℝ) (hp : prob p) (hN : 0<Fintype.card I)
    (he : (∑ i,p i^2)=1/(Fintype.card I:ℝ)) :
    ∀ i,p i=1/(Fintype.card I:ℝ) := by
  have hn : (0:ℝ)<Fintype.card I := by exact_mod_cast hN
  have hsum : (∑ i, (p i-1/(Fintype.card I:ℝ))^2)=0 := by
    have he' : ∑ i, (p i-1/(Fintype.card I:ℝ))^2 = ∑ i,(p i^2-(2/(Fintype.card I:ℝ))*p i+(1/(Fintype.card I:ℝ))^2) := by
      apply Finset.sum_congr rfl
      intro i hi
      ring
    rw [he',Finset.sum_add_distrib,Finset.sum_sub_distrib,←Finset.mul_sum,hp.2,Finset.sum_const,Finset.card_univ,nsmul_eq_mul,he]
    field_simp
    ring
  have hh := (Finset.sum_eq_zero_iff_of_nonneg (fun i _=>sq_nonneg (p i-1/(Fintype.card I:ℝ)))).mp hsum
  intro i
  have hi := hh i (Finset.mem_univ i)
  nlinarith

def marginal (ρ : I×I → ℝ) (i : I) : ℝ := ∑ j,ρ (i,j)

omit [DecidableEq I] in
theorem marginal_prob (ρ : I×I → ℝ) (hρ : prob ρ) : prob (marginal ρ) := by
  constructor
  · intro i; exact Finset.sum_nonneg (fun j _=>hρ.1 _)
  · unfold marginal
    rw [←Fintype.sum_prod_type]
    exact hρ.2

omit [DecidableEq I] in
theorem marginal_positive (ρ : I×I → ℝ) (hρ : prob ρ)
    {i j : I} (h : 0<ρ (i,j)) : 0<marginal ρ i := by
  have hh : ρ (i,j)≤marginal ρ i := Finset.single_le_sum (fun k _=>hρ.1 (i,k)) (Finset.mem_univ j)
  linarith

omit [DecidableEq I] in
theorem product_support (ρ : I×I → ℝ) (hρ : prob ρ)
    (hs : ∀ i j,ρ (i,j)=ρ (j,i)) (z : I×I) (hz : 0<ρ z) :
    0<product (marginal ρ) z := by
  rcases z with ⟨i,j⟩
  exact mul_pos (marginal_positive ρ hρ hz) (marginal_positive ρ hρ (by rwa [←hs i j]))

theorem offdiag_positive (ρ : I×I → ℝ) (hρ : prob ρ)
    (hs : ∀ i j,ρ (i,j)=ρ (j,i)) (hd : ∀ i,ρ (i,i)=0) :
    0<mass (product (marginal ρ)) offdiag := by
  have he : ∃ z,0<ρ z := by
    by_contra! hn
    have hzero : ∀ z,ρ z=0 := fun z=>le_antisymm (hn z) (hρ.1 z)
    have hh := hρ.2
    simp [hzero] at hh
  obtain ⟨⟨i,j⟩,hh⟩ := he
  have hne : i≠j := fun h=>by subst j; rw [hd] at hh; exact (lt_irrefl _ hh)
  have hm : product (marginal ρ) (i,j)≤mass (product (marginal ρ)) offdiag :=
    Finset.single_le_sum (fun z _=>(product_prob _ (marginal_prob ρ hρ)).1 z) (by simp [offdiag,hne])
  exact lt_of_lt_of_le (product_support ρ hρ hs _ hh) hm

def benchmark (I : Type*) [Fintype I] : ℝ :=
  Real.log ((Fintype.card I:ℝ)/((Fintype.card I:ℝ)-1))

theorem pair_lower (ρ : I×I → ℝ) (hρ : prob ρ)
    (hs : ∀ i j,ρ (i,j)=ρ (j,i)) (hd : ∀ i,ρ (i,i)=0)
    (hN : 2≤Fintype.card I) :
    benchmark I≤KL ρ (product (marginal ρ)) := by
  have hm := offdiag_positive ρ hρ hs hd
  have hp := marginal_prob ρ hρ
  have hsq := square_lower _ hp (by omega)
  have hmass := offdiag_mass (marginal ρ) hp
  have hN' : (2:ℝ)≤Fintype.card I := by exact_mod_cast hN
  have hn : (0:ℝ)<Fintype.card I := by linarith
  have hbound : mass (product (marginal ρ)) offdiag ≤ ((Fintype.card I:ℝ)-1)/(Fintype.card I:ℝ) := by
    rw [sub_div,div_self (ne_of_gt hn)]
    linarith
  have hl := KL_support_lower ρ _ offdiag hρ (product_prob _ hp) (product_support ρ hρ hs)
    (fun z hz=>by rcases z with ⟨i,j⟩; simp only [offdiag,Finset.mem_filter,Finset.mem_univ,true_and]; intro h; subst j; rw [hd] at hz; exact lt_irrefl _ hz) hm
  have hlog := Real.log_le_log hm hbound
  rw [Real.log_div (by linarith : (Fintype.card I:ℝ)-1≠0) (ne_of_gt hn)] at hlog
  unfold benchmark
  rw [Real.log_div (ne_of_gt hn) (by linarith : (Fintype.card I:ℝ)-1≠0)]
  linarith

theorem pair_eq_uniform (ρ : I×I → ℝ) (hρ : prob ρ)
    (hs : ∀ i j,ρ (i,j)=ρ (j,i)) (hd : ∀ i,ρ (i,i)=0)
    (hN : 2≤Fintype.card I)
    (he : KL ρ (product (marginal ρ))=benchmark I) :
    (∀ i, marginal ρ i=1/(Fintype.card I:ℝ)) ∧
      ∀ i j, ρ (i,j)=if i=j then 0 else 1/((Fintype.card I:ℝ)*((Fintype.card I:ℝ)-1)) := by
  have hm := offdiag_positive ρ hρ hs hd
  have hp := marginal_prob ρ hρ
  have hsq := square_lower _ hp (by omega)
  have hmass := offdiag_mass (marginal ρ) hp
  have hN' : (2:ℝ)≤Fintype.card I := by exact_mod_cast hN
  have hn : (0:ℝ)<Fintype.card I := by linarith
  have hbound : mass (product (marginal ρ)) offdiag ≤ ((Fintype.card I:ℝ)-1)/(Fintype.card I:ℝ) := by
    rw [sub_div,div_self (ne_of_gt hn)]
    linarith
  have hS : ∀ z : I×I, 0<ρ z → z∈offdiag := by
    rintro ⟨i,j⟩ hz
    simp only [offdiag,Finset.mem_filter,Finset.mem_univ,true_and]
    intro h
    subst j
    rw [hd] at hz
    exact lt_irrefl _ hz
  have hl := KL_support_lower ρ _ offdiag hρ (product_prob _ hp) (product_support ρ hρ hs) hS hm
  have hme : mass (product (marginal ρ)) offdiag=((Fintype.card I:ℝ)-1)/(Fintype.card I:ℝ) := by
    by_contra hne
    have hlog := Real.log_lt_log hm (lt_of_le_of_ne hbound hne)
    rw [Real.log_div (by linarith : (Fintype.card I:ℝ)-1≠0) (ne_of_gt hn)] at hlog
    unfold benchmark at he
    rw [Real.log_div (ne_of_gt hn) (by linarith : (Fintype.card I:ℝ)-1≠0)] at he
    linarith
  have hsqe : (∑ i,marginal ρ i^2)=1/(Fintype.card I:ℝ) := by
    rw [sub_div,div_self (ne_of_gt hn)] at hme
    linarith
  have hu := square_eq_uniform _ hp (by omega) hsqe
  refine ⟨hu,?_⟩
  have hkl : KL ρ (product (marginal ρ))= -Real.log (mass (product (marginal ρ)) offdiag) := by
    rw [he,hme]
    unfold benchmark
    rw [Real.log_div (ne_of_gt hn) (by linarith : (Fintype.card I:ℝ)-1≠0),
      Real.log_div (by linarith : (Fintype.card I:ℝ)-1≠0) (ne_of_gt hn)]
    ring
  have hrestrict := (KL_support_eq_iff ρ _ offdiag hρ (product_prob _ hp) (product_support ρ hρ hs) hS hm).mp hkl
  intro i j
  by_cases h : i=j
  · subst j; simp [hd]
  · have hh := congrFun hrestrict (i,j)
    rw [hh]
    have hz : (i,j)∈(offdiag : Finset (I×I)) := by simp [offdiag,h]
    simp only [restrict,if_pos hz,if_neg h,product,hu,hme]
    field_simp

def entropy (p : I → ℝ) : ℝ := -∑ i, p i*Real.log (p i)

omit [DecidableEq I] in
theorem entropy_pair_identity (ρ : I×I → ℝ) (hρ : prob ρ)
    (hs : ∀ i j,ρ (i,j)=ρ (j,i)) :
    KL ρ (product (marginal ρ))=2*entropy (marginal ρ)-entropy ρ := by
  have hlog : ∀ z : I×I, atom (ρ z) (product (marginal ρ) z)=
      ρ z*Real.log (ρ z)-ρ z*Real.log (marginal ρ z.1)-ρ z*Real.log (marginal ρ z.2) := by
    rintro ⟨i,j⟩
    by_cases he : ρ (i,j)=0
    · simp [atom,he]
    · have hpos : 0<ρ (i,j) := lt_of_le_of_ne (hρ.1 _) (Ne.symm he)
      have h1 := marginal_positive ρ hρ hpos
      have h2 := marginal_positive ρ hρ (i:=j) (j:=i) (by rwa [←hs i j])
      simp only [atom,product]
      rw [Real.log_mul (ne_of_gt h1) (ne_of_gt h2)]
      ring
  have hm1 : (∑ z : I×I,ρ z*Real.log (marginal ρ z.1))=
      ∑ i,marginal ρ i*Real.log (marginal ρ i) := by
    rw [Fintype.sum_prod_type]
    apply Finset.sum_congr rfl
    intro i hi
    change (∑ j, ρ (i,j)*Real.log (marginal ρ i))=_
    rw [←Finset.sum_mul]
    rfl
  have hm2 : (∑ z : I×I,ρ z*Real.log (marginal ρ z.2))=
      ∑ i,marginal ρ i*Real.log (marginal ρ i) := by
    rw [Fintype.sum_prod_type,Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro i hi
    simp_rw [hs]
    rw [←Finset.sum_mul]
    rfl
  unfold KL entropy
  simp_rw [hlog, Finset.sum_sub_distrib]
  rw [hm1,hm2]
  ring

theorem distinct_exchangeable_entropy (ρ : I×I → ℝ) (hρ : prob ρ)
    (hs : ∀ i j,ρ (i,j)=ρ (j,i)) (hd : ∀ i,ρ (i,i)=0)
    (hN : 2≤Fintype.card I) :
    benchmark I≤2*entropy (marginal ρ)-entropy ρ := by
  rw [←entropy_pair_identity ρ hρ hs]
  exact pair_lower ρ hρ hs hd hN

theorem distinct_exchangeable_entropy_eq (ρ : I×I → ℝ) (hρ : prob ρ)
    (hs : ∀ i j,ρ (i,j)=ρ (j,i)) (hd : ∀ i,ρ (i,i)=0)
    (hN : 2≤Fintype.card I)
    (he : 2*entropy (marginal ρ)-entropy ρ=benchmark I) :
    (∀ i, marginal ρ i=1/(Fintype.card I:ℝ)) ∧
      ∀ i j, ρ (i,j)=if i=j then 0 else 1/((Fintype.card I:ℝ)*((Fintype.card I:ℝ)-1)) := by
  apply pair_eq_uniform ρ hρ hs hd hN
  rwa [entropy_pair_identity ρ hρ hs]

def uniform (I : Type*) [Fintype I] (_ : I) : ℝ := 1/(Fintype.card I:ℝ)
def tilted (f : I → ℝ) (i : I) : ℝ := f i/(∑ j,f j)
def mean (f : I → ℝ) : ℝ := (∑ j,f j)/(Fintype.card I:ℝ)
def elog (p f : I → ℝ) : ℝ := ∑ i,p i*Real.log (f i)

omit [DecidableEq I] in
theorem tilted_prob (f : I → ℝ) (hf : ∀ i,0≤f i) (hZ : 0<∑ j,f j) :
    prob (tilted f) := by
  constructor
  · intro i; exact div_nonneg (hf i) (le_of_lt hZ)
  · unfold tilted
    simp only [div_eq_mul_inv]
    rw [←Finset.sum_mul,mul_inv_cancel₀ (ne_of_gt hZ)]

omit [DecidableEq I] in
theorem uniform_prob (hN : 0<Fintype.card I) : prob (uniform I) := by
  have hn : (0:ℝ)<Fintype.card I := by exact_mod_cast hN
  constructor
  · intro i; exact div_nonneg zero_le_one (le_of_lt hn)
  · simp [uniform,nsmul_eq_mul,ne_of_gt hn]

omit [DecidableEq I] in
theorem Gibbs_identity (p f : I → ℝ) (hp : prob p)
    (hZ : 0<∑ j,f j) (hN : 0<Fintype.card I)
    (hs : ∀ i,0<p i → 0<f i) :
    elog p f-KL p (uniform I)=Real.log (mean f)-KL p (tilted f) := by
  have hn : (0:ℝ)<Fintype.card I := by exact_mod_cast hN
  have hlog : ∀ i, p i*Real.log (f i)-atom (p i) (uniform I i)=
      p i*Real.log (mean f)-atom (p i) (tilted f i) := by
    intro i
    by_cases h : p i=0
    · simp [atom,h]
    · have hh : 0<p i := lt_of_le_of_ne (hp.1 i) (Ne.symm h)
      simp only [atom,uniform,tilted,mean]
      rw [Real.log_div (ne_of_gt (hs i hh)) (ne_of_gt hZ),
        Real.log_div (ne_of_gt hZ) (ne_of_gt hn),Real.log_div one_ne_zero (ne_of_gt hn), Real.log_one]
      ring
  unfold elog KL
  rw [←Finset.sum_sub_distrib]
  simp_rw [hlog,Finset.sum_sub_distrib,←Finset.sum_mul,hp.2,one_mul]

omit [DecidableEq I] in
theorem Gibbs_upper (p f : I → ℝ) (hp : prob p) (hf : ∀ i,0≤f i)
    (hZ : 0<∑ j,f j) (hN : 0<Fintype.card I)
    (hs : ∀ i,0<p i → 0<f i) :
    elog p f-KL p (uniform I)≤Real.log (mean f) := by
  rw [Gibbs_identity p f hp hZ hN hs]
  have hh := KL_nonneg p (tilted f) hp (tilted_prob f hf hZ)
      (fun i hi=>div_pos (hs i hi) hZ)
  linarith

omit [DecidableEq I] in
theorem Gibbs_eq_iff (p f : I → ℝ) (hp : prob p) (hf : ∀ i,0≤f i)
    (hZ : 0<∑ j,f j) (hN : 0<Fintype.card I)
    (hs : ∀ i,0<p i → 0<f i) :
    elog p f-KL p (uniform I)=Real.log (mean f) ↔ p=tilted f := by
  rw [Gibbs_identity p f hp hZ hN hs]
  have hh := KL_zero_iff p (tilted f) hp (tilted_prob f hf hZ)
      (fun i hi=>div_pos (hs i hi) hZ)
  rw [←hh]
  constructor <;> intro h <;> linarith

omit [DecidableEq I] in
theorem Gibbs_attained (f : I → ℝ) (hf : ∀ i,0≤f i)
    (hZ : 0<∑ j,f j) (hN : 0<Fintype.card I) :
    elog (tilted f) f-KL (tilted f) (uniform I)=Real.log (mean f) := by
  apply (Gibbs_eq_iff _ f (tilted_prob f hf hZ) hf hZ hN _).mpr rfl
  intro i hi
  unfold tilted at hi
  exact (div_pos_iff.mp hi).elim And.left (fun h=>False.elim ((not_lt_of_ge (le_of_lt hZ)) h.2))

section Kernel
variable {J : Type*} [Fintype J]

def rowKernel (K : I → J → ℝ) : Prop := ∀ i,prob (K i)

def down (K : I → J → ℝ) (p : I → ℝ) (j : J) : ℝ := ∑ i,p i*K i j

def pull (K : I → J → ℝ) (f : J → ℝ) (i : I) : ℝ := ∑ j,K i j*f j

omit [DecidableEq I] in
theorem down_prob (K : I → J → ℝ) (hK : rowKernel K) (p : I → ℝ) (hp : prob p) :
    prob (down K p) := by
  constructor
  · intro j
    exact Finset.sum_nonneg (fun i _=>mul_nonneg (hp.1 i) ((hK i).1 j))
  · unfold down
    rw [Finset.sum_comm]
    simp_rw [←Finset.mul_sum,(hK _).2,mul_one]
    exact hp.2

omit [DecidableEq I] in
theorem down_pull (K : I → J → ℝ) (p : I → ℝ) (f : J → ℝ) :
    (∑ j,down K p j*f j)=∑ i,p i*pull K f i := by
  unfold down pull
  simp_rw [Finset.sum_mul,Finset.mul_sum]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro i hi
  apply Finset.sum_congr rfl
  intro j hj
  ring

def transfer (K : I → J → ℝ) (t : ℝ) (f : J → ℝ) (i : I) : ℝ :=
  if ∀ j,0<K i j → 0<f j then
    Real.exp (t*pull K (fun j=>Real.log (f j)) i)
  else 0

omit [DecidableEq I] [Fintype I] in
theorem transfer_nonneg (K : I → J → ℝ) (t : ℝ) (f : J → ℝ) (i : I) :
    0≤transfer K t f i := by
  unfold transfer
  split
  · exact le_of_lt (Real.exp_pos _)
  · exact le_rfl

omit [DecidableEq I] [Fintype I] in
theorem transfer_support (K : I → J → ℝ) (t : ℝ) (f : J → ℝ)
    {i : I} (hi : 0<transfer K t f i) : ∀ j,0<K i j → 0<f j := by
  unfold transfer at hi
  split at hi
  · assumption
  · exact False.elim (lt_irrefl _ hi)

omit [DecidableEq I] in
theorem transfer_elog (K : I → J → ℝ) (t : ℝ) (f : J → ℝ)
    (p : I → ℝ) (hp : prob p)
    (hs : ∀ i,0<p i → 0<transfer K t f i) :
    elog p (transfer K t f)=t*elog (down K p) f := by
  unfold elog
  rw [down_pull,Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i hi
  by_cases h : p i=0
  · simp [h]
  · have hpos : 0<p i := lt_of_le_of_ne (hp.1 i) (Ne.symm h)
    have hsup := transfer_support K t f (hs i hpos)
    rw [transfer,if_pos hsup,Real.log_exp]
    ring

omit [DecidableEq I] in
theorem down_support (K : I → J → ℝ) (hK : rowKernel K) (t : ℝ)
    (f : J → ℝ) (p : I → ℝ) (hp : prob p)
    (hs : ∀ i,0<p i → 0<transfer K t f i) {j : J}
    (hj : 0<down K p j) : 0<f j := by
  by_contra hn
  have he : ∀ i,p i*K i j=0 := by
    intro i
    by_cases hi : p i=0
    · simp [hi]
    · have hip : 0<p i := lt_of_le_of_ne (hp.1 i) (Ne.symm hi)
      have hz : K i j=0 := le_antisymm (le_of_not_gt (fun h=>hn (transfer_support K t f (hs i hip) j h))) ((hK i).1 j)
      rw [hz,mul_zero]
  simp [down,he] at hj

omit [DecidableEq I] in
theorem Finner_log (K : I → J → ℝ) (hK : rowKernel K) (t : ℝ) (ht : 0<t)
    (f : J → ℝ) (hf : ∀ j,0≤f j) (hZ : 0<∑ j,f j)
    (hI : 0<Fintype.card I) (hJ : 0<Fintype.card J)
    (hg : 0<∑ i,transfer K t f i)
    (hcontract : ∀ p,prob p → t*KL (down K p) (uniform J)≤KL p (uniform I)) :
    Real.log (mean (transfer K t f))≤t*Real.log (mean f) := by
  let g := transfer K t f
  let p := tilted g
  have hp := tilted_prob g (transfer_nonneg K t f) hg
  have hsup : ∀ i,0<p i → 0<g i := by
    intro i hi
    exact (div_pos_iff.mp hi).elim And.left (fun h=>False.elim ((not_lt_of_ge (le_of_lt hg)) h.2))
  have h1 := Gibbs_attained g (transfer_nonneg K t f) hg hI
  have h2 := Gibbs_upper (down K p) f (down_prob K hK p hp) hf hZ hJ
    (fun j hj=>down_support K hK t f p hp hsup hj)
  have h3 := hcontract p hp
  rw [transfer_elog K t f p hp hsup] at h1
  have h4 := mul_le_mul_of_nonneg_left h2 (le_of_lt ht)
  change elog (down K p) f-KL (down K p) (uniform J)≤Real.log (mean f) at h2
  linarith

omit [DecidableEq I] in
theorem Finner_log_eq_constant (K : I → J → ℝ) (hK : rowKernel K) (t : ℝ) (ht : 0<t)
    (f : J → ℝ) (hf : ∀ j,0≤f j) (hZ : 0<∑ j,f j)
    (hI : 0<Fintype.card I) (hJ : 0<Fintype.card J)
    (hg : 0<∑ i,transfer K t f i)
    (hcontract : ∀ p,prob p → t*KL (down K p) (uniform J)≤KL p (uniform I))
    (hstrict : ∀ p,prob p → t*KL (down K p) (uniform J)=KL p (uniform I) → p=uniform I)
    (hu : down K (uniform I)=uniform J)
    (he : Real.log (mean (transfer K t f))=t*Real.log (mean f)) :
    ∀ j, f j=mean f := by
  let g := transfer K t f
  let p := tilted g
  have hp := tilted_prob g (transfer_nonneg K t f) hg
  have hsup : ∀ i,0<p i → 0<g i := by
    intro i hi
    exact (div_pos_iff.mp hi).elim And.left (fun h=>False.elim ((not_lt_of_ge (le_of_lt hg)) h.2))
  have h1 := Gibbs_attained g (transfer_nonneg K t f) hg hI
  have h2 := Gibbs_upper (down K p) f (down_prob K hK p hp) hf hZ hJ
    (fun j hj=>down_support K hK t f p hp hsup hj)
  have h3 := hcontract p hp
  rw [transfer_elog K t f p hp hsup] at h1
  have h4 := mul_le_mul_of_nonneg_left h2 (le_of_lt ht)
  change Real.log (mean g)=_ at he
  have h5 : t*KL (down K p) (uniform J)=KL p (uniform I) := by linarith
  have h6 : elog (down K p) f-KL (down K p) (uniform J)=Real.log (mean f) := by
    nlinarith only [h1,h5,he, (mul_left_cancel₀ (ne_of_gt ht) (show t*(elog (down K p) f-KL (down K p) (uniform J))=t*Real.log (mean f) by linarith))]
  have h7 := (Gibbs_eq_iff (down K p) f (down_prob K hK p hp) hf hZ hJ
    (fun j hj=>down_support K hK t f p hp hsup hj)).mp h6
  rw [hstrict p hp h5,hu] at h7
  intro j
  have h8 := congrFun h7 j
  unfold uniform tilted at h8
  unfold mean
  have hn : (0:ℝ)<Fintype.card J := by exact_mod_cast hJ
  field_simp at h8 ⊢
  linarith

end Kernel
end
end MaclaurinEntropy

#print axioms MaclaurinEntropy.atom_ge
#print axioms MaclaurinEntropy.atom_eq_iff
#print axioms MaclaurinEntropy.KL_nonneg
#print axioms MaclaurinEntropy.KL_zero_iff
#print axioms MaclaurinEntropy.restrict_prob
#print axioms MaclaurinEntropy.restriction_identity
#print axioms MaclaurinEntropy.KL_support_lower
#print axioms MaclaurinEntropy.KL_support_eq_iff
#print axioms MaclaurinEntropy.product_prob
#print axioms MaclaurinEntropy.offdiag_mass
#print axioms MaclaurinEntropy.square_lower
#print axioms MaclaurinEntropy.square_eq_uniform
#print axioms MaclaurinEntropy.marginal_prob
#print axioms MaclaurinEntropy.marginal_positive
#print axioms MaclaurinEntropy.product_support
#print axioms MaclaurinEntropy.offdiag_positive
#print axioms MaclaurinEntropy.pair_lower
#print axioms MaclaurinEntropy.pair_eq_uniform
#print axioms MaclaurinEntropy.entropy_pair_identity
#print axioms MaclaurinEntropy.distinct_exchangeable_entropy
#print axioms MaclaurinEntropy.distinct_exchangeable_entropy_eq
#print axioms MaclaurinEntropy.tilted_prob
#print axioms MaclaurinEntropy.uniform_prob
#print axioms MaclaurinEntropy.Gibbs_identity
#print axioms MaclaurinEntropy.Gibbs_upper
#print axioms MaclaurinEntropy.Gibbs_eq_iff
#print axioms MaclaurinEntropy.Gibbs_attained
#print axioms MaclaurinEntropy.down_prob
#print axioms MaclaurinEntropy.down_pull
#print axioms MaclaurinEntropy.transfer_nonneg
#print axioms MaclaurinEntropy.transfer_support
#print axioms MaclaurinEntropy.transfer_elog
#print axioms MaclaurinEntropy.down_support
#print axioms MaclaurinEntropy.Finner_log
#print axioms MaclaurinEntropy.Finner_log_eq_constant
