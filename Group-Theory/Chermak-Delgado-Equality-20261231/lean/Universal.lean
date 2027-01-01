import Average

open Subgroup Finset
namespace CD
noncomputable section
open scoped Classical
variable {G : Type} [Group G] [Finite G] {n t b : ℕ}

/-- Take +1 at a full prime power and -1 on the complementary factor. -/
theorem fixed_unit [NeZero n] (ord : t*b = n) (co : t.Coprime b) :
    ∃ u : (ZMod n)ˣ, t ∣ fixedDiv u ∧ fixedDiv u ∣ 2*t := by
  subst n
  let e := ZMod.chineseRemainder co
  let x := e.symm (1,-1)
  have ex : e x = (1,-1) := e.apply_symm_apply _
  have xx : x*x = 1 := by
    apply e.injective
    rw [map_mul,ex,map_one]
    ext <;> simp
  let u : (ZMod (t*b))ˣ := ⟨x,x,xx,xx⟩
  let r := (x-1).val
  have er : (r : ZMod t × ZMod b) = (1,-1) - (1 : ZMod t × ZMod b) := by
    rw [← map_natCast e,show (r : ZMod (t*b)) = x-1 from ZMod.natCast_zmod_val _,
      map_sub,ex,map_one]
  have rt : t ∣ r := by
    rw [← CharP.cast_eq_zero_iff (ZMod t) t,← Prod.fst_natCast (β := ZMod b),er]
    simp
  have rb : b ∣ r+2 := by
    rw [← CharP.cast_eq_zero_iff (ZMod b) b,Nat.cast_add,
      ← Prod.snd_natCast (α := ZMod t),er]
    simp
    ring
  refine ⟨u,Nat.dvd_gcd (dvd_mul_right t b) rt,?_⟩
  change (t*b).gcd r ∣ 2*t
  rw [Nat.gcd_comm,mul_comm 2]
  have d2 : r.gcd b ∣ 2 :=
    (Nat.dvd_add_right (Nat.gcd_dvd_left r b)).mp ((Nat.gcd_dvd_right _ _).trans rb)
  exact (Nat.gcd_mul_dvd_mul_gcd _ _ _).trans (Nat.mul_dvd_mul (Nat.gcd_dvd_right _ _) d2)

theorem cyclic_lower (G : Type) [Group G] [Finite G] :
    target G ≤ (cyclics (⊤ : Subgroup G)).card := by
  rw [← full_cycDiv]
  exact all_enough G _ dvd_rfl

/-- Equality in the cyclic count forces the minimum possible root count
    at every full prime power. The extra factor two in fixed_unit is harmless. -/
theorem tight_roots (small : (cyclics (⊤ : Subgroup G)).card ≤ target G)
    (ord : t*b = Nat.card G) (co : t.Coprime b) : (roots G t).card ≤ t := by
  haveI : NeZero (Nat.card G) := ⟨Nat.card_pos.ne'⟩
  obtain ⟨u,td,dt⟩ := fixed_unit ord co
  have upper : (roots G (fixedDiv u)).card ≤ fixedDiv u := by
    by_contra! big
    have k := strict_of_large_roots dvd_rfl u big
    rw [full_cycDiv] at k
    exact (not_lt_of_ge small) k
  have dv := td.trans (fixed_dvd u)
  have pos := Nat.pos_of_dvd_of_pos dv Nat.card_pos
  obtain ⟨k,hk⟩ := td
  rw [hk,mul_comm 2] at dt
  rcases (Nat.dvd_prime Nat.prime_two).mp ((Nat.mul_dvd_mul_iff_left pos).mp dt) with h|h
  · rwa [hk,h,mul_one] at upper
  have ev : t*2 ∣ Nat.card G := by rw [← h,← hk]; exact fixed_dvd _
  have odd : ¬ 2 ∣ t := by
    intro ht
    rw [← ord,Nat.mul_dvd_mul_iff_left pos] at ev
    exact Nat.prime_two.coprime_iff_not_dvd.mp
      (show Nat.Coprime 2 b from co.of_dvd_left ht) ev
  haveI := Fact.mk Nat.prime_two
  obtain ⟨x,ox⟩ := exists_prime_orderOf_dvd_card' 2 ((dvd_mul_left 2 t).trans ev)
  have sub : roots G t ⊂ roots G (fixedDiv u) := by
    refine ⟨?_,fun rev => ?_⟩
    · intro y hy
      rw [in_roots,← orderOf_dvd_iff_pow_eq_one] at *
      exact hy.trans (dvd_of_mul_right_eq k hk.symm)
    have m : x ∈ roots G (fixedDiv u) := by
      rw [in_roots,← orderOf_dvd_iff_pow_eq_one,ox,hk,h]; exact dvd_mul_left _ _
    have out := rev m
    rw [in_roots,← orderOf_dvd_iff_pow_eq_one,ox] at out
    exact odd out
  have lt := (card_lt_card sub).trans_le upper
  rw [hk,h] at lt
  have div := frobenius_roots G t pos
  rw [Nat.gcd_eq_left dv] at div
  obtain ⟨j,hj⟩ := div
  rw [hj] at lt ⊢
  have l := (Nat.mul_lt_mul_left pos).mp lt
  simpa using Nat.mul_le_mul_left t (show j ≤ 1 by omega)

