import Mathlib.Tactic
open scoped BigOperators
namespace GapCompression
noncomputable section
variable {ι : Type*} (s:Finset ι) (w:ι→ℝ) (m:ι→Nat)
def mass : Nat := ∑i∈s,m i
def gap : ℝ := ∑i∈s,(m i:ℝ)*w i
def atom (a C x:ℝ) : Nat := ⌊min x C/a⌋₊
def rounded (a C:ℝ) : Nat := ∑i∈s,m i*atom a C (w i)
theorem gap_nonneg (hw:∀i∈s,0≤w i) : 0≤gap s w m := by
  exact Finset.sum_nonneg (fun i hi=>mul_nonneg (Nat.cast_nonneg _) (hw i hi))
theorem gap_ge_atom (hw:∀i∈s,0≤w i) {i:ι} (hi:i∈s) (hm:0<m i) :
    w i≤gap s w m := by
  have h:=Finset.single_le_sum (f:=fun i=>(m i:ℝ)*w i) (fun i hi=>mul_nonneg (Nat.cast_nonneg _) (hw i hi)) hi
  have h1:(1:ℝ)≤m i := by exact_mod_cast hm
  calc w i=1*w i:=by ring
     _≤(m i:ℝ)*w i:=mul_le_mul_of_nonneg_right h1 (hw i hi)
     _≤gap s w m:=h
theorem atom_floor_bound {a C x:ℝ} (ha:0<a) (hC:0≤C) (hx:0≤x) :
    a*(atom a C x:ℝ)≤min x C := by
  unfold atom
  have h:=Nat.floor_le (div_nonneg (le_min hx hC) ha.le : 0≤min x C/a)
  have h1:((⌊min x C/a⌋₊:Nat):ℝ)*a≤min x C := (le_div_iff₀ ha).mp h
  simpa [mul_comm] using h1
theorem atom_error {a C x:ℝ} (ha:0<a) (hx:x≤C) :
    x < a*(atom a C x:ℝ)+a := by
  unfold atom
  rw [min_eq_left hx]
  have h:=Nat.lt_floor_add_one (x/a)
  have h1: x<(((⌊x/a⌋₊:Nat):ℝ)+1)*a := (div_lt_iff₀ ha).mp h
  linarith
theorem rounded_lower (hw:∀i∈s,0≤w i) {a C:ℝ} (ha:0<a) (hC:0≤C) :
    a*(rounded s w m a C:ℝ)≤gap s w m := by
  unfold rounded gap
  push_cast
  rw [Finset.mul_sum]
  apply Finset.sum_le_sum
  intro i hi
  have h:= (atom_floor_bound ha hC (hw i hi)).trans (min_le_left (w i) C)
  calc a*((m i:ℝ)*(atom a C (w i):ℝ))=(m i:ℝ)*(a*(atom a C (w i):ℝ)):=by ring
    _≤(m i:ℝ)*w i:=mul_le_mul_of_nonneg_left h (Nat.cast_nonneg _)
theorem rounded_upper {a C:ℝ} (ha:0<a) (hclip:∀i∈s,0<m i→w i≤C) :
    gap s w m≤a*(rounded s w m a C:ℝ)+a*(mass s m:ℝ) := by
  unfold gap rounded mass
  push_cast
  rw [Finset.mul_sum,Finset.mul_sum,←Finset.sum_add_distrib]
  apply Finset.sum_le_sum
  intro i hi
  by_cases h:m i=0
  · simp [h]
  · have he: w i≤a*(atom a C (w i):ℝ)+a := (atom_error ha (hclip i hi (Nat.pos_of_ne_zero h))).le
    calc (m i:ℝ)*w i≤(m i:ℝ)*(a*(atom a C (w i):ℝ)+a):=mul_le_mul_of_nonneg_left he (Nat.cast_nonneg _)
      _=a*((m i:ℝ)*(atom a C (w i):ℝ))+a*(m i:ℝ):=by ring
theorem rounded_ge_atom {a C:ℝ} {i:ι} (hi:i∈s) (hm:0<m i) :
    atom a C (w i)≤rounded s w m a C := by
  have h:=Finset.single_le_sum (f:=fun i=>m i*atom a C (w i)) (fun i _=>Nat.zero_le _) hi
  calc atom a C (w i)=1*atom a C (w i):=by simp
    _≤m i*atom a C (w i):=Nat.mul_le_mul_right _ hm
    _≤rounded s w m a C:=h
