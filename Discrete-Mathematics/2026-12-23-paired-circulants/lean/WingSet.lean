import WingLines

/-! Build one symmetric set serving two purposes. Its projection is onto
with prescribed parity, while its two-fold sum contains the full even layer. -/
namespace Twin
open Finset Transfer
set_option maxHeartbeats 1300000
variable {w d p q R r U : ℕ} [NeZero w]

theorem Good.size {φ : ZMod w →+ ZMod 2} (g : Good w φ d) (S : Finset (ZMod w))
    (hc : ∀ z, φ z = 0 → ∃ x ∈ S, ∃ y ∈ S, x+y=z) : w ≤ 2*S.card^2 := by
  have all (i) : ∃ t, φ t=i := by
    obtain ⟨T,_,_,f,h⟩ := g i
    obtain ⟨t,ht,_⟩ := h 0 (map_zero _)
    exact ⟨t,f t ht⟩
  choose a ha using all
  let F (s : ZMod 2 × ZMod w × ZMod w) := a s.1 + (s.2.1+s.2.2)
  have sub : (univ : Finset (ZMod w)) ⊆ (univ ×ˢ (S ×ˢ S)).image F := by
    intro z _
    obtain ⟨x,hx,y,hy,h⟩ := hc (z-a (φ z)) (by rw [map_sub,ha,sub_self])
    refine mem_image.mpr ⟨(φ z,x,y),by simp [hx,hy],?_⟩
    simp [F,h]
  simpa only [card_univ,ZMod.card,card_product,sq] using (card_le_card sub).trans card_image_le

theorem Good.upper {φ : ZMod w →+ ZMod 2} (g : Good w φ d) : w ≤ 2*d^2 := by
  obtain ⟨S,hs,_,_,hc⟩ := g 0
  exact (g.size _ hc).trans (Nat.mul_le_mul_left _ (Nat.pow_le_pow_left hs _))

namespace Wing
open Parity (bad bad_card width)
omit [NeZero w] in
private theorem patch [NeZero r] [NeZero q] [Fact p.Prime] (hp : p ∣ U)
    (hr : p ≤ r) (c : ZMod w) (hf : -c ≠ c) (R : ℕ) :
    ∃ V : Finset (Space w q R r U), V.card ≤ 8*q*r ∧
      (∀ y ∈ V, -y ∈ V) ∧ (∀ y ∈ V, -y ≠ y) ∧
      ∀ (s : ZMod q) (v : ZMod r) (t : ZMod p), v ∈ bad p r →
        ∃ b, (c,s,0,v,b) ∈ V ∧ ZMod.castHom hp (ZMod p) b = t := by
  let F (u : ZMod q × ZMod r × ZMod p) : Space w q R r U :=
    (c,u.1,0,u.2.1,↑u.2.2.val)
  let T := (univ ×ˢ (bad p r ×ˢ univ)).image F
  have nt (y) (hy : y ∈ T) : -y ≠ y := by
    obtain ⟨s,_,rfl⟩ := mem_image.mp hy
    exact fun h => hf (congrArg Prod.fst h)
  refine ⟨T ∪ T.image Neg.neg,?_,?_,?_,?_⟩
  · have k : (bad p r).card*p ≤ 4*r := by
      apply (Nat.mul_le_mul_right p (bad_card p r)).trans
      nlinarith [Nat.mul_div_le r p]
    have h : T.card ≤ q*(4*r) := by
      apply card_image_le.trans
      rw [card_product,card_product,card_univ,card_univ,ZMod.card,ZMod.card]
      exact Nat.mul_le_mul_left _ k
    exact (card_union_le _ _).trans ((Nat.add_le_add h (card_image_le.trans h)).trans (by
      exact le_of_eq (by ring)))
  · intro y hy
    rcases mem_union.mp hy with g|g
    · exact mem_union.mpr (.inr (mem_image_of_mem _ g))
    obtain ⟨z,hz,rfl⟩ := mem_image.mp g
    rw [neg_neg]
    exact mem_union.mpr (.inl hz)
  · intro y hy
    rcases mem_union.mp hy with g|g
    · exact nt _ g
    obtain ⟨z,hz,rfl⟩ := mem_image.mp g
    exact fun e => nt z hz (neg_injective e)
  · intro s v t hv
    exact ⟨↑t.val,mem_union.mpr (.inl (mem_image.mpr ⟨(s,v,t),by simp [hv],rfl⟩)),
      by rw [map_natCast,ZMod.natCast_zmod_val]⟩

