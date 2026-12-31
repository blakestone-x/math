import Counting.BlockCount
namespace A202062.Counting

def slack (w : Word) : ℕ := rises w+1-peak w

def highMode (w : Word) : Prop := w.headD 0=peak w

theorem ascent_append_iff (a : ℕ) (w : Word) (x : ℕ)
    (hv : Valid (a::w)) (hp : Primitive (a::w)) :
    Valid (x::a::w) ∧ Primitive (x::a::w) ∧ a<x ↔
      ∃ j : ℕ, x=peak (a::w)+j ∧ j≤slack (a::w) ∧
        (a=peak (a::w) → 0<j) := by
  have hpeak := peak_le_rises hv.1
  have ha : a≤peak (a::w) := le_peak_head (a::w)
  constructor
  · rintro ⟨hv',hp',hax⟩
    have hv0 := (valid_cons (by simp : a::w≠[]) x).mp hv'
    have hmax : peak (a::w)≤x := by
      by_contra! h
      have hl := mem_legalBelow.mpr ⟨h,hv0.2.2⟩
      have := low_le_last hl; omega
    refine ⟨x-peak (a::w),by omega,?_ ,?_⟩
    · unfold slack; omega
    · intro h; omega
  · rintro ⟨j,rfl,hj,hj0⟩
    have hax : a<peak (a::w)+j := by
      by_cases he : a=peak (a::w)
      · have := hj0 he; omega
      · omega
    have hj' : peak (a::w)+j≤rises (a::w)+1 := by unfold slack at hj; omega
    have hforb := forbidden_above_peak (w:=a::w) (x:=peak (a::w)+j) (by omega)
    have hvalid := (valid_cons (by simp : a::w≠[]) _).mpr ⟨hv,hj',hforb⟩
    have hprim := (primitive_cons (by simp : a::w≠[]) _).mpr ⟨Nat.ne_of_gt hax,hp⟩
    exact ⟨hvalid,hprim,hax⟩

theorem ascent_state (a : ℕ) (w : Word) (j : ℕ)
    (hv : Valid (a::w)) (hj : j≤slack (a::w)) (hj0 : a=peak (a::w) → 0<j) :
    let u := (peak (a::w)+j)::a::w
    peak u=peak (a::w)+j ∧
      rises u=rises (a::w)+1 ∧
      (legalBelow u).length=(legalBelow (a::w)).length+j ∧
      slack u=slack (a::w)+1-j ∧
      highMode u := by
  have hpeak := peak_le_rises hv.1
  have ha : a≤peak (a::w) := le_peak_head (a::w)
  have hax : a<peak (a::w)+j := by
    by_cases he : a=peak (a::w)
    · have := hj0 he; omega
    · omega
  let x := peak (a::w)+j
  have h1 : peak (x::a::w)=x := by change max x (peak (a::w))=x; exact max_eq_left (by dsimp [x]; omega)
  have h2 : rises (x::a::w)=rises (a::w)+1 := by simp [rises,hax,x]
  have h3 : (legalBelow (x::a::w)).length=(legalBelow (a::w)).length+j := by
    rw [legalBelow_high (show peak (a::w)≤x by dsimp [x]; omega)]
    simp [x]
  refine ⟨h1,h2,h3,?_ ,?_⟩
  · unfold slack; rw [h1,h2]; dsimp [x]; unfold slack at hj; omega
  · unfold highMode; exact h1.symm

theorem descent_state (a : ℕ) (w ds : Word) (hd : DescentBlock (a::w) ds)
    (hn : ds≠[]) :
    peak (ds++a::w)=peak (a::w) ∧ rises (ds++a::w)=rises (a::w) ∧
      slack (ds++a::w)=slack (a::w) ∧ ¬highMode (ds++a::w) := by
  have hm := peak_desc (a::w) ds hd.1
  have hr := descent_rises (a::w) ds (by simp) hd.1
  refine ⟨hm,hr,by unfold slack; rw [hm,hr],?_⟩
  unfold highMode
  rw [hm]
  cases ds with
  | nil => contradiction
  | cons b ds =>
    have hlt : b<peak (ds++a::w) := lt_of_lt_of_le hd.1.2 (le_peak_head _)
    have he := peak_desc (a::w) ds hd.1.1
    rw [he] at hlt
    exact Nat.ne_of_lt hlt

