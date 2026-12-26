import Mathlib
open scoped BigOperators
open Finset
namespace GreedySumfree

def Binary (f : ℤ → ℤ) : Prop := ∀ x, 0 ≤ f x ∧ f x ≤ 1
def Forbidden (f : ℤ → ℤ) (d : ℤ) : Prop := ∀ x, f x+f (x+d) ≤ 1

def W (f : ℤ → ℤ) (x : ℤ) (L : ℕ) : ℤ := ∑ i ∈ range L, f (x+(i:ℤ))

def H (f : ℤ → ℤ) (x : ℤ) (L d : ℕ) : ℤ :=
  W (fun z => |f z-f (z+(d:ℤ))|) x L

theorem window_step (f : ℤ → ℤ) (x : ℤ) (L : ℕ) :
    W f (x+1) L-W f x L=f (x+L)-f x := by
  have h1 := sum_range_succ (fun k : ℕ => f (x+(k:ℤ))) L
  have h2 := sum_range_succ' (fun k : ℕ => f (x+(k:ℤ))) L
  have h3 : ∑ k ∈ range L, f (x+((k+1:ℕ):ℤ)) = W f (x+1) L := by
    unfold W
    apply sum_congr rfl
    intro i _
    push_cast
    congr 1
    ring
  rw [h3] at h2
  change ∑ k ∈ range (L+1), f (x+(k:ℤ)) = W f x L+f (x+(L:ℤ)) at h1
  simp only [Nat.cast_zero,add_zero] at h2
  omega

theorem window_shift (f : ℤ → ℤ) (hf : Binary f) (x : ℤ) (L d : ℕ) :
    |W f (x+d) L-W f x L| ≤ (d:ℤ) := by
  induction d with
  | zero => simp
  | succ d ih =>
    have hstep := window_step f (x+d) L
    have hbound := hf (x+d+L)
    have hbound' := hf (x+d)
    have ha : |W f (x+d+1) L-W f (x+d) L| ≤ 1 := by
      rw [hstep,abs_le]
      omega
    have h := abs_sub_le (W f (x+d+1) L) (W f (x+d) L) (W f x L)
    push_cast
    have he : x+(d:ℤ)+1=x+((d:ℤ)+1) := by ring
    rw [he] at h ha
    omega

def Clique (f : ℤ → ℤ) (t : ℕ) (s : ℕ → ℕ) : Prop :=
  ∀ i j, i< j → j< t → Forbidden f ((s j:ℤ)-(s i:ℤ))

theorem clique_sum (f : ℤ → ℤ) (hf : Binary f) (t : ℕ) (s : ℕ → ℕ)
    (hc : Clique f t s) (x : ℤ) :
    ∑ i ∈ range t, f (x+(s i:ℤ)) ≤ 1 := by
  classical
  by_cases hex : ∃ i ∈ range t, f (x+(s i:ℤ))=1
  · obtain ⟨i,hi,hfi⟩ := hex
    have hzero (j : ℕ) (hj : j ∈ range t) (hne : j ≠ i) :
      f (x+(s j:ℤ))=0 := by
      have hfj := hf (x+(s j:ℤ))
      rcases lt_or_gt_of_ne hne with h|h
      · have hfor := hc j i h (mem_range.mp hi) (x+(s j:ℤ))
        have he : x+(s j:ℤ)+((s i:ℤ)-(s j:ℤ))=x+s i := by ring
        rw [he,hfi] at hfor
        omega
      · have hfor := hc i j h (mem_range.mp hj) (x+(s i:ℤ))
        have he : x+(s i:ℤ)+((s j:ℤ)-(s i:ℤ))=x+s j := by ring
        rw [he,hfi] at hfor
        omega
    rw [sum_eq_single i hzero (fun h => False.elim (h hi)),hfi]
  · have he : ∑ i ∈ range t, f (x+(s i:ℤ))=0 := by
      apply sum_eq_zero
      intro i hi
      have h := hf (x+(s i:ℤ))
      by_contra hn
      apply hex
      exact ⟨i,hi,by omega⟩
    rw [he]
    norm_num

