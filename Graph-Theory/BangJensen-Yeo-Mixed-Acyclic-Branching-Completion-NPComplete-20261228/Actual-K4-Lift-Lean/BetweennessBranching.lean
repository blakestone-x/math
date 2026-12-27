import MixedBranching
import Mathlib.Tactic

noncomputable section
namespace BetweennessBranching
open MixedBranching

variable {W C : Type*}
structure Instance (W C : Type*) where
  a : C→W
  b : C→W
  c : C→W
  distinct_ab : ∀ i, a i≠b i
  distinct_bc : ∀ i, b i≠c i
  distinct_ac : ∀ i, a i≠c i

inductive Vertex (W C : Type*) where
  | root : Vertex W C
  | old : W→Vertex W C
  | bp : W→Vertex W C
  | bq : W→Vertex W C
  | x : C→Vertex W C
  | y0 : C→Vertex W C
  | y : C→Vertex W C
  | h : C→Vertex W C
  | ua : C→Vertex W C
  | uc : C→Vertex W C
  | za : C→Vertex W C
  | zc : C→Vertex W C

open Vertex

def Fixed (M : Instance W C) : Vertex W C→Vertex W C→Prop
  | root,old _ | root,bp _ | root,bq _ | root,ua _ | root,uc _ => True
  | bp v,bq w | bp v,old w | bq v,old w => v=w
  | x i,old v => v=M.b i
  | old v,y0 i => v=M.b i
  | y0 i,y j | y0 i,h j | y i,h j | ua i,za j | uc i,zc j => i=j
  | za i,old v => v=M.a i
  | zc i,old v => v=M.c i
  | _,_ => False

def Unoriented (M : Instance W C) : Vertex W C→Vertex W C→Prop
  | old v,x i | x i,old v => v=M.a i ∨ v=M.c i
  | y i,ua j | y i,uc j | h i,ua j | h i,uc j => i=j
  | ua j,y i | uc j,y i | ua j,h i | uc j,h i => i=j
  | _,_ => False

def Adj (M : Instance W C) (v w : Vertex W C) : Prop :=
  Fixed M v w ∨ Fixed M w v ∨ Unoriented M v w

def LegalOrder (M : Instance W C) (r : Vertex W C→ℕ) : Prop :=
  (∀ v w, Adj M v w → r v≠r w) ∧ (∀ v w, Fixed M v w → r v<r w)

def Residual (M : Instance W C) (B : Vertex W C→Vertex W C→Prop) (v w : Vertex W C) : Prop :=
  Adj M v w ∧ ¬B v w ∧ ¬B w v

def NonSeparating (M : Instance W C) (r : Vertex W C→ℕ) (B : Vertex W C→Vertex W C→Prop) : Prop :=
  LegalOrder M r ∧ OutCert (Adj M) r root B ∧
    ∀ v, Relation.ReflTransGen (Residual M B) root v

def Betweenness (M : Instance W C) (r : W→ℕ) : Prop :=
  ∀ i, (r (M.a i)<r (M.b i) ∧ r (M.b i)<r (M.c i)) ∨
      (r (M.c i)<r (M.b i) ∧ r (M.b i)<r (M.a i))

theorem adj_symm (M : Instance W C) (v w : Vertex W C) : Adj M v w ↔ Adj M w v := by
  cases v <;> cases w <;> simp [Adj,Fixed,Unoriented]

theorem adj_irrefl (M : Instance W C) (v : Vertex W C) : ¬Adj M v v := by
  cases v <;> simp [Adj,Fixed,Unoriented]

theorem fixed_disjoint (M : Instance W C) (v w : Vertex W C) :
    ¬(Fixed M v w ∧ Fixed M w v) ∧ ¬(Fixed M v w ∧ Unoriented M v w) := by
  cases v <;> cases w <;> simp [Fixed,Unoriented]
  intro he
  rw [he]
  exact ⟨(M.distinct_ab _).symm,M.distinct_bc _⟩

theorem root_forced (M : Instance W C) (r : Vertex W C→ℕ) (hr : LegalOrder M r)
    (B : Vertex W C→Vertex W C→Prop) (s : Vertex W C) (hb : OutCert (Adj M) r s B) : s=root := by
  by_contra hn
  obtain ⟨u,hu,he⟩ := predecessor_exists hb (v:=root) (fun h=>hn h.symm)
  have hf : Fixed M root u := by cases u <;> simp [Adj,Fixed,Unoriented] at hu ⊢
  exact he.not_gt (hr.2 root u hf)
