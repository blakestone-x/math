import ReturnI
namespace Compact.Inside
open List Engine Jump Machine

def solution (T : Int) (t : Code) (U : Tail) :=
  want T t (White (cost T t) U)

def sampleKey (c : Cuts) (t : Code) (b : Nat) (U : Tail) :=
  make (shape c) (sampleReg c (cost c.t t) U) (gather c t b)

theorem normalized (c : Cuts) (t : Code) (b : Nat) (U : Tail)
    (s : Engine.State (cost c.t t) U)
    (h : c.l≤c.h) (k : Within c (labels (view c.t t))) :
    let z := computeKey (sampleKey c t b U)
    let u := rest c t b
    let v := redOut c z.2 (cost c.t t) U (cost c.t u)
    (solution c.t t U ↔ Continue z.1 (solution c.t u v)) ∧
      (z.1=.more → Engine.State (cost c.t u) v) := by
  let D := cost c.t t
  let f := White D U
  let u := rest c t b
  let z := computeKey (sampleKey c t b U)
  have eq : sampleKey c t b U=issueKey c t b f := by
    unfold sampleKey issueKey cost
    rw [sample_ok c _ _ s k];rfl
  have p := interior_key c t b f s.2 h k
  rw [←eq] at p
  have m (a : z.1=.more) := rebase c.t u _ _ (p.2 a) (redOut_ok c z.2 t b U s)
  refine ⟨p.1.trans ?_,fun a => (m a).1⟩
  exact or_congr Iff.rfl (and_congr_right fun a => (m a).2)

def push (T : Int) (d : Bool) (A B : Bag) (U : Tail) :=
  let j := side d false T A B U
  (pass 12 d j,child 12 d A j)

theorem push_ok (T : Int) (d : Bool) (t : Code) (B : Bag) (U : Tail) (i : Nat)
    (W : Bag) (s : Engine.State (desk (labels (view T t)) B) U)
    (e : White (desk (labels (view T t)) B) U = qty W) :
    let p := push T d (labels (view T t)) B U
    (useSide T d B W (someRoute T (view T t) i) ↔ p.1=true ∧ solution T t p.2) ∧
     (p.1=true → Engine.State (cost T t) p.2) := by
  obtain ⟨V,rfl⟩ := s.1
  let A := labels (view T t)
  have k := (project (.stop [] A) 12 d false T s rfl).1
  refine ⟨?_,k⟩
  cases d
  · obtain ⟨z,h⟩ := take_law (A:=A) (B:=B) 12 false T e
    let j := side false false T A B (qty V)
    have iden : White (qty A) (child 12 false A j)=Engine.residue 12 false j := by
      funext y;simp [child,White];omega
    change _ ↔ pass 12 false j = true ∧ want T t (White (qty A) (child 12 false A j))
    rw [iden,h]
    by_cases u : Compact.Fits (qty B) (qty W)
    · obtain ⟨S,g⟩ := sufficient u true
      rw [payRoute _ _ _ _ _ _ g,unique_rem z (pay_rem g)]
      simp [u]
    · exact ⟨fun ⟨_,p,_⟩ => False.elim (u (necessary p)),fun a => False.elim (u a.1)⟩
  · have v := give (A:=A) (B:=B) 12 false T e
    have y := (join_identity (U:=qty V) (D:=desk A B) (A:=qty A)
      (C:=qty (offers T B)) (B:=qty B) (by intro j;rw [desk,qplus];omega)).mpr
      (show Red (qty V) (fun i => qty B i + qty (offers T B) i) _ from
        (show qty (B++offers T B)=(fun i => qty B i+qty (offers T B) i) from funext (qplus _ _)) ▸ v)
    rw [e] at y
    have w : (fun i => qty W i+qty (offers T B) i) = qty (offers T B++W) := by
      funext a;rw [qplus];omega
    rw [w] at y
    have law := (rebase T t _ _ ⟨_,rfl⟩ y).2
    rw [asBag] at law
    rw [useSide,if_pos rfl,(sameTree _ _).ok i 0,law]
    exact ⟨fun h => ⟨rfl,h⟩,And.right⟩
end Compact.Inside
#print axioms Compact.Inside.normalized
#print axioms Compact.Inside.push_ok
