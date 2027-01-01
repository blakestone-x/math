import Structure
namespace Congestion
open List
variable {V : Type} {E : V → V → Prop} {d : V → Int} {K p : Int}
variable {A B U I J L R S T : List V}

noncomputable def hits (E : V → V → Prop) (x : V) (s : List V) : Int := by
  classical
  exact ↑(s.filter (fun y => decide (E x y))).length

theorem hits_perm (E : V → V → Prop) (x : V) (e : S.Perm T) :
    hits E x S = hits E x T := by
  classical
  unfold hits
  rw [(e.filter _).length_eq]

theorem hits_add (E : V → V → Prop) (x : V) (s t : List V) :
    hits E x (s++t) = hits E x s + hits E x t := by
  simp [hits,List.filter_append]

theorem miss {x y : V} (h : ¬ E x y) (s : List V) :
    hits E x (y::s) = hits E x s := by
  simp [hits,h]

theorem hits_upper (E : V → V → Prop) (x : V) (s : List V) :
    hits E x s ≤ s.length := by
  unfold hits
  exact Int.ofNat_le.mpr (List.length_filter_le _ _)

theorem hits_lower (E : V → V → Prop) (x : V) (s : List V) :
    0 ≤ hits E x s := by unfold hits; omega

theorem hits_self (irr : ∀ x, ¬ E x x) {x : V} (h : x ∈ S) :
    hits E x S ≤ (S.length:Int)-1 := by
  obtain ⟨s,hp⟩ := extract h
  rw [hits_perm E x hp,miss (irr x),hp.length_eq,List.length_cons]
  have := hits_upper E x s
  omega

theorem zero_misses {x y : V} (h : hits E x S = 0) (m : y ∈ S) : ¬ E x y := by
  intro e
  obtain ⟨s,hp⟩ := extract m
  rw [hits_perm E x hp] at h
  simp [hits,e] at h
  omega

theorem almost_full {x y w : V} (irr : ∀ t, ¬ E t t)
    (mx : x ∈ S) (my : y ∈ S) (mw : w ∈ S)
    (yx : y ≠ x) (wx : w ≠ x) (wy : w ≠ y)
    (no : ¬ E x y) (n : hits E x S = (S.length:Int)-2) : E x w := by
  apply Classical.byContradiction
  intro bad
  obtain ⟨s,h⟩ := extract mx
  have yl : y ∈ s := by simpa [yx] using h.subset my
  obtain ⟨t,i⟩ := extract yl
  have wt : w ∈ t := by simpa [wx,wy] using (h.trans (i.cons x)).subset mw
  obtain ⟨a,j⟩ := extract wt
  have eq := h.trans ((i.trans (j.cons y)).cons x)
  rw [hits_perm E x eq,miss (irr x),miss no,miss bad,eq.length_eq] at n
  simp only [List.length_cons] at n
  have := hits_upper E x a
  omega

noncomputable def arcs (E : V → V → Prop) : List V → List V → Int
| [],_ => 0
| x::s,t => hits E x t + arcs E s t

theorem arcs_nonneg (E : V → V → Prop) (s t : List V) : 0 ≤ arcs E s t := by
  induction s with
  | nil => simp [arcs]
  | cons x xs ih => rw [arcs]; exact Int.add_nonneg (hits_lower _ _ _) ih

theorem arcs_ge {x : V} (h : x ∈ S) (E : V → V → Prop) (T : List V) :
    hits E x T ≤ arcs E S T := by
  induction S with
  | nil => simp at h
  | cons y s ih =>
    rw [arcs]
    rcases List.mem_cons.mp h with eq | tail
    · subst y; have := arcs_nonneg E s T; omega
    · have := hits_lower E y T; have := ih tail; omega

theorem arcs_left (E : V → V → Prop) (a b t : List V) :
    arcs E (a++b) t = arcs E a t + arcs E b t := by
  induction a with
  | nil => simp [arcs]
  | cons x xs ih => simp only [List.cons_append,arcs,ih]; omega

theorem arcs_right (E : V → V → Prop) (a b t : List V) :
    arcs E a (b++t) = arcs E a b + arcs E a t := by
  induction a with
  | nil => simp [arcs]
  | cons x xs ih => simp only [arcs,hits_add,ih]; omega

theorem arcs_all (h : Cross E S T) : arcs E S T = (S.length:Int)*T.length := by
  induction S with
  | nil => simp [arcs]
  | cons x xs ih =>
    have cnt : hits E x T = T.length := by
      unfold hits
      rw [List.filter_eq_self.mpr (fun y hy => by simp [h x (by simp) y hy])]
    have tail := ih (fun z hz => h z (by simp [hz]))
    rw [arcs,cnt,tail,List.length_cons,Int.natCast_add,Int.add_mul,Int.natCast_one,Int.one_mul]
    omega

