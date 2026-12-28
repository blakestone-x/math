import Cycle

/-! Top-K sums under independent thinning, with the probabilities cleared.
    A mark with score x and upper bound r is kept with probability x/r
    and then pays r. A discarded mark is removed from the list. -/
namespace Pixel

def topK (k : Nat) (xs : List Nat) : Nat :=
  match xs, k with
  | [], _ => 0
  | _::_, 0 => 0
  | x::ys, j+1 => max (topK (j+1) ys) (x + topK j ys)

theorem topK_attained (k : Nat) (xs : List Nat) :
    ∃ ys : List Nat, ys.Sublist xs ∧ ys.length ≤ k ∧ ys.sum = topK k xs := by
  induction xs generalizing k with
  | nil => exact ⟨[], .slnil, Nat.zero_le _, rfl⟩
  | cons x xs ih =>
    cases k with
    | zero => exact ⟨[], List.nil_sublist _, Nat.zero_le _, rfl⟩
    | succ k =>
      rw [topK]
      by_cases h : x + topK k xs ≤ topK (k+1) xs
      · obtain ⟨ys,hy,n,e⟩ := ih (k+1)
        exact ⟨ys,.cons x hy,n,e.trans (Nat.max_eq_left h).symm⟩
      · obtain ⟨ys,hy,n,e⟩ := ih k
        refine ⟨x::ys,.cons₂ x hy,Nat.succ_le_succ n,?_⟩
        rw [List.sum_cons,e,Nat.max_eq_right (by omega)]

theorem sublist_le_topK {ys xs : List Nat} (s : ys.Sublist xs)
    {k : Nat} (h : ys.length ≤ k) : ys.sum ≤ topK k xs := by
  induction s generalizing k with
  | slnil => exact Nat.zero_le _
  | cons x _ ih =>
    have e := ih h
    cases k with
    | zero => simp [show _ = [] from List.eq_nil_of_length_eq_zero (Nat.eq_zero_of_le_zero h)]
    | succ k => exact Nat.le_trans e (Nat.le_max_left _ _)
  | cons₂ x _ ih =>
    cases k with
    | zero => simp at h
    | succ k =>
      exact Nat.le_trans (Nat.add_le_add_left (ih (Nat.le_of_succ_le_succ h)) x)
        (Nat.le_max_right _ _)

theorem topK_mono {ys xs : List Nat} (s : ys.Sublist xs)
    {j k : Nat} (h : j ≤ k) : topK j ys ≤ topK k xs := by
  obtain ⟨zs,hz,n,e⟩ := topK_attained j ys
  rw [← e]
  exact sublist_le_topK (hz.trans s) (Nat.le_trans n h)

structure Offer where
  score : Nat
  cap : Nat
  pos : 0 < cap
  bound : score ≤ cap

def weight : List Offer → Nat
  | [] => 1
  | o::os => o.cap * weight os

def thin : List Offer → (List Nat → Nat) → Nat
  | [], f => f []
  | o::os, f =>
    o.score * thin os (fun ys => f (o.cap::ys)) + (o.cap-o.score)*thin os f

theorem weight_pos (os : List Offer) : 0 < weight os := by
  induction os with
  | nil => exact Nat.zero_lt_one
  | cons o _ ih => exact Nat.mul_pos o.pos ih

theorem thin_mono (os : List Offer) {f g : List Nat → Nat}
    (h : ∀ ys, f ys ≤ g ys) : thin os f ≤ thin os g := by
  induction os generalizing f g with
  | nil => exact h []
  | cons o os ih =>
    rw [thin,thin]
    exact Nat.add_le_add (Nat.mul_le_mul_left _ (ih (fun ys => h (o.cap::ys))))
      (Nat.mul_le_mul_left _ (ih h))

