import Fox.Gap
namespace Fox
open scoped Pointwise BigOperators
def sparse (D q : ℕ) : Finset ℕ :=
  interval q ∪ ((interval (D/q)).image (·*q)) ∪ Finset.Icc (D-q) D

theorem sparse_bound (D q : ℕ) (hq : q≤D) : ∀ x∈sparse D q,x≤D := by
  intro x hx
  simp only [sparse,Finset.mem_union,mem_interval,Finset.mem_image,Finset.mem_Icc] at hx
  rcases hx with (hx|⟨j,hj,rfl⟩)|hx
  · omega
  · exact (Nat.mul_le_mul_right q hj).trans (Nat.div_mul_le_self _ _)
  · omega

theorem sparse_zero (D q : ℕ) : 0∈sparse D q := by simp [sparse]
theorem sparse_top (D q : ℕ) : D∈sparse D q := by simp [sparse]
theorem sparse_card (D q : ℕ) : (sparse D q).card≤2*q+D/q+3 := by
  have h1 := Finset.card_union_le (interval q) ((interval (D/q)).image (·*q))
  have h2 := Finset.card_union_le (interval q ∪ ((interval (D/q)).image (·*q))) (Finset.Icc (D-q) D)
  have h3 := Finset.card_image_le (s:=interval (D/q)) (f:= (·*q))
  rw [card_interval] at h1 h3
  rw [Nat.card_Icc] at h2
  unfold sparse
  omega

theorem sparse_basis (D q : ℕ) (hq : 0<q) (hD : q≤D) :
    sparse D q+sparse D q=interval (2*D) := by
  ext x; simp only [Finset.mem_add,mem_interval]
  constructor
  · rintro ⟨u,hu,v,hv,rfl⟩
    have := sparse_bound _ _ hD u hu
    have := sparse_bound _ _ hD v hv
    omega
  · intro hx
    have hm (j : ℕ) (hj : j≤D/q) : j*q∈sparse D q := by
      simp only [sparse,Finset.mem_union,mem_interval,Finset.mem_image,Finset.mem_Icc]
      exact Or.inl (Or.inr ⟨j,hj,rfl⟩)
    have hr (r : ℕ) (hr : r≤q) : r∈sparse D q := by simp [sparse,hr]
    have ht (r : ℕ) (hr : D-q≤r) (h : r≤D) : r∈sparse D q := by simp [sparse,hr,h]
    by_cases hlow : x≤D
    · exact ⟨(x/q)*q,hm _ (Nat.div_le_div_right hlow),x%q,hr _ (Nat.mod_lt _ hq).le,
        by rw [Nat.mul_comm, Nat.div_add_mod]⟩
    · by_cases hhigh : 2*D-q≤x
      · exact ⟨D,sparse_top _ _,x-D,ht _ (by omega) (by omega),by omega⟩
      · let y := x-(D-q)
        have hy : y≤D := by dsimp [y]; omega
        have hmod := Nat.mod_lt y hq
        have hdecomp : (y/q)*q+y%q=y := by rw [Nat.mul_comm,Nat.div_add_mod]
        exact ⟨(y/q)*q,hm _ (Nat.div_le_div_right hy),D-q+y%q,
          ht _ (by omega) (by omega),by have hydef : y=x-(D-q) := rfl; omega⟩

def outer (D q : ℕ) (S : Finset ℕ) : Finset ℕ :=
  sparse D q ∪ shift D S ∪ shift (2*D) (sparse D q)
theorem outer_bound (D q : ℕ) (S : Finset ℕ) (hq : q≤D) (hs : ∀ x∈S,x≤D) :
    ∀ x∈outer D q S,x≤3*D := by
  intro x hx; simp only [outer,Finset.mem_union,mem_shift] at hx
  rcases hx with (hx | ⟨y,hy,rfl⟩) | ⟨y,hy,rfl⟩
  · have := sparse_bound _ _ hq x hx; omega
  · have := hs _ hy; omega
  · have := sparse_bound _ _ hq y hy; omega
