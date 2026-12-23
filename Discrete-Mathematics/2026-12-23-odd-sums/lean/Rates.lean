import ParitySplit
import Mathlib.Analysis.Real.Sqrt

/-! We work internally with the size D+1 of the basis (including zero).
Slack in the leading coefficient allows a change of normalization. -/
namespace Descent
open Lewis Finset
set_option maxHeartbeats 1400000

def Ordinary (c : ℝ) : Prop :=
  ∃ u : ℝ, c < u ∧ ∃ D₀ : ℕ, ∀ D ≥ D₀, ∃ N : ℕ,
    u * (D : ℝ)^2 < (N : ℝ) ∧ ExactTwo N D

def Rate (c : ℝ) : Prop :=
  ∃ D₀ : ℕ, ∀ D ≥ D₀, ∃ N : ℕ, N%2 = 0 ∧
    c * ((D : ℝ)+1)^2 < (N : ℝ) ∧ ExactTwo N D

private theorem rational {c : ℝ} {n d : ℕ} (hc : 0<c) (hd : 0<d)
    (lt : c*(d:ℝ) < (n:ℝ)) :
    ∃ a b : ℕ, c*b < (a:ℝ) ∧ a*d < b*n := by
  obtain ⟨b,hb⟩ := exists_nat_gt ((d:ℝ)/(n-c*d))
  have pd : 0 < (d:ℝ) := by exact_mod_cast hd
  have bd := (div_lt_iff₀ (sub_pos.mpr lt)).mp hb
  let a := ⌊c*(b:ℝ)⌋₊+1
  have up : (a:ℝ) ≤ c*(b:ℝ)+1 := by
    unfold a
    rw [Nat.cast_add,Nat.cast_one]
    exact add_le_add_left (Nat.floor_le (by positivity)) _
  have lo : c*(b:ℝ) < (a:ℝ) := by
    unfold a
    rw [Nat.cast_add,Nat.cast_one]
    exact Nat.lt_floor_add_one _
  refine ⟨a,b,lo,?_⟩
  have r : (a:ℝ)*d < (b:ℝ)*n := by nlinarith [mul_le_mul_of_nonneg_right up pd.le]
  exact_mod_cast r

theorem lift {n d r : ℕ} [NeZero n] {c : ℝ} (hc : 0<c)
    (hr : 0 < r) (S E : Finset (ZMod n)) (hsz : S.card ≤ d)
    (hb : E.card + 3*d+1 ≤ r^2) (hs : ∀ x ∈ S, -x ∈ S)
    (h : ∀ z : ZMod n, z ∉ E → ∃ x ∈ S, ∃ y ∈ S, x+y=z)
    (lt : c*((d:ℝ)+4*r)^2 < (n:ℝ)) : Rate c := by
  obtain ⟨a,b,gap,ha⟩ := rational (d:=(d+4*r)^2) (n:=n) hc (by positivity) (by
    push_cast;exact lt)
  obtain ⟨L,f⟩ := any_order d r a b hr S E hsz hb hs h ha
  obtain ⟨K,hK⟩ := exists_nat_gt (3*c*b/(a-c*b))
  refine ⟨L+K+1,fun D hD => ?_⟩
  obtain ⟨N,ev,ratio,ex⟩ := f D (by omega)
  have pd : (1:ℝ) ≤ D := by exact_mod_cast (by omega : 1 ≤ D)
  have z := (div_lt_iff₀ (sub_pos.mpr gap)).mp
    (hK.trans_le (show (K:ℝ) ≤ D by exact_mod_cast (by omega : K ≤ D)))
  have bd : 0 < (b:ℝ) := by
    have : 0 < b := Nat.pos_of_mul_pos_right (Nat.zero_lt_of_lt ha)
    exact_mod_cast this
  refine ⟨N,ev,?_,ex⟩
  apply lt_of_mul_lt_mul_left _ bd.le
  calc
    _ ≤ (c*b)*((D:ℝ)^2+3*D) := by
      rw [← mul_assoc,mul_comm (b:ℝ) c]
      exact mul_le_mul_of_nonneg_left (by nlinarith) (by positivity)
    _ ≤ (a:ℝ)*D^2 := by nlinarith [mul_le_mul_of_nonneg_right z.le (by linarith : 0 ≤ (D:ℝ))]
    _ < (b:ℝ)*N := by exact_mod_cast ratio

