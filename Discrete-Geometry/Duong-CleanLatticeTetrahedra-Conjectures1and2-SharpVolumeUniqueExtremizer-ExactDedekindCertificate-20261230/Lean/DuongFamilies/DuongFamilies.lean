import Reznick
import Mathlib.Data.Int.Interval
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic
noncomputable section
namespace Duong

/-- Numerator of the height of a four-coordinate cyclic lattice point. -/
def heightNumer (N a b c d j:ℤ):ℤ:=
    (a*j)%N+(b*j)%N+(c*j)%N+(d*j)%N

def Units12 (N:ℤ):Prop:=N%12=1 ∨ N%12=5 ∨ N%12=7 ∨ N%12=11

theorem small_positive_residue (N j c:ℤ) (hN:0<N) (hj:0<j) (hj':j<N)
    (hmod:Units12 N) (hc:c=1 ∨ c=2 ∨ c=3 ∨ c=4 ∨ c=6):
    (c*j)%N≠0:=by
  have hc0:0<c:=by omega
  have hc6:c≤6:=by omega
  have hq0:0≤(c*j)/N:=Int.ediv_nonneg (mul_nonneg hc0.le hj.le) hN.le
  have hq1:(c*j)/N<c:= (Int.ediv_lt_iff_lt_mul hN).2 (mul_lt_mul_of_pos_left hj' hc0)
  intro he
  have hh:=Int.mul_ediv_add_emod (c*j) N
  rw [he] at hh
  generalize hq:(c*j)/N=q at *
  have hq6:q<6:=by omega
  unfold Units12 at hmod
  rcases hc with rfl|rfl|rfl|rfl|rfl <;> interval_cases q <;> omega

theorem familyI_height (N j:ℤ) (hN:0<N) (hj:0<j) (hj':j<N) (hmod:Units12 N):
    heightNumer N 2 3 (-4) (-1) j=N ↔ 2*N<3*j ∧ 4*j<3*N:=by
  have h2:=Int.mul_ediv_add_emod (2*j) N
  have h3:=Int.mul_ediv_add_emod (3*j) N
  have h4:=Int.mul_ediv_add_emod ((-4)*j) N
  have h1:=Int.mul_ediv_add_emod ((-1)*j) N
  have h2lo:=Int.emod_nonneg (2*j) hN.ne'
  have h2hi:=Int.emod_lt_of_pos (2*j) hN
  have h3lo:=Int.emod_nonneg (3*j) hN.ne'
  have h3hi:=Int.emod_lt_of_pos (3*j) hN
  have h4lo:=Int.emod_nonneg ((-4)*j) hN.ne'
  have h4hi:=Int.emod_lt_of_pos ((-4)*j) hN
  have h1lo:=Int.emod_nonneg ((-1)*j) hN.ne'
  have h1hi:=Int.emod_lt_of_pos ((-1)*j) hN
  have hn2:=small_positive_residue N j 2 hN hj hj' hmod (by norm_num)
  have hn3:=small_positive_residue N j 3 hN hj hj' hmod (by norm_num)
  have hn4:=small_positive_residue N j 4 hN hj hj' hmod (by norm_num)
  have hq2lo:0≤(2*j)/N:=Int.ediv_nonneg (by omega) hN.le
  have hq2hi:(2*j)/N<2:=(Int.ediv_lt_iff_lt_mul hN).2 (by omega)
  have hq3lo:0≤(3*j)/N:=Int.ediv_nonneg (by omega) hN.le
  have hq3hi:(3*j)/N<3:=(Int.ediv_lt_iff_lt_mul hN).2 (by omega)
  have hq4lo:-4≤((-4)*j)/N:=(Int.le_ediv_iff_mul_le hN).2 (by omega)
  have hq4hi:((-4)*j)/N<0:=(Int.ediv_lt_iff_lt_mul hN).2 (by omega)
  have hq1:((-1)*j)/N=(-1):=by
    have hlo:-1≤((-1)*j)/N:=(Int.le_ediv_iff_mul_le hN).2 (by omega)
    have hhi:((-1)*j)/N<0:=(Int.ediv_lt_iff_lt_mul hN).2 (by omega)
    omega
  rw [hq1] at h1
  have hq4non:((-4)*j)%N≠0:=by
    rw [show (-4)*j=-(4*j) by ring,Int.neg_emod]
    have hn:¬N∣4*j:=by
      rintro ⟨k,hk⟩
      exact hn4 (by rw [hk,Int.mul_emod_right])
    simp [hn,Int.natAbs_of_nonneg hN.le]
    have hh:=Int.emod_lt_of_pos (4*j) hN
    omega
  unfold heightNumer
  generalize hq2:(2*j)/N=q2 at *
  generalize hq3:(3*j)/N=q3 at *
  generalize hq4:((-4)*j)/N=q4 at *
  interval_cases q2 <;> interval_cases q3 <;> interval_cases q4 <;> omega

theorem familyII_height (N j:ℤ) (hN:0<N) (hj:0<j) (hj':j<N) (hmod:Units12 N):
    heightNumer N 3 4 (-6) (-1) j=N ↔ 3*N<4*j ∧ 6*j<5*N:=by
  have h2:=Int.mul_ediv_add_emod (3*j) N
  have h3:=Int.mul_ediv_add_emod (4*j) N
  have h4:=Int.mul_ediv_add_emod ((-6)*j) N
  have h1:=Int.mul_ediv_add_emod ((-1)*j) N
  have h2lo:=Int.emod_nonneg (3*j) hN.ne'
  have h2hi:=Int.emod_lt_of_pos (3*j) hN
  have h3lo:=Int.emod_nonneg (4*j) hN.ne'
  have h3hi:=Int.emod_lt_of_pos (4*j) hN
  have h4lo:=Int.emod_nonneg ((-6)*j) hN.ne'
  have h4hi:=Int.emod_lt_of_pos ((-6)*j) hN
  have h1lo:=Int.emod_nonneg ((-1)*j) hN.ne'
  have h1hi:=Int.emod_lt_of_pos ((-1)*j) hN
  have hn2:=small_positive_residue N j 3 hN hj hj' hmod (by norm_num)
  have hn3:=small_positive_residue N j 4 hN hj hj' hmod (by norm_num)
  have hn4:=small_positive_residue N j 6 hN hj hj' hmod (by norm_num)
  have hq2lo:0≤(3*j)/N:=Int.ediv_nonneg (by omega) hN.le
  have hq2hi:(3*j)/N<3:=(Int.ediv_lt_iff_lt_mul hN).2 (by omega)
  have hq3lo:0≤(4*j)/N:=Int.ediv_nonneg (by omega) hN.le
  have hq3hi:(4*j)/N<4:=(Int.ediv_lt_iff_lt_mul hN).2 (by omega)
  have hq4lo:-6≤((-6)*j)/N:=(Int.le_ediv_iff_mul_le hN).2 (by omega)
  have hq4hi:((-6)*j)/N<0:=(Int.ediv_lt_iff_lt_mul hN).2 (by omega)
  have hq1:((-1)*j)/N=(-1):=by
    have hlo:-1≤((-1)*j)/N:=(Int.le_ediv_iff_mul_le hN).2 (by omega)
    have hhi:((-1)*j)/N<0:=(Int.ediv_lt_iff_lt_mul hN).2 (by omega)
    omega
  rw [hq1] at h1
  have hq4non:((-6)*j)%N≠0:=by
    rw [show (-6)*j=-(6*j) by ring,Int.neg_emod]
    have hn:¬N∣6*j:=by
      rintro ⟨k,hk⟩
      exact hn4 (by rw [hk,Int.mul_emod_right])
    simp [hn,Int.natAbs_of_nonneg hN.le]
    have hh:=Int.emod_lt_of_pos (6*j) hN
    omega
  unfold heightNumer
  generalize hq2:(3*j)/N=q2 at *
  generalize hq3:(4*j)/N=q3 at *
  generalize hq4:((-6)*j)/N=q4 at *
  interval_cases q2 <;> interval_cases q3 <;> interval_cases q4 <;> omega

def IIIunits (N:ℤ):Prop:=N%12=4 ∨ N%12=8

theorem third_residue_nonzero (N j:ℤ) (hN:0<N) (hj:0<j) (hj':j<N) (hm:IIIunits N):
    (3*j)%N≠0:=by
  intro he
  have hh:=Int.mul_ediv_add_emod (3*j) N
  rw [he,add_zero] at hh
  have hlo:0≤(3*j)/N:=Int.ediv_nonneg (by omega) hN.le
  have hhi:(3*j)/N<3:=(Int.ediv_lt_iff_lt_mul hN).2 (by omega)
  generalize hq:(3*j)/N=q at *
  unfold IIIunits at hm
  interval_cases q <;> omega

theorem neg_residue (N x:ℤ) (hN:0<N) (hx:x%N≠0):
    (-x)%N=N-x%N:=by
  have hn:¬N∣x:=by
    rintro ⟨k,hk⟩
    exact hx (by rw [hk,Int.mul_emod_right])
  rw [Int.neg_emod,if_neg hn,Int.natAbs_of_nonneg hN.le]

theorem half_shift_mod (N j c:ℤ) (hN:N%2=0):
    ((c+N/2)*j)%N=(c*j+(N/2)*(j%2))%N:=by
  have he:N=2*(N/2):=by omega
  have hj:j=2*(j/2)+j%2:=by omega
  have hh:(c+N/2)*j=(c*j+(N/2)*(j%2))+N*(j/2):=by
    nlinarith only [congrArg (fun z:ℤ=>z*(j/2)) he,congrArg (fun z:ℤ=>(N/2)*z) hj]
  rw [hh,Int.add_mul_emod_self_left]

theorem familyIII_even_height (N j:ℤ) (hN:0<N) (hj:0<j) (hj':j<N)
    (hm:IIIunits N) (he:j%2=0):
    heightNumer N 1 (3+N/2) (-1+N/2) (-3) j=2*N:=by
  have hN2:N%2=0:=by unfold IIIunits at hm; omega
  have hr1:j%N=j:=Int.emod_eq_of_lt hj.le hj'
  have hn1:j%N≠0:=by rw [hr1]; omega
  have hn3:=third_residue_nonzero N j hN hj hj' hm
  unfold heightNumer
  rw [half_shift_mod N j 3 hN2,half_shift_mod N j (-1) hN2,he,mul_zero,add_zero,add_zero,
    one_mul,show (-1)*j= -j by ring,show (-3)*j= -(3*j) by ring,
    neg_residue N j hN hn1,neg_residue N (3*j) hN hn3]
  ring

theorem familyIII_odd_height (N j:ℤ) (hN:0<N) (hj:0<j) (hj':j<N)
    (hm:IIIunits N) (ho:j%2=1):
    heightNumer N 1 (3+N/2) (-1+N/2) (-3) j=N ↔ N<6*j ∧ 3*j<N:=by
  have hN2:N%2=0:=by unfold IIIunits at hm; omega
  have hN4:N%4=0:=by unfold IIIunits at hm; omega
  have hjr:j%N=j:=Int.emod_eq_of_lt hj.le hj'
  have h3:=Int.mul_ediv_add_emod (3*j+N/2) N
  have h1:=Int.mul_ediv_add_emod (-j+N/2) N
  have hn3:=Int.mul_ediv_add_emod ((-3)*j) N
  have ha0:=Int.emod_nonneg (3*j+N/2) hN.ne'
  have ha1:=Int.emod_lt_of_pos (3*j+N/2) hN
  have hb0:=Int.emod_nonneg (-j+N/2) hN.ne'
  have hb1:=Int.emod_lt_of_pos (-j+N/2) hN
  have hc0:=Int.emod_nonneg ((-3)*j) hN.ne'
  have hc1:=Int.emod_lt_of_pos ((-3)*j) hN
  have hqa0:0≤(3*j+N/2)/N:=Int.ediv_nonneg (by omega) hN.le
  have hqa1:(3*j+N/2)/N<4:=(Int.ediv_lt_iff_lt_mul hN).2 (by omega)
  have hqb0:-1≤(-j+N/2)/N:=(Int.le_ediv_iff_mul_le hN).2 (by omega)
  have hqb1:(-j+N/2)/N<1:=(Int.ediv_lt_iff_lt_mul hN).2 (by omega)
  have hqc0:-3≤((-3)*j)/N:=(Int.le_ediv_iff_mul_le hN).2 (by omega)
  have hqc1:((-3)*j)/N<0:=(Int.ediv_lt_iff_lt_mul hN).2 (by omega)
  unfold heightNumer
  rw [half_shift_mod N j 3 hN2,half_shift_mod N j (-1) hN2,ho,mul_one,one_mul,hjr,
    show (-1)*j= -j by ring]
  generalize hqa:(3*j+N/2)/N=qa at *
  generalize hqb:(-j+N/2)/N=qb at *
  generalize hqc:((-3)*j)/N=qc at *
  unfold IIIunits at hm
  interval_cases qa <;> interval_cases qb <;> interval_cases qc <;> omega

theorem familyIII_height (N j:ℤ) (hN:0<N) (hj:0<j) (hj':j<N) (hm:IIIunits N):
    heightNumer N 1 (3+N/2) (-1+N/2) (-3) j=N ↔ j%2=1 ∧ N<6*j ∧ 3*j<N:=by
  by_cases he:j%2=0
  · have hh:=familyIII_even_height N j hN hj hj' hm he
    rw [hh]
    omega
  · have ho:j%2=1:=by omega
    rw [familyIII_odd_height N j hN hj hj' hm ho,ho]
    simp

def heightSet (N a b c d:ℤ):Finset ℤ:=
    (Finset.Ioo 0 N).filter (fun j=>heightNumer N a b c d j=N)
def heightCount (N a b c d:ℤ):ℕ:=(heightSet N a b c d).card

theorem mem_heightSet (N a b c d j:ℤ):
    j∈heightSet N a b c d↔0<j ∧ j<N ∧ heightNumer N a b c d j=N:=by
  simp [heightSet,and_assoc]

theorem familyI_set (N:ℤ) (hN:0<N) (hm:Units12 N):
    heightSet N 2 3 (-4) (-1)=Finset.Icc (2*N/3+1) (3*N/4):=by
  ext j
  rw [mem_heightSet,Finset.mem_Icc]
  constructor
  · rintro ⟨hj,hj',hh⟩
    have h:=(familyI_height N j hN hj hj' hm).1 hh
    omega
  · intro h
    have hj:0<j:=by omega
    have hj':j<N:=by omega
    refine ⟨hj,hj',(familyI_height N j hN hj hj' hm).2 ?_⟩
    unfold Units12 at hm
    omega

theorem familyII_set (N:ℤ) (hN:0<N) (hm:Units12 N):
    heightSet N 3 4 (-6) (-1)=Finset.Icc (3*N/4+1) (5*N/6):=by
  ext j
  rw [mem_heightSet,Finset.mem_Icc]
  constructor
  · rintro ⟨hj,hj',hh⟩
    have h:=(familyII_height N j hN hj hj' hm).1 hh
    omega
  · intro h
    have hj:0<j:=by omega
    have hj':j<N:=by omega
    refine ⟨hj,hj',(familyII_height N j hN hj hj' hm).2 ?_⟩
    unfold Units12 at hm
    omega

theorem familyI_count (N:ℤ) (hN:0<N) (hm:Units12 N):
    heightCount N 2 3 (-4) (-1)=(3*N/4-2*N/3).toNat:=by
  unfold heightCount
  rw [familyI_set N hN hm,Int.card_Icc]
  congr 1
  omega

theorem familyII_count (N:ℤ) (hN:0<N) (hm:Units12 N):
    heightCount N 3 4 (-6) (-1)=(5*N/6-3*N/4).toNat:=by
  unfold heightCount
  rw [familyII_set N hN hm,Int.card_Icc]
  congr 1
  omega

theorem familyI_bound_strict (N:ℤ) (hN:0<N) (hm:Units12 N):
    N<12*(heightCount N 2 3 (-4) (-1):ℤ)+8:=by
  rw [familyI_count N hN hm]
  unfold Units12 at hm
  omega

theorem familyII_bound_strict (N:ℤ) (hN:0<N) (hm:Units12 N):
    N<12*(heightCount N 3 4 (-6) (-1):ℤ)+8:=by
  rw [familyII_count N hN hm]
  unfold Units12 at hm
  omega

def oddEmbedding:ℤ↪ℤ:=⟨fun t=>2*t+1,by intro x y h; change 2*x+1=2*y+1 at h; omega⟩

theorem familyIII_set_4 (q:ℕ):
    let N:ℤ:=12*(q:ℤ)+4
    heightSet N 1 (3+N/2) (-1+N/2) (-3)=
      (Finset.Icc (q:ℤ) (2*(q:ℤ))).map oddEmbedding:=by
  dsimp only
  let N:ℤ:=12*(q:ℤ)+4
  have hN:0<N:=by dsimp [N]; omega
  have hm:IIIunits N:=by unfold IIIunits N; omega
  change heightSet N 1 (3+N/2) (-1+N/2) (-3)=_
  ext j
  rw [mem_heightSet,Finset.mem_map]
  constructor
  · rintro ⟨hj,hj',hh⟩
    have he:=(familyIII_height N j hN hj hj' hm).1 hh
    refine ⟨(j-1)/2,?_,?_⟩
    · rw [Finset.mem_Icc]
      unfold N at he
      omega
    · change 2*((j-1)/2)+1=j
      omega
  · rintro ⟨i,hi,rfl⟩
    rw [Finset.mem_Icc] at hi
    change 0<2*i+1 ∧ 2*i+1<N ∧ heightNumer N 1 (3+N/2) (-1+N/2) (-3) (2*i+1)=N
    have hj:0<2*i+1:=by omega
    have hj':2*i+1<N:=by unfold N; omega
    refine ⟨hj,hj',(familyIII_height N (2*i+1) hN hj hj' hm).2 ?_⟩
    unfold N
    omega

theorem familyIII_set_8 (q:ℕ):
    let N:ℤ:=12*(q:ℤ)+8
    heightSet N 1 (3+N/2) (-1+N/2) (-3)=
      (Finset.Icc ((q:ℤ)+1) (2*(q:ℤ))).map oddEmbedding:=by
  dsimp only
  let N:ℤ:=12*(q:ℤ)+8
  have hN:0<N:=by dsimp [N]; omega
  have hm:IIIunits N:=by unfold IIIunits N; omega
  change heightSet N 1 (3+N/2) (-1+N/2) (-3)=_
  ext j
  rw [mem_heightSet,Finset.mem_map]
  constructor
  · rintro ⟨hj,hj',hh⟩
    have he:=(familyIII_height N j hN hj hj' hm).1 hh
    refine ⟨(j-1)/2,?_,?_⟩
    · rw [Finset.mem_Icc]
      unfold N at he
      omega
    · change 2*((j-1)/2)+1=j
      omega
  · rintro ⟨i,hi,rfl⟩
    rw [Finset.mem_Icc] at hi
    change 0<2*i+1 ∧ 2*i+1<N ∧ heightNumer N 1 (3+N/2) (-1+N/2) (-3) (2*i+1)=N
    have hj:0<2*i+1:=by omega
    have hj':2*i+1<N:=by unfold N; omega
    refine ⟨hj,hj',(familyIII_height N (2*i+1) hN hj hj' hm).2 ?_⟩
    unfold N
    omega

theorem familyIII_count_4 (q:ℕ):
    let N:ℤ:=12*(q:ℤ)+4
    heightCount N 1 (3+N/2) (-1+N/2) (-3)=q+1:=by
  dsimp only
  unfold heightCount
  rw [familyIII_set_4,Finset.card_map,Int.card_Icc]
  omega

theorem familyIII_count_8 (q:ℕ):
    let N:ℤ:=12*(q:ℤ)+8
    heightCount N 1 (3+N/2) (-1+N/2) (-3)=q:=by
  dsimp only
  unfold heightCount
  rw [familyIII_set_8,Finset.card_map,Int.card_Icc]
  omega

theorem familyIII_exact_bound (N:ℤ) (hN:0<N) (hm:IIIunits N):
    let k:=heightCount N 1 (3+N/2) (-1+N/2) (-3)
    N≤12*(k:ℤ)+8 ∧ (N=12*(k:ℤ)+8↔N%12=8):=by
  dsimp only
  let q:ℕ:=(N/12).toNat
  unfold IIIunits at hm
  rcases hm with h4|h8
  · have hq:N=12*(q:ℤ)+4:=by dsimp [q]; omega
    rw [hq,familyIII_count_4]
    omega
  · have hq:N=12*(q:ℤ)+8:=by dsimp [q]; omega
    rw [hq,familyIII_count_8]
    omega

theorem actual_interior_coords (N a b:ℤ) (hN:0<N) (p:Reznick.Point):
    Reznick.Interior N a b p ↔ 0<p.z ∧ p.z<N ∧
      p.x=(a*p.z)/N+1 ∧ p.y=(b*p.z)/N+1 ∧
        N+p.z<(a*p.z)%N+(b*p.z)%N:=by
  rcases p with ⟨x,y,z⟩
  change (0<z ∧ 0<N*x-a*z ∧ 0<N*y-b*z ∧ 0<N-(N*x-a*z)-(N*y-b*z)-z) ↔
    0<z ∧ z<N ∧ x=(a*z)/N+1 ∧ y=(b*z)/N+1 ∧ N+z<(a*z)%N+(b*z)%N
  have ha:=Int.mul_ediv_add_emod (a*z) N
  have hb:=Int.mul_ediv_add_emod (b*z) N
  have ha0:=Int.emod_nonneg (a*z) hN.ne'
  have ha1:=Int.emod_lt_of_pos (a*z) hN
  have hb0:=Int.emod_nonneg (b*z) hN.ne'
  have hb1:=Int.emod_lt_of_pos (b*z) hN
  constructor
  · rintro ⟨hz,hx,hy,hw⟩
    have hz':z<N:=by omega
    have hxa:(a*z)/N<x:=(Int.ediv_lt_iff_lt_mul hN).2 (by nlinarith only [hx])
    have hxb:x-1≤(a*z)/N:=(Int.le_ediv_iff_mul_le hN).2 (by nlinarith only [hy,hw,hz])
    have hya:(b*z)/N<y:=(Int.ediv_lt_iff_lt_mul hN).2 (by nlinarith only [hy])
    have hyb:y-1≤(b*z)/N:=(Int.le_ediv_iff_mul_le hN).2 (by nlinarith only [hx,hw,hz])
    have hex:x=(a*z)/N+1:=by omega
    have hey:y=(b*z)/N+1:=by omega
    refine ⟨hz,hz',hex,hey,?_⟩
    rw [hex,hey] at hw
    nlinarith only [hw,ha,hb]
  · rintro ⟨hz,hz',rfl,rfl,hs⟩
    refine ⟨hz,?_,?_,?_⟩
    · nlinarith only [ha,ha1]
    · nlinarith only [hb,hb1]
    · nlinarith only [ha,hb,hs]

theorem signed_height_iff (N a b j:ℤ) (hN:0<N) (hj:0<j) (hj':j<N)
    (ha:(a*j)%N≠0) (hb:(b*j)%N≠0) (hc:((a+b-1)*j)%N≠0):
    heightNumer N (a+b-1) (-a) (-b) 1 j=N ↔ N+j<(a*j)%N+(b*j)%N:=by
  let u:=(a*j)%N
  let v:=(b*j)%N
  let S:=u+v-j
  have hu0:0≤u:=Int.emod_nonneg _ hN.ne'
  have huv:u<N:=Int.emod_lt_of_pos _ hN
  have hv0:0≤v:=Int.emod_nonneg _ hN.ne'
  have hvv:v<N:=Int.emod_lt_of_pos _ hN
  have hjr:j%N=j:=Int.emod_eq_of_lt hj.le hj'
  have hmod:((a+b-1)*j)%N=S%N:=by
    unfold S u v
    rw [show (a+b-1)*j=a*j+b*j-j by ring,Int.sub_emod,Int.add_emod]
    rw [Int.sub_emod,Int.add_emod]
    simp only [Int.emod_emod]
    exact (Int.sub_emod _ _ _).symm
  have hs0:-N<S:=by unfold S; omega
  have hs1:S<2*N:=by unfold S; omega
  have hSn:S%N≠0:=by rw [←hmod]; exact hc
  have hq0:-1≤S/N:=(Int.le_ediv_iff_mul_le hN).2 (by omega)
  have hq1:S/N<2:=(Int.ediv_lt_iff_lt_mul hN).2 (by omega)
  have hrem:=Int.mul_ediv_add_emod S N
  have hrem0:=Int.emod_nonneg S hN.ne'
  have hrem1:=Int.emod_lt_of_pos S hN
  unfold heightNumer
  rw [hmod,show (-a)*j=-(a*j) by ring,show (-b)*j=-(b*j) by ring,
    neg_residue N (a*j) hN ha,neg_residue N (b*j) hN hb,one_mul,hjr]
  change S%N+(N-u)+(N-v)+j=N ↔ N+j<u+v
  have hS:S=u+v-j:=rfl
  generalize hq:S/N=q at *
  interval_cases q <;> omega

def NonzeroResidues (N a b:ℤ):Prop:=
  ∀j,0<j→j<N→(a*j)%N≠0 ∧ (b*j)%N≠0 ∧ ((a+b-1)*j)%N≠0

def interiorHeightEquiv (N a b:ℤ) (hN:0<N) (hn:NonzeroResidues N a b):
    {p:Reznick.Point // Reznick.Interior N a b p} ≃
      ↥(heightSet N (a+b-1) (-a) (-b) 1) where
  toFun p:=⟨p.val.z,by
    have hh:=(actual_interior_coords N a b hN p.val).1 p.prop
    obtain ⟨ha,hb,hc⟩:=hn p.val.z hh.1 hh.2.1
    exact (mem_heightSet _ _ _ _ _ _).2 ⟨hh.1,hh.2.1,
      (signed_height_iff N a b p.val.z hN hh.1 hh.2.1 ha hb hc).2 hh.2.2.2.2⟩⟩
  invFun j:=⟨⟨a*j.val/N+1,b*j.val/N+1,j.val⟩,by
    have hh:=(mem_heightSet _ _ _ _ _ _).1 j.prop
    obtain ⟨ha,hb,hc⟩:=hn j.val hh.1 hh.2.1
    exact (actual_interior_coords N a b hN _).2 ⟨hh.1,hh.2.1,rfl,rfl,
      (signed_height_iff N a b j.val hN hh.1 hh.2.1 ha hb hc).1 hh.2.2⟩⟩
  left_inv p:=by
    apply Subtype.ext
    have hh:=(actual_interior_coords N a b hN p.val).1 p.prop
    rcases p with ⟨⟨x,y,z⟩,hp⟩
    change (⟨a*z/N+1,b*z/N+1,z⟩:Reznick.Point)=⟨x,y,z⟩
    simp only [Reznick.Point.mk.injEq]
    exact ⟨hh.2.2.1.symm,hh.2.2.2.1.symm,trivial⟩
  right_inv j:=rfl

theorem actual_interior_count (N a b:ℤ) (hN:0<N) (hn:NonzeroResidues N a b):
    Nat.card {p:Reznick.Point // Reznick.embed p∈interior (Reznick.tetrahedron (N:ℝ) a b)}=
      heightCount N (a+b-1) (-a) (-b) 1:=by
  let e:{p:Reznick.Point // Reznick.embed p∈interior (Reznick.tetrahedron (N:ℝ) a b)} ≃
      {p:Reznick.Point // Reznick.Interior N a b p}:=
    Equiv.subtypeEquivRight (fun p=>Reznick.lattice_actual_interior_iff N a b hN p)
  rw [Nat.card_congr e,Nat.card_congr (interiorHeightEquiv N a b hN hn)]
  rw [Nat.card_eq_fintype_card,Fintype.card_coe]
  rfl

theorem mod_mul_right (x y N:ℤ):(x*(y%N))%N=(x*y)%N:=by
  rw [Int.mul_emod x (y%N) N,Int.emod_emod,←Int.mul_emod x y N]

theorem mod_mul_left (x y N:ℤ):((x%N)*y)%N=(x*y)%N:=by
  rw [mul_comm (x%N) y,mod_mul_right,mul_comm y x]

theorem unit_mod_inverse (N u v j:ℤ) (hu:(u*v)%N=1):
    (v*((u*j)%N))%N=j%N:=by
  rw [mod_mul_right,←mul_assoc,mul_comm v u,←mod_mul_left (u*v) j N,hu,one_mul]

theorem unit_mod_range (N u v j:ℤ) (hN:0<N) (hu:(u*v)%N=1)
    (hj:0<j) (hj':j<N):
    0<(u*j)%N ∧ (u*j)%N<N:=by
  refine ⟨?_,Int.emod_lt_of_pos _ hN⟩
  have hn:=Int.emod_nonneg (u*j) hN.ne'
  by_contra he
  have hz:(u*j)%N=0:=by omega
  have hh:=unit_mod_inverse N u v j hu
  rw [hz,mul_zero,Int.zero_emod,Int.emod_eq_of_lt hj.le hj'] at hh
  omega

theorem scaled_height (N u a b c d j:ℤ):
    heightNumer N (u*a) (u*b) (u*c) (u*d) j=
      heightNumer N a b c d ((u*j)%N):=by
  unfold heightNumer
  rw [mod_mul_right,mod_mul_right,mod_mul_right,mod_mul_right]
  simp only [mul_comm,mul_left_comm]

theorem heightCount_unit_scale (N u v a b c d:ℤ) (hN:0<N) (hu:(u*v)%N=1):
    heightCount N (u*a) (u*b) (u*c) (u*d)=heightCount N a b c d:=by
  unfold heightCount
  apply Finset.card_bij (fun j _=>(u*j)%N)
  · intro j hj
    have h:=(mem_heightSet _ _ _ _ _ _).1 hj
    obtain ⟨h0,h1⟩:=unit_mod_range N u v j hN hu h.1 h.2.1
    exact (mem_heightSet _ _ _ _ _ _).2 ⟨h0,h1,(scaled_height N u a b c d j).symm.trans h.2.2⟩
  · intro j hj k hk he
    have h1:=(mem_heightSet _ _ _ _ _ _).1 hj
    have h2:=(mem_heightSet _ _ _ _ _ _).1 hk
    have hje:=unit_mod_inverse N u v j hu
    have hke:=unit_mod_inverse N u v k hu
    rw [Int.emod_eq_of_lt h1.1.le h1.2.1] at hje
    rw [Int.emod_eq_of_lt h2.1.le h2.2.1] at hke
    rw [←hje,←hke,he]
  · intro j hj
    have h:=(mem_heightSet _ _ _ _ _ _).1 hj
    have hv:(v*u)%N=1:=by rw [mul_comm,hu]
    obtain ⟨h0,h1⟩:=unit_mod_range N v u j hN hv h.1 h.2.1
    have he:(u*((v*j)%N))%N=j:=(unit_mod_inverse N v u j hv).trans (Int.emod_eq_of_lt h.1.le h.2.1)
    have hm:(v*j)%N∈heightSet N (u*a) (u*b) (u*c) (u*d):=by
      rw [mem_heightSet]
      refine ⟨h0,h1,?_⟩
      rw [scaled_height,he]
      exact h.2.2
    exact ⟨(v*j)%N,hm,he⟩

theorem divisible_even (N x:ℤ) (hN:N%2=0) (hx:x%N=0):x%2=0:=by
  have he:=Int.mul_ediv_add_emod x N
  rw [hx,add_zero] at he
  rw [←he,Int.mul_emod,hN,zero_mul,Int.zero_emod]

theorem familyIII_nonzero (N j:ℤ) (hN:0<N) (hj:0<j) (hj':j<N) (hm:IIIunits N):
    (1*j)%N≠0 ∧ ((3+N/2)*j)%N≠0 ∧ ((-1+N/2)*j)%N≠0 ∧ ((-3)*j)%N≠0:=by
  have hN2:N%2=0:=by unfold IIIunits at hm; omega
  have hN4:N%4=0:=by unfold IIIunits at hm; omega
  have hr1:j%N=j:=Int.emod_eq_of_lt hj.le hj'
  have hn1:j%N≠0:=by rw [hr1]; omega
  have hn3:=third_residue_nonzero N j hN hj hj' hm
  have hn1neg:(-j)%N≠0:=by rw [neg_residue N j hN hn1,hr1]; omega
  have hn3neg:(-(3*j))%N≠0:=by
    rw [neg_residue N (3*j) hN hn3]
    have hh:=Int.emod_lt_of_pos (3*j) hN
    omega
  refine ⟨by simpa using hn1,?_,?_,by simpa only [show (-3)*j=-(3*j) by ring] using hn3neg⟩
  · rw [half_shift_mod N j 3 hN2]
    by_cases he:j%2=0
    · rwa [he,mul_zero,add_zero]
    · have ho:j%2=1:=by omega
      rw [ho,mul_one]
      intro hz
      have hh:=divisible_even N (3*j+N/2) hN2 hz
      omega
  · rw [half_shift_mod N j (-1) hN2,show (-1)*j= -j by ring]
    by_cases he:j%2=0
    · rwa [he,mul_zero,add_zero]
    · have ho:j%2=1:=by omega
      rw [ho,mul_one]
      intro hz
      have hh:=divisible_even N (-j+N/2) hN2 hz
      omega

theorem mod_coeff_eq (N x y j k:ℤ) (h:x=y+N*k): (x*j)%N=(y*j)%N:=by
  rw [h,show (y+N*k)*j=y*j+N*(k*j) by ring,Int.add_mul_emod_self_left]

/-- The normalized clean extremal family T_{2k+1,4k+3,12k+8}.
    It is projectively the third residue family, with multiplier -4k-3. -/
theorem duong_extremizer_coefficients (q:ℕ):
    let N:ℤ:=12*(q:ℤ)+8
    let a:ℤ:=2*(q:ℤ)+1
    let b:ℤ:=4*(q:ℤ)+3
    let u:ℤ:= -4*(q:ℤ)-3
    (u*(-3))%N=1 ∧
    (∀j:ℤ,((u*(3+N/2))*j)%N=((a+b-1)*j)%N) ∧
    (∀j:ℤ,((u*(-1+N/2))*j)%N=((-a)*j)%N) ∧
    (∀j:ℤ,((u*1)*j)%N=((-b)*j)%N) ∧
    (∀j:ℤ,((u*(-3))*j)%N=j%N):=by
  dsimp only
  let N:ℤ:=12*(q:ℤ)+8
  let a:ℤ:=2*(q:ℤ)+1
  let b:ℤ:=4*(q:ℤ)+3
  let u:ℤ:= -4*(q:ℤ)-3
  have hN:1<N:=by unfold N; omega
  have hhalf:N/2=6*(q:ℤ)+4:=by unfold N; omega
  have hA:u*(3+N/2)=(a+b-1)+N*(-2*(q:ℤ)-3):=by rw [hhalf]; unfold u a b N; ring
  have hB:u*(-1+N/2)=(-a)+N*(-2*(q:ℤ)-1):=by rw [hhalf]; unfold u a N; ring
  have hC:u*1=(-b)+N*0:=by unfold u b; ring
  have hD:u*(-3)=1+N*1:=by unfold u N; ring
  change (u*(-3))%N=1 ∧ _ 
  refine ⟨?_,fun j=>mod_coeff_eq _ _ _ _ _ hA,fun j=>mod_coeff_eq _ _ _ _ _ hB,
    fun j=>mod_coeff_eq _ _ _ _ _ hC,fun j=>by simpa using mod_coeff_eq _ _ _ j _ hD⟩
  rw [hD,Int.add_mul_emod_self_left,Int.emod_eq_of_lt (by norm_num) hN]

theorem duong_extremizer_height_count (q:ℕ):
    let N:ℤ:=12*(q:ℤ)+8
    let a:ℤ:=2*(q:ℤ)+1
    let b:ℤ:=4*(q:ℤ)+3
    heightCount N (a+b-1) (-a) (-b) 1=q:=by
  dsimp only
  let N:ℤ:=12*(q:ℤ)+8
  let a:ℤ:=2*(q:ℤ)+1
  let b:ℤ:=4*(q:ℤ)+3
  let u:ℤ:= -4*(q:ℤ)-3
  have hN:0<N:=by unfold N; omega
  obtain ⟨hu,hA,hB,hC,hD⟩:=duong_extremizer_coefficients q
  change heightCount N (a+b-1) (-a) (-b) 1=q
  have hset:heightSet N (a+b-1) (-a) (-b) 1=
      heightSet N (u*1) (u*(3+N/2)) (u*(-1+N/2)) (u*(-3)):=by
    ext j
    rw [mem_heightSet,mem_heightSet]
    have hA':((u*(3+N/2))*j)%N=((a+b-1)*j)%N:=hA j
    have hB':((u*(-1+N/2))*j)%N=((-a)*j)%N:=hB j
    have hC':((u*1)*j)%N=((-b)*j)%N:=hC j
    have hD':((u*(-3))*j)%N=j%N:=hD j
    unfold heightNumer
    rw [hA',hB',hC',hD',one_mul]
    omega
  change (heightSet N (a+b-1) (-a) (-b) 1).card=q
  rw [hset]
  change heightCount N (u*1) (u*(3+N/2)) (u*(-1+N/2)) (u*(-3))=q
  rw [heightCount_unit_scale N u (-3) 1 (3+N/2) (-1+N/2) (-3) hN hu]
  exact familyIII_count_8 q

theorem duong_extremizer_nonzero (q:ℕ):
    let N:ℤ:=12*(q:ℤ)+8
    let a:ℤ:=2*(q:ℤ)+1
    let b:ℤ:=4*(q:ℤ)+3
    NonzeroResidues N a b:=by
  dsimp only
  let N:ℤ:=12*(q:ℤ)+8
  let a:ℤ:=2*(q:ℤ)+1
  let b:ℤ:=4*(q:ℤ)+3
  let u:ℤ:= -4*(q:ℤ)-3
  have hN:0<N:=by unfold N; omega
  have hM:IIIunits N:=by unfold IIIunits N; omega
  obtain ⟨hu,hA,hB,hC,hD⟩:=duong_extremizer_coefficients q
  change NonzeroResidues N a b
  intro j hj hj'
  obtain ⟨h0,h1⟩:=unit_mod_range N u (-3) j hN hu hj hj'
  have he:=familyIII_nonzero N ((u*j)%N) hN h0 h1 hM
  have hA':((a+b-1)*j)%N≠0:=by
    rw [←hA j]
    rw [show u*(3+N/2)*j=(3+N/2)*(u*j) by ring,←mod_mul_right]
    exact he.2.1
  have hB':((-a)*j)%N≠0:=by
    rw [←hB j]
    rw [show u*(-1+N/2)*j=(-1+N/2)*(u*j) by ring,←mod_mul_right]
    exact he.2.2.1
  have hC':((-b)*j)%N≠0:=by
    rw [←hC j]
    rw [show u*1*j=1*(u*j) by ring,←mod_mul_right]
    exact he.1
  refine ⟨?_,?_,hA'⟩
  · intro hz
    have hh:=Int.mul_ediv_add_emod (a*j) N
    rw [hz,add_zero] at hh
    apply hB'
    rw [show (-a)*j=-(a*j) by ring,←hh,←mul_neg,Int.mul_emod_right]
  · intro hz
    have hh:=Int.mul_ediv_add_emod (b*j) N
    rw [hz,add_zero] at hh
    apply hC'
    rw [show (-b)*j=-(b*j) by ring,←hh,←mul_neg,Int.mul_emod_right]

theorem duong_actual_interior_number (q:ℕ):
    Nat.card {p:Reznick.Point // Reznick.embed p∈interior
      (Reznick.tetrahedron ((12*(q:ℤ)+8:ℤ):ℝ) ((2*(q:ℤ)+1:ℤ):ℝ) ((4*(q:ℤ)+3:ℤ):ℝ))}=q:=by
  rw [actual_interior_count _ _ _ (by omega) (duong_extremizer_nonzero q)]
  exact duong_extremizer_height_count q

theorem nonzeroResidues_clean (N a b:ℤ) (hN:0<N) (hn:NonzeroResidues N a b):
    Reznick.Clean N a b:=by
  intro p hp hi
  rcases p with ⟨x,y,z⟩
  change 0≤z ∧ 0≤N*x-a*z ∧ 0≤N*y-b*z ∧ 0≤N-(N*x-a*z)-(N*y-b*z)-z at hp
  have hz:0≤z:=hp.1
  have hz':z≤N:=by linarith only [hp.2.1,hp.2.2.1,hp.2.2.2]
  by_cases hz0:z=0
  · subst z
    have hx:0≤x:=by
      apply nonneg_of_mul_nonneg_left _ hN
      simpa [mul_comm] using hp.2.1
    have hy:0≤y:=by
      apply nonneg_of_mul_nonneg_left _ hN
      simpa [mul_comm] using hp.2.2.1
    have hxy:x+y≤1:=by
      apply (mul_le_mul_iff_right₀ hN).1
      nlinarith only [hp.2.2.2]
    have hh : (x=0 ∧ y=0) ∨ (x=1 ∧ y=0) ∨ (x=0 ∧ y=1):=by omega
    rcases hh with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩
    · exact Or.inl rfl
    · exact Or.inr (Or.inl rfl)
    · exact Or.inr (Or.inr (Or.inl rfl))
  by_cases hzN:z=N
  · subst z
    have hx:a≤x:=by
      apply (mul_le_mul_iff_right₀ hN).1
      nlinarith only [hp.2.1]
    have hy:b≤y:=by
      apply (mul_le_mul_iff_right₀ hN).1
      nlinarith only [hp.2.2.1]
    have hxy:x+y≤a+b:=by
      apply (mul_le_mul_iff_right₀ hN).1
      nlinarith only [hp.2.2.2]
    exact Or.inr (Or.inr (Or.inr (by congr 1 <;> omega)))
  obtain ⟨ha,hb,hc⟩:=hn z (by omega) (by omega)
  exfalso
  apply hi
  change 0<z ∧ 0<N*x-a*z ∧ 0<N*y-b*z ∧ 0<N-(N*x-a*z)-(N*y-b*z)-z
  refine ⟨by omega,?_,?_,?_⟩
  · by_contra h
    have he:N*x=a*z:=by linarith only [h,hp.2.1]
    exact ha (by rw [←he,Int.mul_emod_right])
  · by_contra h
    have he:N*y=b*z:=by linarith only [h,hp.2.2.1]
    exact hb (by rw [←he,Int.mul_emod_right])
  · by_contra h
    have he:(a+b-1)*z=N*(x+y-1):=by nlinarith only [h,hp.2.2.2]
    exact hc (by rw [he,Int.mul_emod_right])

def edgeMatrix (N a b:ℤ):Matrix (Fin 3) (Fin 3) ℤ:=
  !![1,0,a;0,1,b;0,0,N]

theorem edge_determinant (N a b:ℤ):(edgeMatrix N a b).det=N:=by
  rw [Matrix.det_fin_three]
  simp [edgeMatrix]

/-- Literal Duong extremal tetrahedron: clean frontier, exactly k strict
    interior lattice points, and normalized edge determinant 12k+8. -/
theorem duong_actual_extremizer (k:ℕ):
    let N:ℤ:=12*(k:ℤ)+8
    let a:ℤ:=2*(k:ℤ)+1
    let b:ℤ:=4*(k:ℤ)+3
    (∀ p:Reznick.Point,Reznick.embed p∈frontier (Reznick.tetrahedron N a b)→
      Reznick.embed p∈Set.range (Reznick.vertex N a b)) ∧
    Nat.card {p:Reznick.Point // Reznick.embed p∈interior (Reznick.tetrahedron N a b)}=k ∧
    (edgeMatrix N a b).det=12*(k:ℤ)+8:=by
  dsimp only
  refine ⟨Reznick.actual_frontier_clean _ _ _ (by omega)
    (nonzeroResidues_clean _ _ _ (by omega) (duong_extremizer_nonzero k)),duong_actual_interior_number k,edge_determinant _ _ _⟩

end Duong

#print axioms Duong.small_positive_residue
#print axioms Duong.familyI_height
#print axioms Duong.familyII_height
#print axioms Duong.third_residue_nonzero
#print axioms Duong.neg_residue
#print axioms Duong.half_shift_mod
#print axioms Duong.familyIII_even_height
#print axioms Duong.familyIII_odd_height
#print axioms Duong.familyIII_height
#print axioms Duong.mem_heightSet
#print axioms Duong.familyI_set
#print axioms Duong.familyII_set
#print axioms Duong.familyI_count
#print axioms Duong.familyII_count
#print axioms Duong.familyI_bound_strict
#print axioms Duong.familyII_bound_strict
#print axioms Duong.familyIII_set_4
#print axioms Duong.familyIII_set_8
#print axioms Duong.familyIII_count_4
#print axioms Duong.familyIII_count_8
#print axioms Duong.familyIII_exact_bound
#print axioms Duong.actual_interior_coords
#print axioms Duong.signed_height_iff
#print axioms Duong.actual_interior_count
#print axioms Duong.mod_mul_right
#print axioms Duong.mod_mul_left
#print axioms Duong.unit_mod_inverse
#print axioms Duong.unit_mod_range
#print axioms Duong.scaled_height
#print axioms Duong.heightCount_unit_scale
#print axioms Duong.divisible_even
#print axioms Duong.familyIII_nonzero
#print axioms Duong.mod_coeff_eq
#print axioms Duong.duong_extremizer_coefficients
#print axioms Duong.duong_extremizer_height_count
#print axioms Duong.duong_extremizer_nonzero
#print axioms Duong.duong_actual_interior_number
#print axioms Duong.nonzeroResidues_clean
#print axioms Duong.edge_determinant
#print axioms Duong.duong_actual_extremizer
