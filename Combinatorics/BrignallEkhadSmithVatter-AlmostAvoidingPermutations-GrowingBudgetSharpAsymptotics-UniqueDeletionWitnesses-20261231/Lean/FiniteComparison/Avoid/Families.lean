import Avoid.Hook

open scoped BigOperators
namespace AlmostAvoid

theorem row_bound {D : Diagram} (hD : DownClosed D) {p : Cell} (hp : p ∈ D) :
    p.1 < D.card := by
  let S : Diagram := (Finset.range (p.1+1)).image (fun i => (i,p.2))
  have hs : S ⊆ D := by
    intro q hq
    obtain ⟨i,hi,rfl⟩ := Finset.mem_image.mp hq
    exact hD p hp _ (by have := Finset.mem_range.mp hi; omega) (by simp)
  have hc : S.card = p.1+1 := by
    rw [show S = _ from rfl,Finset.card_image_of_injective]
    · simp
    · intro a b h; exact congrArg Prod.fst h
  have H := Finset.card_le_card hs
  omega

noncomputable def partitions (t : ℕ) : Finset Diagram := by
  classical
  exact ((Finset.range t ×ˢ Finset.range t).powerset).filter
    (fun D => D.card=t ∧ DownClosed D)

theorem mem_partitions (t : ℕ) (D : Diagram) :
    D ∈ partitions t ↔ D.card=t ∧ DownClosed D := by
  classical
  simp only [partitions,Finset.mem_filter,Finset.mem_powerset]
  constructor
  · rintro ⟨_,h⟩; exact h
  · rintro ⟨hc,hd⟩
    refine ⟨?_,hc,hd⟩
    intro p hp
    exact Finset.mem_product.mpr ⟨Finset.mem_range.mpr (hc ▸ row_bound hd hp),
      Finset.mem_range.mpr (hc ▸ width_le_card hd hp)⟩

def rowPairs (N B : ℕ) : Finset ℕ :=
  (Finset.range (N+1)).filter fun b => B≤b ∧ b≤N-b

theorem mem_rowPairs {N B b : ℕ} :
    b ∈ rowPairs N B ↔ b≤N ∧ B≤b ∧ b≤N-b := by simp [rowPairs]

theorem shift_mem_join_iff (a b : ℕ) (D : Diagram) (p : Cell) :
    shift p ∈ join a b D ↔ p ∈ D := by
  have hnot : shift p ∉ top a b := by
    rw [mem_top]
    simp [shift]
  simp [join,hnot,tail_mem]

theorem second_row_join_iff (a b : ℕ) (D : Diagram) (j : ℕ) :
    (1,j) ∈ join a b D ↔ j<b := by
  have hnot : (1,j) ∉ tail D := by
    intro h
    obtain ⟨p,_,h⟩ := Finset.mem_map.mp h
    have H : p.1+2=1 := congrArg Prod.fst h
    omega
  simp [join,hnot,mem_top]

theorem join_injective (N : ℕ) :
    Function.Injective (fun x : ℕ × Diagram => join (N-x.1) x.1 x.2) := by
  rintro ⟨b,D⟩ ⟨c,E⟩ h
  change join (N-b) b D = join (N-c) c E at h
  have hb : b=c := by
    by_contra hn
    rcases lt_or_gt_of_ne hn with hh | hh
    · have he : (1,b) ∈ join (N-c) c E := (second_row_join_iff _ _ _ _).2 hh
      rw [← h] at he
      exact (Nat.lt_irrefl _) ((second_row_join_iff _ _ _ _).1 he)
    · have he : (1,c) ∈ join (N-b) b D := (second_row_join_iff _ _ _ _).2 hh
      rw [h] at he
      exact (Nat.lt_irrefl _) ((second_row_join_iff _ _ _ _).1 he)
  subst c
  have he : D=E := by
    ext p
    rw [← shift_mem_join_iff (N-b) b D p,← shift_mem_join_iff (N-b) b E p,h]
  subst E
  rfl

noncomputable def joins (N B t : ℕ) : Finset Diagram :=
  ((rowPairs N B) ×ˢ (partitions t)).image (fun x => join (N-x.1) x.1 x.2)

theorem joins_valid {N B t : ℕ} (hBt : t≤B) {D : Diagram} (hD : D ∈ joins N B t) :
    DownClosed D ∧ D.card=N+t := by
  obtain ⟨⟨b,E⟩,hmem,rfl⟩ := Finset.mem_image.mp hD
  obtain ⟨hb,hE⟩ := Finset.mem_product.mp hmem
  obtain ⟨hbN,hBb,hba⟩ := mem_rowPairs.mp hb
  obtain ⟨hc,hd⟩ := (mem_partitions t E).1 hE
  refine ⟨join_downClosed hba hd (fun p hp => by have H := width_le_card hd hp; omega),?_⟩
  rw [join_card,hc]
  omega

