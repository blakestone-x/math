import PalCumulative
namespace Palindrome
open scoped BigOperators
noncomputable section

def Representable (g:ℕ) (z:ℤ):Prop:=
  ∃ n m:ℕ,0<n  ∧  0<m  ∧  ∃ p q:ℕ → ℤ,Pal (g:ℤ) n p  ∧  Pal (g:ℤ) m q  ∧ 
    z=val (g:ℤ) n p+val (g:ℤ) m q

def Aset (g X:ℕ):Finset ℤ:=by
  classical
  exact (Finset.Icc (1:ℤ) X).filter (Representable g)

def Acount (g X:ℕ):ℕ:=(Aset g X).card

theorem Aset_length_upper (g X:ℕ) (hg:2 ≤ g) (_hX:0<X):
    Aset g X⊆lengthUnion g (Nat.log g X+1):=by
  classical
  intro z hz
  obtain ⟨hI,hR⟩:=Finset.mem_filter.mp hz
  obtain ⟨n,m,hn,hm,p,q,hp,hq,he⟩:=hR
  have Hp:=pal_value_bounds (g:ℤ) (by omega) n hn p hp
  have Hq:=pal_value_bounds (g:ℤ) (by omega) m hm q hq
  have hXp:val (g:ℤ) n p ≤ X:=by
    have H:=Finset.mem_Icc.mp hI
    have Hq0:0 ≤ val (g:ℤ) m q:=le_trans (pow_nonneg (by omega) _) Hq.1
    omega
  have hXq:val (g:ℤ) m q ≤ X:=by
    have H:=Finset.mem_Icc.mp hI
    have Hp0:0 ≤ val (g:ℤ) n p:=le_trans (pow_nonneg (by omega) _) Hp.1
    omega
  have Hn:g^(n-1) ≤ X:=by exact_mod_cast Hp.1.trans hXp
  have Hm:g^(m-1) ≤ X:=by exact_mod_cast Hq.1.trans hXq
  have hn':n-1 ≤ Nat.log g X:=Nat.le_log_of_pow_le (by omega) Hn
  have hm':m-1 ≤ Nat.log g X:=Nat.le_log_of_pow_le (by omega) Hm
  have includeOrdered (n m:ℕ) (hn:0<n) (hm:0<m) (hmn:m ≤ n) (hn':n-1 ≤ Nat.log g X)
      (p q:ℕ → ℤ) (hp:Pal (g:ℤ) n p) (hq:Pal (g:ℤ) m q)
      (he:z=val (g:ℤ) n p+val (g:ℤ) m q):
      z∈lengthUnion g (Nat.log g X+1):=by
    let i:=n-1
    let d:=n-m
    have hi:i+1=n:=by dsimp [i]; omega
    have hd:i+1-d=m:=by dsimp [d,i]; omega
    apply Finset.mem_biUnion.mpr
    refine ⟨i,Finset.mem_range.mpr (by dsimp [i]; omega),?_⟩
    apply Finset.mem_biUnion.mpr
    refine ⟨d,Finset.mem_range.mpr (by dsimp [i,d]; omega),?_⟩
    rw [hd]
    have hnEq:m+d=n:=by dsimp [d]; omega
    apply Finset.mem_image.mpr
    refine ⟨(val (g:ℤ) n p,val (g:ℤ) m q),?_ ,he.symm⟩
    apply Finset.mem_product.mpr
    rw [hnEq]
    exact ⟨(mem_numericP g n hg hn _).mpr ⟨p,hp,rfl⟩,(mem_numericP g m hg hm _).mpr ⟨q,hq,rfl⟩⟩
  by_cases h:m ≤ n
  · exact includeOrdered n m hn hm h hn' p q hp hq he
  · exact includeOrdered m n hm hn (by omega) hm' q p hq hp (by rw [he,add_comm])

theorem fixed_subset_Aset (g X n d:ℕ) (hg:2 ≤ g) (hd:d<n) (hX:2*g^n ≤ X):
    ((numericPairs g (n-d) d).image (fun x=>x.1+x.2))⊆Aset g X:=by
  classical
  intro z hz
  obtain ⟨x,hx,rfl⟩:=Finset.mem_image.mp hz
  obtain ⟨h1,h2⟩:=Finset.mem_product.mp hx
  have hn:0<n:=by omega
  have hm:0<n-d:=by omega
  have he:n-d+d=n:=by omega
  rw [he] at h1
  obtain ⟨p,hp,hep⟩:=(mem_numericP g n hg hn _).mp h1
  obtain ⟨q,hq,heq⟩:=(mem_numericP g (n-d) hg hm _).mp h2
  have Hp:=pal_value_bounds (g:ℤ) (by omega) n hn p hp
  have Hq:=pal_value_bounds (g:ℤ) (by omega) (n-d) hm q hq
  apply Finset.mem_filter.mpr
  refine ⟨Finset.mem_Icc.mpr ⟨?_,?_⟩,?_⟩
  · rw [hep,heq]
    have H1:1 ≤ (g:ℤ)^(n-1):=one_le_pow₀ (by omega)
    have H2:0 ≤ (g:ℤ)^(n-d-1):=pow_nonneg (by omega) _
    omega
  · rw [hep,heq]
    have H3:(g:ℤ)^(n-d) ≤ (g:ℤ)^n:=pow_le_pow_right₀ (by omega) (by omega)
    have HX:2*(g:ℤ)^n ≤ X:=by exact_mod_cast hX
    omega
  · exact ⟨n,n-d,hn,hm,p,q,hp,hq,by rw [hep,heq]⟩

theorem Acount_log_order (g:ℕ) (hg:2 ≤ g):
    ∃ c C:ℝ,0<c  ∧  0<C  ∧  ∃ X0:ℕ,∀ X≥X0,
      c*(X:ℝ)/Real.sqrt (Nat.log g X) ≤ (Acount g X:ℝ)  ∧ 
      (Acount g X:ℝ) ≤ C*(X:ℝ)/Real.sqrt (Nat.log g X):=by
  obtain ⟨c,hc,Hlow⟩:=length_count_lower g hg
  obtain ⟨C,hC,Hup⟩:=cumulative_upper g hg
  refine ⟨c/(g:ℝ)^2,C*g,by positivity,by positivity, g^(g^12+1),?_⟩
  intro X hX
  let D:=Nat.log g X
  have HD:g^12+1 ≤ D:=Nat.le_log_of_pow_le (by omega) hX
  have hD:0<D:=by omega
  have hX0:0<X:=by have H:0<g^(g^12+1):=pow_pos (by omega) _; omega
  have Hg:0<(g:ℝ):=by exact_mod_cast (show 0<g by omega)
  have Hpow:g^D ≤ X:=Nat.pow_log_le_self g (by omega)
  have Hhigh:X<g^(D+1):=Nat.lt_pow_succ_log_self (by omega) X
  have hDs:0<Real.sqrt (D:ℝ):=Real.sqrt_pos.2 (by exact_mod_cast hD)
  constructor
  · let n:=D-1
    have hn:g^12 ≤ n:=by dsimp [n]; omega
    obtain ⟨d,hd,H⟩:=Hlow n hn
    have Hx:2*g^n ≤ X:=by
      have Hn:D=n+1:=by dsimp [n]; omega
      rw [Hn,pow_succ] at Hpow
      exact (by calc
        _  ≤  g*g^n:=Nat.mul_le_mul_right _ hg
        _  ≤  X:=by simpa [mul_comm] using Hpow)
    have Hset:=Finset.card_le_card (fixed_subset_Aset g X n d hg hd Hx)
    have HsetR:(fixedCount g n d:ℝ) ≤ Acount g X:=by exact_mod_cast Hset
    apply le_trans _ (H.trans HsetR)
    have HpowR:(X:ℝ) ≤ (g:ℝ)^(n+2):=by exact_mod_cast (show X ≤ g^(n+2) by simpa [n,show D-1+2=D+1 by omega] using Hhigh.le)
    have hSn:Real.sqrt (n:ℝ) ≤ Real.sqrt (D:ℝ):=Real.sqrt_le_sqrt (by exact_mod_cast (show n ≤ D by omega))
    have hn0:0<n:=by have H:0<g^12:=pow_pos (by omega) _; omega
    have hS:0<Real.sqrt (n:ℝ):=Real.sqrt_pos.2 (by exact_mod_cast hn0)
    calc
      _  ≤  c*((g:ℝ)^(n+2))/(g:ℝ)^2/Real.sqrt (D:ℝ):=by
        rw [div_mul_eq_mul_div]
        exact div_le_div_of_nonneg_right (div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_left HpowR hc.le) (by positivity)) hDs.le
      _ = c*(g:ℝ)^n/Real.sqrt (D:ℝ):=by rw [pow_add]; field_simp
      _  ≤  _:=div_le_div_of_nonneg_left (by positivity) hS hSn
  · have Hset:=Finset.card_le_card (Aset_length_upper g X hg hX0)
    have HsetR:(Acount g X:ℝ) ≤ (lengthUnion g (D+1)).card:=by exact_mod_cast Hset
    apply HsetR.trans
    apply (Hup (D+1) (by omega)).trans
    have HP:(g:ℝ)^(D+1) ≤ (g:ℝ)*X:=by
      rw [pow_succ]
      exact (mul_le_mul_of_nonneg_right (by exact_mod_cast Hpow : (g:ℝ)^D≤X) Hg.le).trans_eq (mul_comm _ _)
    have hSD:Real.sqrt (D:ℝ) ≤ Real.sqrt ((D+1:ℕ):ℝ):=Real.sqrt_le_sqrt (by exact_mod_cast (Nat.le_succ D))
    calc
      _  ≤  C*((g:ℝ)*X)/Real.sqrt ((D+1:ℕ):ℝ):=div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_left HP hC.le) (Real.sqrt_nonneg _)
      _ = (C*g)*X/Real.sqrt ((D+1:ℕ):ℝ):=by ring
      _  ≤  _:=div_le_div_of_nonneg_left (by positivity) hDs hSD

end
end Palindrome
#print axioms Palindrome.Aset_length_upper
#print axioms Palindrome.fixed_subset_Aset
#print axioms Palindrome.Acount_log_order
