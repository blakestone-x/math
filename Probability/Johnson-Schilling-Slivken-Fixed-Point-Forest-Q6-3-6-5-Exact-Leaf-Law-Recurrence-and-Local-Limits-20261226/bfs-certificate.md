# Exact finite certificate: JSS Claim 3.7 needs an order-separation hypothesis
Supplement to corrected fixed-point-forest probability program; not a separate new problem count. Source Johnson–Schilling–Slivken arXiv1605.09777 Theorem3.6 proof printed p14, Claim3.7. Literal deterministic claim compares actual finite radius-r ball to the unshifted abstract construction under only exclusion of initial small-index separated points. For n=20, r=5, take π=(18,20,17,19,16,15,...,1). No initial offset in −4,...,4 lies in positions 1,...,5: those values are 18,20,17,19,16 and each differs from its position by >4. Yet radius shell counts differ:
actual:    (1,1,2,2,4,4)
abstract:  (1,1,2,2,4,5).
These are unlabelled rooted graph ball counts, so no isomorphism. Mechanism: in three actual parent moves 18,20,17, card18 shifts from position18 to17 then16, ending separation2. Symbolic unshifted mark18 remains separation1 because new ancestor value17 compares to symbolic18 rather than shifted17. After side child bump20 the actual permutation (20,19,16,15,...,3,18,17,2,1) is a derangement, while abstract mark18 has become separation0. Central atoms are far from these marks, so their level changes agree. This is a gap in the deterministic intermediate Claim3.7, not a refutation of uniform probabilistic Theorem3.6, which is repaired by high-probability separation of all diffuse scaled inputs. Source's original joint Poisson input theorem gives exactly this separation. For fixed reversed Mallows, retain exact integer-coordinate shifts instead.

Independent exact replay, JavaScript, no dependencies:
```js
const n=20,r=5,p=[18,20,17,19,...Array.from({length:16},(_,i)=>16-i)];
const actual=Array(r+1).fill(0),abstract=Array(r+1).fill(0);
if(new Set(p).size!==n || p.length!==n ||
   p.some((v,i)=>i<r&&Math.abs(v-(i+1))<r)) throw Error("hypothesis");
function aDesc(word,d,skip=null){
  actual[d]++;if(d===r)return;
  for(let i=1;i<n;i++)if(word[i]===i+1&&i+1!==skip){
    const w=word.slice(),x=w.splice(i,1)[0];w.unshift(x);
    aDesc(w,d+1);
  }
}
let w=p.slice();
for(let d=0;d<=r;d++){
  const skip=d===0?null:p[d-1];
  aDesc(w,d,skip);
  if(d<r){const x=w.shift();w.splice(x-1,0,x)}
}
function bDesc(atoms,d,skip=null){
  abstract[d]++;if(d===r)return;
  for(const {x,k} of atoms)if(k===0&&x!==skip){
    const next=atoms.filter(v=>v.x!==x).map(v=>({x:v.x,k:v.k-(v.x<x)}));
    bDesc(next,d+1);
  }
}
let atoms=p.map((v,i)=>({x:i+1,k:v-(i+1)})).filter(v=>Math.abs(v.k)<=r-1);
for(let d=0;d<=r;d++){
  const skip=d===0?null:p[d-1];
  bDesc(atoms,d,skip);
  if(d<r){
    const x=p[d];
    atoms=atoms.filter(v=>v.x!==x).map(v=>({x:v.x,k:v.k+(v.x<x)}));
    atoms.push({x,k:0});
  }
}
if(actual.join()!=="1,1,2,2,4,4" || abstract.join()!=="1,1,2,2,4,5")
  throw Error("shells");
console.log({actual,abstract});
```
Why exact: every radius-r vertex lies at unique closest ancestor at depth d on parent's ray, then descends through a child other than the previous ancestor's child, followed by arbitrary descendants for remaining r−d steps. Both routines enumerate this disjoint decomposition. The actual parent and child moves are exactly the finite sorting algorithm, and skip is the value moved from first position at previous parent move. The abstract routine uses exact source level-only forward/backward formulas, omits the previously constructed child, and initial levels needed for φ_r are exactly −r+1,...,r−1. No floating-point estimates; finite integer state operations. No accepted erratum claim.