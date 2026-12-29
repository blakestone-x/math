import Allocation
namespace PendantBootstrap
variable {W V U Q : Type*}

def Side (s t : U) (b : Bool) := if b then t else s

theorem side_injective {s t : U} (h : s≠t) : Function.Injective (Side s t) := by
  intro a b he
  cases a <;> cases b <;> simp [Side] at *
  · exact h he
  · exact h he.symm

noncomputable def sliceMap (u v : W) (a : V) (s t : U) (q0 : Q)
    (l : W → Bool×Q) (f : W → V) : W → (V×U)×Q := by
  classical
  exact fun w => if w=u then ((a,s),q0) else if w=v then ((a,t),q0) else
    ((f w,Side s t (l w).1),(l w).2)

theorem slice_u (u v : W) (a : V) (s t : U) (q0 : Q) (l : W → Bool×Q) (f : W → V) :
    sliceMap u v a s t q0 l f u=((a,s),q0) := by
  classical
  simp [sliceMap]

theorem slice_v {u v : W} (huv : u≠v) (a : V) (s t : U) (q0 : Q)
    (l : W → Bool×Q) (f : W → V) :
    sliceMap u v a s t q0 l f v=((a,t),q0) := by
  classical
  simp [sliceMap,Ne.symm huv]

theorem slice_outside {u v w : W} (h : Outside u v w) (a : V) (s t : U) (q0 : Q)
    (l : W → Bool×Q) (f : W → V) :
    sliceMap u v a s t q0 l f w=((f w,Side s t (l w).1),(l w).2) := by
  classical
  simp [sliceMap,h.1,h.2]

theorem slice_inj {F : SimpleGraph W} {K : SimpleGraph V} {J : SimpleGraph Q} {u v : W}
    {q0 : Q} {l : W → Bool×Q} {f : W → V} {a : V} {s t : U}
    (huv : u≠v) (hst : s≠t) (hl : Allocation F J u v q0 l)
    (hf : BlockMap F K u v l a f) :
    Function.Injective (sliceMap u v a s t q0 l f) := by
  classical
  have casesW (w : W) : w=u ∨ w=v ∨ Outside u v w := by unfold Outside; tauto
  intro i j he
  rcases casesW i with hi|hi|hi <;> rcases casesW j with hj|hj|hj
  · exact hi.trans hj.symm
  · subst i; subst j
    rw [slice_u,slice_v huv] at he
    exact (hst (congrArg (fun z => z.1.2) he)).elim
  · subst i
    rw [slice_u,slice_outside hj] at he
    exact ((hl.neighbor j hj).ne (congrArg Prod.snd he)).elim
  · subst i; subst j
    rw [slice_v huv,slice_u] at he
    exact (hst (congrArg (fun z => z.1.2) he.symm)).elim
  · exact hi.trans hj.symm
  · subst i
    rw [slice_v huv,slice_outside hj] at he
    exact ((hl.neighbor j hj).ne (congrArg Prod.snd he)).elim
  · subst j
    rw [slice_outside hi,slice_u] at he
    exact ((hl.neighbor i hi).ne (congrArg Prod.snd he.symm)).elim
  · subst j
    rw [slice_outside hi,slice_v huv] at he
    exact ((hl.neighbor i hi).ne (congrArg Prod.snd he.symm)).elim
  · rw [slice_outside hi,slice_outside hj] at he
    have hside : (l i).1=(l j).1 := side_injective hst (congrArg (fun z => z.1.2) he)
    have hq : (l i).2=(l j).2 := congrArg (fun z : (V×U)×Q => z.2) he
    have hl' : l i=l j := Prod.ext hside hq
    exact hf.inj _ _ hi hj hl' (congrArg (fun z => z.1.1) he)

theorem root_edge_cases {F : SimpleGraph W} {u v i j : W} (hij : F.Adj i j) :
    (i=u ∧ j=v) ∨ (i=v ∧ j=u) ∨
    (i=u ∧ Outside u v j) ∨ (Outside u v i ∧ j=u) ∨
    (i=v ∧ Outside u v j) ∨ (Outside u v i ∧ j=v) ∨
    (Outside u v i ∧ Outside u v j) := by
  classical
  have casesW (w : W) : w=u ∨ w=v ∨ Outside u v w := by unfold Outside; tauto
  rcases casesW i with hi|hi|hi <;> rcases casesW j with hj|hj|hj
  · exact (hij.ne (hi.trans hj.symm)).elim
  · exact Or.inl ⟨hi,hj⟩
  · right; right; left; exact ⟨hi,hj⟩
  · right; left; exact ⟨hi,hj⟩
  · exact (hij.ne (hi.trans hj.symm)).elim
  · right; right; right; right; left; exact ⟨hi,hj⟩
  · right; right; right; left; exact ⟨hi,hj⟩
  · right; right; right; right; right; left; exact ⟨hi,hj⟩
  · right; right; right; right; right; right; exact ⟨hi,hj⟩

