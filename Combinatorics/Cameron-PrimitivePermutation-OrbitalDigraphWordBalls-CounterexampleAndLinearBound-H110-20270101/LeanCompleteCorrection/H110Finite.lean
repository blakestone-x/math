import H110Core
namespace CameronH110
open Finset Relation
abbrev V5:=Fin 5
def a5:Equiv.Perm V5 where
  toFun:=![1,2,3,0,4]
  invFun:=![3,0,1,2,4]
  left_inv:=by decide
  right_inv:=by decide
def b5:Equiv.Perm V5:=Equiv.swap 0 4
def S5:Set (Equiv.Perm V5):={a5,b5}
def pairs5:ℕ→Finset (V5×V5)
  | 0=>{(1,3)}
  | l+1=>pairs5 l∪((pairs5 l).image fun p=>(a5 p.1,a5 p.2))∪((pairs5 l).image fun p=>(b5 p.1,b5 p.2))
theorem mem_pairs5 (l:ℕ) (u v:V5): (u,v)∈pairs5 l ↔ Edge S5 1 3 l u v := by
  induction l generalizing u v with
  | zero =>
    constructor
    · intro h
      have he:(u,v)=((1,3):V5×V5):=by simpa [pairs5] using h
      exact ⟨[],by simp [Valid],by simp, (congrArg Prod.fst he).symm,(congrArg Prod.snd he).symm⟩
    · rintro ⟨w,_,hl,hx,hy⟩
      have hw:w=[]:=List.length_eq_zero_iff.mp (by omega)
      subst w
      exact mem_singleton.mpr (Prod.ext hx.symm hy.symm)
  | succ l ih =>
    constructor
    · intro h
      simp only [pairs5,mem_union,mem_image] at h
      rcases h with (h|⟨⟨p,q⟩,hp,hpq⟩)|⟨⟨p,q⟩,hp,hpq⟩
      · exact edge_mono (Nat.le_succ _) ((ih u v).mp h)
      · have H:=edge_image (S:=S5) (g:=a5) (by simp [S5]) ((ih p q).mp hp)
        have e1:=congrArg Prod.fst hpq
        have e2:=congrArg Prod.snd hpq
        change _=u at e1
        change _=v at e2
        rw [←e1,←e2]
        exact H
      · have H:=edge_image (S:=S5) (g:=b5) (by simp [S5]) ((ih p q).mp hp)
        have e1:=congrArg Prod.fst hpq
        have e2:=congrArg Prod.snd hpq
        change _=u at e1
        change _=v at e2
        rw [←e1,←e2]
        exact H
    · rintro ⟨w,hw,hl,hx,hy⟩
      by_cases hle:w.length≤l
      · exact mem_union_left _ (mem_union_left _ ((ih u v).mpr ⟨w,hw,hle,hx,hy⟩))
      · rcases List.eq_nil_or_concat' w with h|⟨t,g,rfl⟩
        · subst w;simp at hle
        · have ht:t.length≤l:=by simp at hl;omega
          have hg:g∈S5:=hw g (by simp)
          have htv:Valid S5 t:=fun k hk=>hw k (by simp [hk])
          have H: (act t (1:V5),act t (3:V5))∈pairs5 l:=
            (ih _ _).mpr ⟨t,htv,ht,rfl,rfl⟩
          rw [act_append] at hx hy
          have hx':g (act t 1)=u:=hx
          have hy':g (act t 3)=v:=hy
          rcases (show g=a5∨g=b5 by simpa [S5] using hg) with rfl|rfl
          · exact mem_union_left _ (mem_union_right _ (mem_image.mpr ⟨_,H,Prod.ext hx' hy'⟩))
          · exact mem_union_right _ (mem_image.mpr ⟨_,H,Prod.ext hx' hy'⟩)
