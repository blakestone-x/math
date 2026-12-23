import DoubleSeed
import Bundle
import Scale

/-! Keep the parity of all lifted points. We also use the repair lemma later
with a three-coordinate base, so its first group is arbitrary. -/
namespace Twin
open Finset Transfer
set_option maxHeartbeats 900000

theorem neg2 (e : ZMod 2) : -e = e := by revert e; decide
theorem sub2 (e : ZMod 2) : 0-e = e := by rw [zero_sub,neg2]

section Split
variable {n : ℕ} [NeZero n]
private theorem same_orbit (x y : ZMod n) (h : slope x = slope y) :
    x = y ∨ x = -y := by
  unfold slope at h
  rw [min_def,min_def] at h
  split at h <;> split at h <;> have he := ZMod.val_injective n h
  · exact .inl he
  · exact .inr he
  · exact .inr (by rw [← he, neg_neg])
  · exact .inl (neg_injective he)

theorem splitSet (S : Finset (ZMod n)) (φ : ZMod n →+ ZMod 2)
    (hs : ∀ x ∈ S, -x ∈ S)
    (hc : ∀ z : ZMod n, φ z = 0 → ∃ x ∈ S, ∃ y ∈ S, x+y=z) :
    ∃ A B : Finset (ZMod n), A ⊆ S ∧ B.card ≤ 3*S.card + 1 ∧
      (∀ x ∈ A, -x ∈ A) ∧ (∀ x ∈ A, -x ≠ x) ∧
      ∀ z : ZMod n, φ z = 0 → z ∉ B → ∃ x ∈ A, ∃ y ∈ A, x+y=z ∧ slope x ≠ slope y := by
  let A := S.filter (fun x => -x ≠ x)
  let F := S.image (fun x => half n + x)
  let D := S.image (fun x => x+x)
  let B := insert 0 (D ∪ (F ∪ S))
  refine ⟨A,B,filter_subset _ _,?_,?_,fun _ hx => (mem_filter.mp hx).2,?_⟩
  · have := card_insert_le (0:ZMod n) (D ∪ (F ∪ S))
    have := card_union_le D (F ∪ S)
    have := card_union_le F S
    have : F.card ≤ S.card := card_image_le
    have : D.card ≤ S.card := card_image_le
    unfold B
    omega
  · intro x hx
    obtain ⟨h,g⟩ := mem_filter.mp hx
    exact mem_filter.mpr ⟨hs _ h,fun e => g (neg_injective e)⟩
  intro z hp hz
  simp only [B,mem_insert,mem_union,not_or] at hz
  obtain ⟨no0,noD,noF,noS⟩ := hz
  obtain ⟨x,hx,y,hy,he⟩ := hc z hp
  have keep (a b : ZMod n) (ha : a ∈ S) (hb : b ∈ S) (hab : a+b=z) : a ∈ A := by
    refine mem_filter.mpr ⟨ha,fun h => ?_⟩
    rcases fixed h with h|h
    · exact noS (by rwa [← hab,h,zero_add])
    · exact noF (mem_image.mpr ⟨b,hb,by rw [← h,hab]⟩)
  refine ⟨x,keep x y hx hy he,y,keep y x hy hx ((add_comm _ _).trans he),he,?_⟩
  intro h
  rcases same_orbit x y h with h|h
  · exact noD (mem_image.mpr ⟨y,hy,by rw [← he,h]⟩)
  · exact no0 (by rw [← he,h,neg_add_cancel])

end Split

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

