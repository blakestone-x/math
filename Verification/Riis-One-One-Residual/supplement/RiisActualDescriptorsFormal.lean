import Mathlib
import RiisProfileListsFormal
import RiisImmediateParentFormal
open Finset Classical
noncomputable section
namespace RiisActualDescriptors
open RiisUnequal RiisProfile RiisBorderGeometry RiisBorderCounts RiisDescriptorCoverage RiisRationalSeparation RiisP16MeanInjectivity
open RiisP16FiniteGates RiisCatalogActual RiisProfileLists RiisBorderPeriods RiisImmediateParent
set_option maxHeartbeats 3000000

def Genuine (P : List Comp) : Prop :=
  P=[] ∨ ∃ w : Bits,∃ n,0<n ∧ P=entries w n

def belowCaps (z o l : Nat) (P : List Comp) : Prop :=
  ∀ C∈P,C.1≤z ∧ C.2≤o ∧ len C≤l

theorem desc_eq_of_mem (A B : List Comp)
    (HA : A.Pairwise (fun C D=>len D < len C)) (HB : B.Pairwise (fun C D=>len D < len C))
    (H : ∀ C,C∈A↔C∈B) : A=B := by
  induction A generalizing B with
  | nil =>
    cases B with
    | nil=>rfl
    | cons b B=>have E:=(H b).mpr (by simp);simp at E
  | cons a A ih=>
    cases B with
    | nil=>have E:=(H a).mp (by simp);simp at E
    | cons b B=>
      have E1 := (H a).mp (by simp)
      have E2 := (H b).mpr (by simp)
      have Heq:a=b:=by
        by_contra! h
        rcases List.mem_cons.mp E1 with E|E
        · exact h E
        · rcases List.mem_cons.mp E2 with F|F
          · exact h F.symm
          · have E' := (List.pairwise_cons.mp HB).1 a E
            have F' := (List.pairwise_cons.mp HA).1 b F
            omega
      subst b
      congr 1
      apply ih B (List.pairwise_cons.mp HA).2 (List.pairwise_cons.mp HB).2
      intro C
      constructor
      · intro HC
        have E:=(H C).mp (List.mem_cons_of_mem _ HC)
        rcases List.mem_cons.mp E with rfl|E
        · exact False.elim (lt_irrefl _ ((List.pairwise_cons.mp HA).1 C HC))
        · exact E
      · intro HC
        have E:=(H C).mpr (List.mem_cons_of_mem _ HC)
        rcases List.mem_cons.mp E with rfl|E
        · exact False.elim (lt_irrefl _ ((List.pairwise_cons.mp HB).1 C HC))
        · exact E

theorem split_sorted (P : List Comp) (d : Nat) (H : P.Pairwise (fun A B=>len B < len A)) :
    P.filter (fun C=>decide (d≤len C))++P.filter (fun C=>decide (len C<d))=P := by
  induction P with
  | nil=>rfl
  | cons C T ih=>
    by_cases h:d≤len C
    · simp [h,show ¬len C<d by omega,ih (List.pairwise_cons.mp H).2]
    · have H1:T.filter (fun C=>decide (d≤len C))=[]:=by
        apply List.filter_eq_nil_iff.mpr
        intro A HA
        have E:=(List.pairwise_cons.mp H).1 A HA
        simp [show ¬d≤len A by omega]
      have H2:T.filter (fun C=>decide (len C<d))=T:=by
        apply List.filter_eq_self.mpr
        intro A HA
        have E:=(List.pairwise_cons.mp H).1 A HA
        exact decide_eq_true (by omega)
      simp [h,show len C<d by omega,H1,H2]

theorem genuine_suffix (w : Bits) (n : Nat) (P Q : List Comp) (H : entries w n=P++Q) : Genuine Q := by
  cases Q with
  | nil=>exact Or.inl rfl
  | cons C T=>
    have HC:C∈entries w n:=by rw [H];simp
    exact Or.inr ⟨w,len C,(entries_mem w n C HC).2.1,suffix_cut w n P C T H⟩

def top (z o : Nat) : Comp := (z,o)
def pureEntries (z o : Nat) : List Comp :=
  if o=0 then (List.range z).reverse.map (fun k=>(k+1,0))
  else (List.range o).reverse.map (fun k=>(0,k+1))

theorem pure_entries_zero (w : Bits) (n k : Nat) (hn : ones w n=0) (hk:k≤n) :
    entriesUpTo w n k=(List.range k).reverse.map (fun j=>(j+1,0)) := by
  induction k with
  | zero=>simp [entriesUpTo]
  | succ k ih=>
    have Hprof:(k+1)∈profile w n:=by rw [pure_profile w n (Or.inl hn),mem_erase,mem_range];omega
    have HC:=(pure_prefix_counts w n (k+1) hk).1 hn
    have Hdatum:=datum_some w n (k+1) (by omega) ((mem_profile w n (k+1)).mp Hprof).2
    rw [HC,Nat.sub_zero] at Hdatum
    simp only [entriesUpTo,Hdatum,Nat.sub_self,List.range_succ,List.reverse_append,List.map_append,ih (by omega),List.reverse_cons,List.reverse_nil,List.map_cons,List.map_nil,List.nil_append,List.singleton_append]

