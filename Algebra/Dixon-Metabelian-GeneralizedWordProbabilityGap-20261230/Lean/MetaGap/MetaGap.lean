import Mathlib.Algebra.Group.Action.Hom
import Mathlib.GroupTheory.Solvable
import Mathlib.Data.Fintype.Card
import Mathlib.Tactic
open scoped BigOperators commutatorElement
noncomputable section
namespace MetaGap
universe u v w
variable {H:Type u} {C:Type v} {M:Type w} [Group H] [CommGroup C]
  [AddCommGroup M] [DistribMulAction C M]

def Crossed (β:H→*C) (b:H→M):Prop:=∀ x h,b (x*h)=b x+β x•b h

inductive Atom (H:Type u) (C:Type v) (M:Type w) [Group H] [CommGroup C]
    [AddCommGroup M] [DistribMulAction C M]
  | pure (θ:H→*C) (c:M)
  | cross (φ β:H→*C) (b:H→M) (hb:Crossed β b) (c:M)

namespace Atom
def eval (a:Atom H C M) (x:H):M :=
  match a with
  | .pure θ c => θ x•c
  | .cross φ β b _ c => φ x•b x+(φ x*β x)•c

def cost : Atom H C M→ℕ
  | .pure _ _=>1
  | .cross _ _ _ _ _=>2

def weight : Atom H C M→(H→*C)
  | .pure θ _=>θ
  | .cross φ _ _ _ _=>φ

theorem crossed_diff (φ β ψ:H→*C) (b:H→M) (hb:Crossed β b) (h:H) :
    Crossed β (fun x=>φ h•b x-ψ h•b x):=by
  intro x y
  change φ h•b (x*y)-ψ h•b (x*y)=φ h•b x-ψ h•b x+β x•(φ h•b y-ψ h•b y)
  rw [hb x y]
  simp only [smul_add,smul_sub,←mul_smul]
  simp only [mul_comm]
  abel

def diff (ψ:H→*C) (h:H) : Atom H C M→Atom H C M
  | .pure θ c=>.pure θ (θ h•c-ψ h•c)
  | .cross φ β b hb c=>
      .cross φ β (fun x=>φ h•b x-ψ h•b x) (crossed_diff φ β ψ b hb h)
        (φ h•b h+(φ h*β h)•c-ψ h•c)

theorem diff_eval (a:Atom H C M) (ψ:H→*C) (h x:H):
    (a.diff ψ h).eval x=a.eval (x*h)-ψ h•a.eval x:=by
  cases a with
  | pure θ c =>
    simp only [diff,eval,map_mul,smul_sub,←mul_smul]
    simp only [mul_comm]
  | cross φ β b hb c =>
    simp only [diff,eval,map_mul,hb x h,smul_add,smul_sub,←mul_smul]
    simp only [mul_comm,mul_left_comm]
    abel

theorem diff_cost (a:Atom H C M) (ψ:H→*C) (h:H):
    (a.diff ψ h).cost=a.cost:=by cases a <;> rfl

def headDiff (a:Atom H C M) (h:H):List (Atom H C M):=
  match a with
  | .pure _ _=>[]
  | .cross φ β b _ c=>[.pure (φ*β) (φ h•b h+(φ h*β h)•c-φ h•c)]

theorem headDiff_eval (a:Atom H C M) (h x:H):
    ((a.headDiff h).map (fun b=>b.eval x)).sum=a.eval (x*h)-a.weight h•a.eval x:=by
  cases a with
  | pure θ c =>
    simp only [headDiff,List.map_nil,List.sum_nil,eval,weight,map_mul,mul_smul]
    rw [←mul_smul,←mul_smul,mul_comm (θ x)]
    abel
  | cross φ β b hb c =>
    have hh:=diff_eval (.cross φ β b hb c) φ h x
    simpa [headDiff,weight,diff,eval] using hh