theorem thin_add_const (os : List Offer) (a : Nat) (f : List Nat → Nat) :
    thin os (fun ys => a + f ys) = weight os * a + thin os f := by
  induction os generalizing f with
  | nil => simp [thin,weight]
  | cons o os ih =>
    rw [thin,thin,weight,ih,ih,Nat.mul_add,Nat.mul_add]
    have e := congrArg (fun z => z * (weight os * a)) (Nat.sub_add_cancel o.bound)
    dsimp at e
    rw [Nat.add_mul] at e
    rw [Nat.mul_assoc o.cap]
    omega

theorem thin_mass (os : List Offer) : thin os (fun _ => 1) = weight os := by
  induction os with
  | nil => rfl
  | cons o os ih =>
    rw [thin,weight,ih,← Nat.add_mul,Nat.add_comm o.score,Nat.sub_add_cancel o.bound]

/-- Jensen for the finite Bernoulli experiment. The two lower bounds in
    the induction correspond to skipping or taking the original head. -/
theorem thinning_topK (os : List Offer) (k : Nat) :
    weight os * topK k (os.map Offer.score) ≤ thin os (topK k) := by
  induction os generalizing k with
  | nil => simp [weight,thin,topK]
  | cons o os ih =>
    cases k with
    | zero => simp only [List.map_cons,topK,Nat.mul_zero,Nat.zero_le]
    | succ k =>
      let d := o.cap - o.score
      have ed : o.score+d = o.cap := by unfold d; have := o.bound; omega
      have skip : thin os (topK (k+1)) ≤
          thin os (fun ys => topK (k+1) (o.cap::ys)) :=
        thin_mono os (fun _ => Nat.le_max_left _ _)
      have take : weight os * o.cap + thin os (topK k) ≤
          thin os (fun ys => topK (k+1) (o.cap::ys)) := by
        rw [← thin_add_const]
        exact thin_mono os (fun _ => Nat.le_max_right _ _)
      have more : thin os (topK k) ≤ thin os (topK (k+1)) :=
        thin_mono os (fun ys => topK_mono (.refl ys) (Nat.le_succ k))
      rw [List.map_cons,topK,weight,thin]
      by_cases h : o.score + topK k (os.map Offer.score) ≤ topK (k+1) (os.map Offer.score)
      · rw [Nat.max_eq_left h,Nat.mul_assoc]
        apply Nat.le_trans (Nat.mul_le_mul_left _ (ih (k+1)))
        apply Nat.le_trans _ (Nat.add_le_add (Nat.mul_le_mul_left o.score skip)
          (Nat.le_refl _))
        rw [← Nat.add_mul,ed]
        exact Nat.le_refl _
      · rw [Nat.max_eq_right (by omega),Nat.mul_add]
        apply Nat.le_trans _ (Nat.add_le_add (Nat.mul_le_mul_left o.score take)
          (Nat.mul_le_mul_left d more))
        rw [Nat.mul_add o.score, Nat.add_assoc, ← Nat.add_mul o.score d, ed]
        rw [Nat.mul_assoc o.cap, Nat.mul_assoc o.cap]
        have e : o.cap * (weight os * o.score) = o.score * (weight os * o.cap) := by
          simp only [Nat.mul_comm,Nat.mul_left_comm,Nat.mul_assoc]
        rw [e]
        exact Nat.add_le_add (Nat.le_refl _) (Nat.mul_le_mul_left _ (ih k))

theorem thinning_enlarge (os : List Offer) (k : Nat)
    (add : List Nat → List Nat) (h : ∀ ys : List Nat, ys.Sublist (add ys)) :
    weight os * topK k (os.map Offer.score) ≤ thin os (fun ys => topK k (add ys)) :=
  Nat.le_trans (thinning_topK os k) (thin_mono os (fun ys => topK_mono (h ys) (Nat.le_refl _)))

/-- A sharper comparison than a fixed probability cutoff. With E[X]=D,
    Var(X) ≤ D²/K and Y bracketed between A times min(1,X/D) and
    A times max(1,X/D), we obtain |E[Y]-A| ≤ A/(2 sqrt K). -/
