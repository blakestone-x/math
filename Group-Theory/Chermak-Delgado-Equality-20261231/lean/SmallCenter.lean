import Envelope

open Subgroup Finset
namespace CD
noncomputable section
open scoped Classical
variable {G : Type} [Group G] [Finite G] {N : Subgroup G}

omit [Finite G] in
theorem normal_two [N.Normal] (two : Nat.card N = 2) : N ≤ center G := by
  intro x hx
  apply mem_center_iff.mpr
  intro g
  by_cases one : x = 1
  · simp [one]
  let y := g*x*g⁻¹
  have hy : y ∈ N := (inferInstance : N.Normal).conj_mem x hx g
  have ny : y ≠ 1 := fun h => one (mul_left_cancel ((mul_inv_eq_one.mp h).trans (mul_one g).symm))
  suffices e : y = x from mul_inv_eq_iff_eq_mul.mp e
  by_contra ne
  letI : Finite N := Nat.finite_of_card_ne_zero (by omega)
  letI := Fintype.ofFinite N
  have cnt := card_le_univ ({(⟨y,hy⟩ : N),⟨x,hx⟩,1} : Finset N)
  rw [Nat.card_eq_fintype_card] at two
  have a : (⟨y,hy⟩ : N) ≠ ⟨x,hx⟩ := fun e => ne (congrArg N.subtype e)
  have b : (⟨x,hx⟩ : N) ≠ 1 := fun e => one (congrArg N.subtype e)
  have c : (⟨y,hy⟩ : N) ≠ 1 := fun e => ny (congrArg N.subtype e)
  simp [a,b,c,two] at cnt

omit [Finite G] in
theorem small_center [N.Normal] (two : Nat.card (center N) = 2) :
    N ⊓ C N ≤ center G := by
  haveI : (N ⊓ C N : Subgroup G).Normal := by
    constructor
    intro x hx g
    refine ⟨(inferInstance : N.Normal).conj_mem _ hx.1 g,mem_centralizer_iff.mpr ?_⟩
    intro y hy
    have w := mem_centralizer_iff.mp hx.2 _
      ((inferInstance : N.Normal).conj_mem _ hy g⁻¹)
    have h := congrArg (fun k : G => g*k*g⁻¹) w
    dsimp only at h
    simp only [inv_inv] at h
    convert h using 1 <;> group
  apply normal_two
  rw [← lift_center,card_map_of_injective N.subtype_injective,two]

omit [Finite G] in
theorem larger_nil [Group.IsNilpotent N] (out : ¬ C N ≤ N) :
    ∃ D : Subgroup G, N < D ∧ Group.IsNilpotent D := by
  change ¬∀ x ∈ C N, x ∈ N at out
  push_neg at out
  obtain ⟨x,hx,nx⟩ := out
  let A := zpowers x
  haveI := A.isCyclic_iff_exists_zpowers_eq_top.mpr ⟨x,rfl⟩
  letI := IsCyclic.commGroup (α := A)
  have comm (y : A) (z : N) : (y : G)*z = (z : G)*y :=
    (mem_centralizer_iff.mp (zpowers_le_of_mem hx y.2) _ z.2).symm
  let f : N × A →* G := {
    toFun := fun u => (u.1 : G)*u.2
    map_one' := one_mul _
    map_mul' := by
      intro u v
      change (u.1 : G)*v.1*((u.2 : G)*v.2) = _ * _ * (_ * _)
      rw [← mul_assoc, mul_assoc (u.1 : G), ← comm, ← mul_assoc, mul_assoc _ _ (v.2 : G)] }
  have sub : N ≤ f.range := fun y hy => ⟨(⟨y,hy⟩,1),mul_one _⟩
  have mem : x ∈ f.range := ⟨(1,⟨x,mem_zpowers _⟩),one_mul _⟩
  exact ⟨_,lt_of_le_of_ne sub (fun e => nx (e.symm ▸ mem)),
    nilpotent_of_surjective f.rangeRestrict f.rangeRestrict_surjective⟩

theorem Envelope.extra (h : Envelope N) (nn : ¬Group.IsNilpotent G)
    (nc : ¬IsCyclic N) (two : Nat.card (center N) = 2) :
    ∃ D : Subgroup G, ¬D ≤ N ∧ ¬IsCyclic D ∧ ¬Maximal D := by
  haveI := h.2.1
  haveI := h.2.2.1
  by_cases sc : C N ≤ N
  · have le : C N ≤ center G := le_inf sc le_rfl |>.trans (small_center two)
    have eq := le_antisymm le (center_le_centralizer (N : Set G))
    refine ⟨⊤,(h.proper nn).2,fun cy => nc (isCyclic_of_le (show N ≤ ⊤ from le_top)),?_⟩
    intro mt
    have r := (max_dual mt).2
    rw [show C (⊤ : Subgroup G) = center G by rw [C,coe_top,centralizer_univ],
      ← eq,(max_dual h.1).2] at r
    exact (h.proper nn).ne r
  obtain ⟨D,lt,nil⟩ := larger_nil sc
  exact ⟨D,lt.2,fun _ => nc (isCyclic_of_le lt.le),fun mx => lt.2 (h.2.2.2.1 D nil mx)⟩

