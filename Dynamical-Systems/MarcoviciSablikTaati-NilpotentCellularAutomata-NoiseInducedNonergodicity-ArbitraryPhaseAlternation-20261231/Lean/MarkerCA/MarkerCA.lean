import Mathlib.Tactic

open Finset
open scoped BigOperators
namespace MarkerCA
variable {A H : Type*} [AddCommGroup H]

abbrev Site (H : Type*) := ℤ × H
abbrev Config (A H : Type*) := Site H → Option A

def decode (a0 : A) : Option A → A
  | none => a0
  | some a => a

def marker : Option A → Bool
  | none => true
  | some _ => false

def gateOffset {K : ℕ} (j : Fin K) : Site H := ((j.val : ℤ)+1, 0)

def dataOffset (K : ℕ) (v : Site H) : Site H := ((K : ℤ)+1) • v

def F {K m : ℕ} (a0 : A) (N : Fin m → Site H) (t : (Fin m → A) → A)
    (g : (Fin K → Bool) → Bool) (z : Config A H) : Config A H := fun i =>
  some (if g (fun j => marker (z (i + gateOffset j))) then
      t (fun v => decode a0 (z (i + dataOffset K (N v)))) else a0)

theorem F_no_marker {K m : ℕ} (a0 : A) (N : Fin m → Site H) (t : (Fin m → A) → A)
    (g : (Fin K → Bool) → Bool) (z : Config A H) (i : Site H) :
    marker (F a0 N t g z i) = false := rfl

theorem F_two_steps {K m : ℕ} (a0 : A) (N : Fin m → Site H) (t : (Fin m → A) → A)
    (g : (Fin K → Bool) → Bool) (hzero : g (fun _ => false) = false)
    (z : Config A H) : F a0 N t g (F a0 N t g z) = fun _ => some a0 := by
  funext i
  simp [F, marker,hzero]

def residueSite (K : ℕ) (r x : Site H) := r + dataOffset K x

theorem same_class_data {K : ℕ} (r x v : Site H) :
    residueSite K r x + dataOffset K v = residueSite K r (x+v) := by
  simp [residueSite,dataOffset,smul_add,add_assoc]

theorem offset_mod {K : ℕ} (r x : Site H) (j : Fin K) :
    (((residueSite K r x + gateOffset j).1 - r.1) % ((K : ℤ)+1)) = (j.val : ℤ)+1 := by
  have hp : 0 < (K : ℤ)+1 := by positivity
  have hj : (j.val : ℤ)+1 < (K : ℤ)+1 := by exact_mod_cast Nat.add_lt_add_right j.isLt 1
  have hnon : 0 ≤ (j.val : ℤ)+1 := by positivity
  change ((r.1 + ((K : ℤ)+1)*x.1 + ((j.val : ℤ)+1) - r.1) % ((K : ℤ)+1)) = _
  rw [show r.1+((K : ℤ)+1)*x.1+((j.val : ℤ)+1)-r.1 = ((K : ℤ)+1)*x.1+((j.val : ℤ)+1) by ring]
  simp [Int.add_emod,Int.emod_eq_of_lt hnon hj]

theorem residue_mod {K : ℕ} (r x : Site H) :
    (((residueSite K r x).1-r.1) % ((K : ℤ)+1)) = 0 := by
  change ((r.1+((K : ℤ)+1)*x.1-r.1) % ((K : ℤ)+1))=0
  rw [show r.1+((K : ℤ)+1)*x.1-r.1=((K : ℤ)+1)*x.1 by ring]
  exact Int.mul_emod_right _ _

theorem gate_outside_class {K : ℕ} (r x y : Site H) (j : Fin K) :
    residueSite K r x + gateOffset j ≠ residueSite K r y := by
  intro h
  have hh := offset_mod r x j
  rw [h,residue_mod] at hh
  omega

theorem gate_sites_distinct {K : ℕ} (r x y : Site H) (i j : Fin K)
    (h : residueSite K r x + gateOffset i = residueSite K r y + gateOffset j) :
    i=j ∧ residueSite K r x=residueSite K r y := by
  have hh := offset_mod r x i
  rw [h,offset_mod] at hh
  have hij : i=j := Fin.ext (by omega)
  subst j
  exact ⟨rfl, add_right_cancel h⟩


/-- If a passing tuple exists and the base's constant-a1 tuple does not give a0,
    the reserved-marker lift has exact nilpotency time two (not one). -/
