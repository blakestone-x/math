import Mathlib.Tactic
namespace GeodesicComposition

def T : List ℕ → ℕ
  | [] => 1
  | a::as => 1+a*T as

theorem T_pos (l : List ℕ) : 1≤T l := by cases l <;> simp [T]

def Positive (l : List ℕ) : Prop := ∀ a∈l, 0<a

theorem swap_compare (a b : ℕ) (l : List ℕ) (h : a≤b) :
    T (a::b::l)≤T (b::a::l) := by
  simp only [T]; nlinarith

theorem split_four (l : List ℕ) : T (4::l)<T (2::2::l) := by
  simp only [T]; omega

theorem split_large (a : ℕ) (l : List ℕ) (ha : 5≤a) :
    T (a::l)<T (3::(a-3)::l) := by
  simp only [T]
  have hh : a-3+3=a := by omega
  have hp : 1≤T l := T_pos l
  have h := Nat.mul_le_mul_right (T l) (show a≤3*(a-3) by omega)
  nlinarith

theorem merge_ones (l : List ℕ) : T (1::1::l)≤T (2::l) := by
  simp only [T]; have := T_pos l; omega

theorem merge_threes (l : List ℕ) (h : 3≤T l) :
    T (2::2::2::l)≤T (3::3::l) := by simp only [T]; omega

theorem prefix_monotone (p a b : List ℕ) (h : T a≤T b) :
    T (p++a)≤T (p++b) := by
  induction p with
  | nil => simpa using h
  | cons c p ih => simp only [List.cons_append,T]; exact Nat.add_le_add_left (Nat.mul_le_mul_left c ih) _

/-- Doubled functional plus one for the exact optimal composition.
    The finite base cases include the transition at m=7. -/
def W : ℕ → ℕ
  | 0 => 3
  | 1 => 5
  | 2 => 7
  | 3 => 11
  | 4 => 15
  | 5 => 23
  | 6 => 33
  | 7 => 47
  | n+8 => 3*W (n+5)
termination_by n => n
decreasing_by omega

theorem W_step (m : ℕ) (hm : 5≤m) : W (m+3)=3*W m := by
  obtain ⟨k,rfl⟩ := Nat.exists_eq_add_of_le hm
  have h1 : 5+k+3=k+8 := by omega
  have h2 : 5+k=k+5 := by omega
  rw [h1,h2,W]

theorem W_one (m : ℕ) : W m+2≤W (m+1) := by
  induction m using Nat.strong_induction_on with
  | h m ih =>
    by_cases hm : m<8
    · interval_cases m <;> norm_num [W]
    · have h := ih (m-3) (by omega)
      have h1 : m-3+3=m := by omega
      have h2 : m-3+1+3=m+1 := by omega
      have h3 := W_step (m-3) (by omega)
      have h4 := W_step (m-3+1) (by omega)
      rw [h1] at h3
      rw [h2] at h4
      omega

theorem W_two (m : ℕ) : 2*W m+1≤W (m+2) := by
  induction m using Nat.strong_induction_on with
  | h m ih =>
    by_cases hm : m<8
    · interval_cases m <;> norm_num [W]
    · have h := ih (m-3) (by omega)
      have h1 : m-3+3=m := by omega
      have h2 : m-3+2+3=m+2 := by omega
      have h3 := W_step (m-3) (by omega)
      have h4 := W_step (m-3+2) (by omega)
      rw [h1] at h3
      rw [h2] at h4
      omega

theorem W_three (m : ℕ) : 3*W m≤W (m+3) := by
  by_cases hm : 5≤m
  · rw [W_step m hm]
  · interval_cases m <;> norm_num [W]

theorem prepend_small (a : ℕ) (l : List ℕ) (ha : 0<a) (hb : a≤3)
    (h : 2*T l+1≤W l.sum) : 2*T (a::l)+1≤W (a::l).sum := by
  have hc : (a::l).sum=l.sum+a := by simp [Nat.add_comm]
  rw [hc]
  interval_cases a
  · simp only [T]
    have hh := W_one l.sum
    omega
  · simp only [T]
    have hh := W_two l.sum
    omega
  · simp only [T]
    have hh := W_three l.sum
    omega

