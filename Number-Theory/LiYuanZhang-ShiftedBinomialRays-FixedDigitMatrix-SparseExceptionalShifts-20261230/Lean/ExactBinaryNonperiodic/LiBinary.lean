import Nonzero
import Mathlib.Data.Int.Basic
import Mathlib.Algebra.Order.Ring.Int
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity

namespace LiBinary
noncomputable section

inductive Rep : ℤ→Prop
  | zero : Rep 0
  | dbl {y : ℤ} : Rep y→Rep (2*y)
  | plus {y : ℤ} : Rep y→Rep (4+2*y)
  | minus {y : ℤ} : Rep y→Rep (-3+2*y)

def negBranch (k : ℕ) : ℤ := 3-2*(2:ℤ)^k
def posBranch (k : ℕ) : ℤ := 3+3*(2:ℤ)^k
def Bad (x : ℤ) := x=2 ∨ x=3 ∨ (∃ k : ℕ,x=negBranch k) ∨ ∃ k : ℕ,x=posBranch k

theorem neg_le (k : ℕ) : negBranch k≤1 := by
  have hp : (1:ℤ)≤2^k := Int.add_one_le_iff.mpr (pow_pos (by norm_num : (0:ℤ)<2) k)
  unfold negBranch
  linarith

theorem pos_ge (k : ℕ) : 6≤posBranch k := by
  have hp : (1:ℤ)≤2^k := Int.add_one_le_iff.mpr (pow_pos (by norm_num : (0:ℤ)<2) k)
  unfold posBranch
  linarith

theorem neg_odd (k : ℕ) : negBranch k%2=1 := by unfold negBranch; omega

theorem bad_zero : ¬Bad 0 := by
  rintro (h|h|⟨k,h⟩|⟨k,h⟩)
  · omega
  · omega
  · have ho := neg_odd k; omega
  · have hp := pos_ge k; omega

theorem bad_one : Bad 1 := Or.inr (Or.inr (Or.inl ⟨0,by decide⟩))
theorem bad_neg_one : Bad (-1) := Or.inr (Or.inr (Or.inl ⟨1,by decide⟩))
theorem bad_two : Bad 2 := Or.inl rfl
theorem bad_three : Bad 3 := Or.inr (Or.inl rfl)
theorem bad_six : Bad 6 := Or.inr (Or.inr (Or.inr ⟨0,by decide⟩))

theorem bad_odd_forward {y : ℤ} (h : Bad y) : Bad (-3+2*y) := by
  rcases h with h|h|⟨k,h⟩|⟨k,h⟩
  · subst y; exact bad_one
  · subst y; exact bad_three
  · refine Or.inr (Or.inr (Or.inl ⟨k+1,?_⟩))
    rw [h]
    unfold negBranch
    rw [pow_succ]
    ring
  · refine Or.inr (Or.inr (Or.inr ⟨k+1,?_⟩))
    rw [h]
    unfold posBranch
    rw [pow_succ]
    ring

theorem bad_odd_back {y : ℤ} (h : Bad (-3+2*y)) : Bad y := by
  rcases h with h|h|⟨k,h⟩|⟨k,h⟩
  · omega
  · have : y=3 := by omega
    exact this ▸ bad_three
  · cases k with
    | zero =>
      norm_num [negBranch] at h
      have : y=2 := by omega
      exact this ▸ bad_two
    | succ k =>
      refine Or.inr (Or.inr (Or.inl ⟨k,?_⟩))
      unfold negBranch at h ⊢
      rw [pow_succ] at h
      linarith
  · cases k with
    | zero => norm_num [posBranch] at h; omega
    | succ k =>
      refine Or.inr (Or.inr (Or.inr ⟨k,?_⟩))
      unfold posBranch at h ⊢
      rw [pow_succ] at h
      linarith

