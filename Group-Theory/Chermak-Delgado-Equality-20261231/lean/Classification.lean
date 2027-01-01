import PrimeCase
open Subgroup
namespace CD
noncomputable section

def Quaternion (G : Type) [Group G] := Nonempty (G ≃* Q)
def Pair (G : Type) [Group G] := ∃ (B : Type) (_ : Group B), Finite B ∧
  (Nat.card B).Prime ∧ ¬2 ∣ Nat.card B ∧ Nonempty (G ≃* (Q × B))
def Regular (G : Type) [Group G] := IsCyclic G ∨ target G ≤ delta G
def Scarce (G : Type) [Group G] := ∀ H K : Subgroup G, IsCyclic H → IsCyclic K →
  Maximal H → Maximal K → H = K

/-- The precise local obligation. It concerns only nonabelian prime-power subgroups
    with two different maximizing cyclic subgroups, excluding Q8. -/
def LocalGap (G : Type) [Group G] : Prop :=
  ∀ (A : Type) [Group A] [Finite A] (f : A →* G), Function.Injective f →
    ∀ p a : ℕ, p.Prime → Nat.card A = p^a → ¬IsMulCommutative A →
      ¬Quaternion A → ¬Scarce A → a+1 ≤ delta A

variable {G A B : Type} [Group G] [Group A] [Group B]

theorem inheritGap (h : LocalGap G) (f : A →* G) (hf : Function.Injective f) : LocalGap A := by
  intro X _ _ g hg
  exact h X (f.comp g) (hf.comp hg)

theorem abelianGap [IsMulCommutative G] : LocalGap G := by
  intro X _ _ f hi p a hp hc na
  exact (na ⟨⟨fun x y => hi (by rw [map_mul,map_mul]; exact IsMulCommutative.is_comm.comm _ _)⟩⟩).elim

theorem quat_even (hq : Quaternion G) : 2 ∣ Nat.card G := by
  obtain ⟨e⟩ := hq
  rw [Nat.card_congr e.toEquiv,Eight.card_Q]
  decide

theorem pair_even (hp : Pair G) : 2 ∣ Nat.card G := by
  obtain ⟨Y,_,_,_,_,⟨e⟩⟩ := hp
  rw [Nat.card_congr e.toEquiv,Nat.card_prod,Eight.card_Q]
  exact dvd_mul_of_dvd_left (by decide) _

theorem target_Q : target Q = 4 := by
  unfold target
  rw [Eight.card_Q,show (8 : ℕ) = 2^3 from rfl,tau_prime_pow Nat.prime_two]

theorem pair_equality (h : Pair G) : delta G + 1 = target G := by
  obtain ⟨Y,_,fin,pr,odd,⟨e⟩⟩ := h
  haveI : Fact (Nat.card Y).Prime := ⟨pr⟩
  haveI : IsCyclic Y := isCyclic_of_prime_card (p := Nat.card Y) rfl
  letI : IsMulCommutative Y := ⟨IsCyclic.commutative⟩
  have hc : (Nat.card Q).Coprime (Nat.card Y) := by
    rw [Eight.card_Q]
    exact (Nat.prime_two.coprime_iff_not_dvd.mpr odd).pow_left 3
  have ty : target Y = 2 := by simpa [target] using tau_prime_pow pr 1
  have hy := cyclic_count Y
  rw [delta_iso e,target_iso e,delta_prod hc,target_prod hc, Eight.delta_Q, Eight.good_Q,
      abelian_good,ty,target_Q]
  omega

variable [Finite G] [Finite A] [Finite B]

theorem regular_lower (hr : Regular A) : target A ≤ delta A + 1 := by
  rcases hr with hc|hs
  · exact (cyclic_count A).ge
  omega

theorem regular_prod (h : (Nat.card A).Coprime (Nat.card B))
    (ha : Regular A) (hb : Regular B) : Regular (A × B) := by
  have hlo := regular_lower ha
  have hlb := regular_lower hb
  have h₁ := Nat.mul_le_mul_left (delta A) (good_pos B)
  have h₂ := Nat.mul_le_mul_right (delta B) (good_pos A)
  rcases ha with ca|sa
  · rcases hb with cb|sb
    · exact Or.inl (cyclic_prod h)
    · right
      rw [target_prod h,delta_prod h]
      have := Nat.mul_le_mul hlo sb
      nlinarith
  · right
    rw [target_prod h,delta_prod h]
    have := Nat.mul_le_mul sa hlb
    nlinarith

omit [Finite G] [Finite A] in
theorem regular_iso (e : A ≃* G) (ha : Regular A) : Regular G := by
  unfold Regular
  rw [← delta_iso e, ← target_iso e, ← cyclic_iso e]
  exact ha

theorem power_reduce (loc : LocalGap A) {p a : ℕ} (hp : p.Prime)
    (hc : Nat.card A = p^a) : Regular A ∨ Quaternion A := by
  by_cases q : Quaternion A
  · exact Or.inr q
  left
  by_cases c : IsCyclic A
  · exact Or.inl c
  right
  by_cases ab : IsMulCommutative A
  · exact abelian_prime_strict hp hc c
  by_cases small : Scarce A
  · exact scarce_prime_gap hp hc c small
  unfold target
  rw [hc,tau_prime_pow hp]
  exact loc A (MonoidHom.id A) Function.injective_id p a hp hc ab q small

