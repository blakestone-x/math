import Orbit
open Subgroup Finset
namespace CD
noncomputable section
open scoped Classical
variable {G : Type} [Group G] [Finite G] {a b : ℕ}

def pool (G : Type) [Finite G] : Finset G := @Finset.univ G (Fintype.ofFinite G)
omit [Group G] in
@[simp] theorem in_pool (x : G) : x ∈ pool G := by letI := Fintype.ofFinite G; exact mem_univ x
def roots (G : Type) [Group G] [Finite G] (a : ℕ) := (pool G).filter (fun x => x^a = 1)
@[simp] theorem in_roots (x : G) : x ∈ roots G a ↔ x^a = 1 := by simp [roots]
def powFiber (a : ℕ) (y : G) := (pool G).filter (fun x => x^a = y)
@[simp] theorem in_powFiber (x y : G) : x ∈ powFiber a y ↔ x^a = y := by simp [powFiber]

theorem fiber_translate (co : a.Coprime b) {y : G} (hy : y^b = 1) :
    (powFiber a y).card = ((roots G a).filter (fun x => x ∈ centralizer {y})).card := by
  obtain ⟨k,hk⟩ := exists_pow_eq_self_of_coprime (co.of_dvd_right (orderOf_dvd_of_pow_eq_one hy))
  have ky : (y^k)^a = y := by rw [← pow_mul,mul_comm,pow_mul,hk]
  apply card_nbij' (fun x => x*(y^k)⁻¹) (fun x => x*y^k)
  · intro x hx
    have eq := (in_powFiber _ _).mp hx
    have xy : Commute x y := eq ▸ Commute.self_pow _ _
    rw [mem_filter,in_roots,((xy.pow_right _).inv_right).mul_pow,eq,inv_pow,ky,
      mul_inv_cancel,mem_centralizer_singleton_iff]
    exact ⟨rfl, (xy.symm.mul_right (Commute.self_pow y k).inv_right).eq.symm⟩
  · intro x hx
    rw [mem_filter,in_roots,mem_centralizer_singleton_iff] at hx
    have xy : Commute y x := hx.2.symm
    rw [in_powFiber,(xy.symm.pow_right _).mul_pow,hx.1,ky,one_mul]
  · intro x _; simp
  · intro x _; simp

theorem fiber_size (co : a.Coprime b) {y : G} (hy : y^b = 1) :
    (powFiber a y).card = (roots (centralizer {y}) a).card := by
  rw [fiber_translate co hy,eq_comm]
  apply card_bij (fun (x : centralizer {y}) _ => (x : G))
  · intro x hx
    rw [mem_filter,in_roots]
    exact ⟨congrArg (fun v : centralizer {y} => (v : G)) ((in_roots _).mp hx), x.2⟩
  · intro x _ z _ eq; exact Subtype.ext eq
  · intro x hx
    rw [mem_filter,in_roots] at hx
    exact ⟨⟨x,hx.2⟩,(in_roots _).mpr (Subtype.ext hx.1),rfl⟩

theorem root_sum (a b : ℕ) :
    (roots G (a*b)).card = ∑ y ∈ roots G b, (powFiber a y).card := by
  have mem (x : G) (hx : x ∈ roots G (a*b)) : x^a ∈ roots G b := by
    rw [in_roots,← pow_mul]; exact (in_roots _).mp hx
  have eq (y : G) (hy : y ∈ roots G b) :
      ((roots G (a*b)).filter (fun x => x^a = y)) = powFiber a y := by
    ext x
    rw [mem_filter,in_powFiber,in_roots,pow_mul]
    exact and_iff_right_of_imp (fun e => e.symm ▸ (in_roots _).mp hy)
  have h := sum_fiberwise_of_maps_to (g := fun x : G => x^a) mem (fun _ => (1 : ℕ))
  simp only [sum_const,smul_eq_mul,mul_one] at h
  exact h.symm.trans (sum_congr rfl fun y hy => congrArg Finset.card (eq y hy))

theorem fiber_invariant {x y : G} (h : IsConj x y) :
    (powFiber a x).card = (powFiber a y).card := by
  obtain ⟨c,rfl⟩ := isConj_iff.mp h
  let f := MulAut.conj c
  change _ = (powFiber a (f x)).card
  apply card_nbij' f f.symm
  · intro z hz; rw [in_powFiber,← map_pow,(in_powFiber _ _).mp hz]
  · intro z hz; rw [in_powFiber,← map_pow,(in_powFiber _ _).mp hz]; simp
  · intro z _; simp
  · intro z _; simp

