import Mathlib.Data.List.Basic
import Mathlib.Data.Nat.ModEq
import Mathlib.Tactic
namespace Counter

def bit (b : Bool) : ℕ := if b then 1 else 0

def value : List Bool→ℕ
  | [] => 0
  | b::bs => bit b+2*value bs

def valueCells (bs : List (Bool×Bool)) : ℕ := value (bs.map Prod.fst)

def increment : Bool→List Bool→List Bool
  | _,[] => []
  | c,b::bs => (b != c)::increment (b && c) bs

def carryEncode : Bool→List Bool→List (Bool×Bool)
  | _,[] => []
  | c,b::bs => (b,c)::carryEncode (b && c) bs

theorem bit_bound (b : Bool) : bit b≤1 := by cases b <;> decide

theorem value_bound (bs : List Bool) : value bs<2^bs.length := by
  induction bs with
  | nil => decide
  | cons b bs ih =>
    simp only [value,List.length_cons,pow_succ]
    have hb := bit_bound b
    omega

theorem increment_length (c : Bool) (bs : List Bool) :
    (increment c bs).length=bs.length := by
  induction bs generalizing c with
  | nil => rfl
  | cons b bs ih => simp [increment,ih]

theorem carry_length (c : Bool) (bs : List Bool) :
    (carryEncode c bs).length=bs.length := by
  induction bs generalizing c with
  | nil => rfl
  | cons b bs ih => simp [carryEncode,ih]

theorem carry_bits (c : Bool) (bs : List Bool) :
    (carryEncode c bs).map Prod.fst=bs := by
  induction bs generalizing c with
  | nil => rfl
  | cons b bs ih => simp [carryEncode,ih]

theorem bit_carry (b c : Bool) :
    bit (b != c)+2*bit (b && c)=bit b+bit c := by
  cases b <;> cases c <;> decide

/- Exact integer increment modulo 2^n, obtained from the actual
   ripple carry recursion on arbitrary least-significant-first bits. -/
theorem increment_mod (c : Bool) (bs : List Bool) :
    value (increment c bs)=(value bs+bit c)%2^bs.length := by
  induction bs generalizing c with
  | nil => cases c <;> decide
  | cons b bs ih =>
    simp only [increment,value,List.length_cons,pow_succ,ih]
    have hc := bit_carry b c
    have hb := bit_bound (b != c)
    have hp : 0<2^bs.length := by positivity
    let Q := 2^bs.length
    let z := value bs+bit (b && c)
    have hmod : z%Q<Q := Nat.mod_lt _ hp
    have hEq : bit b+2*value bs+bit c=bit (b != c)+2*z := by dsimp [z]; omega
    rw [hEq]
    rw [show Q*2=2*Q by omega]
    have he : bit (b != c)+2*z =
        (bit (b != c)+2*(z%Q))+(2*Q)*(z/Q) := by
      have h := Nat.mod_add_div z Q
      nlinarith
    rw [he,Nat.add_mul_mod_self_left]
    exact Nat.mod_eq_of_lt (by omega) |>.symm

theorem zeros_value (n : ℕ) : value (List.replicate n false)=0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [List.replicate_succ,value,bit,ih]

theorem ones_value (n : ℕ) : value (List.replicate n true)+1=2^n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [List.replicate_succ,value,bit,if_true,pow_succ]
    omega

theorem value_eq_ones (bs : List Bool) (h : value bs+1=2^bs.length) :
    bs=List.replicate bs.length true := by
  induction bs with
  | nil => rfl
  | cons b bs ih =>
    simp only [value,List.length_cons,pow_succ] at h
    have hb := value_bound bs
    cases b
    · simp [bit] at h
      omega
    · have ht : value bs+1=2^bs.length := by simp [bit] at h; omega
      simp only [List.length_cons,List.replicate_succ]
      rw [←ih ht]

/- Literal local carry consistency, including initial carry and
   adjacent carry b*c; and literal paired block-bit transition. -/
def CarryOK : Bool→List (Bool×Bool)→Prop
  | _,[] => True
  | c,(b,d)::ws => d=c ∧ CarryOK (b && c) ws

def NextBits : List (Bool×Bool)→List (Bool×Bool)→Prop
  | [],[] => True
  | (b,c)::bs,(b',_c')::bs' => b'=(b != c) ∧ NextBits bs bs'
  | _,_ => False

theorem carry_iff (c : Bool) (ws : List (Bool×Bool)) :
    CarryOK c ws ↔ ws=carryEncode c (ws.map Prod.fst) := by
  induction ws generalizing c with
  | nil => simp [CarryOK,carryEncode]
  | cons p ps ih =>
    rcases p with ⟨b,d⟩
    simp [CarryOK,carryEncode,ih,Prod.mk.injEq,eq_comm]

