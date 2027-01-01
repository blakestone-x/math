import PalFree
import PalFiber
namespace Palindrome
open scoped BigOperators
noncomputable section
local instance (g n:ℕ):Fintype (FreeDigits g n):=inferInstanceAs (Fintype (Fin (g-1) × (Fin (half n-1) → Fin g)))

def numericP (g n:ℕ):Finset ℤ:=
  letI : Fintype (FreeDigits g n):=inferInstanceAs (Fintype (Fin (g-1) × (Fin (half n-1) → Fin g)))
  Finset.univ.image (fun x:FreeDigits g n=>val (g:ℤ) n (freeDecode g n x))

theorem mem_numericP (g n:ℕ) (hg:2    ≤    g) (hn:0<n) (x:ℤ):
    x∈numericP g n ↔ ∃ p,Pal (g:ℤ) n p     ∧     x=val (g:ℤ) n p:=by
  classical
  constructor
  · intro H
    obtain ⟨a,_,rfl⟩:=Finset.mem_image.mp H
    exact ⟨freeDecode g n a,decode_pal g n hg hn a,rfl⟩
  · rintro ⟨p,hp,rfl⟩
    apply Finset.mem_image.mpr
    refine ⟨freeEncode g n hg hn ⟨p,hp⟩,Finset.mem_univ _,?_⟩
    rw [decode_encode g n hg hn ⟨p,hp⟩]

def numericPairs (g m d:ℕ):Finset (ℤ×ℤ):=(numericP g (m+d)).product (numericP g m)

theorem actual_fiber_lower (g m d:ℕ) (hg:2    ≤    g) (hm:0<m) (J:Finset ℕ) (p q:ℕ → ℤ)
    (hp:Pal (g:ℤ) (m+d) p) (hq:Pal (g:ℤ) m q)
    (hs:∀ j∈J,Successful (g:ℤ) m d p q j)
    (hd:∀ j∈J,∀ k∈J,j   ≠   k → j+d+2    ≤    k  ∨  k+d+2    ≤    j):
    2^J.card    ≤    repCount (numericPairs g m d) (fun x=>x.1+x.2)
        (val (g:ℤ) (m+d) p+val (g:ℤ) m q):=by
  let A:=J.powerset.image (fun K=>(val (g:ℤ) (m+d) (pMulti (g:ℤ) m d K p),val (g:ℤ) m (qMulti m K q)))
  have hA:A.card=2^J.card:=numeric_switch_count (g:ℤ) (by omega) m d J p q hp hq hs hd
  rw [←hA]
  apply Finset.card_le_card
  intro x hx
  have H:=numeric_switch_fiber (g:ℤ) m d J p q hp hq hs hd x hx
  obtain ⟨⟨a,b,ha,hb,he⟩,hEq⟩:=H
  apply Finset.mem_filter.mpr
  refine ⟨?_,hEq⟩
  rw [he]
  exact Finset.mem_product.mpr ⟨(mem_numericP g (m+d) hg (by omega) _).mpr ⟨a,ha,rfl⟩,
    (mem_numericP g m hg hm _).mpr ⟨b,hb,rfl⟩⟩

theorem numericP_card (g n:ℕ) (hg:2   ≤   g) (hn:0<n):
    (numericP g n).card=(g-1)*g^(half n-1):=by
  unfold numericP
  rw [Finset.card_image_of_injOn,Finset.card_univ]
  · change Fintype.card (Fin (g-1) × (Fin (half n-1) → Fin g))=_
    rw [Fintype.card_prod,Fintype.card_fun]
    simp
  · intro a _ b _ he
    have H:freeDecode g n a=freeDecode g n b:=
      val_inj_pal (g:ℤ) (by omega) n _ _ (decode_pal g n hg hn a) (decode_pal g n hg hn b) he
    apply (freeEquiv g n hg hn).injective
    exact Subtype.ext H

