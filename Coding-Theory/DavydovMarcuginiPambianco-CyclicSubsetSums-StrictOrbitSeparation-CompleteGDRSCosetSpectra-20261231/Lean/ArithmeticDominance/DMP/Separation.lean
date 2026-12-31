import DMP.Leading
import DMP.Dominance
namespace DMP
open Finset

def divs (g:ℕ) := (range (g+1)).filter (fun d => 0<d ∧ d∣g)
@[simp] theorem mem_divs (g d:ℕ) (hg:0<g) : d∈divs g ↔ 0<d ∧ d∣g := by
  simp [divs]; exact fun h hd => Nat.le_of_dvd hg hd

def tail (g d0:ℕ) := (divs g).filter (fun d=>d0<d)

theorem div_pos_of_dvd (g d:ℕ) (hg:0<g) (hd:0<d) (h:d∣g) : 0<g/d :=
  Nat.div_pos (Nat.le_of_dvd hg h) hd

theorem div_strict (g d e:ℕ) (hg:0<g) (hd:0<d) (hde:d<e) (hdg:d∣g) (heg:e∣g) :
    g/e<g/d := by
  have hq:=div_pos_of_dvd g e hg (by omega) heg
  have hx:=Nat.div_mul_cancel hdg
  have hy:=Nat.div_mul_cancel heg
  by_contra hh
  have h1 := Nat.mul_le_mul_right d (show g/d≤g/e by omega)
  have h2 := Nat.mul_lt_mul_of_pos_left hde hq
  omega

theorem div_inj (g d e:ℕ) (hg:0<g) (hd:0<d) (_he:0<e) (hdg:d∣g) (heg:e∣g)
    (h:g/d=g/e) : d=e := by
  have h1:=Nat.div_mul_cancel hdg
  have h2:=Nat.div_mul_cancel heg
  rw [←h] at h2
  exact Nat.eq_of_mul_eq_mul_left (div_pos_of_dvd g d hg hd hdg) (h1.trans h2.symm)

theorem weighted_norm (g d:ℕ) (hg:0<g) (hd:0<d) (hdg:d∣g) (W:ℕ→ℚ) :
    (d:ℚ)*W (g/d)=(g:ℚ)*normW W (g/d) := by
  have hpos : (0:ℚ)<(g/d:ℕ) := by exact_mod_cast div_pos_of_dvd g d hg hd hdg
  have hmul : ((g/d:ℕ):ℚ)*(d:ℚ)=(g:ℚ) := by exact_mod_cast Nat.div_mul_cancel hdg
  unfold normW
  field_simp
  rw [←hmul]
  ring

