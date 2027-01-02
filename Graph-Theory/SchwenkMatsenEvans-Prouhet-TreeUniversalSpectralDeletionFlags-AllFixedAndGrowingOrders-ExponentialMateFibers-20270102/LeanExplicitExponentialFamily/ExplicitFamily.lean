import IsoHistogram

namespace TreeGraphBridge
open TreeProfile TreeAllocation TreeFirstLevel TreeNormalized Matrix Finset Relation
open scoped BigOperators
noncomputable section
attribute [local instance] Classical.propDecidable

theorem GraphProfileEq.symm {L V W:Type*} [Fintype L] [Fintype V] [Fintype W] {M:ℕ}
    {g:RootedGraph V} {h:RootedGraph W} (he:GraphProfileEq L M g h) : GraphProfileEq L M h g :=
  fun J hJ z=>(he J hJ z).symm

theorem GraphProfileEq.trans {L U V W:Type*} [Fintype L] [Fintype U] [Fintype V] [Fintype W] {M:ℕ}
    {g:RootedGraph U} {h:RootedGraph V} {q:RootedGraph W}
    (he:GraphProfileEq L M g h) (hf:GraphProfileEq L M h q) : GraphProfileEq L M g q :=
  fun J hJ z=>(he J hJ z).trans (hf J hJ z)

abbrev LimbVertex (M:ℕ) := fullVertexType (Vertex L0) M true

def parityOrderEquiv (M:ℕ) (hM:0<M) : LimbVertex M ≃ fullVertexType (Vertex L0) M false :=
  Fintype.equivOfCardEq ((actual_two_level_order M hM true).trans (actual_two_level_order M hM false).symm)

def limbGraph (M:ℕ) (hM:0<M) (b:Bool) : RootedGraph (LimbVertex M) :=
  if b then parityGraph M true else pullGraph (parityOrderEquiv M hM) (parityGraph M false)

theorem limb_spec (M:ℕ) (hM:0<M) (b:Bool) : RootTreeSpec (limbGraph M hM b) := by
  cases b
  · change RootTreeSpec (pullGraph (parityOrderEquiv M hM) (parityGraph M false))
    refine ⟨pullWellFormed _ (parityGraph_wellFormed M false),pull_connected _ (parityGraph_connected M false),?_⟩
    rw [darts_pull,Fintype.card_congr (parityOrderEquiv M hM)]
    exact darts_parity M false
  · exact parityGraph_spec _ _

theorem limb_sameProfile (L:Type*) [Fintype L] (M:ℕ) (hM:0<M) (b c:Bool) :
    GraphProfileEq L M (limbGraph M hM b) (limbGraph M hM c) := by
  have he:=graphProfileEq_iso L (pullGraphIso (parityOrderEquiv M hM) (parityGraph M false)) M
  have hp:=parityGraphProfileEq L M
  cases b <;> cases c
  · exact graphProfileEq_refl L M _
  · exact he.trans hp.symm
  · exact hp.trans he.symm
  · exact graphProfileEq_refl L M _

theorem limb_type_true (M:ℕ) (hM:0<M) (b:Bool) :
    Nonempty (RootGraphIso (limbGraph M hM b) (limbGraph M hM true)) ↔ b=true := by
  cases b
  · constructor
    · rintro ⟨E⟩
      exact False.elim (parity_rooted_noniso M ⟨E.symm.trans (pullGraphIso (parityOrderEquiv M hM) (parityGraph M false))⟩)
    · intro hh; cases hh
  · exact iff_of_true ⟨RootGraphIso.refl _⟩ rfl

def mateVertex (M:ℕ) : ℕ→Type
  | 0=>graftVertex (LimbVertex M) (fun _=>LimbVertex M) 0
  | n+1=>graftVertex (LimbVertex M) (fun _=>mateVertex M n) 1

instance mateFintype (M:ℕ) (n:ℕ) : Fintype (mateVertex M n) := by
  induction n with
  | zero=>exact inferInstanceAs (Fintype (graftVertex (LimbVertex M) (fun _=>LimbVertex M) 0))
  | succ n ih=>
    letI := ih
    exact inferInstanceAs (Fintype (graftVertex (LimbVertex M) (fun _=>mateVertex M n) 1))

def mateGraph (M:ℕ) (hM:0<M) : ∀n,(Fin n→Bool)→RootedGraph (mateVertex M n)
  | 0,_=>graftGraph (limbGraph M hM true) (fun _=>limbGraph M hM true) 0
  | n+1,b=>graftGraph (limbGraph M hM (b 0))
      (fun _=>mateGraph M hM n (fun i=>b i.succ)) 1

theorem mateVertex_card (M n:ℕ) :
    Fintype.card (mateVertex M n)=(n+1)*(1+Fintype.card (LimbVertex M)) := by
  induction n with
  | zero=>
    change Fintype.card (graftVertex (LimbVertex M) (fun _=>LimbVertex M) 0)=_
    rw [graftVertex_card]
    simp
  | succ n ih=>
    change Fintype.card (graftVertex (LimbVertex M) (fun _=>mateVertex M n) 1)=_
    rw [graftVertex_card,Finset.sum_range_one,ih]
    ring

theorem mateVertex_larger (M n:ℕ) : Fintype.card (LimbVertex M)<Fintype.card (mateVertex M n) := by
  rw [mateVertex_card,Nat.add_mul,one_mul]
  omega