theorem orbit_formula (y : G) :
    Nat.card (ConjClasses.mk y).carrier * Nat.card (centralizer {y}) = Nat.card G := by
  rw [← ConjAct.orbit_eq_carrier_conjClasses,nat_card_centralizer_nat_card_stabilizer]
  letI := Fintype.ofFinite G
  simp only [Nat.card_eq_fintype_card]
  rw [MulAction.card_orbit_mul_card_stabilizer_eq_card_group,ConjAct.card]

def zroots (G : Type) [Group G] [Finite G] (b : ℕ) :=
  (roots G b).filter (fun y => y ∈ center G)

theorem separate (co : a.Coprime b)
    (step : ∀ y : G, y ∉ center G →
      a.gcd (Nat.card (centralizer {y})) ∣ (roots (centralizer {y}) a).card) :
    ∃ u : ℕ, a.gcd (Nat.card G) ∣ u ∧
      (roots G (a*b)).card = (zroots G b).card * (roots G a).card + u := by
  let L := (roots G b).filter (fun y => y ∉ center G)
  have zsum : ∑ y ∈ zroots G b, (powFiber a y).card =
      (zroots G b).card * (roots G a).card := by
    apply (sum_congr rfl (g := fun _ => (roots G a).card) ?_).trans
    · simp
    intro y hy
    obtain ⟨r,z⟩ := mem_filter.mp hy
    rw [fiber_translate co ((in_roots _).mp r),
      centralizer_eq_top_iff_subset.mpr (Set.singleton_subset_iff.mpr z)]
    simp
  refine ⟨∑ y ∈ L, (powFiber a y).card, ?_,?_⟩
  · letI := Fintype.ofFinite (ConjClasses G)
    rw [← sum_fiberwise L ConjClasses.mk (fun y => (powFiber a y).card)]
    apply dvd_sum
    intro c _
    let F := L.filter (fun y => ConjClasses.mk y = c)
    by_cases ne : F.Nonempty
    · obtain ⟨y,hy⟩ := ne
      obtain ⟨my,rfl⟩ := mem_filter.mp hy
      obtain ⟨ry,ny⟩ := mem_filter.mp my
      have conj (x : G) (hx : x ∈ F) : IsConj x y :=
        ConjClasses.mk_eq_mk_iff_isConj.mp (mem_filter.mp hx).2
      have fe : (F : Set G) = (ConjClasses.mk y).carrier := by
        rw [ConjClasses.carrier_eq_preimage_mk]
        ext x
        change x ∈ F ↔ ConjClasses.mk x = ConjClasses.mk y
        refine ⟨fun h => (mem_filter.mp h).2,fun h => ?_⟩
        have v := ConjClasses.mk_eq_mk_iff_isConj.mp h
        have w := IsConj.pow b v
        rw [(in_roots _).mp ry] at w
        exact mem_filter.mpr ⟨mem_filter.mpr ⟨(in_roots _).mpr
          (w.eq_of_right_mem_center (Set.one_mem_center)),fun hz => ny
          ((v.eq_of_left_mem_center hz) ▸ hz)⟩,h⟩
      have cf : F.card * Nat.card (centralizer {y}) = Nat.card G := by
        have h := orbit_formula y
        rw [← fe,Finset.coe_sort_coe,Nat.card_eq_fintype_card,Fintype.card_coe] at h
        exact h
      change _ ∣ ∑ x ∈ F, (powFiber a x).card
      rw [sum_congr rfl (fun x hx => fiber_invariant (a := a) (conj x hx)),
        sum_const,smul_eq_mul,fiber_size co ((in_roots _).mp ry),← cf]
      exact (Nat.gcd_mul_dvd_mul_gcd _ _ _).trans
        (Nat.mul_dvd_mul (Nat.gcd_dvd_right _ _) (step y ny))
    · change _ ∣ ∑ x ∈ F, (powFiber a x).card
      rw [not_nonempty_iff_eq_empty.mp ne,sum_empty]
      exact dvd_zero _
  · rw [root_sum,← zsum]
    exact (sum_filter_add_sum_filter_not (roots G b) (fun y => y ∈ center G)
      (fun y => (powFiber a y).card)).symm

