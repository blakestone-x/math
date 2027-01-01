import PalBase
namespace Palindrome
open scoped BigOperators

def baseline (g:ℤ) (i:ℕ):ℤ:=if i=0 then 1 else -(g-1)

theorem rev_baseline (g:ℤ) (N:ℕ) (hN:0<N):revVal g N (baseline g)=1:=by
  obtain ⟨k,rfl⟩:=Nat.exists_eq_succ_of_ne_zero (Nat.ne_of_gt hN)
  unfold revVal
  rw [Finset.sum_range_succ']
  have H:∑i∈Finset.range k,baseline g (i+1)*g^(k+1-1-(i+1))=-(g^k-1):=by
    rw [←geom_rev g k,←Finset.sum_neg_distrib]
    apply Finset.sum_congr rfl
    intro i hi
    rw [←neg_mul]
    simp only [baseline,Nat.succ_ne_zero,if_false,Nat.add_sub_cancel]
    congr 2
    omega
  simp only [Nat.succ_eq_add_one] at *
  rw [H]
  simp [baseline]
  

theorem rev_excess (g:ℤ) (hg:2≤g) (N k:ℕ) (u:ℕ → ℤ)
    (hN:0<N) (hk:k<N)
    (hu0:1≤u 0) (hu:∀i<N,-(g-1)≤u i):
    (u k-baseline g k)*g^(N-1-k)≤revVal g N u-1:=by
  have H:revVal g N u-1=∑i∈Finset.range N,(u i-baseline g i)*g^(N-1-i):=by
    rw [←rev_baseline g N hN]
    unfold revVal
    simp [sub_mul,Finset.sum_sub_distrib]
  rw [H]
  apply Finset.single_le_sum (f:=fun i=>(u i-baseline g i)*g^(N-1-i))
  · intro i hi
    have hpos:0≤g^(N-1-i):=pow_nonneg (by omega) _
    apply mul_nonneg _ hpos
    by_cases h:i=0
    · subst i; simp [baseline,hu0]
    · simpa [baseline,h,sub_nonneg] using hu i (Finset.mem_range.mp hi)
  · exact Finset.mem_range.mpr hk

theorem reverse_rigidity (g:ℤ) (hg:2≤g) (M d:ℕ) (_hd:2≤d) (u v:ℕ → ℤ)
    (hu0:1≤u 0) (hu:∀i<M+d,-(g-1)≤u i)
    (hv:∀i<M,-(g-1)≤v i ∧ v i≤g-1)
    (he:revVal g (M+d) u+revVal g M v=0):
    ∀k,1≤k → k<d → u k=-(g-1):=by
  intro k hk hkd
  have hbound:revVal g (M+d) u≤g^M-1:=by
    have HV:=(revVal_bounds g hg M v hv).1
    linarith
  have hkN:k<M+d:=by omega
  by_contra hn
  have H:1≤u k-baseline g k:=by
    have H0:=hu k hkN
    simp [baseline,show k≠0 by omega]
    omega
  have Hp:0≤g^(M+d-1-k):=pow_nonneg (by omega) _
  have HH:=rev_excess g hg (M+d) k u (by omega) hkN hu0 hu
  have H1:g^(M+d-1-k)≤(u k-baseline g k)*g^(M+d-1-k):=by
    simpa only [one_mul] using mul_le_mul_of_nonneg_right H Hp
  have H2:g^M≤g^(M+d-1-k):=pow_le_pow_right₀ (by omega) (by omega)
  linarith

theorem revVal_neg (g:ℤ) (n:ℕ) (a:ℕ → ℤ):
    revVal g n (fun i=> -a i)=-revVal g n a:=by simp [revVal]

theorem pal_diff_bounds (g:ℤ) (n:ℕ) (a b:ℕ → ℤ) (ha:Pal g n a) (hb:Pal g n b) (i:ℕ):
    -(g-1)≤b i-a i ∧ b i-a i≤g-1:=by
  by_cases h:i<n
  · have ha1:=ha.1 i h; have hb1:=hb.1 i h
    omega
  · rw [ha.2.1 i (by omega),hb.2.1 i (by omega)]
    have hg:0<g:=by
      by_cases hn:n=0
      · have :=ha.2.1 0 (by omega)
        exact False.elim (ha.2.2.2 this)
      · exact (ha.1 0 (by omega)).1.trans_lt (ha.1 0 (by omega)).2
    omega

theorem pal_diff_zero (g:ℤ) (n:ℕ) (a b:ℕ → ℤ) (ha:Pal g n a) (hb:Pal g n b) (i:ℕ) (hi : n ≤ i):
    b i-a i=0:=by rw [ha.2.1 i hi,hb.2.1 i hi,sub_self]

theorem pal_diff_reversal (g:ℤ) (n:ℕ) (a b:ℕ → ℤ) (ha:Pal g n a) (hb:Pal g n b):
    val g n (fun i=>b i-a i)=revVal g n (fun i=>b i-a i):=by
  apply val_rev
  intro i hi
  change b (n-1-i)-a (n-1-i)=b i-a i
  rw [ha.2.2.1 i hi,hb.2.2.1 i hi]

theorem common_first_difference (g:ℤ) (hg:2≤g) (n m:ℕ) (hm:m≤n)
    (a b:ℕ → ℤ) (ha:∀i,-(g-1)≤a i ∧ a i≤g-1) (hb:∀i,-(g-1)≤b i ∧ b i≤g-1)
    (ha0:∀ i : ℕ, n ≤ i → a i = 0) (hb0:∀ i : ℕ, m ≤ i → b i = 0) (h:val g n a+val g m b=0)
    (hne:∃i,a i≠0∨b i≠0):
    ∃j,j<m ∧ a j≠0 ∧ b j≠0 ∧ (∀i<j,a i=0 ∧ b i=0):=by
  classical
  let j:=Nat.find hne
  have hj:a j≠0∨b j≠0:=Nat.find_spec hne
  have hjn:j<n:=by
    by_contra hn
    exact hj.elim (fun hh=>hh (ha0 j (by omega))) (fun hh=>hh (hb0 j (by omega)))
  have hz(i:ℕ)(hi:i<j):a i=0 ∧ b i=0:=by
    have H:=Nat.find_min hne hi
    push Not at H
    exact H
  have Hval:val g n (fun i=>a i+b i)=0:=by rw [val_add,val_pad g n m b hm hb0]; exact h
  have Hd:=first_digit_divisible g hg n j (fun i=>a i+b i) hjn (fun i hi=>by change a i+b i=0; rw [(hz i hi).1,(hz i hi).2,add_zero]) Hval
  change g∣a j+b j at Hd
  have haj:a j≠0:=by
    intro he
    rw [he,zero_add] at Hd
    have H:=small_divisible g (b j) hg (hb j).1 (hb j).2 Hd
    exact hj.elim (fun hh=>hh he) (fun hh=>hh H)
  have hbj:b j≠0:=by
    intro he
    rw [he,add_zero] at Hd
    have H:=small_divisible g (a j) hg (ha j).1 (ha j).2 Hd
    exact haj H
  have hjm:j<m:=by by_contra hn; exact hbj (hb0 j (by omega))
  exact ⟨j,hjm,haj,hbj,hz⟩

theorem collision_rigidity (g:ℤ) (hg:2≤g) (m d:ℕ) (hd:2≤d)
    (p p' q q':ℕ → ℤ) (hp:Pal g (m+d) p) (hp':Pal g (m+d) p')
    (hq:Pal g m q) (hq':Pal g m q') (hne:p≠p'∨q≠q')
    (he:val g (m+d) p+val g m q=val g (m+d) p'+val g m q'):
    ∃ j, j<m ∧
      ((∀k,1≤k → k<d → p (j+k)=g-1 ∧ p' (j+k)=0)∨
       (∀k,1≤k → k<d → p (j+k)=0 ∧ p' (j+k)=g-1)):=by
  classical
  let a:ℕ → ℤ:=fun i=>p' i-p i
  let b:ℕ → ℤ:=fun i=>q' i-q i
  have ha(i:ℕ):-(g-1)≤a i ∧ a i≤g-1:=pal_diff_bounds g _ p p' hp hp' i
  have hb(i:ℕ):-(g-1)≤b i ∧ b i≤g-1:=pal_diff_bounds g _ q q' hq hq' i
  have ha0(i:ℕ)(hi : m+d ≤ i):a i=0:=pal_diff_zero g _ p p' hp hp' i hi
  have hb0(i:ℕ)(hi : m ≤ i):b i=0:=pal_diff_zero g _ q q' hq hq' i hi
  have h:val g (m+d) a+val g m b=0:=by
    dsimp [a,b]; rw [val_sub,val_sub]; linarith
  have ha_ne:∃i,a i≠0∨b i≠0:=by
    by_contra hn
    push Not at hn
    have h1:p=p':=funext fun i=>by have H:=(hn i).1; dsimp [a] at H; linarith
    have h2:q=q':=funext fun i=>by have H:=(hn i).2; dsimp [b] at H; linarith
    exact hne.elim (fun H=>H h1) (fun H=>H h2)
  obtain ⟨j,hjm,haj,hbj,hz⟩:=common_first_difference g hg (m+d) m (by omega) a b ha hb ha0 hb0 h ha_ne
  have H:revVal g (m+d) a+revVal g m b=0:=by
    rw [←pal_diff_reversal g _ p p' hp hp',←pal_diff_reversal g _ q q' hq hq']
    exact h
  rw [revVal_strip g (m+d) j a (by omega) (fun i hi=>(hz i hi).1),
    revVal_strip g m j b hjm.le (fun i hi=>(hz i hi).2)] at H
  rw [show m+d-j=(m-j)+d by omega] at H
  refine ⟨j,hjm,?_⟩
  rcases lt_or_gt_of_ne haj with hn|hn
  · right
    have H':revVal g ((m-j)+d) (fun i=> -a (j+i))+revVal g (m-j) (fun i=> -b (j+i))=0:=by rw [revVal_neg,revVal_neg]; linarith
    have HH:=reverse_rigidity g hg (m-j) d hd (fun i=> -a (j+i)) (fun i=> -b (j+i)) (by simpa using show 1≤ -a j by omega)
      (fun i _=>by change -(g-1)≤ -a (j+i); have :=(ha (j+i)).2; omega)
      (fun i _=>by change -(g-1)≤ -b (j+i) ∧ -b (j+i)≤g-1; have :=hb (j+i); omega) H'
    intro k hk hkd
    have Hk:=HH k hk hkd
    have h1:=hp.1 (j+k) (by omega)
    have h2:=hp'.1 (j+k) (by omega)
    dsimp [a] at Hk
    omega
  · left
    have HH:=reverse_rigidity g hg (m-j) d hd (fun i=>a (j+i)) (fun i=>b (j+i))
      (by simpa using show 1≤a j by omega)
      (fun i _=>(ha (j+i)).1) (fun i _=>hb (j+i)) H
    intro k hk hkd
    have Hk:=HH k hk hkd
    have h1:=hp.1 (j+k) (by omega)
    have h2:=hp'.1 (j+k) (by omega)
    dsimp [a] at Hk
    omega

end Palindrome
#print axioms Palindrome.rev_baseline
#print axioms Palindrome.rev_excess
#print axioms Palindrome.reverse_rigidity
#print axioms Palindrome.common_first_difference
#print axioms Palindrome.collision_rigidity