-- Join the first three coordinates for a shared rectangular repair.
private def regroup (w q R r U : ℕ) :
    (ZMod w × ZMod q × ZMod R) × ZMod r × ZMod U ≃+ Space w q R r U where
  toFun x := (x.1.1,x.1.2.1,x.1.2.2,x.2)
  invFun y := ((y.1,y.2.1,y.2.2.1),y.2.2.2)
  left_inv _ := rfl
  right_inv _ := rfl
  map_add' _ _ := rfl

omit [NeZero w] in
private theorem fixRows [NeZero q] [NeZero R] [NeZero r] [NeZero U]
    (B : Finset (ZMod w)) (b : ℕ) (hb : 0 < b) (hk : B.card*(q*R) ≤ b^2)
    (hr : 2 < r) (hu : b+b < U) :
    ∃ V : Finset (Space w q R r U), V.card ≤ 2*(r*b+b*U+b^2) ∧
      (∀ y ∈ V, -y ∈ V) ∧ (∀ y ∈ V, -y ≠ y) ∧
      ∀ z : Space w q R r U, z.1 ∈ B → ∃ x ∈ V, ∃ y ∈ V, x+y=z := by
  let e := regroup w q R r U
  let C := B ×ˢ ((univ : Finset (ZMod q)) ×ˢ (univ : Finset (ZMod R)))
  obtain ⟨T,h,s,f,k⟩ := mend 0 hr hu hb C (by simpa [C,ZMod.card] using hk)
  refine ⟨T.image e,card_image_le.trans h,?_,?_,?_⟩
  · intro x hx
    obtain ⟨y,hy,rfl⟩ := mem_image.mp hx
    exact mem_image.mpr ⟨-y,s _ hy,map_neg e y⟩
  · intro x hx eq
    obtain ⟨y,hy,rfl⟩ := mem_image.mp hx
    exact f y hy (e.injective ((map_neg e _).trans eq))
  · intro z hz
    obtain ⟨x,hx,y,hy,he,_⟩ := k (e.symm z)
      (mem_product.mpr ⟨hz,mem_product.mpr ⟨mem_univ _,mem_univ _⟩⟩)
    exact ⟨_,mem_image_of_mem _ hx,_,mem_image_of_mem _ hy,by rw [← map_add,he,e.apply_symm_apply]⟩


def cost (w d p q L r M b : ℕ) :=
  p*width w q L*width d r M + 8*q*r + 2*(r*b+b*(r+M)+b^2)