theorem forced_parent (M : Instance W C) (r : Vertex W C→ℕ) (hr : LegalOrder M r)
    (B : Vertex W C→Vertex W C→Prop) (hb : OutCert (Adj M) r root B)
    (v p : Vertex W C) (hv : v≠root)
    (hp : ∀ w, Adj M w v → w=p ∨ Fixed M v w) : B p v := by
  obtain ⟨w,hw,_⟩ := hb.2.2 v hv
  obtain ⟨ha,he⟩ := hb.1 w v hw
  rcases hp w ha with rfl|hf
  · exact hw
  · exact False.elim (he.not_gt (hr.2 v w hf))

theorem forced_y0 (M : Instance W C) (r : Vertex W C→ℕ) (hr : LegalOrder M r)
    (B : Vertex W C→Vertex W C→Prop) (hb : OutCert (Adj M) r root B) (i : C) :
    B (old (M.b i)) (y0 i) := by
  apply forced_parent M r hr B hb _ _ (by intro h; cases h)
  intro w hw
  cases w <;> simp [Adj,Fixed,Unoriented] at hw ⊢
  all_goals exact hw

theorem forced_za (M : Instance W C) (r : Vertex W C→ℕ) (hr : LegalOrder M r)
    (B : Vertex W C→Vertex W C→Prop) (hb : OutCert (Adj M) r root B) (i : C) :
    B (ua i) (za i) := by
  apply forced_parent M r hr B hb _ _ (by intro h; cases h)
  intro w hw
  cases w <;> simp [Adj,Fixed,Unoriented] at hw ⊢
  all_goals exact hw

theorem forced_zc (M : Instance W C) (r : Vertex W C→ℕ) (hr : LegalOrder M r)
    (B : Vertex W C→Vertex W C→Prop) (hb : OutCert (Adj M) r root B) (i : C) :
    B (uc i) (zc i) := by
  apply forced_parent M r hr B hb _ _ (by intro h; cases h)
  intro w hw
  cases w <;> simp [Adj,Fixed,Unoriented] at hw ⊢
  all_goals exact hw

theorem early_inequality (M : Instance W C) (r : Vertex W C→ℕ) (hr : LegalOrder M r)
    (B : Vertex W C→Vertex W C→Prop) (hb : OutCert (Adj M) r root B) (i : C) :
    r (old (M.a i))<r (old (M.b i)) ∨ r (old (M.c i))<r (old (M.b i)) := by
  obtain ⟨w,hw,_⟩ := hb.2.2 (x i) (by intro h; cases h)
  obtain ⟨ha,hlt⟩ := hb.1 _ _ hw
  have hxb := hr.2 (x i) (old (M.b i)) (by rfl)
  cases w <;> simp [Adj,Fixed,Unoriented] at ha
  case old =>
    rcases ha with he|he|he
    · rw [he] at hlt
      exact False.elim (hlt.not_gt hxb)
    · rw [he] at hlt
      exact Or.inl (hlt.trans hxb)
    · rw [he] at hlt
      exact Or.inr (hlt.trans hxb)

def Inside (i : C) : Vertex W C→Prop
  | y0 j | y j | h j | ua j | uc j => j=i
  | _ => False

theorem reach_enters_cut {A : Type*} {R : A→A→Prop} {S : A→Prop} {u v : A}
    (hp : Relation.ReflTransGen R u v) (hu : ¬S u) (hv : S v) :
    ∃ a b, ¬S a ∧ S b ∧ R a b := by
  induction hp with
  | refl => exact False.elim (hu hv)
  | tail h₁ h₂ ih =>
    rename_i a b
    by_cases ha : S a
    · exact ih ha
    · exact ⟨a,b,ha,hv,h₂⟩

theorem boundary_cut (M : Instance W C) (i : C) (a b : Vertex W C)
    (ha : ¬Inside i a) (hb : Inside i b) (hadj : Adj M a b) :
    (a=root ∧ b=ua i) ∨ (a=root ∧ b=uc i) ∨
    (a=old (M.b i) ∧ b=y0 i) ∨ (a=za i ∧ b=ua i) ∨ (a=zc i ∧ b=uc i) := by
  cases a <;> cases b <;> simp [Inside,Adj,Fixed,Unoriented] at ha hb hadj ⊢
  all_goals aesop

