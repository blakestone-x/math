import Lee.Global
namespace Lee
open scoped BigOperators
noncomputable section
open Classical
set_option linter.unusedSimpArgs false
set_option linter.unusedVariables false
set_option linter.unusedTactic false
set_option linter.unnecessarySeqFocus false

def common (r b : ℕ) : Finset Cell :=
  ((Finset.range (2*r)) ×ˢ (Finset.range (2*b))).filter
    (fun a => a.2 < if a.1<r then 2*b else b)

def young (r b h : ℕ) : Finset Cell :=
  ((Finset.range (2*r)) ×ˢ (Finset.range (2*b))).filter
    (fun a => a.2 < cap r b h a.1)

def cornerC (r b : ℕ) : Cell := (r-1,2*b-1)
def cornerD (r b : ℕ) : Cell := (2*r-1,b-1)

theorem common_C (r b : ℕ) (hr : 2≤r) (hb : 3*r≤b) :
    cornerC r b ∈ common r b := by
  simp [common,cornerC,show r-1<r by omega]
  omega

theorem common_D (r b : ℕ) (hr : 2≤r) (hb : 3*r≤b) :
    cornerD r b ∈ common r b := by
  simp [common,cornerD,show ¬2*r-1<r by omega]
  omega

theorem young_P (r b : ℕ) (hr : 2≤r) (hb : 3*r≤b) :
    young r b 0 = (common r b).erase (cornerC r b) := by
  ext a
  rcases a with ⟨i,j⟩
  simp only [young,common,cornerC,Finset.mem_filter,Finset.mem_erase,Finset.mem_product,Finset.mem_range,ne_eq,Prod.mk.injEq,Prod.fst,Prod.snd,cap]
  split_ifs <;> omega

theorem young_Q (r b : ℕ) (hr : 2≤r) (hb : 3*r≤b) :
    young r b 1 = (common r b).erase (cornerD r b) := by
  ext a
  rcases a with ⟨i,j⟩
  simp only [young,common,cornerD,Finset.mem_filter,Finset.mem_erase,Finset.mem_product,Finset.mem_range,ne_eq,Prod.mk.injEq,Prod.fst,Prod.snd,cap]
  split_ifs <;> omega

theorem incompar_C (r b : ℕ) (hr : 2≤r) (hb : 3*r≤b) (a : Cell) :
    a ∈ incomparableSet (common r b) (cornerC r b) ↔
      r≤a.1 ∧ a.1<2*r ∧ a.2<b := by
  rcases a with ⟨i,j⟩
  simp only [incomparableSet,common,cornerC,coordLE,Finset.mem_filter,Finset.mem_product,Finset.mem_range,Prod.fst,Prod.snd]
  split_ifs <;> omega

theorem incompar_D (r b : ℕ) (hr : 2≤r) (hb : 3*r≤b) (a : Cell) :
    a ∈ incomparableSet (common r b) (cornerD r b) ↔
      a.1<r ∧ b≤a.2 ∧ a.2<2*b := by
  rcases a with ⟨i,j⟩
  simp only [incomparableSet,common,cornerD,coordLE,Finset.mem_filter,Finset.mem_product,Finset.mem_range,Prod.fst,Prod.snd]
  split_ifs <;> omega

def down (r b : ℕ) (a : Cell) : Cell := (a.1+r,a.2-b)
def up (r b : ℕ) (a : Cell) : Cell := (a.1-r,a.2+b)

theorem global_equal {R : Type*} [CommRing R] (r b : ℕ) (hr : 2≤r) (hb : 3*r≤b) (q : R) :
    globalPoly (young r b 0) q = globalPoly (young r b 1) q := by
  have he : globalPoly (incomparableSet (common r b) (cornerD r b)) q =
      globalPoly (incomparableSet (common r b) (cornerC r b)) q := by
    apply globalPoly_transport _ _ (down r b) (up r b)
    · intro a ha
      rw [incompar_D _ _ hr hb] at ha
      rw [incompar_C _ _ hr hb]
      unfold down
      simp only [Prod.fst,Prod.snd]
      omega
    · intro a ha
      rw [incompar_C _ _ hr hb] at ha
      rw [incompar_D _ _ hr hb]
      unfold up
      simp only [Prod.fst,Prod.snd]
      omega
    · intro a ha
      rw [incompar_D _ _ hr hb] at ha
      rcases a with ⟨i,j⟩
      simp only [up,down,Prod.fst,Prod.snd,Prod.mk.injEq]
      congr <;> omega
    · intro a ha
      rw [incompar_C _ _ hr hb] at ha
      rcases a with ⟨i,j⟩
      simp only [up,down,Prod.fst,Prod.snd,Prod.mk.injEq]
      congr <;> omega
    · intro a ha z hz
      rw [incompar_D _ _ hr hb] at ha hz
      unfold coordLE down
      simp only [Prod.fst,Prod.snd]
      omega
  rw [young_P _ _ hr hb,young_Q _ _ hr hb]
  have hC := global_delete (common r b) (cornerC r b) (common_C _ _ hr hb) q
  have hD := global_delete (common r b) (cornerD r b) (common_D _ _ hr hb) q
  rw [he] at hD
  exact add_right_cancel (hC.symm.trans hD)

theorem young_mem (r b h : ℕ) (a : Cell) (hr : 2≤r) (hb : 3*r≤b) :
    a∈young r b h ↔ inShape (2*r) (cap r b h) a := by
  rcases a with ⟨i,j⟩
  simp only [young,inShape,Finset.mem_filter,Finset.mem_product,Finset.mem_range,Prod.fst,Prod.snd]
  unfold cap
  split_ifs <;> omega

end
#print axioms Lee.common_C
#print axioms Lee.common_D
#print axioms Lee.young_P
#print axioms Lee.young_Q
#print axioms Lee.incompar_C
#print axioms Lee.incompar_D
#print axioms Lee.global_equal
#print axioms Lee.young_mem

end Lee
