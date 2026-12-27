import CylinderKing
import CylinderETDGraph

namespace CylinderInjective
open CylinderETD
section Graph
variable {m n p : ℕ} [NeZero n] [NeZero p]

def GraphInjective (f : Site m n → V) : Prop :=
  ∀ v x y, (actualCylinder m n).Adj v x → (actualCylinder m n).Adj v y → x≠y → f x≠f y

theorem graph_adj_horizontal (hn : 3≤n) (i : Fin m) (j : ZMod n) :
    (actualCylinder m n).Adj (i,j) (i,j+1) :=
  (actualCylinder_adj hn _ _).mpr ((neighbors_member _ _).mpr (Or.inl ⟨rfl,Or.inr rfl⟩))

theorem graph_adj_vertical (hn : 3≤n) (i k : Fin m) (j : ZMod n)
    (h : i.val+1=k.val ∨ k.val+1=i.val) :
    (actualCylinder m n).Adj (i,j) (k,j) :=
  (actualCylinder_adj hn _ _).mpr ((neighbors_member _ _).mpr (Or.inr ⟨h.symm,rfl⟩))

def rowAt (m s : ℕ) (hm : 0<m) : Fin m := ⟨(s-1)%m,Nat.mod_lt _ hm⟩

theorem rowAt_val {m s : ℕ} (hm : 0<m) (hs : 1≤s) (hs' : s≤m) :
    (rowAt m s hm).val=s-1 := Nat.mod_eq_of_lt (by omega)

theorem rowAt_next {m s : ℕ} (hm : 0<m) (hs : 1≤s) (hs' : s<m) :
    (rowAt m s hm).val+1=(rowAt m (s+1) hm).val := by
  rw [rowAt_val hm hs (by omega),rowAt_val hm (by omega) (by omega)]
  omega

def doubleHom {p n : ℕ} (h : n∣2*p) : ZMod p →+ ZMod n :=
  ZMod.lift p ⟨Int.castAddHom (ZMod n)+Int.castAddHom (ZMod n),by
    simp only [AddMonoidHom.add_apply]
    change (((p:ℕ):ℤ):ZMod n)+(((p:ℕ):ℤ):ZMod n)=0
    simp only [Int.cast_natCast]
    rw [←two_mul,←Nat.cast_two,←Nat.cast_mul]
    exact (ZMod.natCast_eq_zero_iff _ _).mpr h⟩

omit [NeZero n] [NeZero p] in
theorem doubleHom_one (h : n∣2*p) : doubleHom h (1:ZMod p)=2 := by
  rw [←Int.cast_one (R:=ZMod p)]
  unfold doubleHom
  rw [ZMod.lift_coe]
  norm_num

omit [NeZero n] in
theorem no_two_zero (hn : 3≤n) : (2:ZMod n)≠0 := by
  intro h
  have hd := (ZMod.natCast_eq_zero_iff 2 n).mp h
  exact (by omega : ¬n≤2) (Nat.le_of_dvd (by decide) hd)

omit [NeZero p] in
theorem graph_to_king (hm : 3≤m) (hn : 3≤n) (hd : n∣2*p)
    (c : Site m n → V) (hc : GraphInjective c) :
    ∃ f : ℕ → ZMod p → V, KingColor m p f := by
  let φ := doubleHom hd
  let f : ℕ → ZMod p → V := fun s u=>c (rowAt m s (by omega),φ u-(s:ZMod n))
  have hshift (u : ZMod p) : φ (u+1)=φ u+2 := by
    rw [map_add,show φ 1=2 from doubleHom_one hd]
  refine ⟨f,?_,?_,?_⟩
  · intro s hs hs' u
    let i := rowAt m s (by omega)
    let k := rowAt m (s+1) (by omega)
    let j : ZMod n := φ u-(s:ZMod n)
    have hik : i.val+1=k.val := rowAt_next (by omega) hs hs'
    have hik' : i≠k := by intro h; rw [h] at hik; omega
    have h1 : f (s+1) (u+1)=c (k,j+1) := by
      dsimp [f,k,j]
      rw [hshift,Nat.cast_add,Nat.cast_one]
      congr 2
      ring
    have h2 : f (s+1) u=c (k,j-1) := by
      dsimp [f,k,j]
      rw [Nat.cast_add,Nat.cast_one]
      congr 2
      ring
    rw [h1,h2,show f s u=c (i,j) from rfl]
    constructor
    · exact hc (i,j+1) (k,j+1) (i,j)
        (graph_adj_vertical hn i k _ (Or.inl hik)) ((graph_adj_horizontal hn i j).symm)
        (fun h=>hik' (congrArg Prod.fst h).symm)
    · exact hc (i,j-1) (k,j-1) (i,j)
        (graph_adj_vertical hn i k _ (Or.inl hik))
        (by simpa using graph_adj_horizontal hn i (j-1))
        (fun h=>hik' (congrArg Prod.fst h).symm)
  · intro s hs hs' u
    let i := rowAt m s (by omega)
    let k := rowAt m (s+1) (by omega)
    let l := rowAt m (s+2) (by omega)
    let j : ZMod n := φ u-(s:ZMod n)
    have hik : i.val+1=k.val := rowAt_next (by omega) hs (by omega)
    have hkl : k.val+1=l.val := rowAt_next (by omega) (by omega) hs'
    have hil : l≠i := by intro h; rw [h] at hkl; omega
    have h1 : f (s+2) (u+1)=c (l,j) := by
      dsimp [f,l,j]
      rw [hshift,Nat.cast_add,Nat.cast_ofNat]
      congr 2
      ring
    rw [h1,show f s u=c (i,j) from rfl]
    exact hc (k,j) (l,j) (i,j)
      (graph_adj_vertical hn k l _ (Or.inl hkl))
      (graph_adj_vertical hn k i _ (Or.inr hik))
      (fun h=>hil (congrArg Prod.fst h))
  · intro s hs hs' u
    let i := rowAt m s (by omega)
    let j : ZMod n := φ u-(s:ZMod n)
    have h1 : f s (u+1)=c (i,j+2) := by
      dsimp [f,i,j]
      rw [hshift]
      congr 2
      ring
    rw [h1,show f s u=c (i,j) from rfl]
    exact hc (i,j+1) (i,j+2) (i,j)
      (by rw [show j+2=j+1+1 by ring]; exact graph_adj_horizontal hn i (j+1))
      ((graph_adj_horizontal hn i j).symm)
      (by intro h; exact no_two_zero hn (by have he := congrArg Prod.snd h; change j+2=j at he; linear_combination he))

omit [NeZero p] in
theorem king_to_graph (_hm : 3≤m) (hn : 3≤n) (ψ : ZMod n → ZMod p)
    (hψ : ∀ x, ψ (x+2)=ψ x+1) (F : ℕ → ZMod p → V) (hF : KingColor m p F) :
    ∃ c : Site m n → V, GraphInjective c := by
  let c : Site m n → V := fun q=>F (q.1.val+1) (ψ (q.2+(q.1.val+1:ℕ)))
  refine ⟨c,?_⟩
  intro v x y hx hy hxy
  let i := v.1
  let j := v.2
  let s := i.val+1
  let u := ψ (j+(s:ZMod n)-1)
  have hs : 1≤s := by dsimp [s]; omega
  have hs' : s≤m := by dsimp [s]; have := i.isLt; omega
  have hU : ψ (j+(s:ZMod n)+1)=u+1 := by
    rw [show j+(s:ZMod n)+1=j+(s:ZMod n)-1+2 by ring,hψ]
  have types (q : Site m n) (hq : (actualCylinder m n).Adj v q) :
      (q.1=i ∧ q.2=j-1 ∧ c q=F s u) ∨
      (q.1=i ∧ q.2=j+1 ∧ c q=F s (u+1)) ∨
      (q.1.val+1=i.val ∧ q.2=j ∧ 2≤s ∧ c q=F (s-1) u) ∨
      (i.val+1=q.1.val ∧ q.2=j ∧ s<m ∧ c q=F (s+1) (u+1)) := by
    have h := (actualCylinder_adj hn v q).mp hq
    rw [neighbors_member] at h
    rcases h with ⟨hi,hj|hj⟩ | ⟨hi|hi,hj⟩
    · exact Or.inl ⟨hi,hj,by dsimp [c,s,u]; rw [hi,hj]; congr 2; ring⟩
    · exact Or.inr (Or.inl ⟨hi,hj,by dsimp [c]; rw [hi,hj]; change F s (ψ (j+1+(s:ZMod n)))=F s (u+1); rw [show j+1+(s:ZMod n)=j+(s:ZMod n)+1 by ring,hU]⟩)
    · have hsi : q.1.val+1=s-1 := by dsimp [s]; omega
      refine Or.inr (Or.inr (Or.inl ⟨hi,hj,by dsimp [s]; omega,?_⟩))
      dsimp [c]
      rw [hsi,hj]
      congr 2
      rw [Nat.cast_sub hs,Nat.cast_one]
      ring
    · have hsi : q.1.val+1=s+1 := by dsimp [s]; omega
      refine Or.inr (Or.inr (Or.inr ⟨hi,hj,by dsimp [s]; have := q.1.isLt; omega,?_⟩))
      dsimp [c]
      rw [hsi,hj,Nat.cast_add,Nat.cast_one,←add_assoc,hU]
  have hLR := hF.2.2 s hs hs' u
  have hNL (h : 2≤s) : F s u≠F (s-1) u := by
    have he := (hF.1 (s-1) (by omega) (by omega) u).2
    rwa [show s-1+1=s by omega] at he
  have hNR (h : 2≤s) : F s (u+1)≠F (s-1) u := by
    have he := (hF.1 (s-1) (by omega) (by omega) u).1
    rwa [show s-1+1=s by omega] at he
  have hLS (h : s<m) : F (s+1) (u+1)≠F s u := (hF.1 s hs h u).1
  have hRS (h : s<m) : F (s+1) (u+1)≠F s (u+1) := (hF.1 s hs h (u+1)).2
  have hNS (h : 2≤s) (h' : s<m) : F (s+1) (u+1)≠F (s-1) u := by
    have he := hF.2.1 (s-1) (by omega) (by omega) u
    rwa [show s-1+2=s+1 by omega] at he
  rcases types x hx with ⟨hx1,hx2,hx3⟩|⟨hx1,hx2,hx3⟩|⟨hx1,hx2,hxb,hx3⟩|⟨hx1,hx2,hxb,hx3⟩ <;>
    rcases types y hy with ⟨hy1,hy2,hy3⟩|⟨hy1,hy2,hy3⟩|⟨hy1,hy2,hyb,hy3⟩|⟨hy1,hy2,hyb,hy3⟩ <;>
    rw [hx3,hy3]
  all_goals first
    | exact hLR
    | exact hLR.symm
    | exact hNL (by assumption)
    | exact (hNL (by assumption)).symm
    | exact hNR (by assumption)
    | exact (hNR (by assumption)).symm
    | exact hLS (by assumption)
    | exact (hLS (by assumption)).symm
    | exact hRS (by assumption)
    | exact (hRS (by assumption)).symm
    | exact hNS (by assumption) (by assumption)
    | exact (hNS (by assumption) (by assumption)).symm
    | exfalso
      apply hxy
      apply Prod.ext
      · apply Fin.ext
        first | rw [hx1,hy1] | omega
      · rw [hx2,hy2]

omit [NeZero n] in
theorem odd_projection (hn : n%2=1) :
    ∃ ψ : ZMod n → ZMod n, ∀ x, ψ (x+2)=ψ x+1 := by
  let a : ZMod n := (((n+1)/2:ℕ):ZMod n)
  have ha : a*2=1 := by
    have hh : ((((n+1)/2*2:ℕ):ZMod n))=1 := by
      rw [show (n+1)/2*2=n+1 by omega,Nat.cast_add,Nat.cast_one]
      simp
    simpa only [a,Nat.cast_mul,Nat.cast_ofNat] using hh
  exact ⟨fun x=>a*x,fun x=>by change a*(x+2)=a*x+1; rw [mul_add,ha]⟩

theorem even_projection {p : ℕ} [NeZero p] (hp : 2≤p) :
    ∃ ψ : ZMod (2*p) → ZMod p, ∀ x, ψ (x+2)=ψ x+1 := by
  let ψ : ZMod (2*p) → ZMod p := fun x=>((x.val/2:ℕ):ZMod p)
  refine ⟨ψ,?_⟩
  intro x
  have hx := ZMod.val_lt x
  have h2 : (2:ZMod (2*p)).val=2 := by
    change ((2:ℕ):ZMod (2*p)).val=2
    rw [ZMod.val_natCast,Nat.mod_eq_of_lt (by omega)]
  have he : (x+2).val=(x.val+2)%(2*p) := by rw [ZMod.val_add,h2]
  dsimp [ψ]
  rw [he]
  by_cases h : x.val+2<2*p
  · rw [Nat.mod_eq_of_lt h,show (x.val+2)/2=x.val/2+1 by omega,Nat.cast_add,Nat.cast_one]
  · have hv : x.val+2<2*p+2*p := by omega
    have hmod : (x.val+2)%(2*p)=x.val+2-2*p := by
      rw [Nat.mod_eq_sub_mod (by omega : 2*p≤x.val+2),Nat.mod_eq_of_lt (by omega)]
    rw [hmod,show (x.val+2-2*p)/2=0 by omega,show x.val/2=p-1 by omega,Nat.cast_zero,
      Nat.cast_sub (by omega : 1≤p),Nat.cast_one]
    simp

theorem graph_four_classification (hm : 3≤m) (hn : 3≤n) :
    (∃ c : Site m n → V, GraphInjective c) ↔
      let p := if n%2=0 then n/2 else n
      p%2=0 ∨ m<p := by
  dsimp
  by_cases he : n%2=0
  · rw [if_pos he]
    generalize hpdef : n/2=p
    have hp : 2≤p := by omega
    have hn' : n=2*p := by omega
    letI : NeZero p := ⟨by omega⟩
    change (∃ c : Site m n → V, GraphInjective c) ↔ p%2=0 ∨ m<p
    constructor
    · rintro ⟨c,hc⟩
      have hd : n∣2*p := by rw [←hn']
      exact (king_classification hm hp).mp (graph_to_king hm hn hd c hc)
    · intro h
      obtain ⟨F,hF⟩ := (king_classification hm hp).mpr h
      obtain ⟨ψ,hψ⟩ := even_projection hp
      have hg : ∃ c : Site m (2*p) → V, GraphInjective c :=
        king_to_graph hm (by omega) ψ hψ F hF
      subst n
      exact hg
  · rw [if_neg he]
    constructor
    · rintro ⟨c,hc⟩
      have hd : n∣2*n := by exact dvd_mul_left n 2
      exact (king_classification hm (by omega)).mp (graph_to_king hm hn hd c hc)
    · intro h
      obtain ⟨F,hF⟩ := (king_classification hm (by omega)).mpr h
      obtain ⟨ψ,hψ⟩ := odd_projection (by omega : n%2=1)
      exact king_to_graph hm hn ψ hψ F hF

end Graph
end CylinderInjective

#print axioms CylinderInjective.graph_adj_horizontal
#print axioms CylinderInjective.graph_adj_vertical
#print axioms CylinderInjective.rowAt_val
#print axioms CylinderInjective.rowAt_next
#print axioms CylinderInjective.doubleHom_one
#print axioms CylinderInjective.no_two_zero
#print axioms CylinderInjective.graph_to_king
#print axioms CylinderInjective.king_to_graph
#print axioms CylinderInjective.odd_projection
#print axioms CylinderInjective.even_projection
#print axioms CylinderInjective.graph_four_classification