theorem exact_sumset_bound (g m d:ℕ) (hg:2   ≤   g) (hm:0<m)
    (J:(ℤ×ℤ) → Finset ℕ)
    (hJ:∀ x∈numericPairs g m d, ∃ p q,Pal (g:ℤ) (m+d) p    ∧    Pal (g:ℤ) m q    ∧   
      x=(val (g:ℤ) (m+d) p,val (g:ℤ) m q)    ∧   
      (∀ j∈J x,Successful (g:ℤ) m d p q j)    ∧   
      (∀ j∈J x,∀ k∈J x,j  ≠  k → j+d+2   ≤   k ∨ k+d+2   ≤   j)):
    (((numericPairs g m d).image (fun x=>x.1+x.2)).card:ℚ)   ≤   
      ∑x∈numericPairs g m d,((1/2:ℚ)^(J x).card):=by
  apply reciprocal_bound (numericPairs g m d) (fun x=>x.1+x.2) (fun x=>(J x).card)
  intro x hx
  obtain ⟨p,q,hp,hq,hx',hs,hd⟩:=hJ x hx
  simpa only [hx'] using actual_fiber_lower g m d hg hm (J x) p q hp hq hs hd

def goodNumbers (g m d:ℕ):Finset ℤ:=
  letI := Classical.propDecidable
  (numericP g (m+d)).filter (fun x=>∃ p,Pal (g:ℤ) (m+d) p   ∧   Good (g:ℤ) m d p   ∧   x=val (g:ℤ) (m+d) p)

theorem exact_good_lower (g m d:ℕ) (hg:2  ≤  g) (hm:0<m) (hd:2  ≤  d):
    (goodNumbers g m d).card*(numericP g m).card  ≤  
      ((numericPairs g m d).image (fun x=>x.1+x.2)).card:=by
  classical
  let A:=(goodNumbers g m d).product (numericP g m)
  have hA:A⊆numericPairs g m d:=by
    intro x hx
    obtain ⟨h1,h2⟩:=Finset.mem_product.mp hx
    exact Finset.mem_product.mpr ⟨(Finset.mem_filter.mp h1).1,h2⟩
  have HI:Set.InjOn (fun x:ℤ×ℤ=>x.1+x.2) A:=by
    intro x hx y hy he
    obtain ⟨hx1,hx2⟩:=Finset.mem_product.mp hx
    obtain ⟨hy1,hy2⟩:=Finset.mem_product.mp hy
    obtain ⟨p,hp,hgood,hxp⟩:=(Finset.mem_filter.mp hx1).2
    obtain ⟨p',hp',_,hyp⟩:=(Finset.mem_filter.mp hy1).2
    obtain ⟨q,hq,hxq⟩:=(mem_numericP g m hg hm x.2).mp hx2
    obtain ⟨q',hq',hyq⟩:=(mem_numericP g m hg hm y.2).mp hy2
    change x.1+x.2=y.1+y.2 at he
    rw [hxp,hxq,hyp,hyq] at he
    obtain ⟨rfl,rfl⟩:=goodPair_injective (g:ℤ) (by omega) m d hd p p' q q' hp hp' hq hq' hgood he
    exact Prod.ext (hxp.trans hyp.symm) (hxq.trans hyq.symm)
  have HC:((A.image (fun x=>x.1+x.2)).card)=A.card:=Finset.card_image_of_injOn HI
  have HH:((A.image (fun x=>x.1+x.2)).card)  ≤  ((numericPairs g m d).image (fun x=>x.1+x.2)).card:=
    Finset.card_le_card (Finset.image_subset_image hA)
  rw [HC] at HH
  dsimp [A] at HH
  rw [Finset.card_product] at HH
  exact HH

theorem pal_value_bounds (g:ℤ) (hg:2 ≤ g) (n:ℕ) (hn:0<n) (p:ℕ → ℤ) (hp:Pal g n p):
    g^(n-1) ≤ val g n p  ∧  val g n p<g^n:=by
  have hlast:p (n-1)=p 0:=by simpa using hp.2.2.1 0 hn
  have h1:1 ≤ p 0:=by have :=(hp.1 0 hn).1; have :=hp.2.2.2; omega
  have H1:g^(n-1) ≤ p (n-1)*g^(n-1):=by rw [hlast]; simpa only [one_mul] using mul_le_mul_of_nonneg_right h1 (pow_nonneg (by omega) _)
  have H2:p (n-1)*g^(n-1) ≤ val g n p:=by
    apply Finset.single_le_sum (f:=fun i=>p i*g^i)
    · intro i hi
      exact mul_nonneg (hp.1 i (Finset.mem_range.mp hi)).1 (pow_nonneg (by omega) _)
    · exact Finset.mem_range.mpr (by omega)
  have H3:val g n p ≤ g^n-1:=by
    rw [←geom g n]
    apply Finset.sum_le_sum
    intro i hi
    exact mul_le_mul_of_nonneg_right (by have :=(hp.1 i (Finset.mem_range.mp hi)).2; omega) (pow_nonneg (by omega) _)
  exact ⟨H1.trans H2,by omega⟩

end
end Palindrome
#print axioms Palindrome.pal_value_bounds
#print axioms Palindrome.exact_good_lower
#print axioms Palindrome.numericP_card
#print axioms Palindrome.exact_sumset_bound
#print axioms Palindrome.mem_numericP
#print axioms Palindrome.actual_fiber_lower
