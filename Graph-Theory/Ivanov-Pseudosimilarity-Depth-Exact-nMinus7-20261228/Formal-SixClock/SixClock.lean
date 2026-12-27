import Mathlib.Tactic
import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected

set_option linter.unusedTactic false
set_option linter.unreachableTactic false
set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
namespace SixClock

inductive V (k : ℕ) where
  | a : Fin 3 → V k
  | b : Fin 3 → V k
  | x : Fin k → V k
  deriving DecidableEq, Fintype

def r (j : ℕ) : Fin 3 := ⟨j%3, Nat.mod_lt _ (by decide)⟩

def adj {k : ℕ} : V k → V k → Prop
  | .a i,.a j => i≠j
  | .a i,.b j => i=j
  | .b i,.a j => i=j
  | .a i,.x j => i=r j.val
  | .x i,.a j => r i.val=j
  | .b i,.x j => i=r (j.val+1)
  | .x i,.b j => r (i.val+1)=j
  | .x i,.x j => i.val+1=j.val ∨ j.val+1=i.val
  | .b _,.b _ => False

theorem adj_symm {k : ℕ} {u v : V k} : adj u v → adj v u := by
  cases u <;> cases v <;> simp [adj] <;> (intro h; first | exact h.symm | omega | exact h.elim)

def graph (k : ℕ) : SimpleGraph (V k) where
  Adj := adj
  symm := fun _ _ h => adj_symm h
  loopless := ⟨by intro v; cases v <;> simp [adj]⟩

def IsA {k : ℕ} : V k → Prop
  | .a _ => True
  | _ => False

def IsX {k : ℕ} : V k → Prop
  | .x _ => True
  | _ => False

def color {k : ℕ} : V k → Fin 3
  | .a i => i
  | .b i => i
  | .x j => r j.val

def inTriangle {k : ℕ} (v : V k) : Prop :=
  ∃ u w, adj v u ∧ adj u w ∧ adj w v

theorem triangle_only_A {k : ℕ} {v u w : V k}
    (h₁ : adj v u) (h₂ : adj u w) (h₃ : adj w v) : IsA v := by
  cases v <;> cases u <;> cases w <;>
    simp [adj,IsA,Fin.ext_iff,r] at * <;> omega

theorem triangle_iff_A {k : ℕ} (v : V k) : inTriangle v ↔ IsA v := by
  constructor
  · rintro ⟨u,w,h₁,h₂,h₃⟩
    exact triangle_only_A h₁ h₂ h₃
  · cases v with
    | a i =>
      intro _
      refine ⟨.a (r (i.val+1)),.a (r (i.val+2)),?_⟩
      simp [adj,Fin.ext_iff,r]
      omega
    | b i => simp [IsA]
    | x i => simp [IsA]

theorem color_adj {k : ℕ} (v : V k) (hv : ¬IsA v) (i : Fin 3) :
    adj v (.a i) ↔ color v=i := by
  cases v <;> simp [IsA,adj,color] at *

def IsW {k : ℕ} (v : V k) : Prop :=
  ¬IsA v ∧ ∃ u w, ¬IsA u ∧ ¬IsA w ∧ adj v u ∧ adj v w ∧ color u≠color w

theorem W_iff {k : ℕ} (v : V k) :
    IsW v ↔ ∃ j : Fin k, v=.x j ∧ 0<j.val := by
  cases v with
  | a i => simp [IsW,IsA]
  | b i =>
    simp only [IsW,IsA,not_false_eq_true,true_and]
    constructor
    · rintro ⟨u,w,hu,hw,h₁,h₂,hne⟩
      cases u <;> cases w <;> simp [IsA,adj,color,Fin.ext_iff,r] at * <;> omega
    · rintro ⟨j,h,_⟩
      cases h
  | x j =>
    constructor
    · rintro ⟨_,u,w,hu,hw,h₁,h₂,hne⟩
      refine ⟨j,rfl,?_⟩
      cases u <;> cases w <;> simp [IsA,adj,color,Fin.ext_iff,r] at * <;> omega
    · rintro ⟨i,h,hi⟩
      cases h
      refine ⟨by simp [IsA],.x ⟨j.val-1,by omega⟩,.b (r (j.val+1)),by simp [IsA],by simp [IsA],?_,?_,?_⟩
      · simp [adj]; omega
      · simp [adj]
      · simp [color,Fin.ext_iff,r]; omega