theorem zroots_coprime {p : ℕ} (hp : p.Prime) (co : p.Coprime b) :
    p.Coprime (zroots G b).card := by
  let Z : Subgroup G := {
    carrier := {x | x^b = 1 ∧ x ∈ center G}
    one_mem' := ⟨one_pow b, (center G).one_mem⟩
    mul_mem' := by
      intro x y hx hy
      have h : Commute x y := mem_center_iff.mp hy.2 x
      exact ⟨by rw [h.mul_pow,hx.1,hy.1,one_mul], (center G).mul_mem hx.2 hy.2⟩
    inv_mem' := by
      intro x hx
      exact ⟨by rw [inv_pow,hx.1,inv_one],(center G).inv_mem hx.2⟩ }
  have eq : (zroots G b : Set G) = (Z : Set G) := by
    ext x
    simp [zroots,Z]
  have h : (zroots G b).card = Nat.card Z := by
    change _ = Nat.card (Z : Set G)
    rw [← eq,coe_sort_coe,Nat.card_eq_fintype_card,Fintype.card_coe]
  rw [h,hp.coprime_iff_not_dvd]
  intro dv
  haveI := Fact.mk hp
  obtain ⟨x,hx⟩ := exists_prime_orderOf_dvd_card' p dv
  exact hp.coprime_iff_not_dvd.mp co (hx ▸ orderOf_dvd_of_pow_eq_one
    (show x^b = 1 from Subtype.ext x.2.1))

/-- Partition a root count according to the cyclic subgroup generated. -/
theorem root_formula (G : Type) [Group G] [Finite G] (a : ℕ) :
    (roots G a).card = ∑ U ∈ cycDiv G a, (Nat.card U).totient := by
  have onR : Set.MapsTo (fun x : G => zpowers x) (roots G a) (cycDiv G a) := by
    intro x hx
    haveI := (zpowers x).isCyclic_iff_exists_zpowers_eq_top.mpr ⟨x,rfl⟩
    simp [cycDiv, Nat.card_zpowers,orderOf_dvd_iff_pow_eq_one,(in_roots _).mp hx]
    infer_instance
  rw [card_eq_sum_card_fiberwise onR]
  apply sum_congr rfl
  intro U hu
  obtain ⟨mem,dv⟩ := mem_filter.mp hu
  haveI := ((mem_cyclics _ _).mp mem).1
  letI := Fintype.ofFinite U
  have h := IsCyclic.card_orderOf_eq_totient (α := U)
    (show Nat.card U ∣ Fintype.card U by rw [Nat.card_eq_fintype_card])
  rw [← h,eq_comm]
  apply card_bij (fun (x : U) _ => (x : G))
  · intro x hx
    have eq : orderOf (x : G) = Nat.card U :=
      (orderOf_injective U.subtype U.subtype_injective x).trans (mem_filter.mp hx).2
    rw [mem_filter,in_roots,← orderOf_dvd_iff_pow_eq_one,eq]
    exact ⟨dv,eq_of_le_of_card_ge (zpowers_le.mpr x.2) (by rw [Nat.card_zpowers,eq])⟩
  · intro x _ y _ eq; exact Subtype.ext eq
  · intro x hx
    have eq := (mem_filter.mp hx).2
    let u : U := ⟨x,eq ▸ mem_zpowers _⟩
    refine ⟨u,mem_filter.mpr ⟨mem_univ _,?_⟩,rfl⟩
    rw [← orderOf_injective U.subtype U.subtype_injective u,← Nat.card_zpowers]
    exact congrArg Nat.card (congrArg (fun H : Subgroup G => ↥H) eq)

theorem root_descent {p r s : ℕ} (hp : p.Prime) (rs : r ≤ s)
    (dv : p^r ∣ (roots G (p^s)).card) : p^r ∣ (roots G (p^r)).card := by
  let L := cycDiv G (p^s)
  have filt : L.filter (fun U : Subgroup G => Nat.card U ∣ p^r) = cycDiv G (p^r) := by
    ext U
    simp only [L,cycDiv,mem_filter]
    exact ⟨fun h => ⟨h.1.1,h.2⟩,fun h => ⟨⟨h.1,h.2.trans (pow_dvd_pow _ rs)⟩,h.2⟩⟩
  rw [root_formula,← filt]
  rw [root_formula,← sum_filter_add_sum_filter_not L (fun U : Subgroup G => Nat.card U ∣ p^r)] at dv
  refine (Nat.dvd_add_left ?_).mp dv
  apply dvd_sum
  intro U hu
  obtain ⟨m,no⟩ := mem_filter.mp hu
  obtain ⟨k,_,eq⟩ := (Nat.dvd_prime_pow hp).mp (mem_filter.mp m).2
  rw [eq,Nat.pow_dvd_pow_iff_le_right hp.one_lt] at no
  rw [eq,Nat.totient_prime_pow hp (by omega)]
  exact dvd_mul_of_dvd_left (pow_dvd_pow p (by omega)) _

