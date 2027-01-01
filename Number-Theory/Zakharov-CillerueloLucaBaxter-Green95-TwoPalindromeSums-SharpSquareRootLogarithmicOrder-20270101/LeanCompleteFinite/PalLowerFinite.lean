import PalUnion
import PalActualCount
namespace Palindrome
open scoped BigOperators
noncomputable section
local instance (g n:ℕ):Fintype (FreeDigits g n):=inferInstanceAs (Fintype (Fin (g-1) × (Fin (half n-1) → Fin g)))

theorem notbad_good (g m d:ℕ) (hg:2 ≤ g) (hm:0<m) (hd:2 ≤ d) (x:FreeDigits g (m+d))
    (h:¬BadWindow g (m+d) (d-1) (by omega) x):
    Good (g:ℤ) m d (freeDecode g (m+d) x):=by
  intro j hj
  refine ⟨?_,?_⟩
  · intro H
    apply h
    refine ⟨j+1,Finset.mem_range.mpr (by omega),Or.inr ?_⟩
    intro i hi
    have hi':j+1 ≤ i.val  ∧  i.val<j+1+(d-1):=(Finset.mem_filter.mp hi).2
    have HH:=H (i.val-j) (by omega) (by omega)
    rw [show j+(i.val-j)=i.val by omega] at HH
    dsimp [TopDigit]
    omega
  · intro H
    apply h
    refine ⟨j+1,Finset.mem_range.mpr (by omega),Or.inl ?_⟩
    intro i hi
    have hi':j+1 ≤ i.val  ∧  i.val<j+1+(d-1):=(Finset.mem_filter.mp hi).2
    have HH:=H (i.val-j) (by omega) (by omega)
    rw [show j+(i.val-j)=i.val by omega] at HH
    exact HH

