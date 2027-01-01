import NilWeights
open Subgroup Finset
namespace CD
noncomputable section
open scoped Classical
variable {G Q : Type} [Group G] [Group Q] [Finite G] [Finite Q] {n j t a b : ℕ}

theorem tau_over_index (ha : 0 < a) (hb : 0 < b) : tau (a*b) ≤ a*tau b := by
  apply (coprime_divisor_cover ha hb).trans
  have small (u : ℕ) : tau (clean b u) ≤ tau b :=
    card_le_card (Nat.divisors_subset_of_dvd hb.ne' (clean_spec hb u).1)
  calc
    _ ≤ ∑ _u ∈ a.divisors, tau b := sum_le_sum fun u _ => small u
    _ = a.divisors.card * tau b := by simp
    _ ≤ _ := Nat.mul_le_mul_right _ (Nat.card_divisors_le_self a)

theorem stripped_coprime (hn : 0 < n) (cp : t.Coprime j) :
    (n / clean n j).Coprime t := by
  obtain ⟨dv,co,m⟩ := clean_spec hn j
  let d := (n / clean n j).gcd t
  have hd : d ∣ n / clean n j := Nat.gcd_dvd_left _ _
  have dt : d ∣ t := Nat.gcd_dvd_right _ _
  have dv' : clean n j * d ∣ n :=
    (Nat.mul_dvd_mul_left (clean n j) hd).trans (Nat.mul_div_cancel' dv).dvd
  have x := m _ dv' (Nat.coprime_mul_iff_left.mpr ⟨co,cp.of_dvd_left dt⟩)
  rw [← mul_one (clean n j)] at x
  exact Nat.dvd_one.mp ((Nat.mul_dvd_mul_iff_left
    (Nat.mul_pos (Nat.pos_of_dvd_of_pos dv hn) Nat.one_pos)).mp (by simpa using x))

theorem clean_product (ha : 0 < a) (hb : 0 < b) (j : ℕ) :
    clean (a*b) j = clean a j * clean b j := by
  obtain ⟨dv,c,m⟩ := clean_spec (Nat.mul_pos ha hb) j
  obtain ⟨da,ca,ma⟩ := clean_spec ha j
  obtain ⟨db,cb,mb⟩ := clean_spec hb j
  apply Nat.dvd_antisymm
  · obtain ⟨u,v,hu,hv,eq⟩ := Nat.dvd_mul.mp dv
    rw [← eq] at c ⊢
    obtain ⟨l,r⟩ := Nat.coprime_mul_iff_left.mp c
    exact Nat.mul_dvd_mul (ma u hu l) (mb v hv r)
  exact m _ (Nat.mul_dvd_mul da db) (Nat.coprime_mul_iff_left.mpr ⟨ca,cb⟩)

theorem prime_hall {p a : ℕ} (hp : p.Prime) (size : Nat.card G = p^a) (j : ℕ) :
    ∃ H : Subgroup G, Nat.card H = clean (Nat.card G) j ∧
      ∀ x : G, x ∈ H ↔ (orderOf x).Coprime j := by
  obtain ⟨dv,co,m⟩ := clean_spec (Nat.card_pos (α := G)) j
  by_cases cp : p.Coprime j
  · have good : (Nat.card G).Coprime j := size.symm ▸ cp.pow_left a
    refine ⟨⊤,card_top.trans (Nat.dvd_antisymm (m _ dvd_rfl good) dv),fun x => ?_⟩
    exact iff_of_true (mem_top x) (good.of_dvd_left (_root_.orderOf_dvd_natCard x))
  have one (d : ℕ) (hd : d ∣ Nat.card G) (h : d.Coprime j) : d = 1 := by
    obtain ⟨k,_,rfl⟩ := (Nat.dvd_prime_pow hp).mp (hd.trans size.dvd)
    by_cases e : k = 0
    · rw [e,pow_zero]
    exact (cp (h.of_dvd_left (dvd_pow_self p e))).elim
  refine ⟨⊥,card_bot.trans (one _ dv co).symm,fun x => ?_⟩
  rw [mem_bot]
  exact ⟨fun he => by rw [he,orderOf_one]; simp,fun h =>
    orderOf_eq_one_iff.mp (one _ (_root_.orderOf_dvd_natCard x) h)⟩

theorem hall_part (G : Type) [Group G] [Finite G] [Group.IsNilpotent G] (j : ℕ) :
    ∃ H : Subgroup G, Nat.card H = clean (Nat.card G) j ∧
      ∀ x : G, x ∈ H ↔ (orderOf x).Coprime j := by
  generalize hn : Nat.card G = n
  induction n using Nat.strong_induction_on generalizing G with
  | h n ih =>
    by_cases one : Nat.card G = 1
    · subst n
      exact prime_hall Nat.prime_two (one.trans (pow_zero 2).symm) j
    have hp := Nat.minFac_prime one
    obtain ⟨A,B,_,_,_,_,_,⟨e⟩,⟨_,ca⟩,_,cp,sm⟩ := split G _ hp (Nat.minFac_dvd _)
    obtain ⟨X,hx,mx⟩ := prime_hall hp ca j
    obtain ⟨Y,hy,my⟩ := ih _ (sm.trans_eq hn) B rfl
    refine ⟨(X.prod Y).map e.toMonoidHom,?_,?_⟩
    · rw [card_map_of_injective e.injective,card_prod_sub,hx,hy,← hn,
        ← Nat.card_congr e.toEquiv,Nat.card_prod,clean_product Nat.card_pos Nat.card_pos]
    intro x
    obtain ⟨⟨u,v⟩,rfl⟩ := e.surjective x
    have co : (orderOf u).Coprime (orderOf v) :=
      (cp.of_dvd_left (_root_.orderOf_dvd_natCard u)).of_dvd_right (_root_.orderOf_dvd_natCard v)
    rw [Subgroup.mem_map_equiv,e.symm_apply_apply,mem_prod,mx,my,show orderOf (e (u,v)) = orderOf (u,v) from orderOf_injective e.toMonoidHom e.injective _,Prod.orderOf,
      co.lcm_eq_mul,Nat.coprime_mul_iff_left]

theorem normal_hall (N : Subgroup G) [N.Normal] [Group.IsNilpotent N] (j : ℕ) :
    ∃ R : Subgroup G, R ≤ N ∧ R.Normal ∧ Group.IsNilpotent R ∧
      Nat.card R = clean (Nat.card N) j := by
  obtain ⟨S,cs,ms⟩ := hall_part N j
  refine ⟨S.map N.subtype,map_subtype_le _,?_,?_,
    (card_map_of_injective N.subtype_injective).trans cs⟩
  · constructor
    rintro _ ⟨x,hx,rfl⟩ g
    let y : N := ⟨g*x*g⁻¹,(inferInstance : N.Normal).conj_mem _ x.2 g⟩
    refine ⟨y,(ms y).mpr ?_,rfl⟩
    have eq : orderOf y = orderOf x := by
      rw [← Subgroup.orderOf_coe y,← Subgroup.orderOf_coe x]
      exact orderOf_injective (MulAut.conj g).toMonoidHom (MulAut.conj g).injective (x : G)
    rw [eq]
    exact (ms x).mp hx
  exact (Group.isNilpotent_congr (S.equivMapOfInjective N.subtype N.subtype_injective)).mp
    inferInstance
end
end CD
