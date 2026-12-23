import Std

namespace DualDP

/-- Extension potential, capped at h. The palette is 2*h. -/
def potential (h : Nat) : Nat → Nat → Int
  | 0, _ => 1
  | k+1, d => if d < h then
      (d : Int) * potential h k d + (2*(h : Int)-2*(d : Int)) * potential h k (d+1)
    else (h : Int)^(k+1)

theorem potential_cap (h k d : Nat) (hd : h ≤ d) :
    potential h k d = (h : Int)^k := by
  cases k with
  | zero => simp [potential]
  | succ k => simp [potential, Nat.not_lt.mpr hd]

theorem potential_nonneg (h k d : Nat) : 0 ≤ potential h k d := by
  induction k generalizing d with
  | zero => simp [potential]
  | succ k ih =>
    unfold potential
    split
    next hd =>
      have h₁ : (0 : Int) ≤ (d : Int) := by omega
      have h₂ : (0 : Int) ≤ 2*(h : Int)-2*(d : Int) := by omega
      exact Int.add_nonneg (Int.mul_nonneg h₁ (ih d)) (Int.mul_nonneg h₂ (ih (d+1)))
    next hd => exact Int.pow_nonneg (by omega)

theorem potential_step (h k d : Nat) (hd : d ≤ h) :
    potential h (k+1) d =
      (d : Int) * potential h k d + (2*(h : Int)-2*(d : Int)) * potential h k (d+1) := by
  by_cases hlt : d < h
  · simp [potential, hlt]
  · have heq : d = h := by omega
    subst d
    rw [potential_cap h (k+1) h (Nat.le_refl h), potential_cap h k h (Nat.le_refl h)]
    simp [Int.pow_succ, Int.mul_comm]

theorem potential_adj (h k d : Nat) :
    potential h k (d+1) ≤ potential h k d := by
  induction k generalizing d with
  | zero => simp [potential]
  | succ k ih =>
    by_cases hd : d < h
    · rw [potential_step h k d (by omega), potential_step h k (d+1) (by omega)]
      have H₁ := Int.mul_le_mul_of_nonneg_left (ih d) (show (0 : Int) ≤ (d : Int) by omega)
      have H₂ := Int.mul_le_mul_of_nonneg_left (ih (d+1)) (show (0 : Int) ≤ 2*(h : Int)-2*((d+1 : Nat) : Int) by omega)
      have H₃ : 0 ≤ potential h k (d+1) := potential_nonneg h k (d+1)
      simp only [Int.ofNat_add, Int.ofNat_one] at *
      simp only [Int.mul_add, Int.add_mul, Int.sub_mul, Int.mul_one, Int.one_mul] at *
      omega
    · rw [potential_cap h (k+1) d (by omega), potential_cap h (k+1) (d+1) (by omega)]
      exact Int.le_refl _


theorem potential_anti (h k d e : Nat) (hde : d ≤ e) :
    potential h k e ≤ potential h k d := by
  induction e with
  | zero =>
    have he : d = 0 := by omega
    subst d
    exact Int.le_refl _
  | succ e ih =>
    by_cases he : d ≤ e
    · exact Int.le_trans (potential_adj h k e) (ih he)
    · have heq : d = e+1 := by omega
      subst d
      exact Int.le_refl _

theorem potential_step_bound (h k d : Nat) :
    (d : Int) * potential h k d + (2*(h : Int)-2*(d : Int)) * potential h k (d+1) ≤
      potential h (k+1) d := by
  by_cases hd : d ≤ h
  · rw [potential_step h k d hd]
    exact Int.le_refl _
  · rw [potential_cap h (k+1) d (by omega), potential_cap h k d (by omega), potential_cap h k (d+1) (by omega)]
    have H := Int.mul_le_mul_of_nonneg_right (show 2*(h : Int) - (d : Int) ≤ (h : Int) by omega)
      (Int.pow_nonneg (m := k) (show (0:Int) ≤ (h : Int) by omega))
    rw [Int.pow_succ, Int.mul_comm ((h:Int)^k)]
    simp only [Int.sub_mul, Int.mul_assoc] at H ⊢
    omega


/-- Pairwise correction in the average extension argument. -/
def corr (g : Nat → Int) (d e : Nat) : Int := ((d : Int)-(e : Int))*g (d+1)