theorem bad_even_iff (x : ℤ) (hx : x%2=0) : Bad x ↔ x=2 ∨ x=6 := by
  constructor
  · rintro (h|h|⟨k,h⟩|⟨k,h⟩)
    · exact Or.inl h
    · omega
    · have ho := neg_odd k; omega
    · cases k with
      | zero => right; simpa [posBranch] using h
      | succ k =>
        unfold posBranch at h
        rw [pow_succ] at h
        omega
  · rintro (rfl|rfl)
    · exact bad_two
    · exact bad_six

theorem bad_dbl_back {y : ℤ} (h : Bad (2*y)) : Bad y := by
  rcases (bad_even_iff (2*y) (by omega)).mp h with h|h
  · have : y=1 := by omega
    exact this ▸ bad_one
  · have : y=3 := by omega
    exact this ▸ bad_three

theorem bad_plus_back {y : ℤ} (h : Bad (4+2*y)) : Bad y := by
  rcases (bad_even_iff (4+2*y) (by omega)).mp h with h|h
  · have : y= -1 := by omega
    exact this ▸ bad_neg_one
  · have : y=1 := by omega
    exact this ▸ bad_one

theorem bad_rep_disjoint (x : ℤ) (hr : Rep x) : ¬Bad x := by
  induction hr with
  | zero => exact bad_zero
  | dbl h ih => exact fun hb=>ih (bad_dbl_back hb)
  | plus h ih => exact fun hb=>ih (bad_plus_back hb)
  | minus h ih => exact fun hb=>ih (bad_odd_back hb)

theorem bad_ge_four {x : ℤ} (hx : 4≤x) (h : Bad x) : 6≤x ∧ x%3=0 := by
  rcases h with h|h|⟨k,h⟩|⟨k,h⟩
  · omega
  · omega
  · have hl := neg_le k; omega
  · rw [h]
    exact ⟨pos_ge k,by unfold posBranch; omega⟩

theorem bad_le_neg_one {x : ℤ} (hx : x≤ -1) (h : Bad x) : x%4=3 := by
  rcases h with h|h|⟨k,h⟩|⟨k,h⟩
  · omega
  · omega
  · cases k with
    | zero => norm_num [negBranch] at h; omega
    | succ k =>
      unfold negBranch at h
      rw [pow_succ] at h
      have he : x=3-4*(2:ℤ)^k := by linarith
      omega
  · have hg := pos_ge k; omega

theorem bad_pair {y : ℤ} (hy : Bad y) (hz : Bad (y-2)) : y=1 ∨ y=3 := by
  have hhi : y<4 := by
    by_contra! h
    have h1 := bad_ge_four h hy
    have h2 := bad_ge_four (show 4≤y-2 by omega) hz
    omega
  have hlo : -1<y := by
    by_contra! h
    have h1 := bad_le_neg_one h hy
    have h2 := bad_le_neg_one (show y-2≤ -1 by omega) hz
    omega
  by_cases h0 : y=0
  · subst y; exact False.elim (bad_zero hy)
  · by_cases h2 : y=2
    · subst y; exact False.elim (bad_zero (by simpa using hz))
    · omega

theorem rep_core (x : ℤ) (hx : -4≤x ∧ x≤4) (hn : ¬Bad x) : Rep x := by
  have h1 : x≠1 := fun he=>hn (he.symm ▸ bad_one)
  have h2 : x≠2 := fun he=>hn (he.symm ▸ bad_two)
  have h3 : x≠3 := fun he=>hn (he.symm ▸ bad_three)
  have h4 : x≠ -1 := fun he=>hn (he.symm ▸ bad_neg_one)
  have he : x= -4 ∨ x= -3 ∨ x= -2 ∨ x=0 ∨ x=4 := by omega
  have hr3 : Rep (-3) := by simpa using Rep.minus Rep.zero
  have hr2 : Rep (-2) := by simpa using Rep.plus hr3
  rcases he with rfl|rfl|rfl|rfl|rfl
  · simpa using Rep.dbl hr2
  · exact hr3
  · exact hr2
  · exact Rep.zero
  · simpa using Rep.plus Rep.zero

