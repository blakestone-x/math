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









namespace CoverCount
def upd (f : Nat → Nat) (v a : Nat) : Nat → Nat := fun w => if w = v then a else f w

theorem upd_comm (f : Nat → Nat) (v w a b : Nat) (h : v ≠ w) :
  upd (upd f v a) w b = upd (upd f w b) v a := by
  funext x
  unfold upd
  by_cases hv : x = v
  · subst x
    simp [h]
  · by_cases hw : x = w
    · subst x
      simp [hv]
    · simp [hv, hw]

def tsum (l : List Nat) (f : Nat → Nat) : Nat := (l.map f).sum

theorem tsum_congr (l : List Nat) (f g : Nat → Nat) (h : ∀ a, f a = g a) : tsum l f = tsum l g := by
  unfold tsum
  congr 1
  exact List.map_congr_left (fun a _ => h a)

theorem tsum_add (l : List Nat) (f g : Nat → Nat) :
  tsum l (fun a => f a + g a) = tsum l f + tsum l g := by
  induction l with
  | nil => simp [tsum]
  | cons a l ih =>
    simp only [tsum, List.map_cons, List.sum_cons] at ih ⊢
    omega

theorem tsum_swap (l m : List Nat) (f : Nat → Nat → Nat) :
  tsum l (fun a => tsum m (f a)) = tsum m (fun b => tsum l (fun a => f a b)) := by
  induction l with
  | nil =>
    simp only [tsum, List.map_nil, List.sum_nil]
    induction m with
    | nil => simp
    | cons b m ih => simp only [List.map_cons, List.sum_cons, Nat.zero_add]; exact ih
  | cons a l ih =>
    change tsum m (f a) + tsum l (fun x => tsum m (f x)) =
      tsum m (fun b => f a b + tsum l (fun x => f x b))
    rw [tsum_add, ih]

def count (palette : List Nat) (P : (Nat → Nat) → Bool) :
   List Nat → (Nat → Nat) → Nat
  | [], f => if P f then 1 else 0
  | v::vs, f => tsum palette (fun a => count palette P vs (upd f v a))

theorem count_perm (palette : List Nat) (P : (Nat → Nat) → Bool) :
  ∀ {vs ws : List Nat}, vs.Perm ws → vs.Nodup →
  ∀ f, count palette P vs f = count palette P ws f := by
  intro vs ws hp
  induction hp with
  | nil => simp
  | cons v hp ih =>
    intro hn f
    simp only [count]
    exact tsum_congr palette _ _ (fun a => ih (List.nodup_cons.mp hn).2 (upd f v a))
  | swap v w ls =>
    intro hn f
    have h : w ≠ v := by
      intro he
      subst w
      exact (List.nodup_cons.mp hn).1 (by simp)
    simp only [count]
    rw [tsum_swap]
    exact tsum_congr palette _ _ (fun b => tsum_congr palette _ _ (fun a => by rw [upd_comm f w v a b h]))
  | trans hp hq ih1 ih2 =>
    intro hn f
    rw [ih1 hn f, ih2 (hp.nodup_iff.mp hn) f]
def valid (blocked : Nat → Nat → Bool)
 (bad : Nat → Nat → Nat → Nat → Bool) (vs : List Nat) (f : Nat → Nat) : Bool :=
 vs.all (fun v => !blocked v (f v) && vs.all (fun w => if v = w then true else !bad v w (f v) (f w)))

theorem valid_perm (B : Nat → Nat → Bool) (bad : Nat → Nat → Nat → Nat → Bool)
 {vs ws : List Nat} (hp : vs.Perm ws) (f : Nat → Nat) :
 valid B bad vs f = valid B bad ws f := by
  apply Bool.eq_iff_iff.mpr
  unfold valid
  simp only [List.all_eq_true, Bool.and_eq_true]
  constructor
  · intro H v hv
    obtain ⟨Hv, Hw⟩ := H v (hp.mem_iff.mpr hv)
    exact ⟨Hv, fun w hw => Hw w (hp.mem_iff.mpr hw)⟩
  · intro H v hv
    obtain ⟨Hv, Hw⟩ := H v (hp.mem_iff.mp hv)
    exact ⟨Hv, fun w hw => Hw w (hp.mem_iff.mp hw)⟩

def addBlocked (B : Nat → Nat → Bool) (bad : Nat → Nat → Nat → Nat → Bool)
 (v a : Nat) : Nat → Nat → Bool := fun w b => B w b || bad v w a b

