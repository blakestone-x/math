import Tensor.Terms
namespace Sharp
namespace Tensor
variable {b d k : ℕ}
theorem internal_realizes (hd : 0<d) (J : Direction→Fin k→Fin k→Prop) (dummy : ScanState)
    (dir : Direction) (u v : Ambient b d k) (hu : u.role=.validator dir) (hv : v.role=.validator dir)
    (h : allValidator u ∧ allValidator v ∧ ambientActual u=ambientActual v ∧ ambientProposed u=ambientProposed v ∧
      valRelation hd dummy (ambientActual u) (ambientProposed u) dir (ambientCtrl u) (ambientCtrl v)) :
    ∃ a c : GridNode b d k, embed a=u ∧ embed c=v ∧ BridgeEdge J gridBlock (gridValEdge hd dummy) a c := by
  obtain ⟨huv,hvv,ha,hp,he⟩ := h
  let a : ValidatorVertex b d := ⟨ambientActual u,ambientProposed u,dir,ambientCtrl u,ambientBound u⟩
  let c : ValidatorVertex b d := ⟨ambientActual v,ambientProposed v,dir,ambientCtrl v,ambientBound v⟩
  exact ⟨.validator a,.validator c,rebuild_validator u dir hu huv,rebuild_validator v dir hv hvv,
    .internal a c ⟨ha,hp,rfl,he⟩⟩
theorem ambient_realizes (hd : 0<d) (J : Direction→Fin k→Fin k→Prop) (dummy : ScanState)
    (u v : Ambient b d k) (h : ambientEdge hd J dummy u v) :
    ∃ a c : GridNode b d k, embed a=u ∧ embed c=v ∧ BridgeEdge J gridBlock (gridValEdge hd dummy) a c := by
  rcases u with ⟨xs,ru⟩
  rcases v with ⟨ys,rv⟩
  obtain ⟨term,hr,hl⟩ := h
  cases hr with
  | scan dir β =>
    exact internal_realizes hd J dummy dir _ _ rfl rfl (validator_local_scan hd dummy dir β _ _ hl)
  | terminal dir =>
    exact internal_realizes hd J dummy dir _ _ rfl rfl (validator_local_terminal hd dummy dir _ _ hl)
  | clique z y hne =>
    let u : Ambient b d k := ⟨xs,.cand z⟩
    let v : Ambient b d k := ⟨ys,.cand y⟩
    obtain ⟨hu,hv,he⟩ := local_clique hd dummy u v hl
    refine ⟨.cand (ambientActual u,z),.cand (ambientActual u,y),rebuild_cand u z rfl hu,?_,.clique _ _ _ hne⟩
    rw [he]
    exact rebuild_cand v y rfl hv
  | input dir z =>
    let u : Ambient b d k := ⟨xs,.first dir z⟩
    let v : Ambient b d k := ⟨ys,.cand z⟩
    obtain ⟨hu,hv,he⟩ := local_input hd dummy u v hl
    let q : GridProposal b d k := ⟨ambientActual u,ambientProposed u,dir,z⟩
    refine ⟨.first q,.cand (predecessor q),rebuild_first u dir z rfl hu,?_,.input q⟩
    change embed (.cand (ambientProposed u,z))=v
    rw [he]
    exact rebuild_cand v z rfl hv
  | output dir z y hj =>
    let u : Ambient b d k := ⟨xs,.second dir z⟩
    let v : Ambient b d k := ⟨ys,.cand y⟩
    obtain ⟨hu,hv,he⟩ := local_output hd dummy u v hl
    let q : GridProposal b d k := ⟨ambientActual u,ambientProposed u,dir,z⟩
    refine ⟨.second q,.cand (q.current,y),rebuild_second u dir z rfl hu,?_,.output q y hj⟩
    change embed (.cand (ambientActual u,y))=v
    rw [he]
    exact rebuild_cand v y rfl hv
  | invert dir z =>
    let u : Ambient b d k := ⟨xs,.second dir z⟩
    let v : Ambient b d k := ⟨ys,.first dir z⟩
    obtain ⟨hu,hv,he,hp⟩ := local_invert hd dummy u v hl
    let q : GridProposal b d k := ⟨ambientActual u,ambientProposed u,dir,z⟩
    refine ⟨.second q,.first q,rebuild_second u dir z rfl hu,?_,.inverter q⟩
    change embed (.first ⟨ambientActual u,ambientProposed u,dir,z⟩)=v
    rw [he,hp]
    exact rebuild_first v dir z rfl hv
  | block1 dir z =>
    let u : Ambient b d k := ⟨xs,.first dir z⟩
    let v : Ambient b d k := ⟨ys,.validator dir⟩
    obtain ⟨hu,hv,he,hp,hctrl⟩ := local_block hd dummy dir u v hl
    let q : GridProposal b d k := ⟨ambientActual u,ambientProposed u,dir,z⟩
    refine ⟨.first q,.validator (gridBlock q),rebuild_first u dir z rfl hu,?_,.block1 q⟩
    have hh : gridBlock q=⟨ambientActual v,ambientProposed v,dir,ambientCtrl v,ambientBound v⟩ := by
      simp only [gridBlock,q,ValidatorVertex.mk.injEq]
      exact ⟨he,hp,trivial,hctrl.symm⟩
    rw [hh]
    exact rebuild_validator v dir rfl hv
  | block2 dir z =>
    let u : Ambient b d k := ⟨xs,.second dir z⟩
    let v : Ambient b d k := ⟨ys,.validator dir⟩
    obtain ⟨hu,hv,he,hp,hctrl⟩ := local_block hd dummy dir u v hl
    let q : GridProposal b d k := ⟨ambientActual u,ambientProposed u,dir,z⟩
    refine ⟨.second q,.validator (gridBlock q),rebuild_second u dir z rfl hu,?_,.block2 q⟩
    have hh : gridBlock q=⟨ambientActual v,ambientProposed v,dir,ambientCtrl v,ambientBound v⟩ := by
      simp only [gridBlock,q,ValidatorVertex.mk.injEq]
      exact ⟨he,hp,trivial,hctrl.symm⟩
    rw [hh]
    exact rebuild_validator v dir rfl hv