theorem mateGraph_spec (M:ℕ) (hM:0<M) (n:ℕ) (b:Fin n→Bool) :
    RootTreeSpec (mateGraph M hM n b) := by
  induction n with
  | zero=>exact graft_spec _ _ _ (limb_spec _ _ _) (fun _=>limb_spec _ _ _)
  | succ n ih=>exact graft_spec _ _ _ (limb_spec _ _ _) (fun _=>ih _)

theorem mateGraph_sameProfile (L:Type*) [Fintype L] (M:ℕ) (hM:0<M) (n:ℕ) (b c:Fin n→Bool) :
    GraphProfileEq L M (mateGraph M hM n b) (mateGraph M hM n c) := by
  induction n with
  | zero=>exact graphProfileEq_refl L M _
  | succ n ih=>
    change GraphProfileEq L M
      (forestRooted (graftChildren (limbGraph M hM (b 0)) (fun _=>mateGraph M hM n (fun i=>b i.succ))) 2)
      (forestRooted (graftChildren (limbGraph M hM (c 0)) (fun _=>mateGraph M hM n (fun i=>c i.succ))) 2)
    apply graphForest_preserves
    intro i hi
    cases i
    · exact limb_sameProfile L M hM _ _
    · exact ih _ _

theorem mate_limb_noniso (M:ℕ) (hM:0<M) (n:ℕ) (b:Fin n→Bool) (c:Bool) :
    ¬Nonempty (RootGraphIso (mateGraph M hM n b) (limbGraph M hM c)) := by
  rintro ⟨E⟩
  exact (Nat.ne_of_gt (mateVertex_larger M n)) (rootIso_size E)

theorem mate_root_iso_injective (M:ℕ) (hM:0<M) (n:ℕ) (b c:Fin n→Bool)
    (E:RootGraphIso (mateGraph M hM n b) (mateGraph M hM n c)) : b=c := by
  induction n with
  | zero=>funext i; exact Fin.elim0 i
  | succ n ih=>
    let B:=fun i:Fin n=>b i.succ
    let C:=fun i:Fin n=>c i.succ
    have hg:=limb_spec M hM (b 0)
    have hh:=limb_spec M hM (c 0)
    have hB:=mateGraph_spec M hM n B
    have hC:=mateGraph_spec M hM n C
    have h0:=branchTypeCount_invariant (q:=limbGraph M hM true) E
    change branchTypeCount (graftGraph (limbGraph M hM (b 0)) (fun _=>mateGraph M hM n B) 1) (limbGraph M hM true)=
      branchTypeCount (graftGraph (limbGraph M hM (c 0)) (fun _=>mateGraph M hM n C) 1) (limbGraph M hM true) at h0
    rw [graft_branchCount _ _ _ _ hg (fun _=>hB),graft_branchCount _ _ _ _ hh (fun _=>hC)] at h0
    simp only [Finset.sum_range_one,mate_limb_noniso,if_false,zero_add,limb_type_true] at h0
    have hd:b 0=c 0 := by
      cases hb:b 0 <;> cases hc:c 0 <;> simp_all
    have h1:=branchTypeCount_invariant (q:=mateGraph M hM n B) E
    change branchTypeCount (graftGraph (limbGraph M hM (b 0)) (fun _=>mateGraph M hM n B) 1) (mateGraph M hM n B)=
      branchTypeCount (graftGraph (limbGraph M hM (c 0)) (fun _=>mateGraph M hM n C) 1) (mateGraph M hM n B) at h1
    rw [graft_branchCount _ _ _ _ hg (fun _=>hB),graft_branchCount _ _ _ _ hh (fun _=>hC)] at h1
    have hn0:¬Nonempty (RootGraphIso (limbGraph M hM (b 0)) (mateGraph M hM n B)):=by
      rintro ⟨F⟩; exact mate_limb_noniso M hM n B _ ⟨F.symm⟩
    have hn1:¬Nonempty (RootGraphIso (limbGraph M hM (c 0)) (mateGraph M hM n B)):=by
      rintro ⟨F⟩; exact mate_limb_noniso M hM n B _ ⟨F.symm⟩
    have hp:Nonempty (RootGraphIso (mateGraph M hM n B) (mateGraph M hM n B)):=⟨RootGraphIso.refl _⟩
    have he:Nonempty (RootGraphIso (mateGraph M hM n C) (mateGraph M hM n B)):=by
      by_contra he
      simp [hn0,hn1,hp,he] at h1
    obtain ⟨F⟩:=he
    have ht:B=C:=ih B C F.symm
    funext i
    refine Fin.cases hd (fun j=>congrFun ht j) i

theorem mate_pairwise_root_noniso (M:ℕ) (hM:0<M) (n:ℕ) {b c:Fin n→Bool} (hne:b≠c) :
    ¬Nonempty (RootGraphIso (mateGraph M hM n b) (mateGraph M hM n c)) := by
  rintro ⟨E⟩
  exact hne (mate_root_iso_injective M hM n b c E)

theorem mate_label_count (n:ℕ) : Fintype.card (Fin n→Bool)=2^n := by simp

#print axioms GraphProfileEq.symm
#print axioms GraphProfileEq.trans
#print axioms limb_spec
#print axioms limb_sameProfile
#print axioms limb_type_true
#print axioms mateVertex_card
#print axioms mateVertex_larger
#print axioms mateGraph_spec
#print axioms mateGraph_sameProfile
#print axioms mate_limb_noniso
#print axioms mate_root_iso_injective
#print axioms mate_pairwise_root_noniso
#print axioms mate_label_count

end
end TreeGraphBridge
