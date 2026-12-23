import FreeSlopes

/-! Transfer any finite symmetric partial basis, regardless of initial parity,
to all large exact degrees on even-order cycles. -/
namespace Descent
open Transfer Finset
set_option maxHeartbeats 1000000

section
variable {n : ℕ} [NeZero n] (f : ℕ → ℕ)
def dotAt (q p : ℕ) (x : ZMod n) (u : ℤ) : V n q p :=
  (x,↑u,↑((f (slope x):ℤ)*u))

private theorem liftAdjusted (B₀ q L : ℕ) (dir : Directions n B₀ f) (hq : 0 < q) (hpos : 0 < L)
    (hp : B₀.factorial.Coprime (q+L))
    (A B : Finset (ZMod n)) (hs : ∀ x ∈ A, -x ∈ A) (hf : ∀ x ∈ A, -x ≠ x)
    (hc : ∀ z : ZMod n, z ∉ B → ∃ x ∈ A, ∃ y ∈ A, x+y=z ∧ slope x ≠ slope y) :
    ∃ T : Finset (V n q (q+L)), T.card ≤ A.card * (q + 2*(B₀+1)*L + 1) ∧
      (∀ x ∈ T, -x ∈ T) ∧ (∀ x ∈ T, -x ≠ x) ∧
      ∀ z : V n q (q+L), z.1 ∉ B → ∃ x ∈ T, ∃ y ∈ T, x+y=z := by
  let H := height B₀ q L
  let I := Icc (-H) H
  let P := fun t : ZMod n × ℤ => dotAt f q (q+L) t.1 t.2
  let T := (A ×ˢ I).image P
  have incl (x : ZMod n) (hx : x ∈ A) (u : ℤ) (hu : |u| ≤ H) :
      dotAt f q (q+L) x u ∈ T :=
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
    have e : -P (x,u) = dotAt f q (q+L) (-x) (-u) := by
      simp [P,dotAt,slope,min_comm]
    rw [e]
    exact incl _ (hs _ hx) _ (by rw [abs_neg]; exact abs_le.mpr (mem_Icc.mp hu))
  · intro a ha e
    obtain ⟨⟨x,u⟩,h,rfl⟩ := mem_image.mp ha
    exact hf x (mem_product.mp h).1 (congrArg Prod.fst e)
  · rintro ⟨z,s,t⟩ h
    obtain ⟨x,hx,y,hy,he,hne⟩ := hc z h
    have ax : slope x < n := lt_of_le_of_lt (min_le_left _ _) x.val_lt
    have ay : slope y < n := lt_of_le_of_lt (min_le_left _ _) y.val_lt
    obtain ⟨u,v,hu,hv,huv,hst⟩ := solveAny B₀ q L _ _ hq hpos hp
      (dir.2 _ ax _ ay hne).2 (dir.1 _ ax) (dir.1 _ ay) (dir.2 _ ax _ ay hne).1 s t
    exact ⟨_,incl x hx _ hu,_,incl y hy _ hv,Prod.ext he (Prod.ext huv hst)⟩

end
private theorem send {n q p : ℕ} [NeZero n] [NeZero q] [NeZero p] [NeZero (n*(q*p))]
    (e : V n q p ≃+ ZMod (n*(q*p))) (D : ℕ) (hn : (n*(q*p))%2 = 0) (hd : D+1 < n*(q*p))
    (T : Finset (V n q p)) (hc : T.card+1 < D)
    (hs : ∀ x ∈ T, -x ∈ T) (hf : ∀ x ∈ T, -x ≠ x)
    (ha : ∀ z : V n q p, ∃ x ∈ T, ∃ y ∈ T, x+y=z) :
    Lewis.ExactTwo (n*(q*p)) D := by
  apply finish D hd hn (T.image e)
  · intro x hx
    obtain ⟨y,hy,rfl⟩ := mem_image.mp hx
    exact mem_image.mpr ⟨-y,hs _ hy,map_neg e y⟩
  · intro x hx eq
    obtain ⟨y,hy,rfl⟩ := mem_image.mp hx
    exact hf y hy (e.injective ((map_neg e _).trans eq))
  · exact (Nat.add_le_add_right card_image_le 1).trans_lt hc
  · intro z
    obtain ⟨x,hx,y,hy,he⟩ := ha (e.symm z)
    refine ⟨_,mem_image_of_mem _ hx,_,mem_image_of_mem _ hy,?_⟩
    rw [← map_add,he,e.apply_symm_apply]