omit [Finite G] in
theorem attach_quat (e : (Q × B) ≃* G) (odd : ¬2 ∣ Nat.card B) (hb : Regular B) :
    Regular G ∨ Quaternion G ∨ Pair G := by
  have hn := Nat.card_pos (α := B)
  by_cases one : Nat.card B = 1
  · haveI : Subsingleton B := (Nat.card_eq_one_iff_unique.mp one).1
    letI : Unique B := ⟨⟨1⟩,fun _ => Subsingleton.elim _ _⟩
    exact Or.inr (Or.inl ⟨e.symm.trans MulEquiv.prodUnique⟩)
  by_cases prime : (Nat.card B).Prime
  · exact Or.inr (Or.inr ⟨B,_,inferInstance,prime,odd,⟨e.symm⟩⟩)
  have hc : (Nat.card Q).Coprime (Nat.card B) := by
    rw [Eight.card_Q]
    exact (Nat.prime_two.coprime_iff_not_dvd.mpr odd).pow_left 3
  left
  right
  rw [← target_iso e, ← delta_iso e, target_prod hc,delta_prod hc,
      Eight.delta_Q,Eight.good_Q,target_Q]
  have lo := regular_lower hb
  have hi : 3 ≤ target B := tau_at_least_three (by omega) prime
  have ht := good_pos B
  omega

theorem reduction_aux (n : ℕ) : ∀ (X : Type) [Group X] [Finite X] [Group.IsNilpotent X],
    Nat.card X = n → LocalGap X → Regular X ∨ Quaternion X ∨ Pair X := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    intro X _ _ _ size loc
    by_cases one : Nat.card X = 1
    · haveI : Subsingleton X := (Nat.card_eq_one_iff_unique.mp one).1
      exact Or.inl (Or.inl inferInstance)
    have choose : ∃ p, Nat.Prime p ∧ p ∣ Nat.card X ∧ (2 ∣ Nat.card X → p = 2) := by
      by_cases even : 2 ∣ Nat.card X
      · exact ⟨2,Nat.prime_two,even,fun _ => rfl⟩
      · exact ⟨_,Nat.minFac_prime one,Nat.minFac_dvd _,fun h => (even h).elim⟩
    obtain ⟨p,hp,hd,hs⟩ := choose
    obtain ⟨Y,Z,_,_,_,_,_,⟨e⟩,⟨a,ca⟩,dy,cp,small⟩ := split X p hp hd
    have odd : ¬2 ∣ Nat.card Z := by
      intro hz
      have ev : 2 ∣ Nat.card X := by
        rw [← Nat.card_congr e.toEquiv,Nat.card_prod]
        exact dvd_mul_of_dvd_right hz _
      have hy : 2 ∣ Nat.card Y := (hs ev) ▸ dy
      exact (Nat.prime_two.coprime_iff_not_dvd.mp (cp.of_dvd_left hy)) hz
    have sy : Function.Injective (MonoidHom.inl Y Z) := fun _ _ h => congrArg Prod.fst h
    have sz : Function.Injective (MonoidHom.inr Y Z) := fun _ _ h => congrArg Prod.snd h
    have ly := inheritGap loc (e.toMonoidHom.comp (MonoidHom.inl Y Z)) (e.injective.comp sy)
    have lz := inheritGap loc (e.toMonoidHom.comp (MonoidHom.inr Y Z)) (e.injective.comp sz)
    have rz : Regular Z := by
      rcases ih (Nat.card Z) (small.trans_eq size) Z rfl lz with h|h|h
      · exact h
      · exact (odd (quat_even h)).elim
      · exact (odd (pair_even h)).elim
    rcases power_reduce ly hp ca with ry|q
    · exact Or.inl (regular_iso e (regular_prod cp ry rz))
    · let ey := Classical.choice (show Nonempty (Y ≃* Q) from q)
      exact attach_quat ((ey.symm.prodCongr (MulEquiv.refl Z)).trans e) odd rz

theorem nilpotent_of_local [Group.IsNilpotent G] (loc : LocalGap G) (nq : ¬ Quaternion G) :
    target G ≤ delta G + 1 ∧ (delta G + 1 = target G ↔ IsCyclic G ∨ Pair G) := by
  have rev : IsCyclic G ∨ Pair G → delta G + 1 = target G := by
    rintro (hc|hp)
    · exact cyclic_count G
    · exact pair_equality hp
  rcases reduction_aux _ G rfl loc with (c|s)|q|pair
  · exact ⟨(cyclic_count G).ge,fun _ => Or.inl c,rev⟩
  · exact ⟨by omega,fun _ => by omega,rev⟩
  · exact (nq q).elim
  · exact ⟨(pair_equality pair).ge,fun _ => Or.inr pair,rev⟩

/-- Unconditional classification in the abelian case, including the trivial group. -/
theorem abelian_classification [IsMulCommutative G] :
    target G ≤ delta G + 1 ∧ (delta G + 1 = target G ↔ IsCyclic G) := by
  letI c : CommGroup G := { (inferInstance : Group G) with mul_comm := IsMulCommutative.is_comm.comm }
  haveI : Group.IsNilpotent G := @CommGroup.isNilpotent G c
  have nq : ¬ Quaternion G := by
    rintro ⟨e⟩
    have he := good_iso e
    rw [abelian_good,Eight.good_Q] at he
    contradiction
  have np : ¬ Pair G := by
    rintro ⟨Y,_,_,_,odd,⟨e⟩⟩
    have hc : (Nat.card Q).Coprime (Nat.card Y) := by
      rw [Eight.card_Q]
      exact (Nat.prime_two.coprime_iff_not_dvd.mpr odd).pow_left 3
    have he := good_iso e
    rw [abelian_good,good_prod hc,Eight.good_Q] at he
    omega
  simpa only [np,or_false] using nilpotent_of_local abelianGap nq
end
end CD
