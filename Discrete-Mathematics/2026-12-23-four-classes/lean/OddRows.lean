import SplitRows

/-! Odd number of columns. The reflection of the rows forces the
function itself to be even after a translation. -/
namespace Four
open Finset
set_option maxHeartbeats 450000
variable {t w : ℕ} [NeZero t] [NeZero w]

omit [NeZero t] in
theorem unit (o : Odd t) : IsUnit (2:ZMod t) := by
  exact_mod_cast (ZMod.isUnit_iff_coprime 2 t).mpr (Nat.coprime_two_left.mpr o)

omit [NeZero t] in
theorem halfTurn (ev : Even t) [NeZero t] :
    ∃ u : ZMod t, u≠0 ∧ u+u=0 := by
  obtain ⟨m,r⟩ := ev
  have ht := NeZero.pos t
  exact ⟨(m:ZMod t),by
    rw [Ne,ZMod.natCast_eq_zero_iff]
    exact fun h => (by omega : m<t).not_ge (Nat.le_of_dvd (by omega) h),
    by rw [← Nat.cast_add,← r,ZMod.natCast_self]⟩

theorem odd_mid (o : Odd t) (i : ZMod t) : mid (i+i)={i} := by
  ext j
  simp only [mid,mem_filter,mem_univ,true_and,mem_singleton]
  rw [← two_mul,← two_mul]
  exact ⟨fun h => (unit o).mul_left_cancel h,congrArg _⟩

theorem forced {f : ZMod t → ZMod w} {b : ZMod w}
    (sz : t=w+1) (o : Odd t) (cov : Both f 0 b) :
    ∀ i, f (-i)=f i := by
  have aux (x : ZMod t) :
      (∑ z : ZMod w, z)=f (-x)-f x+(t/2) • b := by
    have h1 : mid (x+x)={x} := odd_mid o x
    have h2 : mid (0-(x+x))={-x} := by
      rw [zero_sub,neg_add]; exact odd_mid o _
    have m : (mid (x+x)).card+(mid (0-(x+x))).card=2 := by
      rw [h1,h2,card_singleton,card_singleton]
    have el := count (0-(x+x))
    rw [h2,card_singleton] at el
    have e : (lo (0-(x+x))).card=t/2 := by omega
    have out := (tight sz cov m).2
    rw [h1,h2,sum_singleton,sum_singleton,e] at out
    exact out
  intro i
  have e : f (-i)-f i=f (-0)-f 0 := add_right_cancel ((aux i).symm.trans (aux 0))
  rw [neg_zero,sub_self] at e
  exact sub_eq_zero.mp e

theorem opposite {f : ZMod t → ZMod w} {b : ZMod w}
    (sz : t=w+1) (o : Odd t) (cov : Both f 0 b)
    {x y : ZMod t} (hx : x≠0) (hy : y≠0) (h : f x+f x=f y+f y) : x=y ∨ x= -y := by
  have c : (mid (0:ZMod t)).card=1 := by
    simpa using congrArg Finset.card (odd_mid o (0:ZMod t))
  have j := (tight sz cov (s:=0) (by rw [sub_zero,c])).1
  have ne (i : ZMod t) (hi : i≠0) : i≠ -i := by
    intro u
    exact hi ((unit o).mul_left_cancel (by rw [two_mul,mul_zero,← sub_neg_eq_add,← u,sub_self]))
  obtain ⟨i,hi,e,k⟩ := orient f (ne x hx) (add_neg_cancel x)
  obtain ⟨r,hr,d,g⟩ := orient f (ne y hy) (add_neg_cancel y)
  rw [forced sz o cov x] at k
  rw [forced sz o cov y] at g
  have q := j hi hr (k.trans (h.trans g.symm))
  rcases e with rfl|rfl <;> rcases d with rfl|rfl
  · exact .inl q
  · exact .inr q
  · exact .inr (neg_eq_iff_eq_neg.mp q)
  · exact .inl (neg_injective q)

theorem odd_zero {f : ZMod t → ZMod w} {b : ZMod w}
    (sz : t=w+1) (o : Odd t) (large : 4≤t) (d : Diff f) (cov : Both f 0 b) : False := by
  obtain ⟨z,hz,zz⟩ := halfTurn (show Even w from by
    obtain ⟨k,e⟩ := o;exact ⟨k,by omega⟩)
  have h (s : ZMod t) (hs : s≠0) : f s+f s=f 0+f 0 := by
    obtain ⟨i,j,e,g⟩ := d s hs z
    have u : f i+f i=f j+f j := by
      apply sub_eq_zero.mp
      rw [show f i+f i-(f j+f j)=(f i-f j)+(f i-f j) by abel,g,zz]
    by_cases ci : i=0
    · subst i
      rw [← e,zero_sub,forced sz o cov]
      exact u.symm
    by_cases cj : j=0
    · subst j;rw [← e,sub_zero];exact u
    exfalso
    apply hz
    rw [← g,sub_eq_zero]
    rcases opposite sz o cov ci cj u with rfl|v
    · rfl
    rw [v,forced sz o cov]
  have nz (m : ℕ) (l : 0<m) (g : m<t) : (m:ZMod t)≠0 := by
    rw [Ne,ZMod.natCast_eq_zero_iff]
    exact fun e => g.not_ge (Nat.le_of_dvd l e)
  have a : (1:ZMod t)≠0 := by exact_mod_cast nz 1 (by decide) (by omega)
  have v : (2:ZMod t)≠0 := by exact_mod_cast nz 2 (by decide) (by omega)
  have k : (3:ZMod t)≠0 := by exact_mod_cast nz 3 (by decide) (by omega)
  rcases opposite sz o cov a v ((h _ a).trans (h _ v).symm) with u|u
  · apply a;rw [show (1:ZMod t)=2-1 by ring,← u,sub_self]
  apply k;rw [show (3:ZMod t)=1+2 by ring,u,neg_add_cancel]

theorem odd_case {f : ZMod t → ZMod w} {b : ZMod w} {c : ZMod t}
    (sz : t=w+1) (o : Odd t) (large : 4≤t) (d : Diff f) (cov : Both f c b) : False := by
  have sur : Function.Surjective (fun i : ZMod t => 2*i) :=
    Finite.surjective_of_injective (fun _ _ h => (unit o).mul_left_cancel h)
  obtain ⟨x,hx⟩ := sur c
  obtain ⟨y,hy⟩ := sur x
  change 2*x=c at hx
  change 2*y=x at hy
  let g (i) := f (i+y)
  have dj : Diff g := by
    intro s hs z
    obtain ⟨i,j,u,v⟩ := d s hs z
    exact ⟨i-y,j-y,by rw [← u];abel,by simpa [g]⟩
  apply odd_zero (f:=g) (b:=b) sz o large dj
  intro s z
  rcases cov (s+x) z with ⟨i,j,n,u,v⟩|⟨i,j,n,u,v⟩
  · exact .inl ⟨i-y,j-y,by simpa,by
      rw [show i-y+(j-y)=i+j-2*y by ring,u,hy,add_sub_cancel_right],by simpa [g]⟩
  exact .inr ⟨i-y,j-y,by simpa,by
    rw [show i-y+(j-y)=i+j-2*y by ring,u,hy,← hx];ring,by simpa [g]⟩

#print axioms odd_case
end Four