theorem mend {G : Type} [AddCommGroup G] [DecidableEq G] (c : G) {q p r : ℕ} [NeZero q] [NeZero p]
    (hq : 2 < q) (hp : r+r < p) (hr : 0 < r) (B : Finset G)
    (hb : B.card ≤ r^2) :
    ∃ U : Finset ((G × ZMod q × ZMod p)), U.card ≤ 2*(q*r + r*p + r^2) ∧
      (∀ x ∈ U, -x ∈ U) ∧ (∀ x ∈ U, -x ≠ x) ∧
      ∀ z : (G × ZMod q × ZMod p), z.1 ∈ B → ∃ x ∈ U, ∃ y ∈ U, x+y=z ∧ x.1=c ∧ y.1=z.1-c := by
  let a : ZMod q × ℕ → (G × ZMod q × ZMod p) := fun t => (c,t.1,↑(t.2+1))
  let b : G × ℕ → (G × ZMod q × ZMod p) := fun t => (t.1-c,1,↑(r*t.2)-1)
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
      have bad := nonfixed (a:=1) (k:=q) (by decide) hq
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
  · rintro ⟨z,s,t⟩ hz
    have low : a (s-1,t.val%r) ∈ A :=
      mem_image.mpr ⟨_,mem_product.mpr ⟨mem_univ _,mem_range.mpr (Nat.mod_lt _ hr)⟩,rfl⟩
    have high : b (z,t.val/r) ∈ C :=
      mem_image.mpr ⟨_,mem_product.mpr ⟨hz,mem_range.mpr
        (Nat.lt_succ_of_le (Nat.div_le_div_right t.val_lt.le))⟩,rfl⟩
    refine ⟨_,mem_union.mpr (.inl (mem_union.mpr (.inl low))),_,
      mem_union.mpr (.inl (mem_union.mpr (.inr high))),Prod.ext (add_sub_cancel _ _) (Prod.ext (sub_add_cancel _ _) ?_),rfl,rfl⟩
    change (↑(t.val%r+1):ZMod p) + (↑(r*(t.val/r))-1) = t
    rw [Nat.cast_add,Nat.cast_one,add_assoc,add_sub_cancel,← Nat.cast_add,
      Nat.mod_add_div,ZMod.natCast_zmod_val]
private theorem liftInside {n : ℕ} [NeZero n] (q L : ℕ) (hq : 0 < q) (hpos : 0 < L)
    (hL : n.factorial ∣ L) (hp : L.Coprime (q+L))
    (A B : Finset (ZMod n)) (hs : ∀ x ∈ A, -x ∈ A)
    (hc : ∀ z : ZMod n, z ∉ B → ∃ x ∈ A, ∃ y ∈ A, x+y=z ∧ slope x ≠ slope y) :
    ∃ T : Finset (V n q (q+L)), T.card ≤ A.card * (q + 2*(n+1)*L + 1) ∧
      (∀ x ∈ T, -x ∈ T) ∧ (∀ x ∈ T, x.1 ∈ A) ∧
      ∀ z : V n q (q+L), z.1 ∉ B → ∃ x ∈ T, ∃ y ∈ T, x+y=z := by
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
  · intro a ha
    obtain ⟨⟨x,u⟩,h,rfl⟩ := mem_image.mp ha
    exact (mem_product.mp h).1
  · rintro ⟨z,s,t⟩ h
    obtain ⟨x,hx,y,hy,he,hne⟩ := hc z h
    obtain ⟨u,v,hu,hv,huv,hst⟩ := solve n q L _ _ hq hpos hL hp
      (lt_of_le_of_lt (min_le_left _ _) x.val_lt)
      (lt_of_le_of_lt (min_le_left _ _) y.val_lt) hne s t
    exact ⟨_,incl x hx _ hu,_,incl y hy _ hv,Prod.ext he (Prod.ext huv hst)⟩

