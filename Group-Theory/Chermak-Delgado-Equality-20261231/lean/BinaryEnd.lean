import BinaryDescent
open Subgroup
namespace CD
noncomputable section
variable {G : Type} [Group G] [Finite G] {a b c x y : G} {D : Subgroup G}

omit [Finite G] in
theorem fourth_axis (cd : Nat.card D = 8) (ad : a ∈ D) (oa : orderOf a = 4)
    (bd : b ∈ D) (nd : b ∉ zpowers a) (vd : c ∈ D) (nv : c ∉ zpowers a) :
    b*c⁻¹ ∈ zpowers a := by
  have eq : (zpowers a).relindex D = 2 := by
    have m := rel_card (zpowers_le.mpr ad)
    rw [Nat.card_zpowers,oa,cd] at m
    omega
  have k : (⟨b,bd⟩ : D) * (⟨c,vd⟩ : D)⁻¹ ∈ (zpowers a).subgroupOf D := by
    rw [mul_mem_iff_of_index_two eq,inv_mem_iff]
    exact iff_of_false nd nv
  exact k

omit [Finite G] in
theorem axis_centralizer (cd : Nat.card D = 8) (ad : a ∈ D) (oa : orderOf a = 4)
    (bd : b ∈ D) (nc : a*b ≠ b*a) (vd : c ∈ D) (cm : a*c = c*a) : c ∈ zpowers a := by
  by_contra nv
  have nd : b ∉ zpowers a := fun h => nc
    ((zpowers a).mul_comm_of_mem_isMulCommutative (mem_zpowers _) h)
  have t := (zpowers a).mul_comm_of_mem_isMulCommutative (mem_zpowers _)
    (fourth_axis cd ad oa bd nd vd nv)
  apply nc
  apply mul_right_cancel (b := c⁻¹)
  have f := (show Commute a c from cm).inv_right.eq
  rw [mul_assoc,t,mul_assoc,← f,mul_assoc]

/-- A noncommuting order-four pair with central intersection of size two
    cannot consist of squares if its order-eight subgroup is normal. -/
theorem no_square_pair [D.Normal] [Group.IsNilpotent G]
    (cd : Nat.card D = 8) (ad : a ∈ D) (bd : b ∈ D)
    (oa : orderOf a = 4) (ob : orderOf b = 4) (sa : ∃ g : G, a = g^2)
    (sb : ∃ g : G, b = g^2) (cent : zpowers a ⊓ zpowers b ≤ center G)
    (small : Nat.card ↥(zpowers a ⊓ zpowers b) ≤ 2) : a*b = b*a := by
  by_contra nc
  have both (n : ℕ) (u : G) (ud : u ∈ D) (hu : u ∈ upperCentralSeries G n) :
      u ∈ zpowers a ⊓ zpowers b := by
    induction n generalizing u with
    | zero =>
      rw [upperCentralSeries_zero,mem_bot] at hu
      rw [hu]; exact one_mem _
    | succ n ih =>
      have comm (g : G) : g^2*u = u*g^2 := by
        let w := u*g*u⁻¹*g⁻¹
        have wd : w ∈ D := by
          rw [show w = u*(g*u⁻¹*g⁻¹) by unfold w; group]
          exact D.mul_mem ud ((inferInstance : D.Normal).conj_mem _ (D.inv_mem ud) g)
        have wmem := ih w wd (mem_upperCentralSeries_succ_iff.mp hu g)
        have ow := orderOf_dvd_natCard (⟨w,wmem⟩ : ↥(zpowers a ⊓ zpowers b))
        rw [orderOf_mk] at ow
        have le := (Nat.le_of_dvd Nat.card_pos ow).trans small
        have pw : w^2 = 1 := by
          have pos := orderOf_pos w
          apply kill_dvd _ (pow_orderOf_eq_one w)
          interval_cases h : orderOf w <;> decide
        have sw : u*g = w*(g*u) := by unfold w; group
        have cw := mem_center_iff.mp (cent wmem) g
        rw [sq,← mul_assoc u,sw,mul_assoc w,mul_assoc g u,sw,← mul_assoc w g,
          mul_assoc w g,← mul_assoc g w,cw,mul_assoc w g,← mul_assoc w w,← sq w,pw,one_mul,mul_assoc]
      obtain ⟨g,hg⟩ := sa
      obtain ⟨h,hh⟩ := sb
      exact ⟨axis_centralizer cd ad oa bd nc ud (hg ▸ comm g),
        axis_centralizer cd bd ob ad (Ne.symm nc) ud (hh ▸ comm h)⟩
  obtain ⟨n,hn⟩ := Group.IsNilpotent.nilpotent' (G := G)
  have ab := (both n a ad (by rw [hn]; exact mem_top _)).2
  exact nc ((zpowers b).mul_comm_of_mem_isMulCommutative ab (mem_zpowers _))


