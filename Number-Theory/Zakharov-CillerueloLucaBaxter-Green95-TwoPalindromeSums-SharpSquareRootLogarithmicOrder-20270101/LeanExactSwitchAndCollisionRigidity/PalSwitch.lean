import PalBase
namespace Palindrome
open scoped BigOperators

def Dcoef (g:ℤ) (d:ℕ) (i:ℕ):ℤ:=
  if i=0  ∨  i=d+1 then 1 else if i ≤ d then -(g-1) else 0

def Ecoef (i:ℕ):ℤ:=if i<2 then -1 else 0

theorem Dcoef_zero (g:ℤ) (d i:ℕ) (h:d+2 ≤ i):Dcoef g d i=0:=by
  simp [Dcoef,show i ≠ 0 by omega,show i ≠ d+1 by omega,show ¬ i ≤ d by omega]

theorem Ecoef_zero (i:ℕ) (h:2 ≤ i):Ecoef i=0:=by simp [Ecoef,show ¬ i<2 by omega]

theorem Dcoef_val (g:ℤ) (d:ℕ):val g (d+2) (Dcoef g d)=g+1:=by
  unfold val
  rw [show d+2=(d+1)+1 by omega,Finset.sum_range_succ,Finset.sum_range_succ']
  have H:∑i∈Finset.range d,Dcoef g d (i+1)*g^(i+1)= -g*(g^d-1):=by
    rw [←geom g d,Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro i hi
    have hi':i<d:=Finset.mem_range.mp hi
    simp [Dcoef,show i ≠ d by omega,show i+1 ≤ d by omega,pow_succ]
    ring
  rw [H]
  simp [Dcoef,pow_succ]
  ring

theorem Dcoef_rev (g:ℤ) (d:ℕ):revVal g (d+2) (Dcoef g d)=g+1:=by
  rw [←val_rev g (d+2) (Dcoef g d),Dcoef_val]
  intro i hi
  by_cases h0:i=0
  · subst i; simp [Dcoef]
  · by_cases h1:i=d+1
    · subst i; simp [Dcoef]
    · have H:d+1-i ≤ d:=by omega
      have H0:d+1-i ≠ 0:=by omega
      have H1:d+1-i ≠ d+1:=by omega
      rw [show d+2-1-i=d+1-i by omega]
      simp only [Dcoef, H0,H1,h0,h1,false_or,if_false,H,if_true,show i ≤ d by omega]

theorem Ecoef_val (g:ℤ):val g 2 Ecoef=-(g+1):=by
  norm_num [val,Ecoef,Finset.sum_range_succ]
  

theorem Ecoef_rev (g:ℤ):revVal g 2 Ecoef=-(g+1):=by
  rw [←val_rev g 2 Ecoef,Ecoef_val]
  intro i hi
  have H:i=0 ∨ i=1:=by omega
  rcases H with rfl|rfl <;> decide

def shift (j:ℕ) (a:ℕ → ℤ) (i:ℕ):ℤ:=if j ≤ i then a (i-j) else 0

theorem shift_support (j w:ℕ) (a:ℕ → ℤ) (ha:∀ i : ℕ, w  ≤  i → a i = 0) (i:ℕ) (h:shift j a i ≠ 0):
    j ≤ i  ∧  i<j+w:=by
  unfold shift at h
  by_cases hi:j ≤ i
  · refine ⟨hi,?_⟩
    by_contra hn
    rw [if_pos hi,ha _ (by omega)] at h
    exact h rfl
  · rw [if_neg hi] at h
    exact False.elim (h rfl)

theorem shift_val (g:ℤ) (n j w:ℕ) (a:ℕ → ℤ) (ha:∀ i : ℕ, w  ≤  i → a i = 0) (h:j+w ≤ n):
    val g n (shift j a)=g^j*val g w a:=by
  rw [val_pad g n (j+w) (shift j a) h (fun i hi=>by by_contra hn; exact (not_lt_of_ge hi) (shift_support j w a ha i hn).2)]
  rw [val_strip g (j+w) j (shift j a) (by omega) (fun i hi=>by simp [shift,show ¬ j ≤ i by omega]),Nat.add_sub_cancel_left]
  congr 1
  unfold val
  apply Finset.sum_congr rfl
  intro i _
  simp [shift]

theorem revVal_pad (g:ℤ) (n w:ℕ) (a:ℕ → ℤ) (h:w ≤ n) (ha:∀ i : ℕ, w  ≤  i → a i = 0):
    revVal g n a=g^(n-w)*revVal g w a:=by
  unfold revVal
  rw [Finset.mul_sum]
  have HE(i:ℕ)(hi:i∈Finset.range w):g^(n-w)*(a i*g^(w-1-i))=a i*g^(n-1-i):=by
    have H:n-w+(w-1-i)=n-1-i:=by have :=Finset.mem_range.mp hi; omega
    rw [←H,pow_add]
    ring
  have H:∑i∈Finset.range w,g^(n-w)*(a i*g^(w-1-i))=∑i∈Finset.range w,a i*g^(n-1-i):=
    Finset.sum_congr rfl HE
  rw [H]
  symm
  apply Finset.sum_subset (Finset.range_subset_range.mpr h)
  intro i _ hi
  rw [ha i (Nat.le_of_not_lt (fun hh=>hi (Finset.mem_range.mpr hh))),zero_mul]

theorem shift_rev (g:ℤ) (n j w:ℕ) (a:ℕ → ℤ) (ha:∀ i : ℕ, w  ≤  i → a i = 0) (h:j+w ≤ n):
    revVal g n (shift j a)=g^(n-j-w)*revVal g w a:=by
  rw [revVal_strip g n j (shift j a) (by omega) (fun i hi=>by simp [shift,show ¬ j ≤ i by omega])]
  have H:(fun i=>shift j a (j+i))=a:=by funext i; simp [shift]
  rw [H,revVal_pad g (n-j) w a (by omega) ha]

def reflect (n:ℕ) (f:ℕ → ℤ) (i:ℕ):ℤ:=if i<n then f i+f (n-1-i) else 0

theorem reflect_val (g:ℤ) (n:ℕ) (f:ℕ → ℤ):
    val g n (reflect n f)=val g n f+revVal g n f:=by
  unfold val revVal
  have H:∑i∈Finset.range n,reflect n f i*g^i=
      ∑i∈Finset.range n,(f i+f (n-1-i))*g^i:=by
    apply Finset.sum_congr rfl
    intro i hi
    rw [reflect,if_pos (Finset.mem_range.mp hi)]
  rw [H]
  simp_rw [add_mul,Finset.sum_add_distrib]
  congr 1
  conv_lhs=> rw [←Finset.sum_range_reflect]
  apply Finset.sum_congr rfl
  intro i hi
  rw [show n-1-(n-1-i)=i by have :=Finset.mem_range.mp hi; omega]

theorem reflect_Pal (g:ℤ) (n j w:ℕ) (p f:ℕ → ℤ) (hp:Pal g n p)
    (hj:1 ≤ j) (hwindow:j+w ≤ n/2)
    (hs:∀i,f i ≠ 0 → j ≤ i  ∧  i<j+w)
    (hvalid:∀i<n,0 ≤ p i+f i  ∧  p i+f i<g):
    Pal g n (fun i=>p i+reflect n f i):=by
  refine ⟨?_,?_,?_,?_⟩
  · intro i hi
    have hmi:n-1-i<n:=by omega
    change 0 ≤ p i+reflect n f i ∧ p i+reflect n f i<g
    rw [reflect,if_pos hi]
    by_cases hf:f (n-1-i)=0
    · rw [hf,add_zero]
      exact hvalid i hi
    · have H:=hs _ hf
      have hz:f i=0:=by by_contra hn; have hh:=hs i hn; omega
      rw [hz,zero_add,←hp.2.2.1 i hi]
      exact hvalid _ hmi
  · intro i hi
    change p i+reflect n f i=0
    rw [hp.2.1 i hi,reflect,if_neg (not_lt_of_ge hi),add_zero]
  · intro i hi
    have hmi:n-1-i<n:=by omega
    change p (n-1-i)+reflect n f (n-1-i)=p i+reflect n f i
    rw [hp.2.2.1 i hi]
    simp only [reflect,if_pos hi,if_pos hmi,show n-1-(n-1-i)=i by omega,add_comm (f (n-1-i)) (f i)]
  · have hn:0<n:=by omega
    have h0:f 0=0:=by by_contra H; have :=hs 0 H; omega
    have hlast:f (n-1)=0:=by by_contra H; have :=hs _ H; omega
    simp [reflect,hn,h0,hlast,hp.2.2.2]

end Palindrome
#print axioms Palindrome.Dcoef_val
#print axioms Palindrome.Dcoef_rev
#print axioms Palindrome.Ecoef_val
#print axioms Palindrome.Ecoef_rev
#print axioms Palindrome.shift_support
#print axioms Palindrome.shift_val
#print axioms Palindrome.shift_rev
#print axioms Palindrome.reflect_val
#print axioms Palindrome.reflect_Pal
