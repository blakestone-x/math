
function assert(x){if(!x)throw Error('assertion failed');}
const E=Array.from({length:64},(_,i)=>i);
function mul(a,b){let z=0;while(b){if(b&1)z^=a;a<<=1;if(a&64)a^=67;b>>=1;}return z;}
const M=E.map(a=>E.map(b=>mul(a,b)));
assert(E.slice(1).every(a=>M[a].includes(1)),'field multiplication');
const k=E.filter(x=>M[M[x][x]][M[x][x]]===x);
assert(k.length===4);
const w=k.find(x=>x!==0&&x!==1);
const P=[...new Set(k.flatMap(x=>k.map(y=>x^M[2][y])))];
const O=E.filter(x=>!P.includes(x));assert(P.length===16&&O.length===48);
const line=E.map(a=>E.map(b=>{const x=M[w][a^b];return [a^x,b^x];}));
const twoLine=(a,b)=>line[a][b];
function good(S){
 const t=new Set(S);
 for(let i=0;i<S.length;i++)for(let j=0;j<i;j++)if(twoLine(S[i],S[j]).some(x=>t.has(x)))return false;
 return true;
}
function* choose(U,k,j=0,P=[]){if(!k){yield P;return;}for(let i=j;i<=U.length-k;i++)yield* choose(U,k-1,i+1,[...P,U[i]]);}
let seeds=0,nodes=0,peak=0;const hist={};
for(const S of choose(P,6))if(good(S)){
 seeds++;
 const t=new Set(S);
 const D=E.map(a=>E.map(b=>a!==b&&!twoLine(a,b).some(x=>t.has(x))));
 let best=0;
 function recurse(U,C){
  nodes++;assert(nodes<10000000);best=Math.max(best,U.length);
  const X=[],col=[];
  let rows=C, c=0;
  while(rows.length){
   const I=[],next=[];c++;
   for(const x of rows) if(I.some(y=>D[x][y]))next.push(x); else {I.push(x);X.push(x);col.push(c);}
   rows=next;
  }
  for(let i=X.length-1;i>=0;i--){
   if(U.length+col[i]<=best)return;
   const x=X[i],V=X.slice(0,i).filter(y=>D[x][y]&&U.every(z=>!twoLine(x,z).includes(y)));
   recurse(U.concat(x),V);
  }
 }
 recurse([],O);
 hist[best]=(hist[best]||0)+1;peak=Math.max(peak,best);
}
assert(seeds===48&&nodes===87256&&peak===8&&hist[8]===48);
console.log(JSON.stringify({affineCapPlaneSeeds:seeds,searchNodes:nodes,maximumOutsiders:peak}));

// Four-site two-color Gram determinant in Z[sqrt(3)].
const pairs=[[0,1],[0,2],[0,3],[1,2],[1,3],[2,3]];
const add=(a,b)=>[a[0]+b[0],a[1]+b[1]];
const sub=(a,b)=>[a[0]-b[0],a[1]-b[1]];
const prod=(a,b)=>[a[0]*b[0]+3*a[1]*b[1],a[0]*b[1]+a[1]*b[0]];
function det(g){
 let z=[0,0];
 for(let i=0;i<3;i++){
   const j=(i+1)%3,k=(i+2)%3;
   z=add(z,prod(g[0][i],sub(prod(g[1][j],g[2][k]),prod(g[1][k],g[2][j]))));
 }
 return z;
}
const totals=[];
for(const ratio of [[3,0],[2,1]]){
 let total=0;
 for(let mask=0;mask<64;mask++){
  const D=Array.from({length:4},()=>Array.from({length:4},()=>[0,0]));
  pairs.forEach(([i,j],k)=>D[i][j]=D[j][i]=(mask>>k&1)?ratio:[1,0]);
  const G=[1,2,3].map(i=>[1,2,3].map(j=>sub(add(D[0][i],D[0][j]),D[i][j])));
  if(det(G).some(x=>x!==0))continue;
  total++;
  let mono=false;
  for(let i=0;i<4;i++){
    const [a,b,c]=[0,1,2,3].filter(x=>x!==i);
    if(D[a][b].join()===D[a][c].join()&&D[a][b].join()===D[b][c].join())mono=true;
  }
  assert(mono);
 }
 totals.push(total);
}
assert(totals.join()==='10,24');
console.log(JSON.stringify({coplanarGramMasksT3:totals[0],coplanarGramMasksT2PlusSqrt3:totals[1],withoutEquilateral:0}));
