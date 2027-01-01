import ActualSwitch
namespace Palindrome
open scoped BigOperators

def multi (J:Finset ℕ) (p:ℕ → ℤ) (f:ℕ → ℕ → ℤ) (i:ℕ):ℤ:=p i+∑j∈J,f j i

theorem multi_insert (J:Finset ℕ) (j:ℕ) (hj:j∉J) (p:ℕ → ℤ) (f:ℕ → ℕ → ℤ):
    multi (insert j J) p f=fun i=>multi J p f i+f j i:=by
  funext i
  simp [multi,Finset.sum_insert hj]
  ring

theorem multi_val (g:ℤ) (n:ℕ) (J:Finset ℕ) (p:ℕ → ℤ) (f:ℕ → ℕ → ℤ):
    val g n (multi J p f)=val g n p+∑j∈J,val g n (f j):=by
  induction J using Finset.induction_on with
  | empty=>
    have H:multi ∅ p f=p:=by funext i; simp [multi]
    rw [H]; simp
  | @insert j J hj ih =>
    rw [multi_insert J j hj,val_add,ih,Finset.sum_insert hj]
    ring

theorem multi_legal (g:ℤ) (n:ℕ) (J:Finset ℕ) (p:ℕ → ℤ) (f:ℕ → ℕ → ℤ)
    (hp:Pal g n p)
    (hf:∀ j∈J, Pal g n (fun i=>p i+f j i))
    (hzero:∀ j∈J,f j 0=0)
    (hd:∀ j∈J,∀ k∈J,j ≠ k → ∀ i, f j i=0 ∨ f k i=0):
    Pal g n (multi J p f):=by
  classical
  refine ⟨?_,?_,?_,?_⟩
  · intro i hi
    by_cases H:∃ j∈J,f j i ≠ 0
    · obtain ⟨j,hj,hji⟩:=H
      have hs:∑k∈J,f k i=f j i:=Finset.sum_eq_single_of_mem j hj (fun k hk hkj=>(hd k hk j hj hkj i).resolve_right hji)
      simp only [multi,hs]
      exact (hf j hj).1 i hi
    · push Not at H
      have hs:∑j∈J,f j i=0:=Finset.sum_eq_zero H
      simpa only [multi,hs,add_zero] using hp.1 i hi
  · intro i hi
    have hs:∑j∈J,f j i=0:=Finset.sum_eq_zero (fun j hj=>by have H:=(hf j hj).2.1 i hi; change p i+f j i=0 at H; rw [hp.2.1 i hi,zero_add] at H; exact H)
    simp [multi,hs,hp.2.1 i hi]
  · intro i hi
    change p (n-1-i)+∑j∈J,f j (n-1-i)=p i+∑j∈J,f j i
    rw [hp.2.2.1 i hi]
    congr 1
    apply Finset.sum_congr rfl
    intro j hj
    have H:=(hf j hj).2.2.1 i hi
    change p (n-1-i)+f j (n-1-i)=p i+f j i at H
    rw [hp.2.2.1 i hi] at H
    omega
  · have hs:∑j∈J,f j 0=0:=Finset.sum_eq_zero hzero
    simp [multi,hs,hp.2.2.2]

theorem reflect_support (n j w:ℕ) (a:ℕ → ℤ) (ha:∀ i, w  ≤  i → a i=0)
    (i:ℕ) (hn:reflect n (shift j a) i ≠ 0):
    i<n  ∧  ((j ≤ i  ∧  i<j+w) ∨ (j ≤ n-1-i  ∧  n-1-i<j+w)):=by
  by_cases hi:i<n
  · refine ⟨hi,?_⟩
    have H:shift j a i ≠ 0 ∨ shift j a (n-1-i) ≠ 0:=by
      by_contra H
      push Not at H
      exact hn (by simp [reflect,hi,H.1,H.2])
    exact H.imp (shift_support j w a ha i) (shift_support j w a ha (n-1-i))
  · exact False.elim (hn (by simp [reflect,hi]))

theorem reflect_disjoint (n j k w:ℕ) (a:ℕ → ℤ) (ha:∀ i,w  ≤  i → a i=0)
    (hj:j+w ≤ n/2) (hk:k+w ≤ n/2) (hd:j+w ≤ k ∨ k+w ≤ j):
    ∀ i, reflect n (shift j a) i=0 ∨ reflect n (shift k a) i=0:=by
  intro i
  by_contra H
  push Not at H
  obtain ⟨hi,h1⟩:=reflect_support n j w a ha i H.1
  obtain ⟨_,h2⟩:=reflect_support n k w a ha i H.2
  rcases h1 with h1|h1 <;> rcases h2 with h2|h2 <;> rcases hd with hd|hd <;> omega