theorem radius4_exact : pairs5 4={(1,3),(2,0),(3,1),(2,4),(0,2),(3,4),(4,2),(0,4),(3,0)} := by decide
def sink5:Set V5:={0,2,4}
theorem sink5_closed (u v:V5) (hu:u∈sink5) (he:Edge S5 1 3 4 u v):v∈sink5 := by
  have H:(u,v)∈pairs5 4:=(mem_pairs5 4 u v).mpr he
  change u=0∨u=2∨u=4 at hu
  change v=0∨v=2∨v=4
  clear he
  revert H hu
  decide +revert
theorem radius4_not_strong : ¬Strong (Edge S5 1 3 4) :=
  sink_not_strong sink5 sink5_closed (u:=0) (v:=1) (by simp [sink5]) (by simp [sink5])
def reachPairs (l:ℕ) (u:V5):ℕ→Finset V5
  | 0=>{u}
  | k+1=>reachPairs l u k∪(univ.filter fun v=> ∃ w∈reachPairs l u k,(w,v)∈pairs5 l)
theorem reachPairs_sound (l:ℕ) (u:V5) (k:ℕ) (v:V5) (h:v∈reachPairs l u k):
    Reach (Edge S5 1 3 l) u v := by
  induction k generalizing v with
  | zero =>
    have he:v=u:=by simpa [reachPairs] using h
    subst v;exact ReflTransGen.refl
  | succ k ih =>
    simp only [reachPairs,mem_union,mem_filter,mem_univ,true_and] at h
    rcases h with h|⟨w,hw,he⟩
    · exact ih _ h
    · exact (ih _ hw).tail ((mem_pairs5 l w v).mp he)
theorem radius5_reach_verified (u v:V5) : v∈reachPairs 5 u 4:=by decide +revert
theorem radius5_strong : Strong (Edge S5 1 3 5) :=
  fun u v=>reachPairs_sound 5 u 4 v (radius5_reach_verified u v)
theorem star_swap5 (i:V5) (hi:i≠4):
    Equiv.swap i 4∈Subgroup.closure S5 := by
  have ha:a5∈Subgroup.closure S5:=Subgroup.subset_closure (by simp [S5])
  have hb:b5∈Subgroup.closure S5:=Subgroup.subset_closure (by simp [S5])
  have H:Equiv.swap i 4=(a5^i.val)*b5*(a5^i.val)⁻¹:=by
    revert hi
    decide +revert
  rw [H]
  exact mul_mem (mul_mem (pow_mem ha _) hb) (inv_mem (pow_mem ha _))
theorem S5_generates : Subgroup.closure S5=⊤ := by
  rw [eq_top_iff,←Equiv.Perm.closure_isSwap,Subgroup.closure_le]
  rintro f ⟨i,j,hij,rfl⟩
  by_cases hi:i=4
  · subst i;rw [Equiv.swap_comm];exact star_swap5 j hij.symm
  · by_cases hj:j=4
    · subst j;exact star_swap5 i hi
    · have H:Equiv.swap i j=Equiv.swap i 4*Equiv.swap j 4*Equiv.swap i 4:=by
        revert hj hi hij
        decide +revert
      rw [H];exact mul_mem (mul_mem (star_swap5 i hi) (star_swap5 j hj)) (star_swap5 i hi)
end CameronH110

#print axioms CameronH110.V5
#print axioms CameronH110.a5
#print axioms CameronH110.b5
#print axioms CameronH110.S5
#print axioms CameronH110.pairs5
#print axioms CameronH110.mem_pairs5
#print axioms CameronH110.radius4_exact
#print axioms CameronH110.sink5
#print axioms CameronH110.sink5_closed
#print axioms CameronH110.radius4_not_strong
#print axioms CameronH110.reachPairs
#print axioms CameronH110.reachPairs_sound
#print axioms CameronH110.radius5_reach_verified
#print axioms CameronH110.radius5_strong
#print axioms CameronH110.star_swap5
#print axioms CameronH110.S5_generates
