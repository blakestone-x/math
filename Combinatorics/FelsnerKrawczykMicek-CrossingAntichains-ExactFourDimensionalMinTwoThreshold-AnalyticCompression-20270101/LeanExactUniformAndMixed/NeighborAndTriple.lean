import FiniteCoordinateBounds
namespace Crossing
open Classical
variable {I:Type*} [Fintype I]
theorem other_level_of_card {h:I→ℤ} {a:ℤ} {Y:I} (_hy:h Y=a) (H:1<(level h a).card) :
    ∃ A∈level h a,A≠Y := by
  by_contra Hbad
  push Not at Hbad
  have H1:(level h a).card≤1:=by
    apply Finset.card_le_one_iff.mpr
    intro i j hi hj
    rw [Hbad i hi,Hbad j hj]
  omega
theorem neighboring_d3 {p:I→Fin 3→ℤ} {h:I→ℤ} (hv:valid p h) {a:ℤ} {X Y:I}
    (hx:h X=a+2) (hy:h Y=a) (w:walk (short p h) 2 X Y) :
    ((level h a).card≤1∨(level h (a+2)).card≤1) ∧ (level h a).card+(level h (a+2)).card≤4 := by
  have hn:h X=h Y+2:=by omega
  have hm:=shortwalk_mono w
  have hs:=bridge_slack_unique_d3 hv w
  have hL3:(level h a).card≤3:=by
    by_contra H
    have hgt:1<(level h a).card:=by omega
    obtain ⟨A,hA,hAY⟩:=other_level_of_card hy hgt
    obtain ⟨j,hj,_⟩:=lower_other_slack hv hn (by rw [mem_level.mp hA,hy]) hAY hm
    have hfix:∀ B∈(level h a).erase Y,p B j=p Y j+1:=by
      intro B hB
      obtain ⟨hne,hmB⟩:=Finset.mem_erase.mp hB
      obtain ⟨c,hc,hc'⟩:=lower_other_slack hv hn (by rw [mem_level.mp hmB,hy]) hne hm
      have Hcj:=hs c j hc hj
      rwa [Hcj] at hc'
    have Hcard:=fixed_coord_card_d3 hv ((level h a).erase Y) j
      (fun i hi k hk=>(mem_level.mp (Finset.mem_erase.mp hi).2).trans (mem_level.mp (Finset.mem_erase.mp hk).2).symm)
      (fun i hi k hk=>(hfix i hi).trans (hfix k hk).symm)
    rw [Finset.card_erase_of_mem (mem_level.mpr hy)] at Hcard
    omega
  have hU3:(level h (a+2)).card≤3:=by
    by_contra H
    have hgt:1<(level h (a+2)).card:=by omega
    obtain ⟨A,hA,hAX⟩:=other_level_of_card hx hgt
    obtain ⟨j,hj,_⟩:=upper_other_slack hv hn (by rw [mem_level.mp hA,hx]) hAX hm
    have hfix:∀ B∈(level h (a+2)).erase X,p B j=p X j-1:=by
      intro B hB
      obtain ⟨hne,hmB⟩:=Finset.mem_erase.mp hB
      obtain ⟨c,hc,hc'⟩:=upper_other_slack hv hn (by rw [mem_level.mp hmB,hx]) hne hm
      have Hcj:=hs c j hc hj
      rwa [Hcj] at hc'
    have Hcard:=fixed_coord_card_d3 hv ((level h (a+2)).erase X) j
      (fun i hi k hk=>(mem_level.mp (Finset.mem_erase.mp hi).2).trans (mem_level.mp (Finset.mem_erase.mp hk).2).symm)
      (fun i hi k hk=>(hfix i hi).trans (hfix k hk).symm)
    rw [Finset.card_erase_of_mem (mem_level.mpr hx)] at Hcard
    omega
  have hone:(level h a).card≤1∨(level h (a+2)).card≤1:=by
    by_contra H
    push Not at H
    obtain ⟨A,hA,hAY⟩:=other_level_of_card hy (by omega :1<(level h a).card)
    obtain ⟨B,hB,hBX⟩:=other_level_of_card hx (by omega :1<(level h (a+2)).card)
    obtain ⟨j,hj,hAj⟩:=lower_other_slack hv hn (by rw [mem_level.mp hA,hy]) hAY hm
    obtain ⟨c,hc,hBc⟩:=upper_other_slack hv hn (by rw [mem_level.mp hB,hx]) hBX hm
    have Hcj:=hs c j hc hj
    rw [Hcj] at hBc
    have HH:=lower_upper_bound hv (i:=A) (j:=B) (by rw [mem_level.mp hA,mem_level.mp hB]) j
    omega
  exact ⟨hone,by omega⟩
