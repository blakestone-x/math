import QCounter.Labelled
namespace QCounter
attribute [local instance] Classical.propDecidable
set_option linter.constructorNameAsVariable false

def SyntaxOK (st : GlobalState) (w : List Input) : Prop :=
  match st.1 with
  | .collect _ _ dirty done =>
    (w=[] ∧ dirty=false ∧ done=true) ∨ ∃ b bs,w=encode (b::bs)
  | .wait _ _ => ∃ l bs,w=.label l::encode bs
  | .sink => False

theorem source_format_sound (st : GlobalState) (w : List Input)
    (h : acceptProbability st w≠0) : SyntaxOK st w := by
  induction w generalizing st with
  | nil =>
    obtain ⟨ph,z⟩ := st
    cases ph with
    | sink => simp [acceptProbability,accepted] at h
    | wait s k => simp [acceptProbability,accepted] at h
    | collect s m dirty done =>
      simp only [acceptProbability] at h
      have ha : accepted (.collect s m dirty done,z) := by
        by_contra! hh
        simp [hh] at h
      cases dirty <;> cases done <;> simp [accepted] at ha
      exact Or.inl ⟨rfl,rfl,rfl⟩
  | cons l w ih =>
    obtain ⟨ph,z⟩ := st
    cases ph with
    | sink => exact False.elim (h (probability_sink _ _))
    | wait s k =>
      cases l with
      | base a => simp [acceptProbability,update,probability_sink] at h
      | sep => simp [acceptProbability,update,probability_sink] at h
      | label l =>
        by_cases hk : k=required s l
        · simp only [acceptProbability,update,if_pos hk] at h
          have hnon : acceptProbability (.collect .A .pre false true,z) w≠0 ∨
              acceptProbability (.collect .B .pre false true,z) w≠0 := by
            by_contra! hh
            rw [hh.1,hh.2] at h
            norm_num at h
          rcases hnon with hA|hB
          · have hh := ih _ hA
            change (w=[] ∧ false=false ∧ true=true) ∨ ∃ b bs,w=encode (b::bs) at hh
            rcases hh with ⟨rfl,_,_⟩|⟨b,bs,rfl⟩
            · exact ⟨l,[],rfl⟩
            · exact ⟨l,b::bs,rfl⟩
          · have hh := ih _ hB
            change (w=[] ∧ false=false ∧ true=true) ∨ ∃ b bs,w=encode (b::bs) at hh
            rcases hh with ⟨rfl,_,_⟩|⟨b,bs,rfl⟩
            · exact ⟨l,[],rfl⟩
            · exact ⟨l,b::bs,rfl⟩
        · simp [acceptProbability,update,hk,probability_sink] at h
    | collect s m dirty done =>
      cases l with
      | base a =>
        have hh := ih _ (show acceptProbability (.collect s (stepWord s (m,z) a).1 true done,(stepWord s (m,z) a).2) w≠0 from h)
        change (w=[] ∧ true=false ∧ done=true) ∨ ∃ b bs,w=encode (b::bs) at hh
        rcases hh with ⟨_,hn,_⟩|⟨⟨v,u⟩,bs,hv⟩
        · contradiction
        · exact Or.inr ⟨(a::v,u),bs,by rw [hv]; simp [encode,encodeBlock]⟩
      | sep =>
        by_cases h3 : endKind (m,z)=.three
        · simp [acceptProbability,update,h3,probability_sink] at h
        · have hh := ih _ (show acceptProbability (.wait s (endKind (m,z)),z) w≠0 from by simpa [acceptProbability,update,h3] using h)
          obtain ⟨u,bs,hw⟩ := hh
          exact Or.inr ⟨([],u),bs,by rw [hw]; rfl⟩
      | label l => simp [acceptProbability,update,probability_sink] at h

theorem source_malformed_reject (w : List Input) (h : ¬Format w) : L2Accept w=0 := by
  have h0 (s : Side) : acceptProbability (fresh s false) w=0 := by
    by_contra! hh
    have hs := source_format_sound _ w hh
    change (w=[] ∧ false=false ∧ false=true) ∨ ∃ b bs,w=encode (b::bs) at hs
    rcases hs with ⟨_,_,hf⟩|⟨b,bs,he⟩
    · contradiction
    · exact h ⟨b::bs,by simp,he⟩
  simp [L2Accept,h0]

theorem blockProduct_bounds (bs : List Block) : 0≤blockProduct bs ∧ blockProduct bs≤1 := by
  induction bs with
  | nil => simp [blockProduct]
  | cons b bs ih =>
    have h := blockP_bounds b
    rw [blockProduct]
    exact ⟨mul_nonneg h.1 ih.1,mul_le_one₀ h.2 ih.1 ih.2⟩

theorem blockProduct_good (bs : List Block) (h : ∀ b∈bs,Good b) : blockProduct bs=1 := by
  induction bs with
  | nil => rfl
  | cons b bs ih =>
    rw [blockProduct,blockP_good b (h b (by simp)),ih (fun c hc=>h c (by simp [hc])),one_mul]

theorem blockProduct_bad (bs : List Block) (h : ¬∀ b∈bs,Good b) :
    blockProduct bs≤1/2 := by
  induction bs with
  | nil => simp at h
  | cons b bs ih =>
    rw [blockProduct]
    by_cases hb : Good b
    · rw [blockP_good _ hb,one_mul]
      apply ih
      intro hh; apply h
      intro c hc; rcases List.mem_cons.mp hc with rfl|hc
      · exact hb
      · exact hh c hc
    · have hbp := blockP_bad b hb
      have hps := blockProduct_bounds bs
      have hpp := blockP_bounds b
      exact (mul_le_mul_of_nonneg_left hps.2 hpp.1).trans (by simpa using hbp)

theorem source_L2_probability (w : List Input) :
    (L2 w → L2Accept w=1) ∧ (¬L2 w → L2Accept w≤1/2) := by
  classical
  constructor
  · rintro ⟨bs,hn,rfl,hg⟩
    cases bs with
    | nil => contradiction
    | cons b bs =>
      rw [source_L2_encoded_probability]
      exact blockProduct_good _ hg
  · intro hn
    by_cases hf : Format w
    · obtain ⟨bs,hne,rfl⟩ := hf
      cases bs with
      | nil => contradiction
      | cons b bs =>
        rw [source_L2_encoded_probability]
        apply blockProduct_bad
        intro h
        exact hn ⟨b::bs,by simp,rfl,h⟩
    · rw [source_malformed_reject _ hf]
      norm_num

theorem source_L2_two_sided (w : List Input) :
    (L2 w → (2/3:ℚ)*L2Accept w=2/3) ∧ (¬L2 w → (2/3:ℚ)*L2Accept w≤1/3) := by
  obtain ⟨h1,h2⟩:=source_L2_probability w
  constructor
  · intro h; rw [h1 h,mul_one]
  · intro h; have := h2 h; linarith


#print axioms QCounter.source_format_sound
#print axioms QCounter.source_malformed_reject
#print axioms QCounter.blockProduct_bounds
#print axioms QCounter.blockProduct_good
#print axioms QCounter.blockProduct_bad
#print axioms QCounter.source_L2_probability
#print axioms QCounter.source_L2_two_sided

end QCounter
