import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Nat.Prime.Basic
import Mathlib.Tactic

noncomputable section
open scoped BigOperators
namespace CylinderETD

def Pattern (m n : ℕ) (k : ℤ) (f : ℕ → ZMod n → ℤ) : Prop :=
  (∀ i : ℕ, i ≤ m+1 → ∀ j, f i j=0 ∨ f i j=1) ∧
  (∀ j, f 0 j=0 ∧ f (m+1) j=0) ∧
  ∀ i : ℕ, 1 ≤ i → i ≤ m → ∀ j, f (i-1) j+f (i+1) j+f i (j-1)+f i (j+1)=k

def HasPattern (m n : ℕ) (k : ℤ) : Prop :=
  ∃ f, Pattern m n k f

variable {m n : ℕ} [NeZero n]

def rowsum (f : ℕ → ZMod n → ℤ) (i : ℕ) : ℤ := ∑ j, f i j

theorem shift_sum (g : ZMod n → ℤ) (a : ZMod n) :
    (∑ j, g (j+a))=∑ j,g j := by
  exact Fintype.sum_equiv (Equiv.addRight a) _ _ (fun j => rfl)

theorem rowsum_bounds {k : ℤ} {f : ℕ → ZMod n → ℤ} (hf : Pattern m n k f) (i : ℕ) (hi:i≤m+1) :
    0≤rowsum f i ∧ rowsum f i≤n := by
  constructor
  · apply Finset.sum_nonneg
    intro j hj
    rcases hf.1 i hi j with h|h <;> omega
  · calc
      rowsum f i ≤ ∑ j : ZMod n, (1:ℤ) := Finset.sum_le_sum fun j _ => by
        rcases hf.1 i hi j with h|h <;> omega
      _ = _ := by simp [ZMod.card]

theorem rowsum_zero {k : ℤ} {f : ℕ → ZMod n → ℤ} (hf : Pattern m n k f) :
    rowsum f 0=0 ∧ rowsum f (m+1)=0 := by
  simp [rowsum,fun j => (hf.2.1 j).1,fun j => (hf.2.1 j).2]

