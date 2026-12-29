import ThreeCopy
namespace Jain
open Matrix
open scoped Kronecker
variable {I A:Type*} [Fintype I] [DecidableEq I] [Fintype A] [DecidableEq A]
abbrev Split (I A:Type*) := I ⊕ (I ⊕ (I ⊕ A))
def splitEquiv : Split I A ≃ Full I A where
  toFun
  | .inl i=>.inl (0,i)
  | .inr (.inl i)=>.inl (1,i)
  | .inr (.inr (.inl i))=>.inl (2,i)
  | .inr (.inr (.inr a))=>.inr a
  invFun
  | .inl (k,i)=>if k=0 then .inl i else if k=1 then .inr (.inl i) else .inr (.inr (.inl i))
  | .inr a=>.inr (.inr (.inr a))
  left_inv x:=by
    rcases x with i|i|i|a <;> simp
  right_inv x:=by
    rcases x with ⟨k,i⟩|a
    · fin_cases k <;> simp
    · rfl

def remainder {R:Type*} [Semiring R] (T:Matrix I I R) (B:Matrix I A R) (C:Matrix A I R) (D:Matrix A A R) : Matrix (I⊕A) (I⊕A) R :=
  fromBlocks T B (3 • C) D

def diagFactors (T E:Matrix I I ℚ) (B:Matrix I A ℚ) (C:Matrix A I ℚ) (D:Matrix A A ℚ) : Matrix (Split I A) (Split I A) ℚ :=
  fromBlocks (T+E+E) 0 0 (fromBlocks T 0 0 (remainder T B C D))

omit [Fintype I] [DecidableEq I] [Fintype A] [DecidableEq A] in theorem block_reindex (T E:Matrix I I ℚ) (B:Matrix I A ℚ) (C:Matrix A I ℚ) (D:Matrix A A ℚ) :
    reindex splitEquiv splitEquiv (diagFactors T E B C D)=blockQ T E B C D := by
  ext x y
  obtain ⟨x,rfl⟩:=splitEquiv.surjective x
  obtain ⟨y,rfl⟩:=splitEquiv.surjective y
  simp only [reindex_apply]
  rcases x with x|x|x|x <;> rcases y with y|y|y|y <;>
    simp [splitEquiv,diagFactors,blockQ,remainder,targetPath,targetB,targetC,diag3];
    ring

theorem three_copy_factorization (T E:Matrix I I ℚ) (B:Matrix I A ℚ) (C:Matrix A I ℚ) (D:Matrix A A ℚ) :
    (cofactorQ T E B C D).det=(T+E+E).det*T.det*(remainder T B C D).det := by
  rw [det_equal,←block_reindex,det_reindex_self]
  simp [diagFactors,det_fromBlocks_zero₂₁,mul_assoc]

def intCofactor (T E:Matrix I I ℤ) (B:Matrix I A ℤ) (C:Matrix A I ℤ) (D:Matrix A A ℤ) : Matrix (Full I A) (Full I A) ℤ :=
  fromBlocks ((1:Matrix (Fin 3) (Fin 3) ℤ)⊗ₖT+(fun i j=>if i=2 ∨ j=2 then 0 else if i=j then 1 else -1)⊗ₖE)
    (fun x a=>B x.2 a) (fun a x=>C a x.2) D

omit [Fintype I] [DecidableEq I] [Fintype A] [DecidableEq A] in theorem cast_intCofactor (T E:Matrix I I ℤ) (B:Matrix I A ℤ) (C:Matrix A I ℤ) (D:Matrix A A ℤ) :
    (intCofactor T E B C D).map (Int.castRingHom ℚ) =
      cofactorQ (T.map (Int.castRingHom ℚ)) (E.map (Int.castRingHom ℚ)) (B.map (Int.castRingHom ℚ))
        (C.map (Int.castRingHom ℚ)) (D.map (Int.castRingHom ℚ)) := by
  ext x y; rcases x with ⟨a,i⟩|a <;> rcases y with ⟨b,j⟩|b <;>
  simp [intCofactor,cofactorQ,pathBlock,repeatB,repeatC,lap3,one_apply]

omit [Fintype I] [DecidableEq I] [Fintype A] [DecidableEq A] in theorem cast_remainder (T:Matrix I I ℤ) (B:Matrix I A ℤ) (C:Matrix A I ℤ) (D:Matrix A A ℤ) :
    (remainder T B C D).map (Int.castRingHom ℚ) =
      remainder (T.map (Int.castRingHom ℚ)) (B.map (Int.castRingHom ℚ))
        (C.map (Int.castRingHom ℚ)) (D.map (Int.castRingHom ℚ)) := by
  ext x y; cases x <;> cases y <;> simp [remainder]

theorem int_three_copy_factorization (T E:Matrix I I ℤ) (B:Matrix I A ℤ) (C:Matrix A I ℤ) (D:Matrix A A ℤ) :
    (intCofactor T E B C D).det=(T+E+E).det*T.det*(remainder T B C D).det := by
  have h:=three_copy_factorization (T.map (Int.castRingHom ℚ)) (E.map (Int.castRingHom ℚ))
    (B.map (Int.castRingHom ℚ)) (C.map (Int.castRingHom ℚ)) (D.map (Int.castRingHom ℚ))
  rw [←cast_intCofactor,←cast_remainder] at h
  have he : (T+E+E).map (Int.castRingHom ℚ)=T.map (Int.castRingHom ℚ)+E.map (Int.castRingHom ℚ)+E.map (Int.castRingHom ℚ) := by
    ext i j; simp
  rw [←he] at h
  change ((intCofactor T E B C D).map fun x=> (x:ℚ)).det = ((T+E+E).map fun x=>(x:ℚ)).det*(T.map fun x=>(x:ℚ)).det*((remainder T B C D).map fun x=>(x:ℚ)).det at h
  rw [←Int.cast_det,←Int.cast_det,←Int.cast_det,←Int.cast_det] at h
  change ((intCofactor T E B C D).det:ℚ)=((T+E+E).det:ℚ)*(T.det:ℚ)*((remainder T B C D).det:ℚ) at h
  exact_mod_cast h

end Jain

#print axioms Jain.Split
#print axioms Jain.splitEquiv
#print axioms Jain.remainder
#print axioms Jain.diagFactors
#print axioms Jain.block_reindex
#print axioms Jain.three_copy_factorization
#print axioms Jain.intCofactor
#print axioms Jain.cast_intCofactor
#print axioms Jain.cast_remainder
#print axioms Jain.int_three_copy_factorization