def Preserves {k : ℕ} (f : V k ≃ V k) : Prop :=
  ∀ u v, adj (f u) (f v) ↔ adj u v

theorem preserves_symm {k : ℕ} (f : V k ≃ V k) (hf : Preserves f) :
    Preserves f.symm := by
  intro u v
  simpa using (hf (f.symm u) (f.symm v)).symm

theorem A_forward {k : ℕ} (f : V k ≃ V k) (hf : Preserves f) (v : V k) :
    IsA v → IsA (f v) := by
  intro hv
  obtain ⟨u,w,h₁,h₂,h₃⟩ := (triangle_iff_A v).2 hv
  exact (triangle_iff_A _).1 ⟨f u,f w,(hf _ _).2 h₁,(hf _ _).2 h₂,(hf _ _).2 h₃⟩

theorem A_iff {k : ℕ} (f : V k ≃ V k) (hf : Preserves f) (v : V k) :
    IsA (f v) ↔ IsA v :=
  ⟨fun h=>by simpa using A_forward f.symm (preserves_symm f hf) (f v) h,
    A_forward f hf v⟩

theorem sameColor_iff {k : ℕ} (u v : V k) (hu : ¬IsA u) (hv : ¬IsA v) :
    color u=color v ↔ ∃ w,IsA w ∧ adj u w ∧ adj v w := by
  constructor
  · intro h
    exact ⟨.a (color u),by simp [IsA],(color_adj u hu _).2 rfl,(color_adj v hv _).2 h.symm⟩
  · rintro ⟨w,hw,huw,hvw⟩
    cases w with
    | a i => exact ((color_adj u hu _).1 huw).trans ((color_adj v hv _).1 hvw).symm
    | b i => simp [IsA] at hw
    | x i => simp [IsA] at hw

theorem color_eq_forward {k : ℕ} (f : V k ≃ V k) (hf : Preserves f)
    (u v : V k) (hu : ¬IsA u) (hv : ¬IsA v) :
    color u=color v → color (f u)=color (f v) := by
  intro h
  obtain ⟨w,hw,huw,hvw⟩ := (sameColor_iff u v hu hv).1 h
  exact (sameColor_iff (f u) (f v) (by simpa [A_iff f hf] using hu) (by simpa [A_iff f hf] using hv)).2
    ⟨f w,A_forward f hf w hw,(hf _ _).2 huw,(hf _ _).2 hvw⟩

theorem color_eq_iff {k : ℕ} (f : V k ≃ V k) (hf : Preserves f)
    (u v : V k) (hu : ¬IsA u) (hv : ¬IsA v) :
    color (f u)=color (f v) ↔ color u=color v := by
  refine ⟨?_,color_eq_forward f hf u v hu hv⟩
  intro h
  simpa using color_eq_forward f.symm (preserves_symm f hf) (f u) (f v)
    (by simpa [A_iff f hf] using hu) (by simpa [A_iff f hf] using hv) h

theorem W_forward {k : ℕ} (f : V k ≃ V k) (hf : Preserves f) (v : V k) :
    IsW v → IsW (f v) := by
  rintro ⟨hv,u,w,hu,hw,hvu,hvw,hne⟩
  exact ⟨by simpa [A_iff f hf] using hv,f u,f w,
    by simpa [A_iff f hf] using hu,by simpa [A_iff f hf] using hw,
    (hf _ _).2 hvu,(hf _ _).2 hvw,fun h=>hne ((color_eq_iff f hf u w hu hw).1 h)⟩

