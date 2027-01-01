import ExtraLifts
open Subgroup Finset
namespace CD
noncomputable section
open scoped Classical
variable {G : Type} [Group G] [Finite G] {B L R N P : Subgroup G} {p b : ℕ}

theorem component_card (hp : p.Prime) (bn : B ≤ N) (cb : Nat.card B = p^b)
    (co : ¬p ∣ B.relindex N) (sr : Nat.card R = clean (Nat.card N) p) :
    (Nat.card B).Coprime (Nat.card R) ∧ target N = (b+1)*target R := by
  have ci := (hp.coprime_iff_not_dvd.mpr co).symm
  obtain ⟨d,c,m⟩ := clean_spec (Nat.card_pos (α := N)) p
  have cn := rel_card bn
  have ix : Nat.card R = B.relindex N := by
    rw [sr]
    apply Nat.dvd_antisymm
    · exact (c.pow_right b).dvd_of_dvd_mul_left (d.trans (cn.symm.trans (by rw [cb])).dvd)
    exact m _ ((dvd_mul_left _ _).trans cn.dvd) ci
  have cp : (Nat.card B).Coprime (Nat.card R) := by rw [cb,ix]; exact ci.symm.pow_left _
  refine ⟨cp,?_⟩
  rw [← ix] at cn
  have h : target N = tau (Nat.card B)*target R := by
    unfold target tau
    rw [← cn,cp.card_divisors_mul]
  rwa [cb,tau_prime_pow hp] at h

theorem cyclic_lower_inside (R : Subgroup G) : target R ≤ (cyclics R).card := by
  apply (cyclic_lower R).trans
  apply card_le_card_of_injOn (Subgroup.map R.subtype)
  · intro U hu
    exact (mem_cyclics _ _).mpr ⟨(cyclic_iso (U.equivMapOfInjective _ R.subtype_injective)).mp
      ((mem_cyclics _ _).mp hu).1,map_subtype_le _⟩
  exact fun _ _ _ _ h => Subgroup.map_injective R.subtype_injective h

theorem combined_lower (hp : p.Prime) [B.Normal] [R.Normal] (bn : B ≤ N) (rn : R ≤ N)
    (cb : Nat.card B = p^b) (bl : B ≤ L) (cl : Nat.card L = p^(b+1)) (nc : ¬IsCyclic L)
    (T : Sylow p G) (lp : L ≤ T.1) (rp : (Nat.card T).Coprime (Nat.card R))
    (nt : target N = (b+1)*target R) :
    target N + target R ≤ (misses N).card + ((slots B L T.1).biUnion (packets R)).card := by
  have co := rp.of_dvd_left (card_dvd_of_le (bl.trans lp))
  have cm : B ≤ C R := by
    intro x hx
    apply mem_centralizer_iff.mpr
    intro y hy
    exact (commute_of_normal_of_disjoint B R inferInstance inferInstance
      (co_disjoint co) x y hx hy).symm.eq
  let S := slots B L T.1
  have part : (b+2-S.card) * target R ≤ (misses N).card := by
    apply (Nat.mul_le_mul_left _ (cyclic_lower_inside R)).trans
    rw [mul_comm,← smul_eq_mul,← sum_const]
    apply le_trans _ (slice_sum B R bn rn cm co)
    apply sum_le_sum
    intro F hf
    have fr := ((mem_cyclics _ _).mp hf).2
    have s := slot_slice hp bl nc cb cl T lp (cm.trans (centralizer_le fr))
      (co.of_dvd_right (card_dvd_of_le fr))
    change b+2 ≤ S.card + (slice B F).card at s
    omega
  have pk := packets_total rp S (fun _ h => (slot_mem.mp h).1)
  calc
    _ = (b+2)*target R := by rw [nt,Nat.succ_mul (b+1)]
    _ ≤ (b+2-S.card + S.card)*target R := Nat.mul_le_mul_right _ (by omega)
    _ ≤ _ := by rw [Nat.add_mul]; exact Nat.add_le_add part pk

def rest (N : Subgroup G) [N.Normal] (I : Subgroup (G ⧸ N)) :=
  (cyclics (⊤ : Subgroup G)).filter fun W =>
    W.map (QuotientGroup.mk' N) ≠ ⊥ ∧ W.map (QuotientGroup.mk' N) ≠ I

theorem rest_weight [N.Normal] [Group.IsNilpotent N] (hp : p.Prime)
    (sr : Nat.card R = clean (Nat.card N) p) (I : Subgroup (G ⧸ N)) (ip : Nat.card I = p) :
    target G ≤ target N + target R + (rest N I).card := by
  haveI := Fact.mk hp
  let f := QuotientGroup.mk' N
  let S := cyclics (⊤ : Subgroup (G ⧸ N))
  have hb : (⊥ : Subgroup (G ⧸ N)) ∈ S := by simp [S]; infer_instance
  have ib : I ≠ ⊥ := fun e => hp.ne_one (ip.symm.trans (Subgroup.card_eq_one.mpr e))
  have hi : I ∈ S.erase ⊥ := mem_erase.mpr ⟨ib,(mem_cyclics _ _).mpr ⟨isCyclic_of_prime_card ip,le_top⟩⟩
  have bot : weight (Nat.card N) (⊥ : Subgroup (G ⧸ N)) = target N := by
    rw [weight,card_bot,clean_one Nat.card_pos]; rfl
  have wi : weight (Nat.card N) I = target R := by rw [weight,ip,← sr]; rfl
  apply (universal_weights N).1.trans
  change (∑ U ∈ S, weight (Nat.card N) U) ≤ _
  rw [← add_sum_erase _ _ hb,← add_sum_erase _ _ hi,bot,wi,← add_assoc]
  apply Nat.add_le_add_left
  apply le_trans (b := ∑ U ∈ (S.erase ⊥).erase I, (liftSet 1 f U).card)
  · apply sum_le_sum
    intro U h
    exact weighted_lifts N U ((mem_cyclics _ _).mp (mem_of_mem_erase (mem_of_mem_erase h))).1
  unfold liftSet
  apply (sum_card_fiberwise_eq_card_filter (selected G 1) ((S.erase ⊥).erase I)
    (Subgroup.map f)).le.trans
  rw [selected_one]
  apply card_le_card
  intro W hw
  obtain ⟨cw,m⟩ := mem_filter.mp hw
  obtain ⟨i,j⟩ := mem_erase.mp m
  exact mem_filter.mpr ⟨cw,(mem_erase.mp j).1,i⟩