theorem arbitrary_composition_bound (l : List ℕ) (hp : Positive l) :
    2*T l+1≤W l.sum := by
  generalize hm : l.sum=m
  induction m using Nat.strong_induction_on generalizing l with
  | h m ih =>
    cases l with
    | nil => simp [T] at hm ⊢
             subst m; norm_num [W]
    | cons a l =>
      have ha : 0<a := hp a (by simp)
      have hl : Positive l := fun b hb => hp b (by simp [hb])
      have hs : a+l.sum=m := by simpa using hm
      by_cases hsmall : a≤3
      · have hh := ih l.sum (by omega) l hl rfl
        rw [← hm]
        exact prepend_small a l ha hsmall hh
      · by_cases hfour : a=4
        · subst a
          have hlt : (2::l).sum<m := by simp; omega
          have hp' : Positive (2::l) := by
            intro b hb
            simp only [List.mem_cons] at hb
            rcases hb with rfl|hb
            · decide
            · exact hl b hb
          have hh := prepend_small 2 (2::l) (by decide) (by decide)
            (ih (2::l).sum hlt (2::l) hp' rfl)
          have hh' : (2::2::l).sum=m := by simp; omega
          rw [hh'] at hh
          have hd := split_four l
          omega
        · have hlarge : 5≤a := by omega
          have hlt : ((a-3)::l).sum<m := by simp; omega
          have hp' : Positive ((a-3)::l) := by
            intro b hb
            simp only [List.mem_cons] at hb
            rcases hb with rfl|hb
            · omega
            · exact hl b hb
          have hh := prepend_small 3 ((a-3)::l) (by decide) (by decide)
            (ih ((a-3)::l).sum hlt ((a-3)::l) hp' rfl)
          have hh' : (3::(a-3)::l).sum=m := by simp; omega
          rw [hh'] at hh
          have hd := split_large a l hlarge
          omega

theorem three_prefix (k : ℕ) (l : List ℕ) :
    2*T (List.replicate k 3++l)+1=3^k*(2*T l+1) := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [List.replicate_succ,List.cons_append,T,pow_succ]
    nlinarith

theorem W_five (k : ℕ) : W (5+3*k)=23*3^k := by
  induction k with
  | zero => norm_num [W]
  | succ k ih =>
    rw [show 5+3*(k+1)=(5+3*k)+3 by omega,W_step _ (by omega),ih,pow_succ]
    ring

theorem W_six (k : ℕ) : W (6+3*k)=33*3^k := by
  induction k with
  | zero => norm_num [W]
  | succ k ih =>
    rw [show 6+3*(k+1)=(6+3*k)+3 by omega,W_step _ (by omega),ih,pow_succ]
    ring

theorem W_seven (k : ℕ) : W (7+3*k)=47*3^k := by
  induction k with
  | zero => norm_num [W]
  | succ k ih =>
    rw [show 7+3*(k+1)=(7+3*k)+3 by omega,W_step _ (by omega),ih,pow_succ]
    ring

theorem optimal_five (k : ℕ) :
    let l := List.replicate k 3++[2,2,1]
    Positive l ∧ l.sum=5+3*k ∧ 2*T l+1=W l.sum := by
  dsimp
  have hsum : (List.replicate k 3++[2,2,1]).sum=5+3*k := by
    simp [List.sum_append,List.sum_replicate]; omega
  refine ⟨?_,hsum,?_⟩
  · intro a ha; simp at ha; omega
  · rw [three_prefix,hsum,W_five]
    norm_num [T]
    ring

theorem optimal_six (k : ℕ) :
    let l := List.replicate (k+1) 3++[2,1]
    Positive l ∧ l.sum=6+3*k ∧ 2*T l+1=W l.sum := by
  dsimp
  have hsum : (List.replicate (k+1) 3++[2,1]).sum=6+3*k := by
    simp [List.sum_append,List.sum_replicate]; omega
  refine ⟨?_,hsum,?_⟩
  · intro a ha; simp at ha; omega
  · rw [three_prefix,hsum,W_six,pow_succ]
    norm_num [T]
    ring

theorem optimal_seven (k : ℕ) :
    let l := List.replicate k 3++[2,2,2,1]
    Positive l ∧ l.sum=7+3*k ∧ 2*T l+1=W l.sum := by
  dsimp
  have hsum : (List.replicate k 3++[2,2,2,1]).sum=7+3*k := by
    simp [List.sum_append,List.sum_replicate]; omega
  refine ⟨?_,hsum,?_⟩
  · intro a ha; simp at ha; omega
  · rw [three_prefix,hsum,W_seven]
    norm_num [T]
    ring

theorem optimum_attained (m : ℕ) (hm : 5≤m) :
    ∃ l : List ℕ, Positive l ∧ l.sum=m ∧ 2*T l+1=W m := by
  let k := (m-5)/3
  have hm' : m=5+3*k ∨ m=6+3*k ∨ m=7+3*k := by dsimp [k]; omega
  rcases hm' with h|h|h
  · refine ⟨List.replicate k 3++[2,2,1],?_⟩
    have hh := optimal_five k
    dsimp at hh
    rw [← h] at hh
    exact ⟨hh.1,hh.2.1,hh.2.2.trans (congrArg W hh.2.1)⟩
  · refine ⟨List.replicate (k+1) 3++[2,1],?_⟩
    have hh := optimal_six k
    dsimp at hh
    rw [← h] at hh
    exact ⟨hh.1,hh.2.1,hh.2.2.trans (congrArg W hh.2.1)⟩
  · refine ⟨List.replicate k 3++[2,2,2,1],?_⟩
    have hh := optimal_seven k
    dsimp at hh
    rw [← h] at hh
    exact ⟨hh.1,hh.2.1,hh.2.2.trans (congrArg W hh.2.1)⟩

theorem optimum (m : ℕ) (hm : 5≤m) :
    ∃ l : List ℕ, Positive l ∧ l.sum=m ∧ ∀ l' : List ℕ, Positive l' → l'.sum=m → T l'≤T l := by
  obtain ⟨l,hp,hs,hW⟩ := optimum_attained m hm
  refine ⟨l,hp,hs,?_⟩
  intro l' hp' hs'
  have hh := arbitrary_composition_bound l' hp'
  rw [hs',← hW] at hh
  omega

theorem W_residue (m : ℕ) (hm : 5≤m) :
    ∃ k, (m=5+3*k ∧ W m=23*3^k) ∨
      (m=6+3*k ∧ W m=33*3^k) ∨ (m=7+3*k ∧ W m=47*3^k) := by
  let k := (m-5)/3
  refine ⟨k,?_⟩
  have hh : m=5+3*k ∨ m=6+3*k ∨ m=7+3*k := by dsimp [k]; omega
  rcases hh with h|h|h
  · left; exact ⟨h,h.symm ▸ W_five k⟩
  · right; left; exact ⟨h,h.symm ▸ W_six k⟩
  · right; right; exact ⟨h,h.symm ▸ W_seven k⟩

/-- Sharp normalized pair envelope written as exact integer powers of 3.
    The exponents use base totals 10,11,12, avoiding real cube roots. -/
def pairW (m : ℕ) : ℕ :=
  if m%3=1 then 529*3^((m-10)/3)
  else if m%3=2 then 759*3^((m-11)/3)
  else 1089*3^((m-12)/3)

theorem pairW_ten (k : ℕ) : pairW (10+3*k)=529*3^k := by
  unfold pairW
  rw [if_pos (by omega),show (10+3*k-10)/3=k by omega]

theorem pairW_eleven (k : ℕ) : pairW (11+3*k)=759*3^k := by
  unfold pairW
  rw [if_neg (by omega),if_pos (by omega),show (11+3*k-11)/3=k by omega]

theorem pairW_twelve (k : ℕ) : pairW (12+3*k)=1089*3^k := by
  unfold pairW
  rw [if_neg (by omega),if_neg (by omega),show (12+3*k-12)/3=k by omega]

theorem pair_envelope (m n : ℕ) (hm : 5≤m) (hn : 5≤n) :
    W m*W n≤pairW (m+n) := by
  obtain ⟨k,hk⟩ := W_residue m hm
  obtain ⟨l,hl⟩ := W_residue n hn
  rcases hk with ⟨h1,h2⟩|⟨h1,h2⟩|⟨h1,h2⟩ <;>
    rcases hl with ⟨h3,h4⟩|⟨h3,h4⟩|⟨h3,h4⟩ <;>
    rw [h2,h4,h1,h3]
  · rw [show 5+3*k+(5+3*l)=10+3*(k+l) by omega,pairW_ten,pow_add]; ring_nf; rfl
  · rw [show 5+3*k+(6+3*l)=11+3*(k+l) by omega,pairW_eleven,pow_add]; ring_nf; rfl
  · rw [show 5+3*k+(7+3*l)=12+3*(k+l) by omega,pairW_twelve,pow_add]
    nlinarith
  · rw [show 6+3*k+(5+3*l)=11+3*(k+l) by omega,pairW_eleven,pow_add]; ring_nf; rfl
  · rw [show 6+3*k+(6+3*l)=12+3*(k+l) by omega,pairW_twelve,pow_add]; ring_nf; rfl
  · rw [show 6+3*k+(7+3*l)=10+3*(k+l+1) by omega,pairW_ten,pow_succ,pow_add]
    nlinarith
  · rw [show 7+3*k+(5+3*l)=12+3*(k+l) by omega,pairW_twelve,pow_add]
    nlinarith
  · rw [show 7+3*k+(6+3*l)=10+3*(k+l+1) by omega,pairW_ten,pow_succ,pow_add]
    nlinarith
  · rw [show 7+3*k+(7+3*l)=11+3*(k+l+1) by omega,pairW_eleven,pow_succ,pow_add]
    nlinarith

theorem pair_sharp_ten (k l : ℕ) :
    W (5+3*k)*W (5+3*l)=pairW ((5+3*k)+(5+3*l)) := by
  rw [W_five,W_five,show 5+3*k+(5+3*l)=10+3*(k+l) by omega,pairW_ten,pow_add]; ring

theorem pair_sharp_eleven (k l : ℕ) :
    W (5+3*k)*W (6+3*l)=pairW ((5+3*k)+(6+3*l)) := by
  rw [W_five,W_six,show 5+3*k+(6+3*l)=11+3*(k+l) by omega,pairW_eleven,pow_add]; ring

theorem pair_sharp_twelve (k l : ℕ) :
    W (6+3*k)*W (6+3*l)=pairW ((6+3*k)+(6+3*l)) := by
  rw [W_six,W_six,show 6+3*k+(6+3*l)=12+3*(k+l) by omega,pairW_twelve,pow_add]; ring

theorem composition_pair_bound (a b : List ℕ) (ha : Positive a) (hb : Positive b)
    (ha' : 5≤a.sum) (hb' : 5≤b.sum) :
    4*T a*T b ≤ pairW (a.sum+b.sum) := by
  have h1 := arbitrary_composition_bound a ha
  have h2 := arbitrary_composition_bound b hb
  have h3 := Nat.mul_le_mul h1 h2
  have h4 := pair_envelope a.sum b.sum ha' hb'
  nlinarith

theorem optimum_attained_all (m : ℕ) :
    ∃ l : List ℕ, Positive l ∧ l.sum=m ∧ 2*T l+1=W m := by
  by_cases hm : 5≤m
  · exact optimum_attained m hm
  · interval_cases m
    · exact ⟨[],by simp [Positive],rfl,by norm_num [T,W]⟩
    · exact ⟨[1],by simp [Positive],rfl,by norm_num [T,W]⟩
    · exact ⟨[2],by simp [Positive],rfl,by norm_num [T,W]⟩
    · exact ⟨[2,1],by simp [Positive],rfl,by norm_num [T,W]⟩
    · exact ⟨[2,2],by simp [Positive],rfl,by norm_num [T,W]⟩

theorem optimum_all (m : ℕ) :
    ∃ l : List ℕ, Positive l ∧ l.sum=m ∧ ∀ l' : List ℕ, Positive l' → l'.sum=m → T l'≤T l := by
  obtain ⟨l,hp,hs,hW⟩ := optimum_attained_all m
  refine ⟨l,hp,hs,?_⟩
  intro l' hp' hs'
  have hh := arbitrary_composition_bound l' hp'
  rw [hs',← hW] at hh
  omega

theorem product_exact_at_optimal (a b : List ℕ) (ha : 2*T a+1=W a.sum)
    (hb : 2*T b+1=W b.sum) :
    4*T a*T b + W a.sum + W b.sum = W a.sum*W b.sum+1 := by
  rw [← ha,← hb]
  ring

theorem braid_cross_bound (a b : List ℕ) (ha : Positive a) (hb : Positive b)
    (ha' : 5≤a.sum) (hb' : 5≤b.sum) :
    4*(9*T a*T b)≤9*pairW (a.sum+b.sum) := by
  have h := Nat.mul_le_mul_left 9 (composition_pair_bound a b ha hb ha' hb')
  nlinarith

#print axioms T_pos
#print axioms swap_compare
#print axioms split_four
#print axioms split_large
#print axioms merge_ones
#print axioms merge_threes
#print axioms prefix_monotone
#print axioms W_step
#print axioms W_one
#print axioms W_two
#print axioms W_three
#print axioms prepend_small
#print axioms arbitrary_composition_bound
#print axioms three_prefix
#print axioms W_five
#print axioms W_six
#print axioms W_seven
#print axioms optimal_five
#print axioms optimal_six
#print axioms optimal_seven
#print axioms optimum_attained
#print axioms optimum
#print axioms W_residue
#print axioms pairW_ten
#print axioms pairW_eleven
#print axioms pairW_twelve
#print axioms pair_envelope
#print axioms pair_sharp_ten
#print axioms pair_sharp_eleven
#print axioms pair_sharp_twelve
#print axioms composition_pair_bound
#print axioms optimum_attained_all
#print axioms optimum_all
#print axioms product_exact_at_optimal
#print axioms braid_cross_bound
end GeodesicComposition
