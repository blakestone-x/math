
const gcd=(a,b)=>{a=Math.abs(a);b=Math.abs(b);while(b)[a,b]=[b,a%b];return a};
const cmp=(A,B)=>{for(let i=0;i<A.length;i++)if(A[i]!=B[i])return A[i]-B[i];return 0};
const points=[];
for(let x=-8;x<=8;x++)for(let y=-8;y<=8;y++)points.push([x,y]);
function recode(B){
 let best=null;
 for(let i=0;i<6;i++)for(let j=0;j<6;j++)if(j!=i)for(let k=0;k<6;k++)if(k!=i&&k!=j){
  const ox=B[i][0],oy=B[i][1],a=B[j][0]-ox,b=B[j][1]-oy,c=B[k][0]-ox,d=B[k][1]-oy;
  const ds=a*d-b*c;if(!ds)continue;
  const s=Math.sign(ds),D=Math.abs(ds);
  let A=B.map(([x,y])=>[s*((x-ox)*d-(y-oy)*c),s*(a*(y-oy)-b*(x-ox))]);
  let g=D;for(const [x,y] of A)g=gcd(g,gcd(x,y));
  A.sort(cmp);let v=[D/g,...A.flat().map(x=>x===0?0:x/g)];
  if(best===null||cmp(v,best)<0)best=v;
 }
 return best;
}
function dlabel(A,B){
 let dx=B[0]-A[0],dy=B[1]-A[1],sign=1;
 if(dx<0||(dx===0&&dy<0)){dx=-dx;dy=-dy;sign=-1;}
 return [dx*33+16+dy,sign];
}
function rank3(B){
 const piv=[],q=11;const rep={};
 const inv=[0,1,6,4,3,9,2,8,7,5,10];
 let rank=0;
 for(let i=0;i<6;i++)for(let j=i+1;j<6;j++){
  const [d,s]=dlabel(B[i],B[j]);
  if(rep[d]===undefined){rep[d]=[i,j,s];continue;}
  const [a,b,t]=rep[d];
  const Row=[0,0,0,0,0];
  if(i)Row[i-1]-=s;
  if(j)Row[j-1]+=s;
  if(a)Row[a-1]+=t;
  if(b)Row[b-1]-=t;
  for(let k=0;k<5;k++){
   let v=(Row[k]+q)%q;
   if(!v)continue;
   if(piv[k]){for(let l=k;l<5;l++)Row[l]=(Row[l]+q*q-v*piv[k][l])%q;}
   else{
    for(let l=k;l<5;l++)Row[l]=((Row[l]+q)*inv[v])%q;
    piv[k]=Row;rank++;if(rank==3)return true;
    break;
   }
  }
 }
 return false;
}
const output=new Map();
const sizes=[];
for(let D=1;D<=8;D++){
 const anchors=[8*17+8,(8+D)*17+8,8*17+8+D];
 const seen=new Uint8Array(561),adj=points.map((A,i)=>Int16Array.from(points,B=>dlabel(A,B)[0]));
 const B=[...anchors],sz=[0,0,0];let nlabels=0;
 const add=(i,j)=>{const e=adj[i][j];if(!seen[e]++)nlabels++};
 const pop=(i,j)=>{const e=adj[i][j];if(!--seen[e])nlabels--};
 for(let i=0;i<3;i++)for(let j=i+1;j<3;j++)add(anchors[i],anchors[j]);
 function traverse(from){
  if(B.length===6){
   let g=D;
   for(const i of B.slice(3))g=gcd(g,gcd(...points[i]));
   if(g!==1)return;
   sz[0]++;
   const phys=B.map(i=>points[i]);
   if(nlabels<7||!rank3(phys))return;
   sz[1]++;
   const k=recode(phys);
   const str=k.join(',');
   if(!output.has(str)){sz[2]++;output.set(str,[nlabels,k]);}
   return;
  }
  for(let i=from;i<=points.length-(6-B.length);i++){
   if(anchors.includes(i))continue;
   let j=0;
   for(;j<B.length;j++){add(i,B[j]);if(nlabels>8){j++;break;}}
   if(j===B.length&&nlabels<=8){B.push(i);traverse(i+1);B.pop();}
   while(j)pop(i,B[--j]);
  }
 }
 traverse(0);
 sizes.push(sz);
}
const all=[...output.values()].sort((A,B)=>(A[0]-B[0])||cmp(A[1],B[1]));

const comb=(A,k)=>{if(!k)return [[]];const x=[];for(let i=0;i<=A.length-k;i++)for(const B of comb(A.slice(i+1),k-1))x.push([A[i],...B]);return x}
const det=A=>{if(A.length===1)return A[0][0];let s=0;for(let j=0;j<A.length;j++)s+=(-1)**j*A[0][j]*det(A.slice(1).map(r=>r.filter((x,k)=>k!==j)));return s;};
function smith3(rows){
 if(rows.length<3)return 0;
 let g=0;
 for(const R of comb(rows,3))for(const c of comb([0,1,2,3,4],3)){
  let x=det(R.map(r=>c.map(j=>r[j])));
  g=gcd(g,x);
  if(g===1)return g;
 }
 return g;
}
function lifts(B){
 const V=[];
 for(let j=1;j<B.length;j++){
  const v=Array(5).fill(0);v[j-1]=1;V.push(v);
 }
 V.unshift(Array(5).fill(0));
 const diff=new Map();
 for(let i=0;i<6;i++)for(let j=i+1;j<6;j++){
  const [d,s]=dlabel(B[i],B[j]);
  if(!diff.has(d))diff.set(d,[]);
  diff.get(d).push(V[i].map((v,k)=>s*(V[j][k]-v)));
 }
 const groups=[...diff.values()];
 function rel(G){return G.flatMap(W=>W.slice(1).map(v=>v.map((x,k)=>x-W[0][k])));}
 const S=[smith3(rel(groups))];
 if(groups.length===7)for(let i=0;i<7;i++){
  const U=groups[i],L=groups.filter((x,j)=>j!==i);
  for(let M=1;M<(1<<(U.length-1));M++){
   const t=[[],[]];for(let j=0;j<U.length;j++)t[(M>>j)&1].push(U[j]);
   S.push(smith3(rel([...L,...t])));
  }
 }
 const cnt={};for(const x of S)cnt[x]=(cnt[x]??0)+1;
 return [groups.map(g=>g.length),S,cnt];
}

const assert=require('node:assert/strict');
const actual=[
 [7,[[0,0],[1,0],[2,0],[0,1],[1,1],[2,1]]],
 [8,[[0,0],[1,0],[0,1],[1,1],[2,1],[3,1]]],
 [8,[[0,0],[0,1],[1,1],[2,1],[1,2],[2,2]]],
 [8,[[1,0],[0,1],[1,1],[2,1],[3,1],[2,2]]],
];
assert.deepEqual(sizes,[[93,93,4],[45,45,0],[15,15,0],[0,0,0],[0,0,0],[0,0,0],[0,0,0],[0,0,0]]);
assert.deepEqual(actual.map(([k,B])=>[k,recode(B)]),all);
for(const [k,B] of actual){
 const [groups,orders,cnt]=lifts(B);
 assert.equal(orders.length,k===7?14:1);
 assert.ok(orders.every(x=>x===1));
 console.log(k,JSON.stringify(B), 'steps', JSON.stringify(groups), 'primitive lifts', orders.length);
}
console.log('All', all.length, 'singleton quotient shapes accounted for.');
