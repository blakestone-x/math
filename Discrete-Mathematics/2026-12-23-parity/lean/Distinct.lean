import Bundle

/-! Distinct summands in every layer. Strengthens the lines and repair
lemmas in the previous exact-degree release. The reflection in the
exceptional layer is needed when two repair points coincide. -/
namespace Robust
open Finset Transfer
set_option maxHeartbeats 1000000
variable {n : ℕ} [NeZero n]

theorem liftLines (q L : ℕ) (hq : 0 < q) (hpos : 0 < L)
    (hL : n.factorial ∣ L) (hp : L.Coprime (q+L))
    (A B : Finset (ZMod n)) (hs : ∀ x ∈ A, -x ∈ A) (hf : ∀ x ∈ A, -x ≠ x)
    (hc : ∀ z : ZMod n, z ∉ B → ∃ x ∈ A, ∃ y ∈ A, x+y=z ∧ slope x ≠ slope y) :
    ∃ T : Finset (V n q (q+L)), T.card ≤ A.card * (q + 2*(n+1)*L + 1) ∧
      (∀ x ∈ T, -x ∈ T) ∧ (∀ x ∈ T, -x ≠ x) ∧
      ∀ z : V n q (q+L), z.1 ∉ B → ∃ x ∈ T, ∃ y ∈ T, x ≠ y ∧ x+y=z := by
  let H := height n q L
  let I := Icc (-H) H
  let P := fun t : ZMod n × ℤ => point q (q+L) t.1 t.2
  let T := (A ×ˢ I).image P
  have incl (x : ZMod n) (hx : x ∈ A) (u : ℤ) (hu : |u| ≤ H) :
      point q (q+L) x u ∈ T :=
    mem_image.mpr ⟨(x,u),mem_product.mpr ⟨hx, mem_Icc.mpr (abs_le.mp hu)⟩,rfl⟩
  refine ⟨T,?_,?_,?_,?_⟩
  · apply card_image_le.trans
    rw [card_product]
    apply Nat.mul_le_mul_left
    unfold I H height
    rw [Int.card_Icc, Int.toNat_le]
    rw [mul_assoc 2]
    push_cast
    omega
  · intro a ha
    obtain ⟨⟨x,u⟩,h,rfl⟩ := mem_image.mp ha
    obtain ⟨hx,hu⟩ := mem_product.mp h
    have e : -P (x,u) = point q (q+L) (-x) (-u) := by
      simp [P,point,slope,min_comm]
    rw [e]
    exact incl _ (hs _ hx) _ (by rw [abs_neg]; exact abs_le.mpr (mem_Icc.mp hu))
  · intro a ha e
    obtain ⟨⟨x,u⟩,h,rfl⟩ := mem_image.mp ha
    exact hf x (mem_product.mp h).1 (congrArg Prod.fst e)
  · rintro ⟨z,s,t⟩ h
    obtain ⟨x,hx,y,hy,he,hne⟩ := hc z h
    obtain ⟨u,v,hu,hv,huv,hst⟩ := solve n q L _ _ hq hpos hL hp
      (lt_of_le_of_lt (min_le_left _ _) x.val_lt)
      (lt_of_le_of_lt (min_le_left _ _) y.val_lt) hne s t
    exact ⟨_,incl x hx _ hu,_,incl y hy _ hv,
      fun e => hne (congrArg slope (congrArg Prod.fst e)),Prod.ext he (Prod.ext huv hst)⟩

private theorem nonfixed {k a : ℕ} (h : 0 < a) (hk : a+a < k) :
    -(a : ZMod k) ≠ (a : ZMod k) := by
  intro e
  have t : ((a+a:ℕ) : ZMod k) = 0 := by
    rw [Nat.cast_add]
    exact (congrArg (fun y : ZMod k => y + (a:ZMod k)) e.symm).trans (neg_add_cancel _)
  have hv := congrArg ZMod.val t
  rw [ZMod.val_natCast_of_lt hk,ZMod.val_zero] at hv
  omega

private theorem cost (p q r k : ℕ) (h : k ≤ r^2) :
    q*r + k*(p/r+1) ≤ q*r + r*p + r^2 := by
  have hz := Nat.mul_le_mul_left r (Nat.mul_div_le p r)
  have hl := Nat.mul_le_mul_right (p/r+1) h
  nlinarith

