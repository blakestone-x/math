import Fox.Basis
namespace Fox
open scoped Pointwise BigOperators
theorem dilate_union (h : ℕ) (S T : Finset ℕ) :
    dilate h (S∪T)=dilate h S∪dilate h T := by simp [dilate,Finset.add_union]
theorem dilate_shift (h d : ℕ) (S : Finset ℕ) : dilate h (shift d S)=shift d (dilate h S) := by
  rw [dilate,dilate,add_comm (interval (h-1)),←shift_add,add_comm S]
theorem dilate_outer (h D q : ℕ) (S : Finset ℕ) :
    dilate h (outer D q S)=
      (dilate h (sparse D q)∪shift (2*D) (dilate h (sparse D q)))∪shift D (dilate h S) := by
  simp only [outer,dilate_union,dilate_shift]
  ext x; simp only [Finset.mem_union]; tauto

def middleBand (h D : ℕ) := Finset.Icc D (2*D+h-1)
def outerCommon (h D q : ℕ) :=
  (dilate h (sparse D q)∪shift (2*D) (dilate h (sparse D q))) \ middleBand h D

theorem outer_dilate_decompose (h D q : ℕ) (S : Finset ℕ) (hh : 0<h) (hq : q≤D)
    (_hs : ∀ x∈S,x≤D) (h0 : 0∈S) (hD : D∈S) :
    dilate h (outer D q S)=outerCommon h D q∪shift D (dilate h S) := by
  rw [dilate_outer]
  ext x
  simp only [outerCommon,Finset.mem_union,Finset.mem_sdiff,middleBand,Finset.mem_Icc,mem_shift,mem_dilate]
  constructor
  · rintro (hx|hm)
    · by_cases hb : D≤x ∧ x≤2*D+h-1
      · apply Or.inr
        rcases hx with ⟨s,hs',h1,h2⟩ | ⟨y,⟨s,hs',h1,h2⟩,he⟩
        · have hb' := sparse_bound D q hq s hs'
          exact ⟨x-D,⟨0,h0,by omega,by omega⟩,by omega⟩
        · exact ⟨x-D,⟨D,hD,by omega,by omega⟩,by omega⟩
      · exact Or.inl ⟨hx,hb⟩
    · exact Or.inr hm
  · rintro (⟨h,_⟩|h)
    · exact Or.inl h
    · exact Or.inr h
theorem outer_dilate_disjoint (h D q : ℕ) (S : Finset ℕ) (hh : 0<h)
    (hs : ∀ x∈S,x≤D) : Disjoint (outerCommon h D q) (shift D (dilate h S)) := by
  rw [Finset.disjoint_left]
  intro x hx hy
  simp only [outerCommon,Finset.mem_sdiff,middleBand,Finset.mem_Icc] at hx
  obtain ⟨y,hy,he⟩ := mem_shift.mp hy
  obtain ⟨s,hs',h1,h2⟩ := mem_dilate.mp hy
  have := hs _ hs'
  exact hx.2 ⟨by omega,by omega⟩
theorem outer_dilate_card (h D q : ℕ) (S : Finset ℕ) (hh : 0<h) (hq : q≤D)
    (hs : ∀ x∈S,x≤D) (h0 : 0∈S) (hD : D∈S) :
    (dilate h (outer D q S)).card=(outerCommon h D q).card+(dilate h S).card := by
  rw [outer_dilate_decompose h D q S hh hq hs h0 hD,
    Finset.card_union_of_disjoint (outer_dilate_disjoint h D q S hh hs),card_shift]

def race (L : ℕ) (S : Finset ℕ) := interval 1 ∪ shift L S
def band (h j L : ℕ) (S : Finset ℕ) := shift (j*L) (interval (h-j)+j • S)

theorem interval_one_nsmul (h : ℕ) : h • interval 1 = interval h := by
  induction h with
  | zero => ext x; simp [interval]
  | succ h ih => rw [succ_nsmul,ih,interval_add]