theorem F_not_constant {K m : ℕ} (a0 a1 : A) (N : Fin m → Site H)
    (t : (Fin m → A) → A) (g : (Fin K → Bool) → Bool)
    (hzero : g (fun _ => false) = false) (b : Fin K → Bool) (hb : g b=true)
    (ht : t (fun _ => a1) ≠ a0) :
    ∃ z w : Config A H, F a0 N t g z ≠ F a0 N t g w := by
  classical
  let z : Config A H := fun p => if ∃ j : Fin K, gateOffset j=p ∧ b j=true then none else some a1
  have hgate (i : Fin K) : marker (z (gateOffset i)) = b i := by
    have hh (j : Fin K) (h : (gateOffset j : Site H)=gateOffset i) : j=i := by
      have hf := congrArg Prod.fst h
      exact Fin.ext (by change (j.val : ℤ)+1=(i.val : ℤ)+1 at hf; omega)
    dsimp [z]
    split
    · obtain ⟨j,hj,hbj⟩ := ‹∃ j : Fin K, gateOffset j = gateOffset i ∧ b j=true›
      rw [hh j hj] at hbj
      exact hbj.symm
    · cases hbi : b i
      · rfl
      · exact False.elim (‹¬∃ j : Fin K, gateOffset j = gateOffset i ∧ b j=true› ⟨i,rfl,hbi⟩)
  have hdata (v : Fin m) : decode a0 (z (dataOffset K (N v)))=a1 := by
    dsimp [z]
    split
    · obtain ⟨j,hj,_⟩ := ‹∃ j : Fin K, gateOffset j = dataOffset K (N v) ∧ b j=true›
      exact False.elim (gate_outside_class (K:=K) (0 : Site H) 0 (N v) j (by simpa [residueSite,dataOffset] using hj))
    · rfl
  refine ⟨z, fun _ => some a0, ?_⟩
  intro h
  have hh := congrFun h 0
  simp only [F,zero_add,marker,hzero,Bool.false_eq_true,if_false] at hh
  change some (if g (fun j => marker (z (gateOffset j))) then t (fun v => decode a0 (z (dataOffset K (N v)))) else a0) = some a0 at hh
  simp_rw [hgate,hdata,hb,if_true] at hh
  exact ht (Option.some.inj hh)


section GateDesign

noncomputable def bit (b : Bool) : ℝ := if b then 1 else 0
noncomputable def w (p : ℝ) (b : Bool) : ℝ := if b then p else 1-p
noncomputable def weight {K : ℕ} (p : ℝ) (x : Fin K → Bool) : ℝ := ∏ j, w p (x j)
noncomputable def expect {K : ℕ} (p : ℝ) (f : (Fin K → Bool) → ℝ) : ℝ :=
  ∑ x, weight p x * f x

theorem weight_nonneg {K : ℕ} {p : ℝ} (hp : 0≤p) (hp1:p≤1) (x : Fin K → Bool) :
    0≤weight p x := by
  apply Finset.prod_nonneg
  intro i _; cases x i <;> simp [w] <;> linarith

theorem expect_prod {K : ℕ} (p : ℝ) (f : Fin K → Bool → ℝ) :
    expect p (fun x => ∏ j, f j (x j)) = ∏ j, ∑ b : Bool, w p b * f j b := by
  unfold expect weight
  simp_rw [← Finset.prod_mul_distrib]
  exact (Fintype.prod_sum (fun j b => w p b * f j b)).symm

theorem w_sum (p : ℝ) : ∑ b : Bool, w p b = 1 := by
  simp [w]

theorem w_center (p : ℝ) : ∑ b : Bool, w p b * (bit b-p)=0 := by
  simp [w,bit]; ring

theorem w_center_sq (p : ℝ) : ∑ b : Bool, w p b * (bit b-p)^2=p*(1-p) := by
  simp [w,bit]; ring

theorem expect_one (K : ℕ) (p : ℝ) : expect (K:=K) p (fun _ => 1)=1 := by
  have h := expect_prod (K:=K) p (fun _ _ => 1)
  simpa only [Finset.prod_const_one,mul_one,w_sum] using h

