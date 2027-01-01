import LocalMatch
namespace H94
open Classical
noncomputable section
theorem abs_le_double {r:ℕ} {d e:ℤ} (hd:|d|≤r) (he:|e|≤r) : |d+e|≤(2*r:ℕ) := by
  have H:=abs_add_le d e
  push_cast
  omega
theorem abs_le_of_double {r:ℕ} {d:ℤ} (hd:|d|≤r) : |d|≤(2*r:ℕ) := by push_cast; omega
theorem shift_self {t:Bool} (x:Domain t) (d:ℤ) : Shift x x d ↔ d=0 := by
  constructor
  · intro h; linarith [h.2]
  · rintro rfl; exact ⟨rfl,by ring⟩
theorem match_extend {t u:Bool} {k r:ℕ} {xs:Fin k→Domain t} {ys:Fin k→Domain u}
    (h:Match (2*r) xs ys) (x:Domain t) :
    ∃ y:Domain u,Match r (Fin.snoc xs x) (Fin.snoc ys y) := by
  have hold : Match r xs ys := match_mono h (by omega)
  suffices H : ∃ y:Domain u,LocMatch r x y ∧
      (∀ j (d:ℤ),|d|≤r→(Shift x (xs j) d↔Shift y (ys j) d)) by
    obtain ⟨y,hl,hp⟩:=H
    refine ⟨y,?_,?_⟩
    · intro i
      refine Fin.lastCases ?_ (fun j=>?_) i
      · simpa only [Fin.snoc_last] using hl
      · simpa only [Fin.snoc_castSucc] using hold.1 j
    · intro i j d hd
      refine Fin.lastCases ?_ (fun i=>?_) i
      · refine Fin.lastCases ?_ (fun j=>?_) j
        · simpa only [Fin.snoc_last] using (shift_self x d).trans (shift_self y d).symm
        · simpa only [Fin.snoc_last,Fin.snoc_castSucc] using hp j d hd
      · refine Fin.lastCases ?_ (fun j=>?_) j
        · rw [Fin.snoc_last,Fin.snoc_last,Fin.snoc_castSucc,Fin.snoc_castSucc]
          have hneg:|-d|≤r:=by simpa only [abs_neg] using hd
          have HH:=hp i (-d) hneg
          constructor
          · intro H
            have H':Shift y (ys i) (-d):=HH.mp (shift_reverse H)
            simpa using shift_reverse H'
          · intro H
            have H':Shift x (xs i) (-d):=HH.mpr (shift_reverse H)
            simpa using shift_reverse H'
        · simpa only [Fin.snoc_castSucc] using hold.2 i j d hd
  by_cases hnear:∃ i:Fin k,∃ d:ℤ,|d|≤r∧Shift (xs i) x d
  · obtain ⟨i,d,hd,hx⟩:=hnear
    have hA:Available (xs i) d:=⟨x,hx⟩
    obtain ⟨y,hy⟩:=(h.1 i d (abs_le_of_double hd)).mp hA
    refine ⟨y,?_,?_⟩
    · intro e he
      rw [available_from_anchor hx,available_from_anchor hy]
      exact h.1 i (d+e) (abs_le_double hd he)
    · intro j e he
      rw [shift_from_anchor hx,shift_from_anchor hy]
      exact h.2 i j (d+e) (abs_le_double hd he)
  · obtain ⟨y,hly,hfar⟩:=fresh_locMatch r x ys
    refine ⟨y,hly,?_⟩
    intro j d hd
    constructor
    · intro H
      exact False.elim (hnear ⟨j,-d,by simpa only [abs_neg] using hd,shift_reverse H⟩)
    · intro H
      exact False.elim (hfar j H.1)
end
end H94

#print axioms H94.abs_le_double
#print axioms H94.abs_le_of_double
#print axioms H94.shift_self
#print axioms H94.match_extend
