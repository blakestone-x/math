import Mathlib.Data.Finset.Card
import Mathlib.Logic.Relation
import Mathlib.Tactic

set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
open Function
namespace GridCut

variable {V : Type*} [Fintype V] [DecidableEq V]

def stepRel (G : V → V → Prop) (S : Finset V) (x y : V) : Prop :=
  x ∈ S ∧ y ∈ S ∧ G x y

def connectedOn (G : V → V → Prop) (S : Finset V) : Prop :=
  ∀ x ∈ S, ∀ y ∈ S, Relation.ReflTransGen (stepRel G S) x y

def facetOn (G : V → V → Prop) (U : Finset V) (k : ℕ) (F : Finset V) : Prop :=
  F ⊆ U ∧ F.card + k = U.card ∧ ¬ connectedOn G (U \ F)

def ridgeShellable (facets : Finset V → Prop) : Prop :=
  ∃ rank : Finset V → ℕ, (∀ A B, facets A → facets B → rank A = rank B → A=B) ∧
    ∀ A B, facets A → facets B → rank A < rank B →
      ∃ C, facets C ∧ rank C < rank B ∧ (B \ C).card = 1 ∧ B \ C ⊆ B \ A

theorem facet_link (G : V → V → Prop) (U F : Finset V) (k : ℕ) (hF : F ⊆ U) :
    facetOn G Finset.univ k ((Finset.univ \ U) ∪ F) ↔ facetOn G U k F := by
  classical
  have hd : Disjoint (Finset.univ \ U) F := by
    apply Finset.disjoint_left.mpr
    intro x hx hy
    exact (Finset.mem_sdiff.mp hx).2 (hF hy)
  have hcard : (Finset.univ \ U).card + U.card = (Finset.univ : Finset V).card :=
    Finset.card_sdiff_add_card_eq_card (Finset.subset_univ U)
  have hcompl : Finset.univ \ ((Finset.univ \ U) ∪ F) = U \ F := by
    ext x
    simp
  unfold facetOn
  rw [hcompl, Finset.card_union_of_disjoint hd]
  simp only [Finset.subset_univ, hF, true_and]
  constructor
  · intro ⟨h,c⟩
    exact ⟨by omega,c⟩
  · intro ⟨h,c⟩
    exact ⟨by omega,c⟩

theorem link_shellable (facets : Finset V → Prop) (U : Finset V)
    (hs : ridgeShellable facets) :
    ridgeShellable (fun F => F ⊆ U ∧ facets ((Finset.univ \ U) ∪ F)) := by
  classical
  obtain ⟨rank, hr, h⟩ := hs
  let sigma := Finset.univ \ U
  refine ⟨fun F => rank (sigma ∪ F), ?_, ?_⟩
  · intro A B hA hB he
    have he' := hr (sigma ∪ A) (sigma ∪ B) hA.2 hB.2 he
    ext x
    have hh := congrArg (fun S : Finset V => x ∈ S) he'
    by_cases hx : x ∈ U
    · simpa [sigma,hx] using hh
    · simp [show x ∉ A from fun h => hx (hA.1 h), show x ∉ B from fun h => hx (hB.1 h)]
  · intro A B hA hB hab
    obtain ⟨C,hC,hCB,hcard,hsub⟩ := h _ _ hA.2 hB.2 hab
    have hsig : sigma ⊆ C := by
      intro x hx
      by_contra hn
      have hx' : x ∈ (sigma ∪ B) \ C := by simp [hx,hn]
      have hx'' := hsub hx'
      exact (Finset.mem_sdiff.mp hx'').2 (Finset.mem_union_left _ hx)
    let D := C ∩ U
    have hD : D ⊆ U := Finset.inter_subset_right
    have he : sigma ∪ D = C := by
      ext x
      simp only [D,Finset.mem_union,Finset.mem_inter]
      by_cases hx : x ∈ U
      · simp [sigma,hx]
      · have hh : x ∈ sigma := by simp [sigma,hx]
        simp [hh,hsig hh]
    have sdiff_eq (X Y : Finset V) (hX : X ⊆ U) (hY : Y ⊆ U) :
        (sigma ∪ X) \ (sigma ∪ Y) = X \ Y := by
      ext x
      by_cases hx : x ∈ U
      · simp [sigma,hx]
      · simp [sigma,hx,show x ∉ X from fun h => hx (hX h)]
    refine ⟨D,⟨hD,by change facets (sigma ∪ D); rwa [he]⟩,by change rank (sigma ∪ D) < rank (sigma ∪ B); rwa [he],?_,?_⟩
    · rw [← sdiff_eq B D hB.1 hD, he]
      exact hcard
    · rw [← sdiff_eq B D hB.1 hD, he, ← sdiff_eq B A hB.1 hA.1]
      exact hsub

