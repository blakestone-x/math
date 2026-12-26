import Mathlib
open Finset
namespace FriedmanUrn
/-- Actual path weights for opposite reinforcement, each step multiplied by its total urn count. -/
def law (s j : ℤ) : ℕ→ℤ→ℤ
| 0,r => if r=j then 1 else 0
| n+1,r => r*law s j n r+(s+(n:ℤ)-r+1)*law s j n (r-1)

/-- Every adjacent-start difference is the discrete gradient of the smaller-total law. -/
theorem adjacent_count (s j : ℤ) (n : ℕ) (r : ℤ) :
    law s (j+1) n r-law s j n r=law (s-1) j n (r-1)-law (s-1) j n r := by
  induction n generalizing r with
  | zero =>
    simp only [law]
    have he : r=j+1 ↔ r-1=j := by omega
    simp only [he]
  | succ n ih =>
    simp only [law]
    calc
      _=r*(law s (j+1) n r-law s j n r)+(s+(n:ℤ)-r+1)*(law s (j+1) n (r-1)-law s j n (r-1)) := by ring
      _=_ := by rw [ih,ih]; ring

theorem reflection_count (s j : ℤ) (n : ℕ) (r : ℤ) :
    law s j n r=law s (s-j) n (s+(n:ℤ)-r) := by
  induction n generalizing r with
  | zero =>
    simp only [law,Nat.cast_zero,add_zero]
    have he : r=j ↔ s-r=s-j := by omega
    simp only [he]
  | succ n ih =>
    simp only [law,Nat.cast_succ]
    rw [ih r,ih (r-1)]
    have h1 : s+((n:ℤ)+1)-r=s+(n:ℤ)-(r-1) := by ring
    have h2 : s+(n:ℤ)-(r-1)-1=s+(n:ℤ)-r := by ring
    rw [h1,h2]
    ring

/-- Actual killed path weights: retain only positive imbalance at all times. -/
def killed (s j : ℤ) : ℕ→ℤ→ℤ
| 0,r => if 2*r>s then law s j 0 r else 0
| n+1,r => if 2*r>s+(n:ℤ)+1 then
    r*killed s j n r+(s+(n:ℤ)-r+1)*killed s j n (r-1) else 0

theorem difference_zero_at_tie (s j : ℤ) (n : ℕ) (r : ℤ) (hr : 2*r=s+(n:ℤ)) :
    law s j n r-law s (s-j) n r=0 := by
  have he : s+(n:ℤ)-r=r := by omega
  rw [reflection_count s j n r,he,sub_self]
theorem killed_reflection (s j : ℤ) (hj : 2*j>s) (n : ℕ) (r : ℤ) :
    killed s j n r=if 2*r>s+(n:ℤ) then law s j n r-law s (s-j) n r else 0 := by
  induction n generalizing r with
  | zero =>
    simp only [killed,Nat.cast_zero,add_zero]
    split_ifs with hr
    · simp only [law]
      have hn : r≠s-j := by omega
      rw [if_neg hn,sub_zero]
    · rfl
  | succ n ih =>
    simp only [killed,Nat.cast_succ]
    have he : s+(n:ℤ)+1=s+((n:ℤ)+1) := by ring
    rw [he]
    split_ifs with hr
    · rw [ih r,ih (r-1)]
      have h1 : 2*r>s+(n:ℤ) := by omega
      rw [if_pos h1]
      have h2 : 2*(r-1)≥s+(n:ℤ) := by omega
      by_cases h3 : 2*(r-1)>s+(n:ℤ)
      · rw [if_pos h3]
        simp only [law]
        ring
      · have hz := difference_zero_at_tie s j n (r-1) (by omega)
        rw [if_neg h3]
        simp only [law,mul_zero,add_zero]
        have hh := sub_eq_zero.mp hz
        rw [hh]
        ring
    · rfl

theorem start_telescope (s w : ℤ) (d n : ℕ) (r : ℤ) :
    law s (w+(d:ℤ)) n r-law s w n r=
      ∑ k∈range d,(law (s-1) (w+(k:ℤ)) n (r-1)-law (s-1) (w+(k:ℤ)) n r) := by
  induction d with
  | zero => simp
  | succ d ih =>
    rw [Finset.sum_range_succ,Nat.cast_succ,←add_assoc,←ih,←adjacent_count s (w+(d:ℤ)) n]
    ring

