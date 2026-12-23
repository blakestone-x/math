import Spread
import TwoLayers
namespace Twin.Wing
open Finset Transfer
set_option maxHeartbeats 800000

abbrev Space (w q R r U : ℕ) := ZMod w × ZMod q × ZMod R × ZMod r × ZMod U
variable {w q R r U p d : ℕ}
noncomputable def pt (q R r U : ℕ) (x : ZMod w) (k : ℕ) (u v : ℤ) :
    Space w q R r U := (x, ↑u, ↑((slope x:ℤ)*u), ↑v, ↑((k:ℤ)*v))

theorem pt_neg (x : ZMod w) (k : ℕ) (u v : ℤ) :
    -pt q R r U x k u v = pt q R r U (-x) k (-u) (-v) := by
  simp [pt,slope,min_comm]

open Parity (width bad not_bad bad_neg centered)

-- All p slopes are used on the projection. Only the first d slopes
-- are needed in the proof that two even summands cover a layer.
structure Lines (f : ℕ → ZMod w) (p : ℕ) (H J : ℤ)
    (Y : Finset (Space w q R r U)) : Prop where
  neg : ∀ y ∈ Y, -y ∈ Y
  put : ∀ k < p, ∀ u v : ℤ, 0 ≤ u → u ≤ H → |v| ≤ J → pt q R r U (f k) k u v ∈ Y