theorem repair {n q p r : ℕ} [NeZero n] [NeZero q] [NeZero p]
    (hq : 4 < q) (hp : r+r < p) (hr : 0 < r) (B : Finset (ZMod n))
    (hb : B.card ≤ r^2) :
    ∃ U : Finset (V n q p), U.card ≤ 2*(q*r + r*p + r^2) ∧
      (∀ x ∈ U, -x ∈ U) ∧ (∀ x ∈ U, -x ≠ x) ∧
      ∀ z : V n q p, z.1 ∈ B → ∃ x ∈ U, ∃ y ∈ U, x ≠ y ∧ x+y=z := by
  let a : ZMod q × ℕ → V n q p := fun t => (0,t.1,↑(t.2+1))
  let b : ZMod n × ℕ → V n q p := fun t => (t.1,1,↑(r*t.2)-1)
  let A := ((univ : Finset (ZMod q)) ×ˢ range r).image a
  let C := (B ×ˢ range (p/r+1)).image b
  let T := A ∪ C
  let U := T ∪ T.image Neg.neg
  have ht : ∀ x ∈ T, -x ≠ x := by
    intro x hx e
    rcases mem_union.mp hx with hx | hx
    · obtain ⟨⟨s,t⟩,h,rfl⟩ := mem_image.mp hx
      have ht := mem_range.mp (mem_product.mp h).2
      change t < r at ht
      exact nonfixed (a:=t+1) (k:=p) (by omega) (by omega) (congrArg (fun y => y.2.2) e)
    · obtain ⟨⟨s,t⟩,h,rfl⟩ := mem_image.mp hx
      have bad := nonfixed (a:=1) (k:=q) (by decide) (by omega)
      rw [Nat.cast_one] at bad
      exact bad (congrArg (fun y => y.2.1) e)
  refine ⟨U,?_,?_,?_,?_⟩
  · have ha : A.card ≤ q*r := by
      apply card_image_le.trans
      rw [card_product,card_univ,ZMod.card,card_range]
    have hc : C.card ≤ B.card*(p/r+1) := by
      apply card_image_le.trans
      rw [card_product,card_range]
    have h : T.card ≤ q*r + r*p + r^2 :=
      (card_union_le _ _).trans ((Nat.add_le_add ha hc).trans (cost _ _ _ _ hb))
    have h' : (T.image Neg.neg).card ≤ T.card := card_image_le
    exact (card_union_le _ _).trans (by omega)
  · intro x hx
    rcases mem_union.mp hx with h|h
    · exact mem_union.mpr (.inr (mem_image_of_mem _ h))
    · obtain ⟨y,hy,rfl⟩ := mem_image.mp h
      rw [neg_neg]
      exact mem_union.mpr (.inl hy)
  · intro x hx
    rcases mem_union.mp hx with h|h
    · exact ht x h
    · obtain ⟨y,hy,rfl⟩ := mem_image.mp h
      exact fun e => ht y hy (neg_injective e)
  · have direct (z : ZMod n) (s : ZMod q) (t : ZMod p) (hz : z ∈ B)
        (fine : z ≠ 0 ∨ s ≠ 2) :
        ∃ x ∈ U, ∃ y ∈ U, x ≠ y ∧ x+y=(z,s,t) := by
      have low : a (s-1,t.val%r) ∈ A :=
        mem_image.mpr ⟨_,mem_product.mpr ⟨mem_univ _,mem_range.mpr (Nat.mod_lt _ hr)⟩,rfl⟩
      have high : b (z,t.val/r) ∈ C :=
        mem_image.mpr ⟨_,mem_product.mpr ⟨hz,mem_range.mpr
          (Nat.lt_succ_of_le (Nat.div_le_div_right t.val_lt.le))⟩,rfl⟩
      refine ⟨_,mem_union.mpr (.inl (mem_union.mpr (.inl low))),_,
        mem_union.mpr (.inl (mem_union.mpr (.inr high))),?_,Prod.ext (zero_add _) (Prod.ext (sub_add_cancel _ _) ?_)⟩
      · intro e
        have e₁ : (0:ZMod n) = z := congrArg Prod.fst e
        have e₂ : s-1 = 1 := congrArg (fun x => x.2.1) e
        exact fine.elim (fun g => g e₁.symm) (fun g => g (by
          rw [sub_eq_iff_eq_add.mp e₂];ring))
      change (↑(t.val%r+1):ZMod p) + (↑(r*(t.val/r))-1) = t
      rw [Nat.cast_add,Nat.cast_one,add_assoc,add_sub_cancel,← Nat.cast_add,
        Nat.mod_add_div,ZMod.natCast_zmod_val]
    rintro ⟨z,s,t⟩ hz
    by_cases fine : z ≠ 0 ∨ s ≠ 2
    · exact direct z s t hz fine
    push Not at fine
    obtain ⟨rfl,rfl⟩ := fine
    have g : -(2:ZMod q) ≠ 2 := by
      have h := nonfixed (a:=2) (k:=q) (by decide) hq
      simpa using h
    obtain ⟨x,hx,y,hy,ne,he⟩ := direct 0 (-2) (-t) hz (.inr g)
    have closed (a : V n q p) (ha : a ∈ U) : -a ∈ U := by
      rcases mem_union.mp ha with f|f
      · exact mem_union.mpr (.inr (mem_image_of_mem _ f))
      obtain ⟨b,hb,rfl⟩ := mem_image.mp f
      rw [neg_neg]
      exact mem_union.mpr (.inl hb)
    exact ⟨_,closed x hx,_,closed y hy,fun e => ne (neg_injective e),
      by rw [← neg_add,he];simp⟩

