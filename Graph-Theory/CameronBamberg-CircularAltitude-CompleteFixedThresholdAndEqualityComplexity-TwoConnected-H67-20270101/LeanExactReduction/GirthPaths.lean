import GirthHelpers
namespace H67
open SimpleGraph Classical
noncomputable section
variable {V W : Type*}
theorem nodup_endpoints_ne {A:List W} (hn:A.Nodup) (hl:2≤A.length) {a b:W}
    (ha:A.head?=some a) (hb:A.getLast?=some b) : a≠b := by
  intro H
  cases A with
  | nil => simp at hl
  | cons z zs =>
    have hzs:zs≠[] := by intro H; simp [H] at hl
    have hz:z=a := by simpa using ha
    have hlast:zs.getLast?=some b := by rwa [List.getLast?_cons_of_ne_nil hzs] at hb
    have hmem:=List.mem_of_getLast? hlast
    exact (List.nodup_cons.mp hn).1 (by rwa [hz,H])
theorem prepend_chain {L:SimpleGraph W} {A:List W} {a x:W}
    (hc:A.IsChain L.Adj) (ha:A.head?=some a) (h:L.Adj x a) : (x::A).IsChain L.Adj := by
  cases A with
  | nil => simp at ha
  | cons z zs =>
    have hz:z=a:=by simpa using ha
    subst z
    exact List.isChain_cons_cons.mpr ⟨h,hc⟩

theorem pure_private_cycle_girth {G : SimpleGraph V} {L : SimpleGraph W} {x y : W} {hxy:x≠y} {g:ℕ}
    (hg:HighGirth L g) (ps:List (DirectedEdge G × {w:W // w≠x}))
    (H : SimpleCycle (terminalGraph G L x y hxy) (ps.map Sum.inr)) : g≤ps.length := by
  have hp:ps≠[] := by intro h; have hlen:=H.1; simp [h] at hlen
  obtain ⟨e,he,hc,hn⟩ := network_private_labels ps hp H.2.2.1 H.2.1
  let A:=ps.map (fun q=>q.2.val)
  have hA:3≤A.length := by simpa [A] using H.1
  have hchain:A.IsChain L.Adj := hc.imp (fun _ _ h=>h.1)
  obtain ⟨a,b,ha,hb,hab⟩ := H.2.2.2
  rw [List.head?_map] at ha
  rw [List.getLast?_map] at hb
  obtain ⟨p,hp',rfl⟩:=Option.map_eq_some_iff.mp ha
  obtain ⟨q,hq',rfl⟩:=Option.map_eq_some_iff.mp hb
  have Hpq := terminal_private_private hab
  have ha':A.head?=some p.2.val := by simp [A,hp']
  have hb':A.getLast?=some q.2.val := by simp [A,hq']
  have H := hg A ⟨hA,hn,hchain,⟨_,_,ha',hb',Hpq.2.1⟩⟩
  simpa [A] using H

theorem private_path_cycle_girth {G : SimpleGraph V} {L : SimpleGraph W} {x y : W} (hxy : L.Adj x y) {g:ℕ}
    (hg:HighGirth L g) (u v:V) (ps:List (DirectedEdge G × {w:W // w≠x}))
    (hp:ps≠[]) (hlen:2≤ps.length)
    (hc : (ps.map Sum.inr).IsChain (terminalGraph G L x y hxy.ne).Adj)
    (hn : (ps.map (Sum.inr : _ → NetworkVertex G x)).Nodup)
    (hu : (terminalGraph G L x y hxy.ne).Adj (Sum.inl u) (Sum.inr (ps.head hp)))
    (hv : (terminalGraph G L x y hxy.ne).Adj (Sum.inl v) (Sum.inr (ps.getLast hp)))
    : g≤ps.length+1 := by
  obtain ⟨e,he,hchain,hn'⟩ := network_private_labels ps hp hc hn
  let a:=ps.head hp
  let b:=ps.getLast hp
  have hea:a.1=e := he a (List.head_mem hp)
  have heb:b.1=e := he b (List.getLast_mem hp)
  have hu' := terminal_old_private hu
  have hv' := terminal_old_private hv
  change (u=a.1.val.1 ∧ (removedEdge L x y).Adj x a.2.val) ∨ (u=a.1.val.2 ∧ a.2.val=y) at hu'
  change (v=b.1.val.1 ∧ (removedEdge L x y).Adj x b.2.val) ∨ (v=b.1.val.2 ∧ b.2.val=y) at hv'
  rw [hea] at hu'
  rw [heb] at hv'
  let A:=ps.map (fun q=>q.2.val)
  have hA: A≠[] := by simpa [A] using hp
  have ha:A.head?=some a.2.val := by simp [A,a,List.head?_eq_some_head hp]
  have hb:A.getLast?=some b.2.val := by simp [A,b,List.getLast?_eq_some_getLast hp]
  have hxnot : x∉A := by
    intro H
    obtain ⟨p,_,heq⟩:=List.mem_map.mp H
    exact p.2.property heq
  have hnA:(x::A).Nodup := List.nodup_cons.mpr ⟨hxnot,hn'⟩
  have hAchain : A.IsChain L.Adj := hchain.imp (fun _ _ h=>h.1)
  have hA2:2≤A.length := by simpa [A] using hlen
  have hfirstlast : a.2.val≠b.2.val := nodup_endpoints_ne hn' hA2 ha hb
  have core : L.Adj x a.2.val → L.Adj x b.2.val → g≤ps.length+1 := by
    intro hxa hxb
    have hC : (x::A).IsChain L.Adj := prepend_chain hAchain ha hxa
    have H := hg (x::A) ⟨by simp [A]; omega,hnA,hC,⟨x,b.2.val,rfl,by rwa [List.getLast?_cons_of_ne_nil hA],hxb⟩⟩
    simpa [A,Nat.add_comm] using H
  rcases hu' with ⟨_,hua⟩|⟨_,hya⟩ <;> rcases hv' with ⟨_,hvb⟩|⟨_,hyb⟩
  · exact core hua.1 hvb.1
  · exact core hua.1 (by rwa [hyb])
  · exact core (by rwa [hya]) hvb.1
  · exact False.elim (hfirstlast (hya.trans hyb.symm))
end
end H67

#print axioms H67.nodup_endpoints_ne
#print axioms H67.prepend_chain
#print axioms H67.pure_private_cycle_girth
#print axioms H67.private_path_cycle_girth
