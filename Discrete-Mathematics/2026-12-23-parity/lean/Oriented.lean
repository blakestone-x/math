import ParityBase
namespace Parity
open Finset Transfer
set_option maxHeartbeats 800000

variable {w q R r U p : ℕ}
noncomputable def pt (q R r U : ℕ) (x : ZMod w) (k : ℕ) (u v : ℤ) :
    Space w q R r U := (dbl w x, ↑u, ↑((slope x:ℤ)*u), ↑v, ↑((k:ℤ)*v))

theorem pt_neg (x : ZMod w) (k : ℕ) (u v : ℤ) :
    -pt q R r U x k u v = pt q R r U (-x) k (-u) (-v) := by
  simp [pt,slope,min_comm]

def width (n q L : ℕ) := q + 2*(n+1)*L + 2

-- All p slopes are used on the projection. Only slopes below p-1
-- are needed in the proof that two even summands cover a layer.
structure Lines (f : ℕ → ZMod w) (p : ℕ) (H J : ℤ)
    (Y : Finset (Space w q R r U)) : Prop where
  neg : ∀ y ∈ Y, -y ∈ Y
  put : ∀ k < p, ∀ u v : ℤ, 0 ≤ u → u ≤ H → |v| ≤ J → pt q R r U (f k) k u v ∈ Y

theorem build (f : ℕ → ZMod w) (p q L r M : ℕ) :
    ∃ Y : Finset (Space w q (q+L) r (r+M)),
      Y.card ≤ p * width w q L * width (p-1) r M ∧
      Lines f p (height w q L) (height (p-1) r M) Y := by
  let H := height w q L
  let J := height (p-1) r M
  let I := Icc 0 H
  let V := Icc (-J) J
  let F (s : ℕ × ℤ × ℤ) := pt q (q+L) r (r+M) (f s.1) s.1 s.2.1 s.2.2
  let T := (range p ×ˢ (I ×ˢ V)).image F
  have hI : 2*I.card ≤ width w q L := by
    unfold I width H height
    rw [Int.card_Icc,mul_assoc 2 (w+1) L]
    rw [show (w:ℤ)+1 = ↑(w+1:ℕ) by simp]
    omega
  have hV : V.card ≤ width (p-1) r M := by
    unfold V width J height
    rw [Int.card_Icc,mul_assoc 2 (p-1+1) M]
    rw [show (↑(p-1:ℕ):ℤ)+1 = ↑(p-1+1:ℕ) by simp]
    omega
  refine ⟨T ∪ T.image Neg.neg,?_,?_,?_⟩
  · have hc : T.card ≤ p*(I.card*V.card) := card_image_le.trans (by simp)
    calc
      _ ≤ T.card + (T.image Neg.neg).card := card_union_le _ _
      _ ≤ p*(I.card*V.card)+p*(I.card*V.card) := Nat.add_le_add hc (card_image_le.trans hc)
      _ = p*(2*I.card)*V.card := by ring
      _ ≤ _ := Nat.mul_le_mul (Nat.mul_le_mul_left p hI) hV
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

theorem choose_line (hY : Lines f p H J Y) (x : ZMod w)
    (pos : ∃ k < p-1, f k = x) (neg : ∃ k < p-1, f k = -x)
    (u : ℤ) (hu : |u| ≤ H) :
    ∃ k < p-1, slope (f k) = slope x ∧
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

theorem even_sum [NeZero w] {L M : ℕ}
    {T : Finset (Space w q (q+L) r (r+M))}
    (hY : Lines f p (height w q L) (height (p-1) r M) T)
    (hq : 0 < q) (hL : 0 < L) (hL' : w.factorial ∣ L) (hc : L.Coprime (q+L))
    (hr : 0 < r) (hM : 0 < M) (hM' : (p-1).factorial ∣ M) (hd : M.Coprime (r+M))
    (A : Finset (ZMod w)) (hs : ∀ x ∈ A, -x ∈ A)
    (hf : ∀ x ∈ A, ∃ k < p-1, f k = x)
    (z : ZMod w) (hz : ∃ x ∈ A, ∃ y ∈ A, x+y=z ∧ slope x ≠ slope y)
    (s : ZMod q) (t : ZMod (q+L)) (a : ZMod r) (b : ZMod (r+M)) :
    ∃ i ∈ T, ∃ j ∈ T, i+j = (dbl w z,s,t,a,b) := by
  obtain ⟨x,hx,y,hy,rfl,ne⟩ := hz
  have lt (v : ZMod w) : slope v < w := lt_of_le_of_lt (min_le_left _ _) v.val_lt
  obtain ⟨u,v,hu,hv,he,he'⟩ := solve w q L _ _ hq hL hL' hc (lt x) (lt y) ne s t
  obtain ⟨i,hi,ei,li⟩ := choose_line hY x (hf x hx) (hf _ (hs _ hx)) u hu
  obtain ⟨j,hj,ej,lj⟩ := choose_line hY y (hf y hy) (hf _ (hs _ hy)) v hv
  have neq : i ≠ j := by intro e;apply ne;rw [← ei,← ej,e]
  obtain ⟨c,d,hh,hg,ha,hb⟩ := solve (p-1) r M _ _ hr hM hM' hd hi hj neq a b
  exact ⟨_,li _ hh,_,lj _ hg,Prod.ext (map_add (dbl w) x y).symm
    (Prod.ext he (Prod.ext he' (Prod.ext ha hb)))⟩
end Parity