theorem induced_link_shellable (G : V → V → Prop) (U : Finset V) (k : ℕ)
    (hs : ridgeShellable (facetOn G Finset.univ k)) :
    ridgeShellable (facetOn G U k) := by
  have hl := link_shellable (facetOn G Finset.univ k) U hs
  have he : (fun F => F ⊆ U ∧ facetOn G Finset.univ k ((Finset.univ \ U) ∪ F)) =
      facetOn G U k := by
    funext F
    apply propext
    constructor
    · exact fun h => (facet_link G U F k h.1).mp h.2
    · intro h
      exact ⟨h.1,(facet_link G U F k h.1).mpr h⟩
  rwa [he] at hl

theorem no_shell_two_blocks (facets : Finset V → Prop) (L R : Finset V)
    (hdis : Disjoint L R) (hcard : ∀ F, facets F → F.card = 2)
    (hclass : ∀ F, facets F → F ⊆ L ∨ F ⊆ R)
    (hL : ∃ F, facets F ∧ F ⊆ L) (hR : ∃ F, facets F ∧ F ⊆ R) :
    ¬ ridgeShellable facets := by
  classical
  rintro ⟨rank,hr,hs⟩
  let PL (n : ℕ) := ∃ F, facets F ∧ F ⊆ L ∧ rank F = n
  let PR (n : ℕ) := ∃ F, facets F ∧ F ⊆ R ∧ rank F = n
  have hPL : ∃ n, PL n := by
    obtain ⟨F,hf,hfl⟩ := hL
    exact ⟨rank F,F,hf,hfl,rfl⟩
  have hPR : ∃ n, PR n := by
    obtain ⟨F,hf,hfr⟩ := hR
    exact ⟨rank F,F,hf,hfr,rfl⟩
  obtain ⟨A,hA,hAL,ha⟩ := Nat.find_spec hPL
  obtain ⟨B,hB,hBR,hb⟩ := Nat.find_spec hPR
  have hab : A ≠ B := by
    intro he
    subst B
    have hh : A = ∅ := (Finset.disjoint_self_iff_empty A).mp (hdis.mono hAL hBR)
    have hc := hcard A hA
    simp [hh] at hc
  have hne : rank A ≠ rank B := fun h => hab (hr A B hA hB h)
  rcases lt_or_gt_of_ne hne with hlt | hgt
  · obtain ⟨C,hC,hCB,hBC,_⟩ := hs A B hA hB hlt
    rcases hclass C hC with hCL | hCR
    · have hd : Disjoint B C := (hdis.symm).mono hBR hCL
      rw [Finset.sdiff_eq_self_of_disjoint hd, hcard B hB] at hBC
      omega
    · have hmin := Nat.find_min' hPR (show PR (rank C) from ⟨C,hC,hCR,rfl⟩)
      omega
  · obtain ⟨C,hC,hCA,hAC,_⟩ := hs B A hB hA hgt
    rcases hclass C hC with hCL | hCR
    · have hmin := Nat.find_min' hPL (show PL (rank C) from ⟨C,hC,hCL,rfl⟩)
      omega
    · have hd : Disjoint A C := hdis.mono hAL hCR
      rw [Finset.sdiff_eq_self_of_disjoint hd, hcard A hA] at hAC
      omega

