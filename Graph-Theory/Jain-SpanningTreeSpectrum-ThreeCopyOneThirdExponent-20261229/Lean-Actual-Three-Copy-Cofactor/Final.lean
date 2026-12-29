import Realization
namespace Jain
open Matrix
variable {n:ℕ}

def wordFactors (w:P n→ℕ):ℤ×ℤ :=
  (K (n+1) (fun i=>(w i:ℤ))+2*K n (tail (fun i=>(w i:ℤ))),K (n+1) (fun i=>(w i:ℤ)))

theorem factor_order (w:P n→ℕ) (hw:∀ i,2≤w i) :
    0<(wordFactors w).2 ∧ (wordFactors w).2<(wordFactors w).1 := by
  have h:=K_strict n (fun i=>(w i:ℤ)) (fun i=>by change (2:ℤ)≤(w i:ℤ); exact_mod_cast hw i)
  unfold wordFactors
  dsimp
  omega

theorem word_factors_injective (w v:P n→ℕ) (hw:∀ i,2≤w i) (hv:∀ i,2≤v i)
    (he:wordFactors w=wordFactors v):w=v := by
  have h1:=congrArg Prod.snd he
  have h2:=congrArg Prod.fst he
  have h:=factor_pair_recovers n (fun i=>(w i:ℤ)) (fun i=>(v i:ℤ)) (fun i=>by change (2:ℤ)≤(w i:ℤ); exact_mod_cast hw i)
    (fun i=>by change (2:ℤ)≤(v i:ℤ); exact_mod_cast hv i) h1 h2
  funext i
  exact_mod_cast congrFun h i

theorem vertex_count (n r:ℕ) : Fintype.card (Vertex n (Fin r))=3*(n+1)+(r+1) := by
  simp [Vertex,Full,P]
  omega

theorem actual_three_copy_continuants (w:P n→ℕ) (r:ℕ) (hn:0<n)
    (hw:∀ i,2≤w i ∧ w i≤r+2) :
    (threeGraph (rootAttach w) (anchorAttach w r)).Connected ∧
    Fintype.card (Vertex n (Fin r))=3*(n+1)+(r+1) ∧
    0<(wordFactors w).2 ∧ (wordFactors w).2<(wordFactors w).1 ∧
    ((wordFactors w).1*(wordFactors w).2) ∣
      (reduced (rootAttach w) (anchorAttach w r)).det := by
  have hr:=literal_realization w r hn hw
  have hf:=factor_order w (fun i=>(hw i).1)
  exact ⟨hr.1,vertex_count n r,hf.1,hf.2,hr.2⟩

end Jain

#print axioms Jain.wordFactors
#print axioms Jain.factor_order
#print axioms Jain.word_factors_injective
#print axioms Jain.vertex_count
#print axioms Jain.actual_three_copy_continuants