theorem corr_pair_nonpos (g : Nat → Int)
    (hg : ∀ d e : Nat, d ≤ e → g e ≤ g d) (d e : Nat) :
    corr g d e + corr g e d ≤ 0 := by
  by_cases hde : d ≤ e
  · have H := Int.mul_nonpos_of_nonpos_of_nonneg
      (show (d:Int)-(e:Int) ≤ 0 by omega)
      (show 0 ≤ g (d+1)-g (e+1) by have H' := hg (d+1) (e+1) (by omega); omega)
    unfold corr
    simp only [Int.mul_sub, Int.sub_mul] at H ⊢
    omega
  · have H := Int.mul_nonpos_of_nonpos_of_nonneg
      (show (e:Int)-(d:Int) ≤ 0 by omega)
      (show 0 ≤ g (e+1)-g (d+1) by have H' := hg (e+1) (d+1) (by omega); omega)
    unfold corr
    simp only [Int.mul_sub, Int.sub_mul] at H ⊢
    omega

def rowSum (g : Nat → Int) (d : Nat) : List Nat → Int
  | [] => 0
  | e::es => corr g d e + rowSum g d es

def colSum (g : Nat → Int) (e : Nat) : List Nat → Int
  | [] => 0
  | d::ds => corr g d e + colSum g e ds

def doubleSum (g : Nat → Int) : List Nat → List Nat → Int
  | [], _ => 0
  | d::ds, es => rowSum g d es + doubleSum g ds es

theorem doubleSum_cons_right (g : Nat → Int) (ds es : List Nat) (e : Nat) :
    doubleSum g ds (e::es) = colSum g e ds + doubleSum g ds es := by
  induction ds with
  | nil => simp [doubleSum, colSum]
  | cons d ds ih =>
    simp only [doubleSum, rowSum, colSum, ih]
    omega

theorem row_col_nonpos (g : Nat → Int)
    (hg : ∀ d e : Nat, d ≤ e → g e ≤ g d) (d : Nat) (ds : List Nat) :
    rowSum g d ds + colSum g d ds ≤ 0 := by
  induction ds with
  | nil => simp [rowSum, colSum]
  | cons e ds ih =>
    simp only [rowSum, colSum]
    have H := corr_pair_nonpos g hg d e
    omega

theorem total_correction_nonpos (g : Nat → Int)
    (hg : ∀ d e : Nat, d ≤ e → g e ≤ g d) (ds : List Nat) :
    doubleSum g ds ds ≤ 0 := by
  induction ds with
  | nil => simp [doubleSum]
  | cons d ds ih =>
    rw [doubleSum, rowSum, doubleSum_cons_right]
    have H := row_col_nonpos g hg d ds
    simp [corr] -- rewrite the diagonal contribution
    omega


/-- Equation (3) in the even-palette proof, including its signed-coefficient
    extension inequality. Parameter b counts allowed first choices whose
    matched label was already forbidden at the next vertex. -/
theorem local_update_bound (h k d w b : Nat) (hb : b ≤ d) :
    (2*(h:Int)-(w:Int)-(b:Int))*potential h k (d+1) + (b:Int)*potential h k d
      ≤ potential h (k+1) d + corr (potential h k) d w := by
  have M := Int.mul_le_mul_of_nonneg_right (show (b:Int) ≤ (d:Int) by omega)
    (show 0 ≤ potential h k d - potential h k (d+1) by have H := potential_adj h k d; omega)
  have P := potential_step_bound h k d
  unfold corr
  simp only [Int.mul_sub, Int.sub_mul, Int.mul_assoc] at M P ⊢
  omega


def sumF (f : Nat → Int) : List Nat → Int
  | [] => 0
  | d::ds => f d + sumF f ds

def sumColumns (g : Nat → Int) (ds : List Nat) : List Nat → Int
  | [] => 0
  | w::ws => colSum g w ds + sumColumns g ds ws

theorem sumColumns_eq_double (g : Nat → Int) (ds es : List Nat) :
    sumColumns g ds es = doubleSum g ds es := by
  induction es with
  | nil =>
    induction ds with
    | nil => simp [sumColumns, doubleSum]
    | cons d ds ih => simp [sumColumns, doubleSum, rowSum] at ih ⊢; exact ih
  | cons e es ih =>
    rw [sumColumns, ih, doubleSum_cons_right]

theorem sum_first_bounds (f g : Nat → Int) (allDS ds : List Nat)
    (C K S : Int)
    (H : ∀ w ∈ ds, (K-1)*C ≤ S - f w + colSum g w allDS) :
    (ds.length:Int)*((K-1)*C) ≤ (ds.length:Int)*S-sumF f ds+sumColumns g allDS ds := by
  induction ds with
  | nil => simp [sumF, sumColumns]
  | cons w ws ih =>
    have Hw := H w (by simp)
    have Hws := ih (fun w' hw' => H w' (List.mem_cons_of_mem w hw'))
    simp only [List.length_cons, Int.ofNat_succ, Int.add_mul, Int.one_mul, sumF, sumColumns]
    omega

/-- Averaging lemma for the induction step, integer-scaled (no fractions).
    The assumption consists of precisely the one-first-vertex bounds from
    the manuscript, with the diagonal correction already zero. -/
theorem averaging_bound (f g : Nat → Int) (ds : List Nat) (C : Int)
    (hlen : 2 ≤ ds.length)
    (hg : ∀ d e : Nat, d ≤ e → g e ≤ g d)
    (H : ∀ w ∈ ds, ((ds.length:Int)-1)*C ≤
      sumF f ds - f w + colSum g w ds) :
    (ds.length:Int)*C ≤ sumF f ds := by
  have HS := sum_first_bounds f g ds ds C (ds.length:Int) (sumF f ds) H
  rw [sumColumns_eq_double] at HS
  have HC := total_correction_nonpos g hg ds
  have HM : ((ds.length:Int)-1)*((ds.length:Int)*C) ≤
      ((ds.length:Int)-1)*sumF f ds := by
    rw [← Int.mul_assoc, Int.mul_comm ((ds.length:Int)-1) (ds.length:Int), Int.mul_assoc]
    simp only [Int.sub_mul, Int.mul_sub, Int.one_mul] at HS ⊢
    omega
  exact Int.le_of_mul_le_mul_left HM (by omega)


/-- A list of distinct labels contained in another list has at most its length.
    The second list need not itself be duplicate-free. -/
theorem nodup_subset_length (xs ys : List Nat)
    (hnd : xs.Nodup) (hsub : ∀ x ∈ xs, x ∈ ys) :
    xs.length ≤ ys.length := by
  induction xs generalizing ys with
  | nil => simp
  | cons x xs ih =>
    have Hx : x ∈ ys := hsub x (by simp)
    have Hnd := List.nodup_cons.mp hnd
    have Hsub : ∀ a ∈ xs, a ∈ ys.erase x := by
      intro a ha
      have hne : a ≠ x := by
        intro he; subst a
        exact Hnd.1 ha
      exact (List.mem_erase_of_ne hne).mpr (hsub a (List.mem_cons_of_mem x ha))
    have Hlen := ih (ys.erase x) Hnd.2 Hsub
    rw [List.length_erase_of_mem Hx] at Hlen
    have Hy : 0 < ys.length := List.length_pos_of_mem Hx
    simp only [List.length_cons]
    omega

theorem filter_nodup_nat (xs : List Nat) (P : Nat → Bool)
    (hnd : xs.Nodup) : (xs.filter P).Nodup := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have H := List.nodup_cons.mp hnd
    by_cases hp : P a = true
    · rw [List.filter_cons_of_pos hp, List.nodup_cons]
      exact ⟨fun hm => H.1 (List.mem_filter.mp hm).1, ih H.2⟩
    · rw [List.filter_cons_of_neg hp]
      exact ih H.2

theorem injective_map_nodup_nat (f : Nat → Nat) (xs : List Nat)
    (hf : ∀ a b : Nat, f a = f b → a = b) (hnd : xs.Nodup) : (xs.map f).Nodup := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have H := List.nodup_cons.mp hnd
    rw [List.map_cons, List.nodup_cons]
    constructor
    · intro hmem
      obtain ⟨b,hb,heq⟩ := List.mem_map.mp hmem
      have hab := hf b a heq
      subst b
      exact H.1 hb
    · exact ih H.2

def hitCount (images forbidden : List Nat) : Nat :=
  (images.filter (fun a => forbidden.contains a)).length

theorem hitCount_le (images forbidden : List Nat) (hn : images.Nodup) :
    hitCount images forbidden ≤ forbidden.length := by
  apply nodup_subset_length
  · exact filter_nodup_nat images _ hn
  · intro a ha
    have H := (List.mem_filter.mp ha).2
    exact List.contains_iff_mem.mp H

def sumUpdated (g : Nat → Int) (forbidden : List Nat) : List Nat → Int
  | [] => 0
  | a::as => (if forbidden.contains a then g forbidden.length else g (forbidden.length+1))
    + sumUpdated g forbidden as

theorem sumUpdated_identity (g : Nat → Int) (forbidden images : List Nat) :
    sumUpdated g forbidden images =
      ((images.length:Int)-(hitCount images forbidden:Int))*g (forbidden.length+1)
        +(hitCount images forbidden:Int)*g forbidden.length := by
  induction images with
  | nil => simp [sumUpdated, hitCount]
  | cons a as ih =>
    by_cases ha : forbidden.contains a = true
    · have Hhit : hitCount (a::as) forbidden = hitCount as forbidden + 1 := by
        unfold hitCount
        rw [List.filter_cons_of_pos ha]
        rfl
      simp only [sumUpdated, if_pos ha, ih, Hhit, List.length_cons, Int.ofNat_succ,
        Int.ofNat_add, Int.ofNat_one, Int.sub_mul, Int.add_mul, Int.one_mul]
      omega
    · have Hhit : hitCount (a::as) forbidden = hitCount as forbidden := by
        unfold hitCount
        rw [List.filter_cons_of_neg ha]
      simp only [sumUpdated, if_neg ha, ih, Hhit, List.length_cons, Int.ofNat_succ,
        Int.ofNat_add, Int.ofNat_one, Int.sub_mul, Int.add_mul, Int.one_mul]
      omega

/-- Verified matching-count bridge to the local update inequality.
    The matching images form a duplicate-free list by injectivity. -/
theorem matching_update_bound (h k w : Nat) (f : Nat → Nat)
    (allowed forbidden : List Nat) (hf : ∀ a b : Nat, f a = f b → a = b)
    (ha : allowed.Nodup) (hw : w ≤ 2*h)
    (hl : allowed.length = 2*h-w) :
    sumUpdated (potential h k) forbidden (allowed.map f) ≤
      potential h (k+1) forbidden.length +
        corr (potential h k) forbidden.length w := by
  rw [sumUpdated_identity, List.length_map, hl]
  have Hnd := injective_map_nodup_nat f allowed hf ha
  have Hb := hitCount_le (allowed.map f) forbidden Hnd
  have H := local_update_bound h k forbidden.length w (hitCount (allowed.map f) forbidden) Hb
  rw [Int.ofNat_sub hw, Int.ofNat_mul] 
  simpa using H


structure Column where
  forbidden : List Nat
  matchLabel : Nat → Nat
  injective : ∀ a b, matchLabel a = matchLabel b → a = b

def columnSizes (cols : List Column) : List Nat :=
  cols.map (fun c => c.forbidden.length)

def updatedSizes (cols : List Column) (a : Nat) : List Nat :=
  cols.map (fun c => if c.forbidden.contains (c.matchLabel a) then c.forbidden.length
                     else c.forbidden.length+1)

def branchPotential (g : Nat → Int) (cols : List Column) : List Nat → Int
  | [] => 0
  | a::as => sumF g (updatedSizes cols a) + branchPotential g cols as

def columnPotential (g : Nat → Int) (allowed : List Nat) : List Column → Int
  | [] => 0
  | c::cs => sumUpdated g c.forbidden (allowed.map c.matchLabel) + columnPotential g allowed cs

theorem columnPotential_cons_color (g : Nat → Int) (a : Nat) (as : List Nat)
    (cols : List Column) :
    columnPotential g (a::as) cols =
      sumF g (updatedSizes cols a) + columnPotential g as cols := by
  induction cols with
  | nil => simp [columnPotential, updatedSizes, sumF]
  | cons c cs ih =>
    simp only [columnPotential, List.map_cons, sumUpdated, updatedSizes, sumF, ih]
    split <;> omega

theorem branchPotential_eq_columnPotential (g : Nat → Int) (cols : List Column)
    (allowed : List Nat) : branchPotential g cols allowed = columnPotential g allowed cols := by
  induction allowed with
  | nil => induction cols with
    | nil => simp [branchPotential, columnPotential]
    | cons c cs ih => simp [branchPotential,columnPotential,sumUpdated] at ih ⊢; exact ih
  | cons a as ih =>
    rw [branchPotential, ih, columnPotential_cons_color]

theorem columnPotential_bound (h k w : Nat) (allowed : List Nat)
    (cols : List Column)
    (ha : allowed.Nodup) (hw : w ≤ 2*h)
    (hl : allowed.length = 2*h-w) :
    columnPotential (potential h k) allowed cols ≤
      sumF (potential h (k+1)) (columnSizes cols) +
      colSum (potential h k) w (columnSizes cols) := by
  induction cols with
  | nil => simp [columnPotential,columnSizes,sumF,colSum]
  | cons c cs ih =>
    have H := matching_update_bound h k w c.matchLabel allowed c.forbidden c.injective ha hw hl
    simp only [columnPotential, columnSizes, List.map_cons, sumF, colSum] at *
    omega

theorem sumF_erase (f : Nat → Int) (ds : List Nat) (w : Nat) (hw : w ∈ ds) :
    sumF f (ds.erase w) = sumF f ds - f w := by
  induction ds with
  | nil => simp at hw
  | cons d ds ih =>
    by_cases he : d = w
    · subst d
      rw [List.erase_cons_head, sumF]
      omega
    · have htail : w ∈ ds := by
        rcases List.mem_cons.mp hw with h|h
        · exact False.elim (he h.symm)
        · exact h
      rw [List.erase_cons_tail (show ¬(d == w) = true by simpa using he), sumF, sumF, ih htail]
      omega

theorem colSum_as_sumF (g : Nat → Int) (w : Nat) (ds : List Nat) :
    colSum g w ds = sumF (fun d => corr g d w) ds := by
  induction ds with
  | nil => rfl
  | cons d ds ih => simp [colSum,sumF,ih]

theorem colSum_erase (g : Nat → Int) (ds : List Nat) (w : Nat) (hw : w ∈ ds) :
    colSum g w (ds.erase w) = colSum g w ds := by
  rw [colSum_as_sumF, sumF_erase _ _ _ hw, ← colSum_as_sumF]
  simp [corr]

def sumCount {α : Type} (count : α → Int) (child : Nat → α) : List Nat → Int
  | [] => 0
  | a::as => count (child a) + sumCount count child as

theorem sum_branch_counts {α : Type} (count : α → Int) (child : Nat → α)
    (g : Nat → Int) (cols : List Column) (allowed : List Nat) (K : Int)
    (H : ∀ a ∈ allowed, K*count (child a) ≤ sumF g (updatedSizes cols a)) :
    K*sumCount count child allowed ≤ branchPotential g cols allowed := by
  induction allowed with
  | nil => simp [sumCount,branchPotential]
  | cons a as ih =>
    have Ha := H a (by simp)
    have Htail := ih (fun b hb => H b (List.mem_cons_of_mem a hb))
    simp only [sumCount,branchPotential,Int.mul_add]
    omega

/-- Finite branching model for full-cover extensions. The remaining obligations
    for a concrete cover are: exact disjoint count decomposition by the first
    allowed color, matching injectivity, and the stated update of forbidden
    palette sizes. No monotonicity or extension inequality is assumed. -/
structure ExtensionModel (α : Type) (h : Nat) where
  sizes : α → List Nat
  count : α → Int
  singleton : ∀ st d, sizes st = [d] → count st ≤ potential h 1 d
  branch : ∀ st, 2 ≤ (sizes st).length → ∀ w ∈ sizes st,
    ∃ (allowed : List Nat) (cols : List Column) (child : Nat → α),
      allowed.Nodup ∧ w ≤ 2*h ∧ allowed.length = 2*h-w ∧
      columnSizes cols = (sizes st).erase w ∧
      count st = sumCount count child allowed ∧
      (∀ a ∈ allowed, sizes (child a) = updatedSizes cols a)

theorem extension_model_bound {α : Type} {h : Nat} (M : ExtensionModel α h)
    (st : α) (hne : 1 ≤ (M.sizes st).length) :
    ((M.sizes st).length:Int)*M.count st ≤ sumF (potential h (M.sizes st).length) (M.sizes st) := by
  generalize hn : (M.sizes st).length = n at *
  induction n using Nat.strongRecOn generalizing st with
  | ind n ih =>
    by_cases h1 : n = 1
    · have hslen : (M.sizes st).length = 1 := hn.trans h1
      rw [h1]
      cases hs : M.sizes st with
      | nil => rw [hs] at hslen; simp at hslen
      | cons d ds =>
        have hnil : ds = [] := by
          rw [hs, List.length_cons] at hslen
          exact List.length_eq_zero_iff.mp (by omega)
        subst ds
        have H := M.singleton st d hs
        simp [sumF]
        exact H
    · have h2 : 2 ≤ n := by omega
      have Havg : ((M.sizes st).length:Int)*M.count st ≤ sumF (potential h n) (M.sizes st) := by
        apply averaging_bound (potential h n) (potential h (n-1)) (M.sizes st) (M.count st)
        · omega
        · exact potential_anti h (n-1)
        · intro w hw
          obtain ⟨allowed,cols,child,hnd,hpal,hlen,hcols,hcount,hupdate⟩ :=
            M.branch st (by omega) w hw
          have hcolLen : cols.length = n-1 := by
            have H : (columnSizes cols).length = n-1 := by rw [hcols,List.length_erase_of_mem hw,hn]
            simpa [columnSizes] using H
          have Hchild : ∀ a ∈ allowed, (M.sizes (child a)).length = n-1 := by
            intro a ha
            rw [hupdate a ha]
            simpa [updatedSizes] using hcolLen
          have HI : ∀ a ∈ allowed, ((n-1:Nat):Int)*M.count (child a) ≤
              sumF (potential h (n-1)) (updatedSizes cols a) := by
            intro a ha
            have H := ih (n-1) (by omega) (child a) (Hchild a ha) (by omega)
            rw [hupdate a ha] at H
            exact H
          have HS := sum_branch_counts M.count child (potential h (n-1)) cols allowed
            ((n-1:Nat):Int) HI
          rw [branchPotential_eq_columnPotential] at HS
          have HC := columnPotential_bound h (n-1) w allowed cols hnd hpal hlen
          rw [show n-1+1=n by omega,hcols,sumF_erase _ _ _ hw,colSum_erase _ _ _ hw] at HC
          rw [← hcount] at HS
          rw [Int.ofNat_sub (show 1 ≤ n by omega),Int.ofNat_one] at HS
          simp only [hn]
          omega
      rw [hn] at Havg
      exact Havg


theorem singleton_exact_count_bound (h d : Nat) :
    2*(h:Int)-(d:Int) ≤ potential h 1 d := by
  have H := potential_step_bound h 0 d
  change (d:Int)*1 + (2*(h:Int)-2*(d:Int))*1 ≤ potential h 1 d at H
  simp only [Int.mul_one] at H
  omega

theorem sumF_replicate (f : Nat → Int) (n d : Nat) :
    sumF f (List.replicate n d) = (n:Int)*f d := by
  induction n with
  | zero => simp [sumF]
  | succ n ih =>
    simp only [List.replicate_succ,sumF,ih,Int.ofNat_succ,Int.add_mul,Int.one_mul]
    omega

/-- If a model state has n positive-order vertices and no forbidden labels,
    the count is bounded by the antipodal extension potential. -/
theorem initial_model_bound {α : Type} {h : Nat} (M : ExtensionModel α h)
    (st : α) (n : Nat) (hn : 1 ≤ n) (hs : M.sizes st = List.replicate n 0) :
    M.count st ≤ potential h n 0 := by
  have H := extension_model_bound M st (by rw [hs]; simpa using hn)
  rw [hs, List.length_replicate, sumF_replicate] at H
  exact Int.le_of_mul_le_mul_left H (by omega)

end DualDP








#print axioms DualDP.potential_nonneg
#print axioms DualDP.potential_anti
#print axioms DualDP.potential_step_bound
#print axioms DualDP.total_correction_nonpos
#print axioms DualDP.matching_update_bound
#print axioms DualDP.branchPotential_eq_columnPotential
#print axioms DualDP.columnPotential_bound
#print axioms DualDP.extension_model_bound
#print axioms DualDP.singleton_exact_count_bound
#print axioms DualDP.initial_model_bound