theorem end_telescope (p : ℤ→ℤ) (r : ℤ) (L : ℕ) :
    (∑ k∈range L,(p (r+(k:ℤ))-p (r+(k:ℤ)+1)))=p r-p (r+(L:ℤ)) := by
  induction L with
  | zero => simp
  | succ L ih =>
    rw [Finset.sum_range_succ,ih,Nat.cast_succ,←add_assoc]
    ring

theorem upper_support_zero (s j : ℤ) (n : ℕ) (r : ℤ) (hr : j+(n:ℤ)<r) :
    law s j n r=0 := by
  induction n generalizing r with
  | zero =>
    simp only [Nat.cast_zero,add_zero] at hr
    simp [law,ne_of_gt hr]
  | succ n ih =>
    simp only [Nat.cast_succ] at hr
    simp only [law]
    rw [ih r (by omega),ih (r-1) (by omega)]
    ring

/-- Finite survivor path count, exact reduction to a smaller-total unrestricted mixture. -/
theorem survival_window_count (s b w : ℤ) (d n : ℕ) (r0 : ℤ) (L : ℕ)
    (hs : s=b+w) (hd : b=w+(d:ℤ)) (hb : b>w)
    (hr0 : s+(n:ℤ)≤2*r0+1)
    (hupper : ∀ k<d,w+(k:ℤ)+(n:ℤ)<r0+(L:ℤ)) :
    (∑ l∈range L,killed s b n (r0+(l:ℤ)+1))=
      ∑ k∈range d,law (s-1) (w+(k:ℤ)) n r0 := by
  have hj : 2*b>s := by omega
  have he : s-b=w := by omega
  calc
    _ = ∑ l∈range L,(law s b n (r0+(l:ℤ)+1)-law s w n (r0+(l:ℤ)+1)) := by
      apply Finset.sum_congr rfl
      intro l hl
      rw [killed_reflection s b hj n,if_pos (by omega),he]
    _ = ∑ l∈range L,∑ k∈range d,(law (s-1) (w+(k:ℤ)) n (r0+(l:ℤ))-law (s-1) (w+(k:ℤ)) n (r0+(l:ℤ)+1)) := by
      apply Finset.sum_congr rfl
      intro l hl
      rw [hd,start_telescope]
      simp only [add_sub_cancel_right]
    _ = ∑ k∈range d,∑ l∈range L,(law (s-1) (w+(k:ℤ)) n (r0+(l:ℤ))-law (s-1) (w+(k:ℤ)) n (r0+(l:ℤ)+1)) := Finset.sum_comm
    _ = _ := by
      apply Finset.sum_congr rfl
      intro k hk
      rw [end_telescope]
      rw [upper_support_zero _ _ _ _ (hupper k (Finset.mem_range.mp hk)),sub_zero]

/-- Canonical exact tail sum at floor(total/2). The index is an integer to
    avoid any truncated subtraction in the transition recurrence. -/
theorem canonical_survival_count (b w : ℕ) (hb : w<b) (hw : 1≤w) (n : ℕ) :
    let s : ℕ := b+w
    let m : ℕ := s+n
    let r0 : ℕ := m/2
    (∑ l∈range (m-r0),killed (s:ℤ) (b:ℤ) n ((r0:ℤ)+(l:ℤ)+1))=
      ∑ k∈range (b-w),law ((s:ℤ)-1) ((w:ℤ)+(k:ℤ)) n r0 := by
  dsimp only
  apply survival_window_count (s:=(b:ℤ)+(w:ℤ)) (b:=(b:ℤ)) (w:=(w:ℤ)) (d:=b-w)
  · rfl
  · omega
  · exact_mod_cast hb
  · omega
  · intro k hk
    omega

def denominator (s : ℤ) : ℕ→ℤ
| 0=>1
| n+1=>denominator s n*(s+(n:ℤ))
theorem denominator_pos (s : ℤ) (hs : 0<s) (n : ℕ) : 0<denominator s n := by
  induction n with
  | zero => simp [denominator]
  | succ n ih => exact mul_pos ih (by omega)