private theorem realize {n : ℕ} [NeZero n] (f : ℕ → ℕ) (B₀ d r q L D : ℕ)
    (dir : Directions n B₀ f) (hn : (n*(q*(q+L)))%2 = 0)
    (hr : 0 < r) (hq : 2 < q) (hp : r+r < q+L)
    (hpos : 0 < L) (h1 : n.Coprime (q*(q+L))) (h2 : q.Coprime (q+L))
    (hcp' : B₀.factorial.Coprime (q+L))
    (hcost : (d+4*r)*q + overhead B₀ d r L + 1 < D) (hd : D+1 < n*(q*(q+L)))
    (S E : Finset (ZMod n)) (hsz : S.card ≤ d) (hb : E.card + 3*d+1 ≤ r^2)
    (hs : ∀ x ∈ S, -x ∈ S) (hc : ∀ z : ZMod n, z ∉ E → ∃ x ∈ S, ∃ y ∈ S, x+y=z) :
    Lewis.ExactTwo (n*(q*(q+L))) D := by
  have : NeZero q := ⟨by omega⟩
  have : NeZero (q+L) := ⟨by omega⟩
  let e := ((ZMod.chineseRemainder h1).trans
    (RingEquiv.prodCongr (RingEquiv.refl _) (ZMod.chineseRemainder h2))).toAddEquiv.symm
  obtain ⟨A,B,hA,hB,s,fr,c⟩ := separate S E hs hc
  obtain ⟨T,ht,st,ft,ct⟩ := liftAdjusted f B₀ q L dir (by omega) hpos hcp' A B s fr c
  obtain ⟨U,hu,su,fu,cu⟩ := repair hq hp hr B (by omega)
  refine send e D hn hd (T ∪ U) ?_ ?_ ?_ ?_
  · have h := ht.trans (Nat.mul_le_mul_right _ (hA.trans hsz))
    have := card_union_le T U
    have he : d*(q+2*(B₀+1)*L+1) + 2*(q*r+r*(q+L)+r^2) =
        (d+4*r)*q + overhead B₀ d r L := by unfold overhead; ring
    omega
  · intro x hx
    exact mem_union.mpr ((mem_union.mp hx).imp (st x) (su x))
  · intro x hx
    exact (mem_union.mp hx).elim (ft x) (fu x)
  · intro z
    by_cases hz : z.1 ∈ B
    · obtain ⟨x,hx,y,hy,he⟩ := cu z hz
      exact ⟨x,mem_union.mpr (.inr hx),y,mem_union.mpr (.inr hy),he⟩
    · obtain ⟨x,hx,y,hy,he⟩ := ct z hz
      exact ⟨x,mem_union.mpr (.inl hx),y,mem_union.mpr (.inl hy),he⟩


theorem any_order {n : ℕ} [NeZero n] (d r a b : ℕ)
    (hr : 0 < r) (S E : Finset (ZMod n)) (hsz : S.card ≤ d)
    (hb : E.card + 3*d+1 ≤ r^2) (hs : ∀ x ∈ S, -x ∈ S)
    (hc : ∀ z : ZMod n, z ∉ E → ∃ x ∈ S, ∃ y ∈ S, x+y=z)
    (h : a*(d+4*r)^2 < b*n) :
    ∃ D₀ : ℕ, ∀ D ≥ D₀, ∃ N : ℕ, N%2=0 ∧ a*D^2 < b*N ∧ Lewis.ExactTwo N D := by
  have hn := NeZero.pos n
  obtain ⟨B,f,dir⟩ := directions n
  let L := 2*n*B.factorial
  have hl : 0 < L := by have := Nat.factorial_pos B;unfold L;positivity
  have nl : n ≤ L := by
    have := Nat.le_mul_of_pos_right (2*n) (Nat.factorial_pos B)
    unfold L
    omega
  obtain ⟨D₀,hD₀⟩ := scale a b n (d+4*r) (overhead B d r n+(d+4*r)*L) L r hn
    (by omega) hl h
  refine ⟨D₀,fun D hD => ?_⟩
  obtain ⟨t,u,eq,hu,hp,cost,hd,ratio⟩ := hD₀ D hD
  let q := u+L-n
  have qe : q+n=u+L := by unfold q;omega
  have nq : u ≤ q := by omega
  have cp : L.Coprime (q+n) := by
    rw [qe,eq,show t*L+1+L=(t+1)*L+1 by ring,Nat.coprime_mul_right_add_right];simp
  have g := cp.of_dvd_left (show n ∣ L from dvd_mul_of_dvd_left (dvd_mul_left _ _) _)
  have g' := Nat.coprime_add_self_right.mp g
  have crt : q.Coprime (q+n) := by rw [add_comm,Nat.coprime_add_self_right];exact g'.symm
  have ev : (n*(q*(q+n)))%2 = 0 := by
    have even : 2 ∣ L := dvd_mul_of_dvd_left (dvd_mul_right _ _) _
    have tv : 2 ∣ t*L := dvd_mul_of_dvd_right even _
    have := Nat.mod_eq_zero_of_dvd tv
    have := Nat.mod_eq_zero_of_dvd even
    apply Nat.mod_eq_zero_of_dvd
    by_cases h : 2 ∣ n
    · exact dvd_mul_of_dvd_left h _
    exact dvd_mul_of_dvd_right (dvd_mul_of_dvd_left (by omega : 2 ∣ q) _) _
  have grow : n*(u*(u+L)) ≤ n*(q*(q+n)) := by
    rw [qe]
    exact Nat.mul_le_mul_left n (Nat.mul_le_mul_right _ nq)
  have c : (d+4*r)*q+overhead B d r n+1 < D := by
    have le := Nat.mul_le_mul_left (d+4*r) (by omega : q ≤ u+L)
    rw [mul_add] at le
    omega
  exact ⟨_,ev,ratio.trans_le (Nat.mul_le_mul_left _ grow),realize f B d r q n D dir ev hr
    (by omega) (by omega) hn (g'.mul_right g) crt (cp.of_dvd_left (dvd_mul_left _ _))
    c (hd.trans_le grow) S E hsz hb hs hc⟩

#print axioms any_order
end Descent
