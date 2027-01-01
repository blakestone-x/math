import Collision
namespace Palindrome

def Good (g:ℤ) (m d:ℕ) (p:ℕ → ℤ):Prop:=
  ∀ j<m, ¬ (∀ k, 1≤k → k<d → p (j+k)=g-1) ∧
          ¬ (∀ k, 1≤k → k<d → p (j+k)=0)

theorem goodPair_injective (g:ℤ) (hg:2≤g) (m d:ℕ) (hd:2≤d)
    (p p' q q':ℕ → ℤ) (hp:Pal g (m+d) p) (hp':Pal g (m+d) p')
    (hq:Pal g m q) (hq':Pal g m q') (hgood:Good g m d p)
    (he:val g (m+d) p+val g m q=val g (m+d) p'+val g m q'):
    p=p' ∧ q=q':=by
  by_contra H
  push Not at H
  have Hn:p≠p'∨q≠q':=by tauto
  obtain ⟨j,hj,h⟩:=collision_rigidity g hg m d hd p p' q q' hp hp' hq hq' Hn he
  rcases h with h|h
  · exact (hgood j hj).1 (fun k hk hkd=>(h k hk hkd).1)
  · exact (hgood j hj).2 (fun k hk hkd=>(h k hk hkd).1)

end Palindrome
#print axioms Palindrome.goodPair_injective
