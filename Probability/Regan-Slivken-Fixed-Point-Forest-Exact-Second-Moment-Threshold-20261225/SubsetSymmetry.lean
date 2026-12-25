import Std

namespace FixedPointForest

/-- All index-subsets of size k, represented as sublists. Duplicate values
    retain multiplicity, exactly as distinct coordinate indices should. -/
def subsets : List α → Nat → List (List α)
  | [],0 => [[]]
  | [],_+1 => []
  | _::_,0 => [[]]
  | a::ys,k+1 => subsets ys (k+1) ++ (subsets ys k).map (fun s => a::s)

def binom (n k : Nat) : Nat :=
  match n,k with
  | _,0 => 1
  | 0,_+1 => 0
  | n+1,k+1 => binom n (k+1)+binom n k
termination_by n

theorem subsets_count (xs : List α) (k : Nat) :
    (subsets xs k).length = binom xs.length k := by
  induction xs generalizing k with
  | nil => cases k <;> simp [subsets,binom]
  | cons a ys ih =>
    cases k with
    | zero => simp [subsets,binom]
    | succ k =>
      simp only [subsets,List.length_append,List.length_map,List.length_cons,binom]
      rw [ih,ih]

theorem subset_length (xs : List α) (k : Nat) (s : List α)
    (h : s ∈ subsets xs k) : s.length=k := by
  induction xs generalizing k s with
  | nil =>
    cases k with
    | zero => simp [subsets] at h; simp [h]
    | succ k => simp [subsets] at h
  | cons a ys ih =>
    cases k with
    | zero => simp [subsets] at h; simp [h]
    | succ k =>
      simp only [subsets,List.mem_append,List.mem_map] at h
      rcases h with h | ⟨t,ht,rfl⟩
      · exact ih _ _ h
      · simp [ih _ _ ht]

def sumWeights (xss : List (List Nat)) : Nat := (xss.map List.sum).sum

theorem sum_append_nat (xs ys : List Nat) :
    (xs++ys).sum=xs.sum+ys.sum := by
  induction xs with
  | nil => simp
  | cons a t ih => simp [List.sum_cons,ih,Nat.add_assoc]

theorem sumWeights_append (xss yss : List (List Nat)) :
    sumWeights (xss++yss)=sumWeights xss+sumWeights yss := by
  simp [sumWeights,List.map_append,sum_append_nat]

theorem sumWeights_cons_map (a : Nat) (xss : List (List Nat)) :
    sumWeights (xss.map (fun s => a::s)) = xss.length*a + sumWeights xss := by
  induction xss with
  | nil => simp [sumWeights]
  | cons s t ih =>
    simp only [List.map_cons,sumWeights,List.sum_cons,List.length_cons] at *
    rw [ih,Nat.add_mul]
    simp
    omega

theorem sumWeights_subsets_zero (xs : List Nat) :
    sumWeights (subsets xs 0)=0 := by
  cases xs <;> simp [subsets,sumWeights]

theorem subset_weight_symmetrization (xs : List Nat) (k : Nat) :
    sumWeights (subsets xs (k+1)) =
      binom (xs.length-1) k * xs.sum := by
  induction xs generalizing k with
  | nil => simp [subsets,sumWeights]
  | cons a ys ih =>
    cases ys with
    | nil =>
      cases k with
      | zero => simp [subsets,binom,sumWeights]
      | succ k => simp [subsets,binom,sumWeights]
    | cons b t =>
      cases k with
      | zero =>
        rw [subsets,sumWeights_append,sumWeights_cons_map,subsets_count,ih]
        simp [binom,sumWeights_subsets_zero,List.sum_cons,Nat.add_comm]
      | succ k =>
        rw [subsets,sumWeights_append,sumWeights_cons_map,subsets_count,ih,ih]
        simp only [List.length_cons,Nat.add_sub_cancel, Nat.succ_eq_add_one,
          List.sum_cons]
        have hp : binom (t.length+1) (k+1) = binom t.length (k+1) + binom t.length k := by rw [binom]
        rw [hp]
        simp only [Nat.add_mul,Nat.mul_add]
        omega


/-- Original minimum weight on a nonempty subset. On empty lists the
    convention is zero, never used in a positive-size step. -/
