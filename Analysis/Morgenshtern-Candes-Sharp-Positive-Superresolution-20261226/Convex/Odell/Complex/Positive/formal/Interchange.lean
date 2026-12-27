import Compact
import Geometry
import Mathlib.Order.OrderIsoNat
import Mathlib.Order.Filter.Ultrafilter.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp

/-!
Ramsey's theorem for pairs and the signed comparison for ordered families.
-/
open Filter
noncomputable section
namespace OrderedBalls

theorem homogeneous {D : Type} [Finite D] (c : ℕ → ℕ → D) :
    ∃ g : ℕ → ℕ, StrictMono g ∧ ∃ d, ∀ i j, i < j → c (g i) (g j) = d := by
  let U := Ultrafilter.of (atTop : Filter ℕ)
  have row (i : ℕ) : ∃ d, ∀ᶠ j in U, c i j = d := by
    apply (Ultrafilter.eventually_exists_iff (f := U) (P := fun d j => c i j = d)).mp
    exact Eventually.of_forall fun j => ⟨c i j, rfl⟩
  have main : ∃ d, ∀ᶠ i in U, ∀ᶠ j in U, c i j = d := by
    exact (Ultrafilter.eventually_exists_iff (f := U)
      (P := fun d i => ∀ᶠ j in U, c i j = d)).mp (Eventually.of_forall row)
  obtain ⟨d, hd⟩ := main
  have grow (s : Finset ℕ) (hs : ∀ x ∈ s, ∀ᶠ j in U, c x j = d) :
      ∃ y, (∀ᶠ j in U, c y j = d) ∧ ∀ x ∈ s, x < y ∧ c x y = d := by
    have hz : ∀ᶠ y in U, ∀ x ∈ s, x < y ∧ c x y = d := by
      apply (eventually_all_finset s).mpr
      intro i hi
      exact ((eventually_gt_atTop i).filter_mono (Ultrafilter.of_le _)).and (hs i hi)
    exact (hd.and hz).exists
  obtain ⟨g, _, hg⟩ := exists_seq_of_forall_finset_exists
    (fun i => ∀ᶠ j in U, c i j = d) (fun i j => i < j ∧ c i j = d) grow
  exact ⟨g, fun {i j} hij => (hg i j hij).1, d, fun i j hij => (hg i j hij).2⟩

theorem one_class {I : Type} [Uncountable I] (c : I → ℕ × ℕ) :
    ∃ d, {i | c i = d}.Infinite := by
  by_contra h
  have hcount (d : ℕ × ℕ) : {i | c i = d}.Countable :=
    (show {i | c i = d}.Finite from by_contra fun hc => h ⟨d, hc⟩).countable
  have H : (Set.univ : Set I).Countable := by
    apply (Set.countable_iUnion hcount).mono
    exact fun i _ => Set.mem_iUnion.mpr ⟨c i, rfl⟩
  exact not_countable (Set.countable_univ_iff.mp H)

variable {K : Type} [TopologicalSpace K]

def Mesh (G : Ops K) (n m : ℕ) (f : K → ℝ) : Prop :=
  (∀ x, |f (G.r (G.q n) x) - f x| < 1/8) ∧
    ∃ g : K → Fin m, ∀ t, t < n → ∀ a b c d, g c = g d →
      |f (G.p n t a b c) - f (G.p n t a b d)| < 1/(8*n)

theorem Mesh.flip {G : Ops K} {n m : ℕ} {f : K → ℝ} (hf : Mesh G n m f) :
    Mesh G n m (fun x => 1 - f x) := by
  obtain ⟨hr, g, hg⟩ := hf
  refine ⟨fun x => ?_, g, fun t ht a b c d h => ?_⟩
  · simpa only [sub_sub_sub_cancel_left, abs_sub_comm] using hr x
  · simpa only [sub_sub_sub_cancel_left, abs_sub_comm] using hg t ht a b c d h


