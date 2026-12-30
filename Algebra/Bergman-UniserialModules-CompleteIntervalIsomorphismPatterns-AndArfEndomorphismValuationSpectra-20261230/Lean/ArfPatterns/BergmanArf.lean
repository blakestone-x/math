-- Lean core only: no Mathlib imports.
namespace BergmanArf

def jump (a b : Nat) : Nat := if a≤b then b-a else a-b

def Arf (N:Nat) (S:Nat→Prop) : Prop :=
  S 0 ∧ ∀ a b c, S a → S b → S c → c≤a → c≤b → a+b-c<N → S (a+b-c)

def Walk (S:Nat→Prop) (d n:Nat) (x:Nat→Nat) : Prop :=
  x 0=0 ∧ x n=d ∧ (∀ i, i≤n→x i≤d) ∧
    ∀ i,i<n→0<jump (x i) (x (i+1)) ∧ S (jump (x i) (x (i+1)))

theorem jump_le {a b d:Nat} (ha:a≤d) (hb:b≤d) : jump a b≤d := by
  unfold jump; split <;> omega

theorem jump_pos_iff (a b:Nat) : 0<jump a b ↔ a≠b := by
  unfold jump; split <;> omega

theorem jump_zero (d:Nat) : jump 0 d=d := by simp [jump]

theorem least_exists (P:Nat→Prop) (h:∃ n,P n) :
    ∃ n,P n ∧ ∀ m,m<n→¬P m := by
  obtain ⟨n,hn⟩:=h
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases hsmall:∃ m,m<n ∧ P m
    · obtain ⟨m,hm,hPm⟩:=hsmall
      exact ih m hm hPm
    · refine ⟨n,hn,?_⟩
      intro m hm hPm
      exact hsmall ⟨m,hm,hPm⟩

theorem compress {S:Nat→Prop} {d n:Nat} {x:Nat→Nat}
    (h:Walk S d n x) (i l:Nat) (hl:1≤l) (hi:i+l≤n)
    (hjump:0<jump (x i) (x (i+l)) ∧ S (jump (x i) (x (i+l)))) :
    ∃ y:Nat→Nat, Walk S d (n-(l-1)) y := by
  let y:=fun j:Nat=>if j≤i then x j else x (j+(l-1))
  have hlen:n-(l-1)+(l-1)=n:=by omega
  refine ⟨y,?_,?_,?_,?_⟩
  · simp [y,h.1]
  · have e: ¬ n-(l-1)≤i:=by omega
    simp [y,e,hlen,h.2.1]
  · intro j hj
    unfold y
    split
    · exact h.2.2.1 j (by omega)
    · exact h.2.2.1 _ (by omega)
  · intro j hj
    by_cases hc:j<i
    · have h0:j≤i:=by omega
      have h1:j+1≤i:=by omega
      simpa only [y,if_pos h0,if_pos h1] using h.2.2.2 j (by omega)
    · by_cases e:j=i
      · subst j
        have h0: i≤i:=Nat.le_refl _
        have h1: ¬i+1≤i:=by omega
        have h2:i+1+(l-1)=i+l:=by omega
        simpa only [y,if_pos h0,if_neg h1,h2] using hjump
      · have h0:¬j≤i:=by omega
        have h1:¬j+1≤i:=by omega
        have h2:j+1+(l-1)=j+(l-1)+1:=by omega
        simpa only [y,if_neg h0,if_neg h1,h2] using h.2.2.2 (j+(l-1)) (by omega)

theorem same_sign_jump {a b c:Nat}
    (h:(a<b ∧ b<c) ∨ (c<b ∧ b<a)) :
    0<jump a c ∧ jump a c=jump a b+jump b c := by
  unfold jump
  rcases h with h|h <;> split <;> split <;> split <;> omega

theorem no_monotone_pair {N d n:Nat} {S:Nat→Prop} {x:Nat→Nat}
    (hd:d<N) (hA:Arf N S) (h:Walk S d n x)
    (hmin:∀m,m<n→¬∃ y,Walk S d m y)
    {i:Nat} (hi:i+2≤n) :
    ¬((x i<x (i+1) ∧ x (i+1)<x (i+2)) ∨
      (x (i+2)<x (i+1) ∧ x (i+1)<x i)) := by
  intro hm
  obtain ⟨hp,he⟩:=same_sign_jump hm
  have h1:=h.2.2.2 i (by omega)
  have h2:=h.2.2.2 (i+1) (by omega)
  change 0<jump (x (i+1)) (x (i+2)) ∧ S (jump (x (i+1)) (x (i+2))) at h2
  have hsize:jump (x i) (x (i+2))<N :=
    Nat.lt_of_le_of_lt (jump_le (h.2.2.1 i (by omega)) (h.2.2.1 (i+2) hi)) hd
  have hS:S (jump (x i) (x (i+2))) := by
    rw [he]
    have e:=hA.2 _ _ 0 h1.2 h2.2 hA.1 (by omega) (by omega) (by omega)
    simpa using e
  have hcomp:=compress h i 2 (by omega) hi ⟨hp,hS⟩
  exact hmin _ (by omega) hcomp