theorem headDiff_cost (a:Atom H C M) (h:H):
    ((a.headDiff h).map cost).sum+1=a.cost:=by cases a <;> rfl

end Atom
def evalList (L:List (Atom H C M)) (x:H):M:=(L.map (fun a=>a.eval x)).sum
def costList (L:List (Atom H C M)):ℕ:=(L.map Atom.cost).sum

theorem evalList_append (A B:List (Atom H C M)) (x:H):
    evalList (A++B) x=evalList A x+evalList B x:=by simp [evalList]

theorem evalList_diff (L:List (Atom H C M)) (ψ:H→*C) (h x:H):
    evalList (L.map (Atom.diff ψ h)) x=evalList L (x*h)-ψ h•evalList L x:=by
  induction L with
  | nil => simp [evalList]
  | cons a L ih =>
    change (a.diff ψ h).eval x+evalList (L.map (Atom.diff ψ h)) x=
      a.eval (x*h)+evalList L (x*h)-ψ h•(a.eval x+evalList L x)
    rw [Atom.diff_eval,ih,smul_add]
    abel

theorem costList_diff (L:List (Atom H C M)) (ψ:H→*C) (h:H):
    costList (L.map (Atom.diff ψ h))=costList L:=by
  induction L with
  | nil => rfl
  | cons a L ih =>
    change (a.diff ψ h).cost+costList (L.map (Atom.diff ψ h))=a.cost+costList L
    rw [Atom.diff_cost,ih]

def shorten (a:Atom H C M) (L:List (Atom H C M)) (h:H):List (Atom H C M):=
    a.headDiff h++L.map (Atom.diff a.weight h)

theorem shorten_eval (a:Atom H C M) (L:List (Atom H C M)) (h x:H):
    evalList (shorten a L h) x=evalList (a::L) (x*h)-a.weight h•evalList (a::L) x:=by
  unfold shorten
  rw [evalList_append,evalList_diff]
  change ((a.headDiff h).map (fun b=>b.eval x)).sum+
      (evalList L (x*h)-a.weight h•evalList L x)=
    a.eval (x*h)+evalList L (x*h)-a.weight h•(a.eval x+evalList L x)
  rw [Atom.headDiff_eval,smul_add]
  abel

theorem shorten_cost (a:Atom H C M) (L:List (Atom H C M)) (h:H):
    costList (shorten a L h)+1=costList (a::L):=by
  change ((a.headDiff h++L.map (Atom.diff a.weight h)).map Atom.cost).sum+1=a.cost+costList L
  rw [List.map_append,List.sum_append]
  change ((a.headDiff h).map Atom.cost).sum+costList (L.map (Atom.diff a.weight h))+1=_
  rw [costList_diff]
  have hh:=Atom.headDiff_cost a h
  omega

section Supports
variable [Fintype H] [DecidableEq H]
def support (f:H→M):Finset H:=by classical exact Finset.univ.filter fun x=>f x≠0

omit [Group H] [DecidableEq H] in
theorem mem_support (f:H→M) (x:H):x∈support f↔f x≠0:=by classical simp [support]

omit [DecidableEq H] in
theorem support_shift (f:H→M) (h:H):
    (support (fun x=>f (x*h))).card=(support f).card:=by
  classical
  have hh:support (fun x=>f (x*h))=(support f).map (Equiv.mulRight h).symm.toEmbedding:=by
    ext x
    rw [mem_support,Finset.mem_map]
    constructor
    · intro hx
      exact ⟨x*h,(mem_support f _).2 hx,by simp [Equiv.mulRight]⟩
    · rintro ⟨y,hy,he⟩
      have hxy:x*h=y:=by
        change (Equiv.mulRight h).symm y=x at he
        exact ((Equiv.symm_apply_eq _).1 he).symm
      exact hxy ▸ (mem_support f y).1 hy
  rw [hh,Finset.card_map]