theorem clique_window (f : ℤ → ℤ) (hf : Binary f) (t : ℕ) (s : ℕ → ℕ)
    (hc : Clique f t s) (x : ℤ) (L : ℕ) :
    (t:ℤ)*W f x L ≤ L+∑ i ∈ range t, (s i:ℤ) := by
  have h1 : ∑ i ∈ range t, W f (x+s i) L ≤ (L:ℤ) := by
    unfold W
    rw [sum_comm]
    have h : ∑ i ∈ range L, (∑ j ∈ range t, f (x+(s j:ℤ)+(i:ℤ))) ≤
        ∑ _i ∈ range L, (1:ℤ) := by
      apply sum_le_sum
      intro i _
      calc
        _ = ∑ j ∈ range t, f (x+(i:ℤ)+(s j:ℤ)) := by
          apply sum_congr rfl
          intro j _
          congr 1
          ring
        _ ≤ _ := clique_sum f hf t s hc _
    simpa using h
  have h2 : ∑ i ∈ range t, (W f x L-(s i:ℤ)) ≤ ∑ i ∈ range t,W f (x+s i) L := by
    apply sum_le_sum
    intro i _
    have h := (abs_le.mp (window_shift f hf x L (s i))).1
    omega
  rw [sum_sub_distrib,sum_const,card_range,nsmul_eq_mul] at h2
  omega

theorem difference_binary (f : ℤ → ℤ) (hf : Binary f) (d : ℕ) :
    Binary (fun z => |f z-f (z+(d:ℤ))|) := by
  intro z
  have h1 := hf z
  have h2 := hf (z+d)
  exact ⟨abs_nonneg _, abs_le.mpr (by omega)⟩

theorem clique_swap_pointwise (f : ℤ → ℤ) (hf : Binary f)
    (t : ℕ) (s u : ℕ → ℕ) (hs : Clique f t s) (hu : Clique f t u)
    (q : ℕ) (hq : q< t) (hag : ∀ i< t, i ≠ q → s i=u i) (z : ℤ) :
    |f (z+s q)-f (z+u q)| ≤
      2-(∑ i ∈ range t, f (z+s i))-(∑ i ∈ range t, f (z+u i)) := by
  have h1 := clique_sum f hf t s hs z
  have h2 := clique_sum f hf t u hu z
  have hq' : q ∈ range t := mem_range.mpr hq
  have h3 := sum_erase_add (range t) (fun i => f (z+(s i:ℤ))) hq'
  have h4 := sum_erase_add (range t) (fun i => f (z+(u i:ℤ))) hq'
  have he : ∑ i ∈ (range t).erase q, f (z+(s i:ℤ)) =
      ∑ i ∈ (range t).erase q, f (z+(u i:ℤ)) := by
    apply sum_congr rfl
    intro i hi
    rw [hag i (mem_range.mp (mem_erase.mp hi).2) (mem_erase.mp hi).1]
  rw [he] at h3
  apply abs_le.mpr
  constructor <;> linarith

