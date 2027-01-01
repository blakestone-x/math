import Core
open scoped BigOperators
namespace TransversalRanks
variable {V : Type*} [Fintype V] [DecidableEq V]
variable (r : V→ℕ)
def lift (T : Finset V) (f : ∀ v:T,Fin (r v.val)) : Finset (Twin r) :=
  T.attach.map ⟨fun v=>⟨v.val,f v⟩,fun _ _ h=>Subtype.ext (congrArg Sigma.fst h)⟩
omit [Fintype V] [DecidableEq V] in
theorem lift_mem (T : Finset V) (f : ∀ v:T,Fin (r v.val)) (v : T) :
    Sigma.mk v.val (f v) ∈ lift r T f := Finset.mem_map.mpr ⟨v,Finset.mem_attach _ v,rfl⟩
omit [Fintype V] in
theorem project_lift (T : Finset V) (f : ∀ v:T,Fin (r v.val)) :
    project r (lift r T f)=T := by
  ext v
  constructor
  · intro h
    obtain ⟨a,ha,hav⟩ := (mem_project r _ _).mp h
    obtain ⟨u,hu,rfl⟩ := Finset.mem_map.mp ha
    exact hav ▸ u.property
  · intro hv
    exact (mem_project r _ _).mpr ⟨⟨v,f ⟨v,hv⟩⟩,lift_mem r T f ⟨v,hv⟩,rfl⟩
omit [Fintype V] [DecidableEq V] in
theorem lift_onePer (T : Finset V) (f : ∀ v:T,Fin (r v.val)) :
    OnePer r (lift r T f) := by
  intro a ha b hb he
  obtain ⟨u,hu,rfl⟩ := Finset.mem_map.mp ha
  obtain ⟨v,hv,rfl⟩ := Finset.mem_map.mp hb
  have h : u=v := Subtype.ext he
  subst v
  rfl
theorem lift_minimal (H : Finset (Finset V)) (T : Finset V) (hT : Minimal H T)
    (f : ∀ v:T,Fin (r v.val)) : Minimal (twinHyper r H) (lift r T f) :=
  (minimal_twin_iff r H _).mpr ⟨lift_onePer r T f,by simpa [project_lift] using hT⟩
omit [Fintype V] in
theorem projected_choice_exists (S : Finset (Twin r)) (v : project r S) :
    ∃ k : Fin (r v.val), Sigma.mk v.val k∈S := by
  obtain ⟨⟨u,k⟩,ha,hav⟩ := (mem_project r S v.val).mp v.property
  change u=v.val at hav
  subst u
  exact ⟨k,ha⟩
noncomputable def decode (S : Finset (Twin r)) : ∀ v:project r S, Fin (r v.val) :=
  fun v=>Classical.choose (projected_choice_exists r S v)
omit [Fintype V] in
theorem decode_mem (S : Finset (Twin r)) (v : project r S) : Sigma.mk v.val (decode r S v)∈S :=
  Classical.choose_spec (projected_choice_exists r S v)
omit [Fintype V] in
theorem lift_decode (S : Finset (Twin r)) (hS : OnePer r S) :
    lift r (project r S) (decode r S)=S := by
  ext a
  constructor
  · intro ha
    obtain ⟨v,hv,rfl⟩ := Finset.mem_map.mp ha
    exact decode_mem r S v
  · intro ha
    let v : project r S := ⟨a.1,(mem_project r S a.1).mpr ⟨a,ha,rfl⟩⟩
    have hd := decode_mem r S v
    have he : Sigma.mk v.val (decode r S v)=a := hS hd ha rfl
    exact he ▸ lift_mem r (project r S) (decode r S) v
omit [Fintype V] [DecidableEq V] in
theorem lift_injective (T : Finset V) : Function.Injective (lift r T) := by
  intro f g hfg
  funext v
  have h := lift_mem r T f v
  rw [hfg] at h
  have h' := lift_mem r T g v
  have he := lift_onePer r T g h h' rfl
  exact eq_of_heq (Sigma.mk.inj_iff.mp he).2
noncomputable def twinEquiv (H : Finset (Finset V)) :
    {S : Finset (Twin r) // Minimal (twinHyper r H) S} ≃
      Σ T : {T : Finset V // Minimal H T}, (∀ v:T.val,Fin (r v.val)) where
  toFun S := ⟨⟨project r S.val,((minimal_twin_iff r H _).mp S.property).2⟩,decode r S.val⟩
  invFun p := ⟨lift r p.1.val p.2,lift_minimal r H p.1.val p.1.property p.2⟩
  left_inv S := Subtype.ext (lift_decode r S.val ((minimal_twin_iff r H _).mp S.property).1)
  right_inv := by
    rintro ⟨⟨T,hT⟩,f⟩
    apply Sigma.ext
    · exact Subtype.ext (project_lift r T f)
    · change HEq (decode r (lift r T f)) f
      have he : project r (lift r T f)=T := project_lift r T f
      generalize hS : lift r T f=S at *
      subst T
      have ho : OnePer r S := by rw [← hS]; exact lift_onePer r _ _
      have hf : decode r S = f := lift_injective r _ ((lift_decode r S ho).trans hS.symm)
      exact heq_of_eq hf
end TransversalRanks
#print axioms TransversalRanks.lift
#print axioms TransversalRanks.lift_mem
#print axioms TransversalRanks.project_lift
#print axioms TransversalRanks.lift_onePer
#print axioms TransversalRanks.lift_minimal
#print axioms TransversalRanks.projected_choice_exists
#print axioms TransversalRanks.decode
#print axioms TransversalRanks.decode_mem
#print axioms TransversalRanks.lift_decode
#print axioms TransversalRanks.lift_injective
#print axioms TransversalRanks.twinEquiv