theorem pure_entries_one (w : Bits) (n k : Nat) (hn : n-ones w n=0) (hk:k≤n) :
    entriesUpTo w n k=(List.range k).reverse.map (fun j=>(0,j+1)) := by
  induction k with
  | zero=>simp [entriesUpTo]
  | succ k ih=>
    have Hprof:(k+1)∈profile w n:=by rw [pure_profile w n (Or.inr hn),mem_erase,mem_range];omega
    have HC:=(pure_prefix_counts w n (k+1) hk).2 hn
    have Hdatum:=datum_some w n (k+1) (by omega) ((mem_profile w n (k+1)).mp Hprof).2
    rw [HC] at Hdatum
    simp only [entriesUpTo,Hdatum,Nat.sub_zero,List.range_succ,List.reverse_append,List.map_append,ih (by omega),List.reverse_cons,List.reverse_nil,List.map_cons,List.map_nil,List.nil_append,List.singleton_append]

theorem pure_entries_actual (w : Bits) (n : Nat) (H : ones w n=0∨n-ones w n=0) :
    entries w n=pureEntries (n-ones w n) (ones w n) := by
  rcases H with H0|H1
  · rw [entries,pure_entries_zero w n n H0 le_rfl,H0]
    simp [pureEntries]
  · by_cases ho:ones w n=0
    · have E:n=0:=by omega
      subst n
      simp [entries,entriesUpTo,pureEntries,ones]
    · have E:ones w n=n:=by have:=ones_le w n;omega
      rw [entries,pure_entries_one w n n H1 le_rfl,H1,E]
      simp [pureEntries,show n≠0 by omega]

def longEntries (C : Comp) (dz dy : Nat) : List Comp :=
  (List.range (len C/(dz+dy))).map (fun k=>(C.1-k*dz,C.2-k*dy))

theorem long_entries_actual (w : Bits) (n d : Nat) (hd : leastPeriod w n d) :
    (entries w n).filter (fun C=>decide (d≤len C))=
      longEntries (n-ones w n,ones w n) (d-ones w d) (ones w d) := by
  let z:=n-ones w n
  let o:=ones w n
  let dz:=d-ones w d
  let dy:=ones w d
  let C:= (z,o)
  have hc:len C=n:=by unfold C len z o;have:=ones_le w n;omega
  have he:dz+dy=d:=by unfold dz dy;have:=ones_le w d;omega
  have Hlong:=longChain_eq w n d hd
  have Hp (k : Nat) (hk:k<n/d) :
      len (z-k*dz,o-k*dy)=n-k*d := by
    have E:=period_chain_count w n d k hd.2.1 hk.le
    have E1:(n-k*d)-ones w (n-k*d)=z-k*dz:=E.2
    have E2:ones w (n-k*d)=o-k*dy:=E.1
    unfold len
    rw [←E1,←E2]
    have:=ones_le w (n-k*d)
    omega
  have Hdesc1:= (entries_desc w n n).filter (fun C=>decide (d≤len C))
  have Hdesc2 : (longEntries C dz dy).Pairwise (fun A B=>len B < len A) := by
    unfold longEntries
    rw [hc,he,List.pairwise_map]
    apply List.Pairwise.imp_of_mem _ List.pairwise_lt_range
    intro a b ha hb hab
    have ha':=List.mem_range.mp ha
    have hb':=List.mem_range.mp hb
    rw [Hp a ha',Hp b hb']
    have H1:=Nat.mul_lt_mul_of_pos_right hab hd.1
    have H2: b*d≤n:=(Nat.le_div_iff_mul_le hd.1).1 hb'.le
    omega
  apply desc_eq_of_mem _ _ Hdesc1 Hdesc2
  intro A
  constructor
  · intro HA
    obtain ⟨HA',Hd⟩:=List.mem_filter.mp HA
    have Ed : d≤len A:=of_decide_eq_true Hd
    have E:=entries_mem w n A HA'
    have Hprof:(len A)∈(profile w n).filter (fun j=>d≤j):=mem_filter.mpr ⟨(mem_profile w n (len A)).mpr E.2,Ed⟩
    rw [Hlong] at Hprof
    obtain ⟨k,hk,Hk⟩:=mem_image.mp Hprof
    have hk':=mem_range.mp hk
    have F:=period_chain_count w n d k hd.2.1 hk'.le
    have cA:=comp_counts w n A HA'
    have K1:A.1=z-k*dz:=by rw [cA.1,←Hk];exact F.2
    have K2:A.2=o-k*dy:=by rw [cA.2,←Hk];exact F.1
    unfold longEntries
    rw [hc,he]
    exact List.mem_map.mpr ⟨k,List.mem_range.mpr hk',Prod.ext K1.symm K2.symm⟩
  · intro HA
    unfold longEntries at HA
    rw [hc,he] at HA
    obtain ⟨k,hk,rfl⟩:=List.mem_map.mp HA
    have hk':=List.mem_range.mp hk
    have HM:(n-k*d)∈longChain n d:=mem_image.mpr ⟨k,mem_range.mpr hk',rfl⟩
    rw [←Hlong] at HM
    have HP:=mem_filter.mp HM
    have E:=(mem_profile w n (n-k*d)).mp HP.1
    have F:=period_chain_count w n d k hd.2.1 hk'.le
    have HA':(z-k*dz,o-k*dy)∈entries w n:=by
      rw [←F.1,←F.2]
      exact entries_mem_of_border w n (n-k*d) E.2 E.1
    exact List.mem_filter.mpr ⟨HA',decide_eq_true (by rw [Hp k hk'];exact HP.2)⟩

end RiisActualDescriptors
#print axioms RiisActualDescriptors.pure_entries_actual
#print axioms RiisActualDescriptors.long_entries_actual