/-- L and R are entire join children, p counts common outside neighbors.
The degree identities refer to the ambient graph. -/
structure JoinData (E : V → V → Prop) (d : V → Int) (L R : List V) (p : Int) : Prop where
  cross : Cross E L R
  left : ∀ x ∈ L, d x = p + R.length + hits E x L
  right : ∀ x ∈ R, d x = p + L.length + hits E x R
  bound : p=0 → ∀ x ∈ L, d x ≤ (R.length:Int)+L.length-2
  sizes : (p=0 ∧ 3 ≤ L.length ∧ 3 ≤ R.length) ∨ 2 ≤ p

theorem makeFrame (sym : ∀ x y, E x y → E y x) (irr : ∀ x, ¬ E x x)
    (jn : JoinData E d L R p) (al : A ⊆ L) (br : B++U ⊆ R)
    (nd : (A++(B++U)).Nodup) :
    Frame E d (A++(B++U)) A B L.length R.length p := by
  refine ⟨nd, fun x hx => List.mem_append_left _ hx,
    fun x hx => List.mem_append_right _ (List.mem_append_left _ hx),
    fun x hx y hy => jn.cross _ (al hx) _ (br (List.mem_append_left _ hy)),?_,?_,?_,?_⟩
  · intro x hx
    rw [jn.left x (al hx)]
    have := hits_lower E x L
    omega
  · intro x hx
    rw [jn.left x (al hx)]
    have := hits_self irr (al hx)
    omega
  · exact fun hp y hy => jn.bound hp y (al hy)
  · intro hp y hy z hz dy dz w hw wz wy
    rcases List.mem_append.mp hw with wa | wo
    · have full := jn.left z (al hz)
      have missing := jn.left y (al hy)
      have sz := jn.sizes
      have ne : y ≠ z := by intro eq; subst y; omega
      have e : ¬ E z y := fun e => zero_misses (x:=y) (S:=L) (E:=E)
        (by omega) (al hz) (sym _ _ e)
      exact almost_full irr (al hz) (al hy) (al wa) ne wz wy e (by omega)
    · exact jn.cross _ (al hz) _ (br wo)

theorem side_estimate {a : Int} (irr : ∀ x, ¬ E x x)
    (e : L.Perm (I++S)) (degs : ∀ y ∈ L, d y = a + hits E y L)
    (y : V) (hy : y ∈ I) :
    d y - a - ((I.length:Int)-1) ≤ arcs E I S := by
  have ey := degs y (e.symm.subset (List.mem_append_left _ hy))
  rw [hits_perm E y e,hits_add] at ey
  have h := hits_self irr hy
  have g := arcs_ge hy E S
  omega

/-- The cut is supplied as the actual edge sum to unselected vertices
of L and R, plus the contribution from p external neighbors. -/
theorem from_cut (sym : ∀ x y, E x y → E y x) (irr : ∀ x, ¬ E x x)
    (jn : JoinData E d L R p) (li : L.Perm (I++S)) (rj : R.Perm (J++T))
    (ni : I ≠ []) (nj : J ≠ []) (nt : T ≠ [])
    (half : p=0 → 2*(I.length+J.length) ≤ L.length+R.length)
    (cut : p*((I.length:Int)+J.length) + arcs E (I++J) (S++T) ≤ K) :
    Slice d K L.length R.length p I J ((I.length:Int)-1) ((J.length:Int)-1) := by
  have a := li.length_eq
  have b := rj.length_eq
  simp only [List.length_append] at a b
  have si := List.length_pos_iff.mpr ni
  have sj := List.length_pos_iff.mpr nj
  have st := List.length_pos_iff.mpr nt
  have sizes := jn.sizes
  have e : Cross E I T := fun _ hi _ ht => jn.cross _ (li.symm.subset
    (List.mem_append_left _ hi)) _ (rj.symm.subset (List.mem_append_right _ ht))
  have f : Cross E J S := fun _ hj _ hs => sym _ _ (jn.cross _
    (li.symm.subset (List.mem_append_right _ hs)) _ (rj.symm.subset (List.mem_append_left _ hj)))
  rw [arcs_left, arcs_right, arcs_right E J, arcs_all e,arcs_all f] at cut
  refine ⟨by omega,by omega,?_,arcs E I S,arcs E J T,arcs_nonneg _ _ _,?_,
    side_estimate irr li jn.left,side_estimate irr rj jn.right⟩
  · unfold Region
    omega
  · unfold Load
    rw [show (I.length:Int)-1+1=I.length by omega,show (J.length:Int)-1+1=J.length by omega,
      show (I.length:Int)-1+(J.length-1)+2=I.length+J.length by omega, a,b]
    have := Int.mul_comm (I.length:Int) J.length
    simp only [Int.natCast_add,Int.mul_add]
    rw [Int.mul_add p] at cut
    omega

def volume (d : V → Int) : List V → Int
| [] => 0
| x::s => d x + volume d s

noncomputable def boundary (E : V → V → Prop) (d : V → Int) (s : List V) :=
  volume d s - arcs E s s

theorem volume_append (d : V → Int) (s t : List V) :
    volume d (s++t) = volume d s + volume d t := by
  induction s with
  | nil => simp [volume]
  | cons x xs ih => simp only [List.cons_append,volume,ih]; omega