theorem support_diff_bound (f:H→M) (ψ:H→*C) (h:H):
    (support (fun x=>f (x*h)-ψ h•f x)).card≤2*(support f).card:=by
  classical
  have hh:support (fun x=>f (x*h)-ψ h•f x)⊆support (fun x=>f (x*h))∪support f:=by
    intro x hx
    rw [mem_support] at hx
    rw [Finset.mem_union,mem_support,mem_support]
    by_contra hn
    push Not at hn
    exact hx (by rw [hn.1,hn.2,smul_zero,sub_zero])
  calc
    _ ≤ _:=Finset.card_le_card hh
    _ ≤ (support (fun x=>f (x*h))).card+(support f).card:=Finset.card_union_le _ _
    _ = _:=by rw [support_shift]; omega

omit [DecidableEq H] in
theorem support_full_of_no_diff (f:H→M) (ψ:H→*C)
    (hf:∃ x,f x≠0) (hd:∀h x,f (x*h)-ψ h•f x=0):
    (support f).card=Fintype.card H:=by
  classical
  obtain ⟨a,ha⟩:=hf
  have hh: support f=Finset.univ:=by
    ext y
    simp only [mem_support,Finset.mem_univ,iff_true]
    have h:=sub_eq_zero.1 (hd (a⁻¹*y) a)
    rw [show a*(a⁻¹*y)=y by group] at h
    intro hz
    rw [hz] at h
    have he:=congrArg (fun m:M=>(ψ (a⁻¹*y))⁻¹•m) h
    simp only [smul_zero,←mul_smul,inv_mul_cancel,one_smul] at he
    exact ha he.symm
  rw [hh,Finset.card_univ]

/-- Actual finite-difference support theorem. A pure atom has weight one,
    and a crossed atom plus its companion pure weight has weight two. -/