omit [Finite G] in
theorem quaternion_center (q : Quaternion G) : Nat.card (center G) = 2 := by
  obtain ⟨e⟩ := q
  have top : Eight.family 5 = ⊤ := by
    exact top_unique (show ∀ x : Q, x ∈ (⊤ : Subgroup Q) → x ∈ Eight.family 5 from
      fun x _ => (show ∀ z : Q, Eight.row 5 z = true by decide) x)
  have eq := Eight.score_eq 5
  rw [top,show Eight.score 5 = 16 by decide,← e.mapSubgroup.map_top,m_iso] at eq
  unfold m at eq
  rw [card_top,coe_top,centralizer_univ,Nat.card_congr e.toEquiv,Eight.card_Q] at eq
  omega

theorem count_extra {D : Subgroup G}
    (cap : ∀ U : Subgroup G, IsCyclic U → Maximal U → U ≤ N)
    (out : ¬D ≤ N) (nc : ¬IsCyclic D) (om : ¬Maximal D) :
    (misses N).card + (crossings N).card + 1 ≤ delta G := by
  have dis : Disjoint (misses N) (crossings N) := disjoint_left.mpr
    fun _ h k => (mem_filter.mp k).2 (mem_misses.mp h).1
  have no : D ∉ misses N ∪ crossings N := by
    intro h
    rcases mem_union.mp h with l|r
    · exact out (mem_misses.mp l).1
    exact nc ((mem_cyclics _ _).mp (mem_filter.mp r).1).1
  rw [← card_union_of_disjoint dis,← Finset.card_insert_of_not_mem no,← misses_top]
  apply card_le_card
  intro U hu
  refine mem_misses.mpr ⟨le_top,?_⟩
  rcases mem_insert.mp hu with rfl|h
  · exact om
  rcases mem_union.mp h with l|r
  · exact (mem_misses.mp l).2
  obtain ⟨hc,no⟩ := mem_filter.mp r
  exact fun m => no (cap U ((mem_cyclics _ _).mp hc).1 m)

/-- A quaternion kernel incurs an extra noncyclic omission. -/
theorem Envelope.quaternion (h : Envelope N) (nn : ¬Group.IsNilpotent G)
    (q : Quaternion N) : Bound G := by
  haveI := h.2.1
  haveI := h.2.2.1
  have two := quaternion_center q
  have nc : ¬IsCyclic N := by
    intro cy
    letI := IsCyclic.commGroup (α := N)
    have eq : center N = ⊤ := top_unique (fun x _ => mem_center_iff.mpr (fun y => mul_comm _ _))
    obtain ⟨e⟩ := q
    rw [eq,card_top,Nat.card_congr e.toEquiv,Eight.card_Q] at two
    contradiction
  obtain ⟨D,out,cn,om⟩ := h.extra nn nc two
  have low := count_extra h.capture out cn om
  have up := (universal_crossings N).2 (Or.inr nn)
  have bound := restriction_count h.1 (fun _ _ mu => (small_center two).trans (contains_center mu))
  obtain ⟨e⟩ := q
  rw [delta_iso e,Eight.delta_Q] at bound
  rw [target_iso e,target_Q] at up
  unfold Bound
  omega

/-- For a nonnilpotent minimal counterexample the largest nilpotent
    maximizer is proper, satisfies the bound and loses part of its center. -/
def SharedCenter (G : Type) [Group G] [Finite G] : Prop :=
  ¬ Group.IsNilpotent G ∧ ∃ N : Subgroup G,
    Envelope N ∧ N < ⊤ ∧ ¬Quaternion N ∧ Bound N ∧
    (misses N).card + 2 < target N ∧ ¬(Nat.card (center N)).Coprime N.index ∧
    ∃ V : Subgroup G, V ≤ N ∧ Maximal V ∧ ¬N ⊓ C N ≤ V

