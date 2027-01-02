import ExplicitFamily
namespace TreeGraphBridge
open TreeProfile TreeAllocation TreeFirstLevel TreeNormalized Matrix Finset Relation
open scoped BigOperators
noncomputable section
attribute [local instance] Classical.propDecidable

structure BareIso {V W:Type*} (g:RootedGraph V) (h:RootedGraph W) where
  e : V≃W
  adj_iff : ∀u v,h.adj (e u) (e v)↔g.adj u v

def BareIso.refl {V:Type*} (g:RootedGraph V) : BareIso g g := ⟨Equiv.refl _,fun _ _=>Iff.rfl⟩

def BareIso.symm {V W:Type*} {g:RootedGraph V} {h:RootedGraph W} (E:BareIso g h) : BareIso h g :=
  ⟨E.e.symm,fun u v=>by simpa using (E.adj_iff (E.e.symm u) (E.e.symm v)).symm⟩

def BareIso.trans {U V W:Type*} {g:RootedGraph U} {h:RootedGraph V} {q:RootedGraph W}
    (E:BareIso g h) (F:BareIso h q) : BareIso g q :=
  ⟨E.e.trans F.e,fun u v=>(F.adj_iff (E.e u) (E.e v)).trans (E.adj_iff u v)⟩

def bareSetoid {I V:Type*} (g:I→RootedGraph V) : Setoid I :=
  ⟨fun i j=>Nonempty (BareIso (g i) (g j)),fun i=>⟨BareIso.refl (g i)⟩,
    fun ⟨E⟩=>⟨E.symm⟩,fun ⟨E⟩ ⟨F⟩=>⟨E.trans F⟩⟩

theorem bareFibre_card {I V:Type*} [Fintype I] [Fintype V] (g:I→RootedGraph V)
    (hinj:∀i j,RootGraphIso (g i) (g j)→i=j) (q:Quotient (bareSetoid g)) :
    Fintype.card {i:I // Quotient.mk (bareSetoid g) i=q}≤Fintype.card V := by
  let r:=Quotient.out q
  let E:=fun i:{i:I // Quotient.mk (bareSetoid g) i=q}=>
    Classical.choice (show Nonempty (BareIso (g i.1) (g r)) from
      Quotient.exact (i.2.trans (Quotient.out_eq q).symm))
  apply Fintype.card_le_of_injective (fun i=>(E i).e (g i.1).root)
  intro i j h
  apply Subtype.ext
  exact hinj i.1 j.1
    ⟨((E i).trans (E j).symm).e,((E i).trans (E j).symm).adj_iff,by
      change (E i).e (g i.1).root=(E j).e (g j.1).root at h
      change (E j).e.symm ((E i).e (g i.1).root)=(g j.1).root
      rw [h,Equiv.symm_apply_apply]⟩

theorem bareClass_count_lower {I V:Type*} [Fintype I] [Fintype V] (g:I→RootedGraph V)
    (hinj:∀i j,RootGraphIso (g i) (g j)→i=j) :
    Fintype.card I≤Nat.card (Quotient (bareSetoid g))*Fintype.card V := by
  let s:=bareSetoid g
  letI:Fintype (Quotient s):=Fintype.ofFinite _
  change Fintype.card I≤Nat.card (Quotient s)*Fintype.card V
  rw [Nat.card_eq_fintype_card]
  calc
    Fintype.card I = ∑q:Quotient s,Fintype.card {i:I // Quotient.mk s i=q} := by
      rw [←Fintype.card_sigma,Fintype.card_congr (Equiv.sigmaFiberEquiv (Quotient.mk s))]
    _≤∑q:Quotient s,Fintype.card V:=Finset.sum_le_sum fun q _=>bareFibre_card g hinj q
    _=Fintype.card (Quotient s)*Fintype.card V:=by simp

theorem mate_unrooted_class_count_lower (M:ℕ) (hM:0<M) (n:ℕ) :
    2^n≤Nat.card (Quotient (bareSetoid (mateGraph M hM n)))*((n+1)*(1+Fintype.card (LimbVertex M))) := by
  have h:=bareClass_count_lower (mateGraph M hM n) (mate_root_iso_injective M hM n)
  rw [mate_label_count,mateVertex_card] at h
  exact h

#print axioms BareIso.symm
#print axioms BareIso.trans
#print axioms bareSetoid
#print axioms bareFibre_card
#print axioms bareClass_count_lower
#print axioms mate_unrooted_class_count_lower

end
end TreeGraphBridge