theorem good_card_probability (g m d:ℕ) (hg:2 ≤ g) (hm:0<m) (hd:2 ≤ d):
    ((numericP g (m+d)).card:ℚ)*(1-finitePr (BadWindow g (m+d) (d-1) (by omega))) ≤ (goodNumbers g m d).card:=by
  classical
  let U:=FreeDigits g (m+d)
  let E:=BadWindow g (m+d) (d-1) (by omega)
  let A:Finset U:=Finset.univ.filter (fun x=>¬E x)
  let f:U → ℤ:=fun x=>val (g:ℤ) (m+d) (freeDecode g (m+d) x)
  have hf:Function.Injective f:=by
    intro x y he
    have H:=val_inj_pal (g:ℤ) (by omega) (m+d) _ _ (decode_pal g (m+d) hg (by omega) x) (decode_pal g (m+d) hg (by omega) y) he
    apply (freeEquiv g (m+d) hg (by omega)).injective
    exact Subtype.ext H
  have hsub:A.image f⊆goodNumbers g m d:=by
    intro y hy
    obtain ⟨x,hx,rfl⟩:=Finset.mem_image.mp hy
    apply Finset.mem_filter.mpr
    have hp:=decode_pal g (m+d) hg (by omega) x
    refine ⟨(mem_numericP g (m+d) hg (by omega) _).mpr ⟨_,hp,rfl⟩,?_⟩
    exact ⟨_,hp,notbad_good g m d hg hm hd x (Finset.mem_filter.mp hx).2,rfl⟩
  have Hcard:=Finset.card_le_card hsub
  rw [Finset.card_image_of_injective A hf] at Hcard
  have Hbad:Nat.card {x:U // E x}=(Finset.univ.filter E).card:=by
    rw [Nat.card_eq_fintype_card,Fintype.card_subtype]
  have Hpartition:A.card+(Finset.univ.filter E).card=Fintype.card U:=by
    have HD:Disjoint A (Finset.univ.filter E):=Finset.disjoint_left.mpr (fun x hx hy=>(Finset.mem_filter.mp hx).2 (Finset.mem_filter.mp hy).2)
    have HU:A∪Finset.univ.filter E=Finset.univ:=by ext x; simp [A]; exact (Classical.em (E x)).symm
    have H:=Finset.card_union_of_disjoint HD
    rw [HU,Finset.card_univ] at H
    exact H.symm
  have HP:(numericP g (m+d)).card=Fintype.card U:=by
    rw [numericP_card g (m+d) hg (by omega)]
    change _=Fintype.card (Fin (g-1) × (Fin (half (m+d)-1) → Fin g))
    rw [Fintype.card_prod,Fintype.card_fun]
    simp
  have hN:(Fintype.card U:ℚ) ≠ 0:=by
    have x:U:=(⟨0,by omega⟩,fun _=>⟨0,by omega⟩)
    exact_mod_cast (Nat.ne_of_gt (Fintype.card_pos_iff.mpr ⟨x⟩))
  change ((numericP g (m+d)).card:ℚ)*(1-finitePr E) ≤ _
  rw [HP]
  unfold finitePr
  rw [Hbad,mul_sub,mul_one]
  have Hcancel:(Fintype.card U:ℚ)*((Finset.univ.filter E).card/(Fintype.card U:ℚ))=(Finset.univ.filter E).card:=by field_simp
  rw [Hcancel]
  have Hcard':(A.card:ℚ) ≤ (goodNumbers g m d).card:=by exact_mod_cast Hcard
  have Hp':(A.card:ℚ)+(Finset.univ.filter E).card=Fintype.card U:=by exact_mod_cast Hpartition
  linarith

theorem finite_lower_bound (g m d:ℕ) (hg:2 ≤ g) (hm:0<m) (hd:2 ≤ d):
    ((numericPairs g m d).card:ℚ)*
      (1-(2*((m+d:ℕ):ℚ)/(g:ℚ)^(d-2)+2*(d:ℚ)/(g:ℚ)^(d/2-1))) ≤ 
      (((numericPairs g m d).image (fun x=>x.1+x.2)).card:ℚ):=by
  have H:=good_card_probability g m d hg hm hd
  have Hb:=bad_window_bound g (m+d) (d-1) hg (by omega) (by omega) (by omega)
  have Hb':finitePr (BadWindow g (m+d) (d-1) (by omega)) ≤ 
      2*((m+d:ℕ):ℚ)/(g:ℚ)^(d-2)+2*(d:ℚ)/(g:ℚ)^(d/2-1):=by
    simpa only [show d-1-1=d-2 by omega,show d-1+1=d by omega] using Hb
  have HH:=exact_good_lower g m d hg hm hd
  have HH':((goodNumbers g m d).card:ℚ)*(numericP g m).card ≤ 
      (((numericPairs g m d).image (fun x=>x.1+x.2)).card:ℚ):=by exact_mod_cast HH
  have H1:=mul_le_mul_of_nonneg_right H (show (0:ℚ) ≤ (numericP g m).card by positivity)
  have H2:=mul_le_mul_of_nonneg_left (sub_le_sub_left Hb' 1) (show (0:ℚ) ≤ (numericP g (m+d)).card by positivity)
  have H3:=mul_le_mul_of_nonneg_right H2 (show (0:ℚ) ≤ (numericP g m).card by positivity)
  have H4:=H3.trans (H1.trans HH')
  have HC:(numericPairs g m d).card=(numericP g (m+d)).card*(numericP g m).card:=Finset.card_product _ _
  rw [HC]
  push_cast
  calc
    _ = ((numericP g (m+d)).card:ℚ)*(1-(2*((m+d:ℕ):ℚ)/(g:ℚ)^(d-2)+2*(d:ℚ)/(g:ℚ)^(d/2-1)))*(numericP g m).card:=by push_cast; ring
    _  ≤  _:=H4

end
end Palindrome
#print axioms Palindrome.notbad_good
#print axioms Palindrome.good_card_probability
#print axioms Palindrome.finite_lower_bound
