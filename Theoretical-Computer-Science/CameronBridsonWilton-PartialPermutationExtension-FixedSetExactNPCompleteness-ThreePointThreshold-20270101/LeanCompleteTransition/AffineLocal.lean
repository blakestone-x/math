import Mathlib.GroupTheory.Perm.Sign
import Mathlib.Tactic
set_option linter.unusedSectionVars false
namespace Cameron
open Equiv
variable {A:Type*} [Fintype A] [DecidableEq A]
def choose (g t:Equiv.Perm A) (b:Bool) : Equiv.Perm A := if b then g*t else g
def toggle (t:Equiv.Perm A) (b:Bool) : Equiv.Perm A := if b then t else 1
theorem choose_toggle (g t:Equiv.Perm A) (b:Bool) : choose g t b=g*toggle t b := by cases b <;> simp [choose,toggle]
theorem toggle_xor (t:Equiv.Perm A) (ht:t*t=1) (a b:Bool) :
    toggle t (xor a b)=toggle t a*toggle t b := by cases a <;> cases b <;> simp [toggle,ht]
theorem rebase (g t:Equiv.Perm A) (ht:t*t=1) (a b:Bool) :
    choose g t (xor a b)=choose g t a*toggle t b := by
  rw [choose_toggle,toggle_xor t ht,choose_toggle,mul_assoc]
theorem swap_square (t:Equiv.Perm A) (h:t.IsSwap) : t*t=1 := by
  obtain ⟨x,y,hxy,rfl⟩:=h
  exact Equiv.swap_mul_self x y
theorem swap_ne_one (t:Equiv.Perm A) (h:t.IsSwap) : t≠1 := by
  intro he
  have H:=h.sign_eq
  rw [he,Equiv.Perm.sign_one] at H
  norm_num at H
theorem conj_swap (g t:Equiv.Perm A) (h:t.IsSwap) : (g⁻¹*t*g).IsSwap := by
  obtain ⟨x,y,hxy,rfl⟩:=h
  refine ⟨g⁻¹ x,g⁻¹ y,fun he=>hxy (g⁻¹.injective he),?_⟩
  simpa using (Equiv.swap_apply_apply g⁻¹ x y).symm
theorem odd_triple_impossible (a b c:Equiv.Perm A) (ha:a.IsSwap) (hb:b.IsSwap) (hc:c.IsSwap) :
    a*b*c≠1 := by
  intro h
  have H:=congrArg Equiv.Perm.sign h
  rw [Equiv.Perm.sign_mul,Equiv.Perm.sign_mul,ha.sign_eq,hb.sign_eq,hc.sign_eq,Equiv.Perm.sign_one] at H
  norm_num at H
theorem pair_product_one_iff {a b:Equiv.Perm A} (ha:a*a=1) : a*b=1 ↔ a=b := by
  constructor
  · intro h
    calc
      a=a*1:=by simp
      _=a*(a*b):=by rw [h]
      _=b:=by rw [←mul_assoc,ha,one_mul]
  · rintro rfl
    exact ha
theorem normalized_relation_xor {a b c:Equiv.Perm A} (ha:a.IsSwap) (hb:b.IsSwap) (hc:c.IsSwap)
    (u v w x y z:Bool)
    (h1:toggle a u*toggle b v*toggle c w=1)
    (h2:toggle a x*toggle b y*toggle c z=1) :
    toggle a (xor u x)*toggle b (xor v y)*toggle c (xor w z)=1 := by
  have ha1:=swap_ne_one a ha
  have hb1:=swap_ne_one b hb
  have hc1:=swap_ne_one c hc
  have hodd:=odd_triple_impossible a b c ha hb hc
  have hab:=pair_product_one_iff (swap_square a ha) (b:=b)
  have hac:=pair_product_one_iff (swap_square a ha) (b:=c)
  have hbc:=pair_product_one_iff (swap_square b hb) (b:=c)
  cases u <;> cases v <;> cases w <;> cases x <;> cases y <;> cases z <;>
    simp [toggle,ha1,hb1,hc1,hodd,hab,hac,hbc] at h1 h2 ⊢
  all_goals aesop

theorem toggle_conj (g t:Equiv.Perm A) (b:Bool) :
    toggle (g⁻¹*t*g) b=g⁻¹*toggle t b*g := by cases b <;> simp [toggle]
theorem toggle_square (t:Equiv.Perm A) (ht:t*t=1) (b:Bool) : toggle t b*toggle t b=1 := by
  cases b <;> simp [toggle,ht]
