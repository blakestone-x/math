import Mathlib.ModelTheory.Semantics
import Mathlib.Data.Int.Basic
import Mathlib.Data.Fin.Basic
import Mathlib.Data.Fintype.Basic
import Mathlib.Data.Set.Finite.Basic
import Mathlib.Logic.Function.Basic
import Mathlib.Tactic
namespace H94
open Classical
noncomputable section
structure RelGraph (X:Type*) where
  E : X→X→Prop
  U : X→Prop
def IsHom {X Y:Type*} (A:RelGraph X) (B:RelGraph Y) (f:X→Y) : Prop :=
  (∀ x y,A.E x y→B.E (f x) (f y)) ∧ (∀ x,A.U x→B.U (f x))
def HomExists {X Y:Type*} (A:RelGraph X) (B:RelGraph Y) : Prop :=
  ∃ f:X→Y,IsHom A B f
def HomEquiv {X Y:Type*} (A:RelGraph X) (B:RelGraph Y) : Prop :=
  HomExists A B ∧ HomExists B A
def Poly {X:Type*} (A:RelGraph X) (k:ℕ) (f:(Fin k→X)→X) : Prop :=
  (∀ x y,(∀ i,A.E (x i) (y i))→A.E (f x) (f y)) ∧
  (∀ x,(∀ i,A.U (x i))→A.U (f x))