theorem not_bad_rep (x : ℤ) (hn : ¬Bad x) : Rep x := by
  induction x using (measure Int.natAbs).wf.induction with
  | h x ih =>
    by_cases hcore : -4≤x ∧ x≤4
    · exact rep_core x hcore hn
    · by_cases hpar : x%2=0
      · let y := x/2
        let z := (x-4)/2
        have hy : x=2*y := by dsimp [y]; omega
        have hz : x=4+2*z := by dsimp [z]; omega
        have hylt : y.natAbs<x.natAbs := by dsimp [y]; omega
        have hzlt : z.natAbs<x.natAbs := by dsimp [z]; omega
        by_cases hby : Bad y
        · have hnbz : ¬Bad z := by
            intro hbz
            have he : z=y-2 := by omega
            rw [he] at hbz
            rcases bad_pair hby hbz with h|h
            · have hx : x=2 := by omega
              exact hn (hx.symm ▸ bad_two)
            · have hx : x=6 := by omega
              exact hn (hx.symm ▸ bad_six)
          exact hz ▸ Rep.plus (ih z hzlt hnbz)
        · exact hy ▸ Rep.dbl (ih y hylt hby)
      · let y := (x+3)/2
        have hy : x= -3+2*y := by dsimp [y]; omega
        have hylt : y.natAbs<x.natAbs := by dsimp [y]; omega
        have hnb : ¬Bad y := by intro hb; exact hn (hy.symm ▸ bad_odd_forward hb)
        exact hy ▸ Rep.minus (ih y hylt hnb)

theorem exact_bad_iff (x : ℤ) : ¬Rep x ↔ Bad x := by
  constructor
  · intro h
    by_contra hn
    exact h (not_bad_rep x hn)
  · intro h hr
    exact bad_rep_disjoint x hr h

open SignedRayFormal SignedRayShiftFormal
local instance : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩

theorem exact_explicit_Bad (x : ℤ) :
    Bad x ↔ x=2 ∨ x=3 ∨ (∃ j : ℕ, 1≤j ∧ x=3-(2:ℤ)^j) ∨
      ∃ j : ℕ, x=3+3*(2:ℤ)^j := by
  constructor
  · rintro (h|h|⟨k,h⟩|⟨k,h⟩)
    · exact Or.inl h
    · exact Or.inr (Or.inl h)
    · refine Or.inr (Or.inr (Or.inl ⟨k+1,by omega,?_⟩))
      rw [h,negBranch,pow_succ]
      ring
    · exact Or.inr (Or.inr (Or.inr ⟨k,h⟩))
  · rintro (h|h|⟨j,hj,h⟩|⟨j,h⟩)
    · exact Or.inl h
    · exact Or.inr (Or.inl h)
    · obtain ⟨k,rfl⟩ : ∃ k : ℕ,j=k+1 := ⟨j-1,by omega⟩
      refine Or.inr (Or.inr (Or.inl ⟨k,?_⟩))
      rw [h,negBranch,pow_succ]
      ring
    · exact Or.inr (Or.inr (Or.inr ⟨j,h⟩))

theorem rep_to_cf {x : ℤ} (hx : Rep x) :
    ∃ K L : ℕ, CarryFree 2 K L ∧ 4*(K:ℤ)-3*(L:ℤ)=x := by
  induction hx with
  | zero => exact ⟨0,0,CarryFree.zero,by norm_num⟩
  | @dbl y _ ih =>
    obtain ⟨K,L,hc,he⟩ := ih
    exact ⟨2*K,2*L,by simpa using CarryFree.step (p:=2) 0 0 (by decide) hc,by push_cast; linarith⟩
  | @plus y _ ih =>
    obtain ⟨K,L,hc,he⟩ := ih
    exact ⟨1+2*K,2*L,by simpa using CarryFree.step (p:=2) 1 0 (by decide) hc,by push_cast; linarith⟩
  | @minus y _ ih =>
    obtain ⟨K,L,hc,he⟩ := ih
    exact ⟨2*K,1+2*L,by simpa using CarryFree.step (p:=2) 0 1 (by decide) hc,by push_cast; linarith⟩