private theorem spread {n : ℕ} [NeZero n] (φ : ZMod n →+ ZMod 2) (d r q L D : ℕ)
    (hr : 0 < r) (hq : 2 < q) (hp : r+r < q+L)
    (hpos : 0 < L) (hL : n.factorial ∣ L) (hcp : L.Coprime q)
    (hcost : (d+4*r)*q + overhead n d r L + 1 < D)
    (hb : 3*d+1 ≤ r^2) (g : Good n φ d) :
    ∃ ψ : ZMod (n*(q*(q+L))) →+ ZMod 2, Good _ ψ D := by
  have : NeZero q := ⟨by omega⟩
  have : NeZero (q+L) := ⟨by omega⟩
  have hcp' : L.Coprime (q+L) := Nat.coprime_add_self_right.mpr hcp
  have hnL : n ∣ L := dvd_trans (Nat.dvd_factorial (NeZero.pos n) le_rfl) hL
  have h1 : n.Coprime (q*(q+L)) :=
    Nat.coprime_mul_iff_right.mpr ⟨hcp.of_dvd_left hnL,hcp'.of_dvd_left hnL⟩
  have h2 : q.Coprime (q+L) := by rw [add_comm];exact Nat.coprime_add_self_right.mpr hcp.symm
  let e := ((ZMod.chineseRemainder h1).trans
    (RingEquiv.prodCongr (RingEquiv.refl _) (ZMod.chineseRemainder h2))).toAddEquiv.symm
  let ψ := φ.comp ((AddMonoidHom.fst _ _).comp e.symm.toAddMonoidHom)
  refine ⟨ψ,fun i => ?_⟩
  obtain ⟨S,hsz,hs,hi,hc⟩ := g i
  obtain ⟨c,hc',_⟩ := hc 0 (map_zero _)
  obtain ⟨A,B,sub,hB,s,_,k⟩ := splitSet S φ hs hc
  have hA := card_le_card sub
  let C := B ∪ univ.filter (fun z => φ z ≠ 0)
  have out (z : ZMod n) : z ∉ C ↔ z ∉ B ∧ φ z = 0 := by simp [C]
  obtain ⟨T,ht,st,ft,ct⟩ := liftInside q L (by omega) hpos hL hcp' A C s
    (fun z hz => k z ((out _).mp hz).2 ((out _).mp hz).1)
  obtain ⟨U,hu,su,fu,cu⟩ := mend c hq hp hr B (by omega)
  let W := (T ∪ U).filter (fun x => φ x.1=i)
  refine ⟨W.image e,card_image_le.trans ((card_filter_le _ _).trans ?_),?_,?_,?_⟩
  · have h := ht.trans (Nat.mul_le_mul_right _ (hA.trans hsz))
    have := card_union_le T U
    have he : d*(q+2*(n+1)*L+1) + 2*(q*r+r*(q+L)+r^2) =
        (d+4*r)*q + overhead n d r L := by unfold overhead; ring
    omega
  · intro x hx
    obtain ⟨y,hy,rfl⟩ := mem_image.mp hx
    obtain ⟨hm,hp'⟩ := mem_filter.mp hy
    refine mem_image.mpr ⟨-y,mem_filter.mpr ⟨mem_union.mpr
      ((mem_union.mp hm).imp (st _) (su _)),?_⟩,map_neg _ _⟩
    change φ (-y.1) = _
    rw [map_neg,hp',neg2]
  · intro x hx
    obtain ⟨y,hy,rfl⟩ := mem_image.mp hx
    change φ (e.symm (e y)).1 = _
    rw [e.symm_apply_apply]
    exact (mem_filter.mp hy).2
  · intro z hz
    let v := e.symm z
    have hv : φ v.1 = 0 := hz
    suffices ∃ x ∈ W, ∃ y ∈ W, x+y=v by
      obtain ⟨x,hx,y,hy,h⟩ := this
      refine ⟨_,mem_image_of_mem _ hx,_,mem_image_of_mem _ hy,?_⟩
      rw [← map_add,h,e.apply_symm_apply]
    by_cases j : v.1 ∈ B
    · obtain ⟨x,hx,y,hy,h,h₁,h₂⟩ := cu v j
      exact ⟨x,mem_filter.mpr ⟨mem_union.mpr (.inr hx),by rw [h₁,hi _ hc']⟩,
        y,mem_filter.mpr ⟨mem_union.mpr (.inr hy),by rw [h₂,map_sub,hv,sub2,hi _ hc']⟩,h⟩
    · obtain ⟨x,hx,y,hy,h⟩ := ct v ((out _).mpr ⟨j,hv⟩)
      have incl (x) (g : x ∈ T) : x ∈ W := mem_filter.mpr
        ⟨mem_union.mpr (.inl g),hi _ (sub (ft x g))⟩
      exact ⟨x,incl x hx,y,incl y hy,h⟩

theorem paired (a b : ℕ) (hb : 0 < b) (h : 256*a < 198*b) :
    ∃ D₀ : ℕ, ∀ D ≥ D₀, ∃ (w : ℕ) (_ : NeZero w) (φ : ZMod w →+ ZMod 2),
      w%2=0 ∧ a*D^2 < b*w ∧ Good w φ D := by
  obtain ⟨n,d,r,nz,φ,hn,hr,res,g,gap⟩ := seed a b hb h
  let L := n.factorial
  have hl : 0 < L := Nat.factorial_pos _
  obtain ⟨D₀,hD₀⟩ := scale a b n (d+4*r) (overhead n d r L) L r
    (NeZero.pos n) (by omega) hl gap
  refine ⟨D₀,fun D hD => ?_⟩
  obtain ⟨t,q,eq,hq,hp,cost,hd,ratio⟩ := hD₀ D hD
  have hcp : L.Coprime q := by rw [eq,Nat.coprime_mul_right_add_right]; simp
  obtain ⟨ψ,gs⟩ := spread φ d r q L D hr hq hp hl (dvd_refl _) hcp cost res g
  exact ⟨_,⟨by omega⟩,ψ,Nat.mod_eq_zero_of_dvd (dvd_mul_of_dvd_left
    (Nat.dvd_of_mod_eq_zero hn) _),ratio,gs⟩

#print axioms paired
end Twin
