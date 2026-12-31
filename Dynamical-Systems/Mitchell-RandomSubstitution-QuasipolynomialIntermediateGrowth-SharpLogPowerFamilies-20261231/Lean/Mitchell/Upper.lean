import Mitchell.Complexity
namespace Mitchell
noncomputable section

def low (P : Params) (m : ℕ) : Finset Word := (Finset.range P.r).biUnion (words P m)
def high (P : Params) (m : ℕ) : Finset Word := words P m P.r
def twoPool (P : Params) (m : ℕ) : Finset Word :=
  join (low P m) (low P m) ∪ join (low P m) (high P m) ∪ join (high P m) (low P m)
def cross (P : Params) (m : ℕ) : Finset Word :=
  (Finset.range (P.k^m) ×ˢ twoPool P m).image (fun q => (q.2.drop q.1).take (P.k^m))
def candidates (P : Params) (m : ℕ) : Finset Word :=
  low P m ∪ high P m ∪ words P m (P.r+1) ∪ cross P m

theorem low_mem (P : Params) (m a : ℕ) (ha : a<P.r) {w : Word} (hw : w∈words P m a) :
    w∈low P m := Finset.mem_biUnion.mpr ⟨a,Finset.mem_range.mpr ha,hw⟩

theorem block_in_pool (P : Params) (m a : ℕ) (ha : a≤P.r) {w : Word}
    (hw : w∈words P m a) : w∈low P m ∪ high P m := by
  rcases lt_or_eq_of_le ha with h|rfl
  · exact Finset.mem_union_left _ (low_mem P m a h hw)
  · exact Finset.mem_union_right _ hw

theorem pair_in_pool (P : Params) (m a b : ℕ) (ha : a≤P.r) (hb : b≤P.r)
    (hne : ¬(a=P.r ∧ b=P.r)) {u v : Word} (hu : u∈words P m a) (hv : v∈words P m b) :
    u++v ∈ twoPool P m := by
  rcases lt_or_eq_of_le ha with hal|rfl
  · rcases lt_or_eq_of_le hb with hbl|rfl
    · exact Finset.mem_union_left _ (Finset.mem_union_left _ (mem_join.mpr ⟨u,low_mem P m a hal hu,v,low_mem P m b hbl hv,rfl⟩))
    · exact Finset.mem_union_left _ (Finset.mem_union_right _ (mem_join.mpr ⟨u,low_mem P m a hal hu,v,hv,rfl⟩))
  · rcases lt_or_eq_of_le hb with hbl|rfl
    · exact Finset.mem_union_right _ (mem_join.mpr ⟨u,hu,v,low_mem P m b hbl hv,rfl⟩)
    · exact (hne ⟨rfl,rfl⟩).elim

