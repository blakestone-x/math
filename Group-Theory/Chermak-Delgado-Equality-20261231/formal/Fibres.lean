import OddFamily

open Subgroup CD
namespace Spectrum
noncomputable section
open scoped Classical

variable {G D E B : Type} [Group G] [Group D] [Group E] [Group B]

def above (f : G →* D) (hf : Function.Surjective f) :
    Subgroup D ≃ {H : Subgroup G // f.ker ≤ H} where
  toFun H := ⟨H.comap f,ker_le_comap _ _⟩
  invFun H := H.val.map f
  left_inv _ := map_comap_eq_self_of_surjective hf _
  right_inv H := Subtype.ext ((comap_map_eq _ _).trans (sup_eq_left.mpr H.property))

def below (j : E →* G) (hj : Function.Injective j) :
    Subgroup E ≃ {H : Subgroup G // H ≤ j.range} where
  toFun K := ⟨K.map j, map_le_range _ _⟩
  invFun H := H.val.comap j
  left_inv _ := comap_map_eq_self_of_injective hj _
  right_inv H := Subtype.ext (map_comap_eq_self H.property)

theorem subtract [Finite G] [Finite D] (f : G →* D) (hf : Function.Surjective f) :
    total D + Nat.card {H : Subgroup G // ¬f.ker ≤ H} = total G := by
  unfold total
  rw [Nat.card_congr (above f hf),← Nat.card_sum]
  exact Nat.card_congr (Equiv.sumCompl _)

/-- Count the two intervals in a group and remove their overlap. -/
theorem fibres [Finite G] [Finite D] [Finite E] [Finite B]
    (f : G →* D) (j : E →* G) (g : E →* B)
    (hf : Function.Surjective f) (hj : Function.Injective j) (hg : Function.Surjective g)
    (ker : g.ker.map j = f.ker)
    (cut : ∀ H : Subgroup G, ¬f.ker ≤ H → H ≤ j.range) :
    total G + total B = total D + total E := by
  let e : {U : Subgroup E // ¬g.ker ≤ U} ≃ {U : Subgroup G // ¬f.ker ≤ U} := {
    toFun U := ⟨U.val.map j,by
      rw [← ker,map_le_iff_le_comap,comap_map_eq_self_of_injective hj]
      exact U.property⟩
    invFun H := ⟨H.val.comap j,by rw [← map_le_iff_le_comap,ker]; exact H.property⟩
    left_inv U := Subtype.ext (comap_map_eq_self_of_injective hj _)
    right_inv H := Subtype.ext (map_comap_eq_self (cut _ H.property)) }
  have h := Nat.card_congr e
  have h₁ := subtract f hf
  have h₂ := subtract g hg
  omega

theorem total_iso (e : G ≃* D) : total G = total D :=
  Nat.card_congr e.mapSubgroup.toEquiv

theorem total_cyc [Finite G] [IsCyclic G] {p a : ℕ} (hp : p.Prime)
    (sz : Nat.card G = p^a) : total G = a+1 := by
  haveI : IsMulCommutative G := ⟨IsCyclic.commutative⟩
  rw [← partition,abelian_good,cyclic_count,target,sz,tau_prime_pow hp]

/-- A subgroup avoiding the order-p layer of a cyclic kernel meets it trivially. -/
theorem avoids [Finite G] {p n : ℕ} (hp : p.Prime)
    (X K : Subgroup G) [IsCyclic X] (size : Nat.card X = p^n)
    (smallK : Nat.card K = p) (kx : K ≤ X)
    (H : Subgroup G) (no : ¬ K ≤ H) : Disjoint X H := by
  let L := X ⊓ H
  have ll := (show L ≤ X from inf_le_left)
  let U := K.subgroupOf X
  let V := L.subgroupOf X
  haveI : IsCyclic (⊤ : Subgroup X) :=
    isCyclic_of_injective _ (⊤ : Subgroup X).subtype_injective
  have pg := IsPGroup.of_card (p := p) size
  have cu : Nat.card U = p := (Nat.card_congr (subgroupOfEquivOfLe kx).toEquiv).trans smallK
  have no' : ¬U ≤ V := fun h => no (fun x hx => (h (show (⟨x,kx hx⟩ : X) ∈ U from hx)).2)
  have sub := (nested hp pg (K := ⊤) (le_top : U ≤ ⊤) (le_top : V ≤ ⊤)).resolve_left no'
  have d := (card_dvd_of_le sub).trans cu.dvd
  have one := ((Nat.dvd_prime hp).mp d).resolve_right (fun e =>
    no' (eq_of_le_of_card_ge sub (cu.trans e.symm).le).ge)
  have c : Nat.card L = 1 := (Nat.card_congr (subgroupOfEquivOfLe ll).symm.toEquiv).trans one
  exact disjoint_iff.mpr (Subgroup.card_eq_one.mp c)

theorem central_spec [Finite G] [Finite D] {p : ℕ} (hp : p.Prime)
    (f : G →* D) (hf : Function.Surjective f) (hk : f.ker = center G)
    (size : Nat.card D = p^2) : ∀ U : Subgroup G, Maximal U ↔ f.ker ≤ U := by
  haveI := Fact.mk hp
  have eq (H : Subgroup G) (le : center G ≤ H) :
      m H = Nat.card G * Nat.card (center G) := by
    have idx : (center G).index = p^2 := by
      rw [← hk,index_ker,MonoidHom.range_eq_top.mpr hf,card_top,size]
    have two (U : Subgroup G) (h : center G < U) (k : U < ⊤) :
        (center G).relindex U = p ∧ U.index = p := by
      have a := relindex_mul_index h.le
      rw [idx] at a
      have au : 1 < (center G).relindex U := by
        have pos : 0 < (center G).relindex U := Nat.pos_of_dvd_of_pos (relindex_dvd_card _ _) Nat.card_pos
        exact lt_of_le_of_ne pos (fun e => h.2 (relindex_eq_one.mp e.symm))
      have bu : 1 < U.index := one_lt_index_of_ne_top k.ne
      have t := (Nat.dvd_prime_pow hp).mp (dvd_of_mul_right_eq _ a)
      obtain ⟨i,hi,he⟩ := t
      interval_cases i
      · simp [he] at au
      · rw [he,pow_one,sq] at a
        exact ⟨he.trans (pow_one _),Nat.eq_of_mul_eq_mul_left hp.pos a⟩
      · rw [he] at a
        have := Nat.eq_of_mul_eq_mul_left (pow_pos hp.pos 2) (a.trans (mul_one _).symm)
        omega
    have tz : C (center G) = ⊤ := top_unique (fun x _ =>
      mem_centralizer_iff.mpr fun y hy => (mem_center_iff.mp hy x).symm)
    rcases le.eq_or_lt with h|h
    · change Nat.card H * Nat.card (C H) = _
      rw [← h,tz,card_top,mul_comm]
    rcases (le_top : H ≤ ⊤).eq_or_lt with k|k
    · rw [k,m,card_top,coe_top,centralizer_univ]
    obtain ⟨r,i⟩ := two H h k
    let Z := (center G).subgroupOf H
    haveI : IsCyclic (H ⧸ Z) := isCyclic_of_prime_card (p := p) (by
      rw [← index_eq_card]; exact r)
    haveI : IsMulCommutative H := ⟨⟨commutative_of_cyclic_center_quotient
      (QuotientGroup.mk' Z) (by
        rw [QuotientGroup.ker_mk']
        exact fun u hu => mem_center_iff.mpr fun v =>
          Subtype.ext (mem_center_iff.mp (show u.val ∈ center G from hu) v.val))⟩⟩
    have hc : H ≤ C H := H.le_centralizer
    have ht : C H ≠ ⊤ := by
      intro he
      apply h.2
      exact fun x hx => mem_center_iff.mpr (fun y =>
        (mem_centralizer_iff.mp (show y ∈ C H from he.symm ▸ mem_top y) x hx).symm)
    have ic := (two (C H) (h.trans_le hc) (lt_top_iff_ne_top.mpr ht)).2
    have eqc := eq_of_le_of_card_ge hc
      (le_of_eq (Nat.eq_of_mul_eq_mul_right hp.pos (by
        calc
          Nat.card (C H) * p = Nat.card G := ic ▸ (C H).card_mul_index
          _ = Nat.card H * p := (i ▸ H.card_mul_index).symm)))
    have ck := rel_card h.le
    rw [r] at ck
    change Nat.card H * Nat.card (C H) = _
    rw [← eqc,← H.card_mul_index,i]
    calc
      _ = Nat.card H * (Nat.card (center G) * p) := by rw [ck]
      _ = _ := by ring
  have spec (U : Subgroup G) : Maximal U ↔ f.ker ≤ U := by
    rw [hk]
    refine ⟨contains_center,fun h V => ?_⟩
    obtain ⟨W,hw⟩ := Finite.card_pos_iff.mp (good_pos G)
    exact (hw V).trans ((eq W (contains_center hw)).trans (eq _ h).symm).le
  exact spec

theorem central_good [Finite G] [Finite D] {p : ℕ} (hp : p.Prime)
    (f : G →* D) (hf : Function.Surjective f) (hk : f.ker = center G)
    (size : Nat.card D = p^2) : good G = total D := by
  have spec := central_spec hp f hf hk size
  exact (Nat.card_congr (Equiv.subtypeEquiv (Equiv.refl _) spec)).trans
    (Nat.card_congr (above f hf).symm)
end
end Spectrum
