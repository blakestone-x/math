import GirthPreservation
namespace H67
open SimpleGraph Classical
noncomputable section
variable {V W : Type*}
theorem amalgam_colorable_iff {G : SimpleGraph V} {u v : V} (he:G.Adj u v) {t k:ℕ} (hk:t+2≤k) :
    (edgeAmalgam G u v t).Colorable k ↔ G.Colorable k := by
  constructor
  · rintro ⟨c⟩
    exact ⟨Coloring.mk (fun w=>c (Sum.inl w)) (by intro a b h; exact c.valid h)⟩
  · rintro ⟨c⟩
    let z:Fin k:=⟨0,by omega⟩
    let o:Fin k:=⟨1,by omega⟩
    have hzo:z≠o:=by intro H; have := congrArg Fin.val H; simp [z,o] at this
    let p:=Equiv.swap (c u) z
    have hpu:p (c u)=z:=Equiv.swap_apply_left _ _
    have hpv:p (c v)≠z:=fun H=>c.valid he (p.injective (hpu.trans H.symm))
    let q:=Equiv.swap (p (c v)) o
    have hqz:q z=z := Equiv.swap_apply_of_ne_of_ne hpv.symm hzo
    have hqv:q (p (c v))=o:=Equiv.swap_apply_left _ _
    let d : V⊕Fin t → Fin k := fun a=>match a with
      | Sum.inl w=>q (p (c w))
      | Sum.inr i=>⟨i.val+2,by omega⟩
    refine ⟨Coloring.mk d ?_⟩
    intro a b hab h
    cases a with
    | inl a =>
      cases b with
      | inl b => exact c.valid hab (p.injective (q.injective h))
      | inr j =>
        have ha:a=u∨a=v:=hab
        rcases ha with ha|ha
        · subst a
          change q (p (c u))=⟨j.val+2,_⟩ at h
          rw [hpu,hqz] at h
          have H:=congrArg Fin.val h
          change 0=j.val+2 at H
          omega
        · subst a
          change q (p (c v))=⟨j.val+2,_⟩ at h
          rw [hqv] at h
          have H:=congrArg Fin.val h
          change 1=j.val+2 at H
          omega
    | inr i =>
      cases b with
      | inl b =>
        have hb:b=u∨b=v:=hab
        rcases hb with hb|hb
        · subst b
          change (⟨i.val+2,_⟩:Fin k)=q (p (c u)) at h
          rw [hpu,hqz] at h
          have H:=congrArg Fin.val h
          change i.val+2=0 at H
          omega
        · subst b
          change (⟨i.val+2,_⟩:Fin k)=q (p (c v)) at h
          rw [hqv] at h
          have H:=congrArg Fin.val h
          change i.val+2=1 at H
          omega
      | inr j =>
        have hij:i≠j:=hab
        have H:=congrArg Fin.val h
        change i.val+2=j.val+2 at H
        exact hij (Fin.ext (by omega))

theorem network_exact_altitude_two [Finite V] [Finite W] {G:SimpleGraph V} {L:SimpleGraph W}
    {x y:W} (hxy:L.Adj x y) {g k:ℕ} (hg:HighGirth L g) (hkg:k+1<g)
    (hL:¬L.Colorable k) (hD:(removedEdge L x y).Colorable k) :
    AltLE (terminalGraph G L x y hxy.ne) 2 ∧
    ((terminalGraph G L x y hxy.ne).Colorable k ↔ G.Colorable k) ∧
    (terminalGraph G L x y hxy.ne).Colorable (k+1) := by
  letI : Finite (NetworkVertex G x) := by unfold NetworkVertex DirectedEdge; infer_instance
  letI := Fintype.ofFinite (NetworkVertex G x)
  obtain ⟨hEq,hcap⟩ := network_color_exact_and_cap hxy hL hD
  exact ⟨highgirth_alt_two hcap (network_high_girth hxy hg) hkg,hEq,hcap⟩

theorem final_exact_reduction [Finite V] [Finite W] {G:SimpleGraph V} {L:SimpleGraph W}
    {x y:W} (hxy:L.Adj x y) {g k:ℕ} (hg:HighGirth L g) (hkg:k+1<g)
    (hL:¬L.Colorable k) (hD:(removedEdge L x y).Colorable k)
    (hk:2≤k) {u v:NetworkVertex G x} (he:(terminalGraph G L x y hxy.ne).Adj u v) :
    let J:=edgeAmalgam (terminalGraph G L x y hxy.ne) u v (k-2)
    (∀ n, AltLE J n ↔ k≤n) ∧
    (J.Colorable k ↔ G.Colorable k) ∧ J.Colorable (k+1) := by
  letI : Finite (NetworkVertex G x) := by unfold NetworkVertex DirectedEdge; infer_instance
  letI := Fintype.ofFinite (NetworkVertex G x)
  obtain ⟨hA,hEq,hcap⟩:=network_exact_altitude_two (G:=G) hxy hg hkg hL hD
  dsimp
  have hcast:k-2+2=k := by omega
  refine ⟨fun n=>?_,?_,?_⟩
  · rw [amalgam_alt_exact he hA,hcast]
  · rw [amalgam_colorable_iff he (by omega),hEq]
  · exact (amalgam_colorable_iff he (by omega)).mpr hcap
end
end H67

#print axioms H67.amalgam_colorable_iff
#print axioms H67.network_exact_altitude_two
#print axioms H67.final_exact_reduction