abbrev FiniteVertex := Σ n:ℕ,ℕ × Fin (n+1)
abbrev Domain (t:Bool) := FiniteVertex ⊕ {_z:ℤ // t=true}
def component {t:Bool} : Domain t→Option (ℕ × ℕ)
  | Sum.inl ⟨n,c,_⟩ => some (n,c)
  | Sum.inr _=>none
def coord {t:Bool} : Domain t→ℤ
  | Sum.inl ⟨_,_,i⟩ => i.val
  | Sum.inr z=>z.val
def edge {t:Bool} (x y:Domain t) : Prop :=
  component x=component y ∧ coord y=coord x+1
def forest (t mark:Bool) : RelGraph (Domain t) where
  E:=edge
  U:=fun x=>mark=true∧component x=none
def B := forest true false
def C := forest true true
def B0 := forest false false
def zvertex (z:ℤ) : Domain true := Sum.inr ⟨z,rfl⟩
def finiteVertex {t:Bool} (n c:ℕ) (i:Fin (n+1)) : Domain t := Sum.inl ⟨n,c,i⟩
theorem component_finite {t:Bool} (n c:ℕ) (i:Fin (n+1)) :
    component (finiteVertex (t:=t) n c i)=some (n,c) := rfl
theorem coord_finite {t:Bool} (n c:ℕ) (i:Fin (n+1)) :
    coord (finiteVertex (t:=t) n c i)=i.val := rfl
theorem component_z (z:ℤ) : component (zvertex z)=none := rfl
theorem coord_z (z:ℤ) : coord (zvertex z)=z := rfl
theorem vertex_inj {t:Bool} {x y:Domain t} (hc:component x=component y) (hi:coord x=coord y) : x=y := by
  cases x with
  | inl x =>
    cases y with
    | inr y=>simp [component] at hc
    | inl y =>
      rcases x with ⟨n,c,i⟩
      rcases y with ⟨m,d,j⟩
      change some (n,c)=some (m,d) at hc
      have H := Option.some.inj hc
      have Hn:n=m := congrArg Prod.fst H
      have Hc:c=d := congrArg Prod.snd H
      subst m
      subst d
      have hij:i=j:=Fin.ext (by change (i.val:ℤ)=(j.val:ℤ) at hi; exact_mod_cast hi)
      subst j
      rfl
  | inr x =>
    cases y with
    | inl y=>simp [component] at hc
    | inr y =>
      have h:x=y:=Subtype.ext hi
      subst y
      rfl
theorem no_infinite_forward_finite {t:Bool} (w:ℕ→Domain t)
    (hw:∀ m,edge (w m) (w (m+1))) : component (w 0)=none := by
  have hc:∀ m,component (w m)=component (w 0) := by
    intro m
    induction m with
    | zero=>rfl
    | succ m ih=>exact ((hw m).1.symm.trans ih)
  have hcoord:∀ m,coord (w m)=coord (w 0)+m := by
    intro m
    induction m with
    | zero=>simp
    | succ m ih=>rw [(hw m).2,ih]; push_cast; ring
  cases he:w 0 with
  | inr z=>rfl
  | inl x =>
    rcases x with ⟨n,c,i⟩
    cases hN:w (n+1) with
    | inr z =>
      have H:=hc (n+1)
      rw [hN,he] at H
      simp [component] at H
    | inl y =>
      rcases y with ⟨m,d,j⟩
      have H:=hc (n+1)
      rw [hN,he] at H
      change some (m,d)=some (n,c) at H
      have Hm:m=n:=congrArg Prod.fst (Option.some.inj H)
      subst m
      have H':=hcoord (n+1)
      rw [hN,he] at H'
      change (j.val:ℤ)=(i.val:ℤ)+(n+1:ℕ) at H'
      have hj:=j.isLt
      omega

theorem B_C_poly_eq {k:ℕ} (hk:0<k) (f:(Fin k→Domain true)→Domain true) :
    Poly B k f ↔ Poly C k f := by
  constructor
  · intro h
    refine ⟨h.1,?_⟩
    intro x hx
    let w:ℕ→Domain true:=fun m=>f (fun i=>zvertex (coord (x i)+m))
    have hw:∀ m,edge (w m) (w (m+1)) := by
      intro m
      apply h.1
      intro i
      change edge (zvertex (coord (x i)+m)) (zvertex (coord (x i)+(m+1:ℕ)))
      exact ⟨rfl,by simp [coord_z]; ring⟩
    have h0:w 0=f x := by
      dsimp [w]
      congr 1
      funext i
      apply vertex_inj
      · exact (hx i).2.symm
      · simp [coord_z]
    have H:=no_infinite_forward_finite w hw
    rw [h0] at H
    exact ⟨rfl,H⟩
  · intro h
    refine ⟨h.1,?_⟩
    intro x hx
    exact False.elim (Bool.false_ne_true ((hx ⟨0,hk⟩).1))

theorem Z_hom_B : HomExists ({ E:=fun x y:ℤ=>y=x+1,U:=fun _=>False }:RelGraph ℤ) B := by
  refine ⟨zvertex,?_,?_⟩
  · intro x y h
    exact ⟨rfl,h⟩
  · intro x h; contradiction

theorem no_B_to_B0 : ¬HomExists B B0 := by
  rintro ⟨f,h⟩
  let w:ℕ→Domain false := fun m=>f (zvertex m)
  have hw : ∀ m,edge (w m) (w (m+1)) := by
    intro m
    apply h.1
    exact ⟨rfl,by change ((m+1:ℕ):ℤ)=(m:ℤ)+1; push_cast; rfl⟩
  have H:=no_infinite_forward_finite w hw
  cases he:w 0 with
  | inl x=>rcases x with ⟨n,c,i⟩; rw [he] at H; contradiction
  | inr z=>exact Bool.false_ne_true z.property

theorem B0_into_B : HomExists B0 B := by
  let f:Domain false→Domain true:=fun x=>match x with | Sum.inl v=>Sum.inl v | Sum.inr z=>False.elim (Bool.false_ne_true z.property)
  refine ⟨f,?_,?_⟩
  · intro x y h
    cases x with
    | inr z=>exact False.elim (Bool.false_ne_true z.property)
    | inl x=>
      cases y with
      | inr z=>exact False.elim (Bool.false_ne_true z.property)
      | inl y=>exact h
  · intro x h
    exact False.elim (Bool.false_ne_true h.1)
end
end H94

#print axioms H94.RelGraph
#print axioms H94.IsHom
#print axioms H94.HomExists
#print axioms H94.HomEquiv
#print axioms H94.Poly
#print axioms H94.FiniteVertex
#print axioms H94.Domain
#print axioms H94.component
#print axioms H94.coord
#print axioms H94.edge
#print axioms H94.forest
#print axioms H94.B
#print axioms H94.C
#print axioms H94.B0
#print axioms H94.zvertex
#print axioms H94.finiteVertex
#print axioms H94.component_finite
#print axioms H94.coord_finite
#print axioms H94.component_z
#print axioms H94.coord_z
#print axioms H94.vertex_inj
#print axioms H94.no_infinite_forward_finite
#print axioms H94.B_C_poly_eq
#print axioms H94.Z_hom_B
#print axioms H94.no_B_to_B0
#print axioms H94.B0_into_B
