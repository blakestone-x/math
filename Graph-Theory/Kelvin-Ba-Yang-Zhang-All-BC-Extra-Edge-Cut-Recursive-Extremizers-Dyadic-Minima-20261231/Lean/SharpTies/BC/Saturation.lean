import BC.TieBound
namespace BC
noncomputable section
open Classical
open scoped BigOperators

/-- The alternating binary pattern ending 10, with exactly h set bits. -/
def T : ℕ→ℕ
  | 0 => 0
  | h+1 => 4*T h+2

def U (h : ℕ) := T h+1

theorem T_even (h : ℕ) : T h%2=0 := by
  cases h
  · simp [T]
  · simp [T]; omega

theorem U_odd (h : ℕ) : ∃ a, U h=2*a+1 :=
  ⟨T h/2,by unfold U; have := T_even h; omega⟩

theorem pop_T (h : ℕ) : pop (T h)=h := by
  induction h with
  | zero => simp [T,pop_zero]
  | succ h ih =>
    rw [T,show 4*T h+2=2*(2*T h+1) by ring,pop_even,pop_odd,ih]

theorem pop_U (h : ℕ) : pop (U h)=h+1 := by
  obtain ⟨a,ha⟩ := U_odd h
  have he : T h=2*a := by unfold U at ha; omega
  have hT := pop_T h
  rw [he,pop_even] at hT
  rw [ha,pop_odd,hT]

theorem U_succ (h : ℕ) : U (h+1)+1=4*U h := by
  simp [U,T]; ring

theorem U_closed (h : ℕ) : 3*U h=2^(2*h+1)+1 := by
  induction h with
  | zero => norm_num [U,T]
  | succ h ih =>
    have hh := U_succ h
    have he : 2^(2*(h+1)+1)=4*2^(2*h+1) := by
      rw [show 2*(h+1)+1=(2*h+1)+2 by omega,pow_add]
      ring
    rw [he]
    omega

theorem U_lt (h : ℕ) : U h<2^(2*h+1) := by
  have hp : 2≤2^(2*h+1) := by
    have := Nat.pow_le_pow_right (by decide : 0<2) (show 1≤2*h+1 by omega)
    simpa using this
  have he := U_closed h
  omega

def threshold (n : ℕ) := (2^(n-1)+2)/3

theorem radix_repr (n : ℕ) (hn : 2≤n) :
    ∃ h ε : ℕ, ε≤1 ∧ n=2*h+2+ε := by
  exact ⟨n/2-1,n%2,by omega,by omega⟩

theorem threshold_formula (h ε : ℕ) (hε : ε≤1) :
    threshold (2*h+2+ε)=2^ε*U h := by
  unfold threshold
  rw [show 2*h+2+ε-1=(2*h+1)+ε by omega,pow_add]
  have he := U_closed h
  have hh : ε=0 ∨ ε=1 := by omega
  rcases hh with rfl | rfl
  · simp; omega
  · norm_num; omega

/-- The descending family of nonterminal tie orders, indexed by t=0,...,h. -/
def tieOrder (n t : ℕ) := 2^(n-2*(t+1))*U t

theorem tieOrder_pos (n t : ℕ) : 0<tieOrder n t := by unfold tieOrder U; positivity

theorem tieOrder_v2 (n t : ℕ) : v2 (tieOrder n t)=n-2*(t+1) := by
  obtain ⟨a,ha⟩ := U_odd t
  exact v2_eq_of_factor (by rw [tieOrder,ha])

theorem tieOrder_pop (n t : ℕ) : pop (tieOrder n t)=t+1 := by
  rw [tieOrder,pop_factor,pop_U]

theorem tieOrder_lt (n t : ℕ) (ht : 2*(t+1)≤n) :
    tieOrder n t<2^(n-1) := by
  unfold tieOrder
  calc
    _ < 2^(n-2*(t+1))*2^(2*t+1) := Nat.mul_lt_mul_of_pos_left (U_lt t) (by positivity)
    _ = _ := by rw [← pow_add,show n-2*(t+1)+(2*t+1)=n-1 by omega]

theorem tieOrder_next (n t : ℕ) (ht : 2*(t+2)≤n) :
    tieOrder n (t+1)+2^(v2 (tieOrder n (t+1)))=tieOrder n t := by
  rw [tieOrder_v2]
  unfold tieOrder
  have he : 2^(n-2*(t+1))=2^(n-2*(t+1+1))*4 := by
    rw [show n-2*(t+1)=n-2*(t+1+1)+2 by omega,pow_add]
    norm_num
  rw [he,mul_assoc,← U_succ]
  ring