theorem next_iff (xs ys : List (Bool×Bool)) :
    NextBits xs ys ↔ ys.map Prod.fst =
      (xs.map (fun p => p.1 != p.2)) := by
  induction xs generalizing ys with
  | nil => cases ys <;> simp [NextBits]
  | cons p ps ih =>
    rcases p with ⟨b,c⟩
    cases ys with
    | nil => simp [NextBits]
    | cons p' ps' =>
      rcases p' with ⟨b',c'⟩
      simp [NextBits,ih]

theorem encoded_increment (c : Bool) (bs : List Bool) :
    (carryEncode c bs).map (fun p => p.1 != p.2)=increment c bs := by
  induction bs generalizing c with
  | nil => rfl
  | cons b bs ih => simp [carryEncode,increment,ih]

theorem next_value (xs ys : List (Bool×Bool)) (hc : CarryOK true xs)
    (hn : NextBits xs ys) :
    valueCells ys=(valueCells xs+1)%2^xs.length := by
  have he := (carry_iff true xs).1 hc
  have hbits := (next_iff xs ys).1 hn
  conv at hbits => rhs; rw [he,encoded_increment]
  unfold valueCells
  rw [hbits,increment_mod]
  simp [bit]


abbrev Block := List (Bool×Bool)

def BlockOK (n : ℕ) (b : Block) : Prop :=
    b.length=n ∧ CarryOK true b

def Consecutive (bs : List Block) : Prop :=
    ∀j : ℕ,∀hj : j+1<bs.length,NextBits
      (bs[j]'(by omega)) (bs[j+1]'hj)

structure ValidCounter (n : ℕ) (bs : List Block) : Prop where
  nonempty : 0<bs.length
  blocks : ∀b∈bs,BlockOK n b
  initial : bs[0]'nonempty=carryEncode true (List.replicate n false)
  final : bs[bs.length-1]'(by omega)=carryEncode true (List.replicate n true)
  consecutive : Consecutive bs