def minWeight : List Nat → Nat
  | [] => 0
  | [a] => a
  | a::b::t => min a (minWeight (b::t))

theorem minWeight_le_member (xs : List Nat) (x : Nat) (h : x∈xs) :
    minWeight xs ≤ x := by
  induction xs with
  | nil => simp at h
  | cons a t ih =>
    cases t with
    | nil =>
      simp at h
      simp [minWeight,h]
    | cons b ys =>
      rcases List.mem_cons.mp h with he | ht
      · subst x
        exact Nat.min_le_left _ _
      · simp only [minWeight]
        exact Nat.le_trans (Nat.min_le_right _ _) (ih ht)

theorem lower_sum (xs : List Nat) (c : Nat)
    (h : ∀ x ∈ xs, c ≤ x) : xs.length*c ≤ xs.sum := by
  induction xs with
  | nil => simp
  | cons a t ih =>
    have ha := h a List.mem_cons_self
    have ht := ih (fun x hx => h x (List.mem_cons_of_mem a hx))
    simp only [List.length_cons,List.sum_cons,Nat.add_mul]
    simp
    omega

theorem full_subset_min_bound (xs : List Nat) :
    xs.length*minWeight xs ≤ xs.sum :=
  lower_sum xs (minWeight xs) (fun x hx => minWeight_le_member xs x hx)

def sumMin (xss : List (List Nat)) : Nat := (xss.map minWeight).sum

theorem sum_min_bound (xss : List (List Nat)) (j : Nat)
    (hj : ∀ s ∈ xss, s.length=j) :
    j * sumMin xss ≤ sumWeights xss := by
  induction xss with
  | nil => simp [sumMin,sumWeights]
  | cons s t ih =>
    have hs := full_subset_min_bound s
    rw [hj s List.mem_cons_self] at hs
    have ht := ih (fun s hs => hj s (List.mem_cons_of_mem _ hs))
    simp only [sumMin,sumWeights,List.map_cons,List.sum_cons,Nat.mul_add] at *
    omega

/-- Exact integer-cleared upper bound underlying the arithmetic-mean
    symmetrization of the p-tuple bump-tree coefficients. -/
theorem original_subset_weight_bound (xs : List Nat) (k : Nat) :
    (k+1) * sumMin (subsets xs (k+1)) ≤
      binom (xs.length-1) k * xs.sum := by
  rw [← subset_weight_symmetrization xs k]
  exact sum_min_bound _ _ (fun s hs => subset_length xs _ s hs)

/-- Subsets of size k+1 containing the distinguished first coordinate,
    represented by indices, have this numerator sum. -/
theorem distinguished_subset_weight (a : Nat) (xs : List Nat) (k : Nat) :
    sumWeights ((subsets xs (k+1)).map (fun s => a::s)) =
      binom xs.length (k+1) * a + binom (xs.length-1) k * xs.sum := by
  rw [sumWeights_cons_map,subsets_count,subset_weight_symmetrization]

/-- The size-one distinguished-coordinate numerator. -/
theorem distinguished_subset_weight_one (a : Nat) (xs : List Nat) :
    sumWeights ((subsets xs 0).map (fun s => a::s))=a := by
  rw [sumWeights_cons_map,subsets_count,sumWeights_subsets_zero]
  cases xs <;> simp [binom]


theorem subset_mem (xs : List α) (k : Nat) (s : List α)
    (hs : s ∈ subsets xs k) (x : α) (hx : x∈s) : x∈xs := by
  induction xs generalizing k s with
  | nil =>
    cases k <;> simp [subsets] at hs
    subst s
    simp at hx
  | cons a t ih =>
    cases k with
    | zero =>
      simp [subsets] at hs
      subst s
      simp at hx
    | succ k =>
      simp only [subsets,List.mem_append,List.mem_map] at hs
      rcases hs with hs | ⟨q,hq,rfl⟩
      · exact List.mem_cons_of_mem a (ih _ _ hs hx)
      · rcases List.mem_cons.mp hx with he | hxt
        · subst x
          exact List.mem_cons_self
        · exact List.mem_cons_of_mem a (ih _ _ hq hxt)