def Successful (g:ℤ) (m d:ℕ) (p q:ℕ → ℤ) (j:ℕ):Prop:=
  1 ≤ j  ∧  j+d+2 ≤ m/2  ∧  p j ≤ g-2  ∧  p (j+d+1) ≤ g-2  ∧ 
  (∀ k, 1 ≤ k → k ≤ d → p (j+k)=g-1)  ∧  1 ≤ q j  ∧  1 ≤ q (j+1)

def pMulti (g:ℤ) (m d:ℕ) (J:Finset ℕ) (p:ℕ → ℤ):ℕ → ℤ:=
  multi J p (fun j=>reflect (m+d) (shift j (Dcoef g d)))

def qMulti (m:ℕ) (J:Finset ℕ) (q:ℕ → ℤ):ℕ → ℤ:=
  multi J q (fun j=>reflect m (shift j Ecoef))

theorem multi_switch (g:ℤ) (m d:ℕ) (J:Finset ℕ) (p q:ℕ → ℤ)
    (hp:Pal g (m+d) p) (hq:Pal g m q)
    (hs:∀ j∈J,Successful g m d p q j)
    (hd:∀ j∈J,∀ k∈J,j ≠ k → j+d+2 ≤ k ∨ k+d+2 ≤ j):
    Pal g (m+d) (pMulti g m d J p)  ∧  Pal g m (qMulti m J q)  ∧ 
    val g (m+d) (pMulti g m d J p)+val g m (qMulti m J q)=val g (m+d) p+val g m q:=by
  have H (j:ℕ) (hj:j∈J):=
    reflected_switch g m d j p q hp hq (hs j hj).1 (hs j hj).2.1 (hs j hj).2.2.1
      (hs j hj).2.2.2.1 (hs j hj).2.2.2.2.1 (hs j hj).2.2.2.2.2.1 (hs j hj).2.2.2.2.2.2
  refine ⟨?_,?_,?_⟩
  · apply multi_legal g (m+d) J p _ hp (fun j hj=>(H j hj).1)
    · intro j hj
      by_contra hn
      have HH:=reflect_support (m+d) j (d+2) (Dcoef g d) (fun i h=>Dcoef_zero g d i h) 0 hn
      have hs':=hs j hj
      unfold Successful at hs'
      rcases HH.2 with HH|HH <;> omega
    · intro j hj k hk hne
      apply reflect_disjoint (m+d) j k (d+2) (Dcoef g d) (fun i h=>Dcoef_zero g d i h)
      · have :=(hs j hj).2.1; omega
      · have :=(hs k hk).2.1; omega
      · exact hd j hj k hk hne
  · apply multi_legal g m J q _ hq (fun j hj=>(H j hj).2.1)
    · intro j hj
      by_contra hn
      have HH:=reflect_support m j 2 Ecoef Ecoef_zero 0 hn
      have hs':=hs j hj
      unfold Successful at hs'
      rcases HH.2 with HH|HH <;> omega
    · intro j hj k hk hne
      apply reflect_disjoint m j k 2 Ecoef Ecoef_zero
      · have :=(hs j hj).2.1; omega
      · have :=(hs k hk).2.1; omega
      · have :=hd j hj k hk hne; omega
  · unfold pMulti qMulti
    rw [multi_val,multi_val]
    have hz (j:ℕ) (hj:j∈J):val g (m+d) (reflect (m+d) (shift j (Dcoef g d)))+
        val g m (reflect m (shift j Ecoef))=0:=by
      have HH:=(H j hj).2.2.1
      unfold longSwitch shortSwitch at HH
      rw [val_add,val_add] at HH
      linarith
    have Hs:∑j∈J,(val g (m+d) (reflect (m+d) (shift j (Dcoef g d)))+
        val g m (reflect m (shift j Ecoef)))=0:=Finset.sum_eq_zero hz
    rw [Finset.sum_add_distrib] at Hs
    linarith

end Palindrome
#print axioms Palindrome.multi_insert
#print axioms Palindrome.multi_val
#print axioms Palindrome.multi_legal
#print axioms Palindrome.reflect_support
#print axioms Palindrome.reflect_disjoint
#print axioms Palindrome.multi_switch