theorem bridge_from_reach {d:ℕ} {p:I→Fin d→ℤ} {h:I→ℤ} (hreach:∀ i,∃ j,h j=0∧reach (edge p h) i j)
    {a:ℤ} (ha:0≤a) (hu:(level h (a+2)).Nonempty) :
    ∃ X Y,h X=a+2∧h Y=a∧walk (short p h) 2 X Y := by
  obtain ⟨i,hi⟩:=hu
  obtain ⟨X,k,Y,hX,hY,h1,h2⟩:=two_short_bridge hreach (a:=a+2) (by omega) ⟨i,mem_level.mp hi⟩
  exact ⟨X,Y,hX,by omega,⟨k,h1,Y,h2,rfl⟩⟩
theorem triple_middle_two {p:I→Fin 3→ℤ} {h:I→ℤ} (hv:valid p h) {a:ℤ}
    {B T X Y:I} (hB:h B=a) (hT:h T=a+4) (hX:h X=a+2) (hY:h Y=a+2)
    (w1:walk (short p h) 2 X B) (w2:walk (short p h) 2 T Y) :
    (level h (a+2)).card=2 := by
  have hXY:X≠Y:=by
    intro H; subst Y
    have hw:=walk_append w2 w1
    have H:=no_long_shortwalk hv (by decide :2≤2+2) hw
    omega
  have H1:above p h X Y:=(hv X Y hXY).1
  obtain ⟨j,hj⟩:∃ j,p Y j<p X j:=by rcases H1 with H|H; omega; exact H
  obtain ⟨hD1,hSum1⟩:=shortwalk_digit_bounds hv (by decide :2≤2) w1
  obtain ⟨hD2,hSum2⟩:=shortwalk_digit_bounds hv (by decide :2≤2) w2
  have hBT:=lower_upper_bound hv (i:=B) (j:=T) (by omega) j
  have H1j:=hD1 j
  have H2j:=hD2 j
  have Hjeq:p X j=p B j∧p Y j=p T j∧p X j=p Y j+1:=by omega
  have hother1:∀ c,c≠j→p X c=p B c-1:=by
    intro c hne
    have hc:=hD1 c
    by_contra H
    have Heq:p X c=p B c:=by omega
    exact hne (bridge_slack_unique_d3 hv w1 c j Heq Hjeq.1)
  have hother2:∀ c,c≠j→p Y c=p T c+1:=by
    intro c hne
    have hc:=hD2 c
    by_contra H
    have Heq:p T c=p Y c:=by omega
    exact hne (bridge_slack_unique_d3 hv w2 c j Heq Hjeq.2.1.symm)
  have Hlist:level h (a+2)=({X,Y}:Finset I):=by
    ext Z
    simp only [mem_level,Finset.mem_insert,Finset.mem_singleton]
    constructor
    · intro hz
      by_contra Hbad
      push Not at Hbad
      have Hlow:∀ c,p B c-1≤p Z c:=fun c=>by have H:=lower_upper_bound hv (i:=B) (j:=Z) (by omega) c; omega
      have Hup:∀ c,p Z c≤p T c+1:=lower_upper_bound hv (i:=Z) (j:=T) (by omega)
      have HZX:above p h X Z:=(hv X Z Hbad.1.symm).1
      obtain ⟨c,hc⟩:∃ c,p Z c<p X c:=by rcases HZX with H|H; omega; exact H
      have hcj:c=j:=by by_contra H; have H':=hother1 c H; have H'' := Hlow c; omega
      have HZY:above p h Z Y:=(hv Z Y Hbad.2).1
      obtain ⟨c',hc'⟩:∃ c',p Y c'<p Z c':=by rcases HZY with H|H; omega; exact H
      have hcj':c'=j:=by by_contra H; have H':=hother2 c' H; have H'' := Hup c'; omega
      rw [hcj] at hc
      rw [hcj'] at hc'
      omega
    · rintro (rfl|rfl) <;> assumption
  rw [Hlist,Finset.card_pair hXY]
end Crossing

#print axioms Crossing.other_level_of_card
#print axioms Crossing.neighboring_d3
#print axioms Crossing.bridge_from_reach
#print axioms Crossing.triple_middle_two