theorem tieOrder_next_zero (n : ℕ) (hn : 2≤n) :
    tieOrder n 0+2^(v2 (tieOrder n 0))=2^(n-1) := by
  rw [tieOrder_v2]
  unfold tieOrder
  simp only [Nat.zero_add,U,T,Nat.mul_one]
  rw [show n-1=n-2+1 by omega,two_pow_succ]

theorem tieOrder_xiZ_step (n t : ℕ) (ht : 2*(t+1)≤n) :
    xiZ n (tieOrder n t+2^(v2 (tieOrder n t)))=xiZ n (tieOrder n t) := by
  have he := slope_step n (tieOrder n t) (tieOrder_pos n t)
  rw [tieOrder_v2,tieOrder_pop] at he
  have hz : (n:ℤ)-2*(t+1:ℕ)-(n-2*(t+1):ℕ)=0 := by omega
  rw [hz,mul_zero] at he
  rw [tieOrder_v2]
  exact sub_eq_zero.mp he

theorem xiZ_terminal (n : ℕ) (hn : 0<n) :
    xiZ n (2^(n-1))=(2^(n-1):ℕ) := by
  have he := E_pow_double (n-1)
  have he' : 2*(E (2^(n-1)):ℤ)=(n-1:ℕ)*(2^(n-1):ℕ) := by exact_mod_cast he
  unfold xiZ
  rw [he']
  have hn' : (n:ℤ)-(n-1:ℕ)=1 := by omega
  linear_combination (2^(n-1):ℕ)*hn'

theorem tieOrder_xi (n t : ℕ) (ht : 2*(t+1)≤n) :
    xi n (tieOrder n t)=2^(n-1) := by
  have hZ : xiZ n (tieOrder n t)=xiZ n (2^(n-1)) := by
    induction t with
    | zero =>
      have he := tieOrder_xiZ_step n 0 ht
      rw [tieOrder_next_zero n (by omega)] at he
      exact he.symm
    | succ t ih =>
      have he := tieOrder_xiZ_step n (t+1) ht
      rw [tieOrder_next n t (by omega)] at he
      exact he.symm.trans (ih (by omega))
  have hN : 2^(n-1)≤2^n := Nat.pow_le_pow_right (by decide) (by omega)
  rw [xiZ_eq _ _ ((tieOrder_lt n t ht).le.trans hN),xiZ_terminal n (by omega)] at hZ
  exact_mod_cast hZ

theorem threshold_eq_tie (h ε : ℕ) (hε : ε≤1) :
    threshold (2*h+2+ε)=tieOrder (2*h+2+ε) h := by
  rw [threshold_formula h ε hε,tieOrder,show 2*h+2+ε-2*(h+1)=ε by omega]

def tieSet (n h : ℕ) : Finset ℕ :=
  insert (2^(n-1)) ((Finset.range (h+1)).image (tieOrder n))

theorem tieSet_card (n h : ℕ) (hn : 2*(h+1)≤n) :
    (tieSet n h).card=h+2 := by
  unfold tieSet
  rw [Finset.card_insert_of_notMem]
  · rw [Finset.card_image_of_injOn,Finset.card_range]
    intro a ha b hb he
    have ha' := Finset.mem_range.mp ha
    have hb' := Finset.mem_range.mp hb
    have h' := congrArg v2 he
    rw [tieOrder_v2,tieOrder_v2] at h'
    omega
  · rintro he
    obtain ⟨t,ht,he⟩ := Finset.mem_image.mp he
    have hlt := tieOrder_lt n t (by have := Finset.mem_range.mp ht; omega)
    omega

theorem M_pos (h ε : ℕ) (hε : ε≤1) : 0<threshold (2*h+2+ε) := by
  rw [threshold_eq_tie _ _ hε]
  exact tieOrder_pos _ _

theorem M_lt (h ε : ℕ) (hε : ε≤1) : threshold (2*h+2+ε)<2^(2*h+2+ε-1) := by
  rw [threshold_eq_tie _ _ hε]
  exact tieOrder_lt _ _ (by omega)

theorem tie_candidate_all (h ε : ℕ) (hε : ε≤1) :
    let n := 2*h+2+ε
    let M := threshold n
    ∀ t≤h, tieOrder n t∈candidates n M := by
  dsimp only
  let n := 2*h+2+ε
  let M := threshold n
  have hM : M=tieOrder n h := threshold_eq_tie h ε hε
  have hp : 0<M := M_pos h ε hε
  have hbase : tieOrder n h∈candidates n M := by
    rw [← hM]
    exact Finset.mem_image.mpr ⟨0,Finset.mem_range.mpr (by dsimp [n]; omega),by simp [round]⟩
  have hdown : ∀ d≤h, tieOrder n (h-d)∈candidates n M := by
    intro d
    induction d with
    | zero => intro _; simpa using hbase
    | succ d ih =>
      intro hd
      have hprev := ih (by omega)
      have he := next_candidate (n:=n) (m:=M) (r:=tieOrder n (h-d))
        (by dsimp [n]; omega) hp hprev (tieOrder_lt _ _ (by dsimp [n]; omega))
      have hstep : h-d=(h-(d+1))+1 := by omega
      rw [hstep,tieOrder_next n (h-(d+1)) (by dsimp [n]; omega)] at he
      exact he
  intro t ht
  have he := hdown (h-t) (by omega)
  rwa [show h-(h-t)=t by omega] at he

theorem candidates_M (h ε : ℕ) (hε : ε≤1) :
    let n := 2*h+2+ε
    candidates n (threshold n)=tieSet n h := by
  dsimp only
  let n := 2*h+2+ε
  let M := threshold n
  have hM : M=tieOrder n h := threshold_eq_tie h ε hε
  have hp : 0<M := M_pos h ε hε
  have hl : M≤2^(n-1) := (M_lt h ε hε).le
  have htC := tie_candidate_all h ε hε
  change (∀ t≤h, tieOrder n t∈candidates n M) at htC
  have hn : 0<n := by dsimp [n]; omega
  have hcover : ∀ t≤h, ∀ s∈candidates n M, tieOrder n t≤s →
      s=2^(n-1) ∨ ∃ u≤t, s=tieOrder n u := by
    intro t
    induction t with
    | zero =>
      intro ht s hs hle
      by_cases he : s=tieOrder n 0
      · exact Or.inr ⟨0,le_rfl,he⟩
      · have hlt : tieOrder n 0<s := lt_of_le_of_ne hle (fun h => he h.symm)
        have hnxt := next_candidate_le hp (htC 0 ht) hs hlt
        rw [tieOrder_next_zero n (by dsimp [n]; omega)] at hnxt
        exact Or.inl (le_antisymm (candidates_in_range n M s hn hl hs).2 hnxt)
    | succ t ih =>
      intro ht s hs hle
      by_cases he : s=tieOrder n (t+1)
      · exact Or.inr ⟨t+1,le_rfl,he⟩
      · have hlt : tieOrder n (t+1)<s := lt_of_le_of_ne hle (fun h => he h.symm)
        have hnxt := next_candidate_le hp (htC (t+1) ht) hs hlt
        rw [tieOrder_next n t (by dsimp [n]; omega)] at hnxt
        rcases ih (by omega) s hs hnxt with hN | ⟨u,hu,he⟩
        · exact Or.inl hN
        · exact Or.inr ⟨u,by omega,he⟩
  ext s
  simp only [tieSet,Finset.mem_insert,Finset.mem_image,Finset.mem_range]
  constructor
  · intro hs
    have hle := (candidates_in_range n M s hn hl hs).1
    rw [hM] at hle
    rcases hcover h le_rfl s hs hle with he | ⟨u,hu,he⟩
    · exact Or.inl he
    · exact Or.inr ⟨u,by omega,he.symm⟩
  · rintro (rfl | ⟨u,hu,rfl⟩)
    · exact endpoint_candidate n M hn hp hl
    · exact htC u (by omega)

end
#print axioms BC.T_even
#print axioms BC.U_odd
#print axioms BC.pop_T
#print axioms BC.pop_U
#print axioms BC.U_succ
#print axioms BC.U_closed
#print axioms BC.U_lt
#print axioms BC.radix_repr
#print axioms BC.threshold_formula
#print axioms BC.tieOrder_pos
#print axioms BC.tieOrder_v2
#print axioms BC.tieOrder_pop
#print axioms BC.tieOrder_lt
#print axioms BC.tieOrder_next
#print axioms BC.tieOrder_next_zero
#print axioms BC.tieOrder_xiZ_step
#print axioms BC.xiZ_terminal
#print axioms BC.tieOrder_xi
#print axioms BC.threshold_eq_tie
#print axioms BC.tieSet_card
#print axioms BC.M_pos
#print axioms BC.M_lt
#print axioms BC.tie_candidate_all
#print axioms BC.candidates_M

end BC