theorem clique_swap_window (f : ℤ → ℤ) (hf : Binary f)
    (t : ℕ) (s u : ℕ → ℕ) (hs : Clique f t s) (hu : Clique f t u)
    (q : ℕ) (hq : q< t) (hag : ∀ i< t, i ≠ q → s i=u i)
    (d : ℕ) (heq : u q=s q+d) (x : ℤ) (L : ℕ) :
    H f x L d ≤ 2*((L:ℤ)-(t:ℤ)*W f x L)+
      (∑ i ∈ range t, (s i:ℤ))+(∑ i ∈ range t,(u i:ℤ))+(s q:ℤ) := by
  have hp : H f (x+s q) L d ≤
      2*(L:ℤ)-(∑ i ∈ range t,W f (x+s i) L)-
       (∑ i ∈ range t,W f (x+u i) L) := by
    unfold H W
    have h : ∑ i ∈ range L, |f (x+(s q:ℤ)+(i:ℤ))-f (x+(s q:ℤ)+(i:ℤ)+d)| ≤
      ∑ i ∈ range L, (2-(∑ j ∈ range t, f (x+(i:ℤ)+(s j:ℤ)))-
                             (∑ j ∈ range t, f (x+(i:ℤ)+(u j:ℤ)))) := by
      apply sum_le_sum
      intro i _
      have h := clique_swap_pointwise f hf t s u hs hu q hq hag (x+i)
      rw [heq] at h
      push_cast at h
      have hh1 : x+(s q:ℤ)+(i:ℤ)=x+(i:ℤ)+(s q:ℤ) := by ring
      rw [hh1]
      simpa only [←add_assoc] using h
    rw [sum_sub_distrib,sum_sub_distrib,sum_const,card_range,nsmul_eq_mul] at h
    rw [sum_comm (s:=range L) (t:=range t),sum_comm (s:=range L) (t:=range t)] at h
    have hs' : ∑ j ∈ range t, ∑ i ∈ range L, f (x+(i:ℤ)+(s j:ℤ)) =
        ∑ j ∈ range t, ∑ i ∈ range L, f (x+(s j:ℤ)+(i:ℤ)) := by
      apply sum_congr rfl
      intro j _
      apply sum_congr rfl
      intro i _
      congr 1
      ring
    have hu' : ∑ j ∈ range t, ∑ i ∈ range L, f (x+(i:ℤ)+(u j:ℤ)) =
        ∑ j ∈ range t, ∑ i ∈ range L, f (x+(u j:ℤ)+(i:ℤ)) := by
      apply sum_congr rfl
      intro j _
      apply sum_congr rfl
      intro i _
      congr 1
      ring
    rw [hs',hu'] at h
    linarith
  have lower (v : ℕ → ℕ) : (t:ℤ)*W f x L-(∑ i ∈ range t,(v i:ℤ)) ≤
      ∑ i ∈ range t,W f (x+v i) L := by
    have h : ∑ i ∈ range t,(W f x L-(v i:ℤ)) ≤ ∑ i ∈ range t,W f (x+v i) L := by
      apply sum_le_sum
      intro i _
      have h := (abs_le.mp (window_shift f hf x L (v i))).1
      omega
    rwa [sum_sub_distrib,sum_const,card_range,nsmul_eq_mul] at h
  have hd := (abs_le.mp (window_shift _ (difference_binary f hf d) x L (s q))).1
  change -(s q:ℤ) ≤ H f (x+s q) L d-H f x L d at hd
  linarith [lower s,lower u]

def Shift (m k h : ℕ) (i : ℕ) : ℕ := i*m+(if h≤ i then k else 0)

def Band (f : ℤ → ℤ) (t m B : ℕ) : Prop :=
  ∀ j k : ℕ, 1≤ j → j< t → k≤B → Forbidden f ((j:ℤ)*m+k)

theorem shift_clique (f : ℤ → ℤ) (t m B : ℕ)
    (hb : Band f t m B) (k h : ℕ) (hk : k≤B) :
    Clique f t (Shift m k h) := by
  intro i j hij hj
  have hji : 1≤ j-i := by omega
  have hlt : j-i< t := by omega
  have hc : ((j-i:ℕ):ℤ)=(j:ℤ)-i := by omega
  unfold Shift
  push_cast
  by_cases hi : h≤ i
  · have hjh : h≤ j := by omega
    simp [hi,hjh]
    have he : (j:ℤ)*m-(i:ℤ)*m=((j-i:ℕ):ℤ)*m+0 := by rw [hc]; ring
    rw [he]
    exact hb (j-i) 0 hji hlt (Nat.zero_le B)
  · by_cases hjh : h≤ j
    · simp [hi,hjh]
      have he : (j:ℤ)*m+(k:ℤ)-(i:ℤ)*m=((j-i:ℕ):ℤ)*m+k := by rw [hc]; ring
      rw [he]
      exact hb (j-i) k hji hlt hk
    · simp [hi,hjh]
      have he : (j:ℤ)*m-(i:ℤ)*m=((j-i:ℕ):ℤ)*m+0 := by rw [hc]; ring
      rw [he]
      exact hb (j-i) 0 hji hlt (Nat.zero_le B)