theorem slice_attach_u {F : SimpleGraph W} {K : SimpleGraph V} {H : SimpleGraph U} {J : SimpleGraph Q}
    {u v w : W} {q0 : Q} {l : W → Bool×Q} {f : W → V} {a : V} {s t : U}
    (hl : Allocation F J u v q0 l) (hf : BlockMap F K u v l a f)
    (hw : Outside u v w) (ha : F.Adj u w) :
    (Product (Product K H) J).Adj ((a,s),q0) (sliceMap u v a s t q0 l f w) := by
  rw [slice_outside hw,hl.sideU w hw ha,hf.anchor w hw (Or.inl ha)]
  exact Or.inr ⟨rfl,hl.neighbor w hw⟩

theorem slice_attach_v {F : SimpleGraph W} {K : SimpleGraph V} {H : SimpleGraph U} {J : SimpleGraph Q}
    {u v w : W} {q0 : Q} {l : W → Bool×Q} {f : W → V} {a : V} {s t : U}
    (hl : Allocation F J u v q0 l) (hf : BlockMap F K u v l a f)
    (hw : Outside u v w) (ha : F.Adj v w) :
    (Product (Product K H) J).Adj ((a,t),q0) (sliceMap u v a s t q0 l f w) := by
  rw [slice_outside hw,hl.sideV w hw ha,hf.anchor w hw (Or.inr ha)]
  exact Or.inr ⟨rfl,hl.neighbor w hw⟩

theorem slice_inside {F : SimpleGraph W} {K : SimpleGraph V} {H : SimpleGraph U} {J : SimpleGraph Q}
    {u v i j : W} {q0 : Q} {l : W → Bool×Q} {f : W → V} {a : V} {s t : U}
    (hl : Allocation F J u v q0 l) (hf : BlockMap F K u v l a f)
    (hi : Outside u v i) (hj : Outside u v j) (hij : F.Adj i j) :
    (Product (Product K H) J).Adj (sliceMap u v a s t q0 l f i) (sliceMap u v a s t q0 l f j) := by
  rw [slice_outside hi,slice_outside hj,hl.sameBlock i j hi hj hij]
  exact Or.inl ⟨rfl,Or.inl ⟨rfl,hf.adj i j hi hj hij⟩⟩

theorem slice_edges {F : SimpleGraph W} {K : SimpleGraph V} {H : SimpleGraph U} {J : SimpleGraph Q}
    {u v : W} {q0 : Q} {l : W → Bool×Q} {f : W → V} {a : V} {s t : U}
    (huv : u≠v) (hst : H.Adj s t) (hl : Allocation F J u v q0 l) (hf : BlockMap F K u v l a f) :
    ∀ i j, F.Adj i j →
      (Product (Product K H) J).Adj (sliceMap u v a s t q0 l f i) (sliceMap u v a s t q0 l f j) := by
  intro i j hij
  have htarget : (Product (Product K H) J).Adj ((a,s),q0) ((a,t),q0) :=
    Or.inl ⟨rfl,Or.inr ⟨rfl,hst⟩⟩
  rcases root_edge_cases (u:=u) (v:=v) hij with ⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,hj⟩|⟨hi,rfl⟩|⟨rfl,hj⟩|⟨hi,rfl⟩|⟨hi,hj⟩
  · rwa [slice_u,slice_v huv]
  · rw [slice_v huv,slice_u]
    exact (Product (Product K H) J).symm htarget
  · rw [slice_u]
    exact slice_attach_u hl hf hj hij
  · rw [slice_u]
    exact (Product (Product K H) J).symm (slice_attach_u hl hf hi (F.symm hij))
  · rw [slice_v huv]
    exact slice_attach_v hl hf hj hij
  · rw [slice_v huv]
    exact (Product (Product K H) J).symm (slice_attach_v hl hf hi (F.symm hij))
  · exact slice_inside hl hf hi hj hij

end PendantBootstrap

#print axioms PendantBootstrap.side_injective
#print axioms PendantBootstrap.slice_u
#print axioms PendantBootstrap.slice_v
#print axioms PendantBootstrap.slice_outside
#print axioms PendantBootstrap.slice_inj
#print axioms PendantBootstrap.root_edge_cases
#print axioms PendantBootstrap.slice_attach_u
#print axioms PendantBootstrap.slice_attach_v
#print axioms PendantBootstrap.slice_inside
#print axioms PendantBootstrap.slice_edges
