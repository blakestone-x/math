import Graph
namespace EvenSwitchGraph

open SwitchingWalk

theorem flipLast_neg (w : Word) : flipLast (negWord w)=negWord (flipLast w) := by
  induction w with
  | nil => rfl
  | cons a w ih =>
    cases w with
    | nil => simp [negWord,flipLast]
    | cons b w =>
      change -a::flipLast (negWord (b::w))= -a::negWord (flipLast (b::w))
      rw [ih]

theorem orbit_nonempty_of_length {r n : ℕ} (hr : 0<r) : orbit n (up r)≠[] := by
  intro h
  have hh := orbit_length_local n (up r)
  rw [h] at hh
  simp [up] at hh
  omega

theorem even_walk_half (m k r n : ℕ) (hk : 0<k) (hm : m=k*k+r) (hr : r≤2*k)
    (hp : 1<period r) :
    EOrbit (k-1+transient r+n+period r/2) (up m)=
      flipLast (EOrbit (k-1+transient r+n) (up m)) := by
  obtain ⟨b,hb⟩ := even_walk_after_entry m k r hk hm hr
  have hh := all_residual_half r hp n
  have hr' : 0<r := by
    by_contra hn
    have hz : r=0 := by omega
    subst r
    norm_num [period] at hp
  have hne := orbit_nonempty_of_length (n:=transient r+n) hr'
  rw [show k-1+transient r+n+period r/2=k-1+(transient r+n+period r/2) by omega,
    show k-1+transient r+n=k-1+(transient r+n) by omega,hb,hb,hh]
  cases b
  · simp only [Bool.false_eq_true,if_false,flipLast_append _ _ hne]
  · simp only [if_true,flipLast_neg,flipLast_append _ _ hne]

def flipOuter {m : ℕ} (x : Fin (m+1) → Bool) : Fin (m+1) → Bool :=
  fun i => if i=Fin.last m then !x i else x i

def swapOuter {m : ℕ} (u : V (m+1)) : V (m+1) :=
  (u.1,if u.1=Fin.last m then !u.2 else u.2)

theorem swapOuter_invol {m : ℕ} (u : V (m+1)) : swapOuter (swapOuter u)=u := by
  rcases u with ⟨i,b⟩
  by_cases h : i=Fin.last m <;> simp [swapOuter,h]

def swapOuterEquiv (m : ℕ) : V (m+1) ≃ V (m+1) where
  toFun := swapOuter
  invFun := swapOuter
  left_inv := swapOuter_invol
  right_inv := swapOuter_invol

theorem word_flipOuter {m : ℕ} (x : Fin (m+1) → Bool) :
    word (flipOuter x)=flipLast (word x) := by
  unfold word
  rw [List.ofFn_succ',List.ofFn_succ']
  have h1 : (fun i : Fin m => sign (flipOuter x i.castSucc))=(fun i => sign (x i.castSucc)) := by
    funext i
    have hne : i.castSucc≠Fin.last m := by intro h; have hh := congrArg Fin.val h; simp at hh; omega
    simp [flipOuter,hne]
  rw [h1]
  have h2 : sign (flipOuter x (Fin.last m))= -sign (x (Fin.last m)) := by
    unfold flipOuter
    rw [if_pos rfl]
    cases x (Fin.last m) <;> decide
  rw [h2]
  have hflip (p : Word) (a : ℤ) : flipLast (p.concat a)=p.concat (-a) := by
    simp only [List.concat_eq_append]
    rw [flipLast_append _ [a] (by simp)]
    rfl
  rw [hflip]

theorem adj_flipOuter {m : ℕ} (x : Fin (m+1) → Bool) (u v : V (m+1)) :
    adj (flipOuter x) u v=adj x (swapOuter u) (swapOuter v) := by
  rcases u with ⟨i,b⟩; rcases v with ⟨j,c⟩
  by_cases hi : i=Fin.last m <;> by_cases hj : j=Fin.last m
  · subst i; subst j
    cases b <;> cases c <;> simp [adj,flipOuter,swapOuter,orig]
  · subst i
    have hlt : j < Fin.last m := lt_of_le_of_ne (Fin.le_last _) hj
    have hne : Fin.last m ≠ j := Ne.symm hj
    have hnlt : ¬ Fin.last m < j := not_lt_of_ge hlt.le
    cases b <;> cases c <;> cases hx : x (Fin.last m) <;> cases hy : x j <;>
      simp [adj,flipOuter,swapOuter,orig,hj,hne,hnlt,hx,hy]
  · subst j
    have hlt : i < Fin.last m := lt_of_le_of_ne (Fin.le_last _) hi
    cases b <;> cases c <;> cases hx : x (Fin.last m) <;> cases hy : x i <;>
      simp [adj,flipOuter,swapOuter,orig,hi,hlt,hx,hy]
  · simp [adj,flipOuter,swapOuter,hi,hj]

theorem graph_half_upper (m k r n : ℕ) (hk : 0<k) (hm : m+1=k*k+r) (hr : r≤2*k)
    (hp : 1<period r) :
    let t := k-1+transient r+n
    ∀ u v, adj (@signOrbit (m+1) (t+period r/2)) u v=
      adj (@signOrbit (m+1) t) (swapOuter u) (swapOuter v) := by
  dsimp
  have hh := even_walk_half (m+1) k r n hk hm hr hp
  rw [← signOrbit_word,← signOrbit_word,← word_flipOuter] at hh
  have he := word_injective hh
  intro u v
  rw [he,adj_flipOuter]

#print axioms flipLast_neg
#print axioms orbit_nonempty_of_length
#print axioms even_walk_half
#print axioms swapOuter_invol
#print axioms word_flipOuter
#print axioms adj_flipOuter
#print axioms graph_half_upper

end EvenSwitchGraph
