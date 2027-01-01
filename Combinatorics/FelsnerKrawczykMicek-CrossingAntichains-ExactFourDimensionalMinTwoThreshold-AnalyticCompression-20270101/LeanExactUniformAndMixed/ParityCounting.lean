import NeighborAndTriple
namespace Crossing
open Classical
variable {I:Type*} [Fintype I] {d:ℕ}
theorem occupied_lower_levels {p:I→Fin d→ℤ} {h:I→ℤ} (hreach:∀ i,∃ j,h j=0∧reach (edge p h) i j)
    {a b:ℤ} (ha:0≤a) (hab:a≤b) (hb:(level h b).Nonempty) :
    (level h a).Nonempty := by
  obtain ⟨i,hi⟩:=hb
  obtain ⟨j,hj⟩:=attained_height hreach ha (by rw [mem_level.mp hi]; exact hab)
  exact ⟨j,mem_level.mpr hj⟩
omit [Fintype I] in theorem level_two_bridges_distinct {p:I→Fin d→ℤ} {h:I→ℤ} (hv:valid p h) (hd:d<4)
    {B X Y T:I} (w1:walk (short p h) 2 X B) (w2:walk (short p h) 2 T Y) :
    X≠Y := by
  intro H; subst Y
  have H:=no_long_shortwalk hv (by decide :2≤2+2) (walk_append w2 w1)
  omega
theorem level_card_ge_two {h:I→ℤ} {a:ℤ} {i j:I} (hi:h i=a) (hj:h j=a) (hne:i≠j) :
    2≤(level h a).card := by
  by_contra H
  exact hne (Finset.card_le_one.mp (by omega : (level h a).card≤1) i (mem_level.mpr hi) j (mem_level.mpr hj))
theorem card_levels_sum (h:I→ℤ) (N:ℕ) (hn:∀ i,0≤h i) (hb:∀ i,h i<N) :
    Fintype.card I=∑ a∈Finset.range N,(level h (a:ℤ)).card := by
  have H:=Finset.card_eq_sum_card_fiberwise (f:=fun i:I=>(h i).toNat) (s:=Finset.univ) (t:=Finset.range N)
    (fun i _=>Finset.mem_range.mpr (by change (h i).toNat<N; have H1:=hn i; have H2:=hb i; omega))
  change Fintype.card I=∑ a∈Finset.range N,(Finset.univ.filter (fun i:I=>(h i).toNat=a)).card at H
  convert H using 1
  apply Finset.sum_congr rfl
  intro a _
  congr 1
  ext i
  simp only [level,Finset.mem_filter,Finset.mem_univ,true_and]
  have H:=hn i
  omega
theorem parity_two_d2 {p:I→Fin 2→ℤ} {h:I→ℤ} (hv:valid p h)
    (hreach:∀ i,∃ j,h j=0∧reach (edge p h) i j) {a:ℤ} (ha:0≤a) :
    (level h a).card+(level h (a+2)).card≤2 := by
  by_cases H:(level h (a+2)).Nonempty
  · obtain ⟨X,Y,hX,hY,w⟩:=bridge_from_reach hreach ha H
    have HH:=neighboring_d2 hv hX hY w
    omega
  · rw [Finset.not_nonempty_iff_eq_empty.mp H,Finset.card_empty,add_zero]
    exact level_card_d2 hv a
theorem height_lt_four_d2 {p:I→Fin 2→ℤ} {h:I→ℤ} (hv:valid p h)
    (hreach:∀ i,∃ j,h j=0∧reach (edge p h) i j) (i:I) : h i<4 := by
  by_contra H
  have H4:(level h 4).Nonempty:=by
    obtain ⟨j,hj⟩:=attained_height hreach (by norm_num :0≤(4:ℤ)) (by omega :4≤h i)
    exact ⟨j,mem_level.mpr hj⟩
  have H2:=occupied_lower_levels hreach (a:=2) (b:=4) (by norm_num) (by norm_num) H4
  obtain ⟨X,B,hX,hB,w1⟩:=bridge_from_reach hreach (a:=0) (by norm_num) H2
  obtain ⟨T,Y,hT,hY,w2⟩:=bridge_from_reach hreach (a:=2) (by norm_num) H4
  have hne:=level_two_bridges_distinct hv (by decide :2<4) w1 w2
  have hh:2≤(level h 2).card:=level_card_ge_two (by simpa using hX) hY hne
  have HH:=neighboring_d2 hv hX hB w1
  norm_num at HH
  omega
theorem valid_d2_card {p:I→Fin 2→ℤ} {h:I→ℤ} (hv:valid p h) : Fintype.card I≤4 := by
  obtain ⟨H,hvH,hnH,hreach⟩:=compressed_family hv
  have hb:=height_lt_four_d2 hvH hreach
  have HC:=card_levels_sum H 4 hnH (by simpa using hb)
  have H0:=parity_two_d2 hvH hreach (a:=0) (by norm_num)
  have H1:=parity_two_d2 hvH hreach (a:=1) (by norm_num)
  norm_num [Finset.sum_range_succ] at HC H0 H1
  omega