theorem triple_jump {a b c e:Nat}
    (h:(a<b ∧ c<b ∧ c<e) ∨ (b<a ∧ b<c ∧ e<c))
    (h1:jump b c≤jump a b) (h2:jump b c≤jump c e) :
    0<jump a e ∧ jump a e=jump a b+jump c e-jump b c := by
  rcases h with ⟨h1',h2',h3'⟩|⟨h1',h2',h3'⟩
  · simp only [jump,if_pos (show a≤b by omega),if_neg (show ¬b≤c by omega),if_pos (show c≤e by omega)] at h1 h2 ⊢
    split <;> omega
  · simp only [jump,if_neg (show ¬a≤b by omega),if_pos (show b≤c by omega),if_neg (show ¬c≤e by omega)] at h1 h2 ⊢
    split <;> omega

theorem consecutive_opposite {N d n:Nat} {S:Nat→Prop} {x:Nat→Nat}
    (hd:d<N) (hA:Arf N S) (h:Walk S d n x)
    (hmin:∀m,m<n→¬∃ y,Walk S d m y) {i:Nat} (hi:i+2≤n) :
    (x i<x (i+1) ∧ x (i+2)<x (i+1)) ∨
      (x (i+1)<x i ∧ x (i+1)<x (i+2)) := by
  have h1:=h.2.2.2 i (by omega)
  have h2:=h.2.2.2 (i+1) (by omega)
  change 0<jump (x (i+1)) (x (i+2)) ∧ S (jump (x (i+1)) (x (i+2))) at h2
  have hne1: x i≠x (i+1):=(jump_pos_iff _ _).mp h1.1
  have hne2: x (i+1)≠x (i+2):=(jump_pos_iff _ _).mp h2.1
  have hn:=no_monotone_pair hd hA h hmin hi
  omega

theorem interior_minimum {N d n:Nat} {S:Nat→Prop} {x:Nat→Nat}
    (hd:d<N) (hA:Arf N S) (h:Walk S d n x)
    (hmin:∀m,m<n→¬∃ y,Walk S d m y) (hn:3≤n) :
    ∃ i,1≤i ∧ i+1<n ∧ ∀ j,j<n→
      jump (x i) (x (i+1))≤jump (x j) (x (j+1)) := by
  let P:=fun v:Nat=>∃ i,i<n ∧ jump (x i) (x (i+1))=v
  have he:∃v,P v:=⟨jump (x 0) (x 1),0,by omega,rfl⟩
  obtain ⟨v,⟨i,hi,heq⟩,hsmall⟩:=least_exists P he
  have hlo:∀j,j<n→v≤jump (x j) (x (j+1)) := by
    intro j hj
    apply Classical.byContradiction
    intro hh
    exact hsmall _ (by omega) ⟨j,hj,rfl⟩
  by_cases hi0:i=0
  · subst i
    have hOpp:=consecutive_opposite hd hA h hmin (i:=0) (by omega)
    change (x 0<x 1 ∧ x 2<x 1) ∨ (x 1<x 0 ∧ x 1<x 2) at hOpp
    have h0:=h.1
    have hlt:x 2<x 1 := by omega
    have hle:jump (x 1) (x 2)≤jump (x 0) (x 1) := by
      unfold jump
      split <;> split <;> omega
    refine ⟨1,by omega,by omega,?_⟩
    intro j hj
    exact Nat.le_trans (Nat.le_trans hle (Nat.le_of_eq heq)) (hlo j hj)
  · by_cases hiend:i+1=n
    · have hOpp:=consecutive_opposite hd hA h hmin (i:=i-1) (by omega)
      have e1:i-1+1=i:=by omega
      have e2:i-1+2=i+1:=by omega
      rw [e1,e2] at hOpp
      have hEnd:x (i+1)=d:=hiend ▸ h.2.1
      have hprev:x (i-1)≤d:=h.2.2.1 _ (by omega)
      have hiBound:x i≤d:=h.2.2.1 i (by omega)
      have hlt:x i<x (i-1) := by omega
      have hle:jump (x (i-1)) (x i)≤jump (x i) (x (i+1)) := by
        unfold jump
        split <;> split <;> omega
      refine ⟨i-1,by omega,by omega,?_⟩
      intro j hj
      rw [e1]
      exact Nat.le_trans (Nat.le_trans hle (Nat.le_of_eq heq)) (hlo j hj)
    · exact ⟨i,by omega,by omega,fun j hj=>heq ▸ hlo j hj⟩