theorem rowsum_recurrence {k : ℤ} {f : ℕ → ZMod n → ℤ} (hf : Pattern m n k f)
    (i : ℕ) (hi : 1 ≤ i) (hi' : i ≤ m) :
    rowsum f (i-1)+2*rowsum f i+rowsum f (i+1)=k*n := by
  have h := Finset.sum_congr (s₁:=Finset.univ) rfl (fun j _ => hf.2.2 i hi hi' j)
  simp only [Finset.sum_add_distrib,Finset.sum_const,Finset.card_univ,ZMod.card,nsmul_eq_mul,
    sub_eq_add_neg,shift_sum] at h
  unfold rowsum
  linarith

theorem pair_row_formula (s : ℕ → ℤ) (L : ℕ) (K : ℤ)
    (h0 : s 0=0) (hrec : ∀ i : ℕ, 1 ≤ i → i < L → s (i-1)+2*s i+s (i+1)=K) :
    ∀ r, (2*r≤L → s (2*r)=(r:ℤ)*(K-2*s 1)) ∧
      (2*r+1≤L → s (2*r+1)=(2*(r:ℤ)+1)*s 1-(r:ℤ)*K) := by
  intro r
  induction r with
  | zero => simp [h0]
  | succ r ih =>
    constructor
    · intro hr
      have h1 := ih.1 (by omega)
      have h2 := ih.2 (by omega)
      have h3 := hrec (2*r+1) (by omega) (by omega)
      have he : 2*(r+1) = 2*r+1+1 := by omega
      rw [he]
      rw [show 2*r+1-1=2*r by omega,h1,h2] at h3
      push_cast
      linarith
    · intro hr
      have h1 := ih.1 (by omega)
      have h2 := ih.2 (by omega)
      have h3 := hrec (2*r+1) (by omega) (by omega)
      have h4 := hrec (2*r+2) (by omega) (by omega)
      rw [show 2*r+1-1=2*r by omega,h1,h2] at h3
      rw [show 2*r+2-1=2*r+1 by omega,h2] at h4
      have h5 : s (2*r+2) = ((r:ℤ)+1)*(K-2*s 1) := by
        have he : 2*r+1+1=2*r+2 := by omega
        rw [he] at h3
        linarith
      rw [h5] at h4
      rw [show 2*(r+1)+1=2*r+2+1 by omega]
      push_cast
      linarith

theorem actual_row_formula {k : ℤ} {f : ℕ → ZMod n → ℤ} (hf : Pattern m n k f) (r : ℕ) :
    (2*r≤m+1 → rowsum f (2*r)=(r:ℤ)*(k*n-2*rowsum f 1)) ∧
    (2*r+1≤m+1 → rowsum f (2*r+1)=(2*(r:ℤ)+1)*rowsum f 1-(r:ℤ)*(k*n)) :=
  pair_row_formula (rowsum f) (m+1) (k*n) (rowsum_zero hf).1
    (fun i hi hi' => rowsum_recurrence hf i hi (by omega)) r

omit [NeZero n] in
theorem boundary_k_le_three {k : ℤ} {f : ℕ → ZMod n → ℤ} (hf : Pattern m n k f)
    (hm : 2 ≤ m) : k≤3 := by
  have h := hf.2.2 1 (by omega) (by omega) 0
  have h0 := (hf.2.1 0).1
  have he (i : ℕ) (hi : i≤m+1) (j : ZMod n) : f i j≤1 := by rcases hf.1 i hi j with h|h <;> omega
  simp only [Nat.reduceSub,Nat.reduceAdd,h0,zero_add] at h
  linarith [he 2 (by omega) 0,he 1 (by omega) (0-1),he 1 (by omega) 1]

theorem even_rows_relation {k : ℤ} {f : ℕ → ZMod n → ℤ} (r : ℕ) (hm : m=2*r)
    (hr : 1≤r) (hf : Pattern m n k f) :
    ((m+1:ℕ):ℤ)*rowsum f 1=(r:ℤ)*(k*n) ∧
    ((m+1:ℕ):ℤ)*rowsum f 2=k*n := by
  have h1 := (actual_row_formula hf r).2 (by omega)
  have h2 := (actual_row_formula hf 1).1 (by omega)
  have h0 := (rowsum_zero hf).2
  rw [hm] at h0
  rw [h0] at h1
  push_cast at h2 ⊢
  rw [hm]
  push_cast
  constructor
  · linarith
  · have h3 : rowsum f 2=k*n-2*rowsum f 1 := by norm_num at h2; exact h2
    rw [h3]
    nlinarith

theorem odd_rows_relation {k : ℤ} {f : ℕ → ZMod n → ℤ} (r : ℕ) (hm : m=2*r+1)
    (hr : 1≤r) (hf : Pattern m n k f) :
    2*rowsum f 1=k*n ∧ rowsum f 2=0 := by
  have h1 := (actual_row_formula hf (r+1)).1 (by omega)
  have h0 := (rowsum_zero hf).2
  have he : 2*(r+1)=m+1 := by omega
  rw [he,h0] at h1
  have hp : (0:ℤ) < (r+1:ℕ) := by positivity
  have h2 := mul_eq_zero.mp h1.symm
  have hz := h2.resolve_left hp.ne'
  have h3 := (actual_row_formula hf 1).1 (by omega)
  norm_num at h3
  constructor <;> linarith

theorem row_zero_of_sum_zero {k : ℤ} {f : ℕ → ZMod n → ℤ} (hf : Pattern m n k f) (i : ℕ)
    (hi : i≤m+1) (hs : rowsum f i=0) : ∀ j, f i j=0 := by
  have hnon (j : ZMod n) (hj : j∈Finset.univ) : 0≤f i j := by rcases hf.1 i hi j with h|h <;> omega
  intro j
  exact (Finset.sum_eq_zero_iff_of_nonneg hnon).mp hs j (Finset.mem_univ _)

theorem odd_k_bound {k : ℤ} {f : ℕ → ZMod n → ℤ} (r : ℕ) (hm : m=2*r+1)
    (hr : 1≤r) (hf : Pattern m n k f) : k≤2 := by
  have h := (odd_rows_relation r hm hr hf).1
  have h1 := (rowsum_bounds hf 1 (by omega)).2
  have hn : (0:ℤ)<n := by exact_mod_cast NeZero.pos n
  by_contra! hbad
  have hp := mul_pos (show 0<k-2 by omega) hn
  linarith

theorem even_k_three_small {f : ℕ → ZMod n → ℤ} (r : ℕ) (hm : m=2*r)
    (hr : 1≤r) (hf : Pattern m n 3 f) : m=2 := by
  have h := (even_rows_relation r hm hr hf).1
  have h1 := (rowsum_bounds hf 1 (by omega)).2
  have hn : (0:ℤ)<n := by exact_mod_cast NeZero.pos n
  have hnon : 0≤((m+1:ℕ):ℤ) := by positivity
  have h2 := mul_le_mul_of_nonneg_left h1 hnon
  push_cast at h h2
  have hm' : (m:ℤ)=2*(r:ℤ) := by exact_mod_cast hm
  rw [hm'] at h h2
  by_contra! hbad
  have hr' : (1:ℤ)<r := by omega
  have hp := mul_pos (show 0<(r:ℤ)-1 by omega) hn
  nlinarith

theorem even_k12_divisibility {k : ℤ} {f : ℕ → ZMod n → ℤ} (r : ℕ) (hm : m=2*r)
    (hr : 1≤r) (hk : k=1 ∨ k=2) (hf : Pattern m n k f) : m+1∣n := by
  have h := (even_rows_relation r hm hr hf).2
  rcases hk with rfl|rfl
  · apply Int.natCast_dvd_natCast.mp
    exact ⟨rowsum f 2,by simpa using h.symm⟩
  · have hd : m+1∣2*n := by
      apply Int.natCast_dvd_natCast.mp
      exact ⟨rowsum f 2,by simpa using h.symm⟩
    have ho : Odd (m+1) := ⟨r,by omega⟩
    exact ho.coprime_two_right.dvd_of_dvd_mul_left hd

omit [NeZero n] in
theorem cycle_period_four (u : ZMod n → ℤ) (hb : ∀ j, u j=0 ∨ u j=1)
    (hu : ∀ j, u (j+2)=1-u j) : 4∣n := by
  have h (r : ℕ) : u ((2*r:ℕ):ZMod n) = if r%2=0 then u 0 else 1-u 0 := by
    induction r with
    | zero => simp
    | succ r ih =>
      have he : ((2*(r+1):ℕ):ZMod n)=((2*r:ℕ):ZMod n)+2 := by push_cast; ring
      rw [he,hu,ih]
      split_ifs <;> omega
  have h0 := hb 0
  have hn := h n
  have he : ((2*n:ℕ):ZMod n)=0 := by push_cast; simp
  rw [he] at hn
  have hn_even : n%2=0 := by
    by_contra! hn'
    rw [if_neg hn'] at hn
    omega
  have hn2 : 2*(n/2)=n := by omega
  have hhalf := h (n/2)
  rw [hn2,ZMod.natCast_self] at hhalf
  have hh : (n/2)%2=0 := by
    by_contra! h'
    rw [if_neg h'] at hhalf
    omega
  omega

theorem odd_k1_divisibility {f : ℕ → ZMod n → ℤ} (r : ℕ) (hm : m=2*r+1)
    (hr : 1≤r) (hf : Pattern m n 1 f) : 4∣n := by
  have hs := (odd_rows_relation r hm hr hf).2
  have hz := row_zero_of_sum_zero hf 2 (by omega) hs
  apply cycle_period_four (f 1) (hf.1 1 (by omega))
  intro j
  have h := hf.2.2 1 (by omega) (by omega) (j+1)
  simp only [Nat.reduceSub,Nat.reduceAdd,(hf.2.1 (j+1)).1,hz,zero_add,add_sub_cancel_right] at h
  have he : j+1+1=j+2 := by ring
  rw [he] at h
  omega

section Sawtooth
variable {L : ℕ} [NeZero L]

def halfRow (L i : ℕ) : ℤ :=
  if i%2=0 then ((i/2:ℕ):ℤ) else (((L-i)/2:ℕ):ℤ)

omit [NeZero L] in
theorem halfRow_bounds (hL : L%2=1) (i : ℕ) (hi : i≤L) :
    0≤halfRow L i ∧ 2*halfRow L i≤(L:ℤ)-1 := by
  unfold halfRow
  split_ifs <;> omega

omit [NeZero L] in
theorem halfRow_zero (hL : L%2=1) : halfRow L 0=0 ∧ halfRow L L=0 := by
  simp [halfRow,hL]

omit [NeZero L] in
theorem halfRow_recurrence (hL : L%2=1) (i : ℕ) (hi : 1 ≤ i) (hi' : i < L) :
    halfRow L (i-1)+2*halfRow L i+halfRow L (i+1)=L := by
  unfold halfRow
  split_ifs <;> omega

def residue (h x : ZMod L) : ℤ := ((h*x).val:ℤ)

theorem residue_bounds (h x : ZMod L) : 0≤residue h x ∧ residue h x < L := by
  unfold residue
  exact ⟨by positivity,by exact_mod_cast ZMod.val_lt (h*x)⟩

theorem residue_cast (h x : ZMod L) : (residue h x : ZMod L)=h*x := by
  simp [residue]

def wave (h : ZMod L) (i : ℕ) (j : ZMod L) : ℤ :=
  residue h (j+i)-residue h (j-i)

def signedWave (h : ZMod L) (i : ℕ) (j : ZMod L) : ℤ :=
  if i%2=0 then wave h i j else -wave h i j

def raw (h : ZMod L) (i : ℕ) (j : ZMod L) : ℤ :=
  halfRow L i+signedWave h i j

theorem wave_cast (h : ZMod L) (i : ℕ) (j : ZMod L) :
    (wave h i j : ZMod L)=2*h*i := by
  simp [wave,residue_cast]
  ring

theorem raw_cast_zero (hL : Odd L) (h : ZMod L) (hh : 4*h=-1)
    (i : ℕ) (hi : i≤L) (j : ZMod L) : (raw h i j : ZMod L)=0 := by
  have hLp : L%2=1 := Nat.odd_iff.mp hL
  unfold raw signedWave
  rw [Int.cast_add]
  split_ifs with hp
  · have he : i=2*(i/2) := by omega
    have hc : halfRow L i = ((i/2:ℕ):ℤ) := by simp [halfRow,hp]
    rw [hc,Int.cast_natCast,wave_cast]
    have hcast : (i:ZMod L)=2*((i/2:ℕ):ZMod L) := by
      simpa using congrArg (fun k : ℕ => (k:ZMod L)) he
    rw [hcast]
    calc
      _ = ((i/2:ℕ):ZMod L)+(4*h)*((i/2:ℕ):ZMod L) := by ring
      _ = 0 := by rw [hh]; ring
  · have he : 2*((L-i)/2)+i=L := by omega
    have hc : halfRow L i = (((L-i)/2:ℕ):ℤ) := by simp [halfRow,hp]
    rw [hc,Int.cast_natCast,Int.cast_neg,wave_cast]
    apply (ZMod.add_self_eq_zero_iff_eq_zero hL).mp
    have hcast : 2*(((L-i)/2:ℕ):ZMod L)+(i:ZMod L)=0 := by
      have hp := congrArg (fun k : ℕ => (k:ZMod L)) he
      simpa using hp
    calc
      _ = 2*(((L-i)/2:ℕ):ZMod L)-(4*h)*(i:ZMod L) := by ring
      _ = 0 := by rw [hh]; linear_combination hcast

theorem raw_bounds (hL : L%2=1) (h : ZMod L) (i : ℕ) (hi : i≤L) (j : ZMod L) :
    -(L:ℤ)<raw h i j ∧ raw h i j<2*(L:ℤ) := by
  have h1 := residue_bounds h (j+i)
  have h2 := residue_bounds h (j-i)
  have hc := halfRow_bounds hL i hi
  unfold raw signedWave wave
  split_ifs <;> omega

theorem raw_binary (hL : Odd L) (h : ZMod L) (hh : 4*h=-1)
    (i : ℕ) (hi : i≤L) (j : ZMod L) :
    raw h i j=0 ∨ raw h i j=L := by
  have hdiv := (ZMod.intCast_zmod_eq_zero_iff_dvd (raw h i j) L).mp (raw_cast_zero hL h hh i hi j)
  obtain ⟨hl,hu⟩ := raw_bounds (Nat.odd_iff.mp hL) h i hi j
  by_cases hneg : raw h i j<0
  · have h := Int.eq_zero_of_dvd_of_nonneg_of_lt
      (show 0≤raw h i j+L by omega) (show raw h i j+L<(L:ℤ) by omega)
      (dvd_add hdiv (dvd_refl (L:ℤ)))
    omega
  · by_cases hlt : raw h i j<L
    · exact Or.inl (Int.eq_zero_of_dvd_of_nonneg_of_lt (by omega) hlt hdiv)
    · have h := Int.eq_zero_of_dvd_of_nonneg_of_lt
        (show 0≤raw h i j-L by omega) (show raw h i j-L<(L:ℤ) by omega)
        (dvd_sub hdiv (dvd_refl (L:ℤ)))
      exact Or.inr (by omega)

omit [NeZero L] in
theorem raw_boundary (hL : L%2=1) (h : ZMod L) (j : ZMod L) :
    raw h 0 j=0 ∧ raw h L j=0 := by
  simp [raw,signedWave,wave,halfRow,hL]

omit [NeZero L] in
theorem wave_recurrence (h : ZMod L) (i : ℕ) (hi : 1 ≤ i) (j : ZMod L) :
    wave h (i-1) j+wave h (i+1) j=wave h i (j-1)+wave h i (j+1) := by
  have hi' : (1:ℕ) ≤ i := hi
  simp only [wave,Nat.cast_sub hi',Nat.cast_one,Nat.cast_add]
  have h1 : j+((i:ZMod L)-1)=j-1+i := by ring
  have h2 : j-((i:ZMod L)-1)=j+1-i := by ring
  have h3 : j+((i:ZMod L)+1)=j+1+i := by ring
  have h4 : j-((i:ZMod L)+1)=j-1-i := by ring
  rw [h1,h2,h3,h4]
  ring

omit [NeZero L] in
theorem raw_recurrence (hL : L%2=1) (h : ZMod L) (i : ℕ) (hi : 1 ≤ i) (hi' : i < L) (j : ZMod L) :
    raw h (i-1) j+raw h (i+1) j+raw h i (j-1)+raw h i (j+1)=L := by
  have hw := wave_recurrence h i hi j
  have hc := halfRow_recurrence hL i hi hi'
  unfold raw signedWave
  split_ifs <;> omega

def saw (h : ZMod L) (i : ℕ) (j : ZMod L) : ℤ :=
  if raw h i j=L then 1 else 0

theorem saw_scaled (hL : Odd L) (h : ZMod L) (hh : 4*h=-1)
    (i : ℕ) (hi : i≤L) (j : ZMod L) : raw h i j=(L:ℤ)*saw h i j := by
  rcases raw_binary hL h hh i hi j with he|he
  · have hn : (L:ℤ)≠0 := by exact_mod_cast NeZero.ne L
    simp [saw,he,Ne.symm hn]
  · simp [saw,he]

omit [NeZero L] in
theorem saw_binary (h : ZMod L) (i : ℕ) (j : ZMod L) :
    saw h i j=0 ∨ saw h i j=1 := by unfold saw; split_ifs <;> simp

theorem saw_boundary (hL : Odd L) (h : ZMod L) (j : ZMod L) :
    saw h 0 j=0 ∧ saw h L j=0 := by
  have hz := raw_boundary (Nat.odd_iff.mp hL) h j
  have hn : (L:ℤ)≠0 := by exact_mod_cast NeZero.ne L
  simp [saw,hz.1,hz.2,Ne.symm hn]

theorem saw_recurrence (hL : Odd L) (h : ZMod L) (hh : 4*h=-1)
    (i : ℕ) (hi : 1 ≤ i) (hi' : i < L) (j : ZMod L) :
    saw h (i-1) j+saw h (i+1) j+saw h i (j-1)+saw h i (j+1)=1 := by
  have hw := raw_recurrence (Nat.odd_iff.mp hL) h i hi hi' j
  rw [saw_scaled hL h hh (i-1) (by omega),saw_scaled hL h hh (i+1) (by omega),
    saw_scaled hL h hh i (by omega),saw_scaled hL h hh i (by omega)] at hw
  have hp : (0:ℤ)<L := by exact_mod_cast NeZero.pos L
  have he : (L:ℤ)*(saw h (i-1) j+saw h (i+1) j+saw h i (j-1)+saw h i (j+1)-1)=0 := by
    linarith
  have hzero := (mul_eq_zero.mp he).resolve_left hp.ne'
  omega

omit [NeZero L] in
theorem exists_saw_h (hL : Odd L) : ∃ h : ZMod L, 4*h=-1 := by
  have h2 : Nat.Coprime 2 L := hL.coprime_two_left
  have h4 : Nat.Coprime 4 L := by simpa using h2.pow_left 2
  let u := ZMod.unitOfCoprime 4 h4
  refine ⟨-(↑u⁻¹:ZMod L),?_⟩
  have hu : (↑u:ZMod L)=4 := by simp [u,ZMod.coe_unitOfCoprime]
  rw [← hu,mul_neg,Units.mul_inv]
  
theorem saw_selected_bounds (h : ZMod L) (i : ℕ) (j : ZMod L) (hs : saw h i j=1) :
    (i%2=0 → residue h (j-i)<halfRow L i) ∧
    (i%2≠0 → (L:ℤ)-halfRow L i≤residue h (j-i)) := by
  have he : raw h i j=L := by
    unfold saw at hs
    split_ifs at hs with he
    · exact he
    · omega
  have ha := residue_bounds h (j+i)
  unfold raw signedWave wave at he
  constructor
  · intro hi
    rw [if_pos hi] at he
    omega
  · intro hi
    rw [if_neg hi] at he
    omega

theorem residue_shift (h : ZMod L) (j d : ZMod L) (s : ℕ)
    (hs : s < L) (hd : h*d=(s:ZMod L)) :
    residue h (j+d)=residue h j+s ∨ residue h (j+d)=residue h j+s-L := by
  unfold residue
  rw [mul_add,hd]
  by_cases hlt : (h*j).val+s<L
  · left
    rw [ZMod.val_add_of_lt (by rw [ZMod.val_natCast_of_lt hs]; exact hlt),ZMod.val_natCast_of_lt hs]
    push_cast
    ring
  · right
    have hge : L≤(h*j).val+(s:ZMod L).val := by rw [ZMod.val_natCast_of_lt hs]; omega
    rw [ZMod.val_add_of_le hge,ZMod.val_natCast_of_lt hs,Nat.cast_sub (by omega)]
    push_cast
    ring

theorem saw_disjoint (hL : Odd L) (h : ZMod L) (hh : 4*h=-1)
    (i : ℕ) (hi : i≤L) (j : ZMod L) :
    ¬(saw h i j=1 ∧ saw h i (j+(-4*(L/2:ℕ):ZMod L))=1) := by
  intro hs
  let d : ZMod L := -4*(L/2:ℕ)
  have hd : h*d=(L/2:ℕ) := by
    dsimp [d]
    calc
      _ = -(4*h)*(L/2:ℕ) := by ring
      _ = _ := by rw [hh]; ring
  have hp := Nat.odd_iff.mp hL
  have h0 := halfRow_bounds hp i hi
  have h1 := saw_selected_bounds h i j hs.1
  have h2 := saw_selected_bounds h i (j+d) hs.2
  have h3 := residue_shift h (j-i) d (L/2) (by omega) hd
  have he : j+d-(i:ZMod L)=j-i+d := by ring
  rw [he] at h2
  have hb := residue_bounds h (j-i)
  have hb' := residue_bounds h (j-i+d)
  by_cases hi' : i%2=0
  · have h1' := h1.1 hi'
    have h2' := h2.1 hi'
    rcases h3 with h3|h3 <;> omega
  · have h1' := h1.2 hi'
    have h2' := h2.2 hi'
    rcases h3 with h3|h3 <;> omega

end Sawtooth
def word (j : ZMod 4) : ℤ := if j.val<2 then 1 else 0

theorem word_binary (j : ZMod 4) : word j=0 ∨ word j=1 := by unfold word; split_ifs <;> simp

theorem word_neighbors (j : ZMod 4) : word (j-1)+word (j+1)=1 := by
  fin_cases j <;> decide

def oddPattern4 (i : ℕ) (j : ZMod 4) : ℤ :=
  if i%2=0 then 0 else if i%4=1 then word j else 1-word j

theorem oddPattern4_binary (i : ℕ) (j : ZMod 4) :
    oddPattern4 i j=0 ∨ oddPattern4 i j=1 := by
  unfold oddPattern4
  rcases word_binary j with hw|hw <;> split_ifs <;> omega

theorem oddPattern4_boundary (hm : m%2=1) (j : ZMod 4) :
    oddPattern4 0 j=0 ∧ oddPattern4 (m+1) j=0 := by
  have he : (m+1)%2=0 := by omega
  simp [oddPattern4,he]

theorem oddPattern4_recurrence (i : ℕ) (hi : 1 ≤ i) (j : ZMod 4) :
    oddPattern4 (i-1) j+oddPattern4 (i+1) j+oddPattern4 i (j-1)+oddPattern4 i (j+1)=1 := by
  have hw := word_neighbors j
  unfold oddPattern4
  split_ifs <;> omega

omit [NeZero n] in
theorem odd_k1_exists (hm : m%2=1) (hn : 4∣n) : HasPattern m n 1 := by
  let φ := ZMod.castHom hn (ZMod 4)
  refine ⟨fun i j => oddPattern4 i (φ j),?_,?_,?_⟩
  · intro i hi j
    exact oddPattern4_binary i (φ j)
  · intro j
    exact oddPattern4_boundary hm (φ j)
  · intro i hi hi' j
    simp only [map_sub,map_add,map_one]
    exact oddPattern4_recurrence i hi (φ j)

def oddRows (i : ℕ) : ℤ := if i%2=1 then 1 else 0

omit [NeZero n] in
theorem odd_k2_exists (hm : m%2=1) : HasPattern m n 2 := by
  refine ⟨fun i _ => oddRows i,?_,?_,?_⟩
  · intro i hi j
    change oddRows i=0 ∨ oddRows i=1
    unfold oddRows
    split_ifs <;> simp
  · intro j
    have he : (m+1)%2=0 := by omega
    simp [oddRows,he]
  · intro i hi hi' j
    change oddRows (i-1)+oddRows (i+1)+oddRows i+oddRows i=2
    unfold oddRows
    split_ifs <;> omega

omit [NeZero n] in
theorem height_two_k3 : HasPattern 2 n 3 := by
  refine ⟨fun i _ => if i=1 ∨ i=2 then 1 else 0,?_,?_,?_⟩
  · intro i hi j
    change (if i=1 ∨ i=2 then (1:ℤ) else 0)=0 ∨ (if i=1 ∨ i=2 then (1:ℤ) else 0)=1
    by_cases h : i=1 ∨ i=2 <;> simp [h]
  · intro j
    norm_num
  · intro i hi hi' j
    have he : i=1 ∨ i=2 := by omega
    rcases he with rfl|rfl <;> norm_num

omit [NeZero n] in
theorem even_saw_k1 (r : ℕ) (hm : m=2*r) (hr : 1≤r) (hn : m+1∣n) :
    HasPattern m n 1 := by
  let L := m+1
  haveI : NeZero L := ⟨by dsimp [L]; omega⟩
  have hL : Odd L := ⟨r,by dsimp [L]; omega⟩
  obtain ⟨h,hh⟩ := exists_saw_h (L:=L) hL
  let φ := ZMod.castHom hn (ZMod L)
  refine ⟨fun i j => saw h i (φ j),?_,?_,?_⟩
  · intro i hi j
    exact saw_binary h i (φ j)
  · intro j
    exact saw_boundary hL h (φ j)
  · intro i hi hi' j
    simp only [map_sub,map_add,map_one]
    exact saw_recurrence hL h hh i hi (by dsimp [L]; omega) (φ j)

omit [NeZero n] in
theorem even_saw_k2 (r : ℕ) (hm : m=2*r) (hr : 1≤r) (hn : m+1∣n) :
    HasPattern m n 2 := by
  let L := m+1
  haveI : NeZero L := ⟨by dsimp [L]; omega⟩
  have hL : Odd L := ⟨r,by dsimp [L]; omega⟩
  obtain ⟨h,hh⟩ := exists_saw_h (L:=L) hL
  let d : ZMod L := -4*(L/2:ℕ)
  let φ := ZMod.castHom hn (ZMod L)
  refine ⟨fun i j => saw h i (φ j)+saw h i (φ j+d),?_,?_,?_⟩
  · intro i hi j
    have hdis := saw_disjoint hL h hh i hi (φ j)
    change ¬(saw h i (φ j)=1 ∧ saw h i (φ j+d)=1) at hdis
    change saw h i (φ j)+saw h i (φ j+d)=0 ∨ saw h i (φ j)+saw h i (φ j+d)=1
    rcases saw_binary h i (φ j) with ha|ha <;> rcases saw_binary h i (φ j+d) with hb|hb <;> omega
  · intro j
    have h1 := saw_boundary hL h (φ j)
    have h2 := saw_boundary hL h (φ j+d)
    change saw h 0 (φ j)+saw h 0 (φ j+d)=0 ∧
      saw h L (φ j)+saw h L (φ j+d)=0
    omega
  · intro i hi hi' j
    have h1 := saw_recurrence hL h hh i hi (by dsimp [L]; omega) (φ j)
    have h2 := saw_recurrence hL h hh i hi (by dsimp [L]; omega) (φ j+d)
    simp only [map_sub,map_add,map_one]
    have he1 : φ j-1+d=φ j+d-1 := by ring
    have he2 : φ j+1+d=φ j+d+1 := by ring
    rw [he1,he2]
    linarith

theorem complete_classification (hm : 2≤m) (_hn : 3≤n) (k : ℤ) (hk : 1≤k) :
    HasPattern m n k ↔
      (m%2=1 ∧ ((k=1 ∧ 4∣n) ∨ k=2)) ∨
      (m%2=0 ∧ (((k=1 ∨ k=2) ∧ m+1∣n) ∨ (m=2 ∧ k=3))) := by
  constructor
  · rintro ⟨f,hf⟩
    have hk3 := boundary_k_le_three hf hm
    by_cases he : m%2=0
    · right
      refine ⟨he,?_⟩
      let r := m/2
      have hm2 : m=2*r := by dsimp [r]; omega
      have hr : 1≤r := by omega
      by_cases hk' : k=3
      · exact Or.inr ⟨even_k_three_small r hm2 hr (hk' ▸ hf),hk'⟩
      · have hk12 : k=1 ∨ k=2 := by omega
        exact Or.inl ⟨hk12,even_k12_divisibility r hm2 hr hk12 hf⟩
    · left
      have ho : m%2=1 := by omega
      let r := m/2
      have hm2 : m=2*r+1 := by dsimp [r]; omega
      have hr : 1≤r := by omega
      have hk2 := odd_k_bound r hm2 hr hf
      refine ⟨ho,?_⟩
      by_cases hk' : k=1
      · exact Or.inl ⟨hk',odd_k1_divisibility r hm2 hr (hk' ▸ hf)⟩
      · exact Or.inr (by omega)
  · rintro (⟨ho,⟨rfl,hd⟩|rfl⟩|⟨he,⟨hk12,hd⟩|⟨rfl,rfl⟩⟩)
    · exact odd_k1_exists ho hd
    · exact odd_k2_exists ho
    · let r := m/2
      have hm2 : m=2*r := by dsimp [r]; omega
      have hr : 1≤r := by omega
      rcases hk12 with rfl|rfl
      · exact even_saw_k1 r hm2 hr hd
      · exact even_saw_k2 r hm2 hr hd
    · exact height_two_k3

end CylinderETD

#print axioms CylinderETD.shift_sum
#print axioms CylinderETD.rowsum_bounds
#print axioms CylinderETD.rowsum_zero
#print axioms CylinderETD.rowsum_recurrence
#print axioms CylinderETD.pair_row_formula
#print axioms CylinderETD.actual_row_formula
#print axioms CylinderETD.boundary_k_le_three
#print axioms CylinderETD.even_rows_relation
#print axioms CylinderETD.odd_rows_relation
#print axioms CylinderETD.row_zero_of_sum_zero
#print axioms CylinderETD.odd_k_bound
#print axioms CylinderETD.even_k_three_small
#print axioms CylinderETD.even_k12_divisibility
#print axioms CylinderETD.cycle_period_four
#print axioms CylinderETD.odd_k1_divisibility
#print axioms CylinderETD.halfRow_bounds
#print axioms CylinderETD.halfRow_zero
#print axioms CylinderETD.halfRow_recurrence
#print axioms CylinderETD.residue_bounds
#print axioms CylinderETD.residue_cast
#print axioms CylinderETD.wave_cast
#print axioms CylinderETD.raw_cast_zero
#print axioms CylinderETD.raw_bounds
#print axioms CylinderETD.raw_binary
#print axioms CylinderETD.raw_boundary
#print axioms CylinderETD.wave_recurrence
#print axioms CylinderETD.raw_recurrence
#print axioms CylinderETD.saw_scaled
#print axioms CylinderETD.saw_binary
#print axioms CylinderETD.saw_boundary
#print axioms CylinderETD.saw_recurrence
#print axioms CylinderETD.exists_saw_h
#print axioms CylinderETD.saw_selected_bounds
#print axioms CylinderETD.residue_shift
#print axioms CylinderETD.saw_disjoint
#print axioms CylinderETD.word_binary
#print axioms CylinderETD.word_neighbors
#print axioms CylinderETD.oddPattern4_binary
#print axioms CylinderETD.oddPattern4_boundary
#print axioms CylinderETD.oddPattern4_recurrence
#print axioms CylinderETD.odd_k1_exists
#print axioms CylinderETD.odd_k2_exists
#print axioms CylinderETD.height_two_k3
#print axioms CylinderETD.even_saw_k1
#print axioms CylinderETD.even_saw_k2
#print axioms CylinderETD.complete_classification
