import Mathlib.Tactic
open Finset BigOperators
namespace SuzukiPrefix
variable {F : Type} [Field F] [Fintype F] [DecidableEq F]
variable {k : ℕ}
def evalRow (x c : Fin k → F) : F := ∑ i, x i * c i
def leading (x : Fin k → F) (r : Fin k) : Prop := x r ≠ 0 ∧ ∀ i, i < r → x i = 0
omit [Fintype F] [DecidableEq F] in
theorem eval_update (x c : Fin k → F) (r : Fin k) (t : F) :
    evalRow x (Function.update c r t) = evalRow x c + x r*(t-c r) := by
  classical
  unfold evalRow
  rw [← sum_erase_add _ _ (mem_univ r), ← sum_erase_add _ _ (mem_univ r)]
  rw [Function.update_self]
  have he : ∑ i ∈ univ.erase r, x i * Function.update c r t i =
      ∑ i ∈ univ.erase r, x i * c i := by
    apply sum_congr rfl
    intro i hi
    rw [Function.update_of_ne (mem_erase.mp hi).1]
  rw [he]; ring

omit [Fintype F] [DecidableEq F] in
theorem eval_target (x c : Fin k → F) (r : Fin k) (h : x r ≠ 0) (u : F) :
    evalRow x (Function.update c r ((u-evalRow x c+x r*c r)/x r)) = u := by
  rw [eval_update]
  field_simp
  ring

omit [Fintype F] [DecidableEq F] in
theorem leading_independent (x y : Fin k → F) (r s : Fin k)
    (hx : leading x r) (hy : leading y s) (hrs : r < s)
    (a b : F) (h : ∀ i, a*x i+b*y i=0) : a=0 ∧ b=0 := by
  have hy0 := hy.2 r hrs
  have h1 := h r
  rw [hy0,mul_zero,add_zero] at h1
  have ha : a = 0 := (mul_eq_zero.mp h1).resolve_right hx.1
  have h2 := h s
  rw [ha,zero_mul,zero_add] at h2
  exact ⟨ha,(mul_eq_zero.mp h2).resolve_right hy.1⟩