theorem tight_nilpotent (small : (cyclics (⊤ : Subgroup G)).card ≤ target G) :
    Group.IsNilpotent G := by
  apply ((isNilpotent_of_finite_tfae (G := G)).out 0 3).mpr
  intro p hp P
  let t := p^(Nat.card G).factorization p
  have sz : Nat.card P.1 = t := P.card_eq_multiplicity
  have h := tight_roots small (Nat.ordProj_mul_ordCompl_eq_self (Nat.card G) p)
    ((Nat.coprime_ordCompl hp.out Nat.card_pos.ne').pow_left _)
  let A := (pool G).filter (fun x => x ∈ P.1)
  have eq : (A : Set G) = (P.1 : Set G) := by ext; simp [A]
  have card : A.card = t := by
    change Nat.card (P.1 : Set G) = _ at sz
    rw [← eq,coe_sort_coe,Nat.card_eq_fintype_card,Fintype.card_coe] at sz
    exact sz
  have inc : A ⊆ roots G t := by
    intro x hx
    have k : (⟨x,(mem_filter.mp hx).2⟩ : P.1) ^ t = 1 := by rw [← sz]; exact pow_card_eq_one'
    exact (in_roots _).mpr (congrArg (fun u : P.1 => (u : G)) k)
  have same := eq_of_subset_of_card_le inc (h.trans card.ge)
  constructor
  intro x hx g
  have m : x ∈ A := mem_filter.mpr ⟨in_pool _,hx⟩
  rw [same,in_roots] at m
  have k : g*x*g⁻¹ ∈ A := by
    rw [same,in_roots]
    change (MulAut.conj g x)^t = 1
    rw [← map_pow,m,map_one]
  exact (mem_filter.mp k).2

/-- Richards' strict inequality for every finite noncyclic group. -/
theorem universal_strict (G : Type) [Group G] [Finite G] (nc : ¬IsCyclic G) :
    target G < (cyclics (⊤ : Subgroup G)).card := by
  by_contra! small
  haveI := tight_nilpotent small
  exact (not_lt_of_ge small) ((nilpotent_enough G).2 nc)

theorem universal_weights (N : Subgroup G) [N.Normal] :
    target G ≤ totalWeight (G ⧸ N) (Nat.card N) ∧
    (¬IsCyclic (G ⧸ N) → target G < totalWeight (G ⧸ N) (Nat.card N)) := by
  rw [target,← N.card_mul_index,index_eq_card]
  exact ⟨quotient_weights Nat.card_pos (all_enough _),fun nc =>
    strict_weights Nat.card_pos (all_enough _) (universal_strict _ nc)⟩

/-- No hypothesis on the quotient. -/
theorem universal_crossings (N : Subgroup G) [N.Normal] [Group.IsNilpotent N] :
    target G ≤ target N + (crossings N).card ∧
    (¬IsCyclic (G ⧸ N) ∨ ¬Group.IsNilpotent G →
      target G < target N + (crossings N).card) := by
  obtain ⟨h,s⟩ := universal_weights N
  refine ⟨h.trans (crossing_weight N),fun alt => ?_⟩
  by_cases cy : IsCyclic (G ⧸ N)
  · exact strict_cyclic_crossings N (alt.resolve_left (not_not.mpr cy))
  exact (s cy).trans_le (crossing_weight N)

def cyclicMax (G : Type) [Group G] [Finite G] :=
  (cyclics (⊤ : Subgroup G)).filter Maximal

theorem count_cyclic_max (G : Type) [Group G] [Finite G] :
    (cyclics (⊤ : Subgroup G)).card ≤ delta G + (cyclicMax G).card := by
  rw [← misses_top,cyclicMax]
  apply le_trans _ (Finset.card_union_le _ _)
  apply card_le_card
  intro U hu
  by_cases mx : Maximal U
  · exact mem_union_right _ (mem_filter.mpr ⟨hu,mx⟩)
  exact mem_union_left _ (mem_misses.mpr ⟨le_top,mx⟩)

theorem two_cyclic_max (G : Type) [Group G] [Finite G] (h : (cyclicMax G).card ≤ 2) :
    Bound G := by
  by_cases cy : IsCyclic G
  · exact (cyclic_count G).ge
  have c := count_cyclic_max G
  have d := universal_strict G cy
  unfold Bound
  omega

theorem scarce_strict (G : Type) [Group G] [Finite G] (hs : Scarce G)
    (nc : ¬IsCyclic G) : target G ≤ delta G := by
  have one : (cyclicMax G).card ≤ 1 := by
    apply Finset.card_le_one.mpr
    intro H h K k
    rw [cyclicMax,mem_filter,mem_cyclics] at h k
    exact hs H K h.1.1 k.1.1 h.2 k.2
  have c := count_cyclic_max G
  have d := universal_strict G nc
  omega

variable {N : Subgroup G}
theorem general_step [N.Normal] [Group.IsNilpotent N]
    (nn : ¬Group.IsNilpotent G)
    (capt : ∀ U : Subgroup G, IsCyclic U → Maximal U → U ≤ N)
    (localCount : target N ≤ (misses N).card + 2) : Bound G := by
  have h := (universal_crossings N).2 (Or.inr nn)
  have k := crossing_omissions capt
  unfold Bound
  omega

end
end CD
