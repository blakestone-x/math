import PalSwitch
namespace Palindrome

def longSwitch (g:ℤ) (m d j:ℕ) (p:ℕ → ℤ):ℕ → ℤ:=
  fun i=>p i+reflect (m+d) (shift j (Dcoef g d)) i

def shortSwitch (m j:ℕ) (q:ℕ → ℤ):ℕ → ℤ:=
  fun i=>q i+reflect m (shift j Ecoef) i

theorem long_valid (g:ℤ) (m d j:ℕ) (p:ℕ → ℤ) (hp:Pal g (m+d) p)
    (_hw:j+d+2 ≤ m/2) (h0:p j ≤ g-2) (hend:p (j+d+1) ≤ g-2)
    (hmid:∀ k, 1 ≤ k → k ≤ d → p (j+k)=g-1) :
    ∀ i<m+d, 0 ≤ p i+shift j (Dcoef g d) i  ∧  p i+shift j (Dcoef g d) i<g:=by
  intro i hi
  have H:=hp.1 i hi
  by_cases hz:shift j (Dcoef g d) i=0
  · simpa [hz] using H
  · obtain ⟨hj,hu⟩:=shift_support j (d+2) (Dcoef g d) (fun i h=>Dcoef_zero g d i h) i hz
    rw [shift,if_pos hj]
    by_cases h:i=j
    · subst i; simp [Dcoef]; omega
    · by_cases he:i=j+d+1
      · subst i; rw [show j+d+1-j=d+1 by omega]; simp [Dcoef]; omega
      · have hu':1 ≤ i-j  ∧  i-j ≤ d:=by omega
        have HH:=hmid (i-j) hu'.1 hu'.2
        rw [show j+(i-j)=i by omega] at HH
        simp [Dcoef,show i-j ≠ 0 by omega,show i-j ≠ d+1 by omega,hu'.2,HH]
        omega

theorem short_valid (g:ℤ) (m j:ℕ) (q:ℕ → ℤ) (hq:Pal g m q)
    (h0:1 ≤ q j) (h1:1 ≤ q (j+1)):
    ∀ i<m,0 ≤ q i+shift j Ecoef i  ∧  q i+shift j Ecoef i<g:=by
  intro i hi
  have H:=hq.1 i hi
  by_cases hz:shift j Ecoef i=0
  · simpa [hz] using H
  · obtain ⟨hj,hu⟩:=shift_support j 2 Ecoef (fun i h=>Ecoef_zero i h) i hz
    rw [shift,if_pos hj,Ecoef,if_pos (by omega)]
    have HH:i=j ∨ i=j+1:=by omega
    rcases HH with rfl|rfl <;> omega

theorem reflected_switch (g:ℤ) (m d j:ℕ) (p q:ℕ → ℤ) (hp:Pal g (m+d) p) (hq:Pal g m q)
    (hj:1 ≤ j) (hw:j+d+2 ≤ m/2) (h0:p j ≤ g-2) (hend:p (j+d+1) ≤ g-2)
    (hmid:∀ k, 1 ≤ k → k ≤ d → p (j+k)=g-1) (hs0:1 ≤ q j) (hs1:1 ≤ q (j+1)):
    Pal g (m+d) (longSwitch g m d j p)  ∧ 
    Pal g m (shortSwitch m j q)  ∧ 
    val g (m+d) (longSwitch g m d j p)+val g m (shortSwitch m j q)=val g (m+d) p+val g m q  ∧ 
    longSwitch g m d j p j=p j+1:=by
  have hsL:∀ i, shift j (Dcoef g d) i ≠ 0 → j ≤ i  ∧  i<j+(d+2):=
    fun i h=>shift_support j (d+2) (Dcoef g d) (fun i h=>Dcoef_zero g d i h) i h
  have hsS:∀ i, shift j Ecoef i ≠ 0 → j ≤ i  ∧  i<j+2:=
    fun i h=>shift_support j 2 Ecoef (fun i h=>Ecoef_zero i h) i h
  refine ⟨?_,?_,?_,?_⟩
  · exact reflect_Pal g (m+d) j (d+2) p _ hp hj (by omega) hsL (long_valid g m d j p hp hw h0 hend hmid)
  · exact reflect_Pal g m j 2 q _ hq hj (by omega) hsS (short_valid g m j q hq hs0 hs1)
  · unfold longSwitch shortSwitch
    rw [val_add,val_add,reflect_val,reflect_val]
    rw [shift_val g (m+d) j (d+2) (Dcoef g d) (fun i h=>Dcoef_zero g d i h) (by omega),
      shift_rev g (m+d) j (d+2) (Dcoef g d) (fun i h=>Dcoef_zero g d i h) (by omega),
      shift_val g m j 2 Ecoef (fun i h=>Ecoef_zero i h) (by omega),
      shift_rev g m j 2 Ecoef (fun i h=>Ecoef_zero i h) (by omega),
      Dcoef_val,Dcoef_rev,Ecoef_val,Ecoef_rev,show m+d-j-(d+2)=m-j-2 by omega]
    ring
  · unfold longSwitch
    rw [reflect,if_pos (by omega)]
    have hz:shift j (Dcoef g d) (m+d-1-j)=0:=by by_contra H; have :=hsL _ H; omega
    rw [hz,add_zero]
    simp [shift,Dcoef]

end Palindrome
#print axioms Palindrome.long_valid
#print axioms Palindrome.short_valid
#print axioms Palindrome.reflected_switch