def BlockStep (w v : Word) : Prop :=
  ∃ x : ℕ, ∃ ds : Word, v=ds++x::w ∧ w≠[] ∧ w.headD 0<x ∧
    Valid (x::w) ∧ Primitive (x::w) ∧ DescentBlock (x::w) ds

inductive Blocks : ℕ → Word → Prop
  | seed : Blocks 0 [0]
  | next {k : ℕ} {w v : Word} : Blocks k w → BlockStep w v → Blocks (k+1) v

theorem blockStep_rises {w v : Word} (h : BlockStep w v) : rises v=rises w+1 := by
  rcases h with ⟨x,ds,rfl,hn,hx,hv,hp,hd⟩
  rw [descent_rises (x::w) ds (by simp) hd.1,rises_cons_nonempty _ _ hn,if_pos hx]

theorem blocks_rises {k : ℕ} {w : Word} (h : Blocks k w) : rises w=k := by
  induction h with
  | seed => rfl
  | next h0 h1 ih => rw [blockStep_rises h1,ih]

theorem blocks_nonempty {k : ℕ} {w : Word} (h : Blocks k w) : w≠[] := by
  cases h with
  | seed => simp
  | next h0 h1 => rcases h1 with ⟨x,ds,rfl,_,_,_,_,_⟩; simp

theorem blocks_valid {k : ℕ} {w : Word} (h : Blocks k w) : Valid w ∧ Primitive w := by
  cases h with
  | seed => simp [Valid,Ascent,Avoids,forbidden,Primitive]
  | next h0 h1 => rcases h1 with ⟨x,ds,rfl,_,_,_,_,h⟩; exact h.2


theorem blocks_desc_extend {k : ℕ} {u : Word} (h : Blocks k u) (a : ℕ)
    (ha : a<u.headD 0) (hv : Valid (a::u)) (hp : Primitive (a::u)) :
    Blocks k (a::u) := by
  cases h with
  | seed => simp at ha
  | @next k base v h0 h1 =>
    rcases h1 with ⟨x,ds,rfl,hn0,hx,hv1,hp1,hd⟩
    have hd' : Desc (x::base) (a::ds) := ⟨hd.1,ha⟩
    exact Blocks.next h0 ⟨x,a::ds,rfl,hn0,hx,hv1,hp1,hd',hv,hp⟩

theorem blocks_complete (w : Word) (hn : w≠[]) (hv : Valid w) (hp : Primitive w) :
    Blocks (rises w) w := by
  induction w with
  | nil => contradiction
  | cons a w ih =>
    cases w with
    | nil =>
      have ha : a=0 := hv.1
      subst a; exact Blocks.seed
    | cons b w =>
      have hv0 := (valid_cons (by simp : b::w≠[]) a).mp hv
      have hp0 := (primitive_cons (by simp : b::w≠[]) a).mp hp
      have hB := ih (by simp) hv0.1 hp0.2
      by_cases hab : b<a
      · have hstep : BlockStep (b::w) (a::b::w) :=
          ⟨a,[],rfl,by simp,hab,hv,hp,True.intro,hv,hp⟩
        have he : rises (a::b::w)=rises (b::w)+1 := by simp [rises,hab]
        rw [he]; exact Blocks.next hB hstep
      · have hab' : a<b := by
          have hne : a≠b := hp0.1
          omega
        have he : rises (a::b::w)=rises (b::w) := by simp [rises,hab]
        rw [he]
        exact blocks_desc_extend hB a hab' hv hp