theorem shift_add_shift (a b : ℕ) (S T : Finset ℕ) :
    shift a S+shift b T=shift (a+b) (S+T) := by
  ext x
  simp only [Finset.mem_add,mem_shift]
  constructor
  · rintro ⟨_,⟨s,hs,rfl⟩,_,⟨t,ht,rfl⟩,rfl⟩
    exact ⟨s+t,⟨s,hs,t,ht,rfl⟩,by omega⟩
  · rintro ⟨_,⟨s,hs,t,ht,rfl⟩,rfl⟩
    exact ⟨a+s,⟨s,hs,rfl⟩,b+t,⟨t,ht,rfl⟩,by omega⟩

theorem nsmul_shift (n L : ℕ) (S : Finset ℕ) : n • shift L S=shift (n*L) (n • S) := by
  induction n with
  | zero => ext x; simp [mem_shift,eq_comm]
  | succ n ih => rw [succ_nsmul,ih,shift_add_shift,Nat.succ_mul,succ_nsmul]

theorem union_nsmul (h : ℕ) (S T : Finset ℕ) :
    h • (S∪T)= (Finset.range (h+1)).biUnion (fun j => (h-j) • S + j • T) := by
  induction h with
  | zero =>
    ext x
    simp
  | succ h ih =>
    rw [succ_nsmul,ih,Finset.add_union]
    ext x; simp only [Finset.mem_union,Finset.mem_add,Finset.mem_biUnion,Finset.mem_range]
    constructor
    · rintro (⟨a,⟨j,hj,ha⟩,s,hs,rfl⟩|⟨a,⟨j,hj,ha⟩,t,ht,rfl⟩)
      · obtain ⟨u,hu,v,hv,rfl⟩ := ha
        refine ⟨j,by omega,u+s,?_,v,hv,by omega⟩
        rw [show h+1-j=h-j+1 by omega,succ_nsmul]
        exact Finset.mem_add.mpr ⟨u,hu,s,hs,rfl⟩
      · obtain ⟨u,hu,v,hv,rfl⟩ := ha
        refine ⟨j+1,by omega,u,by simpa using hu,v+t,?_,by omega⟩
        rw [succ_nsmul]
        exact Finset.mem_add.mpr ⟨v,hv,t,ht,rfl⟩
    · rintro ⟨j,hj,u,hu,v,hv,rfl⟩
      by_cases h1 : j≤h
      · have hh : h+1-j=h-j+1 := by omega
        rw [hh,succ_nsmul] at hu
        obtain ⟨a,ha,s,hs,rfl⟩ := Finset.mem_add.mp hu
        exact Or.inl ⟨a+v,⟨j,by omega,⟨a,ha,v,hv,rfl⟩⟩,s,hs,by omega⟩
      · have hj' : j=h+1 := by omega
        subst j
        rw [succ_nsmul] at hv
        obtain ⟨b,hb,t,ht,rfl⟩ := Finset.mem_add.mp hv
        exact Or.inr ⟨u+b,⟨h,by omega,⟨u,by simpa using hu,b,hb,rfl⟩⟩,t,ht,by omega⟩

theorem race_expand (h L : ℕ) (S : Finset ℕ) :
    h • race L S=(Finset.range (h+1)).biUnion (fun j => band h j L S) := by
  rw [race,union_nsmul]
  congr 1; funext j
  rw [interval_one_nsmul,nsmul_shift,band,add_comm (interval _),←shift_add,add_comm (j • S)]

theorem band_one (h L : ℕ) (S : Finset ℕ) : band h 1 L S=shift L (dilate h S) := by simp [band,dilate]


#print axioms Fox.dilate_union
#print axioms Fox.dilate_shift
#print axioms Fox.dilate_outer
#print axioms Fox.outer_dilate_decompose
#print axioms Fox.outer_dilate_disjoint
#print axioms Fox.outer_dilate_card
#print axioms Fox.interval_one_nsmul
#print axioms Fox.shift_add_shift
#print axioms Fox.nsmul_shift
#print axioms Fox.union_nsmul
#print axioms Fox.race_expand
#print axioms Fox.band_one

end Fox