theorem level_card_d3 {p:I→Fin 3→ℤ} {h:I→ℤ} (hv:valid p h) (a:ℤ) :
    (level h a).card≤4 := by
  let S:=↥(level h a)
  let p':S→Fin 2→ℤ:=fun i c=>p i.val c.castSucc
  let h':S→ℤ:=fun i=>p i.val 2
  have hv':valid p' h':=by
    intro i j hn
    have hne:i.val≠j.val:=fun H=>hn (Subtype.ext H)
    have H:=hv i.val j.val hne
    have hi:=mem_level.mp i.prop
    have hj:=mem_level.mp j.prop
    have hconvert {u v:S} (huv:above p h u.val v.val) : above p' h' u v := by
      have hu:=mem_level.mp u.prop
      have hvv:=mem_level.mp v.prop
      rcases huv with H|⟨c,hc⟩
      · omega
      · have Hcase:∀ c:Fin 3,c=0∨c=1∨c=2:=by decide
        rcases Hcase c with rfl|rfl|rfl
        · exact Or.inr ⟨0,hc⟩
        · exact Or.inr ⟨1,hc⟩
        · exact Or.inl hc
    have hbig {u v:S} (H:bigAbove p' h' u v) : bigAbove p h u.val v.val := by
      rcases H with H|⟨c,hc⟩
      · exact Or.inr ⟨2,H⟩
      · exact Or.inr ⟨c.castSucc,hc⟩
    exact ⟨hconvert H.1,hconvert H.2.1,fun ⟨h1,h2⟩=>H.2.2 ⟨hbig h1,hbig h2⟩⟩
  simpa [S] using valid_d2_card hv'
theorem height_lt_six_d3 {p:I→Fin 3→ℤ} {h:I→ℤ} (hv:valid p h)
    (hreach:∀ i,∃ j,h j=0∧reach (edge p h) i j) (i:I) : h i<6 := by
  by_contra H
  have H6:(level h 6).Nonempty:=by
    obtain ⟨j,hj⟩:=attained_height hreach (by norm_num :0≤(6:ℤ)) (by omega :6≤h i)
    exact ⟨j,mem_level.mpr hj⟩
  have H4:=occupied_lower_levels hreach (a:=4) (b:=6) (by norm_num) (by norm_num) H6
  have H2:=occupied_lower_levels hreach (a:=2) (b:=6) (by norm_num) (by norm_num) H6
  obtain ⟨X,B,hX,hB,w1⟩:=bridge_from_reach hreach (a:=0) (by norm_num) H2
  obtain ⟨T,Y,hT,hY,w2⟩:=bridge_from_reach hreach (a:=2) (by norm_num) H4
  obtain ⟨U,Z,hU,hZ,w3⟩:=bridge_from_reach hreach (a:=4) (by norm_num) H6
  have hne1:=level_two_bridges_distinct hv (by decide :3<4) w1 w2
  have hne2:=level_two_bridges_distinct hv (by decide :3<4) w2 w3
  have hh1:2≤(level h 2).card:=level_card_ge_two (by simpa using hX) hY hne1
  have hh2:2≤(level h 4).card:=level_card_ge_two (by simpa using hT) hZ hne2
  have HH:=neighboring_d3 hv hT hY w2
  norm_num at HH
  omega
theorem parity_three_d3 {p:I→Fin 3→ℤ} {h:I→ℤ} (hv:valid p h)
    (hreach:∀ i,∃ j,h j=0∧reach (edge p h) i j) {a:ℤ} (ha:0≤a) :
    (level h a).card+(level h (a+2)).card+(level h (a+4)).card≤4 := by
  by_cases H4:(level h (a+4)).Nonempty
  · have H2:=occupied_lower_levels hreach (a:=a+2) (b:=a+4) (by omega) (by omega) H4
    obtain ⟨X,B,hX,hB,w1⟩:=bridge_from_reach hreach ha H2
    obtain ⟨T,Y,hT,hY,w2⟩:=bridge_from_reach hreach (a:=a+2) (by omega) (by simpa [add_assoc] using H4)
    have Hmiddle:=triple_middle_two hv hB (by omega) hX hY w1 w2
    have H1:=neighboring_d3 hv hX hB w1
    have H2:=neighboring_d3 hv hT hY w2
    rw [show a+2+2=a+4 by ring] at H2
    omega
  · rw [Finset.not_nonempty_iff_eq_empty.mp H4,Finset.card_empty,add_zero]
    by_cases H2:(level h (a+2)).Nonempty
    · obtain ⟨X,Y,hX,hY,w⟩:=bridge_from_reach hreach ha H2
      exact (neighboring_d3 hv hX hY w).2
    · rw [Finset.not_nonempty_iff_eq_empty.mp H2,Finset.card_empty,add_zero]
      exact level_card_d3 hv a
theorem valid_d3_card {p:I→Fin 3→ℤ} {h:I→ℤ} (hv:valid p h) : Fintype.card I≤8 := by
  obtain ⟨H,hvH,hnH,hreach⟩:=compressed_family hv
  have hb:=height_lt_six_d3 hvH hreach
  have HC:=card_levels_sum H 6 hnH (by simpa using hb)
  have H0:=parity_three_d3 hvH hreach (a:=0) (by norm_num)
  have H1:=parity_three_d3 hvH hreach (a:=1) (by norm_num)
  norm_num [Finset.sum_range_succ] at HC H0 H1
  omega
end Crossing

#print axioms Crossing.occupied_lower_levels
#print axioms Crossing.level_two_bridges_distinct
#print axioms Crossing.level_card_ge_two
#print axioms Crossing.card_levels_sum
#print axioms Crossing.parity_two_d2
#print axioms Crossing.height_lt_four_d2
#print axioms Crossing.valid_d2_card
#print axioms Crossing.level_card_d3
#print axioms Crossing.height_lt_six_d3
#print axioms Crossing.parity_three_d3
#print axioms Crossing.valid_d3_card