theorem shared_center (nn : ¬Group.IsNilpotent G) (bad : ¬Bound G)
    (smaller : ∀ (X : Type) [Group X] [Finite X], Nat.card X < Nat.card G →
        ¬Quaternion X → Bound X) : SharedCenter G := by
  have many := Nat.lt_of_not_ge (fun le => bad (two_cyclic_max G le))
  obtain ⟨N,h⟩ := envelope_of_many (G := G) (by omega)
  haveI := h.2.1
  haveI := h.2.2.1
  have neq := h.proper nn
  have lt : Nat.card N < Nat.card G :=
    lt_of_not_ge (fun le => neq.ne (eq_of_le_of_card_ge le_top (card_top.le.trans le)))
  have nq : ¬Quaternion N := fun q => bad (h.quaternion nn q)
  have bn := smaller N lt nq
  have low := lt_of_not_ge (fun k => bad (general_step nn h.capture k))
  refine ⟨nn,N,h,neq,nq,bn,low,fun cp => bad (center_transfer h.1 h.capture cp bn).1,?_⟩
  by_contra! no
  have up := restriction_count h.1 no
  unfold Bound at bn
  omega

def LongPrime (G : Type) [Group G] [Finite G] : Prop :=
  ∃ p a : ℕ, p.Prime ∧ Nat.card G = p^a ∧ 5 ≤ a ∧
    IsCyclic (center G) ∧ ¬CentralCommutators G ∧ Obstruction G p ∧
    (∀ X : Subgroup G, IsCyclic X → Nat.card X ≠ p^(a-1)) ∧
    ∃ X : Subgroup G, IsCyclic X ∧ Maximal X ∧ p^2 < Nat.card X

def TwoCases (G : Type) [Group G] [Finite G] : Prop :=
  Remaining G ∧ 3 ≤ (cyclicMax G).card ∧ ¬IsZGroup G ∧
    (∀ S : Finset ℕ, (∀ p ∈ S, Nat.Prime p) →
      (∑ p ∈ S, (outside G p).card) + 1 < target G) ∧
    (LongPrime G ∨ SharedCenter G)

theorem two_cases_minimal (nq : ¬Quaternion G) (bad : ¬Bound G)
    (smaller : ∀ (X : Type) [Group X] [Finite X], Nat.card X < Nat.card G →
        ¬Quaternion X → Bound X) : TwoCases G := by
  have rem := minimal_case bad nq smaller
  refine ⟨rem,Nat.lt_of_not_ge (fun h => bad (two_cyclic_max G h)),fun _ => bad (z_bound G),
    fun S pr => lt_of_not_ge (fun le => bad (bound_from_outside G S pr le)),?_⟩
  rcases rem.2.2.2.2 with nn|⟨⟨p,a,hp,sz⟩,cy,_⟩
  · exact Or.inr (shared_center nn bad smaller)
  have ge : 5 ≤ a := by
    by_contra! lt
    apply bad
    apply prime_up_to_fourth hp sz _ nq
    intro q hq dv
    have eq := (Nat.prime_dvd_prime_iff_eq hq hp).mp (hq.dvd_of_dvd_pow
      ((dvd_pow_self q (show 5 ≠ 0 by decide)).trans (dv.trans sz.dvd)))
    subst q
    exact (not_le_of_gt lt) ((Nat.pow_dvd_pow_iff_le_right hp.one_lt).mp (dv.trans sz.dvd))
  refine Or.inl ⟨p,a,hp,sz,ge,cy,fun cc => bad (class_two_bound G cc nq),
    obstruction_of_failure hp sz bad,?_,?_⟩
  · intro X _ ca
    apply bad
    apply cyclic_index_prime (a := a-2) hp (by rwa [Nat.sub_add_cancel (by omega : 2 ≤ a)])
      (by omega) (A := X)
    rwa [show a-2+1 = a-1 by omega]
  by_contra fail
  apply bad
  apply square_max_bound hp sz nq
  intro X cx mx
  exact le_of_not_gt (fun gt => fail ⟨X,cx,mx,gt⟩)

/-- This reduction does not assume the divisor bound for the kernel.
    It obtains that input from strict descent on group order. -/
theorem two_cases_question_one :
    (∀ (G : Type) [Group G] [Finite G], ¬Quaternion G → Bound G) ↔
    (∀ (G : Type) [Group G] [Finite G], TwoCases G → Bound G) := by
  constructor
  · exact fun h G _ _ hr => h G hr.1.1
  intro h X _ _ nq
  generalize hn : Nat.card X = n
  induction n using Nat.strong_induction_on generalizing X with
  | h n ih =>
    by_contra bad
    apply bad
    apply h
    apply two_cases_minimal nq bad
    intro Y _ _ lt ny
    exact ih (Nat.card Y) (lt.trans_eq hn) Y ny rfl

end
end CD
