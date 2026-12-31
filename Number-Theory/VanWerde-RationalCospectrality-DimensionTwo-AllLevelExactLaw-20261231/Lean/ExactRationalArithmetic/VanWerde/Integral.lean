import VanWerde.Arithmetic
set_option linter.unnecessarySeqFocus false
namespace VanWerde
open scoped Matrix

def NumRe (a b c R S : ℤ) : ℤ := (R^2-S^2)*(a-c)+2*R*S*(2*b)
def NumIm (a b c R S : ℤ) : ℤ := (R^2-S^2)*(2*b)-2*R*S*(a-c)

theorem clear_num (a b c R S L : ℤ) (hL : L≠0) :
    (L:ℚ)^2*Xreal a b c ((R:ℚ)/L) ((S:ℚ)/L) = NumRe a b c R S ∧
    (L:ℚ)^2*Ximag a b c ((R:ℚ)/L) ((S:ℚ)/L) = NumIm a b c R S := by
  have hq : (L:ℚ)≠0 := by exact_mod_cast hL
  simp only [Xreal,Ximag,NumRe,NumIm,Int.cast_add,Int.cast_sub,Int.cast_mul,Int.cast_pow,Int.cast_ofNat]
  constructor <;> field_simp <;> try ring

theorem conjugate_parity (a b c R S L x y : ℤ) (norm : R^2+S^2=L^2)
    (hL : L%2=1) (hx : L^2*x=NumRe a b c R S) (hy : L^2*y=NumIm a b c R S) :
    x%2=(a+c)%2 ∧ y%2=0 := by
  obtain ⟨hc,hs,hl⟩ := normalized_parities R S L norm hL
  have hx' : (L^2*x)%2=(NumRe a b c R S)%2 := congrArg (fun t : ℤ => t%2) hx
  have hy' : (L^2*y)%2=(NumIm a b c R S)%2 := congrArg (fun t : ℤ => t%2) hy
  unfold NumRe at hx'
  unfold NumIm at hy'
  rw [Int.mul_emod,hl,one_mul,Int.emod_emod,Int.add_emod,Int.mul_emod,hc,one_mul,
    Int.emod_emod,Int.mul_emod,hs,zero_mul] at hx'
  rw [Int.mul_emod,hl,one_mul,Int.emod_emod,Int.sub_emod,Int.mul_emod,hc,one_mul,
    Int.emod_emod, show (2*b)%2=0 by omega, show (2*R*S*(a-c))%2=0 by
      rw [show 2*R*S*(a-c)=2*(R*S*(a-c)) by ring]; omega] at hy'
  omega

def IntegralMat (A : Matrix (Fin 2) (Fin 2) ℚ) : Prop :=
  ∃ B : Matrix (Fin 2) (Fin 2) ℤ, ∀ i j, A i j = (B i j : ℚ)

theorem actual_integrality_iff (a b c R S L : ℤ) (hn : R^2+S^2=L^2)
    (hp : Primitive R S L) (hL : L≠0) :
  IntegralMat ((Rot ((R:ℚ)/L) ((S:ℚ)/L))ᵀ * Sym a b c * Rot ((R:ℚ)/L) ((S:ℚ)/L)) ↔
    (L^2 ∣ NumRe a b c R S) ∧ (L^2 ∣ NumIm a b c R S) := by
  have hq : (L:ℚ)≠0 := by exact_mod_cast hL
  have hn' : (R:ℚ)^2+(S:ℚ)^2=(L:ℚ)^2 := by exact_mod_cast hn
  have hrot : ((R:ℚ)/L)^2+((S:ℚ)/L)^2=1 := by
    field_simp
    nlinarith
  rw [conjugation _ _ _ _ _ hrot]
  obtain ⟨hr,hi⟩ := clear_num a b c R S L hL
  constructor
  · rintro ⟨B,hB⟩
    let x : ℤ := B 0 0 - B 1 1
    let y : ℤ := 2*B 0 1
    have hb0 := hB 0 0
    have hb1 := hB 1 1
    have hb2 := hB 0 1
    simp [Sym] at hb0 hb1 hb2
    have hx : Xreal a b c ((R:ℚ)/L) ((S:ℚ)/L) = (x:ℚ) := by
      simp [x]
      linarith
    have hy : Ximag a b c ((R:ℚ)/L) ((S:ℚ)/L) = (y:ℚ) := by
      simp [y]
      linarith
    rw [hx] at hr
    rw [hy] at hi
    exact ⟨⟨x,by exact_mod_cast hr.symm⟩,⟨y,by exact_mod_cast hi.symm⟩⟩
  · rintro ⟨⟨x,hx⟩,⟨y,hy⟩⟩
    have hx' : Xreal a b c ((R:ℚ)/L) ((S:ℚ)/L) = (x:ℚ) := by
      have h : (NumRe a b c R S:ℚ)=(L:ℚ)^2*(x:ℚ) := by exact_mod_cast hx
      exact mul_left_cancel₀ (pow_ne_zero 2 hq) (hr.trans h)
    have hy' : Ximag a b c ((R:ℚ)/L) ((S:ℚ)/L) = (y:ℚ) := by
      have h : (NumIm a b c R S:ℚ)=(L:ℚ)^2*(y:ℚ) := by exact_mod_cast hy
      exact mul_left_cancel₀ (pow_ne_zero 2 hq) (hi.trans h)
    rw [hx',hy']
    obtain ⟨px,py⟩ := conjugate_parity a b c R S L x y hn (primitive_odd R S L hn hp) hx.symm hy.symm
    let A : ℤ := (a+c+x)/2
    let C : ℤ := (a+c-x)/2
    let B : ℤ := y/2
    have hA : 2*A=a+c+x := by dsimp [A]; omega
    have hC : 2*C=a+c-x := by dsimp [C]; omega
    have hB : 2*B=y := by dsimp [B]; omega
    have hA' : (2:ℚ)*A=a+c+x := by exact_mod_cast hA
    have hC' : (2:ℚ)*C=a+c-x := by exact_mod_cast hC
    have hB' : (2:ℚ)*B=y := by exact_mod_cast hB
    refine ⟨!![A,B;B,C],?_⟩
    intro i j
    fin_cases i <;> fin_cases j <;> simp [Sym] <;> linarith
end VanWerde

#print axioms VanWerde.clear_num
#print axioms VanWerde.conjugate_parity
#print axioms VanWerde.actual_integrality_iff