theorem shortest_length_one {N d n:Nat} {S:Nat→Prop} {x:Nat→Nat}
    (hd:d<N) (hA:Arf N S) (h:Walk S d n x) (hpos:0<d)
    (hmin:∀m,m<n→¬∃ y,Walk S d m y) : n=1 := by
  have hn:0<n := by
    have e:=h.1
    have e':=h.2.1
    apply Classical.byContradiction
    intro hh
    have he:n=0:=by omega
    rw [he] at e'
    omega
  apply Classical.byContradiction
  intro hn1
  have hn2:2≤n:=by omega
  by_cases e2:n=2
  · subst n
    have hOpp:=consecutive_opposite hd hA h hmin (i:=0) (by omega)
    change (x 0<x 1 ∧ x 2<x 1) ∨ (x 1<x 0 ∧ x 1<x 2) at hOpp
    have h0:=h.1
    have hEnd:=h.2.1
    have h1:=h.2.2.1 1 (by omega)
    change x 1≤d at h1
    omega
  · obtain ⟨i,hi,hi',himin⟩:=interior_minimum hd hA h hmin (by omega)
    let j:=i-1
    have ej1:j+1=i:=by dsimp[j]; omega
    have ej2:j+2=i+1:=by dsimp[j]; omega
    have ej3:j+3=i+2:=by dsimp[j]; omega
    have hj:j+3≤n:=by omega
    have hOpp1:=consecutive_opposite hd hA h hmin (i:=j) (by omega)
    have hOpp2:=consecutive_opposite hd hA h hmin (i:=j+1) (by omega)
    change (x (j+1)<x (j+2) ∧ x (j+3)<x (j+2)) ∨
      (x (j+2)<x (j+1) ∧ x (j+2)<x (j+3)) at hOpp2
    have hTriple:(x j<x (j+1) ∧ x (j+2)<x (j+1) ∧ x (j+2)<x (j+3)) ∨
      (x (j+1)<x j ∧ x (j+1)<x (j+2) ∧ x (j+3)<x (j+2)) := by omega
    have hmin1:jump (x (j+1)) (x (j+2))≤jump (x j) (x (j+1)) := by
      rw [ej1,ej2]
      simpa only [ej1] using himin j (by omega)
    have hmin2:jump (x (j+1)) (x (j+2))≤jump (x (j+2)) (x (j+3)) := by
      rw [ej1,ej2,ej3]
      exact himin (i+1) hi'
    obtain ⟨hnpos,heq⟩:=triple_jump hTriple hmin1 hmin2
    have h1:=h.2.2.2 j (by omega)
    have h2:=h.2.2.2 (j+1) (by omega)
    have h3:=h.2.2.2 (j+2) (by omega)
    change 0<jump (x (j+1)) (x (j+2)) ∧ S (jump (x (j+1)) (x (j+2))) at h2
    change 0<jump (x (j+2)) (x (j+3)) ∧ S (jump (x (j+2)) (x (j+3))) at h3
    have hsize:jump (x j) (x (j+3))<N :=
      Nat.lt_of_le_of_lt (jump_le (h.2.2.1 j (by omega)) (h.2.2.1 (j+3) hj)) hd
    have hS:S (jump (x j) (x (j+3))) := by
      rw [heq]
      exact hA.2 _ _ _ h1.2 h3.2 h2.2 hmin1 hmin2 (by omega)
    have hcomp:=compress h j 3 (by omega) hj ⟨hnpos,hS⟩
    exact hmin _ (by omega) hcomp