theorem outer_zero (D q : ℕ) (S : Finset ℕ) : 0∈outer D q S := by simp [outer,sparse_zero]
theorem outer_top (D q : ℕ) (S : Finset ℕ) : 3*D∈outer D q S := by
  unfold outer; apply Finset.mem_union_right
  exact mem_shift.mpr ⟨D,sparse_top _ _,by omega⟩
theorem outer_card (D q : ℕ) (S : Finset ℕ) :
    (outer D q S).card≤2*(sparse D q).card+S.card := by
  have h1 := Finset.card_union_le (sparse D q) (shift D S)
  have h2 := Finset.card_union_le (sparse D q∪shift D S) (shift (2*D) (sparse D q))
  rw [card_shift] at h1 h2
  unfold outer; omega

theorem outer_two (D q : ℕ) (S : Finset ℕ) (hq : 0<q) (hD : q≤D)
    (hs : ∀ x∈S,x≤D) : (2:ℕ) • outer D q S=interval (6*D) := by
  rw [show (2:ℕ)=1+1 by decide,add_nsmul,one_nsmul]
  ext x; simp only [Finset.mem_add,mem_interval]
  constructor
  · rintro ⟨u,hu,v,hv,rfl⟩
    have := outer_bound _ _ _ hD hs u hu
    have := outer_bound _ _ _ hD hs v hv
    omega
  · intro hx
    have ho (u : ℕ) (hu : u∈sparse D q) : u∈outer D q S := by simp [outer,hu]
    have ht (u : ℕ) (hu : u∈sparse D q) : 2*D+u∈outer D q S :=
      Finset.mem_union_right _ (mem_shift.mpr ⟨u,hu,rfl⟩)
    have hb (z : ℕ) (hz : z≤2*D) : ∃ u∈sparse D q,∃ v∈sparse D q,u+v=z := by
      apply Finset.mem_add.mp
      rw [sparse_basis _ _ hq hD]
      exact mem_interval.mpr hz
    by_cases h1 : x≤2*D
    · obtain ⟨u,hu,v,hv,he⟩ := hb x h1
      exact ⟨u,ho _ hu,v,ho _ hv,he⟩
    · by_cases h2 : x≤4*D
      · obtain ⟨u,hu,v,hv,he⟩ := hb (x-2*D) (by omega)
        exact ⟨2*D+u,ht _ hu,v,ho _ hv,by omega⟩
      · obtain ⟨u,hu,v,hv,he⟩ := hb (x-4*D) (by omega)
        exact ⟨2*D+u,ht _ hu,2*D+v,ht _ hv,by omega⟩

theorem outer_nsmul (D q : ℕ) (S : Finset ℕ) (hq : 0<q) (hD : q≤D)
    (hs : ∀ x∈S,x≤D) (j : ℕ) (hj : 2≤j) :
    j • outer D q S=interval (3*j*D) := by
  induction j with
  | zero => omega
  | succ j ih =>
    by_cases hj2 : j=1
    · subst j; convert outer_two D q S hq hD hs using 1
    · have hj3 : 2≤j := by omega
      rw [succ_nsmul,ih hj3]
      ext x; simp only [Finset.mem_add,mem_interval]
      have he : 3*(j+1)*D=3*j*D+3*D := by ring
      rw [he]
      constructor
      · rintro ⟨u,hu,v,hv,rfl⟩
        have := outer_bound _ _ _ hD hs v hv
        omega
      · intro hx
        by_cases hlow : x≤3*j*D
        · exact ⟨x,hlow,0,outer_zero _ _ _,by omega⟩
        · have hh : 3*D≤3*j*D := by
            have := Nat.mul_le_mul_right D (show 3≤3*j by omega)
            simpa using this
          exact ⟨x-3*D,by omega,3*D,outer_top _ _ _,by omega⟩


#print axioms Fox.sparse_bound
#print axioms Fox.sparse_zero
#print axioms Fox.sparse_top
#print axioms Fox.sparse_card
#print axioms Fox.sparse_basis
#print axioms Fox.outer_bound
#print axioms Fox.outer_zero
#print axioms Fox.outer_top
#print axioms Fox.outer_card
#print axioms Fox.outer_two
#print axioms Fox.outer_nsmul

end Fox