theorem full_roots (G : Type) [Group G] [Finite G] :
    (roots G (Nat.card G)).card = Nat.card G := by
  letI := Fintype.ofFinite G
  have eq : roots G (Nat.card G) = univ := by ext; simp [pow_card_eq_one']
  rw [eq,card_univ,Nat.card_eq_fintype_card]

theorem smaller_centralizer {y : G} (hy : y ∉ center G) :
    Nat.card (centralizer {y}) < Nat.card G := by
  by_contra! h
  have eq : centralizer {y} = ⊤ := eq_of_le_of_card_ge le_top (card_top.le.trans h)
  exact hy (centralizer_eq_top_iff_subset.mp eq (Set.mem_singleton y))

/-- First count p-elements in the entire group, then remove larger orders. -/
theorem prime_roots (G : Type) [Group G] [Finite G] {p : ℕ} (hp : p.Prime) (r : ℕ) :
    (p^r).gcd (Nat.card G) ∣ (roots G (p^r)).card := by
  generalize hn : Nat.card G = n
  induction n using Nat.strong_induction_on generalizing G r with
  | h n ih =>
    let s := n.factorization p
    have pos : 0 < n := hn ▸ Nat.card_pos (α := G)
    have co := Nat.coprime_ordCompl hp pos.ne'
    obtain ⟨u,ud,eq⟩ := separate (G := G) (co.pow_left s)
      (fun y hy => ih _ ((smaller_centralizer hy).trans_eq hn) _ s rfl)
    have dv : p^s ∣ n := Nat.ordProj_dvd n p
    rw [hn,Nat.gcd_eq_left dv] at ud
    rw [show p^s * (n / p^s) = n from Nat.ordProj_mul_ordCompl_eq_self n p,
      ← hn,full_roots,hn] at eq
    have all : p^s ∣ (roots G (p^s)).card :=
      ((zroots_coprime (G := G) hp co).pow_left s).dvd_of_dvd_mul_left
        ((Nat.dvd_add_left ud).mp (eq ▸ dv))
    rcases le_total r s with rs|sr
    · have small := (hp.pow_dvd_iff_le_factorization pos.ne').mpr rs
      rw [Nat.gcd_eq_left small]
      exact root_descent hp rs ((pow_dvd_pow p rs).trans all)
    have gd : (p^r).gcd n ∣ p^s := by
      obtain ⟨k,_,e⟩ := (Nat.dvd_prime_pow hp).mp (Nat.gcd_dvd_left (p^r) n)
      rw [e]
      exact pow_dvd_pow p ((hp.pow_dvd_iff_le_factorization pos.ne').mp
        (e ▸ Nat.gcd_dvd_right (p^r) n))
    have re : roots G (p^r) = roots G (p^s) := by
      ext x
      rw [in_roots,in_roots,← orderOf_dvd_iff_pow_eq_one,← orderOf_dvd_iff_pow_eq_one]
      exact ⟨fun h => (Nat.dvd_gcd h (hn ▸ orderOf_dvd_natCard x)).trans gd,
        fun h => h.trans (pow_dvd_pow p sr)⟩
    rw [re]
    exact gd.trans all

/-- Frobenius divisibility for arbitrary finite groups and positive exponents. -/
theorem frobenius_roots (G : Type) [Group G] [Finite G] (m : ℕ) (hm : 0 < m) :
    m.gcd (Nat.card G) ∣ (roots G m).card := by
  rw [Nat.dvd_iff_prime_pow_dvd_dvd]
  intro p k hp dv
  obtain ⟨d,e⟩ := Nat.dvd_gcd_iff.mp dv
  let s := m.factorization p
  have div := Nat.dvd_gcd (pow_dvd_pow p ((hp.pow_dvd_iff_le_factorization hm.ne').mp d)) e
  obtain ⟨u,ud,eq⟩ := separate (G := G) ((Nat.coprime_ordCompl hp hm.ne').pow_left s)
    (fun _ _ => prime_roots _ hp _)
  rw [show p^s * (m / p^s) = m from Nat.ordProj_mul_ordCompl_eq_self m p] at eq
  rw [eq]
  exact div.trans (dvd_add (dvd_mul_of_dvd_right (prime_roots G hp s) _) ud)

theorem root_lower (G : Type) [Group G] [Finite G] {m : ℕ} (d : m ∣ Nat.card G) :
    m ≤ (roots G m).card := by
  have h := frobenius_roots G m (Nat.pos_of_dvd_of_pos d Nat.card_pos)
  rw [Nat.gcd_eq_left d] at h
  exact Nat.le_of_dvd (card_pos.mpr ⟨1,(in_roots _).mpr (one_pow _)⟩) h

end
end CD