theorem bundle {n : ℕ} [NeZero n] (d r q L D : ℕ)
    (hr : 0 < r) (hq : 4 < q) (hp : r+r < q+L)
    (hpos : 0 < L) (hL : n.factorial ∣ L) (hcp : L.Coprime q)
    (hcost : (d+4*r)*q + overhead n d r L + 1 < D)
    (S E : Finset (ZMod n)) (hsz : S.card ≤ d) (hb : E.card + 3*d+1 ≤ r^2)
    (hs : ∀ x ∈ S, -x ∈ S) (hc : ∀ z : ZMod n, z ∉ E → ∃ x ∈ S, ∃ y ∈ S, x+y=z) :
    ∃ S : Finset (ZMod (n*(q*(q+L)))), S.card+1 < D ∧
      (∀ x ∈ S, -x ∈ S) ∧ (∀ x ∈ S, -x ≠ x) ∧
      ∀ z, ∃ x ∈ S, ∃ y ∈ S, x ≠ y ∧ x+y=z := by
  have : NeZero q := ⟨by omega⟩
  have : NeZero (q+L) := ⟨by omega⟩
  have hcp' : L.Coprime (q+L) := Nat.coprime_add_self_right.mpr hcp
  have hnL : n ∣ L := dvd_trans (Nat.dvd_factorial (NeZero.pos n) le_rfl) hL
  have h1 : n.Coprime (q*(q+L)) :=
    Nat.coprime_mul_iff_right.mpr ⟨hcp.of_dvd_left hnL,hcp'.of_dvd_left hnL⟩
  have h2 : q.Coprime (q+L) := by rw [add_comm];exact Nat.coprime_add_self_right.mpr hcp.symm
  let e := ((ZMod.chineseRemainder h1).trans
    (RingEquiv.prodCongr (RingEquiv.refl _) (ZMod.chineseRemainder h2))).toAddEquiv.symm
  obtain ⟨A,B,hA,hB,s,f,c⟩ := separate S E hs hc
  obtain ⟨T,ht,st,ft,ct⟩ := liftLines q L (by omega) hpos hL hcp' A B s f c
  obtain ⟨U,hu,su,fu,cu⟩ := repair hq hp hr B (by omega)
  have core : ∃ F : Finset (V n q (q+L)), F.card+1 < D ∧
      (∀ x ∈ F, -x ∈ F) ∧ (∀ x ∈ F, -x ≠ x) ∧
      ∀ z, ∃ x ∈ F, ∃ y ∈ F, x ≠ y ∧ x+y=z := by
    refine ⟨T ∪ U,?_,?_,?_,?_⟩
    · have h := ht.trans (Nat.mul_le_mul_right _ (hA.trans hsz))
      have := card_union_le T U
      have he : d*(q+2*(n+1)*L+1) + 2*(q*r+r*(q+L)+r^2) =
          (d+4*r)*q + overhead n d r L := by unfold overhead; ring
      omega
    · intro x hx
      exact mem_union.mpr ((mem_union.mp hx).imp (st x) (su x))
    · intro x hx
      exact (mem_union.mp hx).elim (ft x) (fu x)
    · intro z
      by_cases hz : z.1 ∈ B
      · obtain ⟨x,hx,y,hy,ne,he⟩ := cu z hz
        exact ⟨x,mem_union.mpr (.inr hx),y,mem_union.mpr (.inr hy),ne,he⟩
      · obtain ⟨x,hx,y,hy,ne,he⟩ := ct z hz
        exact ⟨x,mem_union.mpr (.inl hx),y,mem_union.mpr (.inl hy),ne,he⟩
  obtain ⟨F,hc',hs',hf',ha'⟩ := core
  refine ⟨F.image e,(Nat.add_le_add_right card_image_le 1).trans_lt hc',?_,?_,?_⟩
  · intro x hx
    obtain ⟨y,hy,rfl⟩ := mem_image.mp hx
    exact mem_image.mpr ⟨-y,hs' _ hy,map_neg e y⟩
  · intro x hx eq
    obtain ⟨y,hy,rfl⟩ := mem_image.mp hx
    exact hf' _ hy (e.injective ((map_neg e _).trans eq))
  · intro z
    obtain ⟨x,hx,y,hy,ne,he⟩ := ha' (e.symm z)
    exact ⟨_,mem_image_of_mem _ hx,_,mem_image_of_mem _ hy,fun h => ne (e.injective h),
      by rw [← map_add,he,e.apply_symm_apply]⟩

#print axioms bundle
end Robust