theorem build (f : ℕ → ZMod w) (p q L r M d : ℕ) :
    ∃ Y : Finset (Space w q (q+L) r (r+M)),
      Y.card ≤ p * width w q L * width d r M ∧
      (∀ y ∈ Y, ∃ k, y.1=f k ∨ y.1= -f k) ∧
      Lines f p (height w q L) (height d r M) Y := by
  let H := height w q L
  let J := height d r M
  let I := Icc 0 H
  let V := Icc (-J) J
  let F (s : ℕ × ℤ × ℤ) := pt q (q+L) r (r+M) (f s.1) s.1 s.2.1 s.2.2
  let T := (range p ×ˢ (I ×ˢ V)).image F
  have hI : 2*I.card ≤ width w q L := by
    unfold I width H height
    rw [Int.card_Icc,mul_assoc 2 (w+1) L]
    rw [show (w:ℤ)+1 = ↑(w+1:ℕ) by simp]
    omega
  have hV : V.card ≤ width d r M := by
    unfold V width J height
    rw [Int.card_Icc,mul_assoc 2 (d+1) M]
    rw [show (↑(d:ℕ):ℤ)+1 = ↑(d+1:ℕ) by simp]
    omega
  refine ⟨T ∪ T.image Neg.neg,?_,?_,?_,?_⟩
  · have hc : T.card ≤ p*(I.card*V.card) := card_image_le.trans (by simp)
    calc
      _ ≤ T.card + (T.image Neg.neg).card := card_union_le _ _
      _ ≤ p*(I.card*V.card)+p*(I.card*V.card) := Nat.add_le_add hc (card_image_le.trans hc)
      _ = p*(2*I.card)*V.card := by ring
      _ ≤ _ := Nat.mul_le_mul (Nat.mul_le_mul_left p hI) hV
  · intro y hy
    rcases mem_union.mp hy with h|h
    · obtain ⟨t,_,rfl⟩ := mem_image.mp h
      exact ⟨t.1,.inl rfl⟩
    obtain ⟨x,hx,rfl⟩ := mem_image.mp h
    obtain ⟨t,_,rfl⟩ := mem_image.mp hx
    exact ⟨t.1,.inr rfl⟩
  · intro y hy
    rcases mem_union.mp hy with g|g
    · exact mem_union.mpr (.inr (mem_image_of_mem _ g))
    obtain ⟨z,hz,rfl⟩ := mem_image.mp g
    rw [neg_neg]
    exact mem_union.mpr (.inl hz)
  · intro k hk u v hu hu' hv
    exact mem_union.mpr (.inl (mem_image.mpr ⟨(k,u,v),mem_product.mpr
      ⟨mem_range.mpr hk,mem_product.mpr ⟨mem_Icc.mpr ⟨hu,hu'⟩,mem_Icc.mpr (abs_le.mp hv)⟩⟩,rfl⟩))

variable {f : ℕ → ZMod w} {H J : ℤ} {Y : Finset (Space w q R r U)}

theorem choose_line (hdp : d < p) (hY : Lines f p H J Y) (x : ZMod w)
    (pos : ∃ k < d, f k = x) (neg : ∃ k < d, f k = -x)
    (u : ℤ) (hu : |u| ≤ H) :
    ∃ k < d, slope (f k) = slope x ∧
      ∀ v : ℤ, |v| ≤ J → pt q R r U x k u v ∈ Y := by
  rcases le_total 0 u with h|h
  · obtain ⟨k,hk,he⟩ := pos
    refine ⟨k,hk,by rw [he],fun v hv => ?_⟩
    rw [← he]
    exact hY.put k (by omega) _ _ h ((le_abs_self _).trans hu) hv
  obtain ⟨k,hk,he⟩ := neg
  refine ⟨k,hk,by simp [he,slope,min_comm],fun v hv => ?_⟩
  have a := hY.neg _ (hY.put k (by omega) (-u) (-v) (by omega) ((neg_le_abs _).trans hu)
    (by rw [abs_neg];exact hv))
  rwa [pt_neg,he,neg_neg,neg_neg,neg_neg] at a

theorem even_sum (hdp : d < p) [NeZero w] {L M : ℕ}
    {T : Finset (Space w q (q+L) r (r+M))}
    (hY : Lines f p (height w q L) (height d r M) T)
    (hq : 0 < q) (hL : 0 < L) (hL' : w.factorial ∣ L) (hc : L.Coprime (q+L))
    (hr : 0 < r) (hM : 0 < M) (hM' : d.factorial ∣ M) (hd : M.Coprime (r+M))
    (A : Finset (ZMod w)) (hs : ∀ x ∈ A, -x ∈ A)
    (hf : ∀ x ∈ A, ∃ k < d, f k = x)
    (z : ZMod w) (hz : ∃ x ∈ A, ∃ y ∈ A, x+y=z ∧ slope x ≠ slope y)
    (s : ZMod q) (t : ZMod (q+L)) (a : ZMod r) (b : ZMod (r+M)) :
    ∃ i ∈ T, ∃ j ∈ T, i+j = (z,s,t,a,b) := by
  obtain ⟨x,hx,y,hy,rfl,ne⟩ := hz
  have lt (v : ZMod w) : slope v < w := lt_of_le_of_lt (min_le_left _ _) v.val_lt
  obtain ⟨u,v,hu,hv,he,he'⟩ := solve w q L _ _ hq hL hL' hc (lt x) (lt y) ne s t
  obtain ⟨i,hi,ei,li⟩ := choose_line hdp hY x (hf x hx) (hf _ (hs _ hx)) u hu
  obtain ⟨j,hj,ej,lj⟩ := choose_line hdp hY y (hf y hy) (hf _ (hs _ hy)) v hv
  have neq : i ≠ j := by intro e;apply ne;rw [← ei,← ej,e]
  obtain ⟨c,d₀,hh,hg,ha,hb⟩ := solve d r M _ _ hr hM hM' hd hi hj neq a b
  exact ⟨_,li _ hh,_,lj _ hg,Prod.ext rfl
    (Prod.ext he (Prod.ext he' (Prod.ext ha hb)))⟩


variable [NeZero q] [NeZero r] [Fact p.Prime]
theorem project (hY : Lines f p H J Y) (hH : (q:ℤ)/2 ≤ H) (hJ : (r:ℤ)/2 ≤ J)
    (hp : p ∣ U) (s : ZMod q) (v : ZMod r) (t : ZMod p) (hv : v ∉ bad p r) :
    ∃ (a : ZMod w) (b : ZMod R) (c : ZMod U), (a,s,b,v,c) ∈ Y ∧
      ZMod.castHom hp (ZMod p) c = t := by
  let j := ZMod.castHom hp (ZMod p)
  have plus (x : ZMod q) (y : ZMod r) (z : ZMod p)
      (hx : 0 ≤ x.valMinAbs) (hy : y ∉ bad p r) :
      ∃ (a : ZMod w) (b : ZMod R) (c : ZMod U), (a,x,b,y,c) ∈ Y ∧ j c = z := by
    have hne := not_bad (Fact.out : p.Prime).pos y hy
    let k := (z / (y.valMinAbs : ZMod p)).val
    have hk : k < p := ZMod.val_lt _
    have h := hY.put k hk x.valMinAbs y.valMinAbs hx
      ((le_abs_self _).trans ((centered x).trans hH)) ((centered y).trans hJ)
    unfold pt at h
    rw [ZMod.coe_valMinAbs,ZMod.coe_valMinAbs] at h
    refine ⟨f k,_,_,h,?_⟩
    rw [map_intCast,Int.cast_mul,Int.cast_natCast]
    unfold k
    rw [ZMod.natCast_zmod_val,div_mul_cancel₀ _ hne]
  by_cases hs : 0 ≤ s.valMinAbs
  · exact plus s v t hs hv
  have hs' : 0 ≤ (-s).valMinAbs := by
    rw [ZMod.valMinAbs_nonneg_iff]
    have lt := s.val_lt
    have he : s.val ≠ 0 := by
      intro he; exact hs ((ZMod.valMinAbs_nonneg_iff _).mpr (by omega))
    have : NeZero s := ⟨by intro h; exact he (by rw [h,ZMod.val_zero])⟩
    rw [ZMod.val_neg_of_ne_zero s]
    rw [ZMod.valMinAbs_nonneg_iff] at hs
    omega
  obtain ⟨a,b,c,hc,h⟩ := plus (-s) (-v) (-t) hs' (bad_neg p v hv)
  have hy := hY.neg _ hc
  refine ⟨-a,-b,-c,?_,?_⟩
  · change (-(a),-(-s),-b,-(-v),-c) ∈ Y at hy
    simpa using hy
  · change j (-c) = t
    rw [map_neg,h,neg_neg]


end Twin.Wing
