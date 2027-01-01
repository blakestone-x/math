import FourthLevel
open Subgroup Finset
namespace CD
noncomputable section
open scoped Classical
variable {t h j u d : ℕ}

/-- Largest divisor of n coprime to j. -/
def clean (n j : ℕ) : ℕ :=
  (insert 1 (n.divisors.filter fun r => Nat.Coprime r j)).max' (by simp)

theorem clean_spec (ht : 0 < t) (j : ℕ) :
    clean t j ∣ t ∧ Nat.Coprime (clean t j) j ∧
      ∀ i : ℕ, i ∣ t → Nat.Coprime i j → i ∣ clean t j := by
  let S := insert 1 (t.divisors.filter fun r => Nat.Coprime r j)
  have mem (i : ℕ) : i ∈ S ↔ i ∣ t ∧ Nat.Coprime i j := by
    simp [S,Nat.mem_divisors,ht.ne']
  have a : clean t j ∈ S := S.max'_mem (by simp [S])
  obtain ⟨dv,cp⟩ := (mem _).mp a
  refine ⟨dv,cp,fun i hi co => ?_⟩
  have v := Nat.lcm_dvd hi dv
  have w := Nat.Coprime.of_dvd_left (Nat.lcm_dvd_mul i (clean t j))
    (Nat.coprime_mul_iff_left.mpr ⟨co,cp⟩)
  have lb := Nat.le_of_dvd (Nat.pos_of_dvd_of_pos v ht) (Nat.dvd_lcm_right i (clean t j))
  have ub : Nat.lcm i (clean t j) ≤ clean t j := le_max' S _ ((mem _).mpr ⟨v,w⟩)
  exact (le_antisymm ub lb) ▸ Nat.dvd_lcm_left i (clean t j)

theorem clean_mul (ht : 0 < t) (hh : 0 < h) (cp : Nat.Coprime t j) :
    clean (t*h) j = t * clean h j := by
  obtain ⟨dv,c,m⟩ := clean_spec (Nat.mul_pos ht hh) j
  obtain ⟨dh,ch,mh⟩ := clean_spec hh j
  apply Nat.dvd_antisymm
  · obtain ⟨a,b,ha,hb,he⟩ := Nat.dvd_mul.mp dv
    rw [← he] at c ⊢
    exact Nat.mul_dvd_mul ha (mh b hb (Nat.coprime_mul_iff_left.mp c).2)
  exact m _ (Nat.mul_dvd_mul_left t dh) (Nat.coprime_mul_iff_left.mpr ⟨cp,ch⟩)

theorem clean_mem (ht : 0 < t) (j : ℕ) (d : ℕ) :
    d ∈ (clean t j).divisors ↔ d ∣ t ∧ Nat.Coprime d j := by
  obtain ⟨dv,cp,m⟩ := clean_spec ht j
  rw [Nat.mem_divisors]
  exact ⟨fun ⟨h,_⟩ => ⟨h.trans dv,cp.of_dvd_left h⟩,
    fun ⟨h,c⟩ => ⟨m _ h c,(Nat.pos_of_dvd_of_pos dv ht).ne'⟩⟩

/-- A divisor d of t*h has a unique reconstruction from two coprime
    indices. The factors t and h themselves may share primes. -/
theorem split_divisor (ht : 0 < t) (hh : 0 < h) (hd : d ∣ t*h) :
    ∃ u ∈ t.divisors, ∃ j ∈ (clean h u).divisors, j * (t / clean t j * u) = d := by
  let g := d.gcd t
  let j := d/g
  let b := t/g
  have gp : 0 < g := Nat.gcd_pos_of_pos_right _ ht
  have gt : g ∣ t := Nat.gcd_dvd_right _ _
  have gd : g ∣ d := Nat.gcd_dvd_left _ _
  have bt : b*g = t := Nat.div_mul_cancel gt
  have jd : j*g = d := Nat.div_mul_cancel gd
  have bp : 0 < b := Nat.pos_of_ne_zero fun he => by rw [he,zero_mul] at bt; omega
  have co : Nat.Coprime b j := (Nat.coprime_div_gcd_div_gcd gp).symm
  have jh : j ∣ h := by
    apply co.symm.dvd_of_dvd_mul_left
    apply (Nat.mul_dvd_mul_iff_right gp).mp
    rw [jd,mul_right_comm b h g,bt]
    exact hd
  obtain ⟨ug,uc,_⟩ := clean_spec gp j
  refine ⟨clean g j,Nat.mem_divisors.mpr ⟨ug.trans gt,ht.ne'⟩,
    j,(clean_mem hh _ _).mpr ⟨jh,uc.symm⟩,?_⟩
  have ce : clean t j = b * clean g j := bt ▸ clean_mul bp gp co
  have eq : t / clean t j * clean g j = g := by
    apply Nat.eq_of_mul_eq_mul_left bp
    rw [mul_left_comm,← ce,Nat.div_mul_cancel (clean_spec ht j).1,bt]
  rw [eq,jd]

theorem coprime_divisor_cover (ht : 0 < t) (hh : 0 < h) :
    tau (t*h) ≤ ∑ u ∈ t.divisors, tau (clean h u) := by
  let S (u : ℕ) := (clean h u).divisors.image (fun j => j * (t / clean t j * u))
  have cov : (t*h).divisors ⊆ t.divisors.biUnion S := by
    intro d md
    obtain ⟨u,mu,j,mj,eq⟩ := split_divisor ht hh (Nat.mem_divisors.mp md).1
    exact mem_biUnion.mpr ⟨u,mu,mem_image.mpr ⟨j,mj,eq⟩⟩
  exact (card_le_card cov).trans (card_biUnion_le.trans (sum_le_sum fun _ _ => card_image_le))

variable {Q : Type} [Group Q] [Finite Q]

def cycDiv (Q : Type) [Group Q] [Finite Q] (d : ℕ) :=
  (cyclics (⊤ : Subgroup Q)).filter fun U : Subgroup Q => Nat.card U ∣ d

def Enough (Q : Type) [Group Q] [Finite Q] : Prop :=
  ∀ d : ℕ, d ∣ Nat.card Q → tau d ≤ (cycDiv Q d).card

def weight (t : ℕ) (U : Subgroup Q) := tau (clean t (Nat.card U))

def totalWeight (Q : Type) [Group Q] [Finite Q] (t : ℕ) :=
  ∑ U ∈ cyclics (⊤ : Subgroup Q), weight t U

theorem rearrange_weights (ht : 0 < t) (Q : Type) [Group Q] [Finite Q] :
    totalWeight Q t = ∑ u ∈ t.divisors, (cycDiv Q (clean (Nat.card Q) u)).card := by
  have eq (U : Subgroup Q) : (clean t (Nat.card U)).divisors =
      t.divisors.filter (fun u => Nat.card U ∣ clean (Nat.card Q) u) := by
    ext u
    rw [clean_mem ht,mem_filter,Nat.mem_divisors,and_iff_left ht.ne']
    apply and_congr_right
    intro _
    have dv := (clean_spec (Nat.card_pos (α := Q)) u).1
    have nz := (Nat.pos_of_dvd_of_pos dv Nat.card_pos).ne'
    rw [← and_iff_left nz (a := Nat.card U ∣ clean (Nat.card Q) u),← Nat.mem_divisors,
      clean_mem Nat.card_pos,and_iff_right U.card_subgroup_dvd_card,Nat.coprime_comm]
  unfold totalWeight weight tau cycDiv
  simp only [eq,card_filter]
  rw [sum_comm]

theorem quotient_weights (ht : 0 < t) (hQ : Enough Q) :
    tau (t * Nat.card Q) ≤ totalWeight Q t := by
  rw [rearrange_weights ht]
  exact (coprime_divisor_cover ht Nat.card_pos).trans
    (sum_le_sum fun u _ => hQ _ (clean_spec Nat.card_pos u).1)

theorem strict_weights (ht : 0 < t) (hQ : Enough Q)
    (rich : tau (Nat.card Q) < (cyclics (⊤ : Subgroup Q)).card) :
    tau (t * Nat.card Q) < totalWeight Q t := by
  rw [rearrange_weights ht]
  apply lt_of_le_of_lt (coprime_divisor_cover ht Nat.card_pos)
  apply sum_lt_sum (fun u _ => hQ _ (clean_spec Nat.card_pos u).1)
  refine ⟨1,Nat.mem_divisors.mpr ⟨one_dvd _,ht.ne'⟩,?_⟩
  have h := clean_spec (Nat.card_pos (α := Q)) 1
  rw [Nat.dvd_antisymm h.1 (h.2.2 _ dvd_rfl (Nat.coprime_one_right _)),cycDiv,
    filter_true_of_mem (fun (U : Subgroup Q) _ => U.card_subgroup_dvd_card)]
  exact rich

theorem enough_prime {p a : ℕ} (hp : p.Prime) (size : Nat.card Q = p^a) : Enough Q := by
  haveI := Fact.mk hp
  have pg := IsPGroup.of_card size
  intro d hd
  obtain ⟨b,_,rfl⟩ := (Nat.dvd_prime_pow hp).mp (hd.trans size.dvd)
  obtain ⟨H,_,ch⟩ := Sylow.exists_subgroup_le_card_pow_prime_of_le_card hp pg
    (show p^b ≤ Nat.card (⊤ : Subgroup Q) by rw [card_top]; exact Nat.le_of_dvd Nat.card_pos hd)
  rw [tau_prime_pow hp]
  apply (power_cyclic_count hp pg ch).1.trans
  apply card_le_card
  intro U hu
  obtain ⟨cy,le⟩ := (mem_cyclics _ _).mp hu
  exact mem_filter.mpr ⟨(mem_cyclics _ _).mpr ⟨cy,le_top⟩,(card_dvd_of_le le).trans ch.dvd⟩

theorem enough_cyclic (Q : Type) [Group Q] [Finite Q] [IsCyclic Q] : Enough Q := by
  intro d hd
  unfold tau
  apply card_le_card_of_surjOn (fun U : Subgroup Q => Nat.card U)
  intro i mi
  have hi := (Nat.mem_divisors.mp mi).1
  obtain ⟨U,hu⟩ := sizes_surj (G := Q)
    ⟨i,Nat.mem_divisors.mpr ⟨hi.trans hd,Nat.card_pos.ne'⟩⟩
  have eq : Nat.card U = i := congrArg Subtype.val hu
  exact ⟨U,mem_filter.mpr ⟨(mem_cyclics _ _).mpr ⟨inferInstance,le_top⟩,eq ▸ hi⟩,eq⟩

end
end CD