theorem volume_side (a : Int) (h : ∀ x ∈ S, d x = a + hits E x L) :
    volume d S = a*S.length + arcs E S L := by
  induction S with
  | nil => simp [volume,arcs]
  | cons x xs ih =>
    have tail := ih (fun y hy => h y (by simp [hy]))
    rw [volume,h x (by simp),tail,List.length_cons,Int.natCast_add,Int.mul_add,
        Int.natCast_one,Int.mul_one,arcs]
    omega

theorem arcs_perm (E : V → V → Prop) (l : S.Perm T) (r : I.Perm J) :
    arcs E S I = arcs E T J := by
  have first : ∀ {u v : List V}, u.Perm v → arcs E u I = arcs E v I := by
    intro u v hp
    induction hp with
    | nil => rfl
    | cons _ _ h => simp [arcs,h]
    | swap => simp only [arcs]; omega
    | trans _ _ a b => exact a.trans b
  rw [first l]
  clear l
  induction T with
  | nil => rfl
  | cons x xs ih => simp only [arcs,hits_perm E x r,ih]

theorem boundary_perm (E : V → V → Prop) (d : V → Int) (h : S.Perm T) :
    boundary E d S = boundary E d T := by
  have vol : volume d S = volume d T := by
    induction h with
    | nil => rfl
    | cons _ _ ih => simp [volume,ih]
    | swap => simp only [volume]; omega
    | trans _ _ a b => exact a.trans b
  unfold boundary
  rw [vol,arcs_perm E h h]

theorem cut_identity (sym : ∀ x y, E x y → E y x)
    (jn : JoinData E d L R p) (li : L.Perm (I++S)) (rj : R.Perm (J++T)) :
    boundary E d (I++J) = p*((I.length:Int)+J.length) + arcs E (I++J) (S++T) := by
  have incl : I ⊆ L := fun _ h => li.symm.subset (List.mem_append_left _ h)
  have incr : J ⊆ R := fun _ h => rj.symm.subset (List.mem_append_left _ h)
  have lc : volume d I = (p+R.length)*I.length + arcs E I L :=
    volume_side _ (fun x hx => jn.left x (incl hx))
  have rc : volume d J = (p+L.length)*J.length + arcs E J R :=
    volume_side _ (fun x hx => jn.right x (incr hx))
  have al : Cross E I R := fun x hx => jn.cross x (incl hx)
  have ar : Cross E J L := fun y hy x hx => sym _ _ (jn.cross x hx y (incr hy))
  have ex := arcs_all al
  have ey := arcs_all ar
  rw [arcs_perm E (.refl _) rj,arcs_right] at ex
  rw [arcs_perm E (.refl _) li,arcs_right] at ey
  rw [arcs_perm E (.refl _) li,arcs_right] at lc
  rw [arcs_perm E (.refl _) rj,arcs_right] at rc
  have il := Int.mul_comm (I.length:Int) R.length
  have jr := Int.mul_comm (J.length:Int) L.length
  simp only [boundary,volume_append,arcs_left,arcs_right,Int.mul_add,Int.add_mul] at *
  omega

theorem peel (h : (S++T).Nodup) : S.Nodup ∧ T.Nodup := by
  induction S with
  | nil => simp_all
  | cons x xs ih =>
    rw [List.cons_append,List.nodup_cons] at h
    have k := ih h.2
    exact ⟨List.nodup_cons.mpr ⟨fun m => h.1 (List.mem_append_left _ m),k.1⟩,k.2⟩

theorem complete_list (sub : I ⊆ L) (nd : I.Nodup) : ∃ S, L.Perm (I++S) := by
  induction I generalizing L with
  | nil => exact ⟨L,.refl _⟩
  | cons x xs ih =>
    obtain ⟨s,h⟩ := extract (sub (by simp : x ∈ x::xs))
    rw [List.nodup_cons] at nd
    have incl : xs ⊆ s := by
      intro y hy
      have m := h.subset (sub (by simp [hy] : y ∈ x::xs))
      exact (List.mem_cons.mp m).resolve_left (fun e => nd.1 (e ▸ hy))
    obtain ⟨t,k⟩ := ih incl nd.2
    exact ⟨t,h.trans (k.cons x)⟩

theorem split_list (sub : S ⊆ L++R) :
    ∃ I J, S.Perm (I++J) ∧ I ⊆ L ∧ J ⊆ R := by
  induction S with
  | nil => exact ⟨[],[],.refl _,by simp,by simp⟩
  | cons x s ih =>
    obtain ⟨i,j,h,l,r⟩ := ih (fun _ m => sub (List.mem_cons_of_mem _ m))
    rcases List.mem_append.mp (sub (by simp : x ∈ x::s)) with hx | hx
    · exact ⟨x::i,j,h.cons x,by simp [hx,l],r⟩
    · exact ⟨i,x::j,List.perm_cons_append_cons x h,l,by simp [hx,r]⟩
end Congestion
#print axioms Congestion.cut_identity
#print axioms Congestion.from_cut
