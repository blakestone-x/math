import Gadget
namespace GelLower

variable {V W : Type*}

theorem labels_map (f : W→V) (l : V→V→ℝ) (p : List W) :
    labels l (p.map f)=labels (fun a b=>l (f a) (f b)) p := by
  induction p with
  | nil=>rfl
  | cons a p ih=>
      cases p with
      | nil=>rfl
      | cons b q=>
          simp only [List.map_cons,labels]
          exact congrArg (List.cons (l (f a) (f b))) ih

theorem path_map (f : W→V) (hf : Function.Injective f) (G : V→V→Prop)
    (H : W→W→Prop) (he : ∀ a b,H a b→G (f a) (f b)) (l : V→V→ℝ)
    (p : List W) (hp : monotonePath H (fun a b=>l (f a) (f b)) p) :
    monotonePath G l (p.map f) := by
  exact ⟨hp.1.map hf,List.isChain_map_of_isChain f he hp.2.1,by rw [labels_map]; exact hp.2.2⟩

theorem good_restrict (f : W→V) (hf : Function.Injective f) (G : V→V→Prop)
    (H : W→W→Prop) (he : ∀ a b,H a b→G (f a) (f b)) (l : V→V→ℝ) (hg : Good G l) :
    Good H (fun a b=>l (f a) (f b)) := by
  intro a b hab p q hp hq
  apply List.map_injective_iff.mpr hf
  exact hg (f a) (f b) (fun hh=>hab (hf hh)) (p.map f) (q.map f)
    (by simpa using path_map f hf G H he l _ hp)
    (by simpa using path_map f hf G H he l _ hq)

theorem overlap_monotone (f : ℕ→ℝ) (M : ℕ) (hM : 0<M)
    (h : ∀ i<M,(f i<f (i+1) ∧ f (i+1)<f (i+2)) ∨
      (f i>f (i+1) ∧ f (i+1)>f (i+2))) :
    (∀ i≤M,f i<f (i+1)) ∨ (∀ i≤M,f i>f (i+1)) := by
  rcases h 0 hM with h0|h0
  · left
    intro i hi
    induction i with
    | zero=>exact h0.1
    | succ i ih=>
        rcases h i (by omega) with hh|hh
        · exact hh.2
        · exact False.elim ((not_lt_of_ge hh.1.le) (ih (by omega)))
  · right
    intro i hi
    induction i with
    | zero=>exact h0.1
    | succ i ih=>
        rcases h i (by omega) with hh|hh
        · exact False.elim ((not_lt_of_ge hh.1.le) (ih (by omega)))
        · exact hh.2

theorem adjacent_strict_distinct (f : ℕ→ℝ) (M : ℕ)
    (h : ∀ i≤M,f i<f (i+1)) :
    ∀ a b : ℕ, a<b → b≤M+1 → f a<f b := by
  intro a b hab hb
  induction b with
  | zero=>omega
  | succ b ih=>
      by_cases he:a=b
      · subst b; exact h a (by omega)
      · exact (ih (by omega) (by omega)).trans (h b (by omega))

abbrev ChainVertex (M : ℕ) := Fin (M+3) ⊕ (Fin M×Fin 4)

def gadgetEmbedding (M : ℕ) (i : Fin M) (x : Fin 8) : ChainVertex M :=
  match x.val with
  | 0=>Sum.inl ⟨i.val+1,by omega⟩
  | 1=>Sum.inr (i,1)
  | 2=>Sum.inr (i,2)
  | 3=>Sum.inr (i,3)
  | 4=>Sum.inl ⟨i.val,by omega⟩
  | 5=>Sum.inr (i,0)
  | 6=>Sum.inl ⟨i.val+2,by omega⟩
  | _=>Sum.inl ⟨i.val+3,by omega⟩

theorem gadgetEmbedding_injective (M : ℕ) (i : Fin M) :
    Function.Injective (gadgetEmbedding M i) := by
  intro a b h
  fin_cases a <;> fin_cases b <;> simp [gadgetEmbedding] at h ⊢

def chainGraph (M : ℕ) (a b : ChainVertex M) : Prop :=
  ∃ i : Fin M,∃ x y : Fin 8,gadget x y ∧ a=gadgetEmbedding M i x ∧ b=gadgetEmbedding M i y

