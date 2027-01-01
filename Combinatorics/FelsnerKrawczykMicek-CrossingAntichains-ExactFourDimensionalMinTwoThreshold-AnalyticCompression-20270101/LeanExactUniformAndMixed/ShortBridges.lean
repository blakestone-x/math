import HeightCompression
namespace Crossing
open Classical
variable {I:Type*} {d:ℕ}
theorem edge_height {p:I→Fin d→ℤ} {h:I→ℤ} {i j:I} (he:edge p h i j) :
    h j=h i+1∨h j=h i-1 := by
  rcases he with ⟨H,_⟩|⟨H,_⟩
  · exact Or.inr (by omega)
  · exact Or.inl H
theorem walk_visits_height {p:I→Fin d→ℤ} {h:I→ℤ} {i j:I} {n:ℕ} (w:walk (edge p h) n i j)
    {a:ℤ} (hlo:h j≤a) (hhi:a≤h i) :
    ∃ k m,m≤n∧h k=a∧walk (edge p h) m k j := by
  induction n generalizing i with
  | zero=>
    have he:i=j:=w
    subst i
    exact ⟨j,0,le_rfl,by omega,rfl⟩
  | succ n ih=>
    by_cases he:h i=a
    · exact ⟨i,n+1,le_rfl,he,w⟩
    obtain ⟨k,hk,hw⟩:=w
    have hstep:=edge_height hk
    have H:a≤h k:=by omega
    obtain ⟨l,m,hm,hl,hw'⟩:=ih hw H
    exact ⟨l,m,by omega,hl,hw'⟩
theorem attained_height {p:I→Fin d→ℤ} {h:I→ℤ} (hreach:∀ i,∃ j,h j=0∧reach (edge p h) i j)
    {i:I} {a:ℤ} (ha:0≤a) (hai:a≤h i) : ∃ j,h j=a := by
  obtain ⟨j,hj,n,w⟩:=hreach i
  obtain ⟨k,m,hm,hk,hw⟩:=walk_visits_height w (by omega :h j≤a) hai
  exact ⟨k,hk⟩
theorem two_short_bridge {p:I→Fin d→ℤ} {h:I→ℤ} (hreach:∀ i,∃ j,h j=0∧reach (edge p h) i j)
    {a:ℤ} (ha:2≤a) (haOcc:∃ i,h i=a) :
    ∃ i k j,h i=a∧h j=a-2∧short p h i k∧short p h k j := by
  let P:=fun n:ℕ=>∃ i j,h i=a∧h j=0∧walk (edge p h) n i j
  have hex:∃ n,P n:=by
    obtain ⟨i,hi⟩:=haOcc
    obtain ⟨j,hj,n,w⟩:=hreach i
    exact ⟨n,i,j,hi,hj,w⟩
  obtain ⟨i,j,hi,hj,w⟩:=Nat.find_spec hex
  generalize hn:Nat.find hex=n at w
  have hmin : ∀ m,P m→n≤m := by
    intro m hm
    rw [←hn]
    exact Nat.find_min' hex hm
  cases n with
  | zero=>
    have H:i=j:=w
    subst i
    omega
  | succ n=>
    obtain ⟨k,hik,wk⟩:=w
    have hshort:short p h i k:=by
      rcases hik with hs|hl
      · exact hs
      · have H:a≤h k:=by have hh:=hl.1; omega
        obtain ⟨l,m,hm,hh,hw⟩:=walk_visits_height wk (by omega :h j≤a) H
        have hbad:=hmin m ⟨l,j,hh,hj,hw⟩
        omega
    cases n with
    | zero=>
      have H:k=j:=wk
      subst k
      have hh:=hshort.1; omega
    | succ n=>
      obtain ⟨l,hkl,wl⟩:=wk
      have hshort2:short p h k l:=by
        rcases hkl with hs|hl
        · exact hs
        · have hh:h l=a:=by have h1:=hl.1; have h2:=hshort.1; omega
          have H:=hmin n ⟨l,j,hh,hj,wl⟩
          omega
      exact ⟨i,k,l,hi,by have h1:=hshort.1; have h2:=hshort2.1; omega,hshort,hshort2⟩