theorem support_list_bound (L:List (Atom H C M)) (hf:∃x,evalList L x≠0):
    Fintype.card H≤2^(costList L)*(support (evalList L)).card:=by
  generalize hn:costList L=n
  induction n using Nat.strong_induction_on generalizing L with
  | h n ih =>
    cases L with
    | nil => obtain ⟨x,hx⟩:=hf; simp [evalList] at hx
    | cons a L =>
      by_cases hd:∀h x,evalList (a::L) (x*h)-a.weight h•evalList (a::L) x=0
      · rw [support_full_of_no_diff _ a.weight hf hd]
        exact Nat.le_mul_of_pos_left _ (pow_pos (by norm_num) _)
      · push Not at hd
        obtain ⟨h,x,hx⟩:=hd
        let L':=shorten a L h
        have hcost:costList L'+1=n:=(shorten_cost a L h).trans hn
        have hlt:costList L'<n:=by omega
        have hnon:∃ y,evalList L' y≠0:=⟨x,by simpa only [L',shorten_eval] using hx⟩
        have hbd:=ih (costList L') hlt L' hnon rfl
        have hD:(support (evalList L')).card≤2*(support (evalList (a::L))).card:=by
          have he:evalList L'=(fun x=>evalList (a::L) (x*h)-a.weight h•evalList (a::L) x):=funext (shorten_eval a L h)
          rw [he]
          exact support_diff_bound _ a.weight h
        calc
          _ ≤ 2^(costList L')*(support (evalList L')).card:=hbd
          _ ≤ 2^(costList L')*(2*(support (evalList (a::L))).card):=Nat.mul_le_mul_left _ hD
          _ = _:=by rw [←hcost,pow_succ]; ring

end Supports
namespace Atom
theorem crossed_scale (β:H→*C) (b:H→M) (hb:Crossed β b) (c:C):
    Crossed β (fun x=>c•b x):=by
  intro x y
  change c•b (x*y)=c•b x+β x•(c•b y)
  rw [hb x y,smul_add,←mul_smul,←mul_smul,mul_comm c]

def scale (c:C) (θ:H→*C):Atom H C M→Atom H C M
  | .pure φ a=>.pure (θ*φ) (c•a)
  | .cross φ β b hb a=>.cross (θ*φ) β (fun x=>c•b x) (crossed_scale β b hb c) (c•a)

theorem scale_eval (a:Atom H C M) (c:C) (θ:H→*C) (x:H):
    (a.scale c θ).eval x=(c*θ x)•a.eval x:=by
  cases a <;> simp only [scale,eval,MonoidHom.mul_apply,smul_add,←mul_smul] <;>
    simp only [mul_comm,mul_left_comm]

theorem scale_cost (a:Atom H C M) (c:C) (θ:H→*C): (a.scale c θ).cost=a.cost:=by cases a <;> rfl
end Atom

theorem evalList_scale (L:List (Atom H C M)) (c:C) (θ:H→*C) (x:H):
    evalList (L.map (Atom.scale c θ)) x=(c*θ x)•evalList L x:=by
  induction L with
  | nil => simp [evalList]
  | cons a L ih =>
    change (a.scale c θ).eval x+evalList (L.map (Atom.scale c θ)) x=(c*θ x)•(a.eval x+evalList L x)
    rw [Atom.scale_eval,ih,smul_add]

theorem costList_scale (L:List (Atom H C M)) (c:C) (θ:H→*C):
    costList (L.map (Atom.scale c θ))=costList L:=by
  induction L with
  | nil=>rfl
  | cons a L ih =>
    change (a.scale c θ).cost+costList (L.map (Atom.scale c θ))=a.cost+costList L
    rw [Atom.scale_cost,ih]

section Words
universe z
variable {G:Type u} [Group G] {ι:Type z}

inductive Letter (G:Type u) (ι:Type z)
  | pos (i:ι)
  | neg (i:ι)
  | const (g:G)

def letterEval (l:Letter G ι) (x:ι→G):G:=
  match l with | .pos i=>x i | .neg i=>(x i)⁻¹ | .const g=>g

def wordEval (L:List (Letter G ι)) (x:ι→G):G:=
  match L with | []=>1 | l::L=>letterEval l x*wordEval L x

def evalHom (i:ι):(ι→G)→*G where
  toFun x:=x i
  map_one':=rfl
  map_mul' _ _:=rfl

variable (α:G→*C) (b:G→M) (hb:Crossed α b)

include hb in
theorem crossed_one : b 1=0:=by
  have hh:=hb 1 1
  rw [one_mul, map_one,one_smul] at hh
  have he:b 1+0=b 1+b 1:=by simpa using hh
  exact (add_left_cancel he).symm

include hb in
theorem crossed_inv (g:G): b g⁻¹= -(α g⁻¹•b g):=by
  have hh:=hb g⁻¹ g
  rw [inv_mul_cancel,crossed_one α b hb] at hh
  exact eq_neg_of_add_eq_zero_left hh.symm

def letterAction (l:Letter G ι): C×((ι→G)→*C):=
  match l with
  | .pos i=>⟨1,α.comp (evalHom i)⟩
  | .neg i=>⟨1,(α.comp (evalHom i))⁻¹⟩
  | .const g=>⟨α g,1⟩

theorem letterAction_eval (l:Letter G ι) (x:ι→G):
    α (letterEval l x)= (letterAction α l).1*(letterAction α l).2 x:=by
  cases l <;> simp [letterAction,letterEval,evalHom]

def pullCross (i:ι): (ι→G)→M:=fun x=>b (x i)
include hb in
theorem pullCross_property (i:ι):Crossed (α.comp (evalHom i)) (pullCross b i):=by
  intro x y
  exact hb (x i) (y i)
include hb in
theorem negCross_property (i:ι):Crossed (α.comp (evalHom i)) (fun x:ι→G=>-pullCross b i x):=by
  intro x y
  change -b (x i*y i)= -b (x i)+α (x i)•(-b (y i))
  rw [hb,neg_add,smul_neg]

def letterAtom (l:Letter G ι):Atom (ι→G) C M:=
  match l with
  | .pos i=>.cross 1 (α.comp (evalHom i)) (pullCross b i) (pullCross_property α b hb i) 0
  | .neg i=>.cross (α.comp (evalHom i))⁻¹ (α.comp (evalHom i))
      (fun x=>-pullCross b i x) (negCross_property α b hb i) 0
  | .const g=>.pure 1 (b g)

theorem letterAtom_eval (l:Letter G ι) (x:ι→G):
    (letterAtom α b hb l).eval x=b (letterEval l x):=by
  cases l with
  | pos i => simp [letterAtom,Atom.eval,pullCross,letterEval]
  | neg i => simp [letterAtom,Atom.eval,pullCross,letterEval,crossed_inv α b hb,evalHom,smul_neg]
  | const g=>simp [letterAtom,Atom.eval,letterEval]

theorem letterAtom_cost (l:Letter G ι):(letterAtom α b hb l).cost≤2:=by cases l <;> simp [letterAtom,Atom.cost]

def parseWord (L:List (Letter G ι)):List (Atom (ι→G) C M):=
  match L with
  | []=>[]
  | l::L=>letterAtom α b hb l::(parseWord L).map (Atom.scale (letterAction α l).1 (letterAction α l).2)

theorem parseWord_eval (L:List (Letter G ι)) (x:ι→G):
    evalList (parseWord α b hb L) x=b (wordEval L x):=by
  induction L with
  | nil => simp [parseWord,evalList,wordEval,crossed_one α b hb]
  | cons l L ih =>
    change (letterAtom α b hb l).eval x+
        evalList ((parseWord α b hb L).map (Atom.scale (letterAction α l).1 (letterAction α l).2)) x=
      b (letterEval l x*wordEval L x)
    rw [letterAtom_eval,evalList_scale,ih,←letterAction_eval,hb]

theorem parseWord_cost (L:List (Letter G ι)):costList (parseWord α b hb L)≤2*L.length:=by
  induction L with
  | nil=>simp [parseWord,costList]
  | cons l L ih=>
    change (letterAtom α b hb l).cost+costList ((parseWord α b hb L).map (Atom.scale (letterAction α l).1 (letterAction α l).2))≤2*(L.length+1)
    rw [costList_scale]
    have hh:=letterAtom_cost α b hb l
    omega

def wordAction (L:List (Letter G ι)):C×((ι→G)→*C):=
  match L with
  | []=>(1,1)
  | l::L=>((letterAction α l).1*(wordAction L).1,(letterAction α l).2*(wordAction L).2)

theorem wordAction_eval (L:List (Letter G ι)) (x:ι→G):
    α (wordEval L x)=(wordAction α L).1*(wordAction α L).2 x:=by
  induction L with
  | nil=>simp [wordEval,wordAction]
  | cons l L ih=>
    change α (letterEval l x*wordEval L x)=
      ((letterAction α l).1*(wordAction α L).1)*(((letterAction α l).2*(wordAction α L).2) x)
    rw [map_mul,letterAction_eval,ih,MonoidHom.mul_apply]
    ac_rfl

end Words
section QuotientSupport
variable [Fintype H]

theorem quotient_support_bound (c:C) (θ:H→*C)
    (hf:∃x,c*θ x≠1):
    Fintype.card H≤2*(support (fun x=>Additive.ofMul (c*θ x))).card:=by
  classical
  let f:H→Additive C:=fun x=>Additive.ofMul (c*θ x)
  change Fintype.card H≤2*(support f).card
  by_cases hθ:∃ h,θ h≠1
  · obtain ⟨h,hh⟩:=hθ
    have hsub:(Finset.univ:Finset H)⊆support f∪support (fun x=>f (x*h)):=by
      intro x _
      rw [Finset.mem_union,mem_support,mem_support]
      change c*θ x≠1 ∨ c*θ (x*h)≠1
      by_contra hn
      push Not at hn
      have he:=hn.2
      rw [map_mul,←mul_assoc,hn.1,one_mul] at he
      exact hh he
    calc
      _ = (Finset.univ:Finset H).card:=Finset.card_univ.symm
      _ ≤ _:=Finset.card_le_card hsub
      _ ≤ (support f).card+(support (fun x=>f (x*h))).card:=Finset.card_union_le _ _
      _ = _:=by rw [support_shift]; omega
  · push Not at hθ
    obtain ⟨x,hx⟩:=hf
    have hc:c≠1:=by simpa [hθ x] using hx
    have he:support f=Finset.univ:=by
      ext y
      simp only [mem_support,Finset.mem_univ,iff_true]
      change c*θ y≠1
      simpa [hθ y] using hc
    rw [he,Finset.card_univ]
    omega

end QuotientSupport

section WordGap
universe z
variable {G:Type u} [Group G] {ι:Type z} [Fintype G] [Fintype ι] [DecidableEq ι]

def failureSet (L:List (Letter G ι)):Finset (ι→G):=by
  classical
  exact Finset.univ.filter fun x=>wordEval L x≠1

theorem mem_failureSet (L:List (Letter G ι)) (x:ι→G):x∈failureSet L↔wordEval L x≠1:=by
  classical simp [failureSet]

/-- Finite-word theorem for any group with a separating cocycle into an
    abelian additive group under a commuting automorphism action. -/
theorem generalized_word_gap_of_cocycle (α:G→*C) (b:G→M) (hb:Crossed α b)
    (hsep:∀g,α g=1→b g=0→g=1)
    (L:List (Letter G ι)) (hL:0<L.length)
    (hbad:∃ x,wordEval L x≠1):
    Fintype.card (ι→G)≤2^(2*L.length)*(failureSet L).card:=by
  classical
  by_cases hα:∃x,α (wordEval L x)≠1
  · let f:(ι→G)→Additive C:=fun x=>Additive.ofMul ((wordAction α L).1*(wordAction α L).2 x)
    have hf:∃ x,(wordAction α L).1*(wordAction α L).2 x≠1:=by
      obtain ⟨x,hx⟩:=hα
      exact ⟨x,by simpa only [←wordAction_eval] using hx⟩
    have hbd:Fintype.card (ι→G)≤2*(support f).card:=quotient_support_bound _ _ hf
    have hsub:support f⊆failureSet L:=by
      intro x hx
      rw [mem_support] at hx
      rw [mem_failureSet]
      change (wordAction α L).1*(wordAction α L).2 x≠1 at hx
      rw [←wordAction_eval] at hx
      intro he
      exact hx (by rw [he,map_one])
    have hpow:2≤2^(2*L.length):=by
      calc
        2=2^1:=by norm_num
        _≤_:=Nat.pow_le_pow_right (by norm_num) (by omega)
    exact hbd.trans (Nat.mul_le_mul hpow (Finset.card_le_card hsub))
  · push Not at hα
    obtain ⟨x,hx⟩:=hbad
    have hnon:∃ y,evalList (parseWord α b hb L) y≠0:=⟨x,by
      rw [parseWord_eval]
      intro he
      exact hx (hsep _ (hα x) he)⟩
    have hbd:=support_list_bound _ hnon
    have hsub:support (evalList (parseWord α b hb L))⊆failureSet L:=by
      intro x hx
      rw [mem_support,parseWord_eval] at hx
      rw [mem_failureSet]
      intro he
      exact hx (by rw [he,crossed_one α b hb])
    have hpow:2^(costList (parseWord α b hb L))≤2^(2*L.length):=
      Nat.pow_le_pow_right (by norm_num) (parseWord_cost α b hb L)
    exact hbd.trans (Nat.mul_le_mul hpow (Finset.card_le_card hsub))

end WordGap
/-- Right translation action on the entire function module; no splitting
    of the original extension is assumed. -/
@[implicit_reducible] def rightShiftAction (B:Type*) (A:Type*) [Group B] [AddCommGroup A]:
    DistribMulAction B (B→A) where
  smul g f z:=f (z*g)
  one_smul f:=by funext z; change f (z*1)=f z; rw [mul_one]
  mul_smul g h f:=by funext z; change f (z*(g*h))=f ((z*g)*h); rw [mul_assoc]
  smul_zero g:=rfl
  smul_add g f k:=rfl

section Meta
universe z
variable {G:Type u} [Group G] [Fintype G] {ι:Type z} [Fintype ι] [DecidableEq ι]

/-- Complete finite metabelian theorem, including nonsplit extensions.
    The hypothesis is the literal Mathlib derived-series condition. -/
theorem metabelian_generalized_word_gap (hm:derivedSeries G 2=⊥)
    (L:List (Letter G ι)) (hL:0<L.length) (hbad:∃x,wordEval L x≠1):
    Fintype.card (ι→G)≤2^(2*L.length)*(failureSet L).card:=by
  classical
  let A:=commutator G
  let B:=G⧸A
  letI : IsMulCommutative B:=Subgroup.Normal.quotient_commutative_iff_commutator_le.2 (le_refl A)
  let gB : Group B:=inferInstance
  letI : CommGroup B:={gB with
    mul_comm:=fun x y=>mul_comm' x y }
  have hA:⁅A,A⁆=⊥:=by
    rw [derivedSeries_succ,derivedSeries_one] at hm
    exact hm
  let gA : Group A:=inferInstance
  letI : CommGroup A:={gA with
    mul_comm:=fun x y=>by
      apply Subtype.ext
      have hh:=Subgroup.commutator_mem_commutator x.property y.property
      rw [hA] at hh
      exact commutatorElement_eq_one_iff_mul_comm.1 (Subgroup.mem_bot.1 hh) }
  let q:G→*B:=QuotientGroup.mk' A
  have hq:Function.Surjective q:=QuotientGroup.mk'_surjective A
  let s:B→G:=fun z=>Classical.choose (hq z)
  have hs (z:B):q (s z)=z:=Classical.choose_spec (hq z)
  have hker:q.ker=A:=QuotientGroup.ker_mk' A
  let b:G→B→Additive A:=fun g z=>Additive.ofMul
    ⟨s z*g*(s (z*q g))⁻¹,by
      rw [←hker]
      change q (s z*g*(s (z*q g))⁻¹)=1
      rw [map_mul,map_mul,map_inv,hs,hs]
      group⟩
  letI : DistribMulAction B (B→Additive A):=rightShiftAction B (Additive A)
  have hb:Crossed q b:=by
    intro g h
    funext z
    change b (g*h) z=b g z+b h (z*q g)
    apply Additive.toMul.injective
    apply Subtype.ext
    change s z*(g*h)*(s (z*q (g*h)))⁻¹=
      (s z*g*(s (z*q g))⁻¹)*(s (z*q g)*h*(s ((z*q g)*q h))⁻¹)
    rw [map_mul,←mul_assoc z]
    group
  have hsep:∀g,q g=1→b g=0→g=1:=by
    intro g hg hbg
    have hh:=congrArg (fun f:B→Additive A=>f 1) hbg
    have he:=congrArg (fun x:Additive A=>((Additive.toMul x:A):G)) hh
    change s 1*g*(s (1*q g))⁻¹=1 at he
    rw [hg,mul_one] at he
    have ht:=congrArg (fun y:G=>(s 1)⁻¹*y*s 1) he
    simpa [mul_assoc] using ht
  exact generalized_word_gap_of_cocycle q b hb hsep L hL hbad

end Meta
section Probability
universe z
variable {G:Type u} [Group G] [Fintype G] {ι:Type z} [Fintype ι] [DecidableEq ι]

def solutionSet (L:List (Letter G ι)):Finset (ι→G):=by
  classical
  exact Finset.univ.filter fun x=>wordEval L x=1

theorem solution_failure_partition (L:List (Letter G ι)):
    (solutionSet L).card+(failureSet L).card=Fintype.card (ι→G):=by
  classical
  unfold solutionSet failureSet
  rw [←Finset.card_univ]
  exact Finset.card_filter_add_card_filter_not _

def solutionProbability (L:List (Letter G ι)):ℝ :=
    ((solutionSet L).card:ℝ)/Fintype.card (ι→G)

theorem metabelian_uniform_probability_gap (hm:derivedSeries G 2=⊥)
    (L:List (Letter G ι)) (hL:0<L.length):
    (∀x,wordEval L x=1) ∨ solutionProbability L≤1-1/(2:ℝ)^(2*L.length):=by
  classical
  by_cases h:∀x,wordEval L x=1
  · exact Or.inl h
  · right
    push Not at h
    have hbd:=metabelian_generalized_word_gap hm L hL h
    have hbd':(Fintype.card (ι→G):ℝ)≤(2:ℝ)^(2*L.length)*(failureSet L).card:=by exact_mod_cast hbd
    have hn:0<(Fintype.card (ι→G):ℝ):=by exact_mod_cast (Fintype.card_pos (α:=ι→G))
    have hp:0<(2:ℝ)^(2*L.length):=by positivity
    have hfrac:(1:ℝ)/(2:ℝ)^(2*L.length)≤(failureSet L).card/(Fintype.card (ι→G):ℝ):=by
      exact (div_le_div_iff₀ hp hn).2 (by simpa [mul_comm] using hbd')
    have hh:(solutionSet L).card+(failureSet L).card=Fintype.card (ι→G):=solution_failure_partition L
    have hh':((solutionSet L).card:ℝ)+(failureSet L).card=Fintype.card (ι→G):=by exact_mod_cast hh
    have hsum:solutionProbability L+(failureSet L).card/(Fintype.card (ι→G):ℝ)=1:=by
      unfold solutionProbability
      rw [←add_div,hh',div_self hn.ne']
    linarith only [hsum,hfrac]

end Probability
end MetaGap

#print axioms MetaGap.Atom.crossed_diff
#print axioms MetaGap.Atom.diff_eval
#print axioms MetaGap.Atom.diff_cost
#print axioms MetaGap.Atom.headDiff_eval
#print axioms MetaGap.Atom.headDiff_cost
#print axioms MetaGap.evalList_append
#print axioms MetaGap.evalList_diff
#print axioms MetaGap.costList_diff
#print axioms MetaGap.shorten_eval
#print axioms MetaGap.shorten_cost
#print axioms MetaGap.mem_support
#print axioms MetaGap.support_shift
#print axioms MetaGap.support_diff_bound
#print axioms MetaGap.support_full_of_no_diff
#print axioms MetaGap.support_list_bound
#print axioms MetaGap.Atom.crossed_scale
#print axioms MetaGap.Atom.scale_eval
#print axioms MetaGap.Atom.scale_cost
#print axioms MetaGap.evalList_scale
#print axioms MetaGap.costList_scale
#print axioms MetaGap.crossed_one
#print axioms MetaGap.crossed_inv
#print axioms MetaGap.letterAction_eval
#print axioms MetaGap.pullCross_property
#print axioms MetaGap.negCross_property
#print axioms MetaGap.letterAtom_eval
#print axioms MetaGap.letterAtom_cost
#print axioms MetaGap.parseWord_eval
#print axioms MetaGap.parseWord_cost
#print axioms MetaGap.wordAction_eval
#print axioms MetaGap.quotient_support_bound
#print axioms MetaGap.mem_failureSet
#print axioms MetaGap.generalized_word_gap_of_cocycle
#print axioms MetaGap.metabelian_generalized_word_gap
#print axioms MetaGap.solution_failure_partition
#print axioms MetaGap.metabelian_uniform_probability_gap