theorem cf_to_rep {K L : ℕ} (hc : CarryFree 2 K L) : Rep (4*(K:ℤ)-3*(L:ℤ)) := by
  induction hc with
  | zero => simpa using Rep.zero
  | @step K L i j hij hc ih =>
    have h : (i=0 ∧ j=0)∨(i=1 ∧ j=0)∨(i=0 ∧ j=1) := by omega
    rcases h with ⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩
    · have he : (4*((0+2*K:ℕ):ℤ)-3*((0+2*L:ℕ):ℤ))=2*(4*(K:ℤ)-3*(L:ℤ)) := by push_cast; ring
      rw [he]; exact Rep.dbl ih
    · have he : (4*((1+2*K:ℕ):ℤ)-3*((0+2*L:ℕ):ℤ))=4+2*(4*(K:ℤ)-3*(L:ℤ)) := by push_cast; ring
      rw [he]; exact Rep.plus ih
    · have he : (4*((0+2*K:ℕ):ℤ)-3*((1+2*L:ℕ):ℤ))= -3+2*(4*(K:ℤ)-3*(L:ℤ)) := by push_cast; ring
      rw [he]; exact Rep.minus ih

theorem rep_iff_cf (x : ℤ) : Rep x ↔ ∃ K L : ℕ, CarryFree 2 K L ∧ 4*(K:ℤ)-3*(L:ℤ)=x := by
  constructor
  · exact rep_to_cf
  · rintro ⟨K,L,hcf,rfl⟩
    exact cf_to_rep hcf