theorem expand_window (P : Params) (m : ℕ) (u w : Word) (hw : w∈expand (words P m) u)
    (hu : ∀ a∈u, a≤P.r) (hc : u.count P.r≤1)
    (off : ℕ) (ho : off+P.k^m≤w.length) :
    (w.drop off).take (P.k^m) ∈ candidates P m := by
  let L := P.k^m
  have hL : 0<L := pow_pos (by have := P.hk; omega) _
  induction u generalizing w off with
  | nil =>
    simp [expand] at hw; subst w
    change off+L≤0 at ho; omega
  | cons a u ih =>
    rcases mem_join.mp hw with ⟨v,hv,z,hz,rfl⟩
    have hvL : v.length=L := words_length P m a v hv
    have ha := hu a (by simp)
    have hu' : ∀ b∈u, b≤P.r := fun b hb => hu b (by simp [hb])
    have hc' : u.count P.r≤1 := by simp only [List.count_cons] at hc; omega
    by_cases hge : L≤off
    · have hdrop : (v++z).drop off=z.drop (off-L) := by
        rw [List.drop_append,List.drop_eq_nil_of_le (by omega),List.nil_append,hvL]
      rw [hdrop]
      exact ih z hz hu' hc' (off-L) (by simp [List.length_append,hvL] at ho; change _+L≤_; omega)
    · have hlt : off<L := by omega
      by_cases hzero : off=0
      · subst off
        have he : (v++z).take (P.k^m)=v := by change List.take L (v++z)=v; rw [← hvL]; exact List.take_left
        rw [List.drop_zero,he]
        exact Finset.mem_union_left _ (Finset.mem_union_left _ (block_in_pool P m a ha hv))
      · cases u with
        | nil =>
          simp [expand] at hz; subst z
          simp [hvL] at ho
          change off+L≤L at ho; omega
        | cons b u' =>
          rcases mem_join.mp hz with ⟨v',hv',z',hz',rfl⟩
          have hv'L : v'.length=L := words_length P m b v' hv'
          have hb := hu' b (by simp)
          have hne : ¬(a=P.r ∧ b=P.r) := by
            rintro ⟨rfl,rfl⟩
            simp only [List.count_cons,beq_self_eq_true,if_pos] at hc
            omega
          have hpair := pair_in_pool P m a b ha hb hne hv hv'
          have hLen : (v++v').length=L+L := by simp [hvL,hv'L]
          have he : ((v++(v'++z')).drop off).take L = ((v++v').drop off).take L := by
            rw [← List.append_assoc,List.drop_append_of_le_length (by omega)]
            exact List.take_append_of_le_length (by rw [List.length_drop,hLen]; omega)
          change ((v++(v'++z')).drop off).take L ∈ candidates P m
          rw [he]
          apply Finset.mem_union_right
          exact Finset.mem_image.mpr ⟨(off,v++v'),Finset.mem_product.mpr ⟨Finset.mem_range.mpr hlt,hpair⟩,rfl⟩

theorem factor_take (u v : Word) (hf : Factor u v) :
    ∃ off : ℕ, off+u.length≤v.length ∧ u=(v.drop off).take u.length := by
  rcases hf with ⟨l,r,rfl⟩
  refine ⟨l.length,by simp,?_⟩
  rw [List.append_assoc,List.drop_left,List.take_left]

theorem allowed_at_scale (P : Params) (m : ℕ) (w : Word)
    (hw : Allowed P w) (hl : w.length=P.k^m) : w∈candidates P m := by
  rcases hw with ⟨d,a,ha,v,hv,hf⟩
  rcases factor_take w v hf with ⟨off,ho,he⟩
  have hvLen := words_length P d a v hv
  have hdm : m≤d := by
    by_contra! h
    have h1 := Nat.pow_lt_pow_right (show 1<P.k by have := P.hk; omega) h
    omega
  rcases eq_or_lt_of_le hdm with rfl|h
  · have hoff : off=0 := by omega
    subst off
    have hev : w=v := by
      rw [List.drop_zero,hl,List.take_of_length_le (by omega)] at he
      exact he
    subst v
    by_cases had : a=P.r+1
    · subst a; exact Finset.mem_union_left _ (Finset.mem_union_right _ hv)
    · exact Finset.mem_union_left _ (Finset.mem_union_left _ (block_in_pool P m a (by omega) hv))
  · let l := d-m
    have heq : d=l+m := by dsimp [l]; omega
    rw [heq,words_add] at hv
    rcases Finset.mem_biUnion.mp hv with ⟨u,hu,hv⟩
    have hpos : 0<l := by dsimp [l]; omega
    obtain ⟨l',hl'⟩ := Nat.exists_eq_succ_of_ne_zero hpos.ne'
    rw [hl'] at hu
    have hLetters := fun b hb => words_positive_letters P l' a u hu ha b hb
    have hCount := words_positive_top P l' a u hu ha
    rw [he,hl]
    exact expand_window P m u v hv hLetters hCount off (by omega)

theorem low_length (P : Params) (m : ℕ) (w : Word) (hw : w∈low P m) :
    w.length=P.k^m := by
  rcases Finset.mem_biUnion.mp hw with ⟨a,_,hw⟩
  exact words_length P m a w hw

theorem cross_card (P : Params) (m : ℕ) :
    (cross P m).card ≤ P.k^m*((low P m).card^2+2*(low P m).card*(high P m).card) := by
  have h := Finset.card_image_le (s:=Finset.range (P.k^m) ×ˢ twoPool P m)
    (f:=fun q => (q.2.drop q.1).take (P.k^m))
  rw [Finset.card_product,Finset.card_range] at h
  apply h.trans
  apply Nat.mul_le_mul_left
  have h1 := Finset.card_union_le (join (low P m) (low P m) ∪ join (low P m) (high P m)) (join (high P m) (low P m))
  have h2 := Finset.card_union_le (join (low P m) (low P m)) (join (low P m) (high P m))
  have hh : ∀ w∈high P m, w.length=P.k^m := words_length P m P.r
  rw [join_card _ _ _ hh] at h1
  rw [join_card _ _ _ (low_length P m),join_card _ _ _ (low_length P m)] at h2
  unfold twoPool
  nlinarith

theorem p_upper_raw (P : Params) (m : ℕ) :
    p P (P.k^m) ≤ (low P m).card+(high P m).card+(words P m (P.r+1)).card+
      P.k^m*((low P m).card^2+2*(low P m).card*(high P m).card) := by
  have hs : actualWords P (P.k^m) ⊆ candidates P m := by
    intro w hw
    rcases (actualWords_iff P _ _).mp hw with ⟨hl,hw⟩
    exact allowed_at_scale P m w (actual_allowed P hw) hl
  apply (Finset.card_le_card hs).trans
  have h1 := Finset.card_union_le (low P m ∪ high P m ∪ words P m (P.r+1)) (cross P m)
  have h2 := Finset.card_union_le (low P m ∪ high P m) (words P m (P.r+1))
  have h3 := Finset.card_union_le (low P m) (high P m)
  have h4 := cross_card P m
  unfold candidates
  omega

end
end Mitchell

#print axioms Mitchell.low_mem
#print axioms Mitchell.block_in_pool
#print axioms Mitchell.pair_in_pool
#print axioms Mitchell.expand_window
#print axioms Mitchell.factor_take
#print axioms Mitchell.allowed_at_scale
#print axioms Mitchell.low_length
#print axioms Mitchell.cross_card
#print axioms Mitchell.p_upper_raw