theorem blocks_iff (k : ℕ) (w : Word) :
    Blocks k w ↔ w≠[] ∧ Valid w ∧ Primitive w ∧ rises w=k := by
  constructor
  · intro h; exact ⟨blocks_nonempty h,(blocks_valid h).1,(blocks_valid h).2,blocks_rises h⟩
  · rintro ⟨hn,hv,hp,rfl⟩; exact blocks_complete w hn hv hp

theorem cut_unique (ds : Word) (x : ℕ) (w : Word) (ds' : Word) (x' : ℕ) (w' : Word)
    (h : ds++x::w=ds'++x'::w') (hd : Desc (x::w) ds) (hd' : Desc (x'::w') ds')
    (ha : w.headD 0<x) (ha' : w'.headD 0<x') :
    ds=ds' ∧ x=x' ∧ w=w' := by
  induction ds generalizing ds' with
  | nil =>
    cases ds' with
    | nil => simpa using h
    | cons b ds' =>
      simp only [List.nil_append,List.cons_append,List.cons.injEq] at h
      rcases h with ⟨rfl,rfl⟩
      exact (Nat.lt_asymm hd'.2 ha).elim
  | cons a ds ih =>
    cases ds' with
    | nil =>
      simp only [List.nil_append,List.cons_append,List.cons.injEq] at h
      rcases h with ⟨rfl,rfl⟩
      exact (Nat.lt_asymm hd.2 ha').elim
    | cons b ds' =>
      simp only [List.cons_append,List.cons.injEq] at h
      rcases h with ⟨rfl,h⟩
      obtain ⟨rfl,rfl,rfl⟩ := ih ds' h hd.1 hd'.1
      exact ⟨rfl,rfl,rfl⟩

theorem first_block (v : Word) :
    BlockStep [0] v ↔ v=[1,0] ∨ v=[0,1,0] := by
  constructor
  · rintro ⟨x,ds,rfl,hn,hx,hv,hp,hd⟩
    have hx1 : x=1 := by
      have h := (valid_cons (by simp : [0]≠[]) x).mp hv
      simp [rises] at h
      simp at hx
      omega
    subst x
    have hs := (descentBlock_iff_sublist 1 [0] ds hv hp (by decide)).mp hd
    have hL : legalBelow [1,0]=[0] := by decide
    rw [hL] at hs
    have hh : ds.length≤1 := by simpa using hs.length_le
    cases ds with
    | nil => exact Or.inl rfl
    | cons a ds =>
      have hnull : ds=[] := by apply List.eq_nil_of_length_eq_zero; have hlen := hs.length_le; simp only [List.length_cons,List.length_nil] at hlen; omega
      subst ds
      have ha : a=0 := by simpa using hs.subset (by simp)
      subst a; exact Or.inr rfl
  · rintro (rfl|rfl)
    · exact ⟨1,[],rfl,by simp,by decide,by simp [Valid,Ascent,Avoids,forbidden,rises],by simp [Primitive],by simp [DescentBlock,Desc,Valid,Ascent,Avoids,Primitive,forbidden,rises]⟩
    · exact ⟨1,[0],rfl,by simp,by decide,by simp [Valid,Ascent,Avoids,forbidden,rises],by simp [Primitive],by simp [DescentBlock,Desc,Valid,Ascent,Avoids,Primitive,forbidden,rises]⟩

end A202062.Counting

#print axioms A202062.Counting.ascent_append_iff
#print axioms A202062.Counting.ascent_state
#print axioms A202062.Counting.descent_state
#print axioms A202062.Counting.blockStep_rises
#print axioms A202062.Counting.blocks_rises
#print axioms A202062.Counting.blocks_nonempty
#print axioms A202062.Counting.blocks_valid
#print axioms A202062.Counting.blocks_desc_extend
#print axioms A202062.Counting.blocks_complete
#print axioms A202062.Counting.blocks_iff
#print axioms A202062.Counting.cut_unique
#print axioms A202062.Counting.first_block
