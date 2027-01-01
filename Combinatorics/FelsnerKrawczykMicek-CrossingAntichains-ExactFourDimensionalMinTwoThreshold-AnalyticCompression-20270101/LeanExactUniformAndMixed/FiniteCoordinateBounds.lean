import ShortBridges
namespace Crossing
open Classical
variable {I:Type*} {d:ℕ}
theorem pair_order_two_coords {p:I→Fin d→ℤ} {h:I→ℤ} (hv:valid p h) {i j:I} (hn:i≠j)
    {a b:Fin d} (hh:h i=h j) (hf:∀ c,c≠a→c≠b→p i c=p j c) :
    (p i a<p j a∧p j b<p i b)∨(p j a<p i a∧p i b<p j b) := by
  obtain ⟨H1,H2,_⟩:=hv i j hn
  have H1':∃ c,p j c<p i c:=by rcases H1 with H|H; omega; exact H
  have H2':∃ c,p i c<p j c:=by rcases H2 with H|H; omega; exact H
  obtain ⟨c,hc⟩:=H1'
  obtain ⟨e,he⟩:=H2'
  have hc':c=a∨c=b:=by by_contra H; push Not at H; linarith [hf c H.1 H.2]
  have he':e=a∨e=b:=by by_contra H; push Not at H; linarith [hf e H.1 H.2]
  rcases hc' with rfl|rfl <;> rcases he' with rfl|rfl
  · omega
  · exact Or.inr ⟨hc,he⟩
  · exact Or.inl ⟨he,hc⟩
  · omega
theorem two_coordinate_card {p:I→Fin d→ℤ} {h:I→ℤ} (hv:valid p h) (S:Finset I)
    {a b:Fin d} (hh:∀ i∈S,∀ j∈S,h i=h j) (hf:∀ i∈S,∀ j∈S,∀ c,c≠a→c≠b→p i c=p j c) :
    S.card≤2 := by
  by_contra H
  obtain ⟨i,j,k,hi,hj,hk,hij,hik,hjk⟩:=Finset.two_lt_card_iff.mp (lt_of_not_ge H)
  have H1:=pair_order_two_coords hv hij (hh i hi j hj) (hf i hi j hj)
  have H2:=pair_order_two_coords hv hik (hh i hi k hk) (hf i hi k hk)
  have H3:=pair_order_two_coords hv hjk (hh j hj k hk) (hf j hj k hk)
  have cross (x y:I) (hn:x≠y) : ¬(p y a+2≤p x a∧p x b+2≤p y b):=
    fun ⟨ha,hb⟩=>(hv x y hn).2.2 ⟨Or.inr ⟨a,ha⟩,Or.inr ⟨b,hb⟩⟩
  have c1:=cross i j hij
  have c2:=cross j i hij.symm
  have c3:=cross i k hik
  have c4:=cross k i hik.symm
  have c5:=cross j k hjk
  have c6:=cross k j hjk.symm
  rcases H1 with ⟨h1,h2⟩|⟨h1,h2⟩ <;> rcases H2 with ⟨h3,h4⟩|⟨h3,h4⟩ <;>
    rcases H3 with ⟨h5,h6⟩|⟨h5,h6⟩ <;> omega
variable [Fintype I]
noncomputable def level (h:I→ℤ) (a:ℤ) : Finset I := Finset.univ.filter fun i=>h i=a
theorem mem_level {h:I→ℤ} {a:ℤ} {i:I} : i∈level h a↔h i=a := by simp [level]
theorem level_card_d2 {p:I→Fin 2→ℤ} {h:I→ℤ} (hv:valid p h) (a:ℤ) :
    (level h a).card≤2 := by
  apply two_coordinate_card hv (level h a) (a:=0) (b:=1)
  · intro i hi j hj
    exact mem_level.mp hi |>.trans (mem_level.mp hj).symm
  · intro i hi j hj c h1 h2
    fin_cases c <;> contradiction
omit [Fintype I] in theorem fixed_coord_card_d3 {p:I→Fin 3→ℤ} {h:I→ℤ} (hv:valid p h) (S:Finset I)
    (j:Fin 3) (hh:∀ x∈S,∀ y∈S,h x=h y) (hf:∀ x∈S,∀ y∈S,p x j=p y j) :
    S.card≤2 := by
  fin_cases j
  · apply two_coordinate_card hv S (a:=1) (b:=2) hh
    intro x hx y hy c ha hb
    fin_cases c <;> first | exact hf x hx y hy | contradiction
  · apply two_coordinate_card hv S (a:=0) (b:=2) hh
    intro x hx y hy c ha hb
    fin_cases c <;> first | exact hf x hx y hy | contradiction
  · apply two_coordinate_card hv S (a:=0) (b:=1) hh
    intro x hx y hy c ha hb
    fin_cases c <;> first | exact hf x hx y hy | contradiction