theorem short_strict {p:I→Fin d→ℤ} {h:I→ℤ} (hv:valid p h) {i j:I} (hs:short p h i j) :
    ∃ a,p i a<p j a := by
  have hn:i≠j:=by intro H; subst j; have H:=hs.1; omega
  have HA:above p h j i:=(hv i j hn).2.1
  rcases HA with H|H
  · have hh:=hs.1; omega
  · exact H
theorem short_sum_increase {p:I→Fin d→ℤ} {h:I→ℤ} (hv:valid p h) {i j:I} (hs:short p h i j) :
    (∑ a,p i a)+1≤∑ a,p j a := by
  have ⟨a,ha⟩:=short_strict hv hs
  have H:(∑ a,p i a)<∑ a,p j a:=Finset.sum_lt_sum (fun a _=>hs.2 a) ⟨a,Finset.mem_univ a,ha⟩
  omega
theorem shortwalk_height {p:I→Fin d→ℤ} {h:I→ℤ} {i j:I} {n:ℕ}
    (w:walk (short p h) n i j) : h i=h j+n := by
  induction n generalizing i with
  | zero=>have H:i=j:=w; subst i; simp
  | succ n ih=>
    obtain ⟨k,hs,hw⟩:=w
    have H:=ih hw
    have hh:=hs.1; omega
theorem shortwalk_mono {p:I→Fin d→ℤ} {h:I→ℤ} {i j:I} {n:ℕ}
    (w:walk (short p h) n i j) : ∀ a,p i a≤p j a := by
  induction n generalizing i with
  | zero=>have H:i=j:=w; subst i; simp
  | succ n ih=>
    obtain ⟨k,hs,hw⟩:=w
    exact fun a=>(hs.2 a).trans (ih hw a)
theorem shortwalk_increase {p:I→Fin d→ℤ} {h:I→ℤ} (hv:valid p h) {i j:I} {n:ℕ}
    (w:walk (short p h) n i j) : (∑ a,p i a)+n≤∑ a,p j a := by
  induction n generalizing i with
  | zero=>have H:i=j:=w; subst i; simp
  | succ n ih=>
    obtain ⟨k,hs,hw⟩:=w
    have H:=ih hw
    have Hs:=short_sum_increase hv hs
    omega
theorem lower_upper_bound {p:I→Fin d→ℤ} {h:I→ℤ} (hv:valid p h) {i j:I} (H:h i+2≤h j) :
    ∀ a,p i a≤p j a+1 := by
  intro a
  have hn:i≠j:=by intro H'; subst j; omega
  by_contra hbad
  exact (hv i j hn).2.2 ⟨Or.inr ⟨a,by omega⟩,Or.inl H⟩
theorem shortwalk_digit_bounds {p:I→Fin d→ℤ} {h:I→ℤ} (hv:valid p h) {i j:I} {n:ℕ}
    (hn:2≤n) (w:walk (short p h) n i j) :
    (∀ a,0≤p j a-p i a∧p j a-p i a≤1)∧n≤∑ a,(p j a-p i a) := by
  have hh:=shortwalk_height w
  have H:=lower_upper_bound hv (i:=j) (j:=i) (by omega)
  constructor
  · intro a
    have Hm:=shortwalk_mono w a
    have Ha:=H a
    omega
  · rw [Finset.sum_sub_distrib]
    have H:=shortwalk_increase hv w
    omega
theorem no_long_shortwalk {p:I→Fin d→ℤ} {h:I→ℤ} (hv:valid p h) {i j:I} {n:ℕ}
    (hn:2≤n) (w:walk (short p h) n i j) : n≤d := by
  obtain ⟨H1,H2⟩:=shortwalk_digit_bounds hv hn w
  have H:(∑ a,(p j a-p i a))≤∑ a:Fin d,(1:ℤ):=Finset.sum_le_sum (fun a _=>(H1 a).2)
  have H':(∑ a,(p j a-p i a))≤(d:ℤ):=by simpa using H
  exact_mod_cast H2.trans H'
end Crossing

#print axioms Crossing.edge_height
#print axioms Crossing.walk_visits_height
#print axioms Crossing.attained_height
#print axioms Crossing.two_short_bridge
#print axioms Crossing.short_strict
#print axioms Crossing.short_sum_increase
#print axioms Crossing.shortwalk_height
#print axioms Crossing.shortwalk_mono
#print axioms Crossing.shortwalk_increase
#print axioms Crossing.lower_upper_bound
#print axioms Crossing.shortwalk_digit_bounds
#print axioms Crossing.no_long_shortwalk