theorem accepted_unclipped {a C H:ℝ} (ha:0<a)
    (hsep:H<a*(atom a C C:ℝ)) (hpass:a*(rounded s w m a C:ℝ)≤H) :
    ∀i∈s,0<m i→w i≤C := by
  intro i hi hm
  by_contra! h
  have h1:atom a C (w i)=atom a C C := by simp [atom,min_eq_right h.le]
  have h2:=rounded_ge_atom s w m (a:=a) (C:=C) hi hm
  rw [h1] at h2
  have h3:a*(atom a C C:ℝ)≤a*(rounded s w m a C:ℝ) := mul_le_mul_of_nonneg_left (by exact_mod_cast h2) ha.le
  linarith
theorem gap_unclipped (hw:∀i∈s,0≤w i) {H C:ℝ} (hgap:gap s w m≤H) (hHC:H≤C) :
    ∀i∈s,0<m i→w i≤C := by
  intro i hi hm
  exact (gap_ge_atom s w m hw hi hm).trans (hgap.trans hHC)
def exactD (B K:Nat) : Nat := rounded s w m (1/(B+1:ℕ)) (K+1:ℕ)
theorem exact_atom (B K:Nat) (x:ℝ) :
    atom (1/(B+1:ℕ)) (K+1:ℕ) x=⌊(B+1:ℕ)*min x (K+1:ℕ)⌋₊ := by
  unfold atom
  push_cast
  congr 1
  rw [div_div_eq_mul_div]
  simp [mul_comm]
theorem exact_cap (B K:Nat) :
    atom (1/(B+1:ℕ)) (K+1:ℕ) (K+1:ℕ)=(B+1)*(K+1) := by
  rw [exact_atom,min_self,←Nat.cast_mul,Nat.floor_natCast]
theorem exact_floor_le (B K:Nat) (x:ℝ) :
    atom (1/(B+1:ℕ)) (K+1:ℕ) x≤(B+1)*(K+1) := by
  rw [←exact_cap B K]
  unfold atom
  apply Nat.floor_mono
  rw [min_self]
  exact div_le_div_of_nonneg_right (min_le_right _ _) (by positivity)
