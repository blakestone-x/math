import RankGrowth

namespace RankBalance

-- The list is in reverse chronological order, matching reverse greedy signing.
inductive Packet (A : Finset ℕ) (L : ℕ) : Finset ℕ → ℕ → List (ℕ×ℕ) → Prop where
  | nil : Packet A L A L []
  | step {B T P u v} : Packet A L B T P → u∈B → v∈B → u<v → v-u≤T →
      Packet A L ((B.erase u).erase v) (T+(v-u)) ((u,v)::P)

theorem packet_subset {A B L T P} (h : Packet A L B T P) : B⊆A := by
  induction h with
  | nil => exact Finset.Subset.rfl
  | step h hu hv huv hd ih => exact (Finset.erase_subset _ _).trans ((Finset.erase_subset _ _).trans ih)

theorem packet_threshold {A B L T P} (h : Packet A L B T P) : L≤T := by
  induction h with
  | nil => omega
  | step h hu hv huv hd ih => omega

theorem packet_card {A B L T P} (h : Packet A L B T P) : A.card=B.card+2*P.length := by
  induction h with
  | nil => simp
  | @step B T P u v h hu hv huv hd ih =>
    have hv' : v∈B.erase u := Finset.mem_erase.mpr ⟨by omega,hv⟩
    rw [Finset.card_erase_of_mem hv',Finset.card_erase_of_mem hu,List.length_cons]
    have h1 := Finset.card_pos.mpr ⟨v,hv'⟩
    rw [Finset.card_erase_of_mem hu] at h1
    omega

theorem advance_steps (k K L : ℕ) (A : Finset ℕ) (hk : 0<k) (hK : 0<K)
    (hL : 16*k≤L) (hA : Bounded A (k*K)) (hAc : A.card=K)
    (n : ℕ) {B : Finset ℕ} {T : ℕ} {P : List (ℕ×ℕ)}
    (hP : Packet A L B T P) (hbudget : 4*(P.length+n)≤K) :
    ∃ B' T' P', Packet A L B' T' P' ∧ T≤T' ∧ P'.length≤P.length+n ∧
      (k*K≤T' ∨ 16*k*T+n*T≤16*k*T') := by
  induction n with
  | zero =>
    exact ⟨B,T,P,hP,le_rfl,by omega,Or.inr (by simp)⟩
  | succ n ih =>
    obtain ⟨C,U,Q,hQ,hTU,hQlen,hprogress⟩ := ih (by omega)
    by_cases hstop : k*K≤U
    · exact ⟨C,U,Q,hQ,hTU,by omega,Or.inl hstop⟩
    · have hprogress' := hprogress.resolve_left hstop
      have hCt := packet_threshold hQ
      have hCbound : Bounded C (k*K) := fun a ha => hA a (packet_subset hQ ha)
      have hc := packet_card hQ
      rw [hAc] at hc
      have hsize : K≤2*C.card := by omega
      obtain ⟨u,hu,v,hv,huv,hd,hdg⟩ :=
        dense_bin_pair k K U C hk hK (by omega) (lt_of_not_ge hstop) hsize hCbound
      refine ⟨(C.erase u).erase v,U+(v-u),(u,v)::Q,Packet.step hQ hu hv huv hd,by omega,by simp; omega,Or.inr ?_⟩
      have hmul : 16*k*T+(n+1)*T = 16*k*T+n*T+T := by ring
      have hmul' : 16*k*(U+(v-u))=16*k*U+16*k*(v-u) := by ring
      rw [hmul,hmul']
      omega

theorem double_round (k K L : ℕ) (A : Finset ℕ) (hk : 0<k) (hK : 0<K)
    (hL : 16*k≤L) (hA : Bounded A (k*K)) (hAc : A.card=K)
    {B : Finset ℕ} {T : ℕ} {P : List (ℕ×ℕ)}
    (hP : Packet A L B T P) (hbudget : 4*(P.length+16*k)≤K) :
    ∃ B' T' P', Packet A L B' T' P' ∧ T≤T' ∧ P'.length≤P.length+16*k ∧
      (k*K≤T' ∨ 2*T≤T') := by
  obtain ⟨B',T',P',hP',hTT,hLen,h⟩ :=
    advance_steps k K L A hk hK hL hA hAc (16*k) hP hbudget
  refine ⟨B',T',P',hP',hTT,hLen,?_⟩
  rcases h with h | h
  · exact Or.inl h
  · right
    have he : 16*k*(2*T)=16*k*T+16*k*T := by ring
    rw [← he] at h
    exact Nat.le_of_mul_le_mul_left h (by omega)

theorem growth_rounds (k K L : ℕ) (A : Finset ℕ) (hk : 0<k) (hK : 0<K)
    (hL : 16*k≤L) (hA : Bounded A (k*K)) (hAc : A.card=K)
    (q : ℕ) {B : Finset ℕ} {T : ℕ} {P : List (ℕ×ℕ)}
    (hP : Packet A L B T P) (hbudget : 4*(P.length+16*k*q)≤K) :
    ∃ B' T' P', Packet A L B' T' P' ∧ T≤T' ∧ P'.length≤P.length+16*k*q ∧
      (k*K≤T' ∨ 2^q*T≤T') := by
  induction q with
  | zero => exact ⟨B,T,P,hP,le_rfl,by simp,Or.inr (by simp)⟩
  | succ q ih =>
    have he : 16*k*(q+1)=16*k*q+16*k := by ring
    obtain ⟨C,U,Q,hQ,hTU,hQl,hprog⟩ := ih (by rw [he] at hbudget; omega)
    by_cases hstop : k*K≤U
    · exact ⟨C,U,Q,hQ,hTU,by rw [he]; omega,Or.inl hstop⟩
    · have hp := hprog.resolve_left hstop
      obtain ⟨D,V,W,hW,hUV,hWl,hdouble⟩ := double_round k K L A hk hK hL hA hAc hQ
        (by rw [he] at hbudget; omega)
      refine ⟨D,V,W,hW,hTU.trans hUV,by rw [he]; omega,?_⟩
      rcases hdouble with h | h
      · exact Or.inl h
      · right
        calc
          2^(q+1)*T = 2*(2^q*T) := by rw [pow_succ]; ring
          _ ≤ 2*U := Nat.mul_le_mul_left _ hp
          _ ≤ V := h

theorem packet_reaches (k K L q : ℕ) (A : Finset ℕ) (hk : 0<k) (hK : 0<K)
    (hL : 16*k≤L) (hA : Bounded A (k*K)) (hAc : A.card=K)
    (hbudget : 64*k*q≤K) (hgoal : k*K≤2^q*L) :
    ∃ B T P, Packet A L B T P ∧ k*K≤T := by
  obtain ⟨B,T,P,hP,_,_,h⟩ := growth_rounds k K L A hk hK hL hA hAc q
    (Packet.nil : Packet A L A L []) (by simp; convert hbudget using 1; ring)
  exact ⟨B,T,P,hP,h.elim id (hgoal.trans ·)⟩

end RankBalance

#print axioms RankBalance.Packet
#print axioms RankBalance.packet_subset
#print axioms RankBalance.packet_threshold
#print axioms RankBalance.packet_card
#print axioms RankBalance.advance_steps
#print axioms RankBalance.double_round
#print axioms RankBalance.growth_rounds
#print axioms RankBalance.packet_reaches
#print axioms RankBalance.Packet.nil
#print axioms RankBalance.Packet.step