omit [Fintype I] in theorem lower_other_slack {p:I→Fin d→ℤ} {h:I→ℤ} (hv:valid p h) {X Y A:I}
    (hXY:h X=h Y+2) (hAY:h A=h Y) (hne:A≠Y)
    (hmono:∀ a,p X a≤p Y a) :
    ∃ a,p X a=p Y a∧p A a=p Y a+1 := by
  have H:=above p h A Y
  obtain ⟨H1,_,_⟩:=hv A Y hne
  rcases H1 with H1|⟨a,ha⟩
  · omega
  · have HA:=lower_upper_bound hv (i:=A) (j:=X) (by omega) a
    have hm:=hmono a
    exact ⟨a,by omega,by omega⟩
omit [Fintype I] in theorem upper_other_slack {p:I→Fin d→ℤ} {h:I→ℤ} (hv:valid p h) {X Y B:I}
    (hXY:h X=h Y+2) (hBX:h B=h X) (hne:B≠X)
    (hmono:∀ a,p X a≤p Y a) :
    ∃ a,p X a=p Y a∧p B a=p X a-1 := by
  obtain ⟨_,H1,_⟩:=hv B X hne
  rcases H1 with H1|⟨a,ha⟩
  · omega
  · have HA:=lower_upper_bound hv (i:=Y) (j:=B) (by omega) a
    have hm:=hmono a
    exact ⟨a,by omega,by omega⟩
omit [Fintype I] in theorem bridge_no_slack_d2 {p:I→Fin 2→ℤ} {h:I→ℤ} (hv:valid p h) {X Y:I} (w:walk (short p h) 2 X Y) :
    ∀ a,p X a≠p Y a := by
  obtain ⟨H1,H2⟩:=shortwalk_digit_bounds hv (by decide :2≤2) w
  intro a he
  have H0:=H1 0
  have Hn:=H1 1
  rw [Fin.sum_univ_two] at H2
  have Hcase:∀ a:Fin 2,a=0∨a=1:=by decide
  rcases Hcase a with rfl|rfl <;> omega
omit [Fintype I] in theorem bridge_slack_unique_d3 {p:I→Fin 3→ℤ} {h:I→ℤ} (hv:valid p h) {X Y:I} (w:walk (short p h) 2 X Y) :
    ∀ a b,p X a=p Y a→p X b=p Y b→a=b := by
  obtain ⟨H1,H2⟩:=shortwalk_digit_bounds hv (by decide :2≤2) w
  intro a b ha hb
  have H0:=H1 0
  have Hn:=H1 1
  have Hm:=H1 2
  rw [Fin.sum_univ_three] at H2
  have Hcase:∀ a:Fin 3,a=0∨a=1∨a=2:=by decide
  rcases Hcase a with rfl|rfl|rfl <;> rcases Hcase b with rfl|rfl|rfl <;> first | rfl | omega
theorem neighboring_d2 {p:I→Fin 2→ℤ} {h:I→ℤ} (hv:valid p h) {a:ℤ} {X Y:I}
    (hx:h X=a+2) (hy:h Y=a) (w:walk (short p h) 2 X Y) :
    (level h a).card≤1∧(level h (a+2)).card≤1 := by
  constructor
  · haveI : Nonempty I:=⟨Y⟩
    apply Finset.card_le_one_iff_subset_singleton.mpr
    refine ⟨Y,?_⟩
    intro A hA
    rw [Finset.mem_singleton]
    by_contra hne
    obtain ⟨b,hb,_⟩:=lower_other_slack hv (by omega) (by rw [mem_level.mp hA,hy]) hne (shortwalk_mono w)
    exact bridge_no_slack_d2 hv w b hb
  · haveI : Nonempty I:=⟨X⟩
    apply Finset.card_le_one_iff_subset_singleton.mpr
    refine ⟨X,?_⟩
    intro B hB
    rw [Finset.mem_singleton]
    by_contra hne
    obtain ⟨b,hb,_⟩:=upper_other_slack hv (by omega) (by rw [mem_level.mp hB,hx]) hne (shortwalk_mono w)
    exact bridge_no_slack_d2 hv w b hb
end Crossing

#print axioms Crossing.pair_order_two_coords
#print axioms Crossing.two_coordinate_card
#print axioms Crossing.level
#print axioms Crossing.mem_level
#print axioms Crossing.level_card_d2
#print axioms Crossing.fixed_coord_card_d3
#print axioms Crossing.lower_other_slack
#print axioms Crossing.upper_other_slack
#print axioms Crossing.bridge_no_slack_d2
#print axioms Crossing.bridge_slack_unique_d3
#print axioms Crossing.neighboring_d2