theorem cut_root_arc_unused (M : Instance W C) (r : Vertex W C→ℕ)
    (B : Vertex W C→Vertex W C→Prop) (hf : NonSeparating M r B) (i : C) :
    ¬B root (ua i) ∨ ¬B root (uc i) := by
  obtain ⟨a,b,ha,hb,hadj,hn,hn'⟩ := reach_enters_cut (S:=Inside i) (hf.2.2 (y0 i))
    (by simp [Inside]) (by simp [Inside])
  rcases boundary_cut M i a b ha hb hadj with h|h|h|h|h
  · obtain ⟨rfl,rfl⟩ := h; exact Or.inl hn
  · obtain ⟨rfl,rfl⟩ := h; exact Or.inr hn
  · obtain ⟨rfl,rfl⟩ := h; exact False.elim (hn (forced_y0 M r hf.1 B hf.2.1 i))
  · obtain ⟨rfl,rfl⟩ := h; exact False.elim (hn' (forced_za M r hf.1 B hf.2.1 i))
  · obtain ⟨rfl,rfl⟩ := h; exact False.elim (hn' (forced_zc M r hf.1 B hf.2.1 i))

theorem late_inequality_a (M : Instance W C) (r : Vertex W C→ℕ)
    (B : Vertex W C→Vertex W C→Prop) (hf : NonSeparating M r B) (i : C)
    (hn : ¬B root (ua i)) : r (old (M.b i))<r (old (M.a i)) := by
  obtain ⟨w,hw,_⟩ := hf.2.1.2.2 (ua i) (by intro h; cases h)
  obtain ⟨ha,hlt⟩ := hf.2.1.1 _ _ hw
  have hy0 := hf.1.2 (old (M.b i)) (y0 i) (by rfl)
  have hy := hf.1.2 (y0 i) (y i) (by rfl)
  have hh := hf.1.2 (y0 i) (h i) (by rfl)
  have hz := hf.1.2 (ua i) (za i) (by rfl)
  have haz := hf.1.2 (za i) (old (M.a i)) (by rfl)
  cases w <;> simp [Adj,Fixed,Unoriented] at ha
  case root => exact False.elim (hn hw)
  case y => rw [ha] at hlt; omega
  case h => rw [ha] at hlt; omega
  case za => rw [←ha] at hlt; omega

theorem late_inequality_c (M : Instance W C) (r : Vertex W C→ℕ)
    (B : Vertex W C→Vertex W C→Prop) (hf : NonSeparating M r B) (i : C)
    (hn : ¬B root (uc i)) : r (old (M.b i))<r (old (M.c i)) := by
  obtain ⟨w,hw,_⟩ := hf.2.1.2.2 (uc i) (by intro h; cases h)
  obtain ⟨ha,hlt⟩ := hf.2.1.1 _ _ hw
  have hy0 := hf.1.2 (old (M.b i)) (y0 i) (by rfl)
  have hy := hf.1.2 (y0 i) (y i) (by rfl)
  have hh := hf.1.2 (y0 i) (h i) (by rfl)
  have hz := hf.1.2 (uc i) (zc i) (by rfl)
  have hcz := hf.1.2 (zc i) (old (M.c i)) (by rfl)
  cases w <;> simp [Adj,Fixed,Unoriented] at ha
  case root => exact False.elim (hn hw)
  case y => rw [ha] at hlt; omega
  case h => rw [ha] at hlt; omega
  case zc => rw [←ha] at hlt; omega

theorem nonseparating_reverse (M : Instance W C) (r : Vertex W C→ℕ)
    (B : Vertex W C→Vertex W C→Prop) (hf : NonSeparating M r B) :
    Betweenness M (r∘old) := by
  intro i
  have he := early_inequality M r hf.1 B hf.2.1 i
  have hl : r (old (M.b i))<r (old (M.a i)) ∨ r (old (M.b i))<r (old (M.c i)) := by
    rcases cut_root_arc_unused M r B hf i with ha|hc
    · exact Or.inl (late_inequality_a M r B hf i ha)
    · exact Or.inr (late_inequality_c M r B hf i hc)
  change _ ∨ _
  rcases he with he|he <;> rcases hl with hl|hl <;> first | exact Or.inl ⟨he,hl⟩ | exact Or.inr ⟨he,hl⟩ | omega
def AFirst (M : Instance W C) (r : W→ℕ) (i : C) : Prop :=
  r (M.a i)<r (M.c i)

theorem AFirst_bounds (M : Instance W C) (r : W→ℕ) (hB : Betweenness M r) (i : C)
    (ha : AFirst M r i) : r (M.a i)<r (M.b i) ∧ r (M.b i)<r (M.c i) := by
  rcases hB i with h|h
  · exact h
  · unfold AFirst at ha
    omega

theorem CFirst_bounds (M : Instance W C) (r : W→ℕ) (hB : Betweenness M r) (i : C)
    (ha : ¬AFirst M r i) : r (M.c i)<r (M.b i) ∧ r (M.b i)<r (M.a i) := by
  rcases hB i with h|h
  · unfold AFirst at ha
    omega
  · exact h

def scale (r : W→ℕ) (v : W) : ℕ := 10*r v+10

open Classical in
def rank (M : Instance W C) (r : W→ℕ) : Vertex W C→ℕ
  | root => 0
  | old v => scale r v
  | bp _ => 1
  | bq _ => 2
  | x i => if AFirst M r i then scale r (M.a i)+1 else scale r (M.c i)+1
  | y0 i => scale r (M.b i)+1
  | y i => scale r (M.b i)+2
  | h i => scale r (M.b i)+3
  | ua i => if AFirst M r i then scale r (M.a i)-2 else scale r (M.b i)+4
  | uc i => if AFirst M r i then scale r (M.b i)+4 else scale r (M.c i)-2
  | za i => if AFirst M r i then scale r (M.a i)-1 else scale r (M.b i)+5
  | zc i => if AFirst M r i then scale r (M.b i)+5 else scale r (M.c i)-1

theorem rank_fixed (M : Instance W C) (r : W→ℕ) (hB : Betweenness M r) (v w : Vertex W C)
    (hf : Fixed M v w) : rank M r v<rank M r w := by
  classical
  cases v <;> cases w <;> simp [Fixed] at hf
  all_goals try subst_vars
  all_goals simp [rank,scale]
  all_goals split_ifs with hc
  all_goals first | omega | (have hh := AFirst_bounds M r hB _ hc; omega) | (have hh := CFirst_bounds M r hB _ hc; omega)

theorem rank_unoriented (M : Instance W C) (r : W→ℕ) (_hB : Betweenness M r) (v w : Vertex W C)
    (hf : Unoriented M v w) : rank M r v≠rank M r w := by
  classical
  cases v <;> cases w <;> simp [Unoriented] at hf
  all_goals try subst_vars
  all_goals try (rcases hf with hf|hf <;> subst_vars)
  all_goals simp [rank,scale]
  all_goals split_ifs
  all_goals omega

theorem rank_legal (M : Instance W C) (r : W→ℕ) (hB : Betweenness M r) :
    LegalOrder M (rank M r) := by
  refine ⟨?_,rank_fixed M r hB⟩
  intro v w ha
  rcases ha with ha|ha|ha
  · exact (rank_fixed M r hB v w ha).ne
  · exact (rank_fixed M r hB w v ha).ne.symm
  · exact rank_unoriented M r hB v w ha

def Chosen (M : Instance W C) (r : W→ℕ) : Vertex W C→Vertex W C→Prop
  | root,bp _ => True
  | bp v,bq w | bq v,old w => v=w
  | old v,x i => (AFirst M r i ∧ v=M.a i) ∨ (¬AFirst M r i ∧ v=M.c i)
  | old v,y0 i => v=M.b i
  | y0 i,y j | y i,h j | ua i,za j | uc i,zc j => i=j
  | y i,ua j => i=j ∧ ¬AFirst M r i
  | y i,uc j => i=j ∧ AFirst M r i
  | root,ua i => AFirst M r i
  | root,uc i => ¬AFirst M r i
  | _,_ => False

theorem chosen_legal (M : Instance W C) (r : W→ℕ) (hB : Betweenness M r) (v w : Vertex W C)
    (hc : Chosen M r v w) : Adj M v w ∧ rank M r v<rank M r w := by
  classical
  cases v <;> cases w <;> simp [Chosen] at hc
  all_goals try subst_vars
  all_goals try (rcases hc with ⟨hc,he⟩|⟨hc,he⟩ <;> subst_vars)
  all_goals constructor
  all_goals try (simp [Adj,Fixed,Unoriented] at *)
  all_goals try (apply rank_fixed M r hB; simp [Fixed]; done)
  all_goals simp [rank,scale] at *
  all_goals split_ifs
  all_goals omega

theorem chosen_out_cert (M : Instance W C) (r : W→ℕ) (hB : Betweenness M r) :
    OutCert (Adj M) (rank M r) root (Chosen M r) := by
  classical
  refine ⟨chosen_legal M r hB,?_,?_⟩
  · intro a
    cases a <;> simp [Chosen]
  · intro b hb
    cases b with
    | root => exact False.elim (hb rfl)
    | old v =>
      refine ⟨bq v,rfl,?_⟩
      intro a ha
      cases a <;> simp [Chosen] at ha ⊢
      exact ha
    | bp v =>
      refine ⟨root,trivial,?_⟩
      intro a ha
      cases a <;> simp [Chosen] at ha ⊢
    | bq v =>
      refine ⟨bp v,rfl,?_⟩
      intro a ha
      cases a <;> simp [Chosen] at ha ⊢
      exact ha
    | x i =>
      by_cases h : AFirst M r i
      · refine ⟨old (M.a i),Or.inl ⟨h,rfl⟩,?_⟩
        intro a ha
        cases a <;> simp [Chosen,h] at ha ⊢
        exact ha
      · refine ⟨old (M.c i),Or.inr ⟨h,rfl⟩,?_⟩
        intro a ha
        cases a <;> simp [Chosen,h] at ha ⊢
        exact ha
    | y0 i =>
      refine ⟨old (M.b i),rfl,?_⟩
      intro a ha
      cases a <;> simp [Chosen] at ha ⊢
      exact ha
    | y i =>
      refine ⟨y0 i,rfl,?_⟩
      intro a ha
      cases a <;> simp [Chosen] at ha ⊢
      exact ha
    | h i =>
      refine ⟨y i,rfl,?_⟩
      intro a ha
      cases a <;> simp [Chosen] at ha ⊢
      exact ha
    | ua i =>
      by_cases h : AFirst M r i
      · refine ⟨root,h,?_⟩
        intro a ha
        cases a <;> simp [Chosen,h] at ha ⊢
        exact False.elim ((ha.1 ▸ ha.2) h)
      · refine ⟨y i,⟨rfl,h⟩,?_⟩
        intro a ha
        cases a <;> simp [Chosen,h] at ha ⊢
        exact ha.1
    | uc i =>
      by_cases h : AFirst M r i
      · refine ⟨y i,⟨rfl,h⟩,?_⟩
        intro a ha
        cases a <;> simp [Chosen,h] at ha ⊢
        exact ha.1
      · refine ⟨root,h,?_⟩
        intro a ha
        cases a <;> simp [Chosen,h] at ha ⊢
        exact False.elim (h (ha.1 ▸ ha.2))
    | za i =>
      refine ⟨ua i,rfl,?_⟩
      intro a ha
      cases a <;> simp [Chosen] at ha ⊢
      exact ha
    | zc i =>
      refine ⟨uc i,rfl,?_⟩
      intro a ha
      cases a <;> simp [Chosen] at ha ⊢
      exact ha

theorem residual_old (M : Instance W C) (r : W→ℕ) (v : W) :
    Relation.ReflTransGen (Residual M (Chosen M r)) root (old v) :=
  Relation.ReflTransGen.single (by simp [Residual,Adj,Fixed,Unoriented,Chosen])

theorem residual_late_paths (M : Instance W C) (r : W→ℕ) (i : C) :
    Relation.ReflTransGen (Residual M (Chosen M r)) root (ua i) ∧
    Relation.ReflTransGen (Residual M (Chosen M r)) root (uc i) ∧
    Relation.ReflTransGen (Residual M (Chosen M r)) root (y0 i) ∧
    Relation.ReflTransGen (Residual M (Chosen M r)) root (y i) ∧
    Relation.ReflTransGen (Residual M (Chosen M r)) root (h i) := by
  classical
  by_cases hA : AFirst M r i
  · have hc : Relation.ReflTransGen (Residual M (Chosen M r)) root (uc i) :=
      Relation.ReflTransGen.single (by simp [Residual,Adj,Fixed,Unoriented,Chosen,hA])
    have hh : Relation.ReflTransGen (Residual M (Chosen M r)) root (h i) :=
      Relation.ReflTransGen.tail hc (by simp [Residual,Adj,Fixed,Unoriented,Chosen])
    have ha : Relation.ReflTransGen (Residual M (Chosen M r)) root (ua i) :=
      Relation.ReflTransGen.tail hh (by simp [Residual,Adj,Fixed,Unoriented,Chosen])
    have hy0 : Relation.ReflTransGen (Residual M (Chosen M r)) root (y0 i) :=
      Relation.ReflTransGen.tail hh (by simp [Residual,Adj,Fixed,Unoriented,Chosen])
    have hy : Relation.ReflTransGen (Residual M (Chosen M r)) root (y i) :=
      Relation.ReflTransGen.tail ha (by simp [Residual,Adj,Fixed,Unoriented,Chosen,hA])
    exact ⟨ha,hc,hy0,hy,hh⟩
  · have ha : Relation.ReflTransGen (Residual M (Chosen M r)) root (ua i) :=
      Relation.ReflTransGen.single (by simp [Residual,Adj,Fixed,Unoriented,Chosen,hA])
    have hh : Relation.ReflTransGen (Residual M (Chosen M r)) root (h i) :=
      Relation.ReflTransGen.tail ha (by simp [Residual,Adj,Fixed,Unoriented,Chosen])
    have hc : Relation.ReflTransGen (Residual M (Chosen M r)) root (uc i) :=
      Relation.ReflTransGen.tail hh (by simp [Residual,Adj,Fixed,Unoriented,Chosen])
    have hy0 : Relation.ReflTransGen (Residual M (Chosen M r)) root (y0 i) :=
      Relation.ReflTransGen.tail hh (by simp [Residual,Adj,Fixed,Unoriented,Chosen])
    have hy : Relation.ReflTransGen (Residual M (Chosen M r)) root (y i) :=
      Relation.ReflTransGen.tail hc (by simp [Residual,Adj,Fixed,Unoriented,Chosen,hA])
    exact ⟨ha,hc,hy0,hy,hh⟩

theorem residual_all (M : Instance W C) (r : W→ℕ) (v : Vertex W C) :
    Relation.ReflTransGen (Residual M (Chosen M r)) root v := by
  cases v with
  | root => exact Relation.ReflTransGen.refl
  | old v => exact residual_old M r v
  | bp v =>
    exact Relation.ReflTransGen.tail (residual_old M r v)
      (by simp [Residual,Adj,Fixed,Unoriented,Chosen])
  | bq v =>
    exact Relation.ReflTransGen.single (by simp [Residual,Adj,Fixed,Unoriented,Chosen])
  | x i =>
    apply Relation.ReflTransGen.tail (residual_old M r (M.b i))
    simp [Residual,Adj,Fixed,Unoriented,Chosen,(M.distinct_ab i).symm,M.distinct_bc i]
  | ua i => exact (residual_late_paths M r i).1
  | uc i => exact (residual_late_paths M r i).2.1
  | y0 i => exact (residual_late_paths M r i).2.2.1
  | y i => exact (residual_late_paths M r i).2.2.2.1
  | h i => exact (residual_late_paths M r i).2.2.2.2
  | za i =>
    exact Relation.ReflTransGen.tail (residual_old M r (M.a i))
      (by simp [Residual,Adj,Fixed,Unoriented,Chosen])
  | zc i =>
    exact Relation.ReflTransGen.tail (residual_old M r (M.c i))
      (by simp [Residual,Adj,Fixed,Unoriented,Chosen])

theorem nonseparating_forward (M : Instance W C) (r : W→ℕ) (hr : Betweenness M r) :
    NonSeparating M (rank M r) (Chosen M r) :=
  ⟨rank_legal M r hr,chosen_out_cert M r hr,residual_all M r⟩

theorem betweenness_equivalence (M : Instance W C) :
    (∃ r, Betweenness M r) ↔ (∃ r B, NonSeparating M r B) := by
  constructor
  · rintro ⟨r,hr⟩
    exact ⟨rank M r,Chosen M r,nonseparating_forward M r hr⟩
  · rintro ⟨r,B,h⟩
    exact ⟨r∘old,nonseparating_reverse M r B h⟩
def initialRank : Vertex W C→ℕ
  | root => 0
  | bp _ => 1
  | bq _ => 2
  | ua _ | uc _ => 3
  | za _ | zc _ => 4
  | x _ => 5
  | old _ => 6
  | y0 _ => 7
  | y _ => 8
  | h _ => 9

theorem initial_fixed_rank (M : Instance W C) (v w : Vertex W C) (hf : Fixed M v w) :
    initialRank v < initialRank w := by
  cases v <;> cases w <;> simp [Fixed] at hf
  all_goals simp [initialRank]

theorem initial_acyclic (M : Instance W C) : ∀ v, ¬Relation.TransGen (Fixed M) v v :=
  rank_acyclic (initial_fixed_rank M)

theorem nonseparating_unprescribed_equivalence (M : Instance W C) :
    (∃ r, Betweenness M r) ↔
    (∃ r B s, LegalOrder M r ∧ OutCert (Adj M) r s B ∧
      ∀ v, Relation.ReflTransGen (Residual M B) s v) := by
  constructor
  · rintro ⟨r,h⟩
    exact ⟨rank M r,Chosen M r,root,nonseparating_forward M r h⟩
  · rintro ⟨r,B,s,hr,hb,hconn⟩
    have hs := root_forced M r hr B s hb
    subst s
    exact ⟨r∘old,nonseparating_reverse M r B ⟨hr,hb,hconn⟩⟩

def rankArc (M : Instance W C) (r : Vertex W C→ℕ) (v w : Vertex W C) : Prop :=
  Adj M v w ∧ r v<r w

theorem rank_orientation (M : Instance W C) (r : Vertex W C→ℕ) (hr : LegalOrder M r)
    (v w : Vertex W C) (ha : Adj M v w) :
    (rankArc M r v w ∧ ¬rankArc M r w v) ∨
    (rankArc M r w v ∧ ¬rankArc M r v w) := by
  rcases lt_or_gt_of_ne (hr.1 v w ha) with h|h
  · exact Or.inl ⟨⟨ha,h⟩,fun hh=>h.not_gt hh.2⟩
  · exact Or.inr ⟨⟨(adj_symm M v w).mp ha,h⟩,fun hh=>h.not_gt hh.2⟩

theorem rank_fixed_respected (M : Instance W C) (r : Vertex W C→ℕ) (hr : LegalOrder M r)
    (v w : Vertex W C) (hf : Fixed M v w) : rankArc M r v w :=
  ⟨Or.inl hf,hr.2 v w hf⟩

theorem rank_arc_acyclic (M : Instance W C) (r : Vertex W C→ℕ) :
    ∀ v, ¬Relation.TransGen (rankArc M r) v v := rank_acyclic (fun _ _ h=>h.2)

theorem finite_betweenness_refinement [Fintype W] (M : Instance W C) (r : W→ℕ) (hB : Betweenness M r) :
    ∃ r' : W→ℕ, Function.Injective r' ∧ Betweenness M r' := by
  let e := Fintype.equivFin W
  let n := Fintype.card W
  let r' : W→ℕ := fun v=>n*r v+(e v).val
  have hlt (v w : W) (h : r v<r w) : r' v<r' w := by
    have hv : (e v).val<n := (e v).isLt
    have hm := Nat.mul_le_mul_left n (Nat.succ_le_of_lt h)
    change n*(r v+1)≤n*r w at hm
    rw [Nat.mul_add,Nat.mul_one] at hm
    change n*r v+(e v).val<n*r w+(e w).val
    omega
  refine ⟨r',?_,?_⟩
  · intro v w he
    have hr : r v=r w := by
      rcases lt_trichotomy (r v) (r w) with h|h|h
      · exact False.elim ((hlt _ _ h).ne he)
      · exact h
      · exact False.elim ((hlt _ _ h).ne he.symm)
    change n*r v+(e v).val=n*r w+(e w).val at he
    rw [hr] at he
    exact e.injective (Fin.ext (Nat.add_left_cancel he))
  · intro i
    rcases hB i with h|h
    · exact Or.inl ⟨hlt _ _ h.1,hlt _ _ h.2⟩
    · exact Or.inr ⟨hlt _ _ h.1,hlt _ _ h.2⟩

theorem finite_linear_betweenness_equivalence [Fintype W] (M : Instance W C) :
    (∃ r : W→ℕ, Function.Injective r ∧ Betweenness M r) ↔
    (∃ r B, NonSeparating M r B) := by
  constructor
  · rintro ⟨r,_,h⟩
    exact ⟨rank M r,Chosen M r,nonseparating_forward M r h⟩
  · rintro ⟨r,B,h⟩
    exact finite_betweenness_refinement M (r∘old) (nonseparating_reverse M r B h)

theorem residual_symm (M : Instance W C) (B : Vertex W C→Vertex W C→Prop) (v w : Vertex W C) :
    Residual M B v w ↔ Residual M B w v := by
  simp only [Residual,adj_symm M v w]
  tauto

theorem residual_connected (M : Instance W C) (r : Vertex W C→ℕ) (B : Vertex W C→Vertex W C→Prop)
    (h : NonSeparating M r B) (v w : Vertex W C) :
    Relation.ReflTransGen (Residual M B) v w := by
  have hv := h.2.2 v
  have hp : Relation.ReflTransGen (Residual M B) v root := by
    induction hv with
    | refl => exact Relation.ReflTransGen.refl
    | tail _ h' ih => exact Relation.ReflTransGen.head ((residual_symm M B _ _).mp h') ih
  exact hp.trans (h.2.2 w)

def vertexEquiv : Vertex W C ≃ Unit ⊕ (Fin 3×W) ⊕ (Fin 8×C) where
  toFun
    | root => Sum.inl ()
    | old v => Sum.inr (Sum.inl (0,v))
    | bp v => Sum.inr (Sum.inl (1,v))
    | bq v => Sum.inr (Sum.inl (2,v))
    | x i => Sum.inr (Sum.inr (0,i))
    | y0 i => Sum.inr (Sum.inr (1,i))
    | y i => Sum.inr (Sum.inr (2,i))
    | h i => Sum.inr (Sum.inr (3,i))
    | ua i => Sum.inr (Sum.inr (4,i))
    | uc i => Sum.inr (Sum.inr (5,i))
    | za i => Sum.inr (Sum.inr (6,i))
    | zc i => Sum.inr (Sum.inr (7,i))
  invFun
    | Sum.inl _ => root
    | Sum.inr (Sum.inl (⟨0,_⟩,v)) => old v
    | Sum.inr (Sum.inl (⟨1,_⟩,v)) => bp v
    | Sum.inr (Sum.inl (_,v)) => bq v
    | Sum.inr (Sum.inr (⟨0,_⟩,i)) => x i
    | Sum.inr (Sum.inr (⟨1,_⟩,i)) => y0 i
    | Sum.inr (Sum.inr (⟨2,_⟩,i)) => y i
    | Sum.inr (Sum.inr (⟨3,_⟩,i)) => h i
    | Sum.inr (Sum.inr (⟨4,_⟩,i)) => ua i
    | Sum.inr (Sum.inr (⟨5,_⟩,i)) => uc i
    | Sum.inr (Sum.inr (⟨6,_⟩,i)) => za i
    | Sum.inr (Sum.inr (_,i)) => zc i
  left_inv := by intro v; cases v <;> rfl
  right_inv := by
    rintro (⟨⟩|⟨j,v⟩|⟨j,i⟩)
    · rfl
    · fin_cases j <;> rfl
    · fin_cases j <;> rfl

instance [Fintype W] [Fintype C] : Fintype (Vertex W C) :=
  Fintype.ofEquiv (Unit ⊕ (Fin 3×W) ⊕ (Fin 8×C)) vertexEquiv.symm

theorem vertex_count [Fintype W] [Fintype C] :
    Fintype.card (Vertex W C)=1+3*Fintype.card W+8*Fintype.card C := by
  rw [Fintype.card_congr vertexEquiv]
  simp
  omega

theorem forward_spanning_reachable (M : Instance W C) (r : W→ℕ) (hB : Betweenness M r) :
    ∀ v, Relation.ReflTransGen (Chosen M r) root v := out_reachable (chosen_out_cert M r hB)
end BetweennessBranching

#print axioms BetweennessBranching.adj_symm
#print axioms BetweennessBranching.adj_irrefl
#print axioms BetweennessBranching.fixed_disjoint
#print axioms BetweennessBranching.root_forced
#print axioms BetweennessBranching.forced_parent
#print axioms BetweennessBranching.forced_y0
#print axioms BetweennessBranching.forced_za
#print axioms BetweennessBranching.forced_zc
#print axioms BetweennessBranching.early_inequality
#print axioms BetweennessBranching.reach_enters_cut
#print axioms BetweennessBranching.boundary_cut
#print axioms BetweennessBranching.cut_root_arc_unused
#print axioms BetweennessBranching.late_inequality_a
#print axioms BetweennessBranching.late_inequality_c
#print axioms BetweennessBranching.nonseparating_reverse
#print axioms BetweennessBranching.AFirst_bounds
#print axioms BetweennessBranching.CFirst_bounds
#print axioms BetweennessBranching.rank_fixed
#print axioms BetweennessBranching.rank_unoriented
#print axioms BetweennessBranching.rank_legal
#print axioms BetweennessBranching.chosen_legal
#print axioms BetweennessBranching.chosen_out_cert
#print axioms BetweennessBranching.residual_old
#print axioms BetweennessBranching.residual_late_paths
#print axioms BetweennessBranching.residual_all
#print axioms BetweennessBranching.nonseparating_forward
#print axioms BetweennessBranching.betweenness_equivalence
#print axioms BetweennessBranching.initial_fixed_rank
#print axioms BetweennessBranching.initial_acyclic
#print axioms BetweennessBranching.nonseparating_unprescribed_equivalence
#print axioms BetweennessBranching.rank_orientation
#print axioms BetweennessBranching.rank_fixed_respected
#print axioms BetweennessBranching.rank_arc_acyclic
#print axioms BetweennessBranching.finite_betweenness_refinement
#print axioms BetweennessBranching.finite_linear_betweenness_equivalence
#print axioms BetweennessBranching.residual_symm
#print axioms BetweennessBranching.residual_connected
#print axioms BetweennessBranching.vertex_count
#print axioms BetweennessBranching.forward_spanning_reachable
