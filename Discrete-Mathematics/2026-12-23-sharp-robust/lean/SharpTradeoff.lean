import PathCap
import JumpCap

namespace Sharp
open Finset SimpleGraph Robust
set_option maxHeartbeats 1200000

private theorem approx (c : ℝ) (hc : c < 1/2) :
    ∃ a b : ℕ, 0 < b ∧ 2*a < b ∧ c*b ≤ a := by
  let t := max c 0
  have h₀ : 0 ≤ t := le_max_right _ _
  have lt : t < 1/2 := max_lt hc (by norm_num)
  let e := 1/2 - t
  have pe : 0 < e := sub_pos.mpr lt
  obtain ⟨b,hb⟩ := exists_nat_gt (1/e)
  have pb : 0 < (b:ℝ) := lt_trans (by positivity) hb
  have he := (div_lt_iff₀ pe).mp hb
  let a := ⌊t*(b:ℝ)⌋₊+1
  have up : (a:ℝ) ≤ t*(b:ℝ)+1 := by
    unfold a
    rw [Nat.cast_add,Nat.cast_one]
    exact add_le_add_left (Nat.floor_le (mul_nonneg h₀ pb.le)) _
  have down : t*(b:ℝ) < (a:ℝ) := by
    unfold a
    rw [Nat.cast_add,Nat.cast_one]
    exact Nat.lt_floor_add_one _
  refine ⟨a,b,Nat.cast_pos.mp pb,?_,(mul_le_mul_of_nonneg_right (le_max_left _ _) pb.le).trans down.le⟩
  have ab : 2*(a:ℝ)<b := by unfold e at he;nlinarith
  exact_mod_cast ab

/-- Exact degree, two-step paths and tolerance of whole jump failures. -/
theorem circulants (c : ℝ) (hc : c < 1/2) :
    ∃ K : ℕ, 0 < K ∧ ∀ m ≥ K, ∀ D ≥ m*K,
      ∃ (N : ℕ) (_ : NeZero N) (T : Finset (ZMod N)),
        c*(D : ℝ)^2 < (m : ℝ)*N ∧ 0 ∉ T ∧ (∀ x ∈ T, -x ∈ T) ∧ T.card = D ∧
        Guarantees N D m T ∧ Mixed N m T := by
  obtain ⟨a,b,hb,ha,le⟩ := approx c hc
  obtain ⟨K,hK,g⟩ := growing _ _ ha
  refine ⟨K,hK,fun m hm D hd => ?_⟩
  obtain ⟨N,nz,T,w,t⟩ := g m hm D hd
  refine ⟨N,nz,T,?_,t.1,t.2.1,t.2.2.1,guarantees (by omega) t⟩
  apply lt_of_mul_lt_mul_left _ (Nat.cast_nonneg b)
  calc
    _ = c*b*(D:ℝ)^2 := by ring
    _ ≤ (a:ℝ)*D^2 := mul_le_mul_of_nonneg_right le (sq_nonneg _)
    _ < _ := by exact_mod_cast w

/-- r internally disjoint paths of length at most two, and tolerance of
fewer than j failed inverse pairs. Either condition can be left out using 0. -/
def Fits (N : ℕ) [NeZero N] (D r j : ℕ) (T : Finset (ZMod N)) : Prop :=
  let G := circulantGraph (T : Set (ZMod N))
  0 ∉ T ∧ (∀ x ∈ T, -x ∈ T) ∧ T.card = D ∧ G.IsRegularOfDegree D ∧ G.ediam = 2 ∧
    Vertex G r ∧ Outage T j

theorem upper {N D r j : ℕ} [NeZero N] {T : Finset (ZMod N)}
    (h : Fits N D r j T) : max r (2*j)*(N-1) ≤ D*(D+2) := by
  obtain ⟨no,sym,sz,reg,_,v,o⟩ := h
  have a := vertex_cap _ _ _ (fun x => (reg x).le) v
  rw [ZMod.card] at a
  have b := jump_cap no sym sz o
  rcases le_total r (2*j) with e|e
  · rwa [max_eq_right e]
  rw [max_eq_left e]
  exact a.trans (by nlinarith)

