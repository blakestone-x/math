import ArslanCert
namespace ArslanCert
open ArslanDualRows
def encodeWord (w : Fin 8→Bool) : ℕ :=
  (if w 1 then 64 else 0)+(if w 2 then 32 else 0)+(if w 3 then 16 else 0)+
  (if w 4 then 8 else 0)+(if w 5 then 4 else 0)+(if w 6 then 2 else 0)+(if w 7 then 1 else 0)

def jMask (i : Fin 35) : ℕ :=
  ([15, 23, 27, 29, 30, 39, 43, 45, 46, 51, 53, 54, 57, 58, 60, 71, 75, 77, 78, 83, 85, 86, 89, 90, 92, 99, 101, 102, 105, 106, 108, 113, 114, 116, 120]).getD i.val 0

instance (w : Fin 8→Bool) : Decidable (FirstZero w) := by unfold FirstZero; infer_instance
instance (w : Fin 8→Bool) : Decidable (ArslanDualRows.Balanced w) := by unfold ArslanDualRows.Balanced; infer_instance

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
theorem encode_bound : ∀ w : Fin 8→Bool, encodeWord w<128 := by decide

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
theorem word_encode : ∀ w : Fin 8→Bool, FirstZero w → word (encodeWord w)=w := by decide

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
theorem jMask_complete : ∀ i : Fin 128, Balanced (word i.val) → ∃ j : Fin 35, jMask j=i.val := by decide

theorem l_cover (w : Fin 8→Bool) (h : FirstZero w) : ∃ i : Fin 128, word i.val=w :=
  ⟨⟨encodeWord w,encode_bound w⟩,word_encode w h⟩

theorem j_cover (w : Fin 8→Bool) (h : FirstZero w) (hb : Balanced w) :
    ∃ i : Fin 35, word (jMask i)=w := by
  rcases l_cover w h with ⟨i,he⟩
  have hh : Balanced (word i.val) := by rw [he]; exact hb
  rcases jMask_complete i hh with ⟨j,hj⟩
  exact ⟨j,by rw [hj,he]⟩

end ArslanCert

#print axioms ArslanCert.encode_bound
#print axioms ArslanCert.word_encode
#print axioms ArslanCert.jMask_complete
#print axioms ArslanCert.l_cover
#print axioms ArslanCert.j_cover