theorem normalized_relation {g h k t u v:Equiv.Perm A} (hg:g*h=k) (hv:v*v=1)
    (a b c:Bool) :
    choose g t a*choose h u b=choose k v c ↔
      toggle (h⁻¹*t*h) a*toggle u b*toggle v c=1 := by
  simp only [choose_toggle,toggle_conj]
  have hh : (h⁻¹*toggle t a*h)*toggle u b*toggle v c =
      k⁻¹*(g*toggle t a*(h*toggle u b))*toggle v c := by rw [←hg]; group
  rw [hh]
  constructor
  · intro he; rw [he,←mul_assoc,inv_mul_cancel,one_mul,toggle_square v hv]
  · intro he
    calc
      g*toggle t a*(h*toggle u b) = k*(k⁻¹*(g*toggle t a*(h*toggle u b))*toggle v c)*toggle v c := by
        calc
          g*toggle t a*(h*toggle u b) = (g*toggle t a*(h*toggle u b))*(toggle v c*toggle v c) := by rw [toggle_square v hv,mul_one]
          _ = _ := by group
      _ = k*toggle v c := by rw [he,mul_one]
theorem local_affine_ternary (g h k t u v:Equiv.Perm A) (ht:t.IsSwap) (hu:u.IsSwap) (hv:v.IsSwap)
    (a b c d e f r s q:Bool)
    (H0:choose g t a*choose h u b=choose k v c)
    (H1:choose g t d*choose h u e=choose k v f)
    (H2:choose g t r*choose h u s=choose k v q) :
    choose g t (xor a (xor d r))*choose h u (xor b (xor e s))=choose k v (xor c (xor f q)) := by
  let g' := choose g t a
  let h' := choose h u b
  let k' := choose k v c
  have he0:g'*h'=k':=H0
  have he1 : choose g' t (xor a d)*choose h' u (xor b e)=choose k' v (xor c f) := by
    simp only [choose_toggle]
    rw [←rebase g t (swap_square t ht),←rebase h u (swap_square u hu),←rebase k v (swap_square v hv)]
    have ha:xor a (xor a d)=d := by cases a <;> cases d <;> decide
    have hb:xor b (xor b e)=e := by cases b <;> cases e <;> decide
    have hc:xor c (xor c f)=f := by cases c <;> cases f <;> decide
    rwa [ha,hb,hc]
  have he2 : choose g' t (xor a r)*choose h' u (xor b s)=choose k' v (xor c q) := by
    simp only [choose_toggle]
    rw [←rebase g t (swap_square t ht),←rebase h u (swap_square u hu),←rebase k v (swap_square v hv)]
    have ha:xor a (xor a r)=r := by cases a <;> cases r <;> decide
    have hb:xor b (xor b s)=s := by cases b <;> cases s <;> decide
    have hc:xor c (xor c q)=q := by cases c <;> cases q <;> decide
    rwa [ha,hb,hc]
  have Hnorm1 := (normalized_relation he0 (swap_square v hv) _ _ _).mp he1
  have Hnorm2 := (normalized_relation he0 (swap_square v hv) _ _ _).mp he2
  have Hnorm := normalized_relation_xor (conj_swap h' t ht) hu hv _ _ _ _ _ _ Hnorm1 Hnorm2
  have Hresult := (normalized_relation he0 (swap_square v hv) _ _ _).mpr Hnorm
  simp only [choose_toggle] at Hresult
  rw [←rebase g t (swap_square t ht),←rebase h u (swap_square u hu),←rebase k v (swap_square v hv)] at Hresult
  have ha:xor a (xor (xor a d) (xor a r))=xor a (xor d r) := by cases a <;> cases d <;> cases r <;> decide
  have hb:xor b (xor (xor b e) (xor b s))=xor b (xor e s) := by cases b <;> cases e <;> cases s <;> decide
  have hc:xor c (xor (xor c f) (xor c q))=xor c (xor f q) := by cases c <;> cases f <;> cases q <;> decide
  rwa [ha,hb,hc] at Hresult
end Cameron

#print axioms Cameron.choose
#print axioms Cameron.toggle
#print axioms Cameron.choose_toggle
#print axioms Cameron.toggle_xor
#print axioms Cameron.rebase
#print axioms Cameron.swap_square
#print axioms Cameron.swap_ne_one
#print axioms Cameron.conj_swap
#print axioms Cameron.odd_triple_impossible
#print axioms Cameron.pair_product_one_iff
#print axioms Cameron.normalized_relation_xor
#print axioms Cameron.toggle_conj
#print axioms Cameron.toggle_square
#print axioms Cameron.normalized_relation
#print axioms Cameron.local_affine_ternary