theorem shift_cost_bound (t m B k h : ℕ) (hk : k≤B) :
    ∑ i ∈ range t, (Shift m k h i:ℤ) ≤ (t:ℤ)*((t:ℤ)*m+B) := by
  have hh : ∑ i ∈ range t, (Shift m k h i:ℤ) ≤
      ∑ _i ∈ range t, ((t:ℤ)*m+B) := by
    apply sum_le_sum
    intro i hi
    have hit : i≤ t := by have hh := mem_range.mp hi; omega
    have hmul := Nat.mul_le_mul_right m hit
    have hbound : Shift m k h i ≤ t*m+B := by
      unfold Shift
      split <;> omega
    exact_mod_cast hbound
  simpa [sum_const,card_range,nsmul_eq_mul] using hh

theorem forbidden_band_swap (f : ℤ → ℤ) (hf : Binary f)
    (t m B : ℕ) (ht : 2≤ t) (hb : Band f t m B) (k : ℕ) (hk : k≤B)
    (x : ℤ) (L : ℕ) :
    H f x L k ≤ 2*((L:ℤ)-(t:ℤ)*W f x L)+2*(t:ℤ)*((t:ℤ)*m+B)+m := by
  let s := Shift m k 2
  let u := Shift m k 1
  have hq : 1< t := by omega
  have hag : ∀ i< t, i ≠ 1 → s i=u i := by
    intro i _ hne
    by_cases hz : i=0
    · subst i; simp [s,u,Shift]
    · have hi : 2≤ i := by omega
      have hi' : 1≤ i := by omega
      simp [s,u,Shift,hi,hi']
  have he : u 1=s 1+k := by simp [s,u,Shift]
  have h := clique_swap_window f hf t s u (shift_clique f t m B hb k 2 hk)
    (shift_clique f t m B hb k 1 hk) 1 hq hag k he x L
  have h1 := shift_cost_bound t m B k 2 hk
  have h2 := shift_cost_bound t m B k 1 hk
  have hm : s 1=m := by simp [s,Shift]
  rw [hm] at h
  change ∑ i ∈ range t, (s i:ℤ) ≤ _ at h1
  change ∑ i ∈ range t, (u i:ℤ) ≤ _ at h2
  linarith

theorem H_triangle (f : ℤ → ℤ) (hf : Binary f) (x : ℤ) (L a b : ℕ) :
    H f x L (a+b) ≤ H f x L a+H f x L b+a := by
  have h1 : H f x L (a+b) ≤ H f x L a+H f (x+a) L b := by
    unfold H W
    rw [←sum_add_distrib]
    apply sum_le_sum
    intro i _
    push_cast
    have he : x+(a:ℤ)+(i:ℤ)=x+(i:ℤ)+(a:ℤ) := by ring
    rw [he]
    simp only [←add_assoc]
    exact abs_sub_le _ _ _
  have h2 := (abs_le.mp (window_shift _ (difference_binary f hf b) x L a)).2
  change H f (x+a) L b-H f x L b ≤ (a:ℤ) at h2
  omega

theorem H_forbidden_lower (f : ℤ → ℤ) (hf : Binary f) (A : ℕ)
    (hA : Forbidden f A) (x : ℤ) (L : ℕ) :
    2*W f x L-A ≤ H f x L A := by
  have h1 : H f x L A = W f x L+W f (x+A) L := by
    unfold H W
    rw [←sum_add_distrib]
    apply sum_congr rfl
    intro i _
    have h1 := hf (x+i)
    have h2 := hf (x+i+A)
    have h3 := hA (x+i)
    have he : x+(A:ℤ)+(i:ℤ)=x+(i:ℤ)+A := by ring
    rw [he]
    change |f (x+i)-f (x+i+A)|=f (x+i)+f (x+i+A)
    rw [abs_eq_max_neg]
    omega
  have h2 := (abs_le.mp (window_shift f hf x L A)).1
  omega

theorem finite_window_two_shift_gap (f : ℤ → ℤ) (hf : Binary f)
    (t m B A a b : ℕ) (ht : 2≤ t) (hb : Band f t m B)
    (hA : Forbidden f A) (ha : a≤B) (hb' : b≤B) (hs : a+b=A)
    (x : ℤ) (L : ℕ) :
    (2+4*(t:ℤ))*W f x L ≤
      4*(L:ℤ)+4*(t:ℤ)*((t:ℤ)*m+B)+2*(m:ℤ)+A+a := by
  have h1 := forbidden_band_swap f hf t m B ht hb a ha x L
  have h2 := forbidden_band_swap f hf t m B ht hb b hb' x L
  have h3 := H_triangle f hf x L a b
  rw [hs] at h3
  have h4 := H_forbidden_lower f hf A hA x L
  linarith

theorem finite_window_three_shift_gap (f : ℤ → ℤ) (hf : Binary f)
    (t m B A a b c : ℕ) (ht : 2≤ t) (hb : Band f t m B)
    (hA : Forbidden f A) (ha : a≤B) (hb' : b≤B) (hc : c≤B) (hs : a+b+c=A)
    (x : ℤ) (L : ℕ) :
    (2+6*(t:ℤ))*W f x L ≤
      6*(L:ℤ)+6*(t:ℤ)*((t:ℤ)*m+B)+3*(m:ℤ)+A+(a:ℤ)+(a+b:ℕ) := by
  have h1 := forbidden_band_swap f hf t m B ht hb a ha x L
  have h2 := forbidden_band_swap f hf t m B ht hb b hb' x L
  have h3 := forbidden_band_swap f hf t m B ht hb c hc x L
  have h4 := H_triangle f hf x L a b
  have h5 := H_triangle f hf x L (a+b) c
  rw [hs] at h5
  have h6 := H_forbidden_lower f hf A hA x L
  linarith

theorem finite_window_general_bound (f : ℤ → ℤ) (hf : Binary f)
    (t m B : ℕ) (hb : Band f t m B) (x : ℤ) (L : ℕ) :
    (t:ℤ)*W f x L ≤ L+(t:ℤ)*((t:ℤ)*m+B) := by
  have h := clique_window f hf t (Shift m 0 0) (shift_clique f t m B hb 0 0 (Nat.zero_le B)) x L
  have hcost := shift_cost_bound t m B 0 0 (Nat.zero_le B)
  omega

theorem finite_window_historical_gap (f : ℤ → ℤ) (hf : Binary f)
    (t m A : ℕ) (ht : 2≤ t) (hA : 2*(t-1)≤ A)
    (hband : Band f t m (A-(t-1))) (hforbid : Forbidden f A)
    (x : ℤ) (L : ℕ) :
    (2+4*(t:ℤ))*W f x L ≤ 4*(L:ℤ)+
      4*(t:ℤ)*((t:ℤ)*m+(A-(t-1):ℕ))+2*(m:ℤ)+A+(t-1:ℕ) := by
  exact finite_window_two_shift_gap f hf t m (A-(t-1)) A (t-1) (A-(t-1)) ht hband
    hforbid (by omega) le_rfl (by omega) x L

theorem finite_window_three_seed_exception (f : ℤ → ℤ) (hf : Binary f)
    (m : ℕ) (hband : Band f 3 m 1) (hforbid : Forbidden f 3)
    (x : ℤ) (L : ℕ) :
    20*W f x L ≤ 6*(L:ℤ)+57*(m:ℤ)+24 := by
  have h := finite_window_three_shift_gap f hf 3 m 1 3 1 1 1 (by norm_num) hband hforbid
    le_rfl le_rfl le_rfl (by norm_num) x L
  norm_num at h ⊢
  linarith

#print axioms window_step
#print axioms window_shift
#print axioms clique_sum
#print axioms clique_window
#print axioms difference_binary
#print axioms clique_swap_pointwise
#print axioms clique_swap_window
#print axioms shift_clique
#print axioms shift_cost_bound
#print axioms forbidden_band_swap
#print axioms H_triangle
#print axioms H_forbidden_lower
#print axioms finite_window_two_shift_gap
#print axioms finite_window_three_shift_gap
#print axioms finite_window_general_bound
#print axioms finite_window_historical_gap
#print axioms finite_window_three_seed_exception
end GreedySumfree