theorem model {L M b : ℕ} [Fact p.Prime] {φ : ZMod w →+ ZMod 2} (g : Good w φ d)
    (hw : 8 < w) (e : ZMod 2)
    (hq : 0 < q) (hL : 0 < L) (hL' : w.factorial ∣ L) (hc : L.Coprime (q+L))
    (hr : 2 < r) (hM : 0 < M) (hM' : d.factorial ∣ M) (hd : M.Coprime (r+M))
    (hp : p ∣ r+M) (hdp : d < p) (hpr : p ≤ r)
    (hb : 0 < b) (hk : (3*d+1)*(q*(q+L)) ≤ b^2) (hu : b+b < r+M) :
    ∃ T : Finset (Space w q (q+L) r (r+M)), T.card ≤ cost w d p q L r M b ∧
      (∀ y ∈ T, -y ∈ T) ∧ (∀ y ∈ T, -y ≠ y) ∧
      (∀ z : Space w q (q+L) r (r+M), φ z.1 = 0 → ∃ x ∈ T, ∃ y ∈ T, x+y=z) ∧
      ∀ (s : ZMod q) (v : ZMod r) (t : ZMod p),
        ∃ a h j, (a,s,h,v,j) ∈ T ∧ φ a=e ∧ ZMod.castHom hp (ZMod p) j = t := by
  classical
  let : NeZero q := ⟨by omega⟩
  let : NeZero r := ⟨by omega⟩
  let : NeZero (q+L) := ⟨by omega⟩
  let : NeZero (r+M) := ⟨by omega⟩
  obtain ⟨S,hs,hn,he,ha⟩ := g e
  obtain ⟨A,B,sub,hB,sym,free,rep⟩ := splitSet S φ hn ha
  have ex : ∃ c ∈ S, -c ≠ c := by
    by_contra! h
    have sub' : S ⊆ {0,half w} := by
      intro x hx
      simpa only [mem_insert,mem_singleton] using fixed (h x hx)
    have sm : S.card ≤ 2 := (card_le_card sub').trans
      ((card_insert_le _ _).trans (by simp))
    have := (g.size S ha).trans (Nat.mul_le_mul_left 2 (Nat.pow_le_pow_left sm 2))
    omega
  obtain ⟨c,hc',fc⟩ := ex
  have hA := (card_le_card sub).trans hs
  obtain ⟨u,hf⟩ := Parity.enumerate (p:=d+1) A (by omega)
  let f k := if u k ∈ A then u k else c
  have hit (x) (hx : x ∈ A) : ∃ k < d, f k=x := by
    obtain ⟨k,hk,eq⟩ := hf x hx
    exact ⟨k,by omega,by simp [f,eq,hx]⟩
  have ok (k) : φ (f k)=e ∧ -(f k) ≠ f k := by
    unfold f
    split
    · rename_i h
      exact ⟨he _ (sub h),free _ h⟩
    exact ⟨he _ hc',fc⟩
  obtain ⟨Y,cy,ny,yl⟩ := build f p q L r M d
  have yp (y) (hy : y ∈ Y) : φ y.1 = e ∧ -y ≠ y := by
    obtain ⟨i,hi⟩ := ny y hy
    have iff : φ y.1=e ∧ -y.1 ≠ y.1 := by
      rcases hi with h|h
      · rw [h];exact ok _
      rw [h,map_neg,neg2]
      exact ⟨(ok _).1,fun e => (ok i).2 (neg_injective e)⟩
    exact ⟨iff.1,fun h => iff.2 (congrArg Prod.fst h)⟩
  obtain ⟨V,cv,sv,fv,pv⟩ := patch hp hpr c fc (q+L) (q:=q)
  have size : B.card*(q*(q+L)) ≤ b^2 :=
    (Nat.mul_le_mul_right _ (show B.card ≤ 3*d+1 by omega)).trans hk
  obtain ⟨W,cw,sw,fw,pw⟩ := fixRows B b hb size hr hu
  let T := Y ∪ V ∪ W
  have iy : Y ⊆ T := fun _ h => mem_union.mpr (.inl (mem_union.mpr (.inl h)))
  have iv : V ⊆ T := fun _ h => mem_union.mpr (.inl (mem_union.mpr (.inr h)))
  have iw : W ⊆ T := fun _ h => mem_union.mpr (.inr h)
  refine ⟨T,(card_union_le _ _).trans (Nat.add_le_add
    ((card_union_le _ _).trans (Nat.add_le_add cy cv)) cw),?_,?_,?_,?_⟩
  · intro x hx
    exact (mem_union.mp hx).elim (fun h => (mem_union.mp h).elim
      (fun a => iy (yl.neg _ a)) (fun a => iv (sv _ a))) (fun h => iw (sw _ h))
  · intro x hx
    exact (mem_union.mp hx).elim (fun h => (mem_union.mp h).elim
      (fun a => (yp x a).2) (fv x)) (fw x)
  · rintro ⟨z,l,m,o,a⟩ hz
    by_cases j : z ∈ B
    · obtain ⟨x,hx,y,hy,t⟩ := pw (z,l,m,o,a) j
      exact ⟨x,iw hx,y,iw hy,t⟩
    obtain ⟨x,hx,y,hy,t⟩ := even_sum hdp yl hq hL hL' hc (by omega) hM hM' hd
      A sym hit z (rep _ hz j) l m o a
    exact ⟨x,iy hx,y,iy hy,t⟩
  · intro s v t
    by_cases j : v ∈ bad p r
    · obtain ⟨k,hk,eq⟩ := pv s v t j
      exact ⟨_,_,_,iv hk,he c hc',eq⟩
    obtain ⟨a,h,k,hk,eq⟩ := project yl
      (by unfold height; exact le_add_of_nonneg_right (by positivity))
      (by unfold height; exact le_add_of_nonneg_right (by positivity)) hp s v t j
    exact ⟨_,_,_,iy hk,(yp _ hk).1,eq⟩

#print axioms model
end Wing
end Twin