theorem all_ones_sum (xs : List Nat) (h : ∀ x ∈ xs, x=1) :
    xs.sum=xs.length := by
  induction xs with
  | nil => rfl
  | cons a t ih =>
    simp [List.sum_cons,h a List.mem_cons_self,
      ih (fun x hx => h x (List.mem_cons_of_mem a hx)),Nat.add_comm]

theorem all_weights_constant (xss : List (List Nat)) (c : Nat)
    (h : ∀ s ∈ xss, s.sum=c) : sumWeights xss = xss.length*c := by
  induction xss with
  | nil => simp [sumWeights]
  | cons s t ih =>
    have hs := h s List.mem_cons_self
    have ht := ih (fun s hs => h s (List.mem_cons_of_mem _ hs))
    simp only [sumWeights,List.map_cons,List.sum_cons,List.length_cons] at *
    rw [hs,ht,Nat.add_mul]
    simp [Nat.add_comm]

/-- Binomial incidence identity, obtained independently by double counting
    all selected coordinates of all fixed-size subsets of an all-ones list. -/
theorem binom_incidence (n k : Nat) :
    (k+1)*binom (n+1) (k+1) = (n+1)*binom n k := by
  let xs := List.replicate (n+1) 1
  have hlen : xs.length=n+1 := by simp [xs]
  have h1 : ∀ x ∈ xs, x=1 := by
    intro x hx
    simp [xs] at hx
    exact hx
  have hs : xs.sum=n+1 := (all_ones_sum xs h1).trans hlen
  have hsub (s : List Nat) (hm : s∈subsets xs (k+1)) : s.sum=k+1 := by
    rw [all_ones_sum s (fun x hx => h1 x (subset_mem xs _ s hm x hx))]
    exact subset_length xs _ s hm
  have he := all_weights_constant (subsets xs (k+1)) (k+1) hsub
  rw [subset_weight_symmetrization,subsets_count,hlen,hs] at he
  simp only [Nat.add_sub_cancel] at he
  calc
    (k+1)*binom (n+1) (k+1) = binom (n+1) (k+1)*(k+1) := Nat.mul_comm _ _
    _ = binom n k*(n+1) := he.symm
    _ = (n+1)*binom n k := Nat.mul_comm _ _

/-- The manuscript's c_j=binom(p,j)/p identity after clearing denominators. -/
theorem scaled_mean_identity (xs : List Nat) (n k : Nat) (h : xs.length=n+1) :
    (n+1)*sumWeights (subsets xs (k+1)) =
      (k+1)*binom (n+1) (k+1)*xs.sum := by
  rw [subset_weight_symmetrization,h,Nat.add_sub_cancel,←Nat.mul_assoc,←binom_incidence]


/-- Conditional one-coordinate inclusion law for steps of size j=k+2 in
    p=n+2 dimensions, with integers cleared. Numerator N is the sum of
    symmetric numerators of subsets containing the coordinate. Denominator
    is binom(p-1,j-1) times the total coordinate weight. -/
theorem scaled_inclusion_law (a : Nat) (xs : List Nat) (n k : Nat)
    (h : xs.length=n+1) (hk : k≤n) :
    (n+1)*sumWeights ((subsets xs (k+1)).map (fun s => a::s)) =
      binom (n+1) (k+1) *((k+1)*(a+xs.sum)+(n-k)*a) := by
  rw [distinguished_subset_weight,h,Nat.add_sub_cancel]
  rw [Nat.mul_add,←Nat.mul_assoc,←Nat.mul_assoc]
  rw [← binom_incidence n k]
  have hleft : (n+1)*binom (n+1) (k+1)*a =
      binom (n+1) (k+1)*((n+1)*a) := by
    ac_rfl
  have hright : (k+1)*binom (n+1) (k+1)*xs.sum =
      binom (n+1) (k+1)*((k+1)*xs.sum) := by
    ac_rfl
  rw [hleft,hright,←Nat.mul_add]
  congr 1
  have hh : n+1 = (k+1)+(n-k) := by omega
  conv => lhs; rw [hh,Nat.add_mul]
  rw [Nat.mul_add]
  omega


/-- Selected weights and full incremented coordinate state. The first
    branch omits the head; the second includes it and increments it. -/