def pairEval (x y c : Fin k → F) : F×F := (evalRow x c, evalRow y c)
def rest (r s : Fin k) (c : Fin k → F) : {i : Fin k // i ≠ r ∧ i ≠ s} → F := fun i => c i
def restore (r s : Fin k) (d : {i : Fin k // i ≠ r ∧ i ≠ s} → F) : Fin k → F :=
 fun i => if h : i ≠ r ∧ i ≠ s then d ⟨i,h⟩ else 0
def solvePair (x y : Fin k → F) (r s : Fin k) (u v : F) (c : Fin k → F) : Fin k → F :=
 let c1 := Function.update c s ((v-evalRow y c+y s*c s)/y s)
 Function.update c1 r ((u-evalRow x c1+x r*c1 r)/x r)
omit [Fintype F] [DecidableEq F] in
theorem solvePair_eval (x y : Fin k → F) (r s : Fin k)
    (hx : leading x r) (hy : leading y s) (hrs : r < s)
    (u v : F) (c : Fin k → F) :
    pairEval x y (solvePair x y r s u v c) = (u,v) := by
  let c1 := Function.update c s ((v-evalRow y c+y s*c s)/y s)
  have hv : evalRow y c1 = v := eval_target y c s hy.1 v
  have hy0 : y r = 0 := hy.2 r hrs
  apply Prod.ext
  · exact eval_target x c1 r hx.1 u
  · change evalRow y (Function.update c1 r ((u-evalRow x c1+x r*c1 r)/x r)) = v
    rw [eval_update,hy0,zero_mul,add_zero,hv]
omit [Fintype F] [DecidableEq F] in
theorem solvePair_rest (x y : Fin k → F) (r s : Fin k) (u v : F)
    (c : Fin k → F) :
    rest r s (solvePair x y r s u v c) = rest r s c := by
  funext i
  simp [rest,solvePair,Function.update_of_ne i.2.1,Function.update_of_ne i.2.2]

omit [Fintype F] [DecidableEq F] in
theorem pair_rest_unique (x y : Fin k → F) (r s : Fin k)
    (hx : leading x r) (hy : leading y s) (hrs : r < s)
    (c d : Fin k → F)
    (hp : pairEval x y c = pairEval x y d)
    (hr : rest r s c = rest r s d) : c=d := by
  classical
  have hn : r ≠ s := ne_of_lt hrs
  have hre : ∀ i, i ≠ r → i ≠ s → c i = d i := by
    intro i h1 h2
    exact congrFun hr ⟨i,h1,h2⟩
  have hy0 := hy.2 r hrs
  have hyEq : evalRow y c = evalRow y d := congrArg Prod.snd hp
  have hxEq : evalRow x c = evalRow x d := congrArg Prod.fst hp
  have hsplit (z : Fin k → F) : ∑ i, z i = (∑ i ∈ (univ.erase r).erase s, z i) + z s + z r := by
    rw [sum_erase_add _ _ (by simp [hn.symm]),sum_erase_add _ _ (mem_univ r)]
  have hsame (z : Fin k → F) :
      (∑ i ∈ (univ.erase r).erase s, z i*c i) =
      ∑ i ∈ (univ.erase r).erase s, z i*d i := by
    apply sum_congr rfl
    intro i hi
    rw [hre i (mem_erase.mp (mem_erase.mp hi).2).1 (mem_erase.mp hi).1]
  unfold evalRow at hyEq hxEq
  rw [hsplit (fun i => y i*c i),hsplit (fun i => y i*d i),hsame y,hy0] at hyEq
  have hsEq : c s = d s := by
    have hmul : y s * (c s-d s) = 0 := by linear_combination hyEq
    exact sub_eq_zero.mp ((mul_eq_zero.mp hmul).resolve_left hy.1)
  rw [hsplit (fun i => x i*c i),hsplit (fun i => x i*d i),hsame x,hsEq] at hxEq
  have hrEq : c r = d r := by
    have hmul : x r * (c r-d r) = 0 := by linear_combination hxEq
    exact sub_eq_zero.mp ((mul_eq_zero.mp hmul).resolve_left hx.1)
  funext i
  by_cases h1 : i=r
  · simpa [h1] using hrEq
  · by_cases h2 : i=s
    · simpa [h2] using hsEq
    · exact hre i h1 h2

def pairRestEquiv (x y : Fin k → F) (r s : Fin k)
    (hx : leading x r) (hy : leading y s) (hrs : r < s) :
    (Fin k → F) ≃ ((F×F) × ({i : Fin k // i ≠ r ∧ i ≠ s} → F)) where
  toFun c := (pairEval x y c,rest r s c)
  invFun p := solvePair x y r s p.1.1 p.1.2 (restore r s p.2)
  left_inv c := by
    apply pair_rest_unique x y r s hx hy hrs
    · exact solvePair_eval x y r s hx hy hrs _ _ _
    · rw [solvePair_rest]
      funext i
      simp [rest,restore,i.2]
  right_inv p := by
    apply Prod.ext
    · exact solvePair_eval x y r s hx hy hrs _ _ _
    · change rest r s (solvePair x y r s p.1.1 p.1.2 (restore r s p.2)) = p.2
      rw [solvePair_rest]
      funext i
      simp [rest,restore,i.2]

omit [Fintype F] [DecidableEq F] in
def pairFiberEquiv (x y : Fin k → F) (r s : Fin k)
    (hx : leading x r) (hy : leading y s) (hrs : r < s)
    (u v : F) :
    {c : Fin k → F // pairEval x y c = (u,v)} ≃ ({i : Fin k // i ≠ r ∧ i ≠ s} → F) where
  toFun c := rest r s c.1
  invFun d := ⟨solvePair x y r s u v (restore r s d),solvePair_eval x y r s hx hy hrs u v _⟩
  left_inv c := by
    apply Subtype.ext
    apply pair_rest_unique x y r s hx hy hrs
    · exact (solvePair_eval x y r s hx hy hrs u v _).trans c.2.symm
    · rw [solvePair_rest]
      funext i
      simp [rest,restore,i.2]
  right_inv d := by
    change rest r s (solvePair x y r s u v (restore r s d)) = d
    rw [solvePair_rest]
    funext i
    simp [rest,restore,i.2]
theorem rest_card (r s : Fin k) (hne : r ≠ s) :
    Fintype.card {i : Fin k // i ≠ r ∧ i ≠ s} = k-2 := by
  classical
  rw [Fintype.card_subtype]
  have he : (univ.filter fun i : Fin k => i ≠ r ∧ i ≠ s) = ({r,s} : Finset (Fin k))ᶜ := by
    ext i
    simp
  rw [he,card_compl,card_pair hne,Fintype.card_fin]
theorem pair_fiber_card (x y : Fin k → F) (r s : Fin k)
    (hx : leading x r) (hy : leading y s) (hrs : r < s)
    (u v : F) :
    (univ.filter fun c => pairEval x y c = (u,v)).card = Fintype.card F ^ (k-2) := by
  classical
  rw [← Fintype.card_subtype]
  rw [Fintype.card_congr (pairFiberEquiv x y r s hx hy hrs u v),Fintype.card_fun,rest_card r s (ne_of_lt hrs)]

omit [Fintype F] [DecidableEq F] in
def oneFiberEquiv (x : Fin k → F) (r : Fin k) (hx : x r ≠ 0) (u : F) :
    {c : Fin k → F // evalRow x c = u} ≃ ({i : Fin k // i ≠ r} → F) where
  toFun c i := c.1 i
  invFun d := by
    let c : Fin k → F := fun i => if h : i ≠ r then d ⟨i,h⟩ else 0
    exact ⟨Function.update c r ((u-evalRow x c+x r*c r)/x r),eval_target x c r hx u⟩
  left_inv c := by
    apply Subtype.ext
    let d : Fin k → F := fun i => if h : i ≠ r then c.1 i else 0
    change Function.update d r ((u-evalRow x d+x r*d r)/x r) = c.1
    have hd : d = Function.update c.1 r 0 := by
      funext i
      by_cases hi : i=r
      · subst i; simp [d]
      · simp [d,hi]
    rw [hd,eval_update,c.2]
    simp only [Function.update_self]
    have hEq : (u-(u+x r*(0-c.1 r))+x r*0)/x r = c.1 r := by field_simp; ring
    rw [hEq]
    funext i
    by_cases hi : i=r
    · subst i; simp
    · simp [Function.update_of_ne hi]
  right_inv d := by
    funext i
    simp [i.2]
theorem one_fiber_card (x : Fin k → F) (r : Fin k) (hx : x r ≠ 0) (u : F) :
    (univ.filter fun c => evalRow x c = u).card = Fintype.card F ^ (k-1) := by
  classical
  rw [← Fintype.card_subtype,Fintype.card_congr (oneFiberEquiv x r hx u),Fintype.card_fun,Fintype.card_subtype]
  have he : (univ.filter fun i : Fin k => i ≠ r) = ({r} : Finset (Fin k))ᶜ := by ext i; simp
  rw [he,card_compl,card_singleton,Fintype.card_fin]

section SecondMoment
variable {Q : Type} [Fintype Q] [DecidableEq Q]
omit [DecidableEq Q] in
theorem tuple_prod_sum (w : Q → ℝ) (d : ℕ) :
    (∑ r : Fin d → Q, ∏ j : Fin d, w (r j)) = (∑ a : Q, w a)^d := by
  induction d with
  | zero => simp
  | succ d ih =>
      have he : (∑ r : Fin (d+1) → Q, ∏ j, w (r j)) =
          ∑ z : Q × (Fin d → Q), ∏ j, w (Fin.cons (α := fun _ : Fin (d+1) => Q) z.1 z.2 j) := by
        apply Fintype.sum_equiv (Fin.consEquiv (fun _ : Fin (d+1) => Q)).symm
        intro r
        have h := (Fin.consEquiv (fun _ : Fin (d+1) => Q)).apply_symm_apply r
        exact congrArg (fun v : Fin (d+1) → Q => ∏ j, w (v j)) h.symm
      rw [he,Fintype.sum_prod_type]
      simp only [Fin.prod_univ_succ,Fin.cons_zero,Fin.cons_succ,← mul_sum,ih]
      rw [← sum_mul,pow_succ,mul_comm]

def weight (B : ℝ) (a b : Q) : ℝ := if a=b then B else 1
theorem weight_row (B : ℝ) (a : Q) :
    ∑ b : Q, weight B a b = (Fintype.card Q : ℝ)-1+B := by
  classical
  unfold weight
  rw [← sum_erase_add _ _ (mem_univ a)]
  have he : ∑ b ∈ univ.erase a, (if a=b then B else 1) = ((univ.erase a : Finset Q).card : ℝ) := by
    rw [card_eq_sum_ones]
    push_cast
    apply sum_congr rfl
    intro b hb
    rw [if_neg (mem_erase.mp hb).1.symm]
  rw [he,if_pos rfl,card_erase_of_mem (mem_univ a),card_univ,Nat.cast_sub]
  · norm_num
  · exact Fintype.card_pos_iff.mpr ⟨a⟩
theorem pair_weight (B : ℝ) :
    (∑ z : Q×Q, weight B z.1 z.2) =
      (Fintype.card Q : ℝ)*((Fintype.card Q : ℝ)-1+B) := by
  rw [Fintype.sum_prod_type]
  simp only [weight_row,sum_const,nsmul_eq_mul,card_univ]
theorem pair_tuple_weight (B : ℝ) (d : ℕ) :
    (∑ r : (Fin d → Q) × (Fin d → Q), ∏ j, weight B (r.1 j) (r.2 j)) =
      ((Fintype.card Q : ℝ)*((Fintype.card Q : ℝ)-1+B))^d := by
  let e : ((Fin d → Q) × (Fin d → Q)) ≃ (Fin d → Q×Q) :=
    ⟨fun r j => (r.1 j,r.2 j),fun p => (fun j => (p j).1,fun j => (p j).2),
      by intro r; cases r; rfl,by intro p; funext j; exact Prod.eta _⟩
  have he : (∑ r : (Fin d → Q) × (Fin d → Q), ∏ j, weight B (r.1 j) (r.2 j)) =
      ∑ p : Fin d → Q×Q, ∏ j, weight B (p j).1 (p j).2 := by
    apply Fintype.sum_equiv e
    intro r; rfl
  rw [he,tuple_prod_sum (fun z : Q×Q => weight B z.1 z.2),pair_weight]

theorem normalized_second_moment_factor [Nonempty Q] (B : ℝ) (d : ℕ) :
    (∑ r : (Fin d → Q) × (Fin d → Q), ∏ j, weight B (r.1 j) (r.2 j)) /
      ((Fintype.card Q : ℝ)^(2*d)) = (1+(B-1)/(Fintype.card Q : ℝ))^d := by
  have hq : (Fintype.card Q : ℝ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  rw [pair_tuple_weight,pow_mul,← div_pow]
  congr 1
  field_simp
  ring
end SecondMoment

section Rank
variable {V : Type} [AddCommGroup V] [Module F V] [FiniteDimensional F V]
omit [Fintype F] [DecidableEq F] in
theorem quotient_growth_bound (U S0 S Sj : Submodule F V) (n D : ℕ)
    (h0 : S0 ≤ S) (hintersection : U ⊓ S0 ≤ Sj)
    (hj : Module.finrank F Sj ≤ n)
    (hgrowth : Module.finrank F S ≤ Module.finrank F S0 + D) :
    Module.finrank F (U ⊓ S : Submodule F V) ≤ n + D := by
  have he : (U ⊓ S) ⊓ S0 = U ⊓ S0 := by
    rw [inf_assoc,inf_eq_right.mpr h0]
  have hs : (U ⊓ S) ⊔ S0 ≤ S := sup_le inf_le_right h0
  have hdim := Submodule.finrank_sup_add_finrank_inf_eq (U ⊓ S) S0
  rw [he] at hdim
  have hi := (Submodule.finrank_mono hintersection).trans hj
  have hsup := Submodule.finrank_mono hs
  omega

variable [Fintype V] [DecidableEq V]
noncomputable def affineSlice (U S : Submodule F V) (z : V) : Finset V := by
  classical
  exact univ.filter fun x : V => x-z ∈ U ∧ x ∈ S
omit [DecidableEq F] [FiniteDimensional F V] [DecidableEq V] in
theorem affine_intersection_count (U S : Submodule F V) (z : V) :
    (affineSlice U S z).card ≤
      Fintype.card F ^ Module.finrank F (U ⊓ S : Submodule F V) := by
  classical
  let A := affineSlice U S z
  change A.card ≤ _
  by_cases hem : A.Nonempty
  · obtain ⟨x0,hx0⟩ := hem
    have hx0' : x0-z ∈ U ∧ x0 ∈ S := by simpa [A,affineSlice] using hx0
    let f : A → (U ⊓ S : Submodule F V) := fun x =>
      ⟨x.1-x0, by
        have hx : x.1-z ∈ U ∧ x.1 ∈ S := by
          have hh : x.1 ∈ affineSlice U S z := x.2
          unfold affineSlice at hh
          exact (mem_filter.mp hh).2
        constructor
        · have hh := U.sub_mem hx.1 hx0'.1
          convert hh using 1
          abel
        · exact S.sub_mem hx.2 hx0'.2⟩
    have hf : Function.Injective f := by
      intro x y h
      apply Subtype.ext
      have hh : x.1-x0 = y.1-x0 := congrArg Subtype.val h
      have hh' := congrArg (fun a : V => a+x0) hh
      simpa using hh'
    have hc := Fintype.card_le_of_injective f hf
    rw [Fintype.card_coe,Module.card_eq_pow_finrank (K := F) (V := ↥(U ⊓ S))] at hc
    exact hc
  · rw [Finset.not_nonempty_iff_eq_empty.mp hem,card_empty]
    exact Nat.zero_le _

omit [DecidableEq F] [DecidableEq V] in
theorem conditional_rank_bad_count (U S0 S Sj : Submodule F V) (z : V) (n D : ℕ)
    (h0 : S0 ≤ S) (hintersection : U ⊓ S0 ≤ Sj)
    (hj : Module.finrank F Sj ≤ n)
    (hgrowth : Module.finrank F S ≤ Module.finrank F S0 + D) :
    (affineSlice U S z).card ≤ Fintype.card F^(n+D) := by
  have h := quotient_growth_bound U S0 S Sj n D h0 hintersection hj hgrowth
  exact (affine_intersection_count U S z).trans (Nat.pow_le_pow_right (Fintype.card_pos (α := F)) h)
end Rank
end SuzukiPrefix
#print axioms SuzukiPrefix.eval_update
#print axioms SuzukiPrefix.eval_target
#print axioms SuzukiPrefix.leading_independent
#print axioms SuzukiPrefix.solvePair_eval
#print axioms SuzukiPrefix.solvePair_rest
#print axioms SuzukiPrefix.pair_rest_unique
#print axioms SuzukiPrefix.rest_card
#print axioms SuzukiPrefix.pair_fiber_card
#print axioms SuzukiPrefix.one_fiber_card
#print axioms SuzukiPrefix.tuple_prod_sum
#print axioms SuzukiPrefix.weight_row
#print axioms SuzukiPrefix.pair_weight
#print axioms SuzukiPrefix.pair_tuple_weight
#print axioms SuzukiPrefix.normalized_second_moment_factor
#print axioms SuzukiPrefix.quotient_growth_bound
#print axioms SuzukiPrefix.affine_intersection_count
#print axioms SuzukiPrefix.conditional_rank_bad_count
