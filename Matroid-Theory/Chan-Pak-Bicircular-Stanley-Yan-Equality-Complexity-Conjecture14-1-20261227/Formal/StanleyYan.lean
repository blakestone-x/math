import BicircularPath

open Finset BicircularPath
namespace StanleyYan
noncomputable section
local instance (p : Prop) : Decidable p := Classical.propDecidable p
variable {V W E F : Type*}

abbrev WV (V W : Type*) (s : W) := V ⊕ {w : W // w ≠ s}

def leftV (s : W) (v : V) : WV V W s := Sum.inl v
def rightV (r : V) (s : W) (w : W) : WV V W s :=
  if h : w=s then Sum.inl r else Sum.inr ⟨w,h⟩
def projL (r : V) (s : W) : WV V W s → V := Sum.elim id (fun _ => r)
def projR (s : W) : WV V W s → W := Sum.elim (fun _ => s) Subtype.val

@[simp] theorem projL_left (r v : V) (s : W) : projL r s (leftV s v)=v := rfl
@[simp] theorem projL_right (r : V) (s w : W) : projL r s (rightV r s w)=r := by
  unfold rightV; split <;> rfl
@[simp] theorem projR_left (v : V) (s : W) : projR s (leftV s v)=s := rfl
@[simp] theorem projR_right (r : V) (s w : W) : projR s (rightV r s w)=w := by
  unfold rightV; split <;> simp_all [projR]
@[simp] theorem right_root (r : V) (s : W) : rightV r s s=leftV s r := by simp [rightV,leftV]
theorem right_ne_root (r : V) (s : W) (w : {w : W // w≠s}) :
    rightV r s w.val=Sum.inr w := by simp [rightV,w.prop]

def wedge (G : MultiGraph V E) (H : MultiGraph W F) (r : V) (s : W) :
    MultiGraph (WV V W s) (E⊕F) :=
  ⟨Sum.elim (leftV s ∘ G.src) (rightV r s ∘ H.src),
   Sum.elim (leftV s ∘ G.dst) (rightV r s ∘ H.dst)⟩

theorem conn_left (G : MultiGraph V E) (H : MultiGraph W F) (r : V) (s : W)
    (S : Finset E) (T : Finset F) (u v : V) :
    Conn (wedge G H r s) (S.disjSum T) (leftV s u) (leftV s v) ↔ Conn G S u v := by
  constructor
  · intro h
    have h' := conn_map (projL r s) (G := wedge G H r s) (S := S.disjSum T)
      (H := G) (T := S) (by
        intro e he
        cases e with
        | inl e => simpa [wedge] using conn_edge G S (by simpa using he : e∈S)
        | inr e => simp [wedge,conn_refl]) h
    simpa using h'
  · intro h
    apply conn_map (leftV s) (G:=G) (H:=wedge G H r s) (S:=S) (T:=S.disjSum T) _ h
    intro e he
    exact conn_edge (wedge G H r s) (S.disjSum T) (e:=Sum.inl e) (by simp [he])

theorem conn_right (G : MultiGraph V E) (H : MultiGraph W F) (r : V) (s : W)
    (S : Finset E) (T : Finset F) (u v : W) :
    Conn (wedge G H r s) (S.disjSum T) (rightV r s u) (rightV r s v) ↔ Conn H T u v := by
  constructor
  · intro h
    have h' := conn_map (projR s) (G := wedge G H r s) (S := S.disjSum T)
      (H := H) (T := T) (by
        intro e he
        cases e with
        | inr e => simpa [wedge] using conn_edge H T (by simpa using he : e∈T)
        | inl e => simp [wedge,conn_refl]) h
    simpa using h'
  · intro h
    apply conn_map (rightV r s) (G:=H) (H:=wedge G H r s) (S:=T) (T:=S.disjSum T) _ h
    intro e he
    exact conn_edge (wedge G H r s) (S.disjSum T) (e:=Sum.inr e) (by simp [he])

theorem conn_cross (G : MultiGraph V E) (H : MultiGraph W F) (r : V) (s : W)
    (S : Finset E) (T : Finset F) (u : V) (v : W) :
    Conn (wedge G H r s) (S.disjSum T) (leftV s u) (rightV r s v) ↔
      Conn G S u r ∧ Conn H T s v := by
  constructor
  · intro h
    have hl := conn_map (projL r s) (G := wedge G H r s) (S := S.disjSum T)
      (H := G) (T := S) (by
        intro e he
        cases e with
        | inl e => simpa [wedge] using conn_edge G S (by simpa using he : e∈S)
        | inr e => simp [wedge,conn_refl]) h
    have hr := conn_map (projR s) (G := wedge G H r s) (S := S.disjSum T)
      (H := H) (T := T) (by
        intro e he
        cases e with
        | inr e => simpa [wedge] using conn_edge H T (by simpa using he : e∈T)
        | inl e => simp [wedge,conn_refl]) h
    exact ⟨by simpa using hl,by simpa using hr⟩
  · rintro ⟨hl,hr⟩
    apply conn_trans ((conn_left G H r s S T u r).mpr hl)
    simpa using (conn_right G H r s S T s v).mpr hr

variable [Fintype V] [Fintype W]
set_option linter.unusedSectionVars false


theorem vc_left (G : MultiGraph V E) (H : MultiGraph W F) (r : V) (s : W)
    (S : Finset E) (T : Finset F) (u : V) :
    vc (wedge G H r s) (S.disjSum T) (leftV s u) =
      vc G S u + if Conn G S u r then vc H T s - 1 else 0 := by
  classical
  let X := (compV H T s).subtype (fun w => w≠s)
  have hc : X.card = vc H T s - 1 := by
    unfold X vc
    rw [card_subtype,filter_ne',card_erase_of_mem]
    simp [compV,conn_refl]
  have he : compV (wedge G H r s) (S.disjSum T) (leftV s u) =
      (compV G S u).disjSum (if Conn G S u r then X else ∅) := by
    ext (v|w)
    · change leftV s v ∈ _ ↔ _
      simp [compV,conn_left]
    · rw [← right_ne_root r s w]
      have hcross := conn_cross G H r s S T u w.val
      rw [right_ne_root r s w] at hcross
      by_cases h : Conn G S u r <;> simp [compV,hcross,h,X,right_ne_root]
  rw [vc,he,card_disjSum]
  by_cases h : Conn G S u r <;> simp [h,hc,vc]

theorem vc_right (G : MultiGraph V E) (H : MultiGraph W F) (r : V) (s : W)
    (S : Finset E) (T : Finset F) (v : W) :
    vc (wedge G H r s) (S.disjSum T) (rightV r s v) =
      vc H T v + if Conn H T s v then vc G S r - 1 else 0 := by
  classical
  have hsym (u : V) : Conn (wedge G H r s) (S.disjSum T) (rightV r s v) (leftV s u) ↔
      Conn G S u r ∧ Conn H T s v :=
    ⟨fun h => (conn_cross G H r s S T u v).mp (conn_symm h),
      fun h => conn_symm ((conn_cross G H r s S T u v).mpr h)⟩
  let X := (compV H T v).subtype (fun w => w≠s)
  have he : compV (wedge G H r s) (S.disjSum T) (rightV r s v) =
      (if Conn H T s v then compV G S r else ∅).disjSum X := by
    ext (u|w)
    · change _ ↔ _
      change leftV s u ∈ compV _ _ _ ↔ _
      have hs : Conn G S u r ↔ Conn G S r u := ⟨conn_symm,conn_symm⟩
      by_cases h : Conn H T s v <;> simp [compV,hsym,hs,h]
    · rw [← right_ne_root r s w]
      have hh := conn_right G H r s S T v w.val
      rw [right_ne_root r s w] at hh
      simp [compV,hh,X,right_ne_root]
  rw [vc,he,card_disjSum]
  have h1 : 0<vc G S r := by
    unfold vc
    exact card_pos.mpr ⟨r,by simp [compV,conn_refl]⟩
  unfold X
  rw [card_subtype,filter_ne']
  by_cases h : Conn H T s v
  · have hm : s ∈ compV H T v := by simp [compV,conn_symm h]
    have hpos : 0<vc H T v := card_pos.mpr ⟨s,hm⟩
    rw [if_pos h,if_pos h,card_erase_of_mem hm]
    unfold vc at *
    omega
  · have hm : s ∉ compV H T v := by
      simp [compV]
      exact fun hh => h (conn_symm hh)
    simp [h,erase_eq_of_notMem hm,vc]

@[simp] theorem wedge_src_left (G : MultiGraph V E) (H : MultiGraph W F) (r : V) (s : W) (e : E) :
    (wedge G H r s).src (Sum.inl e)=leftV s (G.src e) := rfl
@[simp] theorem wedge_src_right (G : MultiGraph V E) (H : MultiGraph W F) (r : V) (s : W) (e : F) :
    (wedge G H r s).src (Sum.inr e)=rightV r s (H.src e) := rfl

theorem ec_left (G : MultiGraph V E) (H : MultiGraph W F) (r : V) (s : W)
    (S : Finset E) (T : Finset F) (u : V) :
    ec (wedge G H r s) (S.disjSum T) (leftV s u) =
      ec G S u + if Conn G S u r then ec H T s else 0 := by
  classical
  have he : compE (wedge G H r s) (S.disjSum T) (leftV s u) =
      (compE G S u).disjSum (if Conn G S u r then compE H T s else ∅) := by
    ext (e|f)
    · simp [compE,conn_left]
    · by_cases h : Conn G S u r <;> simp [compE,conn_cross,h]
  rw [ec,he,card_disjSum]
  by_cases h : Conn G S u r <;> simp [h,ec]

theorem ec_right (G : MultiGraph V E) (H : MultiGraph W F) (r : V) (s : W)
    (S : Finset E) (T : Finset F) (v : W) :
    ec (wedge G H r s) (S.disjSum T) (rightV r s v) =
      ec H T v + if Conn H T s v then ec G S r else 0 := by
  classical
  have hsym (u : V) : Conn (wedge G H r s) (S.disjSum T) (rightV r s v) (leftV s u) ↔
      Conn G S r u ∧ Conn H T s v :=
    ⟨fun h => let hh := (conn_cross G H r s S T u v).mp (conn_symm h); ⟨conn_symm hh.1,hh.2⟩,
      fun h => conn_symm ((conn_cross G H r s S T u v).mpr ⟨conn_symm h.1,h.2⟩)⟩
  have he : compE (wedge G H r s) (S.disjSum T) (rightV r s v) =
      (if Conn H T s v then compE G S r else ∅).disjSum (compE H T v) := by
    ext (e|f)
    · by_cases h : Conn H T s v <;> simp [compE,hsym,h]
    · simp [compE,conn_right]
  rw [ec,he,card_disjSum]
  by_cases h : Conn H T s v <;> simp [h,ec,add_comm]

def ApartGood (G : MultiGraph V E) (r : V) (S : Finset E) : Prop :=
  ∀ v, ¬ Conn G S r v → ec G S v = vc G S v

theorem goodB_root (G : MultiGraph V E) (r : V) (S : Finset E) :
    GoodB G S ↔ ApartGood G r S ∧ ec G S r = vc G S r := by
  constructor
  · intro h
    exact ⟨fun v _ => h v,h r⟩
  · rintro ⟨h,hr⟩ v
    by_cases hc : Conn G S r v
    · rw [← ec_congr hc,← vc_congr hc,hr]
    · exact h v hc

theorem goodR_root (G : MultiGraph V E) (r : V) (S : Finset E) :
    GoodR G r S ↔ ApartGood G r S ∧ ec G S r+1 = vc G S r := by
  constructor
  · intro h
    exact ⟨fun v => (h v).2,(h r).1 (conn_refl _ _ _)⟩
  · rintro ⟨h,hr⟩ v
    exact ⟨fun hc => by rw [← ec_congr hc,← vc_congr hc,hr],h v⟩

theorem wedge_apart (G : MultiGraph V E) (H : MultiGraph W F) (r : V) (s : W)
    (S : Finset E) (T : Finset F) :
    ApartGood (wedge G H r s) (leftV s r) (S.disjSum T) ↔
      ApartGood G r S ∧ ApartGood H s T := by
  constructor
  · intro h
    constructor
    · intro u hu
      have hn : ¬ Conn (wedge G H r s) (S.disjSum T) (leftV s r) (leftV s u) :=
        fun hh => hu ((conn_left G H r s S T r u).mp hh)
      have hn' : ¬ Conn G S u r := fun hh => hu (conn_symm hh)
      simpa [ec_left,vc_left,hn'] using h (leftV s u) hn
    · intro v hv
      have hn : ¬ Conn (wedge G H r s) (S.disjSum T) (leftV s r) (rightV r s v) :=
        fun hh => hv ((conn_cross G H r s S T r v).mp hh).2
      simpa [ec_right,vc_right,hv] using h (rightV r s v) hn
  · rintro ⟨hG,hH⟩ (u|v)
    · change ¬ Conn _ _ _ (leftV s u) → _
      intro hn
      have hu : ¬ Conn G S r u := fun hh => hn ((conn_left G H r s S T r u).mpr hh)
      have hu' : ¬ Conn G S u r := fun hh => hu (conn_symm hh)
      change ec _ _ (leftV s u) = vc _ _ (leftV s u)
      simpa [ec_left,vc_left,hu'] using hG u hu
    · rw [← right_ne_root r s v]
      intro hn
      have hv : ¬ Conn H T s v.val := fun hh =>
        hn ((conn_cross G H r s S T r v.val).mpr ⟨conn_refl _ _ _,hh⟩)
      simpa [ec_right,vc_right,hv] using hH v.val hv

theorem vc_pos (G : MultiGraph V E) (S : Finset E) (r : V) : 0<vc G S r := by
  unfold vc
  exact card_pos.mpr ⟨r,by simp [compV,conn_refl]⟩

theorem wedge_root_counts (G : MultiGraph V E) (H : MultiGraph W F) (r : V) (s : W)
    (S : Finset E) (T : Finset F) :
    ec (wedge G H r s) (S.disjSum T) (leftV s r) = ec G S r + ec H T s ∧
    vc (wedge G H r s) (S.disjSum T) (leftV s r) + 1 = vc G S r + vc H T s := by
  constructor
  · simp [ec_left,conn_refl]
  · rw [vc_left,if_pos (conn_refl G S r)]
    have hp := vc_pos H T s
    omega

theorem wedge_goodR (G : MultiGraph V E) (H : MultiGraph W F) (r : V) (s : W)
    (hG : Lower G) (hH : Lower H) (S : Finset E) (T : Finset F) :
    GoodR (wedge G H r s) (leftV s r) (S.disjSum T) ↔ GoodR G r S ∧ GoodR H s T := by
  rw [goodR_root,wedge_apart,goodR_root,goodR_root]
  obtain ⟨he,hv⟩ := wedge_root_counts G H r s S T
  have hg := hG S r
  have hh := hH T s
  rw [he]
  constructor
  · rintro ⟨⟨ha,hb⟩,hc⟩
    exact ⟨⟨ha,by omega⟩,⟨hb,by omega⟩⟩
  · rintro ⟨⟨ha,hb⟩,⟨hc,hd⟩⟩
    exact ⟨⟨ha,hc⟩,by omega⟩

theorem wedge_goodB (G : MultiGraph V E) (H : MultiGraph W F) (r : V) (s : W)
    (hG : Lower G) (hH : Lower H) (S : Finset E) (T : Finset F) :
    GoodB (wedge G H r s) (S.disjSum T) ↔
      (GoodB G S ∧ GoodR H s T) ∨ (GoodR G r S ∧ GoodB H T) := by
  rw [goodB_root (wedge G H r s) (leftV s r),wedge_apart,
    goodB_root G r,goodR_root H s,goodR_root G r,goodB_root H s]
  obtain ⟨he,hv⟩ := wedge_root_counts G H r s S T
  have hg := hG S r
  have hh := hH T s
  rw [he]
  constructor
  · rintro ⟨⟨ha,hb⟩,hc⟩
    by_cases h : ec G S r = vc G S r
    · exact Or.inl ⟨⟨ha,h⟩,⟨hb,by omega⟩⟩
    · exact Or.inr ⟨⟨ha,by omega⟩,⟨hb,by omega⟩⟩
  · rintro (⟨⟨ha,hb⟩,⟨hc,hd⟩⟩|⟨⟨ha,hb⟩,⟨hc,hd⟩⟩) <;>
      exact ⟨⟨ha,hc⟩,by omega⟩

theorem wedge_lower (G : MultiGraph V E) (H : MultiGraph W F) (r : V) (s : W)
    (hG : Lower G) (hH : Lower H) : Lower (wedge G H r s) := by
  intro P v
  rw [← toLeft_disjSum_toRight (u:=P)]
  cases v with
  | inl u =>
    change vc _ _ (leftV s u) ≤ ec _ _ (leftV s u)+1
    rw [vc_left,ec_left]
    have hg := hG P.toLeft u
    have hh := hH P.toRight s
    have hp := vc_pos H P.toRight s
    split <;> omega
  | inr v =>
    rw [← right_ne_root r s v,vc_right,ec_right]
    have hg := hG P.toLeft r
    have hh := hH P.toRight v.val
    have hp := vc_pos G P.toLeft r
    split <;> omega

theorem selections_product [Finite E] [Finite F] (P : Finset E → Prop) (Q : Finset F → Prop) :
    selections (fun S : Finset (E⊕F) => P S.toLeft ∧ Q S.toRight) = selections P * selections Q := by
  unfold selections
  let equiv : {S : Finset (E⊕F) // P S.toLeft ∧ Q S.toRight} ≃
      {S : Finset E // P S} × {S : Finset F // Q S} :=
    ⟨fun S => (⟨S.val.toLeft,S.prop.1⟩,⟨S.val.toRight,S.prop.2⟩),
     fun S => ⟨S.1.val.disjSum S.2.val,by simpa using And.intro S.1.prop S.2.prop⟩,
     fun S => Subtype.ext toLeft_disjSum_toRight,
     fun S => by rcases S with ⟨s,t⟩; simp⟩
  rw [Nat.card_congr equiv,Nat.card_prod]

theorem selections_or [Finite E] (P Q : Finset E → Prop) (h : ∀ S, ¬ (P S ∧ Q S)) :
    selections (fun S => P S ∨ Q S) = selections P + selections Q := by
  unfold selections
  let forward (S : {S : Finset E // P S ∨ Q S}) :
      {S : Finset E // P S} ⊕ {S : Finset E // Q S} :=
    if hp : P S.val then Sum.inl ⟨S.val,hp⟩ else Sum.inr ⟨S.val,S.prop.resolve_left hp⟩
  let back (S : {S : Finset E // P S} ⊕ {S : Finset E // Q S}) :
      {S : Finset E // P S ∨ Q S} :=
    S.elim (fun s => ⟨s.val,Or.inl s.prop⟩) (fun s => ⟨s.val,Or.inr s.prop⟩)
  let eqv : {S : Finset E // P S ∨ Q S} ≃ {S : Finset E // P S} ⊕ {S : Finset E // Q S} :=
    ⟨forward,back,by intro s; by_cases hp : P s.val <;> simp [forward,back,hp],
      by rintro (s|s)
         · simp [forward,back,s.prop]
         · have hn : ¬ P s.val := fun hp => h s.val ⟨hp,s.prop⟩
           simp [forward,back,hn]⟩
  rw [Nat.card_congr eqv,Nat.card_sum]

theorem goodR_not_goodB (G : MultiGraph V E) (r : V) (S : Finset E) :
    ¬ (GoodB G S ∧ GoodR G r S) := by
  rintro ⟨hb,hr⟩
  have h := (hr r).1 (conn_refl _ _ _)
  have hh := hb r
  omega

theorem wedge_counts [Finite E] [Finite F]
    (G : MultiGraph V E) (H : MultiGraph W F) (r : V) (s : W)
    (hG : Lower G) (hH : Lower H) :
    Rcount (wedge G H r s) (leftV s r) = Rcount G r * Rcount H s ∧
    Bcount (wedge G H r s) = Bcount G * Rcount H s + Rcount G r * Bcount H := by
  constructor
  · unfold Rcount
    rw [selections_congr _ (fun S => GoodR G r S.toLeft ∧ GoodR H s S.toRight) (fun S => by
      conv_lhs => rw [← toLeft_disjSum_toRight (u:=S)]
      exact wedge_goodR G H r s hG hH _ _),selections_product]
  · unfold Bcount Rcount
    rw [selections_congr _ (fun S => (GoodB G S.toLeft ∧ GoodR H s S.toRight) ∨
      (GoodR G r S.toLeft ∧ GoodB H S.toRight)) (fun S => by
      conv_lhs => rw [← toLeft_disjSum_toRight (u:=S)]
      exact wedge_goodB G H r s hG hH _ _)]
    rw [selections_or _ _ (fun S h => goodR_not_goodB G r S.toLeft ⟨h.1.1,h.2.1⟩),
      selections_product,selections_product]

def omitCount [Fintype V] (G : MultiGraph V E) (x : E) : ℕ :=
  selections (fun S => GoodB G S ∧ x∉S)
def inclCount [Fintype V] (G : MultiGraph V E) (x : E) : ℕ :=
  selections (fun S => GoodB G S ∧ x∈S)

theorem marked_loop_counts [Finite E] (G : MultiGraph V E) (r : V) :
    omitCount (addLoop G r) none = Bcount G ∧
    inclCount (addLoop G r) none = Rcount G r := by
  unfold omitCount inclCount Bcount Rcount
  constructor
  · rw [selections_split,selections_congr _ (GoodB G) (fun s => by simp [none_mem_liftSet,loop_B_false]),
      selections_zero (fun S => GoodB (addLoop G r) (liftSet S true) ∧ none ∉ liftSet S true) (fun s => by simp [none_mem_liftSet]),add_zero]
  · rw [selections_split,selections_zero (fun S => GoodB (addLoop G r) (liftSet S false) ∧ none ∈ liftSet S false) (fun s => by simp [none_mem_liftSet]),
      selections_congr _ (GoodR G r) (fun s => by simp [none_mem_liftSet,loop_B_true]),zero_add]

theorem rooted_ratio_add [Finite E] [Finite F]
    (G : MultiGraph V E) (H : MultiGraph W F) (r : V) (s : W)
    (hG : Lower G) (hH : Lower H) (hr : 0 < Rcount G r) (hs : 0 < Rcount H s) :
    let K := addLoop (wedge G H r s) (leftV s r)
    (omitCount K none : ℚ) / inclCount K none =
      (Bcount G : ℚ) / Rcount G r + (Bcount H : ℚ) / Rcount H s := by
  dsimp
  obtain ⟨ho,hi⟩ := marked_loop_counts (wedge G H r s) (leftV s r)
  obtain ⟨hR,hB⟩ := wedge_counts G H r s hG hH
  rw [ho,hi,hR,hB]
  push_cast
  have hr' : (Rcount G r : ℚ) ≠ 0 := by exact_mod_cast (by omega : Rcount G r ≠ 0)
  have hs' : (Rcount H s : ℚ) ≠ 0 := by exact_mod_cast (by omega : Rcount H s ≠ 0)
  field_simp

def twoLoops : MultiGraph Unit Bool := ⟨fun _ => (),fun _ => ()⟩

theorem twoLoops_good (S : Finset Bool) :
    GoodB twoLoops S ↔ S={false} ∨ S={true} := by
  classical
  have hv (v : Unit) : vc twoLoops S v=1 := by
    have he : compV twoLoops S v=univ := by
      ext w; cases w; cases v; simp [compV,conn_refl]
    simp [vc,he]
  have he (v : Unit) : ec twoLoops S v=S.card := by
    have hh : compE twoLoops S v=S := by
      ext e; cases v; simp [compE,twoLoops,conn_refl]
    rw [ec,hh]
  constructor
  · intro h
    have hh := h ()
    rw [he,hv] at hh
    obtain ⟨e,he⟩ := card_eq_one.mp hh
    cases e <;> simp [he]
  · rintro (rfl|rfl) v <;> simp [he,hv]

theorem twoLoops_omit : omitCount twoLoops false=1 := by
  unfold omitCount
  rw [selections_congr _ (fun S => S={true}) (fun S => by
      rw [twoLoops_good]
      constructor
      · rintro ⟨(rfl|rfl),h⟩ <;> simp_all
      · rintro rfl; simp),selections_equal_one]

theorem twoLoops_incl : inclCount twoLoops false=1 := by
  unfold inclCount
  rw [selections_congr _ (fun S => S={false}) (fun S => by
      rw [twoLoops_good]
      constructor
      · rintro ⟨(rfl|rfl),h⟩ <;> simp_all
      · rintro rfl; simp),selections_equal_one]

def markBit (S : Finset E) (x : E) : ℕ := if x∈S then 1 else 0

theorem markBit_le (S : Finset E) (x : E) : markBit S x ≤ 1 := by
  unfold markBit; split <;> omega

theorem markBit_eq (S : Finset E) (x : E) :
    ((S.filter fun e => e=x).card) = markBit S x := by
  classical
  by_cases h : x∈S
  · have he : S.filter (fun e => e=x) = {x} := by ext e; simp; grind
    simp [he,markBit,h]
  · have he : S.filter (fun e => e=x) = ∅ := by ext e; simp; grind
    simp [he,markBit,h]

theorem unmarked_card (S : Finset E) (x : E) :
    (S.filter fun e => e≠x).card + markBit S x = S.card := by
  classical
  rw [← markBit_eq]
  simpa using card_filter_add_card_filter_not (s:=S) (fun e => e≠x)

def sourceR (x : E) : Finset ((E⊕F)⊕Bool) :=
  {Sum.inl (Sum.inl x),Sum.inr false}
def sourceC (x : E) (y : F) : Set ((E⊕F)⊕Bool) :=
  {e | match e with
       | Sum.inl (Sum.inl a) => a≠x
       | Sum.inl (Sum.inr b) => b≠y
       | Sum.inr _ => False}

theorem filter_sum (S : Finset E) (T : Finset F) (P : E⊕F → Prop) :
    (S.disjSum T).filter P =
      (S.filter (fun e => P (Sum.inl e))).disjSum (T.filter (fun f => P (Sum.inr f))) := by
  classical
  ext (e|f) <;> simp

theorem sourceR_card (S : Finset E) (T : Finset F) (U : Finset Bool) (x : E) :
    (((S.disjSum T).disjSum U).filter fun e => e∈sourceR (F:=F) x).card =
      markBit S x + markBit U false := by
  classical
  have he : ((S.disjSum T).disjSum U).filter (fun e => e∈sourceR (F:=F) x) =
      ((S.filter fun e => e=x).disjSum (∅ : Finset F)).disjSum (U.filter fun e => e=false) := by
    ext ((e|f)|b) <;> simp [sourceR]
  rw [he,card_disjSum,card_disjSum,markBit_eq]
  have hh : (U.filter fun e => e=false).card = markBit U false := by
    convert markBit_eq U false using 1
    congr 1
    ext e
    simp
  simp [hh]

theorem sourceC_card (S : Finset E) (T : Finset F) (U : Finset Bool) (x : E) (y : F) :
    (((S.disjSum T).disjSum U).filter fun e => e∈sourceC x y).card =
      (S.filter fun e => e≠x).card + (T.filter fun e => e≠y).card := by
  classical
  have he : ((S.disjSum T).disjSum U).filter (fun e => e∈sourceC x y) =
      ((S.filter fun e => e≠x).disjSum (T.filter fun e => e≠y)).disjSum (∅ : Finset Bool) := by
    ext ((e|f)|b) <;> simp [sourceC]
  simp [he]

def syGraph (G : MultiGraph V E) (H : MultiGraph W F) :=
  graphSum (graphSum G H) twoLoops

def syCount (G : MultiGraph V E) (H : MultiGraph W F) (x : E) (y : F) (a : ℕ) : ℕ :=
  selections (fun S : Finset ((E⊕F)⊕Bool) =>
    GoodB (syGraph G H) S ∧
    (S.filter fun e => e∈sourceC x y).card=Fintype.card V+Fintype.card W-1 ∧
    (S.filter fun e => e∈sourceR (F:=F) x).card=a)

theorem source_constraints (G : MultiGraph V E) (H : MultiGraph W F) (x : E) (y : F) (a : ℕ)
    (hpos : 0<Fintype.card V+Fintype.card W) (S : Finset E) (T : Finset F) (U : Finset Bool) :
    (GoodB (syGraph G H) ((S.disjSum T).disjSum U) ∧
      (((S.disjSum T).disjSum U).filter fun e => e∈sourceC x y).card=Fintype.card V+Fintype.card W-1 ∧
      (((S.disjSum T).disjSum U).filter fun e => e∈sourceR (F:=F) x).card=a) ↔
    (GoodB G S ∧ GoodB H T ∧ GoodB twoLoops U ∧
      markBit S x + markBit T y=1 ∧ markBit S x + markBit U false=a) := by
  rw [sourceR_card,sourceC_card]
  simp only [syGraph,sum_goodB_iff]
  constructor
  · rintro ⟨⟨⟨hG,hH⟩,hU⟩,hc,ha⟩
    have hg := ((unicycle_full_rank G S).mp hG).2
    have hh := ((unicycle_full_rank H T).mp hH).2
    have hs := unmarked_card S x
    have ht := unmarked_card T y
    exact ⟨hG,hH,hU,by omega,ha⟩
  · rintro ⟨hG,hH,hU,hc,ha⟩
    have hg := ((unicycle_full_rank G S).mp hG).2
    have hh := ((unicycle_full_rank H T).mp hH).2
    have hs := unmarked_card S x
    have ht := unmarked_card T y
    exact ⟨⟨⟨hG,hH⟩,hU⟩,by omega,ha⟩

def tagged (G : MultiGraph V E) (x : E) (b : Bool) (S : Finset E) : Prop :=
  GoodB G S ∧ (x∈S ↔ b=true)

theorem tagged_count (G : MultiGraph V E) (x : E) (b : Bool) :
    selections (tagged G x b) = if b then inclCount G x else omitCount G x := by
  cases b <;> simp only [Bool.false_eq_true,if_false,if_true] <;>
    apply selections_congr <;> intro S <;> simp [tagged]

def tripleTag (G : MultiGraph V E) (H : MultiGraph W F) (x : E) (y : F)
    (b c d : Bool) (S : Finset ((E⊕F)⊕Bool)) : Prop :=
  (tagged G x b S.toLeft.toLeft ∧ tagged H y c S.toLeft.toRight) ∧ tagged twoLoops false d S.toRight

theorem tripleTag_count [Finite E] [Finite F]
    (G : MultiGraph V E) (H : MultiGraph W F) (x : E) (y : F) (b c d : Bool) :
    selections (tripleTag G H x y b c d) =
      (if b then inclCount G x else omitCount G x) *
      (if c then inclCount H y else omitCount H y) := by
  unfold tripleTag
  rw [selections_product (fun S : Finset (E⊕F) => tagged G x b S.toLeft ∧ tagged H y c S.toRight) (tagged twoLoops false d),
    selections_product (tagged G x b) (tagged H y c),tagged_count,tagged_count,tagged_count,twoLoops_incl,twoLoops_omit]
  cases d <;> simp

theorem syCount_zero [Finite E] [Finite F] (G : MultiGraph V E) (H : MultiGraph W F)
    (x : E) (y : F) (hp : 0<Fintype.card V+Fintype.card W) :
    syCount G H x y 0 = omitCount G x * inclCount H y := by
  unfold syCount
  rw [selections_congr _ (tripleTag G H x y false true false) (fun P => by
    rw [← toLeft_disjSum_toRight (u:=P)]
    rw [← toLeft_disjSum_toRight (u:=P.toLeft)]
    rw [source_constraints G H x y 0 hp]
    simp only [tripleTag,toLeft_disjSum,toRight_disjSum,tagged]
    unfold markBit
    by_cases hx : x∈P.toLeft.toLeft <;> by_cases hy : y∈P.toLeft.toRight <;>
      by_cases hu : false∈P.toRight <;> simp_all [and_assoc])]
  rw [tripleTag_count]
  rfl

theorem syCount_two [Finite E] [Finite F] (G : MultiGraph V E) (H : MultiGraph W F)
    (x : E) (y : F) (hp : 0<Fintype.card V+Fintype.card W) :
    syCount G H x y 2 = inclCount G x * omitCount H y := by
  unfold syCount
  rw [selections_congr _ (tripleTag G H x y true false true) (fun P => by
    rw [← toLeft_disjSum_toRight (u:=P)]
    rw [← toLeft_disjSum_toRight (u:=P.toLeft)]
    rw [source_constraints G H x y 2 hp]
    simp only [tripleTag,toLeft_disjSum,toRight_disjSum,tagged]
    unfold markBit
    by_cases hx : x∈P.toLeft.toLeft <;> by_cases hy : y∈P.toLeft.toRight <;>
      by_cases hu : false∈P.toRight <;> simp_all [and_assoc])]
  rw [tripleTag_count]
  rfl

theorem syCount_one [Finite E] [Finite F] (G : MultiGraph V E) (H : MultiGraph W F)
    (x : E) (y : F) (hp : 0<Fintype.card V+Fintype.card W) :
    syCount G H x y 1 = inclCount G x * omitCount H y + omitCount G x * inclCount H y := by
  unfold syCount
  rw [selections_congr _ (fun P => tripleTag G H x y true false false P ∨ tripleTag G H x y false true true P) (fun P => by
    rw [← toLeft_disjSum_toRight (u:=P)]
    rw [← toLeft_disjSum_toRight (u:=P.toLeft)]
    rw [source_constraints G H x y 1 hp]
    simp only [tripleTag,toLeft_disjSum,toRight_disjSum,tagged]
    unfold markBit
    by_cases hx : x∈P.toLeft.toLeft <;> by_cases hy : y∈P.toLeft.toRight <;>
      by_cases hu : false∈P.toRight <;> simp_all [and_assoc])]
  rw [selections_or _ _ (fun P h => by
    have h₁ := h.1.1.1.2
    have h₂ := h.2.1.1.2
    simp at h₁ h₂
    exact h₂ h₁),tripleTag_count,tripleTag_count]
  rfl

def syNormalized (G : MultiGraph V E) (H : MultiGraph W F) (x : E) (y : F) (a : ℕ) : ℚ :=
  let r0 : ℚ := Fintype.card V+Fintype.card W
  let d := (r0+1)*r0
  (syCount G H x y a : ℚ)/(if a=1 then d else d/2)

theorem normalized_defect [Finite E] [Finite F] (G : MultiGraph V E) (H : MultiGraph W F)
    (x : E) (y : F) (hp : 0<Fintype.card V+Fintype.card W) :
    syNormalized G H x y 1 ^2 - syNormalized G H x y 0 * syNormalized G H x y 2 =
      let r0 : ℚ := Fintype.card V+Fintype.card W
      let X : ℚ := (inclCount G x : ℚ)*omitCount H y
      let Y : ℚ := (omitCount G x : ℚ)*inclCount H y
      (X-Y)^2 / ((r0+1)*r0)^2 := by
  unfold syNormalized
  rw [syCount_zero G H x y hp,syCount_one G H x y hp,syCount_two G H x y hp]
  dsimp only []
  simp only [show (0:ℕ)≠1 by decide,show (2:ℕ)≠1 by decide,if_false]
  push_cast
  have hr : (0:ℚ)<(Fintype.card V : ℚ)+Fintype.card W := by exact_mod_cast hp
  have h₁ : (Fintype.card V : ℚ)+Fintype.card W≠0 := ne_of_gt hr
  have h₂ : (Fintype.card V : ℚ)+Fintype.card W+1≠0 := by positivity
  field_simp
  ring

theorem sy_equality_iff_ratio [Finite E] [Finite F] (G : MultiGraph V E) (H : MultiGraph W F)
    (x : E) (y : F) (hp : 0<Fintype.card V+Fintype.card W)
    (hiG : 0 < inclCount G x) (hiH : 0 < inclCount H y) :
    syNormalized G H x y 1 ^2 = syNormalized G H x y 0 * syNormalized G H x y 2 ↔
      (omitCount G x : ℚ)/inclCount G x = (omitCount H y : ℚ)/inclCount H y := by
  have hd := normalized_defect G H x y hp
  dsimp only at hd
  have hr : (0:ℚ)<(Fintype.card V : ℚ)+Fintype.card W := by exact_mod_cast hp
  have h0 : ((Fintype.card V : ℚ)+Fintype.card W+1)*((Fintype.card V : ℚ)+Fintype.card W) ≠ 0 := by positivity
  have hG : (inclCount G x : ℚ)≠0 := by exact_mod_cast (by omega : inclCount G x≠0)
  have hH : (inclCount H y : ℚ)≠0 := by exact_mod_cast (by omega : inclCount H y≠0)
  rw [← sub_eq_zero,hd,div_eq_zero_iff]
  simp only [pow_eq_zero_iff (Nat.succ_ne_zero _),h0,or_false,sub_eq_zero]
  exact ⟨fun h => by apply (div_eq_div_iff hG hH).mpr; linarith,
     fun h => by have hh := (div_eq_div_iff hG hH).mp h; linarith⟩

theorem marked_loop_basis_ratio [Finite E] (G : MultiGraph V E) (r : V)
    (hpos : 0<Rcount G r) :
    let K := addLoop G r
    selections (fun S => MaxBasis K S ∧ (none : Option E)∉S) = Bcount G ∧
    selections (fun S => MaxBasis K S ∧ (none : Option E)∈S) = Rcount G r := by
  dsimp
  obtain ⟨s⟩ := Finite.card_pos_iff.mp (show 0<Nat.card {S : Finset E // GoodR G r S} from hpos)
  have hEx : ∃ T, GoodB (addLoop G r) T :=
    ⟨liftSet s.val true,(loop_B_true G s.val r).mpr s.prop⟩
  obtain ⟨ho,hi⟩ := marked_loop_counts G r
  constructor
  · rw [selections_congr _ (fun S => GoodB (addLoop G r) S ∧ none∉S) (fun S => by rw [basis_iff_unicycle_of_exists _ hEx])]
    exact ho
  · rw [selections_congr _ (fun S => GoodB (addLoop G r) S ∧ none∈S) (fun S => by rw [basis_iff_unicycle_of_exists _ hEx])]
    exact hi

def joinedPaths (P Q : PathData) : PathData where
  Vert := WV P.Vert Q.Vert Q.root
  Edge := P.Edge ⊕ Q.Edge
  graph := wedge P.graph Q.graph P.root Q.root
  root := leftV Q.root P.root
  lower := wedge_lower _ _ _ _ P.lower Q.lower

theorem actual_two_fraction_witness (a b c d : ℕ)
    (ha : 0<a) (hb : 0<b) (hc : 0<c) (hd : 0<d)
    (hab : Nat.Coprime b a) (hcd : Nat.Coprime d c) :
    ∃ P : PathData, Rcount P.graph P.root=b*d ∧ Bcount P.graph=a*d+b*c ∧
      P.m=euclidQ b a+euclidQ d c ∧
      let K := addLoop P.graph P.root
      (selections (fun S => MaxBasis K S ∧ (none : Option P.Edge)∉S) : ℚ) /
        selections (fun S => MaxBasis K S ∧ (none : Option P.Edge)∈S) =
        (a : ℚ)/b + (c : ℚ)/d := by
  obtain ⟨p,hpr,hpb,hpm,_⟩ := actual_quotient_pair b a hb ha hab
  obtain ⟨q,hqr,hqb,hqm,_⟩ := actual_quotient_pair d c hd hc hcd
  let P := joinedPaths (build p) (build q)
  obtain ⟨hR,hB⟩ := wedge_counts (build p).graph (build q).graph (build p).root (build q).root
    (build p).lower (build q).lower
  have hr : Rcount P.graph P.root=b*d := by
    change Rcount (wedge (build p).graph (build q).graph (build p).root (build q).root)
      (leftV (build q).root (build p).root)=_
    rw [hR]
    exact congrArg₂ (·*·) hpr hqr
  have hbc : Bcount P.graph=a*d+b*c := by
    change Bcount (wedge (build p).graph (build q).graph (build p).root (build q).root)=_
    rw [hB]
    exact congrArg₂ (·+·) (congrArg₂ (·*·) hpb hqr) (congrArg₂ (·*·) hpr hqb)
  have hm : P.m=euclidQ b a+euclidQ d c := by
    change Nat.card ((build p).Edge ⊕ (build q).Edge)=_
    rw [Nat.card_sum]
    exact congrArg₂ (·+·) hpm hqm
  have hp : 0<Rcount P.graph P.root := hr ▸ Nat.mul_pos hb hd
  refine ⟨P,hr,hbc,hm,?_⟩
  dsimp only
  obtain ⟨ho,hi⟩ := marked_loop_basis_ratio P.graph P.root hp
  rw [ho,hi,hr,hbc]
  push_cast
  have hb' : (b:ℚ)≠0 := by exact_mod_cast (by omega : b≠0)
  have hd' : (d:ℚ)≠0 := by exact_mod_cast (by omega : d≠0)
  field_simp

theorem source_disjoint (x : E) (y : F) :
    Disjoint (sourceR (F:=F) x : Set ((E⊕F)⊕Bool)) (sourceC x y) := by
  rw [Set.disjoint_left]
  intro p hp hc
  rcases p with ((a|b)|u) <;> simp [sourceR,sourceC] at hp hc
  exact hc hp

theorem sy_full_rank [Finite E] [Finite F] (G : MultiGraph V E) (H : MultiGraph W F)
    (x : E) (y : F) (hg : 0 < inclCount G x) (hh : 0 < inclCount H y) :
    (∃ S, MaxBasis (syGraph G H) S ∧ S.card=Fintype.card V+Fintype.card W+1) ∧
      ∀ a, syCount G H x y a =
        selections (fun S : Finset ((E⊕F)⊕Bool) =>
          MaxBasis (syGraph G H) S ∧
          (S.filter fun e => e∈sourceC x y).card=Fintype.card V+Fintype.card W-1 ∧
          (S.filter fun e => e∈sourceR (F:=F) x).card=a) := by
  obtain ⟨s⟩ := Finite.card_pos_iff.mp (show 0<Nat.card {S : Finset E // GoodB G S ∧ x∈S} from hg)
  obtain ⟨t⟩ := Finite.card_pos_iff.mp (show 0<Nat.card {T : Finset F // GoodB H T ∧ y∈T} from hh)
  have hgood : GoodB (syGraph G H) ((s.val.disjSum t.val).disjSum {false}) := by
    simp only [syGraph,sum_goodB_iff,twoLoops_good]
    exact ⟨⟨s.prop.1,t.prop.1⟩,Or.inl trivial⟩
  have he : ∃ S, GoodB (syGraph G H) S := ⟨_,hgood⟩
  refine ⟨⟨_,(basis_iff_unicycle_of_exists _ he _).mpr hgood,?_⟩,?_⟩
  · have hr := ((unicycle_full_rank _ _).mp hgood).2
    simpa using hr
  · intro a
    unfold syCount
    apply selections_congr
    intro S
    rw [basis_iff_unicycle_of_exists _ he]

theorem actual_input_basis_counts [Finite E] (G : MultiGraph V E) (x : E) (h : 0 < inclCount G x) :
    selections (fun S => MaxBasis G S ∧ x∉S) = omitCount G x ∧
    selections (fun S => MaxBasis G S ∧ x∈S) = inclCount G x := by
  obtain ⟨s⟩ := Finite.card_pos_iff.mp (show 0<Nat.card {S : Finset E // GoodB G S ∧ x∈S} from h)
  have hex : ∃ S, GoodB G S := ⟨s.val,s.prop.1⟩
  constructor <;> apply selections_congr <;> intro S <;>
    rw [basis_iff_unicycle_of_exists _ hex]

theorem actual_basis_equality_iff_ratio [Finite E] [Finite F] (G : MultiGraph V E)
    (H : MultiGraph W F) (x : E) (y : F) (hiG : 0 < inclCount G x) (hiH : 0 < inclCount H y) :
    syNormalized G H x y 1 ^2 = syNormalized G H x y 0 * syNormalized G H x y 2 ↔
      (selections (fun S => MaxBasis G S ∧ x∉S) : ℚ) /
        selections (fun S => MaxBasis G S ∧ x∈S) =
      (selections (fun S => MaxBasis H S ∧ y∉S) : ℚ) /
        selections (fun S => MaxBasis H S ∧ y∈S) := by
  have hpV : 0<Fintype.card V := Fintype.card_pos_iff.mpr ⟨G.src x⟩
  have hpW : 0<Fintype.card W := Fintype.card_pos_iff.mpr ⟨H.src y⟩
  obtain ⟨hoG,hnG⟩ := actual_input_basis_counts G x hiG
  obtain ⟨hoH,hnH⟩ := actual_input_basis_counts H y hiH
  rw [hoG,hnG,hoH,hnH]
  exact sy_equality_iff_ratio G H x y (by omega) hiG hiH

end
end StanleyYan

#print axioms StanleyYan.projL_left
#print axioms StanleyYan.projL_right
#print axioms StanleyYan.projR_left
#print axioms StanleyYan.projR_right
#print axioms StanleyYan.right_root
#print axioms StanleyYan.right_ne_root
#print axioms StanleyYan.conn_left
#print axioms StanleyYan.conn_right
#print axioms StanleyYan.conn_cross
#print axioms StanleyYan.vc_left
#print axioms StanleyYan.vc_right
#print axioms StanleyYan.wedge_src_left
#print axioms StanleyYan.wedge_src_right
#print axioms StanleyYan.ec_left
#print axioms StanleyYan.ec_right
#print axioms StanleyYan.goodB_root
#print axioms StanleyYan.goodR_root
#print axioms StanleyYan.wedge_apart
#print axioms StanleyYan.vc_pos
#print axioms StanleyYan.wedge_root_counts
#print axioms StanleyYan.wedge_goodR
#print axioms StanleyYan.wedge_goodB
#print axioms StanleyYan.wedge_lower
#print axioms StanleyYan.selections_product
#print axioms StanleyYan.selections_or
#print axioms StanleyYan.goodR_not_goodB
#print axioms StanleyYan.wedge_counts
#print axioms StanleyYan.marked_loop_counts
#print axioms StanleyYan.rooted_ratio_add
#print axioms StanleyYan.twoLoops_good
#print axioms StanleyYan.twoLoops_omit
#print axioms StanleyYan.twoLoops_incl
#print axioms StanleyYan.markBit_le
#print axioms StanleyYan.markBit_eq
#print axioms StanleyYan.unmarked_card
#print axioms StanleyYan.filter_sum
#print axioms StanleyYan.sourceR_card
#print axioms StanleyYan.sourceC_card
#print axioms StanleyYan.source_constraints
#print axioms StanleyYan.tagged_count
#print axioms StanleyYan.tripleTag_count
#print axioms StanleyYan.syCount_zero
#print axioms StanleyYan.syCount_two
#print axioms StanleyYan.syCount_one
#print axioms StanleyYan.normalized_defect
#print axioms StanleyYan.sy_equality_iff_ratio
#print axioms StanleyYan.marked_loop_basis_ratio
#print axioms StanleyYan.actual_two_fraction_witness
#print axioms StanleyYan.source_disjoint
#print axioms StanleyYan.sy_full_rank
#print axioms StanleyYan.actual_input_basis_counts
#print axioms StanleyYan.actual_basis_equality_iff_ratio