theorem W_preserved {k : ℕ} (f : V k ≃ V k) (hf : Preserves f) (v : V k) :
    IsW (f v) ↔ IsW v :=
  ⟨fun h=>by simpa using W_forward f.symm (preserves_symm f hf) (f v) h,W_forward f hf v⟩

def IsY {k : ℕ} (v : V k) : Prop := ¬IsA v ∧ ¬IsW v

theorem Y_preserved {k : ℕ} (f : V k ≃ V k) (hf : Preserves f) (v : V k) :
    IsY (f v) ↔ IsY v := by simp [IsY,A_iff f hf,W_preserved f hf]

theorem Y_a {k : ℕ} (i : Fin 3) : ¬IsY (V.a i : V k) := by simp [IsY,IsA]

theorem Y_b {k : ℕ} (i : Fin 3) : IsY (V.b i : V k) := by simp [IsY,IsA,W_iff]

theorem Y_x {k : ℕ} (j : Fin k) : IsY (V.x j) ↔ j.val=0 := by
  simp [IsY,IsA,W_iff]

def special {k : ℕ} (v : V k) : Prop :=
  IsY v ∧ (∃ u,IsY u ∧ u≠v ∧ color u=color v) ∧ (∃ w,IsY w ∧ adj v w)

theorem special_forward {k : ℕ} (f : V k ≃ V k) (hf : Preserves f) (v : V k) :
    special v → special (f v) := by
  rintro ⟨hv,⟨u,hu,hne,hcol⟩,w,hw,hadj⟩
  exact ⟨(Y_preserved f hf _).2 hv,
    ⟨f u,(Y_preserved f hf _).2 hu,fun h=>hne (f.injective h),color_eq_forward f hf u v hu.1 hv.1 hcol⟩,
    ⟨f w,(Y_preserved f hf _).2 hw,(hf _ _).2 hadj⟩⟩

theorem special_iff {k : ℕ} (v : V k) :
    special v ↔ ∃ j : Fin k, v=.x j ∧ j.val=0 := by
  cases v with
  | a i => simp [special,Y_a]
  | b i =>
    constructor
    · rintro ⟨_,⟨u,hu,hne,hc⟩,w,hw,hvw⟩
      cases u <;> cases w <;>
        simp [Y_a,Y_b,Y_x,color,adj,Fin.ext_iff,r] at * <;> omega
    · rintro ⟨j,h,_⟩
      cases h
  | x j =>
    constructor
    · intro h
      exact ⟨j,rfl,(Y_x j).1 h.1⟩
    · rintro ⟨i,h,hi⟩
      cases h
      refine ⟨(Y_x j).2 hi,⟨.b (r j.val),Y_b _,by simp,by simp [color]⟩,
        .b (r (j.val+1)),Y_b _,by simp [adj]⟩

theorem fix_start {k : ℕ} (f : V k ≃ V k) (hf : Preserves f) (j : Fin k) (hj : j.val=0) :
    f (.x j)=.x j := by
  have h := special_forward f hf (.x j) ((special_iff _).2 ⟨j,rfl,hj⟩)
  obtain ⟨i,hi,hiz⟩ := (special_iff _).1 h
  have eq : i=j := Fin.ext (hiz.trans hj.symm)
  simpa [eq] using hi

theorem X_forward {k : ℕ} (f : V k ≃ V k) (hf : Preserves f) (v : V k) :
    IsX v → IsX (f v) := by
  cases v with
  | a i => simp [IsX]
  | b i => simp [IsX]
  | x j =>
    intro _
    by_cases hj : j.val=0
    · rw [fix_start f hf j hj]; simp [IsX]
    · obtain ⟨i,hi,_⟩ := (W_iff _).1 ((W_preserved f hf _).2 ((W_iff _).2 ⟨j,rfl,by omega⟩))
      simp [hi,IsX]

