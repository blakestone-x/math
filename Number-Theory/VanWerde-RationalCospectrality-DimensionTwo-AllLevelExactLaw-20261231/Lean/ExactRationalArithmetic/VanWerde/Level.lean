import VanWerde.Integral
namespace VanWerde
open scoped Matrix

def Denom (r s : ℚ) (L : ℕ) : Prop := 0<L ∧
    ∃ R S : ℤ, r=(R:ℚ)/L ∧ s=(S:ℚ)/L

theorem denom_exists (r s : ℚ) : ∃ L, Denom r s L := by
  refine ⟨r.den*s.den, Nat.mul_pos r.den_pos s.den_pos, r.num*s.den, s.num*r.den, ?_,?_⟩
  · calc
      r = (r.num:ℚ)/r.den := r.num_div_den.symm
      _ = _ := by
        push_cast
        field_simp [show (r.den:ℚ)≠0 by exact_mod_cast r.den_nz,show (s.den:ℚ)≠0 by exact_mod_cast s.den_nz]
  · calc
      s = (s.num:ℚ)/s.den := s.num_div_den.symm
      _ = _ := by
        push_cast
        field_simp [show (r.den:ℚ)≠0 by exact_mod_cast r.den_nz,show (s.den:ℚ)≠0 by exact_mod_cast s.den_nz]

noncomputable def level (r s : ℚ) : ℕ := by
  classical
  exact Nat.find (denom_exists r s)

theorem level_denom (r s : ℚ) : Denom r s (level r s) := by
  classical
  exact Nat.find_spec (denom_exists r s)

theorem level_min (r s : ℚ) {L : ℕ} (h : Denom r s L) : level r s ≤ L := by
  classical
  exact Nat.find_min' (denom_exists r s) h

theorem level_primitive (r s : ℚ) {R S : ℤ} (hr : r=(R:ℚ)/level r s)
    (hs : s=(S:ℚ)/level r s) : Primitive R S (level r s) := by
  intro h
  obtain ⟨hR,hS,hL⟩ := h
  have hpos := (level_denom r s).1
  let l := level r s/2
  have hl : 0<l := by
    dsimp [l]
    have : 2 ∣ level r s := by exact_mod_cast hL
    omega
  have H : 2*l=level r s := by
    dsimp [l]
    have : 2 ∣ level r s := by exact_mod_cast hL
    omega
  have Hq : (2:ℚ)*l=level r s := by exact_mod_cast H
  obtain ⟨u,hu⟩ := hR
  obtain ⟨v,hv⟩ := hS
  have hul : (l:ℚ)≠0 := by exact_mod_cast (Nat.ne_of_gt hl)
  have hlev : (level r s:ℚ)≠0 := by exact_mod_cast (Nat.ne_of_gt hpos)
  have hsmall : Denom r s l := by
    refine ⟨hl,u,v,?_,?_⟩
    · rw [hr,hu]
      push_cast
      rw [← Hq]
      field_simp
    · rw [hs,hv]
      push_cast
      rw [← Hq]
      field_simp
  have := level_min r s hsmall
  omega

theorem rational_unit_level (r s : ℚ) (h : r^2+s^2=1) :
    ∃ R S : ℤ, r=(R:ℚ)/level r s ∧ s=(S:ℚ)/level r s ∧
      R^2+S^2=(level r s:ℤ)^2 ∧ level r s%2=1 := by
  obtain ⟨hp,R,S,hr,hs⟩ := level_denom r s
  have hlev : (level r s:ℚ)≠0 := by exact_mod_cast (Nat.ne_of_gt hp)
  have hn : R^2+S^2=(level r s:ℤ)^2 := by
    have h' : ((R:ℚ)/level r s)^2+((S:ℚ)/level r s)^2=1 := by rw [← hr,← hs]; exact h
    field_simp at h'
    exact_mod_cast h'
  have hp' := level_primitive r s hr hs
  have hodd := primitive_odd R S (level r s) hn hp'
  exact ⟨R,S,hr,hs,hn,by exact_mod_cast hodd⟩

theorem level_one_iff (r s : ℚ) (h : r^2+s^2=1) :
    level r s=1 ↔ (r=1 ∧ s=0) ∨ (r= -1 ∧ s=0) ∨ (r=0 ∧ s=1) ∨ (r=0 ∧ s= -1) := by
  constructor
  · intro hl
    obtain ⟨R,S,hr,hs,hn,_⟩ := rational_unit_level r s h
    rw [hl] at hr hs hn
    norm_num at hr hs hn
    have hR : -1≤R ∧ R≤1 := by constructor <;> nlinarith
    have hS : -1≤S ∧ S≤1 := by constructor <;> nlinarith
    have hR' : R= -1 ∨ R=0 ∨ R=1 := by omega
    have hS' : S= -1 ∨ S=0 ∨ S=1 := by omega
    rcases hR' with hh|hh|hh <;> rcases hS' with hk|hk|hk <;>
      simp [hh,hk] at hr hs hn ⊢ <;> tauto
  · intro hh
    have hd : Denom r s 1 := by
      rcases hh with ⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩
      · exact ⟨by decide,1,0,by norm_num,by norm_num⟩
      · exact ⟨by decide,-1,0,by norm_num,by norm_num⟩
      · exact ⟨by decide,0,1,by norm_num,by norm_num⟩
      · exact ⟨by decide,0,-1,by norm_num,by norm_num⟩
    have hm := level_min r s hd
    have hp := (level_denom r s).1
    omega

end VanWerde

#print axioms VanWerde.denom_exists
#print axioms VanWerde.level_denom
#print axioms VanWerde.level_min
#print axioms VanWerde.level_primitive
#print axioms VanWerde.rational_unit_level
#print axioms VanWerde.level_one_iff
