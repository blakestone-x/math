# Exact diagnostic for the separated-bin Jacobi–Trudi construction

Six small analogues were checked by a generic permitted-entry enumeration of the determinant. The verifier constructs the exact row offsets and index multiset from the manuscript, constructs all candidate edges (row, column, homogeneous-function index), and enumerates bijections using residual target multiplicities and ordinary row/column branching. It does **not** assume a cycle structure. It independently enumerates ordered bin allocations directly from numerical items. Inversion parity is computed from each complete permutation, independently of the proposed sign formula. All six checks passed.

| B | m | n | items | positive terms | negative terms | independent allocations | recursive nodes |
|---:|---:|---:|---|---:|---:|---:|---:|
|15|1|16|4,5,6|0|6|6|41|
|15|2|47|4,4,5,5,6,6|36|0|36|252|
|16|2|50|5,5,5,5,5,7|0|0|0|26|
|18|2|56|5,5,6,6,7,7|36|0|36|261|
|18|2|56|5,5,5,6,7,8|36|0|36|286|
|13|2|41|4,4,5,4,4,5|9|0|9|84|

The cases include repeated item values, a no-solution case, and positive and negative determinant signs. These are deliberately small analogues rather than the larger numbers in the type-offset N3DM conversion. The full hardness result is proved algebraically, not inferred from diagnostics.

## Reproduction (plain JavaScript, exact integer counts)

```javascript
const cases=[[15,[4,5,6]],[15,[4,4,5,5,6,6]],[16,[5,5,5,5,5,7]],[18,[5,5,6,6,7,7]],[18,[5,5,5,6,7,8]],[13,[4,4,5,4,4,5]]];
function test(B,items){
 const m=items.length/3,n=m*(2*B+1)-B,C=n+B+1,ps=[],gs=[];
 for(let j=1;j<=n;j++){if((j-1)%(2*B+1)<=B)ps.push(j);else gs.push(j)}
 let d=gs.length,r=ps.length,b=[...gs.map((_,i)=>C+B+2*n+(d-i-1)*(n+1)),...ps.map(p=>C-p)];
 let mu=[...gs.map((g,i)=>b[i]+g),...items.map(a=>C+a),...Array(m).fill(C-B),...Array(r-4*m).fill(C)];
 const target=new Map;for(let x of mu)target.set(x,(target.get(x)||0)+1);
 const edges=b.flatMap((bi,i)=>Array.from({length:n},(_,j)=>({i,j,t:bi+j+1})).filter(e=>target.has(e.t)));
 let R=Array(n).fill(false),S=Array(n).fill(false),perm=Array(n),pos=0n,neg=0n,nodes=0;
 function go(k){nodes++;if(k===n){let sign=0;for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)if(perm[i]>perm[j])sign^=1;if(sign)neg++;else pos++;return;}
  let av=edges.filter(e=>!R[e.i]&&!S[e.j]&&target.get(e.t)>0);
  let best=null;
  for(let i=0;i<n;i++)if(!R[i]){let a=av.filter(e=>e.i===i);if(!a.length)return;if(best===null||a.length<best.length)best=a;}
  for(let j=0;j<n;j++)if(!S[j]){let a=av.filter(e=>e.j===j);if(!a.length)return;if(best===null||a.length<best.length)best=a;}
  for(let [t,c]of target)if(c>0){let a=av.filter(e=>e.t===t);if(a.length<c)return;if(a.length===c){best=[a[0]];break}}
  for(let e of best){R[e.i]=S[e.j]=true;perm[e.i]=e.j;target.set(e.t,target.get(e.t)-1);go(k+1);target.set(e.t,target.get(e.t)+1);R[e.i]=S[e.j]=false;}
 }
 go(0);
 const cnt=new Map;for(let a of items)cnt.set(a,(cnt.get(a)||0)+1);let words=0n;
 function alloc(k,s){if(k===items.length){if(s===0)words++;return}for(let [a,c]of cnt)if(c&&s+a<=B){let sum=s+a;if(k%3===2&&sum!==B)continue;if(k%3!==2&&sum===B)continue;cnt.set(a,c-1);alloc(k+1,k%3===2?0:sum);cnt.set(a,c)}}
 alloc(0,0);
 let row0=[...gs,...ps],sgn=m%2;for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)if(row0[i]>row0[j])sgn^=1;
 if(pos+neg!==words||(sgn?pos:neg)!==0n)throw Error("failure");
 return {B,m,n,items,pos:String(pos),neg:String(neg),independentOrderedBins:String(words),nodes,sgn};
}
console.log(cases.map(([B,it])=>test(B,it)));
```