theorem three_axes (pg : IsPGroup 2 G) (cd : Nat.card D = 8)
    (ad : a ∈ D) (bd : b ∈ D) (vd : c ∈ D)
    (oa : orderOf a = 4) (ob : orderOf b = 4) (oc : orderOf c = 4)
    (ba : b ∉ zpowers a) (ca : c ∉ zpowers a) (cb : c ∉ zpowers b)
    (ab : a*b = b*a) : False := by
  have squares {r s : G} (rd : r ∈ D) (sd : s ∈ D) (or' : orderOf r = 4)
      (os : orderOf s = 4) : r^2 = s^2 :=
    congrArg D.subtype (order_four_squares cd ((orderOf_mk _ rd).trans or')
      ((orderOf_mk _ sd).trans os))
  have u := fourth_axis cd ad oa vd ca bd ba
  have cm : Commute c b := by
    have v : c*b⁻¹ ∈ centralizer ({b} : Set G) := zpowers_le.mpr
      (mem_centralizer_singleton_iff.mpr ab) u
    have w := mem_centralizer_singleton_iff.mp v
    change c*b = b*c
    calc
      _ = c*b⁻¹*b*b := by group
      _ = _ := by rw [w]; group
  have low : orderOf (c*b⁻¹) ≤ 2 := by
    apply Nat.le_of_dvd (by decide)
    apply orderOf_dvd_of_pow_eq_one
    rw [cm.inv_right.mul_pow,inv_pow,squares vd bd oc ob,mul_inv_cancel]
  haveI := (zpowers a).isCyclic_iff_exists_zpowers_eq_top.mpr ⟨a,rfl⟩
  have r := in_smaller Nat.prime_two pg u ((zpowers a).pow_mem (mem_zpowers _) 2)
    (by rw [orderOf_pow,oa]; exact low)
  rw [squares ad bd oa ob] at r
  exact cb (((zpowers b).mul_mem_cancel_right (inv_mem (mem_zpowers _))).mp
    (zpowers_le.mpr ((zpowers b).pow_mem (mem_zpowers _) 2) r))

theorem binary_end {k : ℕ} (pos : 0 < k)
    (h : Covers (zpowers x) (zpowers y))
    (v : Covers (zpowers x) (zpowers (x*y)))
    (w : Covers (zpowers y) (zpowers (x*y)))
    (ox : orderOf x = 2^(k+2)) (oy : orderOf y = 2^(k+2)) (ov : orderOf (x*y) = 2^(k+2))
    (ci : Nat.card ↥(zpowers x ⊓ zpowers y) = 2) : False := by
  haveI := Fact.mk Nat.prime_two
  have size : Nat.card G = 2^(2*k+3) := by
    have eq := h.order
    rw [Nat.card_zpowers,Nat.card_zpowers,ox,oy,ci,← pow_add,
      show k+2+(k+2)=1+(2*k+3) by omega,pow_add,pow_one] at eq
    exact Nat.eq_of_mul_eq_mul_left (by decide) eq.symm
  have pg := IsPGroup.of_card size
  haveI := pg.isNilpotent
  obtain ⟨D,nd,cd,inc⟩ := last_layer ox oy ci.le size
  haveI := nd
  let f := fun g : G => g^(2^k)
  have sub (g : G) : zpowers (f g) ≤ zpowers g := zpowers_le.mpr (pow_mem (mem_zpowers _) _)
  have power {g : G} (hg : orderOf g = 2^(k+2)) : orderOf (f g) = 4 := by
    unfold f
    rw [orderOf_pow,hg,pow_add,Nat.gcd_eq_right (dvd_mul_right _ _),
      Nat.mul_div_cancel_left _ (by positivity)]
    decide
  have square (g : G) : ∃ z : G, f g = z^2 :=
    ⟨g^(2^(k-1)),by rw [← pow_mul,← pow_succ,Nat.sub_add_cancel pos]⟩
  have outside {u z : G} (cv : Covers (zpowers u) (zpowers z))
      (ou : orderOf u = 2^(k+2)) (oz : orderOf z = 2^(k+2)) : f z ∉ zpowers (f u) := by
    intro m
    have b := card_le_of_le (le_inf ((sub u) (m) |> zpowers_le.mpr) (sub z))
    rw [Nat.card_zpowers,power oz] at b
    have eq := cv.order
    rw [Nat.card_zpowers,Nat.card_zpowers,ou,oz,← ox,← Nat.card_zpowers x] at eq
    have t := Nat.eq_of_mul_eq_mul_right Nat.card_pos (eq.symm.trans (by have r := h.order; rw [Nat.card_zpowers y,oy,← ox,← Nat.card_zpowers x] at r; exact r))
    omega
  have sm := (card_le_of_le (inf_le_inf (sub x) (sub y))).trans ci.le
  have lb := pair_lower (zpowers_le.mpr (inc x)) (zpowers_le.mpr (inc y))
    ((Nat.card_zpowers _).trans (power ox)) ((Nat.card_zpowers _).trans (power oy)) sm (k := 0)
  have eq := le_antisymm cd lb
  have cent : zpowers (f x) ⊓ zpowers (f y) ≤ center G := by
    rw [← h.centers]
    exact inf_le_inf ((sub x).trans (zpowers x).le_centralizer)
      ((sub y).trans (zpowers y).le_centralizer)
  exact three_axes pg eq (inc x) (inc y) (inc (x*y)) (power ox) (power oy) (power ov)
    (outside h ox oy) (outside v ox ov) (outside w oy ov)
    (no_square_pair eq (inc x) (inc y) (power ox) (power oy) (square _) (square _) cent sm)
end
end CD