theorem endpoint_path_iff {N d:Nat} {S:Nat→Prop} (hd:d<N) (hA:Arf N S) :
    (∃ n x,Walk S d n x) ↔ S d := by
  constructor
  · intro h
    by_cases hp:d=0
    · rw [hp]; exact hA.1
    · obtain ⟨n,⟨x,hx⟩,hmin⟩:=least_exists (fun n=>∃x,Walk S d n x) h
      have hn:=shortest_length_one hd hA hx (by omega) hmin
      subst n
      have e:=(hx.2.2.2 0 (by omega)).2
      rw [hx.1] at e
      change S (jump 0 (x 1)) at e
      rw [hx.2.1,jump_zero] at e
      exact e
  · intro h
    by_cases h0:d=0
    · subst d
      refine ⟨0,fun _=>0,rfl,rfl,?_,?_⟩
      · intro i hi
        change 0≤0
        omega
      · intro i hi
        omega
    · let x:=fun i:Nat=>if i=0 then 0 else d
      refine ⟨1,x,by simp [x],by simp [x],?_,?_⟩
      · intro i hi
        unfold x
        split <;> omega
      · intro i hi
        have e:i=0:=by omega
        subst i
        simpa [x,jump_zero] using (show 0<d ∧ S d from ⟨by omega,h⟩)

def Connected (S:Nat→Prop) (d a b:Nat) : Prop :=
  ∃ (n:Nat) (x:Nat→Nat), x 0=a ∧ x n=b ∧ (∀ i,i≤n→x i≤d) ∧
    ∀ i,i<n→0<jump (x i) (x (i+1)) ∧ S (jump (x i) (x (i+1)))

theorem jump_symm (a b:Nat) : jump a b=jump b a := by
  unfold jump; split <;> split <;> omega

theorem jump_translate (a b h:Nat) : jump (a+h) (b+h)=jump a b := by
  unfold jump; split <;> split <;> omega

theorem connected_refl {S:Nat→Prop} {d a:Nat} (ha:a≤d) : Connected S d a a := by
  refine ⟨0,fun _=>a,rfl,rfl,?_,?_⟩
  · intro i hi
    exact ha
  · intro i hi
    omega

theorem connected_symm {S:Nat→Prop} {d a b:Nat}
    (h:Connected S d a b) : Connected S d b a := by
  obtain ⟨n,x,h0,hn,hbd,hs⟩:=h
  let y:=fun i:Nat=>x (n-i)
  refine ⟨n,y,?_,?_,?_,?_⟩
  · simpa [y] using hn
  · simpa [y] using h0
  · intro i hi
    exact hbd (n-i) (by omega)
  · intro i hi
    have e:n-(i+1)+1=n-i:=by omega
    have e':n-(i+1)<n:=by omega
    have ht:=hs _ e'
    rw [e] at ht
    change 0<jump (x (n-i)) (x (n-(i+1))) ∧ S (jump (x (n-i)) (x (n-(i+1))))
    rw [jump_symm (x (n-i)) (x (n-(i+1)))]
    exact ht

