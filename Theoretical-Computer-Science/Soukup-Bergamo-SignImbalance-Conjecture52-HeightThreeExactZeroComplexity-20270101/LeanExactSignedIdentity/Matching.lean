import Mathlib.Dynamics.PeriodicPts.Lemmas
import Mathlib.Order.Cover
import Mathlib.Tactic
namespace SoukupDiamond
open Function
variable {Q:Type*} [PartialOrder Q] [Fintype Q]

inductive Vertex (Q:Type*)
| low : Q→Vertex Q
| high : Q→Vertex Q
| a | b | c | d
deriving DecidableEq, Fintype

open Vertex

def rel (p₀ p₁:Q) : Vertex Q→Vertex Q→Prop
| low x,high y=>x=y ∨ x⋖y
| a,b=>True
| a,c=>True
| a,d=>True
| a,high _=>True
| b,d=>True
| c,d=>True
| b,high y=>y=p₀
| c,high y=>y=p₁
| _,_=>False

def comparable (p₀ p₁:Q) (x y:Vertex Q):Prop := rel p₀ p₁ x y ∨ rel p₀ p₁ y x

def IsMatching (p₀ p₁:Q) (m:Vertex Q→Vertex Q):Prop :=
  Function.Involutive m ∧ ∀x,comparable p₀ p₁ x (m x)

