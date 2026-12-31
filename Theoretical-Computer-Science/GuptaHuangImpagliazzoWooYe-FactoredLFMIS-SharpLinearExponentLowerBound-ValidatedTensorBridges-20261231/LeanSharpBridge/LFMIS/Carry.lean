import LFMIS.Digits
namespace LFMIS
variable {b : ℕ}
theorem quotient_unique (B u v u' v' : ℕ) (hv : v < B) (hv' : v' < B)
    (he : u*B+v = u'*B+v') : u=u' ∧ v=v' := by
  have hB : 0 < B := by omega
  have hq := congrArg (fun n => n / B) he
  dsimp only at hq
  rw [Nat.mul_comm u B,Nat.mul_comm u' B,Nat.mul_add_div hB,Nat.mul_add_div hB,
    Nat.div_eq_of_lt hv,Nat.div_eq_of_lt hv',Nat.add_zero,Nat.add_zero] at hq
  exact ⟨hq,by rwa [hq,Nat.add_left_cancel_iff] at he⟩
theorem carry_numeric (B u v u' v' : ℕ) (hv : v < B) (hv' : v' < B) :
    u'*B+v' = u*B+v+1 ↔ (u'=u ∧ v'=v+1) ∨ (u'=u+1 ∧ v+1=B ∧ v'=0) := by
  constructor
  · intro he
    by_cases h : v+1 < B
    · exact Or.inl (quotient_unique B u' v' u (v+1) hv' h (by omega))
    · have hB : v+1=B := by omega
      have he' : u'*B+v' = (u+1)*B+0 := by rw [Nat.add_mul,one_mul,Nat.add_zero]; omega
      have hh := quotient_unique B u' v' (u+1) 0 hv' (by omega) he'
      exact Or.inr ⟨hh.1,hB,hh.2⟩
  · rintro (⟨rfl,rfl⟩ | ⟨rfl,hv0,rfl⟩)
    · omega
    · rw [Nat.add_mul,one_mul,Nat.add_zero]
      omega
theorem path_carry (hb : 0 < b) (x y u v : List (Fin b))
    (h1 : x.length = u.length) (h2 : y.length = v.length) :
    pathEdge (x++y) (u++v) ↔
    (x=u ∧ pathEdge y v) ∨ (pathEdge x u ∧ wrapEdge y v) := by
  unfold pathEdge wrapEdge
  simp only [List.length_append,h1,h2,true_and,rank_append]
  rw [carry_numeric (b ^ v.length) (rank x) (rank y) (rank u) (rank v)
    (by rw [← h2]; exact rank_lt hb y) (rank_lt hb v)]
  constructor
  · rintro (⟨he,hv⟩ | h)
    · exact Or.inl ⟨rank_inj hb x u h1 he.symm,hv⟩
    · exact Or.inr h
  · rintro (⟨rfl,hv⟩ | h)
    · exact Or.inl ⟨rfl,hv⟩
    · exact Or.inr h
theorem wrap_append (hb : 0 < b) (x y u v : List (Fin b))
    (h1 : x.length = u.length) (h2 : y.length = v.length) :
    wrapEdge (x++y) (u++v) ↔ wrapEdge x u ∧ wrapEdge y v := by
  have hy := rank_lt hb y
  have hv := rank_lt hb v
  have hx := rank_lt hb x
  have hpow : 0 < b ^ v.length := pow_pos hb _
  rw [h2] at hy
  unfold wrapEdge
  simp only [List.length_append,h1,h2,true_and,rank_append,pow_add]
  have hx' : rank x < b ^ u.length := by simpa [← h1] using hx
  constructor
  · rintro ⟨hm,hz⟩
    have hxmax : rank x+1=b ^ u.length := by
      by_contra hne
      have hle : rank x+1 < b ^ u.length := by omega
      have hmul := Nat.mul_le_mul_right (b ^ v.length) (show rank x+2 ≤ b ^ u.length by omega)
      rw [Nat.add_mul] at hmul
      nlinarith
    have hymax : rank y+1=b ^ v.length := by
      have he := congrArg (fun n : ℕ => n * b ^ v.length) hxmax
      dsimp only at he
      rw [Nat.add_mul,one_mul] at he
      omega
    have hu0 : rank u=0 := by
      rw [Nat.add_eq_zero_iff] at hz
      exact (Nat.mul_eq_zero.mp hz.1).resolve_right hpow.ne'
    exact ⟨⟨hxmax,hu0⟩,⟨hymax,by omega⟩⟩
  · rintro ⟨⟨hxmax,hu0⟩,hymax,hv0⟩
    refine ⟨?_,by simp [hu0,hv0]⟩
    have he := congrArg (fun n : ℕ => n * b ^ v.length) hxmax
    dsimp only at he
    rw [Nat.add_mul,one_mul] at he
    omega
end LFMIS

#print axioms LFMIS.quotient_unique
#print axioms LFMIS.carry_numeric
#print axioms LFMIS.path_carry
#print axioms LFMIS.wrap_append