theorem connected_trans {S:Nat→Prop} {d a b c:Nat}
    (hab:Connected S d a b) (hbc:Connected S d b c) : Connected S d a c := by
  obtain ⟨n,x,h0,hn,hbd,hs⟩:=hab
  obtain ⟨m,z,hz0,hzm,hzbd,hzs⟩:=hbc
  let y:=fun i:Nat=>if i≤n then x i else z (i-n)
  refine ⟨n+m,y,?_,?_,?_,?_⟩
  · simp [y,h0]
  · by_cases he:m=0
    · subst m
      simp only [y,Nat.add_zero,if_pos (Nat.le_refl n),hn]
      exact hz0.symm.trans hzm
    · have e:¬n+m≤n:=by omega
      have e':n+m-n=m:=by omega
      simp [y,e,e',hzm]
  · intro i hi
    unfold y
    split
    · exact hbd i (by omega)
    · exact hzbd (i-n) (by omega)
  · intro i hi
    by_cases hlt:i<n
    · have h1:i≤n:=by omega
      have h2:i+1≤n:=by omega
      simpa only [y,if_pos h1,if_pos h2] using hs i hlt
    · by_cases he:i=n
      · subst i
        have h1:n≤n:=Nat.le_refl _
        have h2:¬n+1≤n:=by omega
        have h3:n+1-n=1:=by omega
        have h4:0<m:=by omega
        have ez:=hzs 0 h4
        change 0<jump (z 0) (z 1) ∧ S (jump (z 0) (z 1)) at ez
        rw [hz0] at ez
        simpa only [y,if_pos h1,if_neg h2,h3,hn] using ez
      · have h1:¬i≤n:=by omega
        have h2:¬i+1≤n:=by omega
        have h3:i+1-n=i-n+1:=by omega
        simpa only [y,if_neg h1,if_neg h2,h3] using hzs (i-n) (by omega)

theorem connected_translate {S:Nat→Prop} {d D a b h:Nat}
    (hle:d+h≤D) (hc:Connected S d a b) :
    Connected S D (a+h) (b+h) := by
  obtain ⟨n,x,h0,hn,hbd,hs⟩:=hc
  let y:=fun i:Nat=>x i+h
  refine ⟨n,y,by simp [y,h0],by simp [y,hn],?_,?_⟩
  · intro i hi
    have e:=hbd i hi
    change x i+h≤D
    omega
  · intro i hi
    simpa only [y,jump_translate] using hs i hi

structure Pattern (N:Nat) where
  rel : Nat→Nat→Nat→Prop
  refl : ∀d a,d<N→a≤d→rel d a a
  symm : ∀d a b, rel d a b→rel d b a
  trans : ∀d a b c, rel d a b→rel d b c→rel d a c
  hered : ∀d D a b h,D<N→a≤d→b≤d→d+h≤D→rel d a b→rel D (a+h) (b+h)

def graphPattern (N:Nat) (S:Nat→Prop) : Pattern N where
  rel := Connected S
  refl := fun _ _ _ ha=>connected_refl ha
  symm := fun _ _ _ h=>connected_symm h
  trans := fun _ _ _ _ h1 h2=>connected_trans h1 h2
  hered := fun _ _ _ _ _ _ _ _ hle hc=>connected_translate hle hc

def spectrum {N:Nat} (P:Pattern N) (d:Nat) : Prop := d<N ∧ P.rel d 0 d

theorem spectrum_arf {N:Nat} (hN:0<N) (P:Pattern N) : Arf N (spectrum P) := by
  refine ⟨⟨hN,P.refl 0 0 hN (by omega)⟩,?_⟩
  intro a b c ha hb hc hca hcb hd
  let d:=a+b-c
  have hda:a≤d:=by dsimp[d]; omega
  have hdb:b≤d:=by dsimp[d]; omega
  have hdc:c≤d:=by dsimp[d]; omega
  have e1:P.rel d 0 a := by
    have e:=P.hered a d 0 a 0 hd (by omega) (by omega) (by omega) ha.2
    simpa using e
  have e2:P.rel d (a-c) a := by
    have e:=P.hered c d 0 c (a-c) hd (by omega) (by omega) (by omega) hc.2
    have he:c+(a-c)=a:=by omega
    simpa only [Nat.zero_add,he] using e
  have e3:P.rel d (a-c) d := by
    have e:=P.hered b d 0 b (a-c) hd (by omega) (by omega) (by omega) hb.2
    have he:b+(a-c)=d:=by dsimp[d]; omega
    simpa only [Nat.zero_add,he] using e
  exact ⟨hd,P.trans d 0 (a-c) d (P.trans d 0 a (a-c) e1 (P.symm d (a-c) a e2)) e3⟩

theorem all_truncated_arf_patterns {N:Nat} (hN:0<N) (S:Nat→Prop) :
    Arf N S ↔ ∃ P:Pattern N, ∀ d,d<N→(P.rel d 0 d↔S d) := by
  constructor
  · intro h
    refine ⟨graphPattern N S,?_⟩
    intro d hd
    exact endpoint_path_iff hd h
  · rintro ⟨P,hP⟩
    have hA:=spectrum_arf hN P
    refine ⟨(hP 0 hN).mp (hA.1.2),?_⟩
    intro a b c ha hb hc hca hcb hd
    have hda:a<N:=by omega
    have hdb:b<N:=by omega
    have hdc:c<N:=by omega
    have e:=hA.2 a b c ⟨hda,(hP a hda).mpr ha⟩ ⟨hdb,(hP b hdb).mpr hb⟩
      ⟨hdc,(hP c hdc).mpr hc⟩ hca hcb hd
    exact (hP _ hd).mp e.2

end BergmanArf



#print axioms BergmanArf.jump_le
#print axioms BergmanArf.jump_pos_iff
#print axioms BergmanArf.jump_zero
#print axioms BergmanArf.least_exists
#print axioms BergmanArf.compress
#print axioms BergmanArf.same_sign_jump
#print axioms BergmanArf.no_monotone_pair
#print axioms BergmanArf.triple_jump
#print axioms BergmanArf.consecutive_opposite
#print axioms BergmanArf.interior_minimum
#print axioms BergmanArf.shortest_length_one
#print axioms BergmanArf.endpoint_path_iff
#print axioms BergmanArf.jump_symm
#print axioms BergmanArf.jump_translate
#print axioms BergmanArf.connected_refl
#print axioms BergmanArf.connected_symm
#print axioms BergmanArf.connected_trans
#print axioms BergmanArf.connected_translate
#print axioms BergmanArf.spectrum_arf
#print axioms BergmanArf.all_truncated_arf_patterns