theorem schedule_comparison {n : Nat} {K D A : Int} (hk : 0 < K) (hd : 0 < D)
    (x y : Int → Int) (mean : total n x = n*D)
    (variance : K*total n (fun i => (x i-D)*(x i-D)) ≤ n*(D*D))
    (bounds : ∀ i : Int, 0 ≤ i → i < n →
      A*min D (x i) ≤ D*y i ∧ D*y i ≤ A*max D (x i)) :
    K*((2*(total n y - n*A))*(2*(total n y - n*A))) ≤ (n*A)*(n*A) := by
  let u (i : Int) := ((x i-D).natAbs : Int)
  have point (i : Int) (hi : 0 ≤ i) (hn : i < n) :
      (((2*(D*y i) - A*(x i+D)).natAbs : Int)) ≤ A * u i := by
    obtain ⟨lo,up⟩ := bounds i hi hn
    unfold u
    rcases Int.le_total D (x i) with h|h
    · rw [Int.min_eq_left h] at lo
      rw [Int.max_eq_right h] at up
      rw [Int.natAbs_of_nonneg (by omega : 0 ≤ x i-D),Int.mul_sub,Int.mul_add]
      omega
    · rw [Int.min_eq_right h] at lo
      rw [Int.max_eq_left h] at up
      rw [show ((x i-D).natAbs : Int) = D-x i by omega,Int.mul_sub,Int.mul_add]
      omega
  let z := 2*(total n y - n*A)
  let f (i : Int) := 2*(D*y i) - A*(x i+D)
  have t : total n f = D*z := by
    unfold f z
    rw [total_sub,total_mul,total_mul,total_mul,total_add,total_const,mean]
    rw [show (2 : Int) = 1+1 by omega]
    simp only [Int.add_mul,Int.mul_one,Int.one_mul,Int.mul_sub,Int.mul_add,Int.mul_assoc,Int.mul_left_comm,Int.mul_comm]
  have s : ((D*z).natAbs : Int) ≤ A * total n u := by
    have up := total_le (n := n) (f := f) (g := fun i => A*u i)
      (fun i hi hn => by have p := point i hi hn; dsimp only [f]; omega)
    have lo := total_le (n := n) (f := fun i => 0 - f i) (g := fun i => A*u i)
      (fun i hi hn => by have p := point i hi hn; dsimp only [f]; omega)
    rw [total_mul,t] at up
    rw [total_mul,total_sub,total_const,Int.mul_zero,t] at lo
    omega
  have b := Int.mul_self_le_mul_self (by omega) s
  rw [← Int.natCast_mul,Int.natAbs_mul_self] at b
  have c := cauchy n u
  have eq (i : Int) : u i * u i = (x i-D)*(x i-D) := by
    unfold u
    rw [← Int.natCast_mul,Int.natAbs_mul_self]
  simp only [eq] at c
  have v := Int.le_trans (Int.mul_le_mul_of_nonneg_left c (by omega : 0 ≤ K))
    (by rw [Int.mul_left_comm K (n : Int)]
        exact Int.mul_le_mul_of_nonneg_left variance (by omega : 0 ≤ (n : Int)))
  apply Int.le_of_mul_le_mul_left _ (Int.mul_pos hd hd)
  calc
    _ = K*((D*z)*(D*z)) := by
      change D*D*(K*(z*z)) = _
      simp only [Int.mul_assoc,Int.mul_comm,Int.mul_left_comm]
    _ ≤ K*((A*total n u)*(A*total n u)) :=
        Int.mul_le_mul_of_nonneg_left b (by omega)
    _ = A*A*(K*(total n u*total n u)) := by
      simp only [Int.mul_assoc,Int.mul_comm,Int.mul_left_comm]
    _ ≤ A*A*((n : Int)*(n*(D*D))) :=
        Int.mul_le_mul_of_nonneg_left v (square_nonneg A)
    _ = _ := by simp only [Int.mul_assoc,Int.mul_comm,Int.mul_left_comm]

end Pixel