theorem expect_center_pair {K : ℕ} (p : ℝ) (i j : Fin K) :
    expect p (fun x => (bit (x i)-p)*(bit (x j)-p)) = if i=j then p*(1-p) else 0 := by
  classical
  by_cases h : i=j
  · subst j
    let f (k : Fin K) (b : Bool) := if k=i then (bit b-p)^2 else 1
    have hh (x : Fin K → Bool) : (∏ k, f k (x k)) = (bit (x i)-p)*(bit (x i)-p) := by
      simp [f, sq]
    simp_rw [← hh,expect_prod]
    have hs (k : Fin K) : (∑ b : Bool, w p b * f k b) = if k=i then p*(1-p) else 1 := by
      by_cases hk : k=i
      · subst k; simp only [f,if_pos rfl,w_center_sq,if_true]
      · simp only [f,if_neg hk,mul_one,w_sum]
    simp_rw [hs]; simp
  · let f (k : Fin K) (b : Bool) := if k=i then bit b-p else if k=j then bit b-p else 1
    have hf (k : Fin K) (b : Bool) : f k b = (if k=i then bit b-p else 1)*(if k=j then bit b-p else 1) := by
      by_cases hi : k=i
      · subst k; simp [f,h]
      · by_cases hj : k=j <;> simp [f,hi,hj,Ne.symm h]
    have hh (x : Fin K → Bool) : (∏ k, f k (x k)) = (bit (x i)-p)*(bit (x j)-p) := by
      simp_rw [hf,Finset.prod_mul_distrib]; simp
    simp_rw [← hh,expect_prod]
    have hz : (∑ b : Bool, w p b * f i b)=0 := by simp only [f,if_pos rfl,w_center]
    rw [if_neg h]
    exact Finset.prod_eq_zero (Finset.mem_univ i) hz