theorem binary_choose_cf (K L : ℕ) (h : ((K+L).choose K:ZMod 2)≠0) :
    CarryFree 2 K L := by
  generalize hsum : K+L=n
  induction n using Nat.strong_induction_on generalizing K L with
  | h n ih =>
    by_cases hz : n=0
    · have hK : K=0 := by omega
      have hL : L=0 := by omega
      subst K; subst L; exact CarryFree.zero
    · let i := K%2
      let j := L%2
      let k := K/2
      let l := L/2
      have hi : i<2 := Nat.mod_lt _ (by decide)
      have hj : j<2 := Nat.mod_lt _ (by decide)
      have hK : K=i+2*k := by dsimp [i,k]; omega
      have hL : L=j+2*l := by dsimp [j,l]; omega
      have he := (ZMod.intCast_eq_intCast_iff _ _ 2).mpr
        (Choose.choose_modEq_choose_mod_mul_choose_div (p:=2) (n:=K+L) (k:=K))
      push_cast at he
      have hij : i+j<2 := by
        by_contra! hbad
        have hi1 : i=1 := by omega
        have hj1 : j=1 := by omega
        have hmod : (K+L)%2=0 := by omega
        have hmodK : K%2=1 := hi1
        rw [hmod,hmodK] at he
        have hz' : ((0:ℕ).choose 1:ZMod 2)=0 := by decide
        rw [hz',zero_mul] at he
        exact h he
      have hhigh : (K+L)/2=k+l := by omega
      have hlow : (K+L)%2=i+j := by omega
      have hmodK : K%2=i := rfl
      have hdivK : K/2=k := rfl
      rw [hhigh,hlow,hmodK,hdivK] at he
      have hprod : ((i+j).choose i:ZMod 2)*((k+l).choose k:ZMod 2)≠0 := by rwa [←he]
      have hsmall : k+l<n := by omega
      have hc := ih (k+l) hsmall k l (right_ne_zero_of_mul hprod) rfl
      rw [hK,hL]
      exact CarryFree.step i j hij hc

theorem binary_choose_cf_iff (K L : ℕ) :
    ((K+L).choose K:ZMod 2)≠0 ↔ CarryFree 2 K L :=
  ⟨binary_choose_cf K L,carryfree_choose_nonzero 2⟩

theorem explicit_block_cf : CarryFree 2 3 4 := by
  have h1 : CarryFree 2 0 1 := by simpa using CarryFree.step (p:=2) 0 1 (by decide) CarryFree.zero
  have h2 : CarryFree 2 1 2 := by simpa using CarryFree.step (p:=2) 1 0 (by decide) h1
  simpa using CarryFree.step (p:=2) 1 0 (by decide) h2

theorem rep_nonzero_shift (c d : ℤ) (hr : Rep (7*d-3*c)) (N : ℕ) :
    ∃ n : ℤ, (N:ℤ)≤n ∧ ∃ K T : ℕ,K≤T ∧ (K:ℤ)=3*n+d ∧ (T:ℤ)=7*n+c ∧
      (T.choose K:ZMod 2)≠0 := by
  obtain ⟨K,L,hcf,he⟩ := rep_to_cf hr
  obtain ⟨n,hK,hL,hT⟩ := integer_shift_from_solution 7 3 4 K L (by decide) (by decide) (by decide) c d he
  obtain ⟨M,hM⟩ := carry_append 2 (by decide) hcf explicit_block_cf
  let m := M+((N:ℤ)-n).toNat+1
  have hm : M≤m := by dsimp [m]; omega
  have hpow : ((m:ℤ)+1)≤(2:ℤ)^m := by exact_mod_cast pow_lower 2 (by decide) m
  have hm2 : (N:ℤ)-n≤(m:ℤ) := by dsimp [m]; omega
  have hn : (N:ℤ)≤n+(2:ℤ)^m := by omega
  let K' := K+2^m*3
  let L' := L+2^m*4
  have hcf' : CarryFree 2 K' L' := hM m hm
  refine ⟨n+(2:ℤ)^m,hn,K',K'+L',by omega,?_,?_,carryfree_choose_nonzero 2 hcf'⟩
  · dsimp [K']
    norm_num at hK ⊢
    linarith
  · dsimp [K',L']
    norm_num at hT ⊢
    linarith

def ProperValue (c d n : ℤ) (K T : ℕ) :=
  K≤T ∧ (K:ℤ)=3*n+d ∧ (T:ℤ)=7*n+c

theorem any_nonzero_shift_rep (c d n : ℤ) (K T : ℕ)
    (hp : ProperValue c d n K T) (hn : (T.choose K:ZMod 2)≠0) :
    Rep (7*d-3*c) := by
  let L := T-K
  have hT : T=K+L := by dsimp [L]; have h := hp.1; omega
  have hc : CarryFree 2 K L := binary_choose_cf K L (by rwa [←hT])
  have hr := cf_to_rep hc
  have hL : (L:ℤ)=(T:ℤ)-K := by dsimp [L]; exact Int.ofNat_sub hp.1
  have he : 4*(K:ℤ)-3*(L:ℤ)=7*d-3*c := by
    rw [hL,hp.2.1,hp.2.2]
    ring
  rwa [he] at hr

def EventuallyZero (c d : ℤ) :=
  ∃ N : ℕ, ∀ n : ℤ, (N:ℤ)≤n→∀ K T : ℕ, ProperValue c d n K T→(T.choose K:ZMod 2)=0

/-- Exact all-integer-shift answer to the source example. -/
theorem eventual_zero_iff (c d : ℤ) :
    EventuallyZero c d ↔ Bad (7*d-3*c) := by
  constructor
  · rintro ⟨N,hN⟩
    by_contra hn
    obtain ⟨n,hn',K,T,hKT,hK,hT,hNZ⟩ := rep_nonzero_shift c d (not_bad_rep _ hn) N
    exact hNZ (hN n hn' K T ⟨hKT,hK,hT⟩)
  · intro hb
    refine ⟨0,?_⟩
    intro n _ K T hp
    by_contra hn
    exact bad_rep_disjoint _ (any_nonzero_shift_rep c d n K T hp hn) hb

theorem all_exceptional_shifts (c d : ℤ) :
    EventuallyZero c d ↔
      (7*d-3*c=2 ∨ 7*d-3*c=3 ∨
        (∃ j : ℕ,1≤j ∧ 7*d-3*c=3-(2:ℤ)^j) ∨
        ∃ j : ℕ,7*d-3*c=3+3*(2:ℤ)^j) :=
  (eventual_zero_iff c d).trans (exact_explicit_Bad _)

theorem posBranch_strict (j k : ℕ) (h : j<k) : posBranch j<posBranch k := by
  have hpow : (2:ℤ)^j<(2:ℤ)^k := by
    exact_mod_cast (Nat.pow_lt_pow_right (by decide : 1<2) h)
  unfold posBranch
  linarith

theorem pos_gap (j : ℕ) (x : ℤ) (h1 : posBranch j<x) (h2 : x<posBranch (j+1)) : ¬Bad x := by
  intro hb
  have h6 := pos_ge j
  rcases hb with h|h|⟨k,h⟩|⟨k,h⟩
  · omega
  · omega
  · have hl := neg_le k; omega
  · by_cases hle : k≤j
    · have hh : posBranch k≤posBranch j := by
        rcases eq_or_lt_of_le hle with rfl|hh
        · exact le_rfl
        · exact (posBranch_strict k j hh).le
      omega
    · have hge : j+1≤k := by omega
      have hh : posBranch (j+1)≤posBranch k := by
        rcases eq_or_lt_of_le hge with he|he
        · rw [he]
        · exact (posBranch_strict _ _ he).le
      omega

theorem posBranch_large (j : ℕ) : (j:ℤ)+1≤posBranch j := by
  have hpow : ((j:ℤ)+1)≤(2:ℤ)^j := by exact_mod_cast pow_lower 2 (by decide) j
  unfold posBranch
  linarith

theorem posBranch_step (j : ℕ) : posBranch (j+1)-posBranch j=3*(2:ℤ)^j := by
  unfold posBranch
  rw [pow_succ]
  ring

theorem bad_not_eventually_periodic (P N : ℕ) (hP : 0<P) :
    ∃ x : ℤ, (N:ℤ)≤x ∧ Bad x ∧ ¬Bad (x+P) := by
  let j := P+N
  let x := posBranch j
  have hpow : (j:ℤ)+1≤(2:ℤ)^j := by exact_mod_cast pow_lower 2 (by decide) j
  have hx := posBranch_large j
  have hstep := posBranch_step j
  have hxN : (N:ℤ)≤x := by dsimp [x,j] at hx ⊢; omega
  have hgap : x+(P:ℤ)<posBranch (j+1) := by
    change posBranch j+(P:ℤ)<posBranch (j+1)
    have hj : (P:ℤ)≤j := by dsimp [j]; omega
    linarith
  exact ⟨x,hxN,Or.inr (Or.inr (Or.inr ⟨j,rfl⟩)),pos_gap j _ (by dsimp [x]; omega) hgap⟩

theorem posBranch_mod_seven (k : ℕ) : posBranch (3*k+2)%7=1 := by
  have h : ((posBranch (3*k+2):ℤ):ZMod 7)=1 := by
    unfold posBranch
    push_cast
    rw [pow_add,pow_mul]
    have h2 : (2:ZMod 7)^3=1 := by decide
    rw [h2,one_pow]
    decide
  have he : ((posBranch (3*k+2):ℤ):ZMod 7)=((1:ℤ):ZMod 7) := by simpa using h
  have hh := (ZMod.intCast_eq_intCast_iff _ _ 7).mp he
  change posBranch (3*k+2)%7=(1:ℤ)%7 at hh
  simpa using hh

theorem fixed_c_two_not_eventually_periodic (P N : ℕ) (hP : 0<P) :
    ∃ d : ℤ, (N:ℤ)≤d ∧ EventuallyZero 2 d ∧ ¬EventuallyZero 2 (d+P) := by
  let k := 7*P+7*N+6
  let j := 3*k+2
  let z := posBranch j
  let d := (z+6)/7
  have hmod : z%7=1 := posBranch_mod_seven k
  have hdz : 7*d-6=z := by dsimp [d]; omega
  have hz := posBranch_large j
  have hjN : 7*(N:ℤ)≤j := by dsimp [j,k]; omega
  have hdN : (N:ℤ)≤d := by change (j:ℤ)+1≤z at hz; omega
  have hbad : Bad (7*d-3*2) := by
    rw [show (3:ℤ)*2=6 by decide,hdz]
    exact Or.inr (Or.inr (Or.inr ⟨j,rfl⟩))
  have hpow : (j:ℤ)+1≤(2:ℤ)^j := by exact_mod_cast pow_lower 2 (by decide) j
  have hjP : 7*(P:ℤ)≤j := by dsimp [j,k]; omega
  have hzstep := posBranch_step j
  have hgap : z+7*(P:ℤ)<posBranch (j+1) := by
    change posBranch j+7*(P:ℤ)<posBranch (j+1)
    linarith
  have hn : ¬Bad (z+7*(P:ℤ)) := pos_gap j _ (by dsimp [z]; omega) hgap
  refine ⟨d,hdN,(eventual_zero_iff 2 d).mpr hbad,?_⟩
  intro hb
  have hb' := (eventual_zero_iff 2 (d+P)).mp hb
  have he : 7*(d+(P:ℤ))-3*2=z+7*P := by linarith
  exact hn (he ▸ hb')

end
end LiBinary
#print axioms LiBinary.neg_le
#print axioms LiBinary.pos_ge
#print axioms LiBinary.neg_odd
#print axioms LiBinary.bad_zero
#print axioms LiBinary.bad_one
#print axioms LiBinary.bad_neg_one
#print axioms LiBinary.bad_two
#print axioms LiBinary.bad_three
#print axioms LiBinary.bad_six
#print axioms LiBinary.bad_odd_forward
#print axioms LiBinary.bad_odd_back
#print axioms LiBinary.bad_even_iff
#print axioms LiBinary.bad_dbl_back
#print axioms LiBinary.bad_plus_back
#print axioms LiBinary.bad_rep_disjoint
#print axioms LiBinary.bad_ge_four
#print axioms LiBinary.bad_le_neg_one
#print axioms LiBinary.bad_pair
#print axioms LiBinary.rep_core
#print axioms LiBinary.not_bad_rep
#print axioms LiBinary.exact_bad_iff
#print axioms LiBinary.exact_explicit_Bad
#print axioms LiBinary.rep_to_cf
#print axioms LiBinary.cf_to_rep
#print axioms LiBinary.rep_iff_cf
#print axioms LiBinary.binary_choose_cf
#print axioms LiBinary.binary_choose_cf_iff
#print axioms LiBinary.explicit_block_cf
#print axioms LiBinary.rep_nonzero_shift
#print axioms LiBinary.any_nonzero_shift_rep
#print axioms LiBinary.eventual_zero_iff
#print axioms LiBinary.all_exceptional_shifts
#print axioms LiBinary.posBranch_strict
#print axioms LiBinary.pos_gap
#print axioms LiBinary.posBranch_large
#print axioms LiBinary.posBranch_step
#print axioms LiBinary.bad_not_eventually_periodic
#print axioms LiBinary.posBranch_mod_seven
#print axioms LiBinary.fixed_c_two_not_eventually_periodic
