# Exact independent diagnostics for the full inverse Kostka reduction

Generic determinant permitted-entry enumeration (no assumption of block independence) verified seven signed unit permanent inputs. The target multiset, all allowed row-column entries, parity via inversion count and original permanent are computed independently. The formula passed even in cases with positive/negative cancellation.

| Matrix | Determinant dimension | Positive terms | Negative terms | Original permanent | Sign factor |
|---|---:|---:|---:|---:|---:|
| [1] | 19 | 1 | 0 | 1 | +1 |
| [-1] | 4 | 0 | 1 | -1 | +1 |
| [1,1;1,1] | 244 | 2 | 0 | 2 | +1 |
| [1,1;1,-1] | 181 | 1 | 1 | 0 | +1 |
| [-1,0;0,1] | 52 | 0 | 1 | -1 | +1 |
| [-1,-1;-1,-1] | 58 | 2 | 0 | 2 | +1 |
| [1,-1,0;1,1,-1;0,-1,1] | 427 | 2 | 1 | 1 | +1 |

The separate arbitrary-integer-to-signed-unit permanent gadget was checked by exact brute force of both the original and expanded matrix permanents:

| Matrix | Expanded dimension | Original / expanded permanent |
|---|---:|---:|
| [3] | 6 | 3 |
| [-7] | 9 | -7 |
| [2,-3;4,5] | 28 | -2 |
| [1,1;1,-1] | 10 | 0 |
| [6,0;-2,-5] | 23 | -30 |

All integer sums use JavaScript BigInt. These are finite diagnostics of a fully symbolic proof, not its basis.

## Replay executable (plain JavaScript)

```javascript
function perm(A){let n=A.length;function go(i,used,w){if(i===n)return w;let t=0n;for(let j=0;j<n;j++)if(!(used&(1n<<BigInt(j)))&&A[i][j])t+=go(i+1,used|(1n<<BigInt(j)),w*BigInt(A[i][j]));return t}return go(0,0n,1n)}
function graph(A){let s=A.length,V=2*s,ed=[],alpha=Array(2*s).fill(0),sign=1;for(let i=0;i<s;i++){alpha[i]=A[i].filter(a=>a!==0).length-1;alpha[s+i]=1}for(let i=0;i<s;i++)for(let j=0;j<s;j++){if(A[i][j]===-1)ed.push([i+1,s+j+1]);if(A[i][j]===1){V++;alpha.push(1);ed.push([i+1,V],[s+j+1,V]);sign=-sign}}return {V,ed,alpha,sign}}
function test(A){
 const {V,ed,alpha,sign}=graph(A),M=V,E=ed.length,ps=[],actb=[];
 const n=(E-1)*(4*M+1)+1+ed[E-1][0]+ed[E-1][1],C=n+M+1;
 for(let j=0;j<E;j++){let p=1+j*(4*M+1),u=ed[j][0],v=ed[j][1];ps.push(p,p+u+v);actb.push(C-u-p,C-v-p)}
 let pset=new Set(ps),gs=[];for(let j=1;j<=n;j++)if(!pset.has(j))gs.push(j);
 let d=gs.length,b=[...gs.map((_,i)=>C+M+2*n+(d-i-1)*(n+1)),...actb],mu=gs.map((g,i)=>b[i]+g);for(let v=1;v<=V;v++)for(let j=0;j<alpha[v-1];j++)mu.push(C-v,C+v);
 if(mu.length!==n||mu.reduce((a,b)=>a+b,0)!==b.reduce((a,b,i)=>a+b+i+1,0))throw Error("size");
 const targ=new Map;for(let t of mu)targ.set(t,(targ.get(t)||0)+1);
 const edges=b.flatMap((bi,i)=>Array.from(targ.keys(),t=>({i,j:t-bi-1,t})).filter(e=>e.j>=0&&e.j<n));
 let R=Array(n).fill(false),S=Array(n).fill(false),p=Array(n),pos=0n,neg=0n,nodes=0;
 function go(k){nodes++;if(k===n){let si=0;for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)if(p[i]>p[j])si^=1;if(si)neg++;else pos++;return}
  let av=edges.filter(e=>!R[e.i]&&!S[e.j]&&targ.get(e.t)>0),best=null,nby=new Map;
  for(let e of av){if(!nby.has(e.t))nby.set(e.t,[]);nby.get(e.t).push(e)}
  for(let [t,c]of targ)if(c){let a=nby.get(t)||[];if(a.length<c)return;if(a.length===c){best=[a[0]];break}}
  if(!best){for(let i=0;i<n;i++)if(!R[i]){let a=av.filter(e=>e.i===i);if(!a.length)return;if(best===null||a.length<best.length)best=a}for(let j=0;j<n;j++)if(!S[j]){let a=av.filter(e=>e.j===j);if(!a.length)return;if(best===null||a.length<best.length)best=a}}
  for(let e of best){R[e.i]=S[e.j]=true;p[e.i]=e.j;targ.set(e.t,targ.get(e.t)-1);go(k+1);targ.set(e.t,targ.get(e.t)+1);R[e.i]=S[e.j]=false}
 }
 go(0);let base=[...gs,...ps],si=0;for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)if(base[i]>base[j])si^=1;let factor=BigInt((si?-1:1)*sign), got=pos-neg,want=perm(A);if(got!==factor*want)throw Error(JSON.stringify({A,n,got:String(got),want:String(want),factor:String(factor)}));return {A,n,positive:String(pos),negative:String(neg),per:String(want),factor:String(factor),nodes}
}
console.log([[[1]], [[-1]], [[1,1],[1,1]], [[1,1],[1,-1]],[[-1,0],[0,1]],[[-1,-1],[-1,-1]],[[1,-1,0],[1,1,-1],[0,-1,1]]].map(test));
function network(A){let s=A.length,n=s,edges=[];const vertex=()=>{let v=n++;edges.push([v,v,1]);return v};for(let i=0;i<s;i++)for(let j=0;j<s;j++){let a=A[i][j];if(!a)continue;let t=vertex(),old=vertex();edges.push([old,t,1]);for(let bit of Math.abs(a).toString(2).slice(1)){let v=vertex(),r1=vertex(),r2=vertex();edges.push([v,r1,1],[r1,old,1],[v,r2,1],[r2,old,1]);if(bit==="1")edges.push([v,t,1]);old=v}edges.push([i,old,Math.sign(a)],[t,j,1])}let D=Array.from({length:n},()=>Array(n).fill(0));for(let [i,j,w]of edges){if(D[i][j]!==0)throw Error("duplicate");D[i][j]=w}return D}
const cases=[[[3]],[[-7]],[[2,-3],[4,5]],[[1,1],[1,-1]],[[6,0],[-2,-5]]];let out=[];for(let A of cases){let D=network(A),x=perm(A),y=perm(D);if(x!==y)throw Error("matrix mismatch");out.push({A,expandedSize:D.length,original:String(x),signedUnit:String(y)})}console.log(out);
```