theorem uniform_shape_squared_lower {N B t b : ℕ} {E : Diagram}
    (hBt : t≤B) (hb : b ∈ rowPairs N B) (hE : E ∈ partitions t)
    (hδ : 0 ≤ (1-(2*t : ℚ)/(B-t+1 : ℕ))) :
    (1-(2*t : ℚ)/(B-t+1 : ℕ))^2 * ((N+t).choose t : ℚ)^2 *
        (hookValue (top (N-b) b))^2 * (hookValue E)^2 ≤
      (hookValue (join (N-b) b E))^2 := by
  obtain ⟨hbN,hBb,hba⟩ := mem_rowPairs.mp hb
  obtain ⟨hc,hd⟩ := (mem_partitions t E).1 hE
  have h := exact_hook_uniform_lower hba hd (show E.card≤b by omega)
  have hN : N-b+b=N := by omega
  rw [hc,hN] at h
  have hden : ((B-t+1 : ℕ) : ℚ) ≤ ((b-t+1 : ℕ) : ℚ) := by
    exact_mod_cast (show B-t+1 ≤ b-t+1 by omega)
  have hmono : (2*t : ℚ)/(b-t+1 : ℕ) ≤ (2*t : ℚ)/(B-t+1 : ℕ) :=
    div_le_div_of_nonneg_left (by positivity) (by positivity) hden
  have hval : 0 ≤ ((N+t).choose t : ℚ) * hookValue (top (N-b) b) * hookValue E := by
    have := hookValue_pos (top (N-b) b)
    have := hookValue_pos E
    positivity
  have hleft : (1-(2*t : ℚ)/(B-t+1 : ℕ)) *
       ((N+t).choose t : ℚ) * hookValue (top (N-b) b) * hookValue E ≤
      hookValue (join (N-b) b E) := by
    calc
      _ ≤ (1-(2*t : ℚ)/(b-t+1 : ℕ)) *
       ((N+t).choose t : ℚ) * hookValue (top (N-b) b) * hookValue E := by
        calc
          _ = (1-(2*t : ℚ)/(B-t+1 : ℕ)) * (((N+t).choose t : ℚ) * hookValue (top (N-b) b) * hookValue E) := by ring
          _ ≤ (1-(2*t : ℚ)/(b-t+1 : ℕ)) * (((N+t).choose t : ℚ) * hookValue (top (N-b) b) * hookValue E) :=
            mul_le_mul_of_nonneg_right (by linarith) hval
          _ = _ := by ring
      _ ≤ _ := h
  have hl0 : 0 ≤ (1-(2*t : ℚ)/(B-t+1 : ℕ)) *
        ((N+t).choose t : ℚ) * hookValue (top (N-b) b) * hookValue E := by
    have := hookValue_pos (top (N-b) b)
    have := hookValue_pos E
    positivity
  have hsq := pow_le_pow_left₀ hl0 hleft 2
  convert hsq using 1; ring

theorem sum_hook_squared_lower (N B t : ℕ) (hBt : t≤B)
    (hδ : 0 ≤ (1-(2*t : ℚ)/(B-t+1 : ℕ))) :
    (1-(2*t : ℚ)/(B-t+1 : ℕ))^2 * ((N+t).choose t : ℚ)^2 *
      (∑ b ∈ rowPairs N B, (hookValue (top (N-b) b))^2) *
      (∑ E ∈ partitions t, (hookValue E)^2) ≤
      ∑ D ∈ joins N B t, (hookValue D)^2 := by
  classical
  rw [joins,Finset.sum_image (join_injective N).injOn]
  calc
    _ = ∑ b ∈ rowPairs N B, ∑ E ∈ partitions t,
        (1-(2*t : ℚ)/(B-t+1 : ℕ))^2 * ((N+t).choose t : ℚ)^2 *
         (hookValue (top (N-b) b))^2 * (hookValue E)^2 := by
      simp only [Finset.mul_sum,Finset.sum_mul]
      exact Finset.sum_comm
    _ ≤ _ := by
      rw [Finset.sum_product]
      apply Finset.sum_le_sum
      intro b hb
      apply Finset.sum_le_sum
      intro E hE
      exact uniform_shape_squared_lower hBt hb hE hδ

end AlmostAvoid

#print axioms AlmostAvoid.row_bound
#print axioms AlmostAvoid.mem_partitions
#print axioms AlmostAvoid.mem_rowPairs
#print axioms AlmostAvoid.shift_mem_join_iff
#print axioms AlmostAvoid.second_row_join_iff
#print axioms AlmostAvoid.join_injective
#print axioms AlmostAvoid.joins_valid
#print axioms AlmostAvoid.uniform_shape_squared_lower
#print axioms AlmostAvoid.sum_hook_squared_lower