theorem denominator_adjacent (s : ℤ) (n : ℕ) :
    denominator s n*(s-1)=denominator (s-1) n*(s+(n:ℤ)-1) := by
  induction n with
  | zero => simp [denominator]
  | succ n ih =>
    simp only [denominator,Nat.cast_succ]
    calc
      _=(denominator s n*(s-1))*(s+(n:ℤ)) := by ring
      _=_ := by rw [ih]; ring

noncomputable def probability (s j : ℤ) (n : ℕ) (r : ℤ) : ℝ := (law s j n r:ℝ)/(denominator s n:ℝ)
noncomputable def killedProbability (s j : ℤ) (n : ℕ) (r : ℤ) : ℝ := (killed s j n r:ℝ)/(denominator s n:ℝ)
theorem adjacent_probability (s j : ℤ) (hs : 1<s) (n : ℕ) (r : ℤ) :
    probability s (j+1) n r-probability s j n r=
      ((s:ℝ)-1)/((s:ℝ)+(n:ℝ)-1)*(probability (s-1) j n (r-1)-probability (s-1) j n r) := by
  have h1 : (0:ℝ)<(denominator s n:ℝ) := by exact_mod_cast denominator_pos s (by omega) n
  have h2 : (0:ℝ)<(denominator (s-1) n:ℝ) := by exact_mod_cast denominator_pos (s-1) (by omega) n
  have h3 : (0:ℝ)<(s:ℝ)+(n:ℝ)-1 := by exact_mod_cast (by omega : 0<s+(n:ℤ)-1)
  have he : (denominator s n:ℝ)*((s:ℝ)-1)=(denominator (s-1) n:ℝ)*((s:ℝ)+(n:ℝ)-1) := by exact_mod_cast denominator_adjacent s n
  have ha : (law s (j+1) n r:ℝ)-(law s j n r:ℝ)=(law (s-1) j n (r-1):ℝ)-(law (s-1) j n r:ℝ) := by exact_mod_cast adjacent_count s j n r
  unfold probability
  rw [←sub_div,←sub_div,ha]
  field_simp [h1.ne',h2.ne',h3.ne']
  nlinarith [congrArg (fun x:ℝ=>x*((law (s-1) j n (r-1):ℝ)-(law (s-1) j n r:ℝ))) he]

theorem normalization_ratio (s : ℤ) (hs : 1<s) (n : ℕ) (X : ℝ) :
    X/(denominator s n:ℝ)=((s:ℝ)-1)/((s:ℝ)+(n:ℝ)-1)*(X/(denominator (s-1) n:ℝ)) := by
  have h1 : (0:ℝ)<(denominator s n:ℝ) := by exact_mod_cast denominator_pos s (by omega) n
  have h2 : (0:ℝ)<(denominator (s-1) n:ℝ) := by exact_mod_cast denominator_pos (s-1) (by omega) n
  have h3 : (0:ℝ)<(s:ℝ)+(n:ℝ)-1 := by exact_mod_cast (by omega : 0<s+(n:ℤ)-1)
  have he : (denominator s n:ℝ)*((s:ℝ)-1)=(denominator (s-1) n:ℝ)*((s:ℝ)+(n:ℝ)-1) := by exact_mod_cast denominator_adjacent s n
  field_simp [h1.ne',h2.ne',h3.ne']
  nlinarith [congrArg (fun z:ℝ=>z*X) he]
theorem survival_probability (b w : ℕ) (hb : w<b) (hw : 1≤w) (n : ℕ) :
    let s : ℕ := b+w
    let m : ℕ := s+n
    let r0 : ℕ := m/2
    (∑ l∈range (m-r0),killedProbability (s:ℤ) (b:ℤ) n ((r0:ℤ)+(l:ℤ)+1))=
      ((s:ℝ)-1)/((m:ℝ)-1)*(∑ k∈range (b-w),probability ((s:ℤ)-1) ((w:ℤ)+(k:ℤ)) n r0) := by
  dsimp only
  let s : ℕ := b+w
  let m : ℕ := s+n
  let r0 := m/2
  change (∑ l∈range (m-r0),killedProbability (s:ℤ) (b:ℤ) n ((r0:ℤ)+(l:ℤ)+1))=_
  have hc := canonical_survival_count b w hb hw n
  dsimp only at hc
  have he : (∑ l∈range (m-r0),(killed (s:ℤ) (b:ℤ) n ((r0:ℤ)+(l:ℤ)+1):ℝ))=
    ∑ k∈range (b-w),(law ((s:ℤ)-1) ((w:ℤ)+(k:ℤ)) n r0:ℝ) := by exact_mod_cast hc
  unfold killedProbability probability
  rw [←Finset.sum_div,←Finset.sum_div,he,normalization_ratio (s:ℤ) (by omega)]
  simp [s,m,r0,Int.natCast_ediv]

/-- Path weight of a first tie at the next step (zero at impossible odd total). -/
def firstHit (s b : ℤ) (n : ℕ) : ℤ :=
  if (s+(n:ℤ)+1)%2=0 then ((s+(n:ℤ)+1)/2)*killed s b n ((s+(n:ℤ)+1)/2) else 0
noncomputable def firstHitProbability (s b : ℤ) (n : ℕ) : ℝ :=
  (firstHit s b n:ℝ)/(denominator s (n+1):ℝ)
theorem first_hit_odd (s b : ℤ) (n : ℕ) (h : (s+(n:ℤ)+1)%2≠0) :
    firstHitProbability s b n=0 := by simp [firstHitProbability,firstHit,h]
theorem first_hit_even (s b w : ℤ) (d n : ℕ) (hs : s=b+w) (hd : b=w+(d:ℤ))
    (hb : b>w) (hw : 0<w) (hEven : (s+(n:ℤ)+1)%2=0) :
    firstHitProbability s b n=
      ((s:ℝ)+(n:ℝ)+1)*((s:ℝ)-1)/(2*((s:ℝ)+(n:ℝ))*((s:ℝ)+(n:ℝ)-1))*
      (∑ k∈range d,(probability (s-1) (w+(k:ℤ)) n ((s+(n:ℤ)+1)/2-1)-
      probability (s-1) (w+(k:ℤ)) n ((s+(n:ℤ)+1)/2))) := by
  let r := (s+(n:ℤ)+1)/2
  have hr : 2*r=s+(n:ℤ)+1 := by unfold r; omega
  have he : s-b=w := by omega
  have hbb : 2*b>s := by omega
  have hrr : 2*r>s+(n:ℤ) := by omega
  have hcount : killed s b n r=∑ k∈range d,(law (s-1) (w+(k:ℤ)) n (r-1)-law (s-1) (w+(k:ℤ)) n r) := by
    rw [killed_reflection s b hbb n r,if_pos hrr,he,hd,start_telescope]
  unfold firstHitProbability firstHit
  rw [if_pos hEven]
  change ((r*killed s b n r:ℤ):ℝ)/(denominator s (n+1):ℝ)=_
  rw [hcount]
  push_cast
  rw [denominator]
  push_cast
  unfold probability
  simp_rw [←sub_div,←Finset.sum_div]
  have hs1 : 1<s := by omega
  have hcur : (0:ℝ)<(s:ℝ)+(n:ℝ) := by exact_mod_cast (by omega : 0<s+(n:ℤ))
  have hprev : (0:ℝ)<(s:ℝ)+(n:ℝ)-1 := by exact_mod_cast (by omega : 0<s+(n:ℤ)-1)
  have hden : (0:ℝ)<(denominator s n:ℝ) := by exact_mod_cast denominator_pos s (by omega) n
  have hr' : (r:ℝ)=((s:ℝ)+(n:ℝ)+1)/2 := by
    have h := (show (2:ℝ)*(r:ℝ)=(s:ℝ)+(n:ℝ)+1 by exact_mod_cast hr)
    linarith
  rw [hr']
  have hmul (X D T : ℝ) : (((s:ℝ)+(n:ℝ)+1)/2*X)/(D*T)=(((s:ℝ)+(n:ℝ)+1)/2/T)*(X/D) := by ring
  rw [hmul,normalization_ratio s hs1 n]
  field_simp [hcur.ne',hprev.ne']
  <;> ring

#print axioms survival_probability
#print axioms first_hit_odd
#print axioms first_hit_even
#print axioms adjacent_count
#print axioms reflection_count
#print axioms killed_reflection
#print axioms survival_window_count
#print axioms canonical_survival_count
#print axioms denominator_adjacent
#print axioms adjacent_probability
end FriedmanUrn
