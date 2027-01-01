import MultiSwitch
import Good
namespace Palindrome
open scoped BigOperators

theorem own_switch (g:ℤ) (m d j:ℕ) (hw:j+d+2   ≤   m/2):
    reflect (m+d) (shift j (Dcoef g d)) j=1:=by
  rw [reflect,if_pos (by omega)]
  have hz:shift j (Dcoef g d) (m+d-1-j)=0:=by
    by_contra H
    have :=shift_support j (d+2) (Dcoef g d) (fun i h=>Dcoef_zero g d i h) _ H
    omega
  rw [hz,add_zero]
  simp [shift,Dcoef]

theorem pMulti_at (g:ℤ) (m d:ℕ) (J K:Finset ℕ) (p q:ℕ → ℤ)
    (hsub:K⊆J) (hs:∀ j∈J,Successful g m d p q j)
    (hd:∀ j∈J,∀ k∈J,j   ≠   k → j+d+2   ≤   k ∨ k+d+2   ≤   j)
    (j:ℕ) (hj:j∈J):
    pMulti g m d K p j=p j+if j∈K then 1 else 0:=by
  classical
  have hw: j+d+2   ≤   m/2:=(hs j hj).2.1
  have hown:=own_switch g m d j hw
  have hzero (k:ℕ) (hk:k∈K) (hne:k   ≠   j):reflect (m+d) (shift k (Dcoef g d)) j=0:=by
    have H:=reflect_disjoint (m+d) k j (d+2) (Dcoef g d) (fun i h=>Dcoef_zero g d i h)
        (by have :=(hs k (hsub hk)).2.1; omega) (by omega) (hd k (hsub hk) j hj hne) j
    exact H.resolve_right (by rw [hown]; decide)
  unfold pMulti multi
  by_cases h:j∈K
  · rw [Finset.sum_eq_single_of_mem j h (fun k hk hne=>hzero k hk hne),hown,if_pos h]
  · rw [Finset.sum_eq_zero (fun k hk=>hzero k hk (fun hkj=>h (hkj ▸ hk))),if_neg h]

theorem multi_switch_injective (g:ℤ) (m d:ℕ) (J:Finset ℕ) (p q:ℕ → ℤ)
    (hs:∀ j∈J,Successful g m d p q j)
    (hd:∀ j∈J,∀ k∈J,j   ≠   k → j+d+2   ≤   k ∨ k+d+2   ≤   j):
    Set.InjOn (fun K:Finset ℕ=>pMulti g m d K p) {K|K⊆J}:=by
  classical
  intro K hK L hL he
  ext j
  by_cases hj:j∈J
  · have hk:=pMulti_at g m d J K p q hK hs hd j hj
    have hl:=pMulti_at g m d J L p q hL hs hd j hj
    have H:=congrFun he j
    change pMulti g m d K p j=pMulti g m d L p j at H
    rw [hk,hl] at H
    by_cases h1:j∈K <;> by_cases h2:j∈L <;> simp_all
  · exact iff_of_false (fun h=>hj (hK h)) (fun h=>hj (hL h))

theorem val_inj_pal (g:ℤ) (hg:2  ≤  g) (n:ℕ) (p p':ℕ → ℤ)
    (hp:Pal g n p) (hp':Pal g n p') (he:val g n p=val g n p'):p=p':=by
  classical
  by_contra H
  let a:ℕ → ℤ:=fun i=>p' i-p i
  have hn:∃i,a i  ≠  0:=by
    by_contra h
    push Not at h
    apply H
    funext i
    have HH:=h i
    dsimp [a] at HH
    omega
  let j:=Nat.find hn
  have hj:a j  ≠  0:=Nat.find_spec hn
  have hjn:j<n:=by
    by_contra hn'
    exact hj (pal_diff_zero g n p p' hp hp' j (by omega))
  have hz(i:ℕ)(hi:i<j):a i=0:=by
    have H:=Nat.find_min hn hi
    push Not at H
    exact H
  have hv:val g n a=0:=by dsimp [a]; rw [val_sub,he,sub_self]
  have hd:=first_digit_divisible g hg n j a hjn hz hv
  have hbound:=pal_diff_bounds g n p p' hp hp' j
  exact hj (small_divisible g (a j) hg hbound.1 hbound.2 hd)

theorem numeric_switch_count (g:ℤ) (hg:2  ≤  g) (m d:ℕ) (J:Finset ℕ) (p q:ℕ → ℤ)
    (hp:Pal g (m+d) p) (hq:Pal g m q)
    (hs:∀ j∈J,Successful g m d p q j)
    (hd:∀ j∈J,∀ k∈J,j  ≠  k → j+d+2  ≤  k∨k+d+2  ≤  j):
    (J.powerset.image (fun K=>(val g (m+d) (pMulti g m d K p),val g m (qMulti m K q)))).card=2^J.card:=by
  classical
  rw [Finset.card_image_of_injOn,Finset.card_powerset]
  intro K hK L hL he
  have hk:=Finset.mem_powerset.mp hK
  have hl:=Finset.mem_powerset.mp hL
  have pK:Pal g (m+d) (pMulti g m d K p):=
    (multi_switch g m d K p q hp hq (fun j h=>hs j (hk h)) (fun j hj k h' hne=>hd j (hk hj) k (hk h') hne)).1
  have pL:Pal g (m+d) (pMulti g m d L p):=
    (multi_switch g m d L p q hp hq (fun j h=>hs j (hl h)) (fun j hj k h' hne=>hd j (hl hj) k (hl h') hne)).1
  exact multi_switch_injective g m d J p q hs hd hk hl
    (val_inj_pal g hg (m+d) _ _ pK pL (congrArg Prod.fst he))

theorem local_overlap_impossible (g:ℤ) (m d:ℕ) (p q:ℕ → ℤ)
    (j k:ℕ) (hjk:j<k) (hd:k ≤ j+d)
    (hj:Successful g m d p q j) (hk:Successful g m d p q k):False:=by
  have H:=hj.2.2.2.2.1 (k-j) (by omega) (by omega)
  rw [show j+(k-j)=k by omega] at H
  have H':=hk.2.2.1
  omega

theorem numeric_switch_fiber (g:ℤ) (m d:ℕ) (J:Finset ℕ) (p q:ℕ → ℤ)
    (hp:Pal g (m+d) p) (hq:Pal g m q)
    (hs:∀ j∈J,Successful g m d p q j)
    (hd:∀ j∈J,∀ k∈J,j ≠ k → j+d+2 ≤ k∨k+d+2 ≤ j):
    ∀ x∈J.powerset.image (fun K=>(val g (m+d) (pMulti g m d K p),val g m (qMulti m K q))),
      (∃ a b, Pal g (m+d) a ∧ Pal g m b ∧ x=(val g (m+d) a,val g m b)) ∧
      x.1+x.2=val g (m+d) p+val g m q:=by
  intro x hx
  obtain ⟨K,hK,rfl⟩:=Finset.mem_image.mp hx
  have hk:=Finset.mem_powerset.mp hK
  have H:=multi_switch g m d K p q hp hq (fun j h=>hs j (hk h)) (fun j hj k hk' hn=>hd j (hk hj) k (hk hk') hn)
  exact ⟨⟨_,_,H.1,H.2.1,rfl⟩,H.2.2⟩

end Palindrome
#print axioms Palindrome.local_overlap_impossible
#print axioms Palindrome.numeric_switch_fiber
#print axioms Palindrome.own_switch
#print axioms Palindrome.pMulti_at
#print axioms Palindrome.multi_switch_injective
#print axioms Palindrome.val_inj_pal
#print axioms Palindrome.numeric_switch_count