theorem reverse_steps (G : Ops K) (n m : ℕ) (hn : 0 < n)
    (f : ℕ → K → ℝ) (mesh : ∀ i, Mesh G n m (f i))
    (order : ∀ i j, i < j → ∀ x, f j x ≤ f i x)
    (witness : ∀ j, ∃ x, 7/8 < f j x ∧ f (j+1) x < 1/8) : False := by
  choose x high low using witness
  choose g hg using fun i => (mesh i).2
  let color (i j : ℕ) := (g i (x j), g j (x i))
  obtain ⟨u, hu, d, hd⟩ := homogeneous color
  have fst (i j : ℕ) (h : i < j) : g (u i) (x (u j)) = d.1 :=
    congrArg Prod.fst (hd i j h)
  have snd (i j : ℕ) (h : i < j) : g (u j) (x (u i)) = d.2 :=
    congrArg Prod.snd (hd i j h)
  let B := 2*n+2
  let a := x (u 0)
  let b := x (u B)
  let I (t : ℕ) := 2*(n-t)+1
  let v (t : ℕ) := f (u (I t)) (G.z n t a b)
  have start : 3/4 < v 0 := by
    have s := (abs_lt.mp ((mesh (u (I 0))).1 b)).1
    have w : 7/8 < f (u B) b := high (u B)
    have h := order _ _ (hu (show I 0 < B by unfold I B; omega)) b
    unfold v
    rw [G.zero]
    linarith
  have stop : v n < 1/4 := by
    have s := (abs_lt.mp ((mesh (u (I n))).1 a)).2
    have w : f (u 0+1) a < 1/8 := low (u 0)
    have h : f (u (I n)) a ≤ f (u 0+1) a := by
      have r := hu (show 0 < I n by unfold I; omega)
      rcases (show u 0+1 ≤ u (I n) by omega).eq_or_lt with he|hlt
      · rw [he]
      · exact order _ _ hlt a
    unfold v
    rw [G.last]
    linarith
  let ε : ℝ := 1/(8*n)
  have step (t : ℕ) (ht : t < n) : v t ≤ v (t+1)+2*ε := by
    let j := I (t+1)+1
    have hj : I (t+1) < j := by unfold j; omega
    have hk : j < I t := by unfold j I; omega
    have ha : 0 < I t := by omega
    have hb : I (t+1) < B := by unfold I B; omega
    let c := x (u j)
    have l : g (u (I t)) c = g (u (I t)) a := (snd _ _ hk).trans (snd _ _ ha).symm
    have r : g (u (I (t+1))) c = g (u (I (t+1))) b := (fst _ _ hj).trans (fst _ _ hb).symm
    have sl := (abs_lt.mp (hg _ t ht a b c a l)).1
    have sr := (abs_lt.mp (hg _ t ht a b c b r)).2
    rw [G.left n t ht] at sl
    rw [G.right n t ht] at sr
    have h := order _ _ (hu (hj.trans hk)) (G.p n t a b c)
    unfold ε v
    linarith
  have sum (i : ℕ) (hi : i ≤ n) : v 0 ≤ v i + i*(2*ε) := by
    induction i with
    | zero => simp
    | succ i ih =>
      have h := ih (by omega)
      push_cast
      linarith [step i hi]
  have last := sum n le_rfl
  have cost : (n:ℝ)*(2*ε) = 1/4 := by
    have h : (0:ℝ) < n := by exact_mod_cast hn
    unfold ε
    field_simp
    ring
  linarith


variable [CompactSpace K] [T2Space K]

theorem stratify (G : Ops K) (f : C(K, ℝ)) :
    ∃ c : ℕ × ℕ, 0 < c.1 ∧ Mesh G c.1 c.2 f := by
  obtain ⟨n, hn, hs⟩ := shrink G.r G.hr G.hr1 G.q G.hq f
  obtain ⟨m, hm⟩ := partition n (G.p n) (G.hp n) f (1/(8*n)) (by positivity)
  exact ⟨(n, m), hn, hs, hm⟩

theorem no_ordered_family {I : Type} [LinearOrder I] [Uncountable I]
    (G : Ops K) (f : I → C(K, ℝ))
    (ord : ∀ i j, i < j → ∀ x, f j x ≤ f i x)
    (sep : ∀ i j, i < j → ∃ x, 7/8 < f i x ∧ f j x < 1/8) : False := by
  choose c hc using fun i => stratify G (f i)
  obtain ⟨d, hd⟩ := one_class c
  let e := hd.natEmbedding _
  let y (t : ℕ) : I := (e t).val
  have hy (t : ℕ) : 0 < d.1 ∧ Mesh G d.1 d.2 (f (y t)) := by
    have h := hc (y t)
    rw [show c (y t) = d from (e t).property] at h
    exact h
  have hstrict (i j : ℕ) (hlt : i < j) : y i ≠ y j := by
    exact fun h => hlt.ne (e.injective (Subtype.ext h))
  obtain ⟨g, hg|hg⟩ := exists_increasing_or_nonincreasing_subseq (· < ·) y
  · apply reverse_steps G d.1 d.2 (hy 0).1 (fun i => f (y (g i)))
      (fun i => (hy (g i)).2)
    · exact fun i j h => ord _ _ (hg i j h)
    · exact fun i => sep _ _ (hg i (i+1) (Nat.lt_succ_self i))
  · have hrev (i j : ℕ) (h : i < j) : y (g j) < y (g i) :=
      lt_of_le_of_ne (not_lt.mp (hg i j h)) (hstrict _ _ (g.strictMono h)).symm
    apply reverse_steps G d.1 d.2 (hy 0).1 (fun i x => 1 - f (y (g i)) x)
      (fun i => (hy (g i)).2.flip)
    · exact fun i j h x => sub_le_sub_left (ord _ _ (hrev i j h) x) _
    · intro i
      obtain ⟨x, h1, h2⟩ := sep _ _ (hrev i (i+1) (Nat.lt_succ_self i))
      exact ⟨x, by linarith, by linarith⟩

end OrderedBalls

#print axioms OrderedBalls.homogeneous
#print axioms OrderedBalls.one_class
#print axioms OrderedBalls.Mesh
#print axioms OrderedBalls.Mesh.flip
#print axioms OrderedBalls.reverse_steps
#print axioms OrderedBalls.stratify
#print axioms OrderedBalls.no_ordered_family
