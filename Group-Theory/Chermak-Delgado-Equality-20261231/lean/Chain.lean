import Gap
open Subgroup
namespace CD
noncomputable section
open scoped Classical
variable {G : Type} [Group G] [Finite G] {p a e : ℕ}
local instance subFT : Fintype (Subgroup G) := Fintype.ofFinite _

/-- Count inside the ambient group. In particular maximality is always in G. -/
def misses (H : Subgroup G) :=
  (Finset.univ : Finset (Subgroup G)).filter fun U => U ≤ H ∧ ¬Maximal U

@[simp] theorem mem_misses {H U : Subgroup G} :
    U ∈ misses H ↔ U ≤ H ∧ ¬Maximal U := by simp [misses]

theorem misses_top : (misses (⊤ : Subgroup G)).card = delta G := by
  unfold delta
  rw [Nat.card_eq_fintype_card,Fintype.card_subtype]
  simp [misses]

/-- A large measure forces many whole levels to be omitted. -/
theorem low_levels (hp : p.Prime) (size : Nat.card G = p^a) {H : Subgroup G}
    (he : Nat.card H = p^e) {k : ℕ} (hk : k ≤ e+1)
    (witness : ∃ U : Subgroup G, p^(k+a) ≤ m U) :
    k ≤ (misses H).card := by
  cases k with
  | zero => exact Nat.zero_le _
  | succ k =>
    have pg := IsPGroup.of_card size
    have upper : p^k ≤ Nat.card H := by
      rw [he]
      exact (Nat.pow_le_pow_iff_right hp.one_lt).mpr (Nat.le_of_succ_le_succ hk)
    obtain ⟨J,le,hj⟩ := Sylow.exists_subgroup_le_card_pow_prime_of_le_card hp pg upper
    obtain ⟨U,hu⟩ := witness
    refine (power_cyclic_count hp pg hj).1.trans (Finset.card_le_card ?_)
    intro Y hy
    have y := ((mem_cyclics _ _).mp hy).2
    refine mem_misses.mpr ⟨y.trans le,fun h => ?_⟩
    have top : m Y ≤ p^(k+a) := by
      rw [pow_add, ← hj, ← size]
      exact Nat.mul_le_mul (card_le_of_le y) (C Y).card_le_card_group
    exact (not_le.mpr (pow_lt_pow_right₀ hp.one_lt
      (show k+a < k+1+a by omega))) (hu.trans ((h U).trans top))

/-- For a cyclic subgroup of order p^e the square of its order bounds the measure. -/
theorem cyclic_floor (hp : p.Prime) (size : Nat.card G = p^a)
    {A : Subgroup G} [IsCyclic A] (ha : Nat.card A = p^e) :
    2*e ≤ (misses A).card + a := by
  by_cases ge : 2*e ≤ a
  · omega
  have ea : e ≤ a := (Nat.pow_le_pow_iff_right hp.one_lt).mp (by
    rw [← ha,← size]; exact A.card_le_card_group)
  haveI : IsMulCommutative A := ⟨IsCyclic.commutative⟩
  have w : p^(2*e-a+a) ≤ m A := by
    rw [Nat.sub_add_cancel (by omega : a ≤ 2*e),two_mul,pow_add,← ha]
    exact Nat.mul_le_mul_left _ (card_le_of_le A.le_centralizer)
  have bound := low_levels hp size ha (show 2*e-a ≤ e+1 by omega) ⟨A,w⟩
  omega

/-- A local obstruction at index p. -/
def Thin (J H : Subgroup G) : Prop :=
  ∀ U V : Subgroup G, U ≤ H → V ≤ H → ¬ U ≤ J → ¬ V ≤ J →
    ¬ Maximal U → ¬ Maximal V → U = V

theorem two_more {J H : Subgroup G} (jh : J ≤ H) (th : ¬Thin J H) :
    (misses J).card + 2 ≤ (misses H).card := by
  unfold Thin at th
  push_neg at th
  obtain ⟨U,V,uh,vh,uj,vj,u,v,ne⟩ := th
  have un : U ∉ misses J := fun h => uj (mem_misses.mp h).1
  have vn : V ∉ insert U (misses J) := by simp [ne.symm,vj]
  have sub : insert V (insert U (misses J)) ⊆ misses H := by
    intro K hk
    simp only [Finset.mem_insert] at hk
    rcases hk with rfl|rfl|h
    · exact mem_misses.mpr ⟨vh,v⟩
    · exact mem_misses.mpr ⟨uh,u⟩
    exact mem_misses.mpr ⟨(mem_misses.mp h).1.trans jh,(mem_misses.mp h).2⟩
  have h := Finset.card_le_card sub
  rw [Finset.card_insert_of_not_mem vn,Finset.card_insert_of_not_mem un] at h
  exact h

theorem chain_estimate (hp : p.Prime) (size : Nat.card G = p^a)
    {A : Subgroup G} (ha : Nat.card A = p^e)
    (thick : ∀ J H : Subgroup G, A ≤ J → J < H →
      Nat.card H = Nat.card J * p → ¬Thin J H) :
    (misses A).card + 2*a ≤ delta G + 2*e := by
  haveI := Fact.mk hp
  suffices aux : ∀ k : ℕ, e+k ≤ a → ∃ H : Subgroup G, A ≤ H ∧
      Nat.card H = p^(e+k) ∧ (misses A).card + 2*k ≤ (misses H).card by
    have ea : e ≤ a := (Nat.pow_le_pow_iff_right hp.one_lt).mp (by
      rw [← ha,← size]; exact A.card_le_card_group)
    obtain ⟨H,_,hc,le⟩ := aux (a-e) (by omega)
    rw [Nat.add_sub_of_le ea,← size] at hc
    rw [H.card_eq_iff_eq_top.mp hc, misses_top] at le
    omega
  intro k
  induction k with
  | zero => exact fun _ => ⟨A,le_rfl,ha,by simp⟩
  | succ k ih =>
    intro he
    obtain ⟨J,aj,cj,le⟩ := ih (by omega)
    have hd : p^(e+(k+1)) ∣ Nat.card G := size.symm ▸ pow_dvd_pow p he
    obtain ⟨H,ch,jh⟩ := Sylow.exists_subgroup_card_pow_prime_le p hd J cj (by omega)
    have step : Nat.card H = Nat.card J * p := by rw [ch,cj,← Nat.add_assoc,pow_succ]
    have lt : J < H := lt_of_le_of_ne jh (by
      intro heq
      have he' := congrArg (fun L : Subgroup G => Nat.card L) heq
      exact (Nat.ne_of_lt (pow_lt_pow_right₀ hp.one_lt
        (show e+k < e+(k+1) by omega))) (cj.symm.trans (he'.trans ch)))
    have h := two_more jh (thick J H aj lt step)
    exact ⟨H,aj.trans jh,ch,by omega⟩

/-- The ordinary prime-power proof now only needs to rule out Thin steps. -/
theorem bound_from_steps (hp : p.Prime) (size : Nat.card G = p^a)
    (A : Subgroup G) [IsCyclic A]
    (thick : ∀ J H : Subgroup G, A ≤ J → J < H →
      Nat.card H = Nat.card J * p → ¬Thin J H) : Bound G := by
  haveI := Fact.mk hp
  obtain ⟨n,hn⟩ := ((IsPGroup.of_card size).to_subgroup A).exists_card_eq
  have low := cyclic_floor hp size hn
  have hi := chain_estimate hp size hn thick
  unfold Bound target
  rw [size,tau_prime_pow hp]
  omega
end
end CD
