import MWS.Projective
namespace MWS
noncomputable section
open Classical Finset
variable {F : Type*} [Field F] [Fintype F] {s : ℕ}
local notation "q" => Fintype.card F
abbrev Rep (F : Type*) [Field F] (s : ℕ) := {u : Vec F s // norm u}

def repsEquiv : Rep F (s+1) ≃ (Rep F s ⊕ Vec F s) where
  toFun u := if h : u.val (Fin.last s)=1 then Sum.inr (Fin.init u.val)
    else Sum.inl ⟨Fin.init u.val,by rcases u.property with hu|⟨_,hu⟩; exact False.elim (h hu); exact hu⟩
  invFun p := match p with
    | Sum.inl u=>⟨Fin.snoc u.val 0,(norm_snoc _ _).2 (Or.inr ⟨rfl,u.property⟩)⟩
    | Sum.inr u=>⟨Fin.snoc u 1,(norm_snoc _ _).2 (Or.inl rfl)⟩
  left_inv u := by
    apply Subtype.ext
    dsimp
    split_ifs with h
    · change Fin.snoc (Fin.init u.val) 1=u.val
      rw [←h,Fin.snoc_init_self]
    · have hz : u.val (Fin.last s)=0 := by rcases u.property with h'|⟨h',_⟩; exact False.elim (h h'); exact h'
      change Fin.snoc (Fin.init u.val) 0=u.val
      rw [←hz,Fin.snoc_init_self]
  right_inv p := by cases p <;> simp [zero_ne_one]

theorem rep_card_succ : Fintype.card (Rep F (s+1))=Fintype.card (Rep F s)+q^s := by
  rw [Fintype.card_congr (repsEquiv (F:=F)),Fintype.card_sum]
  simp

theorem rep_card_geometric (s : ℕ) : (q-1)*Fintype.card (Rep F s)+1=q^s := by
  induction s with
  | zero=>simp [Rep,norm]
  | succ s ih=>
    rw [rep_card_succ,Nat.mul_add,pow_succ]
    have he : (q-1)*q^s=q*q^s-q^s := by rw [Nat.sub_mul,one_mul]
    rw [he]
    have hq : 0<q := Fintype.card_pos
    have hle : q^s≤q*q^s := Nat.le_mul_of_pos_left _ hq
    rw [mul_comm (q^s) q]
    omega
/-- Actual distinct nonzero Hamming-weight spectrum, counted by projective representatives. -/
def weightSpectrum (c : Mult F s) : Finset ℕ := (Finset.univ.filter fun u : Vec F s=>u≠0).image (wt c)
theorem spectrum_eq_reps (c : Mult F s) : weightSpectrum c=Finset.univ.image (fun u : Rep F s=>wt c u.val) := by
  ext a
  simp only [weightSpectrum,Finset.mem_image,Finset.mem_filter,Finset.mem_univ,true_and]
  constructor
  · rintro ⟨u,hu,rfl⟩
    obtain ⟨b,hb,hn⟩ := norm_exists u hu
    exact ⟨⟨scale b u,hn⟩,wt_scale c u hb⟩
  · rintro ⟨u,rfl⟩
    exact ⟨u.val,norm_ne_zero u.property,rfl⟩
theorem spectrum_card (c : Mult F s) (hg : Good c) : (weightSpectrum c).card=Fintype.card (Rep F s) := by
  rw [spectrum_eq_reps,Finset.card_image_of_injective]
  · exact Finset.card_univ
  · intro u v he
    exact Subtype.ext (hg _ _ u.property v.property he)

theorem spectrum_exact (c : Mult F s) (hg : Good c) : (q-1)*(weightSpectrum c).card+1=q^s := by
  rw [spectrum_card c hg,rep_card_geometric]
end
end MWS

#print axioms MWS.Rep
#print axioms MWS.repsEquiv
#print axioms MWS.rep_card_succ
#print axioms MWS.rep_card_geometric
#print axioms MWS.weightSpectrum
#print axioms MWS.spectrum_eq_reps
#print axioms MWS.spectrum_card
#print axioms MWS.spectrum_exact