private theorem round_bound (c : ℝ) (hc : 0 ≤ c) (lt : c < 1) :
    ∃ K : ℕ, ∀ w ≥ K, ∀ m : ℕ, 2*m ≤ w+1 →
      c*m ≤ ((1+c)/4)*(w : ℝ) := by
  obtain ⟨K,h⟩ := exists_nat_gt (2*c/(1-c))
  refine ⟨K,fun w hw m hm => ?_⟩
  have a := (div_lt_iff₀ (by linarith : 0 < 1-c)).mp
    (h.trans_le (Nat.cast_le.mpr hw))
  have b : 2*(m:ℝ) ≤ w+1 := by exact_mod_cast hm
  nlinarith [mul_le_mul_of_nonneg_left b hc]

theorem tradeoff (c : ℝ) (hc : c < 1) :
    ∃ K : ℕ, 0 < K ∧ ∀ r j : ℕ, K ≤ max r (2*j) → ∀ D ≥ max r (2*j)*K,
      ∃ (N : ℕ) (_ : NeZero N) (T : Finset (ZMod N)),
        c*(D:ℝ)^2 < (max r (2*j) : ℕ)*(N:ℝ) ∧ Fits N D r j T ∧
        Mixed N ((max r (2*j)+1)/2) T := by
  let b := max c 0
  have hb : b < 1 := max_lt hc (by norm_num)
  obtain ⟨A,hA,g⟩ := circulants ((1+b)/4) (by linarith)
  obtain ⟨B,f⟩ := round_bound b (le_max_right _ _) hb
  let K := 2*A+B
  refine ⟨K,by unfold K;omega,fun r j hw D hd => ?_⟩
  let w := max r (2*j)
  let m := (w+1)/2
  change K ≤ w at hw
  have mw : m ≤ w := by unfold m;omega
  have hm : A ≤ m := by unfold K at hw;unfold m;omega
  have d : m*A ≤ D := (Nat.mul_le_mul mw (show A ≤ K by unfold K;omega)).trans hd
  obtain ⟨N,nz,T,eq,no,sy,sz,⟨reg,diam,cn,ot⟩,mx⟩ := g m hm D d
  refine ⟨N,nz,T,?_,⟨no,sy,sz,reg,diam,?_,?_⟩,mx⟩
  · have mp : 0 < (m:ℝ) := Nat.cast_pos.mpr (by omega)
    have wp : 0 < (w:ℝ) := Nat.cast_pos.mpr (by omega)
    have le : c*m ≤ ((1+b)/4)*(w:ℝ) :=
      (mul_le_mul_of_nonneg_right (le_max_left c 0) mp.le).trans
        (f w (by unfold K at hw;omega) m (by unfold m;omega))
    apply lt_of_mul_lt_mul_left _ mp.le
    calc
      _ = (c*m)*(D:ℝ)^2 := by ring
      _ ≤ ((1+b)/4*w)*(D:ℝ)^2 := mul_le_mul_of_nonneg_right le (sq_nonneg _)
      _ = w*(((1+b)/4)*(D:ℝ)^2) := by ring
      _ < w*((m:ℝ)*N) := mul_lt_mul_of_pos_left eq wp
      _ = _ := by change (w:ℝ)*(m*N) = m*((w:ℝ)*N);ring
  · intro u v _
    have le : r ≤ 2*m := by unfold m w;omega
    exact (le.trans (cn u v)).trans (Nat.le_add_right _ _)
  · intro F hf
    have le : j ≤ m := by unfold m w;omega
    exact (ot F (hf.trans_le le)).le

#print axioms circulants
#print axioms upper
#print axioms tradeoff
end Sharp