omit [Finite G] in
theorem main_image [N.Normal] (bn : B ≤ N) (bl : B ≤ L)
    (lp : L ≤ P) (cut : P ⊓ N ≤ B) (cb : Nat.card B = p^b) (cl : Nat.card L = p^(b+1))
    (hp : p.Prime) : Nat.card ↥(L.map (QuotientGroup.mk' N)) = p := by
  have eq : L ⊓ N = B := le_antisymm ((inf_le_inf_right N lp).trans cut) (le_inf bl bn)
  rw [← relindex_ker,QuotientGroup.ker_mk',← inf_relindex_left,eq]
  have c := rel_card bl
  rw [cb,cl,pow_succ] at c
  exact Nat.eq_of_mul_eq_mul_left (pow_pos hp.pos _) c

theorem separated_omissions [N.Normal] [Group.IsNilpotent R] (en : Envelope N)
    (hp : p.Prime) (pg : IsPGroup p P) (rn : R ≤ N) (cut : P ⊓ N ≤ B)
    (co : (Nat.card P).Coprime (Nat.card R)) (ip : Nat.card ↥(L.map (QuotientGroup.mk' N)) = p) :
    (misses N).card + ((slots B L P).biUnion (packets R)).card +
      (rest N (L.map (QuotientGroup.mk' N))).card ≤ delta G := by
  haveI := Fact.mk hp
  let f := QuotientGroup.mk' N
  let I := L.map f
  let X := (slots B L P).biUnion (packets R)
  have prop (W : Subgroup G) (hw : W ∈ X) :
      ¬W ≤ N ∧ ¬Maximal W ∧ (IsCyclic W → W.map f = I) := by
    obtain ⟨V,hv,m⟩ := mem_biUnion.mp hw
    obtain ⟨vp,vb,kind⟩ := slot_mem.mp hv
    haveI := (pg.to_le vp).isNilpotent
    obtain ⟨nw,cy,eq⟩ := packet_properties rn (co.of_dvd_left (card_dvd_of_le vp)) m
    have nz : V.map f ≠ ⊥ := by
      rw [Ne,Subgroup.map_eq_bot_iff,show f.ker = N from QuotientGroup.ker_mk' N]
      exact fun vn => vb ((le_inf vp vn).trans cut)
    have out : ¬W ≤ N := by
      rw [← QuotientGroup.ker_mk' N,← Subgroup.map_eq_bot_iff,eq]
      exact nz
    refine ⟨out,fun e => out (en.2.2.2.1 W nw e),?_⟩
    intro cw
    have vl := kind.resolve_right (not_not.mpr (cy cw))
    have vi : V.map f ≤ I := map_mono vl
    have c : Nat.card ↥(V.map f) = p := ((Nat.dvd_prime hp).mp
      ((card_dvd_of_le vi).trans ip.dvd)).resolve_left (mt Subgroup.card_eq_one.mp nz)
    exact eq.trans (eq_of_le_of_card_ge vi (ip.trans c.symm).le)
  have dis : Disjoint (misses N) X :=
    Finset.disjoint_left.mpr fun _ h k => (prop _ k).1 (mem_misses.mp h).1
  have outside (W : Subgroup G) (hw : W ∈ rest N I) : ¬W ≤ N ∧ ¬Maximal W ∧ W ∉ X := by
    obtain ⟨cw,ne,neq⟩ := mem_filter.mp hw
    have cy := ((mem_cyclics _ _).mp cw).1
    rw [Ne,Subgroup.map_eq_bot_iff,QuotientGroup.ker_mk'] at ne
    exact ⟨ne,fun m => ne (en.capture W cy m),fun w => neq ((prop W w).2.2 cy)⟩
  have dis' : Disjoint (misses N ∪ X) (rest N I) := by
    apply Finset.disjoint_left.mpr
    intro W h k
    rcases mem_union.mp h with l|r
    · exact (outside W k).1 (mem_misses.mp l).1
    exact (outside W k).2.2 r
  rw [← card_union_of_disjoint dis,← card_union_of_disjoint dis',← misses_top]
  apply card_le_card
  intro W hw
  refine mem_misses.mpr ⟨le_top,?_⟩
  rcases mem_union.mp hw with m|r
  · rcases mem_union.mp m with l|k
    · exact (mem_misses.mp l).2
    exact (prop W k).2.1
  exact (outside W r).2.1
end
end CD
