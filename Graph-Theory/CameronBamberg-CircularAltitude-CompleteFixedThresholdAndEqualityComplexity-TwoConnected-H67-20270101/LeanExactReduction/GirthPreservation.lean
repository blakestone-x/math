import GirthPaths
namespace H67
open SimpleGraph Classical
noncomputable section
variable {V W : Type*}
theorem no_single_private_two_old {G : SimpleGraph V} {L : SimpleGraph W} {x y : W} {hxy:x≠y}
    {u v:V} {e:DirectedEdge G} {a:{w:W // w≠x}}
    (hu : (terminalGraph G L x y hxy).Adj (Sum.inl u) (Sum.inr (e,a)))
    (hv : (terminalGraph G L x y hxy).Adj (Sum.inl v) (Sum.inr (e,a))) : u=v := by
  rcases terminal_old_private hu with ⟨ha,hd⟩|⟨ha,hy⟩ <;> rcases terminal_old_private hv with ⟨hb,hd'⟩|⟨hb,hy'⟩
  · exact ha.trans hb.symm
  · exact False.elim (hd.2 (Or.inl ⟨rfl,hy'⟩))
  · exact False.elim (hd'.2 (Or.inl ⟨rfl,hy⟩))
  · exact ha.trans hb.symm

theorem network_girth_rotated_old {G : SimpleGraph V} {L : SimpleGraph W} {x y : W} (hxy:L.Adj x y) {g:ℕ}
    (hg:HighGirth L g) (u:V) (xs:List (NetworkVertex G x))
    (H : SimpleCycle (terminalGraph G L x y hxy.ne) (Sum.inl u::xs)) : g≤(Sum.inl u::xs).length := by
  obtain ⟨ps,tail,rfl,ht⟩ := split_run xs
  have hne:ps≠[] := by
    intro hz
    subst ps
    simp only [List.map_nil,List.nil_append] at H
    rcases ht with rfl|⟨v,ys,rfl⟩
    · have Hlen:=H.1; change 3≤1 at Hlen; omega
    · exact terminal_no_old_old u v (List.isChain_cons_cons.mp H.2.2.1).1
  have hpn : ps.map (Sum.inr : _→NetworkVertex G x)≠[] := by simpa using hne
  have hC : (ps.map Sum.inr).IsChain (terminalGraph G L x y hxy.ne).Adj :=
    (List.isChain_append.mp H.2.2.1.tail).1
  have hN : (ps.map (Sum.inr : _→NetworkVertex G x)).Nodup :=
    (List.nodup_append.mp (List.nodup_cons.mp H.2.1).2).1
  have hstart : (terminalGraph G L x y hxy.ne).Adj (Sum.inl u) (Sum.inr (ps.head hne)) := by
    have hh : (ps.map (Sum.inr : _→NetworkVertex G x)++tail).head?=some (Sum.inr (ps.head hne)) := by
      rw [List.head?_append_of_ne_nil _ hpn,List.head?_map,List.head?_eq_some_head hne]
      rfl
    have htail : ps.map (Sum.inr : _→NetworkVertex G x)++tail≠[] := by intro E; rw [E] at hh; contradiction
    cases hE:ps.map (Sum.inr : _→NetworkVertex G x)++tail with
    | nil=>exact False.elim (htail hE)
    | cons w zs =>
      rw [hE] at hh
      have hw:w=Sum.inr (ps.head hne) := Option.some.inj hh
      have hc' := H.2.2.1
      rw [hE] at hc'
      exact hw ▸ (List.isChain_cons_cons.mp hc').1
  rcases ht with rfl|⟨v,ys,rfl⟩
  · have hlen:2≤ps.length := by
      have h:=H.1
      change 3≤(Sum.inl u::ps.map (Sum.inr : _→NetworkVertex G x)++[]).length at h
      simp only [List.length_append,List.length_nil,Nat.add_zero,List.length_cons,List.length_map] at h
      omega
    obtain ⟨a,b,ha,hb,hab⟩:=H.2.2.2
    have ha':a=Sum.inl u := by simpa using ha.symm
    have hb':b=Sum.inr (ps.getLast hne) := by
      have Hlast : (Sum.inl u::ps.map (Sum.inr : _→NetworkVertex G x)).getLast?=some (Sum.inr (ps.getLast hne)) := by
        rw [List.getLast?_cons_of_ne_nil hpn,List.getLast?_map,List.getLast?_eq_some_getLast hne]; rfl
      rw [List.append_nil] at hb
      exact Option.some.inj (hb.symm.trans Hlast)
    rw [ha',hb'] at hab
    have h := private_path_cycle_girth hxy hg u u ps hne hlen hC hN hstart hab
    simpa only [List.append_nil,List.length_cons,List.length_map] using h
  · have hstop : (terminalGraph G L x y hxy.ne).Adj (Sum.inl v) (Sum.inr (ps.getLast hne)) := by
      apply Adj.symm
      have h := (List.isChain_append.mp H.2.2.1.tail).2.2
      apply h
      · have Hlast : (ps.map (Sum.inr : _→NetworkVertex G x)).getLast?=some (Sum.inr (ps.getLast hne)) := by rw [List.getLast?_map,List.getLast?_eq_some_getLast hne]; rfl
        change Sum.inr (ps.getLast hne)∈(ps.map (Sum.inr : _→NetworkVertex G x)).getLast?
        rw [Hlast]; rfl
      · rfl
    have huv:u≠v := by
      intro h
      subst v
      exact (List.nodup_cons.mp H.2.1).1 (List.mem_append.mpr (Or.inr (List.mem_cons_self ..)))
    have hlen:2≤ps.length := by
      cases ps with
      | nil=>contradiction
      | cons p qs =>
        cases qs with
        | nil =>
          rcases p with ⟨e,w⟩
          exact False.elim (huv (no_single_private_two_old hstart hstop))
        | cons q qs => simp
    have h := private_path_cycle_girth hxy hg u v ps hne hlen hC hN hstart hstop
    simp only [List.length_cons,List.length_append,List.length_map]
    omega

theorem split_at_member {A:Type*} {a:A} {xs:List A} (h:a∈xs) :
    ∃ as bs, xs=as++a::bs := by
  induction xs with
  | nil=>simp at h
  | cons x xs ih=>
    rcases List.mem_cons.mp h with rfl|hx
    · exact ⟨[],xs,rfl⟩
    · obtain ⟨as,bs,h⟩:=ih hx
      exact ⟨x::as,bs,by simp [h]⟩

theorem network_high_girth {G : SimpleGraph V} {L : SimpleGraph W} {x y : W} (hxy:L.Adj x y) {g:ℕ}
    (hg:HighGirth L g) : HighGirth (terminalGraph G L x y hxy.ne) g := by
  intro xs H
  by_cases h:∃ u:V,Sum.inl u∈xs
  · obtain ⟨u,hu⟩:=h
    obtain ⟨as,bs,rfl⟩:=split_at_member hu
    have hne:as++Sum.inl u::bs≠[] := by simp
    have HC := closed_rotate H.2.2 hne
    have hperm : (as++Sum.inl u::bs).Perm ((Sum.inl u::bs)++as) := List.perm_append_comm
    have hn := hperm.nodup_iff.mp H.2.1
    have hlen : 3≤((Sum.inl u::bs)++as).length := by rw [← hperm.length_eq]; exact H.1
    have HH : SimpleCycle (terminalGraph G L x y hxy.ne) (Sum.inl u::(bs++as)) := ⟨hlen,hn,HC⟩
    have hfinal := network_girth_rotated_old hxy hg u (bs++as) HH
    exact hfinal.trans_eq hperm.length_eq.symm
  · have Hno:∀ u:V,Sum.inl u∉xs := by intro u hu; exact h ⟨u,hu⟩
    obtain ⟨ps,rfl⟩:=pure_private_shape xs Hno
    change g≤(ps.map (Sum.inr : _→NetworkVertex G x)).length
    rw [List.length_map]
    exact pure_private_cycle_girth hg ps H

end
end H67

#print axioms H67.no_single_private_two_old
#print axioms H67.network_girth_rotated_old
#print axioms H67.split_at_member
#print axioms H67.network_high_girth