theorem indexed_value (n : ℕ) (bs : List Block) (h : ValidCounter n bs)
    (j : ℕ) (hj : j<bs.length) : valueCells (bs[j]'hj)=j%2^n := by
  induction j with
  | zero =>
    rw [h.initial]
    simp [valueCells,carry_bits,zeros_value]
  | succ j ih =>
    have hj' : j<bs.length := by omega
    have hb := h.blocks bs[j] (List.getElem_mem hj')
    have hn := h.consecutive j hj
    have he := next_value bs[j] bs[j+1] hb.2 hn
    rw [hb.1,ih hj'] at he
    simpa using he

theorem counter_block_lower (n : ℕ) (bs : List Block) (h : ValidCounter n bs) :
    2^n≤bs.length := by
  have hj : bs.length-1<bs.length := by have := h.nonempty; omega
  have he := indexed_value n bs h (bs.length-1) hj
  rw [h.final] at he
  simp only [valueCells,carry_bits] at he
  have hones := ones_value n
  have hmod := Nat.mod_le (bs.length-1) (2^n)
  omega

def iterBits (n : ℕ) : ℕ→List Bool
  | 0 => List.replicate n false
  | j+1 => increment true (iterBits n j)

theorem iter_length (n j : ℕ) : (iterBits n j).length=n := by
  induction j with
  | zero => simp [iterBits]
  | succ j ih => simpa [iterBits,increment_length] using ih

theorem iter_value (n j : ℕ) : value (iterBits n j)=j%2^n := by
  induction j with
  | zero => simp [iterBits,zeros_value]
  | succ j ih =>
    rw [iterBits,increment_mod,iter_length,ih]
    simp [bit]

theorem iter_final (n : ℕ) : iterBits n (2^n-1)=List.replicate n true := by
  have hp : 0<2^n := by positivity
  have hl := iter_length n (2^n-1)
  have hv := iter_value n (2^n-1)
  rw [Nat.mod_eq_of_lt (show 2^n-1<2^n by omega)] at hv
  have h : value (iterBits n (2^n-1))+1=2^(iterBits n (2^n-1)).length := by
    rw [hl,hv]
    omega
  exact (value_eq_ones _ h).trans (by rw [hl])

def traceBlocks (n : ℕ) : List Block :=
    List.ofFn (fun j : Fin (2^n) => carryEncode true (iterBits n j.val))

theorem trace_length (n : ℕ) : (traceBlocks n).length=2^n := by simp [traceBlocks]

theorem trace_get (n j : ℕ) (hj : j<(traceBlocks n).length) :
    (traceBlocks n)[j]'hj=carryEncode true (iterBits n j) := by
  simp [traceBlocks]

theorem trace_valid (n : ℕ) : ValidCounter n (traceBlocks n) := by
  have hpos : 0<2^n := by positivity
  refine ⟨by rw [trace_length]; exact hpos,?_,?_,?_,?_⟩
  · intro b hb
    obtain ⟨j,hj,he⟩ := List.mem_iff_getElem.mp hb
    rw [←he,trace_get]
    refine ⟨by rw [carry_length,iter_length],?_⟩
    apply (carry_iff true _).2
    rw [carry_bits]
  · rw [trace_get]
    rfl
  · rw [trace_get,trace_length,iter_final]
  · unfold Consecutive
    intro j hj
    rw [trace_get,trace_get]
    apply (next_iff _ _).2
    rw [carry_bits,encoded_increment]
    rfl

inductive Symbol where
  | sep
  | cell (b c : Bool)
  deriving DecidableEq

def blockSymbols (b : Block) : List Symbol := b.map (fun p => .cell p.1 p.2)

def frame : List Block→List Symbol
  | [] => [.sep]
  | b::bs => .sep::(blockSymbols b++frame bs)

theorem frame_length (n : ℕ) (bs : List Block) (h : ∀b∈bs,b.length=n) :
    (frame bs).length=1+(n+1)*bs.length := by
  induction bs with
  | nil => simp [frame]
  | cons b bs ih =>
    simp only [frame,List.length_cons,List.length_append,blockSymbols,List.length_map]
    rw [h b List.mem_cons_self,ih (fun c hc => h c (List.mem_cons_of_mem b hc)),Nat.mul_add]
    omega

/- Literal five-symbol to binary length-seven synchronizing code, as
   in the source. Alignment and DFA construction are separate proofs. -/
def code7 : Symbol→List Bool
  | .sep => [true,true,false,false,false,false,false]
  | .cell false false => [true,true,false,false,false,true,false]
  | .cell false true => [true,true,false,false,true,false,false]
  | .cell true false => [true,true,false,true,false,false,false]
  | .cell true true => [true,true,false,true,false,true,false]

theorem code_length (s : Symbol) : (code7 s).length=7 := by
  cases s
  · rfl
  · rename_i b c
    cases b <;> cases c <;> rfl

def binaryWord (bs : List Block) : List Bool := (frame bs).flatMap code7

theorem binary_encode_length (ss : List Symbol) :
    (ss.flatMap code7).length=7*ss.length := by
  induction ss with
  | nil => rfl
  | cons s ss ih =>
    simp only [List.flatMap_cons,List.length_append,code_length,ih,List.length_cons,Nat.mul_add]
    omega

theorem binary_word_length (n : ℕ) (bs : List Block) (h : ValidCounter n bs) :
    (binaryWord bs).length=7*(1+(n+1)*bs.length) := by
  rw [binaryWord,binary_encode_length,frame_length n bs (fun b hb => (h.blocks b hb).1)]

theorem exact_minimum_counter_length (n : ℕ) :
    (∃bs : List Block,ValidCounter n bs ∧ (binaryWord bs).length=7*(1+(n+1)*2^n)) ∧
    (∀bs : List Block,ValidCounter n bs → 7*(1+(n+1)*2^n)≤(binaryWord bs).length) := by
  constructor
  · refine ⟨traceBlocks n,trace_valid n,?_⟩
    rw [binary_word_length n _ (trace_valid n),trace_length]
  · intro bs h
    rw [binary_word_length n bs h]
    exact Nat.mul_le_mul_left 7 (Nat.add_le_add_left (Nat.mul_le_mul_left (n+1) (counter_block_lower n bs h)) 1)


/- Exact position of a cell in the actual framed word. This justifies
   distance n+1 comparing the same bit in consecutive blocks. -/
theorem frame_cell_at (n : ℕ) (bs : List Block)
    (h : ∀b∈bs,b.length=n) (t i : ℕ) (ht : t<bs.length) (hi : i<n) :
    (frame bs)[t*(n+1)+1+i]? =
      (bs[t]'ht)[i]?.map (fun p => Symbol.cell p.1 p.2) := by
  induction bs generalizing t with
  | nil => simp at ht
  | cons b bs ih =>
    have hb := h b List.mem_cons_self
    have hbs := fun c hc => h c (List.mem_cons_of_mem b hc)
    have hlen : (blockSymbols b).length=n := by simp [blockSymbols,hb]
    cases t with
    | zero =>
      rw [show 0*(n+1)+1+i=i+1 by omega,frame,List.getElem?_cons_succ,
        List.getElem?_append_left (by omega : i<(blockSymbols b).length)]
      simp [blockSymbols]
    | succ t =>
      have ht' : t<bs.length := by simpa using ht
      rw [show (t+1)*(n+1)+1+i=((t+1)*(n+1)+i)+1 by ring,
        frame,List.getElem?_cons_succ,
        List.getElem?_append_right (show (blockSymbols b).length≤(t+1)*(n+1)+i by
          rw [hlen,Nat.add_mul]; omega)]
      have he : (t+1)*(n+1)+i-(blockSymbols b).length=t*(n+1)+1+i := by
        rw [hlen,Nat.add_mul]; omega
      rw [he]
      exact ih hbs t ht'

theorem same_index_offset (n t u i j : ℕ) (hi : i<n) (hj : j<n)
    (he : t*(n+1)+1+i+(n+1)=u*(n+1)+1+j) :
    u=t+1 ∧ j=i := by
  have he' : (n+1)*(t+1)+(i+1)=(n+1)*u+(j+1) := by
    calc
      _ = t*(n+1)+1+i+(n+1) := by ring
      _ = _ := he
      _ = _ := by ring
  have hm := congrArg (fun z => z%(n+1)) he'
  dsimp only at hm
  rw [Nat.mul_add_mod,Nat.mul_add_mod,Nat.mod_eq_of_lt (show i+1<n+1 by omega),
    Nat.mod_eq_of_lt (show j+1<n+1 by omega)] at hm
  have hd := congrArg (fun z => z/(n+1)) he'
  dsimp only at hd
  rw [Nat.mul_add_div (by omega : 0<n+1),Nat.mul_add_div (by omega : 0<n+1),
    Nat.div_eq_of_lt (show i+1<n+1 by omega),Nat.div_eq_of_lt (show j+1<n+1 by omega)] at hd
  omega

def delimiterAt (w : List Bool) (i : ℕ) : Bool :=
    (w[i]? == some true) && (w[i+1]? == some true)

theorem code_unique_delimiter (s : Symbol) :
    ∀i : Fin 7,delimiterAt (code7 s) i.val=true ↔ i.val=0 := by
  cases s with
  | sep => decide
  | cell b c => cases b <;> cases c <;> decide

theorem code_end_zero (s : Symbol) : (code7 s)[6]?=some false := by
  cases s with
  | sep => rfl
  | cell b c => cases b <;> cases c <;> rfl

theorem code_pair_delimiters (s t : Symbol) :
    ∀i : Fin 14,delimiterAt (code7 s++code7 t) i.val=true ↔ i.val=0 ∨ i.val=7 := by
  cases s <;> cases t
  · decide
  · rename_i b c; cases b <;> cases c <;> decide
  · rename_i b c; cases b <;> cases c <;> decide
  · rename_i b c b' c'
    cases b <;> cases c <;> cases b' <;> cases c' <;> decide

theorem code_injective : Function.Injective code7 := by
  intro s t
  cases s <;> cases t
  · decide
  · rename_i b c; cases b <;> cases c <;> decide
  · rename_i b c; cases b <;> cases c <;> decide
  · rename_i b c b' c'
    cases b <;> cases c <;> cases b' <;> cases c' <;> decide

end Counter

#print axioms Counter.bit_bound
#print axioms Counter.value_bound
#print axioms Counter.increment_length
#print axioms Counter.carry_length
#print axioms Counter.carry_bits
#print axioms Counter.bit_carry
#print axioms Counter.increment_mod
#print axioms Counter.zeros_value
#print axioms Counter.ones_value
#print axioms Counter.value_eq_ones
#print axioms Counter.carry_iff
#print axioms Counter.next_iff
#print axioms Counter.encoded_increment
#print axioms Counter.next_value
#print axioms Counter.indexed_value
#print axioms Counter.counter_block_lower
#print axioms Counter.iter_length
#print axioms Counter.iter_value
#print axioms Counter.iter_final
#print axioms Counter.trace_length
#print axioms Counter.trace_get
#print axioms Counter.trace_valid
#print axioms Counter.frame_length
#print axioms Counter.code_length
#print axioms Counter.binary_encode_length
#print axioms Counter.binary_word_length
#print axioms Counter.exact_minimum_counter_length
#print axioms Counter.frame_cell_at
#print axioms Counter.same_index_offset
#print axioms Counter.code_unique_delimiter
#print axioms Counter.code_end_zero
#print axioms Counter.code_pair_delimiters
#print axioms Counter.code_injective