theorem expect_sum_center_sq (K : ℕ) (p : ℝ) :
    expect p (fun x : Fin K → Bool => (∑ j, (bit (x j)-p))^2) = (K : ℝ)*p*(1-p) := by
  classical
  let z (x : Fin K → Bool) (i : Fin K) := bit (x i)-p
  calc
    expect p (fun x : Fin K → Bool => (∑ j, (bit (x j)-p))^2) =
        ∑ x : Fin K → Bool, ∑ i, ∑ j, weight p x * (z x i*z x j) := by
      unfold expect
      apply Finset.sum_congr rfl
      intro x _
      change weight p x * (∑ i,z x i)^2 = _
      rw [sq,Finset.sum_mul]
      rw [Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro i _
      rw [← mul_assoc,Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro j _; ring
    _ = ∑ i, ∑ j, expect p (fun x => z x i*z x j) := by
      rw [Finset.sum_comm]
      apply Finset.sum_congr rfl
      intro i _
      exact Finset.sum_comm
    _ = (K : ℝ)*p*(1-p) := by
      simp_rw [z,expect_center_pair]
      simp; ring


noncomputable def avg {K : ℕ} (x : Fin K → Bool) : ℝ := (∑ j, bit (x j))/(K : ℝ)
noncomputable def success {K : ℕ} (p : ℝ) (g : (Fin K → Bool) → Bool) : ℝ :=
  expect p (fun x => if g x then 1 else 0)

theorem success_nonneg {K : ℕ} (p : ℝ) (hp : 0≤p) (hp1 : p≤1) (g : (Fin K → Bool) → Bool) :
    0≤success p g := by
  unfold success expect
  apply Finset.sum_nonneg
  intro x _; apply mul_nonneg (weight_nonneg hp hp1 x); change 0 ≤ if g x then (1:ℝ) else 0; split <;> positivity

theorem success_complement {K : ℕ} (p : ℝ) (g : (Fin K → Bool) → Bool) :
    success p (fun x => !g x) = 1-success p g := by
  calc
    success p (fun x => !g x) = expect (K:=K) p (fun _ => 1)-success p g := by
      unfold success expect
      rw [← Finset.sum_sub_distrib]
      apply Finset.sum_congr rfl
      intro x _; cases gx : g x <;> simp [gx]
    _ = 1-success p g := by rw [expect_one]

theorem cheby_gate {K : ℕ} (hK : 0<K) (p a : ℝ) (hp:0≤p) (hp1:p≤1) (ha:0<a)
    (g : (Fin K → Bool) → Bool) (hg : ∀ x, g x=true → a ≤ |avg x-p|) :
    success p g ≤ 1/(4*(K : ℝ)*a^2) := by
  have hKr : 0<(K : ℝ) := by exact_mod_cast hK
  have hden : 0<4*(K : ℝ)*a^2 := by positivity
  have hvar := expect_sum_center_sq K p
  have hpt (x : Fin K → Bool) : (if g x then 1 else 0 : ℝ) * ((K : ℝ)^2*a^2)
      ≤ (∑ j, (bit (x j)-p))^2 := by
    cases h : g x
    · simp; positivity
    · have hdev := hg x h
      have hdev2 : a^2 ≤ (avg x-p)^2 := by
        have hh : a^2 ≤ |avg x-p|^2 := by nlinarith [abs_nonneg (avg x-p)]
        simpa [sq_abs] using hh
      have hsum : (∑ j, (bit (x j)-p)) = (K : ℝ)*(avg x-p) := by
        rw [Finset.sum_sub_distrib]; simp [avg]; field_simp
      rw [hsum,mul_pow]; simp
      exact mul_le_mul_of_nonneg_left hdev2 (sq_nonneg _)
  have hs : success p g * ((K : ℝ)^2*a^2) ≤ (K : ℝ)*p*(1-p) := by
    rw [← hvar]
    unfold success expect
    rw [Finset.sum_mul]
    apply Finset.sum_le_sum
    intro x _; rw [mul_assoc]; exact mul_le_mul_of_nonneg_left (hpt x) (weight_nonneg hp hp1 _)
  have hb : p*(1-p)≤1/4 := by nlinarith [sq_nonneg (p-1/2)]
  have hs' : success p g * ((K : ℝ)^2*a^2) ≤ (K : ℝ)*(1/4) := by
    calc
      _ ≤ (K : ℝ)*p*(1-p) := hs
      _ = (K : ℝ)*(p*(1-p)) := by ring
      _ ≤ _ := mul_le_mul_of_nonneg_left hb hKr.le
  apply (le_div_iff₀ hden).2
  have heq : (K : ℝ)*(success p g*(4*(K : ℝ)*a^2)) = 4*(success p g*((K : ℝ)^2*a^2)) := by ring
  apply le_of_mul_le_mul_left _ hKr
  rw [heq,mul_one]
  nlinarith

/-- A single actual gate for arbitrary separated prescriptions of marker means. -/
noncomputable def bandGate {K : ℕ} (good : Set ℝ) (a:ℝ) (x : Fin K → Bool) : Bool :=
  @ite Bool (∃ p∈good, |avg x-p|<a) (Classical.propDecidable _) true false

theorem band_zero {K : ℕ} (good : Set ℝ) (a:ℝ) (hgap : ∀ p∈good, a≤p) :
    bandGate (K:=K) good a (fun _ => false)=false := by
  unfold bandGate
  split
  · obtain ⟨p,hp,hdev⟩ := ‹∃ p∈good, |avg (fun _ : Fin K => false)-p|<a›
    have he : avg (fun _ : Fin K => false)=0 := by simp [avg,bit]
    rw [he,zero_sub,abs_neg] at hdev
    have hh := hgap p hp
    linarith [le_abs_self p]
  · rfl

theorem band_good {K : ℕ} (hK : 0<K) (good : Set ℝ) (a:ℝ) (ha:0<a)
    (p:ℝ) (hp : p∈good) (hp0:0≤p) (hp1:p≤1) :
    1-success p (bandGate (K:=K) good a) ≤ 1/(4*(K : ℝ)*a^2) := by
  rw [← success_complement]
  apply cheby_gate hK p a hp0 hp1 ha
  intro x hx
  by_contra! hn
  have h : bandGate good a x=true := by
    unfold bandGate; exact if_pos ⟨p,hp,hn⟩
  simp [h] at hx

theorem band_bad {K : ℕ} (hK : 0<K) (good : Set ℝ) (a:ℝ) (ha:0<a)
    (p:ℝ) (hp0:0≤p) (hp1:p≤1) (hgap : ∀ q∈good, 2*a≤|p-q|) :
    success p (bandGate (K:=K) good a) ≤ 1/(4*(K : ℝ)*a^2) := by
  apply cheby_gate hK p a hp0 hp1 ha
  intro x hx
  unfold bandGate at hx
  split at hx
  · obtain ⟨q,hq,hdev⟩ := ‹∃ p∈good, |avg x-p|<a›
    have hh := hgap q hq
    have htri : |p-q| ≤ |avg x-p|+|avg x-q| := by
      rw [abs_sub_comm (avg x) p]
      exact abs_sub_le p (avg x) q
    linarith
  · contradiction


theorem continuous_success {K : ℕ} (g : (Fin K → Bool) → Bool) : Continuous (fun p : ℝ => success p g) := by
  unfold success expect weight w
  apply continuous_finset_sum _
  intro x _
  apply Continuous.mul _ continuous_const
  apply continuous_finset_prod _
  intro j _
  cases x j <;> simp <;> fun_prop

/-- Gate design for one fixed alphabet and arbitrary separated sets of noise rates.
    `alphabetSize` is the full size (three for binary data and reserved marker).
    The robust-error and contraction inequalities are exactly those of the lifting theorem. -/
theorem separated_gate_design (alphabetSize m : ℕ) (hsize : 1≤alphabetSize)
    (κ a : ℝ) (hκ : 0<κ) (hκ1 : κ≤1) (ha : 0<a) (good bad : Set ℝ)
    (hgood : ∀ ε∈good, 0<ε ∧ ε<κ/2 ∧ a≤ε/(alphabetSize : ℝ))
    (hbad : ∀ ε∈bad, 0≤ε ∧ ε≤1)
    (hsep : ∀ ε∈bad, ∀ η∈good, 2*a ≤ |ε/(alphabetSize : ℝ)-η/(alphabetSize : ℝ)|) :
    ∃ (K : ℕ) (g : (Fin K → Bool) → Bool), 0<K ∧ g (fun _ => false)=false ∧
      (∀ ε∈good, 1-(1-ε)*success (ε/(alphabetSize : ℝ)) g < κ) ∧
      (∀ ε∈bad, (m : ℝ)*(1-ε)*success (ε/(alphabetSize : ℝ)) g < 1) := by
  have hsr : 1 ≤ (alphabetSize : ℝ) := by exact_mod_cast hsize
  have hsz : 0 < (alphabetSize : ℝ) := lt_of_lt_of_le zero_lt_one hsr
  let δ : ℝ := min (κ/2) (1/(2*((m : ℝ)+1)))
  have hd : 0<δ := lt_min (by positivity) (by positivity)
  have hdκ : δ≤κ/2 := min_le_left _ _
  have hdm : δ≤1/(2*((m : ℝ)+1)) := min_le_right _ _
  obtain ⟨K,hK⟩ := exists_nat_gt (1/(4*δ*a^2))
  have hKr : 0 < (K : ℝ) := lt_trans (by positivity) hK
  have hKpos : 0<K := by exact_mod_cast hKr
  have hK' : 1/(4*(K : ℝ)*a^2)<δ := by
    have hden : 0 < 4*δ*a^2 := by positivity
    have hprod := (div_lt_iff₀ hden).1 hK
    apply (div_lt_iff₀ (by positivity : 0 < 4*(K : ℝ)*a^2)).2
    simpa only [mul_comm, mul_left_comm, mul_assoc] using hprod
  let G := (fun ε : ℝ => ε/(alphabetSize : ℝ)) '' good
  let g := bandGate (K:=K) G a
  refine ⟨K,g,hKpos,band_zero G a ?_,?_,?_⟩
  · rintro p ⟨ε,hε,rfl⟩; exact (hgood ε hε).2.2
  · intro ε hε
    obtain ⟨he0,heκ,_⟩ := hgood ε hε
    have he1 : ε≤1 := le_trans heκ.le (le_trans (half_le_self hκ.le) hκ1)
    have hp0 : 0≤ε/(alphabetSize : ℝ) := div_nonneg he0.le hsz.le
    have hp1 : ε/(alphabetSize : ℝ)≤1 := (div_le_one hsz).2 (le_trans he1 hsr)
    have hG : ε/(alphabetSize : ℝ)∈G := ⟨ε,hε,rfl⟩
    have hb := band_good hKpos G a ha _ hG hp0 hp1
    have hnon : 0≤1-success (ε/(alphabetSize : ℝ)) g := by
      rw [← success_complement]
      exact success_nonneg _ hp0 hp1 _
    dsimp [g] at hnon ⊢
    calc
      1-(1-ε)*success (ε/(alphabetSize : ℝ)) (bandGate G a) =
          ε+(1-ε)*(1-success (ε/(alphabetSize : ℝ)) (bandGate G a)) := by ring
      _ ≤ ε+ (1-success (ε/(alphabetSize : ℝ)) (bandGate G a)) := by
        exact add_le_add_right (le_trans (mul_le_mul_of_nonneg_right (sub_le_self 1 he0.le) hnon) (by rw [one_mul])) _
      _ < κ := by
        have h := add_lt_add heκ (lt_of_le_of_lt hb (lt_of_lt_of_le hK' hdκ))
        rwa [add_halves] at h
  · intro ε hε
    obtain ⟨he0,he1⟩ := hbad ε hε
    have hp0 : 0≤ε/(alphabetSize : ℝ) := div_nonneg he0 hsz.le
    have hp1 : ε/(alphabetSize : ℝ)≤1 := (div_le_one hsz).2 (le_trans he1 hsr)
    have hg : ∀ q∈G, 2*a≤|ε/(alphabetSize : ℝ)-q| := by
      rintro q ⟨η,hη,rfl⟩; exact hsep ε hε η hη
    have hbound := band_bad hKpos G a ha _ hp0 hp1 hg
    have hnon := success_nonneg (ε/(alphabetSize : ℝ)) hp0 hp1 g
    have hm : 0≤(m : ℝ) := by positivity
    have hz : (m : ℝ)*δ ≤ 1/2 := by
      calc
        (m : ℝ)*δ ≤ ((m : ℝ)+1)*δ := mul_le_mul_of_nonneg_right (le_add_of_nonneg_right zero_le_one) hd.le
        _ ≤ ((m : ℝ)+1)*(1/(2*((m : ℝ)+1))) := mul_le_mul_of_nonneg_left hdm (by positivity)
        _ = 1/2 := by field_simp
    calc
      (m : ℝ)*(1-ε)*success (ε/(alphabetSize : ℝ)) g ≤ (m : ℝ)*success (ε/(alphabetSize : ℝ)) g := by
        have hh : (m : ℝ)*(1-ε)≤(m : ℝ) := le_trans (mul_le_mul_of_nonneg_left (sub_le_self 1 he0) hm) (by rw [mul_one])
        exact mul_le_mul_of_nonneg_right hh hnon
      _ ≤ (m : ℝ)*δ := by
        apply mul_le_mul_of_nonneg_left _ hm
        dsimp [g]; exact hbound.trans hK'.le
      _ < 1 := lt_of_le_of_lt hz (by norm_num)

end GateDesign

/-- The actual northeast-center majority rule on Z², lifted to `Option Bool`. -/
def NEC_N : Fin 3 → Site ℤ := ![(0,0),(1,0),(0,1)]
def NEC_t (x : Fin 3 → Bool) : Bool := (x 0 && x 1) || (x 1 && x 2) || (x 0 && x 2)

theorem three_symbols : Fintype.card (Option Bool) = 3 := by decide

theorem NEC_separated_band_design (κ a : ℝ) (hκ : 0<κ) (hκ1 : κ≤1) (ha : 0<a)
    (good bad : Set ℝ) (hne : good.Nonempty)
    (hgood : ∀ ε∈good, 0<ε ∧ ε<κ/2 ∧ a≤ε/3)
    (hbad : ∀ ε∈bad, 0≤ε ∧ ε≤1)
    (hsep : ∀ ε∈bad, ∀ η∈good, 2*a ≤ |ε/3-η/3|) :
    ∃ (K : ℕ) (g : (Fin K → Bool) → Bool), 0<K ∧ g (fun _ => false)=false ∧
      (∀ z : Config Bool ℤ, F false NEC_N NEC_t g (F false NEC_N NEC_t g z) = fun _ => some false) ∧
      (∃ z w : Config Bool ℤ, F false NEC_N NEC_t g z ≠ F false NEC_N NEC_t g w) ∧
      (∀ ε∈good, 1-(1-ε)*success (ε/3) g < κ) ∧
      (∀ ε∈bad, 3*(1-ε)*success (ε/3) g < 1) := by
  obtain ⟨K,g,hK,h0,hg,hb⟩ := separated_gate_design 3 3 (by norm_num) κ a hκ hκ1 ha good bad
    (by simpa using hgood) hbad (by simpa using hsep)
  have hpass : ∃ x, g x = true := by
    by_contra! hn
    obtain ⟨ε,hε⟩ := hne
    have hzero : success (ε/3) g=0 := by
      unfold success expect
      apply Finset.sum_eq_zero
      intro x _; simp [hn x]
    have hh := hg ε hε
    norm_num at hh
    rw [hzero,mul_zero,sub_zero] at hh
    exact (not_lt_of_ge hκ1) hh
  obtain ⟨b,hb'⟩ := hpass
  refine ⟨K,g,hK,h0,fun z => F_two_steps false NEC_N NEC_t g h0 z, ?_, ?_, ?_⟩
  · exact F_not_constant false true NEC_N NEC_t g h0 b hb' (by decide)
  · simpa using hg
  · simpa using hb


/-- Explicit strictly increasing list of rates, all inside (0,κ/2). -/
noncomputable def rate (B k : ℕ) (κ : ℝ) : ℝ := κ*((k : ℝ)+1)/(4*((B : ℝ)+1))

theorem rate_strictMono (B : ℕ) (κ : ℝ) (hκ : 0<κ) : StrictMono (fun k : ℕ => rate B k κ) := by
  intro i j hij
  unfold rate
  apply (div_lt_div_iff_of_pos_right (by positivity : 0 < 4*((B : ℝ)+1))).2
  exact mul_lt_mul_of_pos_left (by exact_mod_cast Nat.add_lt_add_right hij 1) hκ

/-- For every B≥1 the same three-symbol two-step rule achieves B robust-error and
    B+1 contraction inequalities at interleaved, strictly increasing positive noise rates. -/
theorem NEC_arbitrary_alternations (B : ℕ) (hB:0<B) (κ : ℝ) (hκ:0<κ) (hκ1:κ≤1) :
    ∃ (K : ℕ) (g : (Fin K → Bool) → Bool), 0<K ∧ g (fun _ => false)=false ∧
      (∀ z : Config Bool ℤ, F false NEC_N NEC_t g (F false NEC_N NEC_t g z) = fun _ => some false) ∧
      (∃ z w : Config Bool ℤ, F false NEC_N NEC_t g z ≠ F false NEC_N NEC_t g w) ∧
      (∀ i : Fin B, 1-(1-rate B (2*i.val+1) κ)*success (rate B (2*i.val+1) κ/3) g < κ) ∧
      (∀ i : Fin (B+1), 3*(1-rate B (2*i.val) κ)*success (rate B (2*i.val) κ/3) g < 1) := by
  let d : ℝ := 4*((B : ℝ)+1)
  have hd : 0<d := by dsimp [d]; positivity
  let a := κ/(12*d)
  have ha : 0<a := by dsimp [a]; positivity
  let good : Set ℝ := Set.range (fun i : Fin B => rate B (2*i.val+1) κ)
  let bad : Set ℝ := Set.range (fun i : Fin (B+1) => rate B (2*i.val) κ)
  have hne : good.Nonempty := ⟨_,⟨⟨0,hB⟩,rfl⟩⟩
  have hg : ∀ ε∈good, 0<ε ∧ ε<κ/2 ∧ a≤ε/3 := by
    rintro ε ⟨i,rfl⟩
    have hi : (i.val : ℝ)<(B : ℝ) := by exact_mod_cast i.isLt
    have hni : 0≤(i.val : ℝ) := by positivity
    unfold rate
    push_cast
    change 0<κ*(2*(i.val : ℝ)+1+1)/d ∧ _ ∧ _
    refine ⟨by positivity, ?_,?_⟩
    · change κ*(2*(i.val : ℝ)+1+1)/d<κ/2
      apply (div_lt_iff₀ hd).2
      dsimp [d]
      nlinarith only [mul_pos hκ (sub_pos.2 hi)]
    · change κ/(12*d) ≤ (κ*(2*(i.val : ℝ)+1+1)/d)/3
      rw [div_div]
      apply (div_le_div_iff₀ (by positivity : 0<12*d) (by positivity : 0<d*3)).2
      have hh : κ*d*(0:ℝ)≤κ*d*(i.val : ℝ) := mul_le_mul_of_nonneg_left hni (by positivity)
      nlinarith only [hh,mul_pos hκ hd]
  have hb : ∀ ε∈bad, 0≤ε ∧ ε≤1 := by
    rintro ε ⟨i,rfl⟩
    have hi : (i.val : ℝ)≤(B : ℝ) := by exact_mod_cast Nat.le_of_lt_succ i.isLt
    have hni : 0≤(i.val : ℝ) := by positivity
    unfold rate; push_cast
    change 0≤κ*(2*(i.val : ℝ)+1)/d ∧ _
    refine ⟨by positivity, ?_⟩
    change κ*(2*(i.val : ℝ)+1)/d≤1
    apply (div_le_iff₀ hd).2
    dsimp [d]
    nlinarith only [mul_nonneg hni (sub_nonneg.2 hκ1), hκ1,hi, mul_nonneg (sub_nonneg.2 hi) hκ.le, hκ]
  have hsep : ∀ ε∈bad, ∀ η∈good, 2*a≤|ε/3-η/3| := by
    rintro ε ⟨i,rfl⟩ η ⟨j,rfl⟩
    unfold rate; push_cast
    change 2*(κ/(12*d)) ≤ |(κ*(2*(i.val : ℝ)+1)/d)/3-(κ*(2*(j.val : ℝ)+1+1)/d)/3|
    rw [show (κ*(2*(i.val : ℝ)+1)/d)/3-(κ*(2*(j.val : ℝ)+1+1)/d)/3 =
      (κ/(3*d))*(2*(i.val : ℝ)-2*(j.val : ℝ)-1) by field_simp; ring]
    rw [abs_mul,abs_of_nonneg (by positivity : 0≤κ/(3*d))]
    have hh : 1 ≤ |2*(i.val : ℝ)-2*(j.val : ℝ)-1| := by
      have h : (1 : ℤ) ≤ |2*(i.val : ℤ)-2*(j.val : ℤ)-1| := by
        by_cases hsign : 0 ≤ 2*(i.val : ℤ)-2*(j.val : ℤ)-1
        · rw [abs_of_nonneg hsign]; omega
        · rw [abs_of_nonpos (le_of_not_ge hsign)]; omega
      exact_mod_cast h
    calc
      2*(κ/(12*d)) ≤ κ/(3*d) := by
        have hden : 0<12*d := by positivity
        rw [← mul_div_assoc]
        apply (div_le_div_iff₀ hden (by positivity : 0<3*d)).2
        nlinarith only [mul_pos hκ hd]
      _ = (κ/(3*d))*1 := by rw [mul_one]
      _ ≤ _ := mul_le_mul_of_nonneg_left hh (by positivity)
  obtain ⟨K,g,hK,h0,h2,hn,hg',hb'⟩ := NEC_separated_band_design κ a hκ hκ1 ha good bad hne hg hb hsep
  exact ⟨K,g,hK,h0,h2,hn,fun i => hg' _ ⟨i,rfl⟩,fun i => hb' _ ⟨i,rfl⟩⟩


theorem rate_bounds (B k : ℕ) (hk:k≤2*B) (κ : ℝ) (hκ:0<κ) (hκ1:κ≤1) :
    0<rate B k κ ∧ rate B k κ<1 := by
  unfold rate
  refine ⟨by positivity, ?_⟩
  have hkr : (k : ℝ)≤2*(B : ℝ) := by exact_mod_cast hk
  apply (div_lt_iff₀ (by positivity : 0<4*((B : ℝ)+1))).2
  have h0 : 0≤(k : ℝ) := by positivity
  nlinarith only [mul_nonneg (sub_nonneg.2 hκ1) h0, hkr, hκ1]

theorem robust_rate_open {K : ℕ} (g : (Fin K → Bool) → Bool) (κ : ℝ) :
    IsOpen {ε : ℝ | 1-(1-ε)*success (ε/3) g<κ} := by
  apply isOpen_lt _ continuous_const
  have h := (continuous_success g).comp (continuous_id.div_const 3)
  exact continuous_const.sub ((continuous_const.sub continuous_id).mul h)

theorem contract_rate_open {K : ℕ} (g : (Fin K → Bool) → Bool) :
    IsOpen {ε : ℝ | 3*(1-ε)*success (ε/3) g<1} := by
  apply isOpen_lt _ continuous_const
  have h := (continuous_success g).comp (continuous_id.div_const 3)
  exact (continuous_const.mul (continuous_const.sub continuous_id)).mul h

end MarkerCA

#print axioms MarkerCA.Site
#print axioms MarkerCA.Config
#print axioms MarkerCA.decode
#print axioms MarkerCA.marker
#print axioms MarkerCA.gateOffset
#print axioms MarkerCA.dataOffset
#print axioms MarkerCA.F
#print axioms MarkerCA.F_no_marker
#print axioms MarkerCA.F_two_steps
#print axioms MarkerCA.residueSite
#print axioms MarkerCA.same_class_data
#print axioms MarkerCA.offset_mod
#print axioms MarkerCA.residue_mod
#print axioms MarkerCA.gate_outside_class
#print axioms MarkerCA.gate_sites_distinct
#print axioms MarkerCA.F_not_constant
#print axioms MarkerCA.bit
#print axioms MarkerCA.w
#print axioms MarkerCA.weight
#print axioms MarkerCA.expect
#print axioms MarkerCA.weight_nonneg
#print axioms MarkerCA.expect_prod
#print axioms MarkerCA.w_sum
#print axioms MarkerCA.w_center
#print axioms MarkerCA.w_center_sq
#print axioms MarkerCA.expect_one
#print axioms MarkerCA.expect_center_pair
#print axioms MarkerCA.expect_sum_center_sq
#print axioms MarkerCA.avg
#print axioms MarkerCA.success
#print axioms MarkerCA.success_nonneg
#print axioms MarkerCA.success_complement
#print axioms MarkerCA.cheby_gate
#print axioms MarkerCA.bandGate
#print axioms MarkerCA.band_zero
#print axioms MarkerCA.band_good
#print axioms MarkerCA.band_bad
#print axioms MarkerCA.continuous_success
#print axioms MarkerCA.separated_gate_design
#print axioms MarkerCA.NEC_N
#print axioms MarkerCA.NEC_t
#print axioms MarkerCA.three_symbols
#print axioms MarkerCA.NEC_separated_band_design
#print axioms MarkerCA.rate
#print axioms MarkerCA.rate_strictMono
#print axioms MarkerCA.NEC_arbitrary_alternations
#print axioms MarkerCA.rate_bounds
#print axioms MarkerCA.robust_rate_open
#print axioms MarkerCA.contract_rate_open