theorem fix_all_X {k : ℕ} (f : V k ≃ V k) (hf : Preserves f) (j : Fin k) :
    f (.x j)=.x j := by
  let P (m : ℕ) := ∀ i : Fin k, i.val=m → f (.x i)=.x i
  have hp : ∀ m,P m := by
    intro m
    induction m using Nat.strong_induction_on with
    | h m ih =>
      intro i hi
      by_cases hzero : m=0
      · exact fix_start f hf i (hi.trans hzero)
      · let p : Fin k := ⟨m-1,by omega⟩
        have hfp : f (.x p)=.x p := ih (m-1) (by omega) p rfl
        have hxp : adj (.x p) (.x i) := by simp [adj,p]; omega
        have hh := (hf (.x p) (.x i)).2 hxp
        rw [hfp] at hh
        have hX := X_forward f hf (.x i) (by simp [IsX])
        generalize hq : f (.x i)=v at *
        cases v with
        | a q => simp [IsX] at hX
        | b q => simp [IsX] at hX
        | x q =>
          simp [adj,p] at hh
          have hqi : q=i := by
            apply Fin.ext
            rcases hh with hh|hh
            · omega
            · have hql : q.val<m := by omega
              have hfq := ih q.val hql q rfl
              have hq' : (V.x i : V k)=.x q := f.injective (hq.trans hfq.symm)
              cases hq'
              omega
          simp [hqi]
  exact hp j.val j rfl


theorem B_forward {k : ℕ} (f : V k ≃ V k) (hf : Preserves f) (i : Fin 3) :
    ∃ j : Fin 3,f (.b i)=.b j := by
  have hn : ¬IsA (f (.b i)) := fun h => (A_iff f hf (.b i)).1 h
  generalize h : f (.b i)=v at *
  cases v with
  | a j => simp [IsA] at hn
  | b j => exact ⟨j,rfl⟩
  | x j =>
    have he := f.injective (h.trans (fix_all_X f hf j).symm)
    cases he

theorem A_map {k : ℕ} (f : V k ≃ V k) (hf : Preserves f) (i : Fin 3) :
    ∃ j : Fin 3, f (.a i)=.a j := by
  have h := A_forward f hf (.a i) (by simp [IsA])
  generalize he : f (.a i)=v at *
  cases v <;> simp [IsA] at h
  exact ⟨_,rfl⟩