def transitions : List Nat → Nat → List (List Nat × List Nat)
  | [],0 => [([],[])]
  | [],_+1 => []
  | a::t,0 => [([],a::t)]
  | a::t,k+1 =>
      (transitions t (k+1)).map (fun z => (z.1,a::z.2)) ++
      (transitions t k).map (fun z => (a::z.1,(a+1)::z.2))

theorem projection_transitions (xs : List Nat) (k : Nat) :
    (transitions xs k).map Prod.fst = subsets xs k := by
  induction xs generalizing k with
  | nil => cases k <;> rfl
  | cons a t ih =>
    cases k with
    | zero => rfl
    | succ k =>
      simp only [transitions,subsets,List.map_append,List.map_map,Function.comp_def]
      have h1 := ih (k+1)
      have h2 := congrArg (List.map (fun s => a::s)) (ih k)
      simp only [List.map_map,Function.comp_def] at h2
      rw [←h1,←h2]

theorem transition_invariants (xs : List Nat) (k : Nat) (z : List Nat × List Nat)
    (hz : z ∈ transitions xs k) :
    z.1.length=k ∧ z.2.length=xs.length ∧ z.2.sum=xs.sum+k := by
  induction xs generalizing k z with
  | nil =>
    cases k with
    | zero => simp [transitions] at hz; subst z; simp
    | succ k => simp [transitions] at hz
  | cons a t ih =>
    cases k with
    | zero => simp [transitions] at hz; subst z; simp
    | succ k =>
      simp only [transitions,List.mem_append,List.mem_map] at hz
      rcases hz with ⟨q,hq,rfl⟩ | ⟨q,hq,rfl⟩
      · obtain ⟨h1,h2,h3⟩ := ih _ _ hq
        simp [h1,h2,h3,List.sum_cons,Nat.add_assoc]
      · obtain ⟨h1,h2,h3⟩ := ih _ _ hq
        simp [h1,h2,h3,List.sum_cons,Nat.add_assoc,Nat.add_comm,Nat.add_left_comm]

def wsum (xs : List α) (f : α → Nat) : Nat := (xs.map f).sum

theorem wsum_congr (xs : List α) (f g : α → Nat)
    (h : ∀ x ∈ xs, f x=g x) : wsum xs f=wsum xs g := by
  induction xs with
  | nil => rfl
  | cons a t ih =>
    have hh := ih (fun x hx => h x (List.mem_cons_of_mem a hx))
    simp only [wsum,List.map_cons,List.sum_cons] at *
    rw [h a List.mem_cons_self,hh]

theorem wsum_mono (xs : List α) (f g : α → Nat)
    (h : ∀ x ∈ xs, f x≤g x) : wsum xs f≤wsum xs g := by
  induction xs with
  | nil => simp [wsum]
  | cons a t ih =>
    have hh := ih (fun x hx => h x (List.mem_cons_of_mem a hx))
    have ha := h a List.mem_cons_self
    simp only [wsum,List.map_cons,List.sum_cons] at *
    omega

theorem wsum_mul (xs : List α) (f : α → Nat) (c : Nat) :
    c * wsum xs f = wsum xs (fun x => c*f x) := by
  induction xs with
  | nil => simp [wsum]
  | cons a t ih =>
    simp only [wsum,List.map_cons,List.sum_cons,Nat.mul_add] at *
    rw [ih]

theorem wsum_mul_right (xs : List α) (f : α → Nat) (c : Nat) :
    wsum xs (fun x => f x*c) = wsum xs f*c := by
  rw [Nat.mul_comm,wsum_mul]
  apply wsum_congr
  intro x hx
  exact Nat.mul_comm _ _

theorem scaled_min_weight_bound (xs : List Nat) (k : Nat) :
    xs.length * sumMin (subsets xs (k+1)) ≤
      binom xs.length (k+1)*xs.sum := by
  cases xs with
  | nil => simp [subsets,binom,sumMin]
  | cons a t =>
    have h0 := original_subset_weight_bound (a::t) k
    simp only [List.length_cons,Nat.add_sub_cancel] at h0 ⊢
    have h2 : (k+1)*((t.length+1)*sumMin (subsets (a::t) (k+1))) ≤
      (k+1)*(binom (t.length+1) (k+1)*(a::t).sum) := by
      calc
        _ = (t.length+1)*((k+1)*sumMin (subsets (a::t) (k+1))) := by ac_rfl
        _ ≤ (t.length+1)*(binom t.length k*(a::t).sum) := Nat.mul_le_mul_left _ h0
        _ = ((t.length+1)*binom t.length k)*(a::t).sum := by rw [Nat.mul_assoc]
        _ = ((k+1)*binom (t.length+1) (k+1))*(a::t).sum := by rw [binom_incidence]
        _ = _ := by rw [Nat.mul_assoc]
    exact Nat.le_of_mul_le_mul_left h2 (by omega)


