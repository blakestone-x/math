import WalkRelations
namespace H94
open Classical
noncomputable section
def Shift {t:Bool} (x y:Domain t) (d:ℤ) : Prop :=
  component x=component y∧coord y=coord x+d
def Available {t:Bool} (x:Domain t) (d:ℤ) : Prop := ∃ y,Shift x y d
theorem shift_zero_iff {t:Bool} {x y:Domain t} : Shift x y 0 ↔ x=y := by
  constructor
  · intro h
    exact vertex_inj h.1 (by linarith [h.2])
  · rintro rfl; exact ⟨rfl,by ring⟩
theorem shift_reverse {t:Bool} {x y:Domain t} {d:ℤ} (h:Shift x y d) : Shift y x (-d) :=
  ⟨h.1.symm,by linarith [h.2]⟩
theorem shift_chain {t:Bool} {x y z:Domain t} {d e:ℤ} (h:Shift x y d) (h':Shift y z e) :
    Shift x z (d+e) := ⟨h.1.trans h'.1,by linarith [h.2,h'.2]⟩
theorem shift_from_anchor {t:Bool} {x y z:Domain t} {d e:ℤ} (h:Shift x y d) :
    Shift y z e ↔ Shift x z (d+e) := by
  constructor
  · exact shift_chain h
  · intro H
    have H' := shift_chain (shift_reverse h) H
    convert H' using 1; ring
theorem available_from_anchor {t:Bool} {x y:Domain t} {d e:ℤ} (h:Shift x y d) :
    Available y e ↔ Available x (d+e) := by
  exact exists_congr (fun _=>shift_from_anchor h)
theorem available_finite {t:Bool} (n c:ℕ) (i:Fin (n+1)) (d:ℤ) :
    Available (finiteVertex (t:=t) n c i) d ↔ 0≤(i.val:ℤ)+d ∧ (i.val:ℤ)+d≤n := by
  constructor
  · rintro ⟨y,hy⟩
    cases y with
    | inr z=>have h:=hy.1; simp [component,finiteVertex] at h
    | inl y=>
      rcases y with ⟨m,b,j⟩
      have h:=hy.1
      change some (n,c)=some (m,b) at h
      have Hn:n=m:=congrArg Prod.fst (Option.some.inj h)
      subst m
      have hd:=hy.2
      change (j.val:ℤ)=(i.val:ℤ)+d at hd
      have :=j.isLt
      omega
  · intro ⟨h0,hn⟩
    let j:Fin (n+1):=⟨((i.val:ℤ)+d).toNat,by omega⟩
    exact ⟨finiteVertex n c j,rfl,by change (j.val:ℤ)=(i.val:ℤ)+d; dsimp [j]; omega⟩
theorem available_infinite {t:Bool} (z:{_z:ℤ // t=true}) (d:ℤ) :
    Available (Sum.inr z) d := ⟨Sum.inr ⟨z.val+d,z.property⟩,rfl,rfl⟩
def LocMatch {t u:Bool} (r:ℕ) (x:Domain t) (y:Domain u) : Prop :=
  ∀ d:ℤ,|d|≤r → (Available x d ↔ Available y d)
def Match {t u:Bool} {k:ℕ} (r:ℕ) (xs:Fin k→Domain t) (ys:Fin k→Domain u) : Prop :=
  (∀ i,LocMatch r (xs i) (ys i)) ∧
  (∀ i j (d:ℤ),|d|≤r→(Shift (xs i) (xs j) d↔Shift (ys i) (ys j) d))
theorem match_symm {t u:Bool} {k r:ℕ} {xs:Fin k→Domain t} {ys:Fin k→Domain u}
    (h:Match r xs ys) : Match r ys xs :=
  ⟨fun i d hd=>(h.1 i d hd).symm,fun i j d hd=>(h.2 i j d hd).symm⟩
theorem match_mono {t u:Bool} {k r s:ℕ} {xs:Fin k→Domain t} {ys:Fin k→Domain u}
    (h:Match s xs ys) (hrs:r≤s) : Match r xs ys :=
  ⟨fun i d hd=>h.1 i d (le_trans hd (by exact_mod_cast hrs)),fun i j d hd=>h.2 i j d (le_trans hd (by exact_mod_cast hrs))⟩
theorem clipped_finite {t u:Bool} (r n c c':ℕ) (i:Fin (n+1)) :
    LocMatch r (finiteVertex (t:=t) n c i)
      (finiteVertex (t:=u) (min r i.val+min r (n-i.val)) c' ⟨min r i.val,by omega⟩) := by
  intro d hd
  rw [available_finite,available_finite]
  have hh:=abs_le.mp hd
  change 0≤(i.val:ℤ)+d ∧ (i.val:ℤ)+d≤n ↔
    0≤((min r i.val:ℕ):ℤ)+d ∧ ((min r i.val:ℕ):ℤ)+d≤(min r i.val+min r (n-i.val):ℕ)
  have hi:=i.isLt
  omega
theorem clipped_infinite {t u:Bool} (r c:ℕ) (z:{_z:ℤ // t=true}) :
    LocMatch r (Sum.inr z)
      (finiteVertex (t:=u) (r+r) c ⟨r,by omega⟩) := by
  intro d hd
  rw [available_finite]
  have hh:=abs_le.mp hd
  exact ⟨fun _=>by change 0≤(r:ℤ)+d∧(r:ℤ)+d≤(r+r:ℕ); omega,fun _=>available_infinite z d⟩
def copyIndex {t:Bool} (x:Domain t) : ℕ :=
  match component x with | none=>0 | some (_,c)=>c
theorem fresh_locMatch {t u:Bool} {k:ℕ} (r:ℕ) (x:Domain t) (ys:Fin k→Domain u) :
    ∃ y:Domain u,LocMatch r x y ∧ ∀ i,component y≠component (ys i) := by
  let c:=Finset.univ.sup (fun i=>copyIndex (ys i))+1
  have hc:∀ i,copyIndex (ys i)<c := by
    intro i
    have H:copyIndex (ys i)≤Finset.univ.sup (fun i=>copyIndex (ys i)) := Finset.le_sup (f:=fun i=>copyIndex (ys i)) (Finset.mem_univ i)
    dsimp [c]; omega
  have fresh : ∀ n i,component (finiteVertex (t:=u) n c ⟨0,by omega⟩)≠component (ys i) := by
    intro n i h
    have H:copyIndex (ys i)=c := by simp [copyIndex,← h,component_finite]
    exact (ne_of_lt (hc i)) H
  cases x with
  | inl x=>
    rcases x with ⟨n,b,j⟩
    refine ⟨finiteVertex (min r j.val+min r (n-j.val)) c ⟨min r j.val,by omega⟩,clipped_finite r n b c j,?_⟩
    exact fresh _
  | inr z=>
    exact ⟨finiteVertex (r+r) c ⟨r,by omega⟩,clipped_infinite r c z,fresh _⟩
end
end H94

#print axioms H94.Shift
#print axioms H94.Available
#print axioms H94.shift_zero_iff
#print axioms H94.shift_reverse
#print axioms H94.shift_chain
#print axioms H94.shift_from_anchor
#print axioms H94.available_from_anchor
#print axioms H94.available_finite
#print axioms H94.available_infinite
#print axioms H94.LocMatch
#print axioms H94.Match
#print axioms H94.match_symm
#print axioms H94.match_mono
#print axioms H94.clipped_finite
#print axioms H94.clipped_infinite
#print axioms H94.copyIndex
#print axioms H94.fresh_locMatch