theorem asymmetric {k : ℕ} (hk : 0<k) (f : V k ≃ V k) (hf : Preserves f) :
    ∀ v,f v=v := by
  let j : Fin k := ⟨0,hk⟩
  have hx := fix_start f hf j rfl
  obtain ⟨a,ha⟩ := A_map f hf (0:Fin 3)
  have haAdj := (hf (.x j) (.a 0)).2 (by simp [adj,j,r])
  rw [hx,ha] at haAdj
  have ha0 : a=0 := by simpa [adj,j,r] using haAdj.symm
  have fa0 : f (.a 0)=.a 0 := by simpa [ha0] using ha
  obtain ⟨b,hb⟩ := B_forward f hf (1:Fin 3)
  have hbAdj := (hf (.x j) (.b 1)).2 (by simp [adj,j,r])
  rw [hx,hb] at hbAdj
  have hb1 : b=1 := by simpa [adj,j,r] using hbAdj.symm
  have fb1 : f (.b 1)=.b 1 := by simpa [hb1] using hb
  obtain ⟨a',ha'⟩ := A_map f hf (1:Fin 3)
  have hm := (hf (.a 1) (.b 1)).2 (by simp [adj])
  rw [ha',fb1] at hm
  have ha1 : a'=1 := hm
  have fa1 : f (.a 1)=.a 1 := by simpa [ha1] using ha'
  have fa2 : f (.a 2)=.a 2 := by
    obtain ⟨i,hi⟩ := A_map f hf (2:Fin 3)
    fin_cases i
    · have h := f.injective (hi.trans fa0.symm)
      cases h
    · have h := f.injective (hi.trans fa1.symm)
      cases h
    · exact hi
  have fa : ∀ i : Fin 3,f (.a i)=.a i := by
    intro i
    fin_cases i
    · exact fa0
    · exact fa1
    · exact fa2
  intro v
  cases v with
  | a i => exact fa i
  | x i => exact fix_all_X f hf i
  | b i =>
    obtain ⟨l,hl⟩ := B_forward f hf i
    have hm := (hf (.a i) (.b i)).2 (by simp [adj])
    rw [fa i,hl] at hm
    have he : i=l := hm
    simpa [←he] using hl

theorem connected (k : ℕ) : (graph k).Connected := by
  rw [SimpleGraph.connected_iff_exists_forall_reachable]
  refine ⟨.a 0,?_⟩
  have ha : ∀ i : Fin 3,(graph k).Reachable (.a 0) (.a i) := by
    intro i
    by_cases h : i=0
    · subst i; rfl
    · apply SimpleGraph.Adj.reachable
      exact Ne.symm h
  intro v
  cases v with
  | a i => exact ha i
  | b i => exact (ha i).trans (SimpleGraph.Adj.reachable (show (graph k).Adj (.a i) (.b i) from rfl))
  | x j => exact (ha (r j.val)).trans (SimpleGraph.Adj.reachable (show (graph k).Adj (.a (r j.val)) (.x j) from rfl))

def first (k : ℕ) : V (k+1) := .x ⟨0,by omega⟩
def last (k : ℕ) : V (k+1) := .x ⟨k,by omega⟩

def firstMap (k : ℕ) : V k → V (k+1)
  | .a i => .a (r (i.val+1))
  | .b i => .b (r (i.val+1))
  | .x j => .x ⟨j.val+1,by omega⟩

def lastMap (k : ℕ) : V k → V (k+1)
  | .a i => .a i
  | .b i => .b i
  | .x j => .x ⟨j.val,by omega⟩

theorem firstMap_adj (k : ℕ) (u v : V k) :
    adj (firstMap k u) (firstMap k v) ↔ adj u v := by
  cases u <;> cases v <;> simp [firstMap,adj,r,Fin.ext_iff] <;> omega

theorem lastMap_adj (k : ℕ) (u v : V k) :
    adj (lastMap k u) (lastMap k v) ↔ adj u v := by
  cases u <;> cases v <;> simp [lastMap,adj]

theorem firstMap_ne (k : ℕ) (v : V k) : firstMap k v≠first k := by
  cases v <;> simp [firstMap,first,Fin.ext_iff]

theorem lastMap_ne (k : ℕ) (v : V k) : lastMap k v≠last k := by
  cases v <;> simp [lastMap,last,Fin.ext_iff]
  omega

def card (k : ℕ) (v : V k) := (graph k).induce {w | w≠v}

theorem firstMap_bijective (k : ℕ) :
    Function.Bijective (fun v : V k => (⟨firstMap k v,firstMap_ne k v⟩ : {w : V (k+1) // w≠first k})) := by
  constructor
  · intro u v h
    have h' := congrArg Subtype.val h
    cases u <;> cases v <;> simp [firstMap,Fin.ext_iff,r] at * <;> omega
  · rintro ⟨v,hv⟩
    cases v with
    | a i =>
      refine ⟨.a (r (i.val+2)),?_⟩
      apply Subtype.ext
      simp [firstMap,r,Fin.ext_iff]
      omega
    | b i =>
      refine ⟨.b (r (i.val+2)),?_⟩
      apply Subtype.ext
      simp [firstMap,r,Fin.ext_iff]
      omega
    | x j =>
      have hj : 0<j.val := by
        by_contra hn
        apply hv
        exact congrArg V.x (Fin.ext (by change j.val=0; omega))
      refine ⟨.x ⟨j.val-1,by omega⟩,?_⟩
      apply Subtype.ext
      simp [firstMap,Fin.ext_iff]
      omega

theorem lastMap_bijective (k : ℕ) :
    Function.Bijective (fun v : V k => (⟨lastMap k v,lastMap_ne k v⟩ : {w : V (k+1) // w≠last k})) := by
  constructor
  · intro u v h
    have h' := congrArg Subtype.val h
    cases u <;> cases v <;> simp [lastMap,Fin.ext_iff] at * <;> assumption
  · rintro ⟨v,hv⟩
    cases v with
    | a i => exact ⟨.a i,rfl⟩
    | b i => exact ⟨.b i,rfl⟩
    | x j =>
      have hj : j.val<k := by
        by_contra hn
        apply hv
        exact congrArg V.x (Fin.ext (by change j.val=k; omega))
      exact ⟨.x ⟨j.val,hj⟩,rfl⟩

noncomputable def firstIso (k : ℕ) : (graph k) ≃g card (k+1) (first k) where
  toEquiv := Equiv.ofBijective _ (firstMap_bijective k)
  map_rel_iff' := by intro u v; exact firstMap_adj k u v

noncomputable def lastIso (k : ℕ) : (graph k) ≃g card (k+1) (last k) where
  toEquiv := Equiv.ofBijective _ (lastMap_bijective k)
  map_rel_iff' := by intro u v; exact lastMap_adj k u v

theorem endpoints_pseudosimilar (k : ℕ) (hk : 0<k) :
    first k≠last k ∧ Nonempty (card (k+1) (first k) ≃g card (k+1) (last k)) ∧
      ¬∃ f : V (k+1) ≃ V (k+1),Preserves f ∧ f (first k)=last k := by
  have hn : first k≠last k := by simp [first,last,Fin.ext_iff]; omega
  refine ⟨hn,⟨(firstIso k).symm.trans (lastIso k)⟩,?_⟩
  rintro ⟨f,hf,he⟩
  exact hn ((asymmetric (by omega) f hf (first k)).symm.trans he)


def vertexEquiv (k : ℕ) : V k ≃ (Fin 3 ⊕ Fin 3) ⊕ Fin k where
  toFun
    | .a i => .inl (.inl i)
    | .b i => .inl (.inr i)
    | .x i => .inr i
  invFun
    | .inl (.inl i) => .a i
    | .inl (.inr i) => .b i
    | .inr i => .x i
  left_inv := by intro v; cases v <;> rfl
  right_inv := by intro v; rcases v with (i|i)|i <;> rfl

theorem vertex_count (k : ℕ) : Fintype.card (V k)=6+k := by
  rw [Fintype.card_congr (vertexEquiv k)]
  simp

def Pseudosimilar {W : Type} (G : SimpleGraph W) (u v : W) : Prop :=
  u≠v ∧ Nonempty (G.induce {w | w≠u} ≃g G.induce {w | w≠v}) ∧
    ¬ ∃ f : G ≃g G,f u=v

def Asymmetric {W : Type} (G : SimpleGraph W) : Prop :=
  ∀ f : G ≃g G,∀ v,f v=v

theorem graph_asymmetric {k : ℕ} (hk : 0<k) : Asymmetric (graph k) := by
  intro f
  exact asymmetric hk f.toEquiv (fun u v=>f.map_rel_iff)

theorem graph_endpoints_pseudosimilar {k : ℕ} (hk : 0<k) :
    Pseudosimilar (graph (k+1)) (first k) (last k) := by
  obtain ⟨hneq,hiso,hno⟩ := endpoints_pseudosimilar k hk
  exact ⟨hneq,hiso,fun ⟨f,hf⟩=>hno ⟨f.toEquiv,(fun u v=>f.map_rel_iff),hf⟩⟩

-- A chain allows an isomorphic relabeling after each actual induced deletion.
-- Both the current graph and every later graph are connected and asymmetric.
inductive ActiveChain : {W : Type} → SimpleGraph W → ℕ → Prop
  | stop {W : Type} {G : SimpleGraph W} :
      G.Connected → Asymmetric G → ActiveChain G 0
  | step {W W' : Type} {G : SimpleGraph W} {H : SimpleGraph W'} {m : ℕ} {u v : W} :
      G.Connected → Asymmetric G → Pseudosimilar G u v →
      Nonempty (G.induce {w | w≠u} ≃g H) → ActiveChain H m → ActiveChain G (m+1)

theorem full_chain (m : ℕ) : ActiveChain (graph (m+1)) m := by
  induction m with
  | zero => exact ActiveChain.stop (connected 1) (graph_asymmetric (by decide))
  | succ m ih =>
    exact ActiveChain.step (connected _) (graph_asymmetric (by omega))
      (graph_endpoints_pseudosimilar (k:=m+1) (by omega)) ⟨(firstIso (m+1)).symm⟩ ih

theorem all_orders (n : ℕ) (hn : 8≤n) :
    ∃ k : ℕ, Fintype.card (V k)=n ∧ (graph k).Connected ∧ Asymmetric (graph k) ∧
      ActiveChain (graph k) (n-7) := by
  refine ⟨n-7+1,?_,connected _,graph_asymmetric (by omega),full_chain (n-7)⟩
  rw [vertex_count]
  omega

end SixClock




#print axioms SixClock.V
#print axioms SixClock.r
#print axioms SixClock.adj
#print axioms SixClock.adj_symm
#print axioms SixClock.graph
#print axioms SixClock.IsA
#print axioms SixClock.IsX
#print axioms SixClock.color
#print axioms SixClock.inTriangle
#print axioms SixClock.triangle_only_A
#print axioms SixClock.triangle_iff_A
#print axioms SixClock.color_adj
#print axioms SixClock.IsW
#print axioms SixClock.W_iff
#print axioms SixClock.Preserves
#print axioms SixClock.preserves_symm
#print axioms SixClock.A_forward
#print axioms SixClock.A_iff
#print axioms SixClock.sameColor_iff
#print axioms SixClock.color_eq_forward
#print axioms SixClock.color_eq_iff
#print axioms SixClock.W_forward
#print axioms SixClock.W_preserved
#print axioms SixClock.IsY
#print axioms SixClock.Y_preserved
#print axioms SixClock.Y_a
#print axioms SixClock.Y_b
#print axioms SixClock.Y_x
#print axioms SixClock.special
#print axioms SixClock.special_forward
#print axioms SixClock.special_iff
#print axioms SixClock.fix_start
#print axioms SixClock.X_forward
#print axioms SixClock.fix_all_X
#print axioms SixClock.B_forward
#print axioms SixClock.A_map
#print axioms SixClock.asymmetric
#print axioms SixClock.connected
#print axioms SixClock.first
#print axioms SixClock.last
#print axioms SixClock.firstMap
#print axioms SixClock.lastMap
#print axioms SixClock.firstMap_adj
#print axioms SixClock.lastMap_adj
#print axioms SixClock.firstMap_ne
#print axioms SixClock.lastMap_ne
#print axioms SixClock.card
#print axioms SixClock.firstMap_bijective
#print axioms SixClock.lastMap_bijective
#print axioms SixClock.firstIso
#print axioms SixClock.lastIso
#print axioms SixClock.endpoints_pseudosimilar
#print axioms SixClock.vertexEquiv
#print axioms SixClock.vertex_count
#print axioms SixClock.Pseudosimilar
#print axioms SixClock.Asymmetric
#print axioms SixClock.graph_asymmetric
#print axioms SixClock.graph_endpoints_pseudosimilar
#print axioms SixClock.ActiveChain
#print axioms SixClock.full_chain
#print axioms SixClock.all_orders