theorem monotone_bijection_identity (f:Q→Q) (hf:Function.Injective f) (h:∀x,x≤f x) :
    ∀x,f x=x := by
  intro x
  obtain ⟨n,hn,hp⟩:=Function.mem_periodicPts.mp (hf.mem_periodicPts x)
  have H (k:ℕ):f x≤f^[k+1] x := by
    induction k with
    | zero=>simp
    | succ k ih=>
      rw [show k+1+1=k.succ.succ by rfl,Function.iterate_succ_apply']
      exact ih.trans (h _)
  have hn':n-1+1=n:=by omega
  have Hn:=H (n-1)
  rw [hn'] at Hn
  change f^[n] x=x at hp
  rw [hp] at Hn
  exact le_antisymm Hn (h x)

omit [Fintype Q] in
theorem low_partner (p₀ p₁:Q) (m:Vertex Q→Vertex Q) (hm:IsMatching p₀ p₁ m) (x:Q) :
    ∃y:Q,m (low x)=high y ∧ x≤y := by
  have H:=hm.2 (low x)
  cases h:m (low x) with
  | high y=>
    refine ⟨y,rfl,?_⟩
    rw [h] at H
    simp [comparable,rel] at H
    exact H.elim (fun e=>e.le) (fun e=>e.le)
  | low y=>simp [h,comparable,rel] at H
  | a=>simp [h,comparable,rel] at H
  | b=>simp [h,comparable,rel] at H
  | c=>simp [h,comparable,rel] at H
  | d=>simp [h,comparable,rel] at H

theorem core_forced (p₀ p₁:Q) (m:Vertex Q→Vertex Q) (hm:IsMatching p₀ p₁ m) :
    ∀x,m (low x)=high x ∧ m (high x)=low x := by
  let f:Q→Q:=fun x=>Classical.choose (low_partner p₀ p₁ m hm x)
  have hf1 (x:Q):m (low x)=high (f x):=(Classical.choose_spec (low_partner p₀ p₁ m hm x)).1
  have hf2 (x:Q):x≤f x:=(Classical.choose_spec (low_partner p₀ p₁ m hm x)).2
  have hf:Function.Injective f := by
    intro x y he
    have H:m (low x)=m (low y):=by rw [hf1,hf1,he]
    exact Vertex.low.inj (hm.1.injective H)
  have H:=monotone_bijection_identity f hf hf2
  intro x
  have Hx:=hf1 x
  rw [H x] at Hx
  exact ⟨Hx,by rw [←Hx,hm.1]⟩

def plus (x:Vertex Q):Vertex Q :=
  match x with
  | low y=>high y
  | high y=>low y
  | a=>b
  | b=>a
  | c=>d
  | d=>c

def minus (x:Vertex Q):Vertex Q :=
  match x with
  | low y=>high y
  | high y=>low y
  | a=>c
  | c=>a
  | b=>d
  | d=>b

omit [Fintype Q] in
theorem plus_matching (p₀ p₁:Q):IsMatching p₀ p₁ (plus (Q:=Q)) := by
  constructor
  · intro x; cases x <;> rfl
  · intro x; cases x <;> simp [plus,comparable,rel]

omit [Fintype Q] in
theorem minus_matching (p₀ p₁:Q):IsMatching p₀ p₁ (minus (Q:=Q)) := by
  constructor
  · intro x; cases x <;> rfl
  · intro x; cases x <;> simp [minus,comparable,rel]

theorem diamond_partner (p₀ p₁:Q) (m:Vertex Q→Vertex Q) (hm:IsMatching p₀ p₁ m)
    (x:Vertex Q) (hL:∀q,x≠low q) (hH:∀q,x≠high q) :
    m x=a ∨ m x=b ∨ m x=c ∨ m x=d := by
  cases he:m x with
  | low q=>have H:=hm.1 x; rw [he,(core_forced p₀ p₁ m hm q).1] at H; exact False.elim (hH q H.symm)
  | high q=>have H:=hm.1 x; rw [he,(core_forced p₀ p₁ m hm q).2] at H; exact False.elim (hL q H.symm)
  | a=>exact Or.inl rfl
  | b=>exact Or.inr (Or.inl rfl)
  | c=>exact Or.inr (Or.inr (Or.inl rfl))
  | d=>exact Or.inr (Or.inr (Or.inr rfl))

theorem matching_classification (p₀ p₁:Q) (m:Vertex Q→Vertex Q) (hm:IsMatching p₀ p₁ m) :
    m=plus ∨ m=minus := by
  have hA:=diamond_partner p₀ p₁ m hm a (by intro q; simp) (by intro q; simp)
  have hB:=diamond_partner p₀ p₁ m hm b (by intro q; simp) (by intro q; simp)
  have hC:=diamond_partner p₀ p₁ m hm c (by intro q; simp) (by intro q; simp)
  rcases hA with ha|ha|ha|ha
  · have H:=hm.2 a; simp [ha,comparable,rel] at H
  · have hb:m b=a := by have H:=hm.1 a; rwa [ha] at H
    have hc:m c=d := by
      rcases hC with hc|hc|hc|hc
      · have H:=hm.1 c; rw [hc,ha] at H; contradiction
      · have H:=hm.1 c; rw [hc,hb] at H; contradiction
      · have H:=hm.2 c; simp [hc,comparable,rel] at H
      · exact hc
    have hd:m d=c := by have H:=hm.1 c; rwa [hc] at H
    left; funext x; cases x <;> simp only [plus,ha,hb,hc,hd]
    · exact (core_forced p₀ p₁ m hm _).1
    · exact (core_forced p₀ p₁ m hm _).2
  · have hc:m c=a := by have H:=hm.1 a; rwa [ha] at H
    have hb:m b=d := by
      rcases hB with hb|hb|hb|hb
      · have H:=hm.1 b; rw [hb,ha] at H; contradiction
      · have H:=hm.2 b; simp [hb,comparable,rel] at H
      · have H:=hm.1 b; rw [hb,hc] at H; contradiction
      · exact hb
    have hd:m d=b := by have H:=hm.1 b; rwa [hb] at H
    right; funext x; cases x <;> simp only [minus,ha,hb,hc,hd]
    · exact (core_forced p₀ p₁ m hm _).1
    · exact (core_forced p₀ p₁ m hm _).2
  · have hd:m d=a := by have H:=hm.1 a; rwa [ha] at H
    rcases hB with hb|hb|hb|hb
    · have H:=hm.1 b; rw [hb,ha] at H; contradiction
    · have H:=hm.2 b; simp [hb,comparable,rel] at H
    · have H:=hm.2 b; simp [hb,comparable,rel] at H
    · have H:=hm.1 b; rw [hb,hd] at H; contradiction

theorem exactly_two_matchings (p₀ p₁:Q) :
    IsMatching p₀ p₁ (plus (Q:=Q)) ∧ IsMatching p₀ p₁ (minus (Q:=Q)) ∧
      plus (Q:=Q)≠minus ∧ (∀m,IsMatching p₀ p₁ m→m=plus∨m=minus) := by
  exact ⟨plus_matching p₀ p₁,minus_matching p₀ p₁,
    fun h=>by have H:=congrFun h a; simp [plus,minus] at H,matching_classification p₀ p₁⟩

end SoukupDiamond

#print axioms SoukupDiamond.monotone_bijection_identity
#print axioms SoukupDiamond.low_partner
#print axioms SoukupDiamond.core_forced
#print axioms SoukupDiamond.plus_matching
#print axioms SoukupDiamond.minus_matching
#print axioms SoukupDiamond.diamond_partner
#print axioms SoukupDiamond.matching_classification
#print axioms SoukupDiamond.exactly_two_matchings