/-- Exact original p-tuple path coefficient W_n, starting at any list of
    current positive coordinate weights (r_i+1). -/
def originalWeight : Nat → List Nat → Nat
  | 0,_ => 1
  | n+1,xs => wsum (List.range xs.length) (fun k =>
      wsum (transitions xs (k+1)) (fun z => minWeight z.1 * originalWeight n z.2))

/-- Scaled symmetric coefficient: p^n times the symmetric W_n(u).
    Multiplying each u*c_j by p gives integral u*binom(p,j). -/
def aggregateWeight (p : Nat) : Nat → Nat → Nat
  | 0,_ => 1
  | n+1,u => wsum (List.range p) (fun k =>
      (binom p (k+1)*u)*aggregateWeight p n (u+k+1))

theorem transition_min_sum (xs : List Nat) (k : Nat) :
    wsum (transitions xs k) (fun z => minWeight z.1)=sumMin (subsets xs k) := by
  unfold wsum sumMin
  rw [←projection_transitions xs k,List.map_map]
  rfl

/-- Original coefficient majorization, kernel-checked over every finite
    p, every step count, and every coordinate state. The symmetric
    coefficient is scaled by p^n, so the inequality is entirely integral. -/
theorem original_path_majorant (n : Nat) (xs : List Nat) :
    xs.length^n * originalWeight n xs ≤ aggregateWeight xs.length n xs.sum := by
  induction n generalizing xs with
  | zero => simp [originalWeight,aggregateWeight]
  | succ n ih =>
    let p := xs.length
    let u := xs.sum
    let G := fun k => wsum (transitions xs (k+1))
      (fun z => minWeight z.1 * originalWeight n z.2)
    have hgroup (k : Nat) :
        p^(n+1)*G k ≤ (binom p (k+1)*u)*aggregateWeight p n (u+k+1) := by
      let M := sumMin (subsets xs (k+1))
      let R := aggregateWeight p n (u+k+1)
      have hmain : p^n * G k ≤ M*R := by
        unfold G
        rw [wsum_mul]
        calc
          _ ≤ wsum (transitions xs (k+1)) (fun z => minWeight z.1 * R) := by
            apply wsum_mono
            intro z hz
            obtain ⟨hl,hp,hu⟩ := transition_invariants xs (k+1) z hz
            have h := ih z.2
            rw [hp,hu] at h
            have h' : p^n * originalWeight n z.2 ≤ R := by
              simpa [p,u,R,Nat.add_assoc] using h
            rw [Nat.mul_left_comm]
            exact Nat.mul_le_mul_left _ h'
          _ = _ := by
            rw [wsum_mul_right,transition_min_sum]
      have hmin : p * M ≤ binom p (k+1)*u := scaled_min_weight_bound xs k
      calc
        p^(n+1)*G k = p*(p^n*G k) := by rw [Nat.pow_succ]; ac_rfl
        _ ≤ p*(M*R) := Nat.mul_le_mul_left _ hmain
        _ = (p*M)*R := by rw [Nat.mul_assoc]
        _ ≤ _ := Nat.mul_le_mul_right _ hmin
    change p^(n+1)*wsum (List.range p) G ≤
      wsum (List.range p) (fun k =>
        (binom p (k+1)*u)*aggregateWeight p n (u+k+1))
    rw [wsum_mul]
    exact wsum_mono _ _ _ (fun k hk => hgroup k)

#print axioms original_path_majorant
#print axioms scaled_min_weight_bound
#print axioms transition_invariants
#print axioms scaled_inclusion_law
#print axioms binom_incidence
#print axioms scaled_mean_identity
#print axioms original_subset_weight_bound
#print axioms distinguished_subset_weight
#print axioms subset_weight_symmetrization
end FixedPointForest