theorem connectedOn_map {W : Type*} [Fintype W] [DecidableEq W]
    (f : V ↪ W) (g : W → V) (hg : LeftInverse g f)
    (G : V → V → Prop) (H : W → W → Prop)
    (hGH : ∀ x y, H (f x) (f y) ↔ G x y)
    (S : Finset V) :
    connectedOn G S ↔ connectedOn H (S.map f) := by
  constructor
  · intro h a ha b hb
    obtain ⟨x,hx,rfl⟩ := Finset.mem_map.mp ha
    obtain ⟨y,hy,rfl⟩ := Finset.mem_map.mp hb
    apply Relation.ReflTransGen.lift f _ (h x hx y hy)
    intro u v huv
    exact ⟨Finset.mem_map.mpr ⟨u,huv.1,rfl⟩,
      Finset.mem_map.mpr ⟨v,huv.2.1,rfl⟩,(hGH u v).mpr huv.2.2⟩
  · intro h x hx y hy
    have r := h (f x) (Finset.mem_map.mpr ⟨x,hx,rfl⟩) (f y) (Finset.mem_map.mpr ⟨y,hy,rfl⟩)
    have rr := Relation.ReflTransGen.lift g (p:=stepRel G S) (by
      intro a b hab
      obtain ⟨u,hu,rfl⟩ := Finset.mem_map.mp hab.1
      obtain ⟨v,hv,rfl⟩ := Finset.mem_map.mp hab.2.1
      simpa [hg u,hg v] using (show stepRel G S u v from ⟨hu,hv,(hGH u v).mp hab.2.2⟩)) r
    simpa [hg x,hg y] using rr