theorem exact_window (hw:∀i∈s,0≤w i) (B K d:Nat)
    (hB:mass s m≤B) (hd:gap s w m=d) :
    d≤K ↔ exactD s w m B K≤(B+1)*K := by
  let a:ℝ:=1/(B+1:Nat)
  have ha:0<a := by dsimp [a]; positivity
  have ha1:a*(B+1:Nat)=1 := by dsimp [a]; field_simp
  have hcap:a*(atom a (K+1:Nat) (K+1:Nat):ℝ)=(K+1:Nat) := by
    change a*(atom (1/(B+1:ℕ)) (K+1:ℕ) (K+1:ℕ):ℝ)=_
    rw [exact_cap]
    push_cast
    have h':a*((B:ℝ)+1)=1 := by simpa only [Nat.cast_add,Nat.cast_one] using ha1
    rw [←mul_assoc,h',one_mul]
  have hlo:=rounded_lower s w m hw (a:=a) (C:=(K+1:Nat)) ha (by positivity)
  change a*(exactD s w m B K:ℝ)≤gap s w m at hlo
  have hB' : (mass s m:ℝ)≤B := by exact_mod_cast hB
  have hconv (j:Nat) : a*((B+1)*j:Nat)=(j:ℝ) := by
    push_cast
    have h':a*((B:ℝ)+1)=1 := by simpa only [Nat.cast_add,Nat.cast_one] using ha1
    rw [←mul_assoc,h',one_mul]
  constructor
  · intro h
    have hh:(d:ℝ)≤K := by exact_mod_cast h
    rw [hd] at hlo
    have ht:a*(exactD s w m B K:ℝ)≤a*((B+1)*K:Nat) := by rw [hconv]; linarith
    exact_mod_cast (le_of_mul_le_mul_left ht ha)
  · intro h
    have hh:a*(exactD s w m B K:ℝ)≤(K:ℝ) := by
      rw [←hconv K]
      exact mul_le_mul_of_nonneg_left (by exact_mod_cast h) ha.le
    have hclip:=accepted_unclipped s w m ha (show (K:ℝ)<a*(atom a (K+1:Nat) (K+1:Nat):ℝ) by rw [hcap]; push_cast; linarith) hh
    have hup:=rounded_upper s w m ha hclip
    change gap s w m≤a*(exactD s w m B K:ℝ)+a*(mass s m:ℝ) at hup
    rw [hd] at hup
    have hhB:a*(mass s m:ℝ)<1 := by
      rw [←ha1]
      apply mul_lt_mul_of_pos_left _ ha
      push_cast
      linarith
    by_contra! hbad
    have hnat:K+1≤d := hbad
    have hreal : ((K+1:Nat):ℝ)≤d := by exact_mod_cast hnat
    push_cast at hreal
    linarith
theorem exact_recovery (hw:∀i∈s,0≤w i) (B K d:Nat)
    (hB:mass s m≤B) (hd:gap s w m=d) (hwin:d≤K) :
    ⌈(exactD s w m B K:ℝ)/(B+1:Nat)⌉₊ = d := by
  let a:ℝ:=1/(B+1:Nat)
  have ha:0<a := by dsimp [a]; positivity
  have ha1:a*(B+1:Nat)=1 := by dsimp [a]; field_simp
  have hclip:=gap_unclipped s w m hw (H:=(K:ℝ)) (C:=(K+1:Nat)) (by rw [hd]; exact_mod_cast hwin) (by push_cast; linarith)
  have hlo:=rounded_lower s w m hw (a:=a) (C:=(K+1:Nat)) ha (by positivity)
  have hup:=rounded_upper s w m ha hclip
  change a*(exactD s w m B K:ℝ)≤gap s w m at hlo
  change gap s w m≤a*(exactD s w m B K:ℝ)+a*(mass s m:ℝ) at hup
  rw [hd] at hlo hup
  have hhB:a*(mass s m:ℝ)<1 := by
    rw [←ha1]
    apply mul_lt_mul_of_pos_left _ ha
    push_cast
    have hh:(mass s m:ℝ)≤B := by exact_mod_cast hB
    linarith
  have h1:a*(exactD s w m B K:ℝ)=(exactD s w m B K:ℝ)/(B+1:Nat) := by dsimp [a]; ring
  rw [←h1]
  apply le_antisymm
  · exact Nat.ceil_le.mpr hlo
  · by_contra! hbad
    have hce:((⌈a*(exactD s w m B K:ℝ)⌉₊+1:Nat):ℝ)≤d := by exact_mod_cast hbad
    push_cast at hce
    have hle:=Nat.le_ceil (a*(exactD s w m B K:ℝ))
    linarith
theorem exact_zero (hw:∀i∈s,0≤w i) (B d:Nat) (hB:mass s m≤B) (hd:gap s w m=d) :
    d=0 ↔ exactD s w m B 0=0 := by
  simpa using exact_window s w m hw B 0 d hB hd
def approxStep (B:Nat) (ε H q:ℝ) : ℝ := ε*H/(q*B)
def approxD (B:Nat) (ε H q:ℝ) : Nat :=
  rounded s w m (approxStep B ε H q) (4*H)
def accepted (B:Nat) (ε H q:ℝ) : Prop :=
  approxD s w m B ε H q ≤ ⌊H/approxStep B ε H q⌋₊
theorem step_pos {B:Nat} (hB:0<B) {ε H q:ℝ} (he:0<ε) (hH:0<H) (hq:2≤q) :
    0<approxStep B ε H q := by unfold approxStep; positivity
theorem step_mass {B:Nat} (hB:0<B) {ε H q:ℝ} (hq:2≤q) :
    approxStep B ε H q*B=ε*H/q := by
  unfold approxStep
  field_simp
theorem step_small {B:Nat} (hB:0<B) {ε H q:ℝ} (_he:0<ε) (he1:ε≤1) (hH:0<H) (hq:2≤q) :
    approxStep B ε H q≤H/2 := by
  have hB':(1:ℝ)≤B := by exact_mod_cast hB
  unfold approxStep
  apply (div_le_iff₀ (by positivity : 0<q*(B:ℝ))).mpr
  have h1:ε*H≤H := by nlinarith
  have h2:2≤q*(B:ℝ) := by nlinarith [mul_nonneg (sub_nonneg.mpr hq) (sub_nonneg.mpr hB')]
  nlinarith [mul_nonneg (sub_nonneg.mpr h2) hH.le]
theorem acceptance_iff {B:Nat} (hB:0<B) {ε H q:ℝ} (he:0<ε) (hH:0<H) (hq:2≤q) :
    accepted s w m B ε H q ↔ approxStep B ε H q*(approxD s w m B ε H q:ℝ)≤H := by
  have ha:=step_pos hB he hH hq
  unfold accepted
  constructor
  · intro hd
    have hh: (approxD s w m B ε H q:ℝ)≤(⌊H/approxStep B ε H q⌋₊:Nat) := by exact_mod_cast hd
    have h:=hh.trans (Nat.floor_le (div_nonneg hH.le ha.le))
    simpa [mul_comm] using (le_div_iff₀ ha).mp h
  · intro hp
    apply Nat.le_floor
    apply (le_div_iff₀ ha).mpr
    simpa [mul_comm] using hp
theorem approx_true_pass (hw:∀i∈s,0≤w i) {B:Nat} (hB:0<B) {ε H q:ℝ}
    (he:0<ε) (hH:0<H) (hq:2≤q) (hg:gap s w m≤H) :
    accepted s w m B ε H q := by
  apply (acceptance_iff s w m hB he hH hq).mpr
  exact (rounded_lower s w m hw (step_pos hB he hH hq) (by positivity :0≤4*H)).trans hg
theorem approx_pass_error (hw:∀i∈s,0≤w i) {B:Nat} (hB:0<B) (hM:mass s m≤B)
    {ε H q:ℝ} (he:0<ε) (he1:ε≤1) (hH:0<H) (hq:2≤q)
    (hpass:accepted s w m B ε H q) :
    approxStep B ε H q*(approxD s w m B ε H q:ℝ)≤gap s w m ∧
    gap s w m≤approxStep B ε H q*(approxD s w m B ε H q:ℝ)+ε*H/q := by
  have ha:=step_pos hB he hH hq
  have hsmall:=step_small hB he he1 hH hq
  have hp:approxStep B ε H q*(rounded s w m (approxStep B ε H q) (4*H):ℝ)≤H :=
    (acceptance_iff s w m hB he hH hq).mp hpass
  have hsep:H<approxStep B ε H q*(atom (approxStep B ε H q) (4*H) (4*H):ℝ) := by
    have hk:=atom_error ha (show 4*H≤4*H from le_rfl)
    linarith
  have hclip:=accepted_unclipped s w m ha hsep hp
  refine ⟨rounded_lower s w m hw ha (by positivity),?_⟩
  have hup:=rounded_upper s w m ha hclip
  have hmass:approxStep B ε H q*(mass s m:ℝ)≤ε*H/q := by
    rw [←step_mass hB hq]
    exact mul_le_mul_of_nonneg_left (by exact_mod_cast hM) ha.le
  change gap s w m≤approxStep B ε H q*(approxD s w m B ε H q:ℝ)+approxStep B ε H q*(mass s m:ℝ) at hup
  linarith
theorem approx_pass_limit (hw:∀i∈s,0≤w i) {B:Nat} (hB:0<B) (hM:mass s m≤B)
    {ε H q:ℝ} (he:0<ε) (he1:ε≤1) (hH:0<H) (hq:2≤q)
    (hpass:accepted s w m B ε H q) :
    gap s w m≤H+ε*H/q := by
  have h1:=(approx_pass_error s w m hw hB hM he he1 hH hq hpass).2
  have h2:=(acceptance_iff s w m hB he hH hq).mp hpass
  linarith
theorem approx_atom_bound {B:Nat} (hB:0<B) {ε H q:ℝ} (he:0<ε) (hH:0<H) (hq:2≤q) {x:ℝ}
    (hx:0≤x) : (atom (approxStep B ε H q) (4*H) x:ℝ)≤4*q*B/ε := by
  have ha:=step_pos hB he hH hq
  have h1:approxStep B ε H q*(atom (approxStep B ε H q) (4*H) x:ℝ)≤4*H :=
    (atom_floor_bound ha (by positivity) hx).trans (min_le_right _ _)
  apply (le_div_iff₀ he).mpr
  unfold approxStep at h1
  have hpos:0<q*(B:ℝ) := by positivity
  have h2:= (div_mul_eq_mul_div (ε*H) (q*B) (atom (ε*H/(q*B)) (4*H) x:ℝ))
  rw [h2] at h1
  have h3 := (div_le_iff₀ hpos).mp h1
  have h4 : 0< H := hH
  have hh : (atom (ε*H/(q*B)) (4*H) x:ℝ)*ε≤4*q*B := by
    apply le_of_mul_le_mul_right _ h4
    nlinarith
  exact hh
theorem first_guess_approx (hw:∀i∈s,0≤w i) {B:Nat} (hB:0<B) (hM:mass s m≤B)
    (mstar:ι→Nat) {ε H:ℝ} (he:0<ε) (he1:ε≤1) (hH:0<H)
    (hguess:H≤2*gap s w mstar) (hpass:accepted s w m B ε H 2)
    (hmin:approxD s w m B ε H 2≤approxD s w mstar B ε H 2) :
    gap s w m≤(1+ε)*gap s w mstar := by
  have h1:=(approx_pass_error s w m hw hB hM he he1 hH (by norm_num : (2:ℝ)≤2) hpass).2
  have h2:=rounded_lower s w mstar hw (step_pos hB he hH (by norm_num : (2:ℝ)≤2)) (by positivity :0≤4*H)
  change approxStep B ε H 2*(approxD s w mstar B ε H 2:ℝ)≤gap s w mstar at h2
  have h3:approxStep B ε H 2*(approxD s w m B ε H 2:ℝ)≤approxStep B ε H 2*(approxD s w mstar B ε H 2:ℝ) :=
    mul_le_mul_of_nonneg_left (by exact_mod_cast hmin) (step_pos hB he hH (by norm_num : (2:ℝ)≤2)).le
  nlinarith [mul_le_mul_of_nonneg_left hguess he.le]
theorem pareto_positive_coordinate (hw:∀i∈s,0≤w i) {B:Nat} (hB:0<B) (hM:mass s m≤B)
    (mstar:ι→Nat) {ε H:ℝ} (he:0<ε) (he1:ε≤1) (hH:0<H)
    (hguess:H≤(1+ε/4)*gap s w mstar) (hpass:accepted s w m B ε H 4) :
    gap s w m≤(1+ε)*gap s w mstar := by
  have h1:=approx_pass_limit s w m hw hB hM he he1 hH (by norm_num : (2:ℝ)≤4) hpass
  have hg:=gap_nonneg s w mstar hw
  have h2 : (1+ε/4)^2≤1+ε := by nlinarith [mul_nonneg he.le (sub_nonneg.mpr he1)]
  calc gap s w m≤(1+ε/4)*H := by nlinarith
    _≤(1+ε/4)*((1+ε/4)*gap s w mstar) := mul_le_mul_of_nonneg_left hguess (by positivity)
    _=(1+ε/4)^2*gap s w mstar := by ring
    _≤(1+ε)*gap s w mstar := mul_le_mul_of_nonneg_right h2 hg
theorem pareto_all_coordinates {J I:Type*} (S:J→Finset I) (W:J→I→ℝ) (M N:J→I→Nat)
    (B:J→Nat) (H:J→ℝ) (d:J→Nat) {ε:ℝ} (he:0<ε) (he1:ε≤1)
    (hw:∀ j i,i∈S j→0≤W j i) (hb:∀j,0<B j)
    (hm:∀j,mass (S j) (M j)≤B j) (hd:∀j,gap (S j) (W j) (M j)=d j)
    (hc:∀j, (gap (S j) (W j) (N j)=0 ∧ exactD (S j) (W j) (M j) (B j) 0=0) ∨
      (0<H j ∧ H j≤(1+ε/4)*gap (S j) (W j) (N j) ∧ accepted (S j) (W j) (M j) (B j) ε (H j) 4)) :
    ∀j, gap (S j) (W j) (M j)≤(1+ε)*gap (S j) (W j) (N j) ∧
      (gap (S j) (W j) (N j)=0→gap (S j) (W j) (M j)=0) := by
  intro j
  rcases hc j with ⟨hz,hpass⟩|⟨hH,hguess,hpass⟩
  · have hz' := (exact_zero (S j) (W j) (M j) (hw j) (B j) (d j) (hm j) (hd j)).mpr hpass
    rw [hd j,hz',hz]
    simp
  · have h:=pareto_positive_coordinate (S j) (W j) (M j) (hw j) (hb j) (hm j) (N j) he he1 hH hguess hpass
    refine ⟨h,?_⟩
    intro hz
    rw [hz,mul_zero] at h
    exact le_antisymm h (gap_nonneg (S j) (W j) (M j) (hw j))
section CostAssembly
variable {E J : Type*} [DecidableEq E] (T:Finset J) (S:Finset E) (A:J→Finset E)
def cutMultiplicity (j:J) : Nat := (S∩A j).card
theorem sum_incidence (z:J→Nat) :
    ∑e∈S,∑j∈T,(if e∈A j then z j else 0) =
    ∑j∈T,cutMultiplicity S A j*z j := by
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro j hj
  rw [←Finset.sum_filter]
  rw [Finset.sum_const,nsmul_eq_mul]
  congr 1
theorem sum_complement_incidence (z:J→Nat) :
    ∑e∈S,∑j∈T,(if e∉A j then z j else 0) =
    ∑j∈T,(S.card-cutMultiplicity S A j)*z j := by
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro j hj
  rw [←Finset.sum_filter,Finset.sum_const,nsmul_eq_mul]
  congr 1
  have h1: S.filter (fun e=>e∉A j)=S\A j := by ext e; simp
  rw [h1,Finset.card_sdiff]
  simp [cutMultiplicity,Finset.inter_comm]
def matchingCost (p:E→Nat) (z:J→Nat) (e:E) : Nat :=
  p e+∑j∈T,if e∈A j then z j else 0
def matchingBaseline (z:J→Nat) : Nat := ∑j∈T,z j
theorem matching_cost_identity (p:E→Nat) (z:J→Nat) (h:∀j∈T,1≤cutMultiplicity S A j) :
    (∑e∈S,matchingCost T A p z e)=matchingBaseline T z+(∑e∈S,p e)+
      ∑j∈T,(cutMultiplicity S A j-1)*z j := by
  unfold matchingCost matchingBaseline
  rw [Finset.sum_add_distrib,sum_incidence T S A z]
  have h1:∑j∈T,cutMultiplicity S A j*z j=∑j∈T,z j+(∑j∈T,(cutMultiplicity S A j-1)*z j) := by
    rw [←Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro j hj
    have he:=Nat.sub_add_cancel (h j hj)
    calc cutMultiplicity S A j*z j=((cutMultiplicity S A j-1)+1)*z j:=by rw [he]
      _=z j+(cutMultiplicity S A j-1)*z j:=by ring
  omega
def matroidCost (p:E→Nat) (z:J→Nat) (e:E) : Nat :=
  p e+∑j∈T,if e∉A j then z j else 0
def matroidBaseline (r:Nat) (rank:J→Nat) (z:J→Nat) : Nat := ∑j∈T,(r-rank j)*z j
theorem matroid_cost_identity (p:E→Nat) (z:J→Nat) (r:Nat) (rank:J→Nat)
    (hr:S.card=r) (h:∀j∈T,cutMultiplicity S A j≤rank j∧rank j≤r) :
    (∑e∈S,matroidCost T A p z e)=matroidBaseline T r rank z+(∑e∈S,p e)+
      ∑j∈T,(rank j-cutMultiplicity S A j)*z j := by
  unfold matroidCost matroidBaseline
  rw [Finset.sum_add_distrib,sum_complement_incidence T S A z,hr]
  have h1:∑j∈T,(r-cutMultiplicity S A j)*z j=∑j∈T,(r-rank j)*z j+(∑j∈T,(rank j-cutMultiplicity S A j)*z j) := by
    rw [←Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro j hj
    obtain ⟨ha,hb⟩:=h j hj
    rw [←Nat.add_mul]
    congr 1
    omega
  omega
theorem cost_bound (p:E→Nat) (z:J→Nat) (P:Nat) (hp:∀e,p e≤P) (hz:∀j∈T,z j≤P) (e:E) :
    matchingCost T A p z e≤P*(T.card+1)∧matroidCost T A p z e≤P*(T.card+1) := by
  unfold matchingCost matroidCost
  have h1:∑ j∈T,(if e∈A j then z j else 0)≤∑j∈T,P := by
    apply Finset.sum_le_sum
    intro j hj
    split <;> simp [hz j hj]
  have h2:∑ j∈T,(if e∉A j then z j else 0)≤∑j∈T,P := by
    apply Finset.sum_le_sum
    intro j hj
    split <;> simp [hz j hj]
  simp only [Finset.sum_const,nsmul_eq_mul] at h1 h2
  constructor <;> nlinarith [hp e]
end CostAssembly
theorem geometric_guess {b d:ℝ} (hb:1<b) (hd:1≤d) :
    ∃ k:Nat,d≤b^k∧b^k≤b*d := by
  classical
  have hex : ∃ k:Nat,d≤b^k := by obtain ⟨k,h⟩:=pow_unbounded_of_one_lt d hb; exact ⟨k,h.le⟩
  let k := Nat.find hex
  have hk:d≤b^k := Nat.find_spec hex
  refine ⟨k,hk,?_⟩
  cases h:k with
  | zero=>rw [pow_zero]; nlinarith
  | succ n=>
    have hn:n<k := by rw [h]; omega
    have hh:b^n<d := lt_of_not_ge (Nat.find_min hex hn)
    rw [pow_succ]
    simpa [mul_comm] using (mul_lt_mul_of_pos_right hh (by linarith :0<b)).le
theorem first_power_bound {d:ℝ} (hd:1≤d) (P:Nat→Prop)
    (hp:∀ k,d≤(2:ℝ)^k→P k) {k:Nat} (hprev:∀j<k,¬P j) :
    (2:ℝ)^k≤2*d := by
  cases k with
  | zero=>simp; linarith
  | succ n=>
    have hh:¬d≤(2:ℝ)^n := fun h=>hprev n (Nat.lt_succ_self n) (hp n h)
    rw [pow_succ]
    linarith
namespace Fisher
def step (l x:Bool) : Bool := !(l ^^ x)
def endpoint (l:Bool) : List Bool→Bool
  | []=>l
  | x::xs=>endpoint (step l x) xs
def parity : List Bool→Bool
  | []=>false
  | x::xs=>x ^^ parity xs
theorem endpoint_formula (l:Bool) (xs:List Bool) :
    endpoint l xs = (l ^^ (decide (xs.length%2=1)) ^^ parity xs) := by
  induction xs generalizing l with
  | nil=>cases l <;> rfl
  | cons x xs ih=>
    rw [endpoint,ih]
    simp only [List.length_cons,parity]
    have h:decide ((xs.length+1)%2=1) = !decide (xs.length%2=1) := by
      by_cases h:xs.length%2=1
      · have h':(xs.length+1)%2≠1 := by omega
        simp [h,h']
      · have h':(xs.length+1)%2=1 := by omega
        simp [h,h']
    rw [h]
    cases l <;> cases x <;> cases (decide (xs.length%2=1)) <;> cases (parity xs) <;> rfl
theorem endpoint_condition (xs:List Bool) :
    endpoint false xs=false ↔ parity xs=decide (xs.length%2=1) := by
  rw [endpoint_formula]
  cases (decide (xs.length%2=1)) <;> cases (parity xs) <;> decide
def validChain : Bool→List Bool→List Bool→Prop
  | l,[],rs => rs=[] ∧ l=false
  | l,x::xs,rs => ∃r rest,rs=r::rest ∧ (l ^^ r ^^ x)=true ∧ validChain r xs rest
def trace (l:Bool) : List Bool→List Bool
  | []=>[]
  | x::xs=>step l x :: trace (step l x) xs
theorem step_unique (l x r:Bool) : (l ^^ r ^^ x)=true ↔ r=step l x := by
  cases l <;> cases x <;> cases r <;> decide
theorem chain_exact (l:Bool) (xs rs:List Bool) :
    validChain l xs rs ↔ rs=trace l xs ∧ endpoint l xs=false := by
  induction xs generalizing l rs with
  | nil=>rfl
  | cons x xs ih=>
    rw [validChain,trace,endpoint]
    constructor
    · rintro ⟨r,rest,rfl,h,ht⟩
      have hr: r=step l x := (step_unique l x r).mp h
      subst r
      obtain ⟨e,hend⟩ := (ih _ _).mp ht
      exact ⟨by rw [e],hend⟩
    · rintro ⟨rfl,he⟩
      refine ⟨step l x,trace (step l x) xs,rfl,(step_unique l x _).mpr rfl,?_⟩
      exact (ih _ _).mpr ⟨rfl,he⟩
theorem chain_exists_unique (xs:List Bool) :
    (∃! rs,validChain false xs rs) ↔ parity xs=decide (xs.length%2=1) := by
  rw [←endpoint_condition]
  constructor
  · rintro ⟨rs,hr,_⟩
    exact (chain_exact false xs rs).mp hr|>.2
  · intro h
    exact ⟨trace false xs,(chain_exact false xs _).mpr ⟨rfl,h⟩,
      fun rs hr=>(chain_exact false xs rs).mp hr|>.1⟩
def bN (x:Bool) : Nat := if x then 1 else 0
def triangleValid (l r x:Bool) (p:Bool×Bool×Bool) : Prop :=
    bN l+bN p.1+bN p.2.1=1 ∧ bN r+bN p.1+bN p.2.2=1 ∧ bN x+bN p.2.1+bN p.2.2=1
def triangleEdges (l r x:Bool) : Bool×Bool×Bool :=
  (!(l||r),!(l||x),!(r||x))
theorem triangle_unique (l r x:Bool) (p:Bool×Bool×Bool) :
    triangleValid l r x p ↔ (l ^^ r ^^ x)=true ∧ p=triangleEdges l r x := by
  rcases p with ⟨a,b,c⟩
  cases l <;> cases r <;> cases x <;> cases a <;> cases b <;> cases c <;> simp [triangleValid,bN,triangleEdges]
theorem parity_count (xs:List Bool) :
    parity xs=decide (xs.countP id %2=1) := by
  induction xs with
  | nil=>rfl
  | cons x xs ih=>
    rw [parity,ih]
    cases x with
    | false=>simp
    | true=>
      simp only [List.countP_cons,id,if_true]
      have h:decide ((xs.countP id+1)%2=1)= !decide (xs.countP id%2=1) := by
        by_cases h:xs.countP id%2=1
        · have h':(xs.countP id+1)%2≠1 := by omega
          simp [h,h']
        · have h':(xs.countP id+1)%2=1 := by omega
          simp [h,h']
      rw [h]
      cases decide (xs.countP id%2=1) <;> rfl
theorem chain_count_condition (xs:List Bool) :
    (∃! rs,validChain false xs rs) ↔ xs.countP id %2=xs.length%2 := by
  rw [chain_exists_unique,parity_count]
  constructor
  · intro h
    by_cases h1:xs.countP id%2=1
    · have h2:xs.length%2=1 := by simpa [h1] using h.symm
      rw [h1,h2]
    · have h2:xs.length%2≠1 := by simpa [h1] using h.symm
      omega
  · intro h
    rw [h]
end Fisher
end
end GapCompression

#print axioms GapCompression.gap_nonneg
#print axioms GapCompression.gap_ge_atom
#print axioms GapCompression.atom_floor_bound
#print axioms GapCompression.atom_error
#print axioms GapCompression.rounded_lower
#print axioms GapCompression.rounded_upper
#print axioms GapCompression.rounded_ge_atom
#print axioms GapCompression.accepted_unclipped
#print axioms GapCompression.gap_unclipped
#print axioms GapCompression.exact_atom
#print axioms GapCompression.exact_cap
#print axioms GapCompression.exact_floor_le
#print axioms GapCompression.exact_window
#print axioms GapCompression.exact_recovery
#print axioms GapCompression.exact_zero
#print axioms GapCompression.step_pos
#print axioms GapCompression.step_mass
#print axioms GapCompression.step_small
#print axioms GapCompression.acceptance_iff
#print axioms GapCompression.approx_true_pass
#print axioms GapCompression.approx_pass_error
#print axioms GapCompression.approx_pass_limit
#print axioms GapCompression.approx_atom_bound
#print axioms GapCompression.first_guess_approx
#print axioms GapCompression.pareto_positive_coordinate
#print axioms GapCompression.pareto_all_coordinates
#print axioms GapCompression.sum_incidence
#print axioms GapCompression.sum_complement_incidence
#print axioms GapCompression.matching_cost_identity
#print axioms GapCompression.matroid_cost_identity
#print axioms GapCompression.cost_bound
#print axioms GapCompression.geometric_guess
#print axioms GapCompression.first_power_bound
#print axioms GapCompression.Fisher.endpoint_formula
#print axioms GapCompression.Fisher.endpoint_condition
#print axioms GapCompression.Fisher.step_unique
#print axioms GapCompression.Fisher.chain_exact
#print axioms GapCompression.Fisher.chain_exists_unique
#print axioms GapCompression.Fisher.triangle_unique
#print axioms GapCompression.Fisher.parity_count
#print axioms GapCompression.Fisher.chain_count_condition
