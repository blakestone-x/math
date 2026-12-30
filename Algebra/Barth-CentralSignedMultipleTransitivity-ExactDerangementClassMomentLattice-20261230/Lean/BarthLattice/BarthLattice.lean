import Mathlib.Algebra.Group.Subgroup.Basic
import Mathlib.Data.Int.GCD
import Mathlib.Data.Nat.Prime.Basic
import Mathlib.Data.Fintype.Card
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.GroupTheory.Perm.Basic
import Mathlib.NumberTheory.Padics.PadicVal.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Abel
open scoped BigOperators
namespace Barth

theorem natAbs_smul_mem {G:Type*} [AddCommGroup G] (M:AddSubgroup G)
    (v:G) {q:ℤ} (hq:q • v∈M) : (q.natAbs:ℤ) • v∈M := by
  cases q with
  | ofNat n => exact hq
  | negSucc n =>
    have e:=M.neg_mem hq
    rwa [← neg_zsmul] at e

theorem local_global {G:Type*} [AddCommGroup G] (M:AddSubgroup G) (v:G)
    (H:∀ p:ℕ,p.Prime→∃q:ℤ,¬(p:ℤ)∣q ∧ q • v∈M) : v∈M := by
  classical
  obtain ⟨q,hq,hqv⟩:=H 2 (by decide)
  have hq0:q≠0:=fun h=>hq (h ▸ dvd_zero _)
  have hpos:0<q.natAbs:=Int.natAbs_pos.mpr hq0
  have hex:∃ n:ℕ,0<n ∧ (n:ℤ) • v∈M :=
    ⟨q.natAbs,hpos,natAbs_smul_mem M v hqv⟩
  let m:=Nat.find hex
  have hm:0<m ∧ (m:ℤ) • v∈M:=Nat.find_spec hex
  have hd:∀q:ℤ,q • v∈M→(m:ℤ)∣q := by
    intro q hq
    have hr: (q%(m:ℤ)) • v∈M := by
      have e:q%(m:ℤ)=q-(q/(m:ℤ))*(m:ℤ) := by
        have h:=Int.emod_add_mul_ediv q (m:ℤ)
        nlinarith
      rw [e,sub_zsmul,mul_zsmul]
      simpa only [sub_eq_add_neg] using M.sub_mem hq (M.zsmul_mem hm.2 (q/(m:ℤ)))
    have hnon:0≤q%(m:ℤ):=Int.emod_nonneg _ (by exact_mod_cast hm.1.ne')
    have hlt:q%(m:ℤ)<(m:ℤ):=Int.emod_lt_of_pos _ (by exact_mod_cast hm.1)
    have hz:q%(m:ℤ)=0 := by
      by_contra hn
      have hp:0<q%(m:ℤ):=lt_of_le_of_ne hnon (Ne.symm hn)
      have hp':0<(q%(m:ℤ)).toNat:=by omega
      have hm':(↑(q%(m:ℤ)).toNat:ℤ) • v∈M := by
        rw [Int.toNat_of_nonneg hnon]
        exact hr
      have e:=Nat.find_min' hex ⟨hp',hm'⟩
      change m≤(q%(m:ℤ)).toNat at e
      omega
    exact Int.dvd_of_emod_eq_zero hz
  have hm1:m=1 := by
    by_contra hn
    obtain ⟨p,hp,hpm⟩:=Nat.exists_prime_and_dvd hn
    obtain ⟨q,hq,hqv⟩:=H p hp
    apply hq
    exact dvd_trans (by exact_mod_cast hpm) (hd q hqv)
  have e:=hm.2
  rw [hm1] at e
  simpa using e

abbrev Vec := ℤ×ℤ
def col (c j:ℤ) : Vec := (c,c*j)
def axis (d:ℤ) : Vec := (0,d)

theorem column_local_synthesis (M:AddSubgroup Vec)
    (p:ℕ) (hp:p.Prime) (e0 e1 d:ℕ) (he:e0≤e1)
    (u0 u1 v j0 j1 s t:ℤ)
    (hu0:¬(p:ℤ)∣u0) (hu1:¬(p:ℤ)∣u1) (hv:¬(p:ℤ)∣v)
    (hj:j1-j0=(p:ℤ)^d*v)
    (h0:col ((p:ℤ)^e0*u0) j0∈M) (h1:col ((p:ℤ)^e1*u1) j1∈M) :
    ∃ q:ℤ, ¬(p:ℤ)∣q ∧
      q • ((p:ℤ)^e0*s,j0*((p:ℤ)^e0*s)+(p:ℤ)^(e1+d)*t)∈M := by
  let q:=u0*u1*v
  have hq:¬(p:ℤ)∣q := by
    intro hd
    have h' : p∣q.natAbs := by simpa only [Int.natAbs_natCast] using Int.natAbs_dvd_natAbs.mpr hd
    simp only [q,Int.natAbs_mul] at h'
    rcases hp.dvd_mul.mp h' with h|h
    · rcases hp.dvd_mul.mp h with h|h
      · exact hu0 (Int.natAbs_dvd_natAbs.mp (by simpa using h))
      · exact hu1 (Int.natAbs_dvd_natAbs.mp (by simpa using h))
    · exact hv (Int.natAbs_dvd_natAbs.mp (by simpa using h))
  have hax : axis (q*(p:ℤ)^(e1+d))∈M := by
    have hA:=M.zsmul_mem h1 u0
    have hB:=M.zsmul_mem h0 (u1*(p:ℤ)^(e1-e0))
    have e:=M.sub_mem hA hB
    have heq:(p:ℤ)^(e1-e0)*(p:ℤ)^e0=(p:ℤ)^e1 := by rw [← pow_add, Nat.sub_add_cancel he]
    have heq' : u0 • col ((p:ℤ)^e1*u1) j1 - (u1*(p:ℤ)^(e1-e0)) • col ((p:ℤ)^e0*u0) j0 =
        axis (q*(p:ℤ)^(e1+d)) := by
      apply Prod.ext
      · change u0*((p:ℤ)^e1*u1)-(u1*(p:ℤ)^(e1-e0))*((p:ℤ)^e0*u0)=0
        linear_combination -u1*u0*heq
      · change u0*((p:ℤ)^e1*u1*j1)-u1*(p:ℤ)^(e1-e0)*((p:ℤ)^e0*u0*j0)=q*(p:ℤ)^(e1+d)
        rw [pow_add]
        dsimp [q]
        calc
          u0*((p:ℤ)^e1*u1*j1)-u1*(p:ℤ)^(e1-e0)*((p:ℤ)^e0*u0*j0)
            =u0*u1*(p:ℤ)^e1*(j1-j0) := by linear_combination -u1*u0*j0*heq
          _ = u0*u1*v*((p:ℤ)^e1*(p:ℤ)^d) := by rw [hj]; ring
    rwa [heq'] at e
  refine ⟨q,hq,?_⟩
  have e:=M.add_mem (M.zsmul_mem h0 (u1*v*s)) (M.zsmul_mem hax t)
  have heq : (u1*v*s) • col ((p:ℤ)^e0*u0) j0 + t • axis (q*(p:ℤ)^(e1+d)) =
      q • ((p:ℤ)^e0*s,j0*((p:ℤ)^e0*s)+(p:ℤ)^(e1+d)*t) := by
    apply Prod.ext <;> simp [col,axis,q] <;> ring
  rwa [heq] at e

structure LocalPair (M:AddSubgroup Vec) (p:ℕ) where
  e0 : ℕ
  e1 : ℕ
  d : ℕ
  he : e0≤e1
  u0 : ℤ
  u1 : ℤ
  unitDiff : ℤ
  j0 : ℤ
  j1 : ℤ
  hu0 : ¬(p:ℤ)∣u0
  hu1 : ¬(p:ℤ)∣u1
  hd : ¬(p:ℤ)∣unitDiff
  hj : j1-j0=(p:ℤ)^d*unitDiff
  h0 : col ((p:ℤ)^e0*u0) j0∈M
  h1 : col ((p:ℤ)^e1*u1) j1∈M

def LocalPair.rep {M:AddSubgroup Vec} {p:ℕ} (F:LocalPair M p) (z:Vec) : Prop :=
  (p:ℤ)^F.e0 ∣ z.1 ∧ (p:ℤ)^(F.e1+F.d) ∣ z.2-F.j0*z.1

theorem local_pair_target {M:AddSubgroup Vec} {p:ℕ} (hp:p.Prime)
    (F:LocalPair M p) (z:Vec) (h:F.rep z) :
    ∃ q:ℤ,¬(p:ℤ)∣q ∧ q • z∈M := by
  obtain ⟨⟨s,hs⟩,⟨t,ht⟩⟩:=h
  have e:z=((p:ℤ)^F.e0*s,F.j0*((p:ℤ)^F.e0*s)+(p:ℤ)^(F.e1+F.d)*t) := by
    apply Prod.ext
    · exact hs
    · change z.2 = F.j0 * ((p:ℤ)^F.e0*s) + (p:ℤ)^(F.e1+F.d)*t
      rw [← hs]
      omega
  rw [e]
  exact column_local_synthesis M p hp F.e0 F.e1 F.d F.he F.u0 F.u1 F.unitDiff
    F.j0 F.j1 s t F.hu0 F.hu1 F.hd F.hj F.h0 F.h1

theorem local_pairs_global (M:AddSubgroup Vec) (z:Vec)
    (H:∀p:ℕ,p.Prime→∃F:LocalPair M p,F.rep z) : z∈M := by
  apply local_global M z
  intro p hp
  obtain ⟨F,hF⟩:=H p hp
  exact local_pair_target hp F z hF

def basisLattice (a b:Vec) : AddSubgroup Vec where
  carrier:={z|∃ s t:ℤ,z=s • a+t • b}
  zero_mem' := ⟨0,0,by simp⟩
  add_mem' := by
    rintro x y ⟨u,v,rfl⟩ ⟨s,t,rfl⟩
    exact ⟨u+s,v+t,by rw [add_zsmul,add_zsmul]; abel⟩
  neg_mem' := by
    rintro x ⟨s,t,rfl⟩
    exact ⟨-s,-t,by simp [add_comm]⟩

theorem basis_lattice_le (M:AddSubgroup Vec) (a b:Vec)
    (ha:a∈M) (hb:b∈M) : basisLattice a b≤M := by
  rintro z ⟨s,t,rfl⟩
  exact M.add_mem (M.zsmul_mem ha _) (M.zsmul_mem hb _)

theorem basis_lattice_eq_of_local_pairs (M:AddSubgroup Vec) (a b:Vec)
    (hNec:M≤basisLattice a b)
    (hLocal:∀p:ℕ,p.Prime→∃F:LocalPair M p,F.rep a ∧ F.rep b) :
    M=basisLattice a b := by
  apply le_antisymm hNec
  apply basis_lattice_le
  · apply local_pairs_global M a
    intro p hp
    obtain ⟨F,hF,_⟩:=hLocal p hp
    exact ⟨F,hF⟩
  · apply local_pairs_global M b
    intro p hp
    obtain ⟨F,_,hF⟩:=hLocal p hp
    exact ⟨F,hF⟩

def halfPair (n:ℤ) : ℤ := n*(n-1)/2
def halfD (n:ℤ) : ℤ := (n-2)*(n-3)*halfPair n
def indexD (n:ℤ) : ℤ := if n%2=0 then halfD n else 2*halfD n
def vStar (n:ℤ) : Vec := (n-1,-(n-3)*halfPair n)
def sourceA (n:ℤ) : ℤ := (n^3-6*n^2+9*n-3)*(n-3)*halfPair n
def sourceB (n:ℤ) : ℤ := -(n^2-n-1)*(n-3)*halfPair n
def sourceV (n:ℤ) : Vec := (n-1,sourceA n)
def sourceW (n:ℤ) : Vec := (n-1,sourceB n)

theorem halfPair_twice (n:ℤ) : 2*halfPair n=n*(n-1) := by
  have hd:2∣n*(n-1) := by
    by_cases he:n%2=0
    · exact dvd_mul_of_dvd_left (Int.dvd_of_emod_eq_zero he) _
    · have e:(n-1)%2=0 := by omega
      exact dvd_mul_of_dvd_right (Int.dvd_of_emod_eq_zero e) _
  obtain ⟨m,hm⟩:=hd
  unfold halfPair
  rw [hm]
  omega

theorem sourceV_difference (n:ℤ) : sourceV n=vStar n+(n^2-4*n+1) • axis (halfD n) := by
  apply Prod.ext
  · simp [sourceV,vStar,axis]
  · simp [sourceV,vStar,axis,halfD,sourceA]
    ring

theorem sourceW_difference (n:ℤ) : sourceW n=vStar n+(-(n+1)) • axis (halfD n) := by
  apply Prod.ext
  · simp [sourceW,vStar,axis]
  · simp [sourceW,vStar,axis,halfD,sourceB]
    ring

theorem sourceV_mem_basis (M:AddSubgroup Vec) (n:ℤ)
    (h0:vStar n∈M) (h1:axis (indexD n)∈M) : sourceV n∈M := by
  by_cases h:n%2=0
  · rw [indexD,if_pos h] at h1
    rw [sourceV_difference n]
    exact M.add_mem h0 (M.zsmul_mem h1 _)
  · rw [indexD,if_neg h] at h1
    let t:=n/2
    have ht:n=2*t+1:=by dsimp [t]; omega
    have e:sourceV n=vStar n+(2*t^2-2*t-1) • axis (2*halfD n) := by
      rw [sourceV_difference]
      apply Prod.ext <;> simp only [Prod.fst_add,Prod.snd_add,Prod.smul_fst,Prod.smul_snd,axis,zsmul_eq_mul,mul_zero,add_zero]
      change (vStar n).2 + (n^2-4*n+1) * halfD n = (vStar n).2 + (2*t^2-2*t-1) * (2*halfD n)
      rw [ht]
      ring
    rw [e]
    exact M.add_mem h0 (M.zsmul_mem h1 _)

theorem sourceW_mem_basis (M:AddSubgroup Vec) (n:ℤ)
    (h0:vStar n∈M) (h1:axis (indexD n)∈M) : sourceW n∈M := by
  by_cases h:n%2=0
  · rw [indexD,if_pos h] at h1
    rw [sourceW_difference n]
    exact M.add_mem h0 (M.zsmul_mem h1 _)
  · rw [indexD,if_neg h] at h1
    let t:=n/2
    have ht:n=2*t+1:=by dsimp [t]; omega
    have e:sourceW n=vStar n+(-(t+1)) • axis (2*halfD n) := by
      rw [sourceW_difference]
      apply Prod.ext <;> simp only [Prod.fst_add,Prod.snd_add,Prod.smul_fst,Prod.smul_snd,axis,zsmul_eq_mul,mul_zero,add_zero]
      change (vStar n).2 + (-(n+1)) * halfD n = (vStar n).2 + (-(t+1)) * (2*halfD n)
      rw [ht]
      ring
    rw [e]
    exact M.add_mem h0 (M.zsmul_mem h1 _)

theorem source_mass_identity (n:ℤ) : sourceA n+n*sourceB (n-1)=halfPair n := by
  have e:2*(sourceA n+n*sourceB (n-1))=
      (n^3-6*n^2+9*n-3)*(n-3)*(2*halfPair n) -
      n*((n-1)^2-(n-1)-1)*(n-4)*(2*halfPair (n-1)) := by
    unfold sourceA sourceB
    ring
  rw [halfPair_twice n,halfPair_twice (n-1)] at e
  have he: (n^3-6*n^2+9*n-3)*(n-3)*(n*(n-1)) -
      n*((n-1)^2-(n-1)-1)*(n-4)*((n-1)*(n-1-1))=n*(n-1) := by ring
  rw [he,← halfPair_twice n] at e
  omega

theorem class_column_mem_basis_of_counts (n c j a N:ℤ)
    (hfirst:c=(n-1)*a)
    (hcount:c*(n*(n-3)+2*j)=2*halfD n*N)
    (hodd:n%2≠0→∃ t:ℤ,N=2*t) :
    col c j ∈ basisLattice (vStar n) (axis (indexD n)) := by
  have hkey : c*j+a*(n-3)*halfPair n = halfD n*N := by
    have ht := halfPair_twice n
    have h2 : 2*(c*j+a*(n-3)*halfPair n) = c*(n*(n-3)+2*j) := by
      rw [hfirst]
      linear_combination a*(n-3)*ht
    rw [hcount] at h2
    linarith
  by_cases he:n%2=0
  · refine ⟨a,N,?_⟩
    rw [indexD,if_pos he]
    apply Prod.ext
    · change c = a*(n-1)+N*0
      rw [hfirst]
      ring
    · change c*j = a*(-(n-3)*halfPair n)+N*halfD n
      linear_combination hkey
  · obtain ⟨t,ht⟩:=hodd he
    refine ⟨a,t,?_⟩
    rw [indexD,if_neg he]
    apply Prod.ext
    · change c = a*(n-1)+t*0
      rw [hfirst]
      ring
    · change c*j = a*(-(n-3)*halfPair n)+t*(2*halfD n)
      rw [ht] at hkey
      linear_combination hkey

/-- Local column certificates and exact global incidence divisibilities imply
    the claimed moment lattice and both Barth target vectors. -/
theorem exact_moment_lattice_of_certificates (M:AddSubgroup Vec) (n:ℤ)
    (hNec:M≤basisLattice (vStar n) (axis (indexD n)))
    (hLocal:∀p:ℕ,p.Prime→∃F:LocalPair M p,
      F.rep (vStar n) ∧ F.rep (axis (indexD n))) :
    M=basisLattice (vStar n) (axis (indexD n)) ∧
      sourceV n∈M ∧ sourceW n∈M := by
  have he:=basis_lattice_eq_of_local_pairs M _ _ hNec hLocal
  have hv : vStar n∈M := by rw [he]; exact ⟨1,0,by simp⟩
  have hd : axis (indexD n)∈M := by rw [he]; exact ⟨0,1,by simp⟩
  exact ⟨he,sourceV_mem_basis M n hv hd, sourceW_mem_basis M n hv hd⟩

section Perm
variable {V:Type*} [Fintype V] [DecidableEq V]

def excluded (g:Equiv.Perm V) (a:V) : Finset V := {a,g a,g.symm a}

def disjointSecond (g:Equiv.Perm V) (a:V) : Finset V :=
  Finset.univ \ excluded g a

omit [Fintype V] [DecidableEq V] in
theorem inverse_ne_self (g:Equiv.Perm V) (hg:∀x,g x≠x) (a:V) :
    g.symm a≠a := by
  intro e
  apply hg a
  calc g a=g (g.symm a):=congrArg g e.symm
       _=a:=g.apply_symm_apply a

theorem disjointSecond_iff (g:Equiv.Perm V) (a c:V) :
    c∈disjointSecond g a ↔ c≠a ∧ c≠g a ∧ g c≠a ∧ g c≠g a := by
  simp only [disjointSecond,Finset.mem_sdiff,Finset.mem_univ,true_and,excluded,
    Finset.mem_insert,Finset.mem_singleton,not_or]
  have he:c=g.symm a ↔ g c=a := g.eq_symm_apply
  have he' : g c=g a ↔ c=a := g.injective.eq_iff
  rw [he]
  simp only [ne_eq,he']
  tauto

omit [Fintype V] in
theorem excluded_card (g:Equiv.Perm V) (hg:∀x,g x≠x) (a:V) :
    (excluded g a).card=if g (g a)=a then 2 else 3 := by
  have hne:g a≠a:=hg a
  have hsne:g.symm a≠a:=inverse_ne_self g hg a
  have he:g a=g.symm a ↔ g (g a)=a:=g.eq_symm_apply
  unfold excluded
  by_cases h:g (g a)=a
  · rw [if_pos h,← he.mpr h]
    simp [Finset.card_insert_of_notMem,hne.symm]
  · have hdiff:g a≠g.symm a:=fun e=>h (he.mp e)
    rw [if_neg h]
    simp [Finset.card_insert_of_notMem,hne.symm,hsne.symm,hdiff]

theorem disjointSecond_card (g:Equiv.Perm V) (hg:∀x,g x≠x)
    (hn:3≤Fintype.card V) (a:V) :
    (disjointSecond g a).card=Fintype.card V-3+(if g (g a)=a then 1 else 0) := by
  rw [disjointSecond,Finset.card_sdiff_of_subset (Finset.subset_univ _),Finset.card_univ,excluded_card g hg]
  split <;> omega

theorem disjoint_edge_pairs_count (g:Equiv.Perm V) (hg:∀x,g x≠x)
    (hn:3≤Fintype.card V) :
    (∑ a:V,(disjointSecond g a).card)=
      Fintype.card V*(Fintype.card V-3)+(Finset.univ.filter (fun a=>g (g a)=a)).card := by
  simp only [disjointSecond_card g hg hn,Finset.sum_add_distrib,Finset.sum_const,
    Finset.card_univ,nsmul_eq_mul]
  rw [Finset.sum_boole]
  rfl

section Ordered
variable [LinearOrder V]

def twoCycleStarts (g:Equiv.Perm V) : Finset V :=
  Finset.univ.filter fun a=>g (g a)=a ∧ a<g a

def twoCycleEnds (g:Equiv.Perm V) : Finset V :=
  Finset.univ.filter fun a=>g (g a)=a ∧ g a<a

theorem two_cycle_halves_image (g:Equiv.Perm V) :
    (twoCycleStarts g).image g=twoCycleEnds g := by
  ext c
  simp only [twoCycleStarts,twoCycleEnds,Finset.mem_image,Finset.mem_filter,Finset.mem_univ,true_and]
  constructor
  · rintro ⟨a,⟨ha,hlt⟩,rfl⟩
    rw [ha]
    exact ⟨rfl,hlt⟩
  · rintro ⟨h,hlt⟩
    exact ⟨g c,⟨by rw [h],by rw [h]; exact hlt⟩,h⟩

theorem two_cycle_halves_card (g:Equiv.Perm V) :
    (twoCycleStarts g).card=(twoCycleEnds g).card := by
  rw [← two_cycle_halves_image,Finset.card_image_of_injective _ g.injective]

theorem two_cycle_vertices_count (g:Equiv.Perm V) (hg:∀x,g x≠x) :
    (Finset.univ.filter fun a=>g (g a)=a).card=2*(twoCycleStarts g).card := by
  have he:(Finset.univ.filter fun a=>g (g a)=a)=twoCycleStarts g∪twoCycleEnds g := by
    ext a
    simp only [twoCycleStarts,twoCycleEnds,Finset.mem_filter,Finset.mem_univ,true_and,
      Finset.mem_union]
    constructor
    · intro h
      rcases lt_or_gt_of_ne (hg a).symm with hlt|hlt
      · exact Or.inl ⟨h,hlt⟩
      · exact Or.inr ⟨h,hlt⟩
    · rintro (⟨h,_⟩|⟨h,_⟩) <;> exact h
  have hd:Disjoint (twoCycleStarts g) (twoCycleEnds g) := by
    apply Finset.disjoint_left.mpr
    intro a ha hb
    have e: a<g a := ((Finset.mem_filter.mp ha).2).2
    have e':g a<a := ((Finset.mem_filter.mp hb).2).2
    exact (lt_asymm e e')
  rw [he,Finset.card_union_of_disjoint hd,←two_cycle_halves_card g]
  omega

theorem disjoint_edge_pairs_cycle_count (g:Equiv.Perm V) (hg:∀x,g x≠x)
    (hn:3≤Fintype.card V) :
    (∑ a:V,(disjointSecond g a).card)=
      Fintype.card V*(Fintype.card V-3)+2*(twoCycleStarts g).card := by
  rw [disjoint_edge_pairs_count g hg hn,two_cycle_vertices_count g hg]

end Ordered
end Perm

section Valuation
open Nat
variable (p:ℕ) [Fact p.Prime]

theorem class_valuation_general (t r s e c u:ℕ) (hr:r<p)
    (hc:0<c) (hu:0<u) (hunit:¬p∣u)
    (h:c*(p^e*(Nat.factorial s)*u)=(Nat.factorial (p*t+r))) :
    padicValNat p c+e+padicValNat p (Nat.factorial s) = t+padicValNat p (Nat.factorial t) := by
  have hp:(0:ℕ)<p:=(Fact.out:Nat.Prime p).pos
  have hval:=congrArg (padicValNat p) h
  have hden:0<p^e*(Nat.factorial s)*u:=by positivity
  rw [padicValNat.mul hc.ne' hden.ne',
    padicValNat.mul (Nat.mul_ne_zero (pow_ne_zero _ hp.ne') (Nat.factorial_ne_zero _)) hu.ne',
    padicValNat.mul (pow_ne_zero _ hp.ne') (Nat.factorial_ne_zero _),
    padicValNat.pow e hp.ne',
    padicValNat.eq_zero_of_not_dvd hunit,
    padicValNat_factorial_mul_add t hr,padicValNat_factorial_mul] at hval
  simp at hval
  omega

theorem class_valuation_0 (t r c u:ℕ) (hr:r<p) (hc:0<c) (hu:0<u)
    (hunit:¬p∣u) (h:c*(p^t*(Nat.factorial t)*u)=(Nat.factorial (p*t+r))) :
    padicValNat p c=0 := by
  have e:=class_valuation_general p t r t t c u hr hc hu hunit h
  omega

theorem class_valuation_1 (t r c u:ℕ) (ht:1≤t) (hr:r<p) (hc:0<c) (hu:0<u)
    (hunit:¬p∣u) (h:c*(p^(t-1)*(Nat.factorial (t-1))*u)=(Nat.factorial (p*t+r))) :
    padicValNat p c=1+padicValNat p t := by
  have e:=class_valuation_general p t r (t-1) (t-1) c u hr hc hu hunit h
  have hfac:(Nat.factorial t)=t*(Nat.factorial (t-1)):=by
    nth_rw 1 [show t=(t-1)+1 by omega]
    rw [Nat.factorial_succ]
    congr 1
    omega
  rw [hfac,padicValNat.mul (by omega : t≠0) (Nat.factorial_ne_zero _)] at e
  omega

theorem class_valuation_2 (t r c u:ℕ) (ht:2≤t) (hr:r<p) (hc:0<c) (hu:0<u)
    (hunit:¬p∣u) (h:c*(p^(t-2)*(Nat.factorial (t-2))*u)=(Nat.factorial (p*t+r))) :
    padicValNat p c=2+padicValNat p t+padicValNat p (t-1) := by
  have e:=class_valuation_general p t r (t-2) (t-2) c u hr hc hu hunit h
  have hfac:(Nat.factorial t)=t*((t-1)*(Nat.factorial (t-2))) := by
    nth_rw 1 [show t=(t-2)+1+1 by omega]
    rw [Nat.factorial_succ,Nat.factorial_succ]
    congr 2 <;> omega
  have h1:0<(t-1)*(Nat.factorial (t-2)):=Nat.mul_pos (by omega) (Nat.factorial_pos _)
  rw [hfac,padicValNat.mul (by omega : t≠0) h1.ne',
    padicValNat.mul (by omega : t-1≠0) (Nat.factorial_ne_zero _)] at e
  omega

theorem class_valuation_factorial_drop2 (t r c u:ℕ) (ht:2≤t) (hr:r<p) (hc:0<c) (hu:0<u)
    (hunit:¬p∣u) (h:c*(p^t*(Nat.factorial (t-2))*u)=(Nat.factorial (p*t+r))) :
    padicValNat p c=padicValNat p t+padicValNat p (t-1) := by
  have e:=class_valuation_general p t r (t-2) t c u hr hc hu hunit h
  have hfac:(Nat.factorial t)=t*((t-1)*(Nat.factorial (t-2))) := by
    nth_rw 1 [show t=(t-2)+1+1 by omega]
    rw [Nat.factorial_succ,Nat.factorial_succ]
    congr 2 <;> omega
  have h1:0<(t-1)*(Nat.factorial (t-2)):=Nat.mul_pos (by omega) (Nat.factorial_pos _)
  rw [hfac,padicValNat.mul (by omega : t≠0) h1.ne',
    padicValNat.mul (by omega : t-1≠0) (Nat.factorial_ne_zero _)] at e
  omega

end Valuation
end Barth




#print axioms Barth.natAbs_smul_mem
#print axioms Barth.local_global
#print axioms Barth.column_local_synthesis
#print axioms Barth.local_pair_target
#print axioms Barth.local_pairs_global
#print axioms Barth.basis_lattice_le
#print axioms Barth.basis_lattice_eq_of_local_pairs
#print axioms Barth.halfPair_twice
#print axioms Barth.sourceV_difference
#print axioms Barth.sourceW_difference
#print axioms Barth.sourceV_mem_basis
#print axioms Barth.sourceW_mem_basis
#print axioms Barth.source_mass_identity
#print axioms Barth.class_column_mem_basis_of_counts
#print axioms Barth.exact_moment_lattice_of_certificates
#print axioms Barth.inverse_ne_self
#print axioms Barth.disjointSecond_iff
#print axioms Barth.excluded_card
#print axioms Barth.disjointSecond_card
#print axioms Barth.disjoint_edge_pairs_count
#print axioms Barth.two_cycle_halves_image
#print axioms Barth.two_cycle_halves_card
#print axioms Barth.two_cycle_vertices_count
#print axioms Barth.disjoint_edge_pairs_cycle_count
#print axioms Barth.class_valuation_general
#print axioms Barth.class_valuation_0
#print axioms Barth.class_valuation_1
#print axioms Barth.class_valuation_2
#print axioms Barth.class_valuation_factorial_drop2