theorem typed_realizes (hd : 0<d) (J : Direction→Fin k→Fin k→Prop) (dummy : ScanState)
    (a c : GridNode b d k) (h : BridgeEdge J gridBlock (gridValEdge hd dummy) a c) :
    ambientEdge hd J dummy (embed a) (embed c) := by
  cases h with
  | clique p x y hne =>
    exact ⟨.clique,.clique x y hne,fun _=>⟨rfl,rfl,rfl⟩⟩
  | input q => exact ⟨.input,.input q.direction q.state,fun _=>⟨rfl,rfl⟩⟩
  | output q y hj => exact ⟨.output,.output q.direction q.state y hj,fun _=>⟨rfl,rfl⟩⟩
  | inverter q => exact ⟨.invert,.invert q.direction q.state,fun _=>⟨rfl,rfl⟩⟩
  | block1 q => exact ⟨.block q.direction,.block1 q.direction q.state,fun _=>⟨rfl,rfl⟩⟩
  | block2 q => exact ⟨.block q.direction,.block2 q.direction q.state,fun _=>⟨rfl,rfl⟩⟩
  | internal u v h =>
    rcases u with ⟨t,p,dir,u,hu⟩
    rcases v with ⟨t',p',dir',v,hv⟩
    obtain ⟨ht,hp,hdir,he⟩ := h
    dsimp at ht hp hdir
    subst t'; subst p'; subst dir'
    rcases he with ⟨β,hβ⟩ | ht
    · refine ⟨.scan dir β,.scan dir β,?_⟩
      intro i
      obtain ⟨j,h1,h2,h3,h4,h5,h6⟩ := hβ i
      simp [embed,LocalRel,validatorLocal,ctrlPhase,samePair,phaseCtrl]
      exact ⟨h1,h2,j,h3,h4,h5,h6⟩
    · refine ⟨.terminal dir,.terminal dir,?_⟩
      intro i
      obtain ⟨h1,h2,h3⟩ := ht i
      simp [embed,LocalRel,validatorLocal,ctrlPhase,samePair,phaseCtrl]
      refine ⟨h1,h2,?_⟩
      change v i = _ at h3
      rw [h3]; exact ⟨rfl,rfl⟩
theorem ambient_edge_exact (hd : 0<d) (J : Direction→Fin k→Fin k→Prop) (dummy : ScanState)
    (a c : GridNode b d k) :
    ambientEdge hd J dummy (embed a) (embed c) ↔ BridgeEdge J gridBlock (gridValEdge hd dummy) a c := by
  constructor
  · intro h
    obtain ⟨a',c',ha,hc,he⟩ := ambient_realizes hd J dummy _ _ h
    have ha' := embed_injective ha
    have hc' := embed_injective hc
    simpa [ha',hc'] using he
  · exact typed_realizes hd J dummy a c
theorem malformed_isolated (hd : 0<d) (J : Direction→Fin k→Fin k→Prop) (dummy : ScanState)
    (u : Ambient b d k) (hu : decode u=none) (v : Ambient b d k) :
    ¬ambientEdge hd J dummy u v ∧ ¬ambientEdge hd J dummy v u := by
  constructor
  · intro h; obtain ⟨a,c,ha,hc,he⟩ := ambient_realizes hd J dummy u v h
    rw [← ha,decode_embed] at hu; contradiction
  · intro h; obtain ⟨a,c,ha,hc,he⟩ := ambient_realizes hd J dummy v u h
    rw [← hc,decode_embed] at hu; contradiction
end Tensor
end Sharp

#print axioms Sharp.Tensor.internal_realizes
#print axioms Sharp.Tensor.ambient_realizes
#print axioms Sharp.Tensor.typed_realizes
#print axioms Sharp.Tensor.ambient_edge_exact
#print axioms Sharp.Tensor.malformed_isolated
