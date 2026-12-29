import Local
namespace Frasser
universe u
variable {V : Type u} (G : SimpleGraph V)

noncomputable def reverseLength (n : ℕ) (a b : V) :
    {p : G.Walk a b // p.length=n} ≃ {p : G.Walk b a // p.length=n} where
  toFun := fun p => ⟨p.val.reverse,by simpa using p.property⟩
  invFun := fun p => ⟨p.val.reverse,by simpa using p.property⟩
  left_inv := by intro p; apply Subtype.ext; simp
  right_inv := by intro p; apply Subtype.ext; simp

noncomputable def reverseWalks (n : ℕ) (a b : V) : Walks G n a b ≃ Walks G n b a :=
  (lengthWalkEquiv G n a b).trans ((reverseLength G n a b).trans (lengthWalkEquiv G n b a).symm)

theorem walks_card_symm [Fintype V] [DecidableEq V] [DecidableRel G.Adj] (n : ℕ) (a b : V) :
    Fintype.card (Walks G n a b) = Fintype.card (Walks G n b a) :=
  Fintype.card_congr (reverseWalks G n a b)

def Geodesics (a b : V) := {p : G.Walk a b // p.length=G.dist a b ∧ p.IsPath}

noncomputable def geodesicEquiv (a b : V) : Walks G (G.dist a b) a b ≃ Geodesics G a b := by
  classical
  refine (lengthWalkEquiv G (G.dist a b) a b).trans ?_
  exact {
    toFun := fun p => ⟨p.val,p.property,p.val.isPath_of_length_eq_dist p.property⟩
    invFun := fun p => ⟨p.val,p.property.1⟩
    left_inv := fun p => rfl
    right_inv := fun p => rfl }

theorem geodesic_card [Fintype V] [DecidableEq V] [DecidableRel G.Adj] (a b : V) :
    Nat.card (Geodesics G a b) = Fintype.card (Walks G (G.dist a b) a b) := by
  rw [Nat.card_congr (geodesicEquiv G a b).symm,Nat.card_eq_fintype_card]

theorem window_local_geodesics (a : Fin 5) (k : Fin 9) (b : Fin 5) :
    win.dist (source a) (target k b)=localDist a k b ∧
    0<Nat.card (Geodesics win (source a) (target k b)) ∧
    Nat.card (Geodesics win (source a) (target k b))≤3 := by
  obtain ⟨hd,hpos,hmax⟩ := local_exact a k b
  have hd' : win.dist (source a) (target k b)=localDist a k b := win.dist_comm.trans hd
  refine ⟨hd',?_⟩
  rw [geodesic_card,hd',walks_card_symm]
  exact ⟨hpos,hmax⟩

theorem window_strict_witness :
    win.dist (source 1) (target 6 2)=5 ∧ Nat.card (Geodesics win (source 1) (target 6 2))=3 := by
  obtain ⟨hd,hcount⟩ := witness_exact
  have hd' : win.dist (source 1) (target 6 2)=5 := win.dist_comm.trans hd
  refine ⟨hd',?_⟩
  rw [geodesic_card,hd',walks_card_symm,hcount]

def maxDistance (k : Fin 9) : ℕ := [7,6,5,4,2,4,5,6,7][k.val]?.getD 0
def maxCount (k : Fin 9) : ℕ := [1,2,3,2,1,2,3,2,1][k.val]?.getD 0

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem local_max_cert : ∀ a : Fin 5, ∀ k : Fin 9, ∀ b : Fin 5,
    localDist a k b≤maxDistance k ∧ cert a (localDist a k b) (target k b)≤maxCount k := by
  intro a
  fin_cases a <;> decide

theorem window_table_upper (a : Fin 5) (k : Fin 9) (b : Fin 5) :
    win.dist (source a) (target k b)≤maxDistance k ∧
    Nat.card (Geodesics win (source a) (target k b))≤maxCount k := by
  have hd := (window_local_geodesics a k b).1
  rw [hd,geodesic_card,hd,walks_card_symm,←cert_correct a (local_cert_checked a k b).1]
  exact local_max_cert a k b

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem local_max_attained : ∀ k : Fin 9,
    (∃ a b : Fin 5, localDist a k b=maxDistance k) ∧
    (∃ a b : Fin 5, cert a (localDist a k b) (target k b)=maxCount k) := by
  intro k
  fin_cases k <;> decide

theorem window_table_attained (k : Fin 9) :
    (∃ a b : Fin 5, win.dist (source a) (target k b)=maxDistance k) ∧
    (∃ a b : Fin 5, Nat.card (Geodesics win (source a) (target k b))=maxCount k) := by
  obtain ⟨⟨a,b,hd⟩,⟨c,d,hc⟩⟩ := local_max_attained k
  refine ⟨⟨a,b,(window_local_geodesics a k b).1.trans hd⟩,⟨c,d,?_⟩⟩
  rw [geodesic_card,(window_local_geodesics c k d).1,walks_card_symm,
    ←cert_correct c (local_cert_checked c k d).1,hc]

end Frasser

#print axioms Frasser.walks_card_symm
#print axioms Frasser.geodesic_card
#print axioms Frasser.window_local_geodesics
#print axioms Frasser.window_strict_witness
#print axioms Frasser.local_max_cert
#print axioms Frasser.window_table_upper
#print axioms Frasser.local_max_attained
#print axioms Frasser.window_table_attained