theorem chainGraph_symm (M : ℕ) (a b : ChainVertex M) : chainGraph M a b↔chainGraph M b a := by
  constructor <;> rintro ⟨i,x,y,hg,rfl,rfl⟩ <;> exact ⟨i,y,x,(gadget_symm _ _).mp hg,rfl,rfl⟩

theorem chain_vertex_count (M : ℕ) : Fintype.card (ChainVertex M)=5*M+3 := by simp [ChainVertex]; omega

def backboneLabel (M : ℕ) (l : ChainVertex M→ChainVertex M→ℝ) (j : ℕ) : ℝ :=
  if hj:j<M+2 then l (Sum.inl ⟨j,by omega⟩) (Sum.inl ⟨j+1,by omega⟩) else 0

theorem chain_port (M : ℕ) (l : ChainVertex M→ChainVertex M→ℝ)
    (hl : ∀ a b,l a b=l b a) (hg : Good (chainGraph M) l) (i : ℕ) (hi : i<M) :
    (backboneLabel M l i<backboneLabel M l (i+1) ∧ backboneLabel M l (i+1)<backboneLabel M l (i+2)) ∨
    (backboneLabel M l i>backboneLabel M l (i+1) ∧ backboneLabel M l (i+1)>backboneLabel M l (i+2)) := by
  let ii : Fin M:=⟨i,hi⟩
  have hgood := good_restrict (gadgetEmbedding M ii) (gadgetEmbedding_injective M ii)
    (chainGraph M) gadget (fun a b h=>⟨ii,a,b,h,rfl,rfl⟩) l hg
  have hp:=gadget_port_strict (fun a b=>l (gadgetEmbedding M ii a) (gadgetEmbedding M ii b))
    (fun _ _=>hl _ _) hgood
  simpa [backboneLabel,gadgetEmbedding,ii,show i<M+2 by omega,show i+1<M+2 by omega,show i+2<M+2 by omega] using hp

theorem chain_at_least_labels (M : ℕ) (hM : 0<M) (l : ChainVertex M→ChainVertex M→ℝ)
    (hl : ∀ a b,l a b=l b a) (hg : Good (chainGraph M) l) :
    Function.Injective (fun j : Fin (M+2)=>backboneLabel M l j.val) := by
  have hh:=overlap_monotone (backboneLabel M l) M hM (chain_port M l hl hg)
  intro a b hab
  apply Fin.ext
  by_contra! hne
  rcases lt_or_gt_of_ne hne with hab'|hab' <;> rcases hh with hinc|hdec
  · exact (ne_of_lt (adjacent_strict_distinct _ _ hinc _ _ hab' (by omega))) hab
  · have hd : ∀ i≤M,-backboneLabel M l i< -backboneLabel M l (i+1) := fun i hi=>neg_lt_neg (hdec i hi)
    exact (ne_of_lt (adjacent_strict_distinct _ _ hd _ _ hab' (by omega))) (congrArg Neg.neg hab)
  · exact (ne_of_lt (adjacent_strict_distinct _ _ hinc _ _ hab' (by omega))) hab.symm
  · have hd : ∀ i≤M,-backboneLabel M l i< -backboneLabel M l (i+1) := fun i hi=>neg_lt_neg (hdec i hi)
    exact (ne_of_lt (adjacent_strict_distinct _ _ hd _ _ hab' (by omega))) (congrArg Neg.neg hab.symm)

end GelLower

#print axioms GelLower.labels_map
#print axioms GelLower.path_map
#print axioms GelLower.good_restrict
#print axioms GelLower.overlap_monotone
#print axioms GelLower.adjacent_strict_distinct
#print axioms GelLower.ChainVertex
#print axioms GelLower.gadgetEmbedding
#print axioms GelLower.gadgetEmbedding_injective
#print axioms GelLower.chainGraph
#print axioms GelLower.chainGraph_symm
#print axioms GelLower.chain_vertex_count
#print axioms GelLower.backboneLabel
#print axioms GelLower.chain_port
#print axioms GelLower.chain_at_least_labels