theorem valid_cons (B : Nat → Nat → Bool) (bad : Nat → Nat → Nat → Nat → Bool)
 (hs : ∀ v w a b, bad v w a b = bad w v b a)
 (v a : Nat) (vs : List Nat) (f : Nat → Nat) (hv : v ∉ vs) (hf : f v = a) :
 valid B bad (v::vs) f = (!B v a && valid (addBlocked B bad v a) bad vs f) := by
  apply Bool.eq_iff_iff.mpr
  unfold valid addBlocked
  simp only [List.all_eq_true, Bool.and_eq_true, Bool.not_eq_true', Bool.or_eq_false_iff]
  constructor
  · intro H
    obtain ⟨H0,H1⟩ := H v (by simp)
    refine ⟨by simpa [hf] using H0, ?_⟩
    intro w hw
    have hne : v ≠ w := by intro he; apply hv; simpa [he] using hw
    obtain ⟨H2,H3⟩ := H w (by simp [hw])
    have H4 := H1 w (by simp [hw])
    simp [hne, hf] at H4
    refine ⟨⟨H2,H4⟩, ?_⟩
    intro u hu
    exact H3 u (by simp [hu])
  · intro ⟨H0,H1⟩ w hw
    rcases List.mem_cons.mp hw with he | hw
    · subst w
      refine ⟨by simpa [hf] using H0, ?_⟩
      intro u hu
      rcases List.mem_cons.mp hu with he | hu
      · subst u; simp
      · have hne : v ≠ u := by intro he; apply hv; simpa [he] using hu
        have H2 := (H1 u hu).1.2
        simp [hne, hf, H2]
    · have hne : w ≠ v := by intro he; apply hv; simpa [he] using hw
      obtain ⟨⟨H2,H3⟩,H4⟩ := H1 w hw
      refine ⟨H2, ?_⟩
      intro u hu
      rcases List.mem_cons.mp hu with he | hu
      · subst u
        simp [hne, hf, ← hs v w a (f w), H3]
      · exact H4 u hu
theorem count_congr (pal vs : List Nat) (P Q : (Nat → Nat) → Bool)
 (h : ∀ f, P f = Q f) (f : Nat → Nat) : count pal P vs f = count pal Q vs f := by
  induction vs generalizing f with
  | nil => simp [count, h]
  | cons v vs ih =>
    simp only [count]
    exact tsum_congr pal _ _ (fun a => ih (upd f v a))

theorem count_congr_preserve (pal vs : List Nat) (P Q : (Nat → Nat) → Bool)
 (v a : Nat) (hv : v ∉ vs) (h : ∀ f, f v = a → P f = Q f)
 (f : Nat → Nat) (hf : f v = a) : count pal P vs f = count pal Q vs f := by
  induction vs generalizing f with
  | nil => simp [count, h f hf]
  | cons w ws ih =>
    have hne : v ≠ w := by intro he; apply hv; simp [he]
    have hv' : v ∉ ws := by intro H; apply hv; simp [H]
    simp only [count]
    exact tsum_congr pal _ _ (fun b => ih hv' (upd f w b) (by simp [upd,hne,hf]))

theorem count_false (pal vs : List Nat) (f : Nat → Nat) :
 count pal (fun _ => false) vs f = 0 := by
  induction vs generalizing f with
  | nil => simp [count]
  | cons v vs ih =>
    simp only [count, ih]
    have hz : ∀ l : List Nat, tsum l (fun _ => 0) = 0 := by
      intro l
      induction l with
      | nil => rfl
      | cons x xs ihx => simpa [tsum] using ihx
    exact hz pal

def coverCount (pal vs : List Nat) (B : Nat → Nat → Bool)
 (bad : Nat → Nat → Nat → Nat → Bool) : Nat :=
 count pal (valid B bad vs) vs (fun _ => 0)

theorem cover_perm (pal : List Nat) (B : Nat → Nat → Bool)
 (bad : Nat → Nat → Nat → Nat → Bool) {vs ws : List Nat}
 (hp : vs.Perm ws) (hn : vs.Nodup) :
 coverCount pal vs B bad = coverCount pal ws B bad := by
  unfold coverCount
  rw [count_perm pal (valid B bad vs) hp hn]
  exact count_congr pal ws _ _ (valid_perm B bad hp) (fun _ => 0)

theorem count_irrelevant (pal vs : List Nat) (P : (Nat → Nat) → Bool)
 (v : Nat) (h : ∀ f a, P (upd f v a) = P f) (f : Nat → Nat) (a : Nat) :
 count pal P vs (upd f v a) = count pal P vs f := by
  induction vs generalizing f a with
  | nil => simp [count, h]
  | cons w ws ih =>
    simp only [count]
    apply tsum_congr pal _ _
    intro b
    by_cases he : v = w
    · subst w
      have H : upd (upd f v a) v b = upd f v b := by funext x; by_cases hx : x=v <;> simp [upd,hx]
      rw [H]
    · rw [upd_comm f v w a b he, ih]

theorem valid_irrelevant (B : Nat → Nat → Bool) (bad : Nat → Nat → Nat → Nat → Bool)
 (vs : List Nat) (v : Nat) (hv : v ∉ vs) (f : Nat → Nat) (a : Nat) :
 valid B bad vs (upd f v a) = valid B bad vs f := by
  unfold valid
  apply Bool.eq_iff_iff.mpr
  simp only [List.all_eq_true]
  constructor <;> intro H w hw
  all_goals
    have hne : w ≠ v := by intro he; apply hv; simpa [he] using hw
    specialize H w hw
    simp only [Bool.and_eq_true, List.all_eq_true] at *
    refine ⟨by simpa [upd,hne] using H.1,?_⟩
    intro u hu
    have hun : u ≠ v := by intro he; apply hv; simpa [he] using hu
    simpa [upd,hne,hun] using H.2 u hu

theorem cover_branch (pal vs : List Nat) (B : Nat → Nat → Bool)
 (bad : Nat → Nat → Nat → Nat → Bool) (hs : ∀ v w a b, bad v w a b = bad w v b a)
 (v : Nat) (hv : v ∉ vs) :
 coverCount pal (v::vs) B bad =
 tsum pal (fun a => if B v a then 0 else coverCount pal vs (addBlocked B bad v a) bad) := by
  unfold coverCount
  simp only [count]
  apply tsum_congr pal _ _
  intro a
  by_cases H : B v a = true
  · rw [if_pos H]
    rw [count_congr_preserve pal vs _ (fun _ => false) v a hv (by intro f hf; rw [valid_cons B bad hs v a vs f hv hf]; simp [H])]
    · exact count_false pal vs _
    · simp [upd]
  · have H' : B v a = false := by cases H0 : B v a <;> simp_all
    simp only [H', if_false]
    rw [count_congr_preserve pal vs _ (valid (addBlocked B bad v a) bad vs) v a hv (by intro f hf; rw [valid_cons B bad hs v a vs f hv hf]; simp [H'])]
    · exact count_irrelevant pal vs _ v (valid_irrelevant _ _ vs v hv) (fun _ => 0) a
    · simp [upd]
end CoverCount


namespace DualDP
open CoverCount

structure ConcreteCover (h : Nat) where
  pal : List Nat
  pal_nd : pal.Nodup
  pal_len : pal.length = 2*h
  matchLabel : Nat → Nat → Nat → Nat
  injective : ∀ v w, v ≠ w → ∀ a b, matchLabel v w a = matchLabel v w b → a = b
  mapsPalette : ∀ v w a, v ≠ w → a ∈ pal → matchLabel v w a ∈ pal
  symmetric : ∀ v w a b, (matchLabel v w a == b) = (matchLabel w v b == a)

def ConcreteCover.bad {h} (C : ConcreteCover h) : Nat → Nat → Nat → Nat → Bool :=
  fun v w a b => C.matchLabel v w a == b

structure ConcreteState where
  vertices : List Nat
  nd : vertices.Nodup
  blocked : Nat → Nat → Bool

def blockedList {h} (C : ConcreteCover h) (B : Nat → Nat → Bool) (v : Nat) : List Nat :=
  C.pal.filter (B v)

def concreteSizes {h} (C : ConcreteCover h) (S : ConcreteState) : List Nat :=
  S.vertices.map (fun v => (blockedList C S.blocked v).length)

def concreteCount {h} (C : ConcreteCover h) (S : ConcreteState) : Int :=
  CoverCount.coverCount C.pal S.vertices S.blocked C.bad

theorem filter_complement_length (P : Nat → Bool) (l : List Nat) :
    (l.filter P).length + (l.filter (fun x => !P x)).length = l.length := by
  induction l with
  | nil => simp
  | cons x xs ih =>
    by_cases hp : P x = true
    · rw [List.filter_cons_of_pos hp, List.filter_cons_of_neg (by simp [hp])]
      simp only [List.length_cons]
      omega
    · rw [List.filter_cons_of_neg hp, List.filter_cons_of_pos (by simpa using hp)]
      simp only [List.length_cons]
      omega

theorem filter_or_singleton_length (P : Nat → Bool) (l : List Nat) (x : Nat)
    (hnd : l.Nodup) (hm : x ∈ l) :
    (l.filter (fun y => P y || (x == y))).length =
      if P x then (l.filter P).length else (l.filter P).length+1 := by
  induction l with
  | nil => simp at hm
  | cons y ys ih =>
    have Hnd := List.nodup_cons.mp hnd
    by_cases heq : y = x
    · subst y
      have Htail : ys.filter (fun y => P y || (x == y)) = ys.filter P := by
        apply List.filter_congr
        intro y hy
        have Hne : x ≠ y := by intro he; subst y; exact Hnd.1 hy
        simp [Hne]
      rw [List.filter_cons_of_pos (by simp), Htail]
      by_cases hp : P x = true
      · rw [List.filter_cons_of_pos hp]
        simp [hp]
      · rw [List.filter_cons_of_neg hp]
        have hp' : P x = false := by cases H : P x <;> simp_all
        simp [hp']
    · have ht : x ∈ ys := by
        rcases List.mem_cons.mp hm with hh|hh
        · exact False.elim (heq hh.symm)
        · exact hh
      have hx : x ≠ y := Ne.symm heq
      have He : (P y || (x == y)) = P y := by simp [hx]
      by_cases hp : P y = true
      · rw [List.filter_cons_of_pos (by rw [He,hp]),List.filter_cons_of_pos hp]
        simp only [List.length_cons, ih Hnd.2 ht]
        split <;> omega
      · rw [List.filter_cons_of_neg (by rw [He]; exact hp),List.filter_cons_of_neg hp]
        exact ih Hnd.2 ht

theorem first_map_erase (f : Nat → Nat) (vs : List Nat) (w : Nat)
    (hw : w ∈ vs.map f) :
    ∃ v ∈ vs, f v = w ∧ (vs.erase v).map f = (vs.map f).erase w := by
  induction vs with
  | nil => simp at hw
  | cons v vs ih =>
    by_cases he : f v = w
    · refine ⟨v,by simp,he,?_⟩
      rw [List.erase_cons_head,List.map_cons,he,List.erase_cons_head]
    · have ht : w ∈ vs.map f := by
        simp only [List.map_cons,List.mem_cons] at hw
        rcases hw with hh|hh
        · exact False.elim (he hh.symm)
        · exact hh
      obtain ⟨u,hu,hfu,H⟩ := ih ht
      have hvu : v ≠ u := by intro hh; subst u; exact he hfu
      refine ⟨u,by simp [hu],hfu,?_⟩
      rw [List.erase_cons_tail (show ¬(v == u)=true by simpa using hvu),
        List.map_cons,List.map_cons,List.erase_cons_tail (show ¬(f v == w)=true by simpa using he),H]

def concreteColumns {h} (C : ConcreteCover h) (B : Nat → Nat → Bool)
    (v : Nat) (vs : List Nat) (hv : v ∉ vs) : List Column :=
  match vs with
  | [] => []
  | w::ws =>
    let c : Column := ⟨blockedList C B w, C.matchLabel v w,
      C.injective v w (by intro he; apply hv; simp [he])⟩
    c :: concreteColumns C B v ws (by intro H; apply hv; simp [H])

theorem concreteColumns_sizes {h} (C : ConcreteCover h) (B : Nat → Nat → Bool)
    (v : Nat) (vs : List Nat) (hv : v ∉ vs) :
    columnSizes (concreteColumns C B v vs hv) = vs.map (fun w => (blockedList C B w).length) := by
  induction vs with
  | nil => rfl
  | cons w ws ih =>
    simp only [concreteColumns,columnSizes,List.map_cons]
    congr 1
    exact ih (by intro H; apply hv; simp [H])

theorem concreteColumns_update {h} (C : ConcreteCover h) (B : Nat → Nat → Bool)
    (v a : Nat) (ha : a ∈ C.pal) (vs : List Nat) (hv : v ∉ vs) :
    updatedSizes (concreteColumns C B v vs hv) a =
      vs.map (fun w => (blockedList C (addBlocked B C.bad v a) w).length) := by
  induction vs with
  | nil => rfl
  | cons w ws ih =>
    have hne : v ≠ w := by intro he; exact hv (by simp [he])
    simp only [concreteColumns,updatedSizes,List.map_cons]
    congr 1
    · have H := filter_or_singleton_length (B w) C.pal (C.matchLabel v w a) C.pal_nd
          (C.mapsPalette v w a hne ha)
      have Hcontains : (blockedList C B w).contains (C.matchLabel v w a) =
            B w (C.matchLabel v w a) := by
        apply Bool.eq_iff_iff.mpr
        rw [List.contains_iff_mem]
        simp [blockedList,List.mem_filter,C.mapsPalette v w a hne ha]
      rw [Hcontains]
      exact H.symm
    · exact ih (by intro H; apply hv; simp [H])

theorem tsum_filter_blocked (pal : List Nat) (P : Nat → Bool) (f : Nat → Nat) :
    CoverCount.tsum pal (fun a => if P a then 0 else f a) =
      CoverCount.tsum (pal.filter (fun a => !P a)) f := by
  induction pal with
  | nil => rfl
  | cons a as ih =>
    by_cases hp : P a = true
    · rw [List.filter_cons_of_neg (by simp [hp])]
      simp only [tsum,List.map_cons,List.sum_cons,hp,if_true,Nat.zero_add] at ih ⊢
      exact ih
    · rw [List.filter_cons_of_pos (by simpa using hp)]
      simp only [tsum,List.map_cons,List.sum_cons,if_neg hp] at ih ⊢
      omega

theorem int_tsum_eq_sumCount {α : Type} (pal : List Nat) (count : α → Nat) (child : Nat → α) :
    (CoverCount.tsum pal (fun a => count (child a)):Int) =
      sumCount (fun st => (count st:Int)) child pal := by
  induction pal with
  | nil => rfl
  | cons a as ih =>
    simp only [tsum,List.map_cons,List.sum_cons,Int.ofNat_add,sumCount] at ih ⊢
    rw [ih]

theorem cover_singleton_count (pal : List Nat) (B : Nat → Nat → Bool)
    (bad : Nat → Nat → Nat → Nat → Bool) (v : Nat) :
    coverCount pal [v] B bad = (pal.filter (fun a => !B v a)).length := by
  unfold coverCount
  simp only [count]
  have H : ∀ a, (if valid B bad [v] (upd (fun _ => 0) v a) then (1:Nat) else 0) = if B v a then 0 else 1 := by
    intro a
    simp [valid,upd]
    cases B v a <;> rfl
  rw [tsum_congr pal _ _ H, tsum_filter_blocked]
  unfold tsum
  have HH : ∀ l : List Nat, (l.map (fun _=>1)).sum = l.length := by
    intro l
    induction l with
    | nil => rfl
    | cons a as ih => simp [ih]; omega
  exact HH _

def childState (S : ConcreteState) {h} (C : ConcreteCover h)
    (v a : Nat) : ConcreteState :=
  ⟨S.vertices.erase v, S.nd.erase v, addBlocked S.blocked C.bad v a⟩

def concreteModel {h : Nat} (C : ConcreteCover h) : ExtensionModel ConcreteState h where
  sizes := concreteSizes C
  count := concreteCount C
  singleton := by
    intro S d hs
    cases hv : S.vertices with
    | nil => simp [concreteSizes,hv] at hs
    | cons v vs =>
      have hvnil : vs = [] := by
        have H := congrArg List.length hs
        simp [concreteSizes,hv] at H
        exact H
      subst vs
      have hd : (blockedList C S.blocked v).length = d := by simpa [concreteSizes,hv] using hs
      have Hlen := filter_complement_length (S.blocked v) C.pal
      rw [C.pal_len,← hd] at *
      unfold concreteCount
      rw [hv,cover_singleton_count]
      have H := singleton_exact_count_bound h (blockedList C S.blocked v).length
      unfold blockedList at H ⊢
      omega
  branch := by
    intro S hsize w hw
    obtain ⟨v,hv,hfv,herase⟩ := first_map_erase (fun v => (blockedList C S.blocked v).length)
      S.vertices w hw
    have hnot : v ∉ S.vertices.erase v := by
      have HP := (List.perm_cons_erase hv).nodup_iff.mp S.nd
      exact (List.nodup_cons.mp HP).1
    let allowed := C.pal.filter (fun a => !S.blocked v a)
    let cols := concreteColumns C S.blocked v (S.vertices.erase v) hnot
    let child := childState S C v
    refine ⟨allowed,cols,child,?_,?_,?_,?_,?_,?_⟩
    · exact filter_nodup_nat _ _ C.pal_nd
    · have H := List.length_filter_le (p := S.blocked v) (l := C.pal)
      simp only [blockedList,C.pal_len] at hfv H
      omega
    · have H := filter_complement_length (S.blocked v) C.pal
      simp only [allowed,blockedList,C.pal_len] at hfv H ⊢
      omega
    · exact (concreteColumns_sizes C S.blocked v _ hnot).trans herase
    · unfold concreteCount child
      rw [cover_perm C.pal S.blocked C.bad (List.perm_cons_erase hv) S.nd,
        cover_branch C.pal _ S.blocked C.bad C.symmetric v hnot,tsum_filter_blocked]
      exact int_tsum_eq_sumCount allowed (fun st => coverCount C.pal st.vertices st.blocked C.bad) (childState S C v)
    · intro a ha
      have Hap : a ∈ C.pal := (List.mem_filter.mp ha).1
      exact (concreteColumns_update C S.blocked v a Hap _ hnot).symm

theorem concrete_cover_upper {h : Nat} (C : ConcreteCover h) (S : ConcreteState)
    (hn : 1 ≤ S.vertices.length) :
    (S.vertices.length:Int) * concreteCount C S ≤
      sumF (potential h S.vertices.length) (concreteSizes C S) := by
  have H := extension_model_bound (concreteModel C) S (by simpa [concreteModel,concreteSizes] using hn)
  simpa [concreteModel,concreteSizes] using H

theorem concrete_no_forbidden_upper {h : Nat} (C : ConcreteCover h)
    (vs : List Nat) (hnd : vs.Nodup) (hn : 1 ≤ vs.length) :
    (coverCount C.pal vs (fun _ _ => false) C.bad:Int) ≤ potential h vs.length 0 := by
  let S : ConcreteState := ⟨vs,hnd,fun _ _ => false⟩
  have Hsz : (concreteModel C).sizes S = List.replicate vs.length 0 := by
    simp only [concreteModel,concreteSizes,blockedList,S]
    have Hnil : C.pal.filter (fun _ => false) = [] := List.filter_eq_nil_iff.mpr (by simp)
    rw [Hnil]
    exact List.map_const
  exact initial_model_bound (concreteModel C) S vs.length hn Hsz

end DualDP


namespace DualDP
open CoverCount

def addOne (B : List Nat) (x : Nat) : List Nat :=
  if B.contains x then B else x::B

theorem addOne_contains (B : List Nat) (x y : Nat) :
    (addOne B x).contains y = (B.contains y || (x == y)) := by
  apply Bool.eq_iff_iff.mpr
  simp only [Bool.or_eq_true,List.contains_iff_mem,beq_iff_eq]
  unfold addOne
  by_cases hx : B.contains x = true
  · rw [if_pos hx]
    have hm := List.contains_iff_mem.mp hx
    constructor
    · exact Or.inl
    · intro H
      rcases H with H|H
      · exact H
      · simpa [← H] using hm
  · rw [if_neg hx,List.mem_cons]
    constructor
    · intro H
      rcases H with H|H
      · exact Or.inr H.symm
      · exact Or.inl H
    · intro H
      rcases H with H|H
      · exact Or.inr H
      · exact Or.inl H.symm

def pairFree (opp : Nat → Nat) (B : List Nat) : Prop :=
  ∀ b ∈ B, opp b ∉ B

theorem addOne_pairFree (opp : Nat → Nat) (B : List Nat) (a : Nat)
    (hinv : ∀ x, opp (opp x) = x) (hfix : ∀ x, opp x ≠ x)
    (hpair : pairFree opp B) (ha : a ∉ B) :
    pairFree opp (addOne B (opp a)) := by
  unfold addOne
  by_cases H : B.contains (opp a) = true
  · rw [if_pos H]; exact hpair
  · rw [if_neg H]
    intro x hx
    intro hy
    rcases List.mem_cons.mp hx with hx|hx
    · subst x
      rw [hinv] at hy
      rcases List.mem_cons.mp hy with he|hm
      · exact hfix a he.symm
      · exact ha hm
    · rcases List.mem_cons.mp hy with he|hm
      · have he' := congrArg opp he
        rw [hinv,hinv] at he'
        subst x
        exact ha hx
      · exact hpair x hx hm

theorem antipodal_hits_exact (pal B : List Nat) (opp : Nat → Nat)
    (hpal : pal.Nodup) (hB : B.Nodup) (hsub : ∀ b ∈ B, b ∈ pal)
    (hinv : ∀ x, opp (opp x)=x) (hmap : ∀ x ∈ pal, opp x ∈ pal)
    (hpair : pairFree opp B) :
    hitCount ((pal.filter (fun a => !B.contains a)).map opp) B = B.length := by
  let allowed := pal.filter (fun a => !B.contains a)
  have hinj : ∀ a b, opp a=opp b → a=b := by
    intro a b H
    have HH := congrArg opp H
    simpa [hinv] using HH
  have HA := filter_nodup_nat pal (fun a => !B.contains a) hpal
  have Hnd := injective_map_nodup_nat opp allowed hinj HA
  have Hle := hitCount_le (allowed.map opp) B Hnd
  have Hge : B.length ≤ hitCount (allowed.map opp) B := by
    apply nodup_subset_length
    · exact hB
    · intro b hb
      apply List.mem_filter.mpr
      constructor
      · apply List.mem_map.mpr
        refine ⟨opp b, ?_, hinv b⟩
        apply List.mem_filter.mpr
        refine ⟨hmap b (hsub b hb), ?_⟩
        simpa [List.contains_iff_mem] using hpair b hb
      · exact List.contains_iff_mem.mpr hb
  change hitCount (allowed.map opp) B = B.length
  omega

theorem anti_sumCount_bridge (opp : Nat → Nat) (B allowed : List Nat)
    (g : Nat → Int) (f : Nat → Int)
    (H : ∀ a ∈ allowed, f a = g (addOne B (opp a)).length) :
    sumCount f id allowed = sumUpdated g B (allowed.map opp) := by
  induction allowed with
  | nil => rfl
  | cons a as ih =>
    simp only [sumCount,id_eq,List.map_cons,sumUpdated]
    rw [H a (by simp), ih (fun b hb => H b (List.mem_cons_of_mem a hb))]
    unfold addOne
    split <;> rfl

theorem antipodal_cover_count (h : Nat) (pal vs B : List Nat) (opp : Nat → Nat)
    (hpal : pal.Nodup) (hplen : pal.length=2*h) (hvs : vs.Nodup)
    (hB : B.Nodup) (hsub : ∀ b ∈ B, b ∈ pal)
    (hinv : ∀ x, opp (opp x)=x) (hfix : ∀ x, opp x ≠ x)
    (hmap : ∀ x ∈ pal, opp x ∈ pal) (hpair : pairFree opp B) :
    (coverCount pal vs (fun _ a => B.contains a) (fun _ _ a b => opp a == b):Int) =
      potential h vs.length B.length := by
  have hsym : ∀ v w a b : Nat, (opp a == b) = (opp b == a) := by
    intro v w a b
    apply Bool.eq_iff_iff.mpr
    simp only [beq_iff_eq]
    constructor <;> intro he
    all_goals
      have H := congrArg opp he
      simpa [hinv] using H.symm
  induction vs generalizing B with
  | nil => simp [coverCount,count,valid,potential]
  | cons v vs ih =>
    have Hnd := List.nodup_cons.mp hvs
    rw [cover_branch pal vs _ _ hsym v Hnd.1,tsum_filter_blocked]
    let allowed := pal.filter (fun a => !B.contains a)
    let f := fun a : Nat => coverCount pal vs (addBlocked (fun _ x => B.contains x)
      (fun _ _ x y => opp x == y) v a) (fun _ _ x y => opp x == y)
    change (CoverCount.tsum allowed f:Int) = _
    rw [show (CoverCount.tsum allowed f:Int) = sumCount (fun a => (f a:Int)) id allowed by
      exact int_tsum_eq_sumCount allowed f id]
    have Hchild : ∀ a ∈ allowed, (f a:Int) = potential h vs.length (addOne B (opp a)).length := by
      intro a ha
      have hap : a ∈ pal := (List.mem_filter.mp ha).1
      have hanb : a ∉ B := by
        have HH := (List.mem_filter.mp ha).2
        simpa [List.contains_iff_mem] using HH
      have Hopp := hmap a hap
      have HnewND : (addOne B (opp a)).Nodup := by
        unfold addOne
        split
        · exact hB
        · exact List.nodup_cons.mpr ⟨by simpa [List.contains_iff_mem] using ‹¬B.contains (opp a) = true›,hB⟩
      have HnewSub : ∀ b ∈ addOne B (opp a), b ∈ pal := by
        unfold addOne
        split
        · exact hsub
        · intro b hb
          rcases List.mem_cons.mp hb with hb|hb
          · simpa [hb] using Hopp
          · exact hsub b hb
      have HnewPair := addOne_pairFree opp B a hinv hfix hpair hanb
      have H := ih (addOne B (opp a)) Hnd.2 HnewND HnewSub HnewPair
      have HE : addBlocked (fun _ x => B.contains x) (fun _ _ x y => opp x == y) v a =
          (fun _ x => (addOne B (opp a)).contains x) := by
        funext w x
        exact (addOne_contains B (opp a) x).symm
      unfold f
      rw [HE]
      exact H
    rw [anti_sumCount_bridge opp B allowed (potential h vs.length) _ Hchild,
      sumUpdated_identity,List.length_map]
    have Hhit := antipodal_hits_exact pal B opp hpal hB hsub hinv hmap hpair
    change hitCount (allowed.map opp) B = B.length at Hhit
    rw [Hhit]
    have Hlen := filter_complement_length (fun a => B.contains a) pal
    change (pal.filter (fun a => B.contains a)).length + allowed.length = pal.length at Hlen
    have HBfilter : (pal.filter (fun a => B.contains a)).length = B.length := by
      apply Nat.le_antisymm
      · exact hitCount_le pal B hpal
      · apply nodup_subset_length
        · exact hB
        · intro b hb
          exact List.mem_filter.mpr ⟨hsub b hb,List.contains_iff_mem.mpr hb⟩
    rw [HBfilter,hplen] at Hlen
    have HhitLe : hitCount (allowed.map opp) B ≤ allowed.length := by
      unfold hitCount
      have H := List.length_filter_le (fun a => B.contains a) (allowed.map opp)
      simpa using H
    rw [Hhit] at HhitLe
    have Hd : B.length ≤ h := by omega
    have HlenInt : (allowed.length:Int) = 2*(h:Int)-(B.length:Int) := by omega
    rw [HlenInt,List.length_cons,potential_step h vs.length B.length Hd]
    simp only [Int.sub_mul,Int.mul_assoc]
    omega

theorem antipodal_cover_initial (h : Nat) (pal vs : List Nat) (opp : Nat → Nat)
    (hpal : pal.Nodup) (hplen : pal.length=2*h) (hvs : vs.Nodup)
    (hinv : ∀ x, opp (opp x)=x) (hfix : ∀ x, opp x ≠ x)
    (hmap : ∀ x ∈ pal, opp x ∈ pal) :
    (coverCount pal vs (fun _ _ => false) (fun _ _ a b => opp a == b):Int) =
      potential h vs.length 0 := by
  exact antipodal_cover_count h pal vs [] opp hpal hplen hvs (by simp) (by simp)
    hinv hfix hmap (by simp [pairFree])

end DualDP

namespace Antipodal
def opposite (a : Nat) : Nat := if a % 2 = 0 then a+1 else a-1
theorem opposite_involution (a : Nat) : opposite (opposite a) = a := by
  unfold opposite
  split
  next h =>
    have H : (a+1)%2 ≠ 0 := by omega
    simp [H]
  next h =>
    have H : (a-1)%2 = 0 := by omega
    have H' : 0 < a := by omega
    simp [H]
    omega
theorem opposite_injective (a b : Nat) (h : opposite a = opposite b) : a = b := by
  have H := congrArg opposite h
  simpa only [opposite_involution] using H
theorem opposite_no_fix (a : Nat) : opposite a ≠ a := by
  unfold opposite
  split <;> omega
theorem opposite_range (h a : Nat) (ha : a < 2*h) : opposite a < 2*h := by
  unfold opposite
  split <;> omega
theorem opposite_mem (h a : Nat) (ha : a ∈ List.range (2*h)) : opposite a ∈ List.range (2*h) := by
  exact List.mem_range.mpr (opposite_range h a (List.mem_range.mp ha))
theorem opposite_beq_symm (a b : Nat) : (opposite a == b) = (opposite b == a) := by
  apply Bool.eq_iff_iff.mpr
  simp only [beq_iff_eq]
  constructor <;> intro H
  · have H' := congrArg opposite H
    simpa only [opposite_involution] using H'.symm
  · have H' := congrArg opposite H
    simpa only [opposite_involution] using H'.symm
end Antipodal


namespace DualDP

/-- Actual all-negative full cover on 2h labels, with consecutive opposite pairs. -/
def antipodalFullCover (h : Nat) : ConcreteCover h where
  pal := List.range (2*h)
  pal_nd := List.nodup_range
  pal_len := List.length_range
  matchLabel := fun _ _ => _root_.Antipodal.opposite
  injective := by intro v w _ a b hab; exact _root_.Antipodal.opposite_injective a b hab
  mapsPalette := by intro v w a _ ha; exact _root_.Antipodal.opposite_mem h a ha
  symmetric := by intro v w a b; exact _root_.Antipodal.opposite_beq_symm a b

theorem antipodal_attains (h : Nat) (vs : List Nat) (hnd : vs.Nodup) :
    (CoverCount.coverCount (antipodalFullCover h).pal vs (fun _ _ => false)
      (antipodalFullCover h).bad:Int) = potential h vs.length 0 := by
  exact antipodal_cover_initial h (List.range (2*h)) vs _root_.Antipodal.opposite
    List.nodup_range List.length_range hnd _root_.Antipodal.opposite_involution
    _root_.Antipodal.opposite_no_fix (_root_.Antipodal.opposite_mem h)

/-- The full all-even-palette extremality theorem: for any complete graph
    whose vertices are enumerated without repetitions, every full cover with
    2h labels per vertex has at most as many proper colorings as the
    all-negative (opposite-label) cover. The bound is attained by that cover. -/
theorem even_palette_extremal (h : Nat) (C : ConcreteCover h) (vs : List Nat)
    (hnd : vs.Nodup) (hn : 1 ≤ vs.length) :
    CoverCount.coverCount C.pal vs (fun _ _ => false) C.bad ≤
      CoverCount.coverCount (antipodalFullCover h).pal vs (fun _ _ => false)
        (antipodalFullCover h).bad := by
  have H := concrete_no_forbidden_upper C vs hnd hn
  rw [← antipodal_attains h vs hnd] at H
  exact Int.ofNat_le.mp H

end DualDP

#print axioms DualDP.extension_model_bound
#print axioms CoverCount.cover_perm
#print axioms CoverCount.cover_branch
#print axioms DualDP.concrete_cover_upper
#print axioms DualDP.concrete_no_forbidden_upper
#print axioms DualDP.antipodal_hits_exact
#print axioms DualDP.antipodal_cover_count
#print axioms Antipodal.opposite_involution
#print axioms Antipodal.opposite_mem
#print axioms DualDP.antipodal_attains
#print axioms DualDP.even_palette_extremal

namespace DualDP

/-- Finite full cover data: only palette labels and genuine edges are constrained.
    Labels outside the common palette and diagonal pairs are irrelevant. -/
structure FinitePaletteCover (h : Nat) where
  pal : List Nat
  pal_nd : pal.Nodup
  pal_len : pal.length = 2*h
  matchLabel : Nat → Nat → Nat → Nat
  injective : ∀ v w, v ≠ w → ∀ a b, a ∈ pal → b ∈ pal →
    matchLabel v w a = matchLabel v w b → a = b
  mapsPalette : ∀ v w a, v ≠ w → a ∈ pal → matchLabel v w a ∈ pal
  symmetric : ∀ v w a b, v ≠ w → a ∈ pal → b ∈ pal →
    (matchLabel v w a == b) = (matchLabel w v b == a)

def FinitePaletteCover.extendLabel {h} (C : FinitePaletteCover h) (v w a : Nat) : Nat :=
  if v=w then a else if a ∈ C.pal then C.matchLabel v w a else a

def FinitePaletteCover.toConcrete {h} (C : FinitePaletteCover h) : ConcreteCover h where
  pal := C.pal
  pal_nd := C.pal_nd
  pal_len := C.pal_len
  matchLabel := C.extendLabel
  injective := by
    intro v w hv a b he
    unfold FinitePaletteCover.extendLabel at he
    simp only [if_neg hv] at he
    by_cases ha : a ∈ C.pal <;> by_cases hb : b ∈ C.pal
    · exact C.injective v w hv a b ha hb (by simpa [ha,hb] using he)
    · have H := C.mapsPalette v w a hv ha
      have H' : C.matchLabel v w a = b := by simpa [ha,hb] using he
      exact False.elim (hb (H' ▸ H))
    · have H := C.mapsPalette v w b hv hb
      have H' : a = C.matchLabel v w b := by simpa [ha,hb] using he
      exact False.elim (ha (H'.symm ▸ H))
    · simpa [ha,hb] using he
  mapsPalette := by
    intro v w a hv ha
    simp only [FinitePaletteCover.extendLabel,if_neg hv,if_pos ha]
    exact C.mapsPalette v w a hv ha
  symmetric := by
    intro v w a b
    by_cases hv : v=w
    · subst w
      simp only [FinitePaletteCover.extendLabel,if_pos rfl]
      apply Bool.eq_iff_iff.mpr
      simp only [beq_iff_eq]
      exact ⟨Eq.symm,Eq.symm⟩
    · have hw : w ≠ v := Ne.symm hv
      unfold FinitePaletteCover.extendLabel
      simp only [if_neg hv,if_neg hw]
      by_cases ha : a ∈ C.pal <;> by_cases hb : b ∈ C.pal
      · simp only [if_pos ha,if_pos hb]
        exact C.symmetric v w a b hv ha hb
      · simp only [if_pos ha,if_neg hb]
        have H : C.matchLabel v w a ≠ b := by
          intro he; exact hb (he ▸ C.mapsPalette v w a hv ha)
        have H' : b ≠ a := by intro he; exact hb (he.symm ▸ ha)
        apply Bool.eq_iff_iff.mpr
        simp only [beq_iff_eq]
        exact ⟨fun he => False.elim (H he), fun he => False.elim (H' he)⟩
      · simp only [if_neg ha,if_pos hb]
        have H : C.matchLabel w v b ≠ a := by
          intro he; exact ha (he ▸ C.mapsPalette w v b hw hb)
        have H' : a ≠ b := by intro he; exact ha (he.symm ▸ hb)
        apply Bool.eq_iff_iff.mpr
        simp only [beq_iff_eq]
        exact ⟨fun he => False.elim (H' he), fun he => False.elim (H he)⟩
      · simp only [if_neg ha,if_neg hb]
        apply Bool.eq_iff_iff.mpr
        simp only [beq_iff_eq]
        exact ⟨Eq.symm,Eq.symm⟩

theorem finite_extension_agrees {h} (C : FinitePaletteCover h) (v w a : Nat)
    (hvw : v ≠ w) (ha : a ∈ C.pal) :
    C.toConcrete.matchLabel v w a = C.matchLabel v w a := by
  simp [FinitePaletteCover.toConcrete,FinitePaletteCover.extendLabel,hvw,ha]

end DualDP
#print axioms DualDP.FinitePaletteCover.toConcrete
#print axioms DualDP.finite_extension_agrees


namespace CoverCount
theorem count_congr_on_palette (pal vs : List Nat) (P Q : (Nat → Nat) → Bool)
    (f : Nat → Nat)
    (H : ∀ g : Nat → Nat, (∀ v ∈ vs, g v ∈ pal) →
      (∀ v, v ∉ vs → g v = f v) → P g = Q g) :
    count pal P vs f = count pal Q vs f := by
  induction vs generalizing f with
  | nil =>
    simp only [count]
    rw [H f (by simp) (by simp)]
  | cons v vs ih =>
    simp only [count,tsum]
    congr 1
    apply List.map_congr_left
    intro a ha
    apply ih
    intro g Hg Hout
    apply H g
    · intro w hw
      rcases List.mem_cons.mp hw with he|hm
      · subst w
        by_cases hv : v ∈ vs
        · exact Hg v hv
        · rw [Hout v hv]
          simpa [upd] using ha
      · exact Hg w hm
    · intro w hw
      have hne : w ≠ v := by intro he; apply hw; simp [he]
      have hout : w ∉ vs := by intro hm; apply hw; simp [hm]
      rw [Hout w hout]
      simp [upd,hne]
end CoverCount

namespace DualDP
theorem finite_cover_count_agrees {h} (C : FinitePaletteCover h)
    (vs : List Nat) (B : Nat → Nat → Bool) :
    CoverCount.coverCount C.pal vs B (fun v w a b => C.matchLabel v w a == b) =
      CoverCount.coverCount C.toConcrete.pal vs B C.toConcrete.bad := by
  unfold CoverCount.coverCount
  change CoverCount.count C.pal (CoverCount.valid B (fun v w a b => C.matchLabel v w a == b) vs) vs (fun _ => 0)
    = CoverCount.count C.pal (CoverCount.valid B C.toConcrete.bad vs) vs (fun _ => 0)
  apply CoverCount.count_congr_on_palette
  intro g Hpal _
  apply Bool.eq_iff_iff.mpr
  simp only [CoverCount.valid,List.all_eq_true,Bool.and_eq_true]
  constructor <;> intro H v hv
  all_goals
    refine ⟨(H v hv).1,?_⟩
    intro w hw
    by_cases he : v=w
    · simp [he]
    · have Heq := finite_extension_agrees C v w (g v) he (Hpal v hv)
      unfold ConcreteCover.bad at *
      simpa [he,Heq] using (H v hv).2 w hw

theorem finite_palette_extremal {h} (C : FinitePaletteCover h) (vs : List Nat)
    (hnd : vs.Nodup) (hn : 1 ≤ vs.length) :
    CoverCount.coverCount C.pal vs (fun _ _ => false) (fun v w a b => C.matchLabel v w a == b) ≤
      CoverCount.coverCount (antipodalFullCover h).pal vs (fun _ _ => false)
        (antipodalFullCover h).bad := by
  rw [finite_cover_count_agrees]
  exact even_palette_extremal h C.toConcrete vs hnd hn
end DualDP
#print axioms CoverCount.count_congr_on_palette
#print axioms DualDP.finite_cover_count_agrees
#print axioms DualDP.finite_palette_extremal