theorem connect_from_root (G : V → V → Prop) (S : Finset V) (r : V)
    (hsym : Symmetric G) (h : ∀ v ∈ S, Relation.ReflTransGen (stepRel G S) r v) :
    connectedOn G S := by
  intro x hx y hy
  have hsym' : Symmetric (Relation.ReflTransGen (stepRel G S)) :=
    Relation.ReflTransGen.symmetric (fun a b hab => ⟨hab.2.1,hab.1,hsym hab.2.2⟩)
  exact (hsym' (h x hx)).trans (h y hy)

theorem rooted_certificate (G : V → V → Prop) (S : Finset V) (r : V)
    (hsym : Symmetric G) (par : V → V) (depth : V → ℕ)
    (h : ∀ v ∈ S, v ≠ r → par v ∈ S ∧ G (par v) v ∧ depth (par v) < depth v) :
    connectedOn G S := by
  apply connect_from_root G S r hsym
  intro v hv
  induction v using WellFounded.induction (measure depth).wf with
  | h v ih =>
    by_cases he : v = r
    · subst v; exact Relation.ReflTransGen.refl
    · obtain ⟨hp,ha,hd⟩ := h v hv he
      exact (ih (par v) hd hp).tail ⟨hp,hv,ha⟩

theorem isolated_disconnected (G : V → V → Prop) (S : Finset V) (x y : V)
    (hx : x ∈ S) (hy : y ∈ S) (hne : x ≠ y)
    (hiso : ∀ z ∈ S, ¬ G x z) : ¬ connectedOn G S := by
  intro hc
  have hh : ∀ z, ¬ stepRel G S x z := fun z h => hiso z h.2.1 h.2.2
  exact hne ((Relation.reflTransGen_iff_eq hh).mp (hc x hx y hy)).symm


section FiniteWitness

def coordAdj (a b c d : ℕ) : Prop :=
  (a=c ∧ (b+1=d ∨ d+1=b)) ∨ (b=d ∧ (a+1=c ∨ c+1=a))

instance (a b c d : ℕ) : Decidable (coordAdj a b c d) := by unfold coordAdj; infer_instance

def coreAdj (x y : Fin 12) : Prop :=
  coordAdj (x.val/4) (x.val%4) (y.val/4) (y.val%4)

instance (x y : Fin 12) : Decidable (coreAdj x y) := by unfold coreAdj; infer_instance

theorem coreAdj_symm : Symmetric coreAdj := by
  intro x y
  unfold coreAdj coordAdj
  omega

def special (a b : Fin 12) : Prop :=
  ({a,b} : Finset (Fin 12)) = {1,4} ∨ ({a,b} : Finset (Fin 12)) = {2,7} ∨
  ({a,b} : Finset (Fin 12)) = {4,9} ∨ ({a,b} : Finset (Fin 12)) = {7,10}

instance (a b : Fin 12) : Decidable (special a b) := by unfold special; infer_instance

def remain (a b : Fin 12) : Finset (Fin 12) := Finset.univ \ {a,b}

-- Four-bit digits are the independently generated BFS parent/depth labels.
def rootData : Array Nat := #[1,2,1,1,1,1,1,1,1,1,1,1,2,0,0,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0]
def parentData : Array Nat := #[130103989575936,130103994818560,130104845234176,130104794874112,130125464084736,130469060944128,133402490904832,182879742402816,130086809706752,129760392192256,123506919809280,6958687265024,130103994818560,130104848033280,130104848052224,130104848025088,0,186386179171840,186181199360768,182879795553792,130087668164096,129761250649600,123507778266624,6959545722368,130104845234176,130104848052224,130104844906496,130104844877824,130126319742976,186386179190784,186181196214272,182879792398336,130087665037312,129761247522816,123507775139840,6959542595584,130104794874112,130104848025088,130104844877824,130104794546432,130126269382912,130310951928064,186181196185856,182879742066944,130087614677248,129761197162752,123507724779776,6959492235520,130125464084736,0,130126319742976,130126269382912,130125464084736,130469060419840,133423965413632,182901216911616,130086809379072,129743211995392,123528394318080,6980161773824,130469060944128,186386179171840,186386179190784,130310951928064,130469060419840,130310146629888,133608647958784,183085899456768,130430405714176,129760390816000,123713076863232,7164844318976,133402490904832,186181199360768,186181196214272,186181196185856,133423965413632,133608647958784,133402490577152,186178243404032,133385310707968,135257916449024,123506885927168,10257188266240,182879742402816,182879795553792,182879792398336,182879742066944,182901216911616,183085899456768,186178243404032,182879742075136,182862562205952,182536144691456,360811864320,6957881630976,130086809706752,130087668164096,130087665037312,130087614677248,130086809379072,130430405714176,133385310707968,182862562205952,130086809379072,129743211995392,123489739612416,6941507068160,129760392192256,129761250649600,129761247522816,129761197162752,129743211995392,129760390816000,135257916449024,182536144691456,129743211995392,129760391864576,123163322097920,6615089553664,123506919809280,123507778266624,123507775139840,123507724779776,123528394318080,123713076863232,123506885927168,360811864320,123489739612416,123163322097920,123506919481600,361617170688,6958687265024,6959545722368,6959542595584,6959492235520,6980161773824,7164844318976,10257188266240,6957881630976,6941507068160,6615089553664,361617170688,6958686937344]
def depthData : Array Nat := #[73818442965248,55199475634176,73818442973184,73818442957056,73818442834176,73964471066880,73818409410816,73817637658880,73805558063360,73681004011776,70519908081920,3449698787584,55199475634176,92574851355648,92574851354624,92574851335168,0,92575419692544,92575337904128,92573777613824,92566261421056,92368692925440,88176804844544,4613921133568,73818442973184,92574851354624,92574851354640,92574851334160,92583441223696,92575419691024,92575337902096,92573777592336,92566261420048,92368692924432,88176804843536,4613921132560,73818442957056,92574851335168,92574851334160,92574851334672,92583441203728,92574849237520,92575337873936,92573777592848,92566261400080,92368692904464,88176804823568,4613921112592,73818442834176,0,92583441223696,92583441203728,92583441216016,92729468006928,92583390884368,92582367474192,92566261346832,92360102916624,88185394704912,4622510993936,73964471066880,92575419692544,92575419691024,92574849237520,92729468006928,92574849249808,92574798918160,92573775507984,92703698268688,92368690819600,88176802738704,4613919027728,73818409410816,92575337904128,92575337902096,92575337873936,92583390884368,92574798918160,92574801015312,92573727273488,92566211080720,94567665840656,88176754504208,4613870793232,73817637658880,92573777613824,92573777592336,92573777592848,92582367474192,92573775507984,92573727273488,92573777605136,92565187670544,92367619174928,214800871952,4612847383056,73805558063360,92566261421056,92566261420048,92566261400080,92566261346832,92703698268688,92566211080720,92565187670544,92566261412368,92360102982160,88168214901264,4605331190288,73681004011776,92368692925440,92368692924432,92368692904464,92360102916624,92368690819600,94567665840656,92367619174928,92360102982160,92368692916752,87970646405648,4407762694672,70519908081920,88176804844544,88176804843536,88176804823568,88185394704912,88176802738704,88176754504208,214800871952,88168214901264,87970646405648,88176804835856,215874613776,3449698787584,4613921133568,4613921132560,4613921112592,4622510993936,4613919027728,4613870793232,4612847383056,4605331190288,4407762694672,215874613776,4613921124880]
def root (a b : Fin 12) : Fin 12 := ⟨rootData[a.val*12+b.val]! % 12, Nat.mod_lt _ (by decide)⟩
def par (a b x : Fin 12) : Fin 12 :=
  ⟨(parentData[a.val*12+b.val]! / 16^x.val % 16) % 12, Nat.mod_lt _ (by decide)⟩
def depth (a b x : Fin 12) : ℕ := depthData[a.val*12+b.val]! / 16^x.val % 16

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem parent_cert : ∀ a b : Fin 12, a ≠ b → ¬ special a b →
    ∀ v : Fin 12, v ∈ remain a b → v ≠ root a b →
      par a b v ∈ remain a b ∧ coreAdj (par a b v) v ∧ depth a b (par a b v) < depth a b v := by
  decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem isolated_cert : ∀ a b : Fin 12, special a b →
    ∃ x y : Fin 12, x ∈ remain a b ∧ y ∈ remain a b ∧ x ≠ y ∧
      ∀ z : Fin 12, z ∈ remain a b → ¬ coreAdj x z := by
  decide

theorem core_cut_iff (a b : Fin 12) (hab : a ≠ b) :
    ¬ connectedOn coreAdj (remain a b) ↔ special a b := by
  constructor
  · intro hc
    by_contra hn
    exact hc (rooted_certificate coreAdj (remain a b) (root a b) coreAdj_symm
      (par a b) (depth a b) (parent_cert a b hab hn))
  · intro hs
    obtain ⟨x,y,hx,hy,hne,hi⟩ := isolated_cert a b hs
    exact isolated_disconnected coreAdj (remain a b) x y hx hy hne hi

abbrev FullV := Fin 3 × Fin 5

def fullAdj (x y : FullV) : Prop := coordAdj x.1.val x.2.val y.1.val y.2.val

def embedCore : Fin 12 ↪ FullV where
  toFun x := (⟨x.val / 4, by omega⟩, ⟨x.val % 4, by omega⟩)
  inj' := by
    intro x y h
    have h1 := congrArg (fun v : FullV => v.1.val) h
    have h2 := congrArg (fun v : FullV => v.2.val) h
    simp at h1 h2
    apply Fin.ext
    omega

def invCore (v : FullV) : Fin 12 := ⟨(v.1.val*4+v.2.val)%12, Nat.mod_lt _ (by decide)⟩

theorem invCore_left : LeftInverse invCore embedCore := by
  intro x
  apply Fin.ext
  change ((x.val / 4)*4+x.val%4)%12 = x.val
  omega

theorem coreAdj_exact (x y : Fin 12) : fullAdj (embedCore x) (embedCore y) ↔ coreAdj x y :=
  Iff.rfl

def U : Finset FullV := Finset.univ.map embedCore

def L : Finset FullV := ({1,4,9} : Finset (Fin 12)).map embedCore

def R : Finset FullV := ({2,7,10} : Finset (Fin 12)).map embedCore

theorem core_size : U.card = 12 := by simp [U]

theorem blocks_disjoint : Disjoint L R := by decide

theorem pair_facet_iff (a b : Fin 12) (hab : a ≠ b) :
    facetOn fullAdj U 10 ({embedCore a,embedCore b}) ↔ special a b := by
  have hmap : ({a,b} : Finset (Fin 12)).map embedCore = {embedCore a,embedCore b} := by simp
  rw [← hmap]
  unfold facetOn
  have hsub : ({a,b} : Finset (Fin 12)).map embedCore ⊆ U := by
    unfold U
    exact Finset.map_subset_map.mpr (Finset.subset_univ _)
  have hc : ({a,b} : Finset (Fin 12)).card = 2 := by simp [hab]
  have hcard : (({a,b} : Finset (Fin 12)).map embedCore).card + 10 = U.card := by
    rw [Finset.card_map, hc, core_size]
  simp only [hsub,hcard,true_and]
  have hremain : U \ ({a,b} : Finset (Fin 12)).map embedCore =
      (remain a b).map embedCore := by
    unfold U remain
    rw [Finset.map_sdiff]
  rw [hremain, ← connectedOn_map embedCore invCore invCore_left coreAdj fullAdj coreAdj_exact]
  exact core_cut_iff a b hab

theorem link_facet_card (F : Finset FullV) (hF : facetOn fullAdj U 10 F) : F.card = 2 := by
  have h := hF.2.1
  rw [core_size] at h
  omega

theorem link_facet_blocks (F : Finset FullV) (hF : facetOn fullAdj U 10 F) :
    F ⊆ L ∨ F ⊆ R := by
  obtain ⟨x,y,hxy,rfl⟩ := Finset.card_eq_two.mp (link_facet_card F hF)
  have hx := hF.1 (show x ∈ ({x,y} : Finset FullV) by simp)
  have hy := hF.1 (show y ∈ ({x,y} : Finset FullV) by simp)
  obtain ⟨a,ha,rfl⟩ := Finset.mem_map.mp hx
  obtain ⟨b,hb,rfl⟩ := Finset.mem_map.mp hy
  have hab : a ≠ b := fun h => hxy (congrArg embedCore h)
  have h := (pair_facet_iff a b hab).mp hF
  unfold special at h
  have he : ({embedCore a,embedCore b} : Finset FullV) =
      ({a,b} : Finset (Fin 12)).map embedCore := by simp
  rw [he]
  rcases h with h|h|h|h
  · left; rw [h]; decide
  · right; rw [h]; decide
  · left; rw [h]; decide
  · right; rw [h]; decide

theorem link_has_left : ∃ F, facetOn fullAdj U 10 F ∧ F ⊆ L := by
  refine ⟨{embedCore 1,embedCore 4}, (pair_facet_iff 1 4 (by decide)).mpr (by decide), by decide⟩

theorem link_has_right : ∃ F, facetOn fullAdj U 10 F ∧ F ⊆ R := by
  refine ⟨{embedCore 2,embedCore 7}, (pair_facet_iff 2 7 (by decide)).mpr (by decide), by decide⟩

theorem link_not_shellable : ¬ ridgeShellable (facetOn fullAdj U 10) :=
  no_shell_two_blocks _ L R blocks_disjoint link_facet_card link_facet_blocks link_has_left link_has_right

theorem grid_3x5_k10_not_shellable :
    ¬ ridgeShellable (facetOn fullAdj Finset.univ 10) := by
  intro h
  exact link_not_shellable (induced_link_shellable fullAdj U 10 h)

theorem induced_3x4_not_shellable {W : Type*} [Fintype W] [DecidableEq W]
    (f : Fin 12 ↪ W) (g : W → Fin 12) (hg : LeftInverse g f)
    (H : W → W → Prop) (hGH : ∀ x y, H (f x) (f y) ↔ coreAdj x y) :
    ¬ ridgeShellable (facetOn H Finset.univ 10) := by
  classical
  intro hs
  let U' : Finset W := Finset.univ.map f
  let L' : Finset W := ({1,4,9} : Finset (Fin 12)).map f
  let R' : Finset W := ({2,7,10} : Finset (Fin 12)).map f
  have hc : U'.card = 12 := by simp [U']
  have hcard (F : Finset W) (hF : facetOn H U' 10 F) : F.card = 2 := by
    have h := hF.2.1
    rw [hc] at h
    omega
  have pair_iff (a b : Fin 12) (hab : a ≠ b) :
      facetOn H U' 10 ({f a, f b}) ↔ special a b := by
    have hmap : ({a,b} : Finset (Fin 12)).map f = {f a,f b} := by simp
    rw [← hmap]
    unfold facetOn
    have hsub : ({a,b} : Finset (Fin 12)).map f ⊆ U' :=
      Finset.map_subset_map.mpr (Finset.subset_univ _)
    have hcc : ({a,b} : Finset (Fin 12)).card = 2 := by simp [hab]
    have he : (({a,b} : Finset (Fin 12)).map f).card + 10 = U'.card := by
      rw [Finset.card_map,hcc,hc]
    simp only [hsub,he,true_and]
    have hremain : U' \ ({a,b} : Finset (Fin 12)).map f = (remain a b).map f := by
      unfold U' remain
      rw [Finset.map_sdiff]
    rw [hremain, ← connectedOn_map f g hg coreAdj H hGH]
    exact core_cut_iff a b hab
  have hlr : Disjoint L' R' := by
    apply Finset.disjoint_left.mpr
    intro x hx hy
    obtain ⟨a,ha,he⟩ := Finset.mem_map.mp hx
    obtain ⟨b,hb,he'⟩ := Finset.mem_map.mp hy
    have hab : a=b := f.injective (he.trans he'.symm)
    subst b
    exact Finset.disjoint_left.mp (show Disjoint ({1,4,9} : Finset (Fin 12)) {2,7,10} by decide) ha hb
  have hclass (F : Finset W) (hF : facetOn H U' 10 F) : F ⊆ L' ∨ F ⊆ R' := by
    obtain ⟨x,y,hxy,rfl⟩ := Finset.card_eq_two.mp (hcard F hF)
    obtain ⟨a,ha,rfl⟩ := Finset.mem_map.mp (hF.1 (show x ∈ ({x,y} : Finset W) by simp))
    obtain ⟨b,hb,rfl⟩ := Finset.mem_map.mp (hF.1 (show y ∈ ({f a,y} : Finset W) by simp))
    have hab : a ≠ b := fun h => hxy (congrArg f h)
    have hp := (pair_iff a b hab).mp hF
    unfold special at hp
    have he : ({f a,f b} : Finset W) = ({a,b} : Finset (Fin 12)).map f := by simp
    rw [he]
    rcases hp with hp|hp|hp|hp
    · left; rw [hp]; exact Finset.map_subset_map.mpr (by decide)
    · right; rw [hp]; exact Finset.map_subset_map.mpr (by decide)
    · left; rw [hp]; exact Finset.map_subset_map.mpr (by decide)
    · right; rw [hp]; exact Finset.map_subset_map.mpr (by decide)
  have hL : ∃ F, facetOn H U' 10 F ∧ F ⊆ L' := by
    refine ⟨{f 1,f 4}, (pair_iff 1 4 (by decide)).mpr (by decide), ?_⟩
    have he : ({f 1,f 4} : Finset W) = ({1,4} : Finset (Fin 12)).map f := by simp
    rw [he]
    exact Finset.map_subset_map.mpr (by decide)
  have hR : ∃ F, facetOn H U' 10 F ∧ F ⊆ R' := by
    refine ⟨{f 2,f 7}, (pair_iff 2 7 (by decide)).mpr (by decide), ?_⟩
    have he : ({f 2,f 7} : Finset W) = ({2,7} : Finset (Fin 12)).map f := by simp
    rw [he]
    exact Finset.map_subset_map.mpr (by decide)
  exact (no_shell_two_blocks _ L' R' hlr hcard hclass hL hR)
    (induced_link_shellable H U' 10 hs)

def gridAdj (m n : ℕ) (x y : Fin m × Fin n) : Prop :=
  coordAdj x.1.val x.2.val y.1.val y.2.val

theorem grid_at_least_3x4_k10_not_shellable (m n : ℕ) (hm : 3 ≤ m) (hn : 4 ≤ n) :
    ¬ ridgeShellable (facetOn (gridAdj m n) Finset.univ 10) := by
  let f : Fin 12 ↪ (Fin m × Fin n) := {
    toFun := fun x => (⟨x.val/4, by omega⟩,⟨x.val%4, by omega⟩)
    inj' := by
      intro x y h
      have h1 := congrArg (fun v : Fin m × Fin n => v.1.val) h
      have h2 := congrArg (fun v : Fin m × Fin n => v.2.val) h
      simp at h1 h2
      apply Fin.ext
      omega }
  let g : Fin m × Fin n → Fin 12 := fun v => ⟨(v.1.val*4+v.2.val)%12,Nat.mod_lt _ (by decide)⟩
  have hg : LeftInverse g f := by
    intro x
    apply Fin.ext
    change ((x.val/4)*4+x.val%4)%12 = x.val
    omega
  exact induced_3x4_not_shellable f g hg _ (fun x y => Iff.rfl)

end FiniteWitness

#print axioms GridCut.induced_3x4_not_shellable
#print axioms GridCut.grid_at_least_3x4_k10_not_shellable
#print axioms GridCut.invCore_left
#print axioms GridCut.coreAdj_exact
#print axioms GridCut.core_size
#print axioms GridCut.blocks_disjoint
#print axioms GridCut.pair_facet_iff
#print axioms GridCut.link_facet_card
#print axioms GridCut.link_facet_blocks
#print axioms GridCut.link_has_left
#print axioms GridCut.link_has_right
#print axioms GridCut.link_not_shellable
#print axioms GridCut.grid_3x5_k10_not_shellable
#print axioms GridCut.parent_cert
#print axioms GridCut.isolated_cert
#print axioms GridCut.core_cut_iff
#print axioms GridCut.connectedOn_map
#print axioms GridCut.connect_from_root
#print axioms GridCut.rooted_certificate
#print axioms GridCut.isolated_disconnected
#print axioms GridCut.no_shell_two_blocks
#print axioms GridCut.facet_link
#print axioms GridCut.link_shellable
#print axioms GridCut.induced_link_shellable
end GridCut
