import FourthCenter
open CD Subgroup Finset
namespace Spectrum
noncomputable section
open scoped Classical
variable {G : Type} [Group G] [Finite G] {p : ℕ}

theorem lift_root {u v : G} (mem : (v^p)⁻¹ ∈ zpowers (u^p)) :
    ∃ i : ℕ, (u^i)^p = (v^p)⁻¹ := by
  obtain ⟨i,h⟩ : (v^p)⁻¹ ∈ Submonoid.powers (u^p) := mem_powers_iff_mem_zpowers.mpr mem
  exact ⟨i,by rw [← pow_mul,mul_comm i,pow_mul]; exact h⟩

theorem outside_line (hp : p.Prime) (size : Nat.card G = p^4)
    (na : ¬IsMulCommutative G) (cz : Nat.card (center G) = p^2)
    {x : G} (ox : orderOf x = p^3) (zx : center G ≤ zpowers x) :
    ∃ y : G, y ∉ center G ∧ y^p = 1 := by
  haveI := Fact.mk hp
  have pg := IsPGroup.of_card size
  have xp := prime_power_z hp ox zx cz pg
  have cq := cen_quot hp size cz
  have pc (u : G) : u^p ∈ center G := by
    let f := QuotientGroup.mk' (center G)
    have ne : zpowers (f u) ≠ ⊤ := by
      intro e
      haveI := isCyclic_iff_exists_zpowers_eq_top.mpr ⟨_,e⟩
      exact na ⟨⟨commutative_of_cyclic_center_quotient f (QuotientGroup.ker_mk' _).le⟩⟩
    obtain ⟨b,cb⟩ := ((IsPGroup.of_card cq).to_subgroup (zpowers (f u))).exists_card_eq
    have lo := exp_strict hp cb (card_top.trans cq) (lt_top_iff_ne_top.mpr ne)
    apply (QuotientGroup.eq_one_iff _).mp
    change f (u^p) = 1
    rw [map_pow]
    exact orderOf_dvd_iff_pow_eq_one.mp (by
      rw [← Nat.card_zpowers,cb]
      exact (pow_dvd_pow p (show b ≤ 1 by omega)).trans (pow_one p).dvd)
  obtain ⟨v,out⟩ : ∃ v : G, v ∉ zpowers x := by
    by_contra! h
    haveI : IsCyclic G := isCyclic_iff_exists_zpowers_eq_top.mpr ⟨x,top_unique (fun v _ => h v)⟩
    exact na ⟨IsCyclic.commutative⟩
  obtain ⟨i,kill⟩ := lift_root (u := x) (v := v) (p := p) (by rw [xp]; exact inv_mem (pc v))
  let w := x^i*v
  have short : orderOf w ≤ p^2 := cancel_powers hp cq (pc (x^i)) kill
  have ow : w ∉ zpowers x := fun e => out (((zpowers x).mul_mem_cancel_left (pow_mem (mem_zpowers _) i)).mp e)
  have wo : orderOf w ∣ p^2 := by
    obtain ⟨b,cb⟩ := (pg.to_subgroup (zpowers w)).exists_card_eq
    rw [Nat.card_zpowers] at cb
    rw [cb] at short ⊢
    exact pow_dvd_pow _ ((Nat.pow_le_pow_iff_right hp.one_lt).mp short)
  let U := zpowers (w^p)
  let V := zpowers ((x^p)^p)
  have cu : Nat.card U ≤ p := by
    unfold U; rw [Nat.card_zpowers]
    exact Nat.le_of_dvd hp.pos (orderOf_dvd_of_pow_eq_one (by
      rw [← pow_mul,← sq]; exact orderOf_dvd_iff_pow_eq_one.mp wo))
  have cv : Nat.card V = p := by
    have o : orderOf (x^p) = p^2 := by rw [← Nat.card_zpowers,xp,cz]
    unfold V; rw [Nat.card_zpowers,orderOf_pow,o,pow_succ,Nat.gcd_eq_right (dvd_mul_left _ _),
      Nat.mul_div_cancel _ hp.pos,pow_one]
  haveI : IsCyclic (center G) := (center G).isCyclic_iff_exists_zpowers_eq_top.mpr ⟨x^p,xp⟩
  have uv : U ≤ V := by
    rcases nested hp pg (zpowers_le.mpr (pc w)) (zpowers_le.mpr (pc (x^p))) with e|e
    · exact e
    exact (eq_of_le_of_card_ge e (cu.trans cv.ge)).ge
  obtain ⟨j,hj⟩ := lift_root (u := x^p) (v := w) (p := p) (inv_mem (uv (mem_zpowers _)))
  have hz := (center G).pow_mem (pc x) j
  refine ⟨(x^p)^j*w,fun e => ow (zx (((center G).mul_mem_cancel_left hz).mp e)),?_⟩
  rw [(show Commute ((x^p)^j) w from (mem_center_iff.mp hz w).symm).mul_pow,hj,inv_mul_cancel]

theorem fourth_low (hp : p.Prime) (size : Nat.card G = p^4)
    (na : ¬IsMulCommutative G) : 5 ≤ delta G := by
  by_contra! h
  obtain ⟨cz,x,ox,zx⟩ := fourth_center hp size na (by omega)
  obtain ⟨y,hy,py⟩ := outside_line hp size na cz ox zx
  haveI := Fact.mk hp
  obtain ⟨Z,cent,cs⟩ := Sylow.exists_subgroup_le_card_pow_prime_of_le_card hp (IsPGroup.of_card size)
    (show p^1 ≤ Nat.card (center G) by rw [cz]; exact Nat.pow_le_pow_right hp.pos (by decide))
  rw [pow_one] at cs
  haveI : Z.Normal := ⟨fun z hz g => by rw [mem_center_iff.mp (cent hz) g,mul_inv_cancel_right]; exact hz⟩
  obtain ⟨S,cs',sm,sp⟩ := lines hp cs cent hy py
  obtain ⟨cy,dy⟩ := proper_line hp hy py
  let J := Z ⊔ zpowers y
  have cj : Nat.card J = p^2 := by rw [normal_product_order (dy.symm.mono_left cent),cs,cy,sq]
  have jy : y ∈ J := (show zpowers y ≤ J from le_sup_right) (mem_zpowers y)
  have jne : ¬ J ≤ center G := fun e => hy (e jy)
  have lt : p < p^2 := by simpa using Nat.pow_lt_pow_right hp.one_lt (show 1 < 2 by decide)
  have zm : Z ∈ misses ⊤ := mem_misses.mpr ⟨le_top,fun mz =>
    not_le.mpr lt (cz.ge.trans ((card_le_of_le (contains_center mz)).trans cs.le))⟩
  have jm : J ∈ misses ⊤ := mem_misses.mpr ⟨le_top,fun mj =>
    jne (eq_of_le_of_card_ge (contains_center mj) (cj.le.trans cz.ge)).ge⟩
  have zn : Z ∉ S := fun hZ => (sp Z hZ).2.1 cent
  have jn : J ∉ insert Z S := by
    intro ht
    rcases mem_insert.mp ht with e|e
    · exact lt.ne (cs.symm.trans (e ▸ cj))
    exact lt.ne ((sp J e).1.symm.trans cj)
  have r := with_identity hp cs cent _ (insert_subset jm (insert_subset zm sm)) (by
    intro U hu
    rcases mem_insert.mp hu with rfl|hu
    · exact notbot jne
    rcases mem_insert.mp hu with rfl|hu
    · exact fun e => hp.ne_one (cs.symm.trans (Subgroup.card_eq_one.mpr e))
    exact notbot (sp U hu).2.1)
  rw [card_insert_of_not_mem jn,card_insert_of_not_mem zn,cs'] at r
  have := hp.two_le
  omega
end
end Spectrum