theorem tail_dominance (g d0:ℕ) (hg:0<g) (hd0:0<d0) (hdiv:d0∣g)
    (W:ℕ→ℚ) (hW:∀ j, 1≤j→0<W j) (hG:∀ j, 1≤j→3*W j≤W (j+1)) :
    ∑ d∈tail g d0, (d:ℚ)*W (g/d) < (d0:ℚ)*W (g/d0) := by
  let I := (tail g d0).image (fun d=>g/d)
  have hI : I ⊆ range (g/d0) := by
    intro j hj
    obtain ⟨d,hd,rfl⟩ := Finset.mem_image.mp hj
    obtain ⟨hp,hlt⟩ := Finset.mem_filter.mp hd
    exact Finset.mem_range.mpr (div_strict g d0 d hg hd0 hlt hdiv ((mem_divs _ _ hg).1 hp).2)
  have hsum : ∑ d∈tail g d0, (d:ℚ)*W (g/d) = (g:ℚ)*∑ j∈I,normW W j := by
    rw [Finset.sum_image]
    · rw [Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro d hd
      have hm:= (mem_divs _ _ hg).1 (Finset.mem_filter.mp hd).1
      exact weighted_norm g d hg hm.1 hm.2 W
    · intro d hd e he h
      have hd':= (mem_divs _ _ hg).1 (Finset.mem_filter.mp hd).1
      have he':= (mem_divs _ _ hg).1 (Finset.mem_filter.mp he).1
      exact div_inj g d e hg hd'.1 he'.1 hd'.2 he'.2 h
  have hsub : ∑ j∈I,normW W j ≤ ∑ j∈range (g/d0),normW W j := by
    apply Finset.sum_le_sum_of_subset_of_nonneg hI
    intro j _ _
    by_cases h:j=0
    · subst j; rw [normW_zero]
    · exact (normW_pos W hW j (by omega)).le
  rw [hsum,weighted_norm g d0 hg hd0 hdiv W]
  apply mul_lt_mul_of_pos_left _ (by exact_mod_cast hg)
  exact lt_of_le_of_lt hsub (dominance W hW hG _ (div_pos_of_dvd g d0 hg hd0 hdiv))

def spectrum (g:ℕ) (W:ℕ→ℚ) (sgn:ℕ→ℚ) (a:ℕ) : ℚ :=
  ∑ d∈divs g, ram d a*sgn d*W (g/d)

theorem spectrum_gcd (g:ℕ) (hg:0<g) (W sgn:ℕ→ℚ) (a b:ℕ) (h:a.gcd g=b.gcd g) :
    spectrum g W sgn a=spectrum g W sgn b := by
  unfold spectrum
  apply Finset.sum_congr rfl
  intro d hd
  rw [ram_gcd g d a b ((mem_divs _ _ hg).1 hd).2 h]

theorem spectrum_split (g d0 a b:ℕ) (hg:0<g) (hd0:0<d0) (hdiv:d0∣g)
    (W sgn:ℕ→ℚ) (hmin:∀ e<d0,¬Diff g a b e) :
    spectrum g W sgn a-spectrum g W sgn b =
      (ram d0 a-ram d0 b)*sgn d0*W (g/d0)+
      ∑ d∈tail g d0,(ram d a-ram d b)*sgn d*W (g/d) := by
  unfold spectrum
  rw [←Finset.sum_sub_distrib]
  have hf : ∑ d∈divs g,(ram d a*sgn d*W (g/d)-ram d b*sgn d*W (g/d)) =
      ∑ d∈divs g,(ram d a-ram d b)*sgn d*W (g/d) := by
    apply Finset.sum_congr rfl; intro d _; ring
  rw [hf]
  have hsub : insert d0 (tail g d0) ⊆ divs g := by
    intro d hd
    rcases Finset.mem_insert.mp hd with rfl|hd
    · exact (mem_divs _ _ hg).mpr ⟨hd0,hdiv⟩
    · exact (Finset.mem_filter.mp hd).1
  rw [← Finset.sum_subset hsub,Finset.sum_insert]
  · simp [tail]
  · intro d hd hn
    have hm:=(mem_divs g d hg).1 hd
    have hlt : d<d0 := by
      by_contra h
      apply hn
      by_cases he:d=d0
      · simp [he]
      · exact Finset.mem_insert_of_mem (Finset.mem_filter.mpr ⟨hd,by omega⟩)
    rw [ram_before g a b d0 d hm.2 hm.1 hlt hmin,sub_self,zero_mul,zero_mul]

theorem tail_abs (g d0 a b:ℕ) (hg:0<g) (hd0:0<d0) (hdiv:d0∣g)
    (W sgn:ℕ→ℚ) (hW:∀ j, 1≤j→0<W j) (hG:∀ j, 1≤j→3*W j≤W (j+1))
    (hs:∀ d, |sgn d|=1) :
    |∑ d∈tail g d0,(ram d a-ram d b)*sgn d*W (g/d)| < (d0:ℚ)*W (g/d0) := by
  apply lt_of_le_of_lt (Finset.abs_sum_le_sum_abs _ _)
  apply lt_of_le_of_lt _ (tail_dominance g d0 hg hd0 hdiv W hW hG)
  apply Finset.sum_le_sum
  intro d hd
  have hm := (mem_divs g d hg).1 (Finset.mem_filter.mp hd).1
  have hpos := hW (g/d) (div_pos_of_dvd g d hg hm.1 hm.2)
  rw [abs_mul,abs_mul,hs, mul_one,abs_of_pos hpos]
  exact mul_le_mul_of_nonneg_right (ram_range d a b hm.1) hpos.le

theorem spectrum_order (g d0 a b:ℕ) (hg:0<g) (hd:Diff g a b d0)
    (hmin:∀ e<d0,¬Diff g a b e)
    (W sgn:ℕ→ℚ) (hW:∀ j,1≤j→0<W j) (hG:∀ j,1≤j→3*W j≤W (j+1))
    (hs:∀ d, |sgn d|=1) :
    let v:=sgn d0*(bit d0 a-bit d0 b)
    (v=1 ∧ spectrum g W sgn b<spectrum g W sgn a) ∨
    (v= -1 ∧ spectrum g W sgn a<spectrum g W sgn b) := by
  obtain ⟨p,r,hp,hr,he,hdiv,hneq⟩ := hd
  have hd0:0<d0 := by rw [he]; positivity [hp.pos]
  have hl:=leading_diff g a b d0 ⟨p,r,hp,hr,he,hdiv,hneq⟩ hmin
  have ht:=tail_abs g d0 a b hg hd0 hdiv W sgn hW hG hs
  have hsplit:=spectrum_split g d0 a b hg hd0 hdiv W sgn hmin
  rw [hl.1] at hsplit
  have hx : sgn d0=1 ∨ sgn d0= -1 := by
    have := hs d0
    rcases abs_cases (sgn d0) with h|h
    · left; linarith [h.1]
    · right; linarith [h.1]
  have htail := abs_lt.mp ht
  dsimp
  rcases hl.2 with hbit|hbit <;> rcases hx with hx|hx <;>
    rw [hbit,hx] at hsplit ⊢ <;> norm_num at hsplit ⊢ <;> linarith

theorem spectrum_iff (g:ℕ) (hg:0<g) (a b:ℕ)
    (W sgn:ℕ→ℚ) (hW:∀ j,1≤j→0<W j) (hG:∀ j,1≤j→3*W j≤W (j+1))
    (hs:∀ d, |sgn d|=1) :
    spectrum g W sgn a=spectrum g W sgn b ↔ a.gcd g=b.gcd g := by
  classical
  refine ⟨?_,spectrum_gcd g hg W sgn a b⟩
  intro h
  by_contra hgcd
  have he:=diff_exists g a b hgcd
  have h0:=Nat.find_spec he
  have hm:∀ e<Nat.find he,¬Diff g a b e:=fun e h => Nat.find_min he h
  rcases spectrum_order g (Nat.find he) a b hg h0 hm W sgn hW hG hs with h'|h'
  · linarith [h'.2]
  · linarith [h'.2]

end DMP

#print axioms DMP.mem_divs
#print axioms DMP.div_pos_of_dvd
#print axioms DMP.div_strict
#print axioms DMP.div_inj
#print axioms DMP.weighted_norm
#print axioms DMP.tail_dominance
#print axioms DMP.spectrum_gcd
#print axioms DMP.spectrum_split
#print axioms DMP.tail_abs
#print axioms DMP.spectrum_order
#print axioms DMP.spectrum_iff