theorem initial {c : ℝ} (hc : 0<c) (h : Ordinary c) : ∃ u : ℝ, c<u ∧ Rate u := by
  obtain ⟨b,hb,L,g⟩ := h
  obtain ⟨u,cu,ub⟩ := exists_between hb
  have pu := hc.trans cu
  obtain ⟨K,hK⟩ := exists_nat_gt (100*u/(b-u))
  let x := L+K+3
  have xp : 3 ≤ x := by unfold x;omega
  have d : L ≤ x^2 := by
    have : L ≤ x := by unfold x;omega
    nlinarith
  obtain ⟨N,hi,E⟩ := g _ d
  have np : 0 < (N:ℝ) := (mul_nonneg (hc.trans hb).le (sq_nonneg _)).trans_lt hi
  let : NeZero N := ⟨(Nat.cast_pos.mp np).ne'⟩
  obtain ⟨T,no,sym,sz,sum,_⟩ := E
  let S := insert 0 T
  refine ⟨u,cu,lift (d:=x^2+1) (r:=2*x) pu (by omega) S ∅ ?_ ?_ ?_
    (fun z _ => sum z) ?_⟩
  · rw [show S=insert 0 T by rfl,card_insert_of_notMem no,sz]
  · rw [card_empty];nlinarith
  · intro y hy
    rcases mem_insert.mp hy with rfl|hh
    · exact mem_insert.mpr (.inl neg_zero)
    exact mem_insert_of_mem (sym _ hh)
  · push_cast at hi ⊢
    have p : (3:ℝ) ≤ x := by exact_mod_cast xp
    have z := (div_lt_iff₀ (sub_pos.mpr ub)).mp
      (hK.trans_le (show (K:ℝ) ≤ x by exact_mod_cast (by unfold x;omega : K ≤ x)))
    have x₃ : (0:ℝ) < (x:ℝ)^3 := by
      have : (0:ℝ)<x := by linarith
      positivity
    calc
      _ ≤ u*((x:ℝ)^2+9*x)^2 := mul_le_mul_of_nonneg_left
        (pow_le_pow_left₀ (by positivity) (by linarith) _) pu.le
      _ ≤ u*(((x:ℝ)^2)^2+100*x^3) := by
        apply mul_le_mul_of_nonneg_left _ pu.le
        nlinarith [mul_le_mul_of_nonneg_right p (sq_nonneg (x:ℝ))]
      _ < b*((x:ℝ)^2)^2 := by nlinarith [mul_lt_mul_of_pos_right z x₃]
      _ < _ := hi

theorem bound {n : ℕ} [NeZero n] (S : Finset (ZMod n))
    (h : ∀ z, ∃ x ∈ S, ∃ y ∈ S, x+y=z) : n ≤ S.card^2 := by
  let F (a : ZMod n × ZMod n) := a.1+a.2
  have sub : (univ : Finset (ZMod n)) ⊆ (S ×ˢ S).image F := by
    intro z _
    obtain ⟨x,hx,y,hy,e⟩ := h z
    exact mem_image.mpr ⟨(x,y),mem_product.mpr ⟨hx,hy⟩,e⟩
  simpa only [card_univ,ZMod.card,card_product,sq] using (card_le_card sub).trans card_image_le

theorem Rate.le_one {u : ℝ} (hu : 0<u) (h : Rate u) : u ≤ 1 := by
  obtain ⟨L,g⟩ := h
  obtain ⟨N,_,gt,T,no,_,sz,cov,_⟩ := g L le_rfl
  have hn : 0 < (N:ℝ) := lt_trans (by positivity) gt
  let : NeZero N := ⟨(Nat.cast_pos.mp hn).ne'⟩
  have up := bound (insert 0 T) cov
  rw [card_insert_of_notMem no,sz] at up
  have r : (N:ℝ) ≤ ((L:ℝ)+1)^2 := by exact_mod_cast up
  exact le_of_lt (lt_of_mul_lt_mul_right (by rw [one_mul];exact gt.trans_le r)
    (sq_nonneg ((L:ℝ)+1)))

#print axioms initial
end Descent
