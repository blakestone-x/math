/* Exact finite diagnostics for the Pak–Grüne–Wulf spanning subgraph proof.
   Standalone: node PakHamiltonianProjectedCountingDiagnostic.js.
   These checks are not a proof of the random-block concentration or SSP input. */
const assert=require("node:assert/strict");
function ham(n, arcs, directed=true) {
  const a=Array.from({length:n},()=>[]);
  for(const [u,v] of arcs){a[u].push(v);if(!directed)a[v].push(u)}
  function dfs(u,seen,depth){if(depth===n)return a[u].includes(0);
    for(const v of a[u])if(!(seen&(1<<v))&&dfs(v,seen|(1<<v),depth+1))return true;
    return false;
  }
  return dfs(0,1,1);
}
function hp(n,arcs,s,t) {
 const a=Array.from({length:n},()=>[]);for(const [u,v]of arcs)a[u].push(v);
 function dfs(u,seen,d){if(d===n)return u===t;if(u===t)return false;
  for(const v of a[u])if(!(seen&(1<<v))&&dfs(v,seen|(1<<v),d+1))return true;return false}
 return dfs(s,1<<s,1);
}
let hcases=0;
for(let n=2;n<=3;n++){
 let all=[];for(let i=0;i<n;i++)for(let j=0;j<n;j++)if(i!==j)all.push([i,j]);
 for(let mask=0;mask<(1<<all.length);mask++){
  let a=all.filter((_,i)=>mask>>i&1);
  let internal=[];for(let i=0;i<n;i++)for(let j=0;j<3;j++)internal.push([4*i+j,4*i+j+1]);
  let b=internal.concat(a.map(([u,v])=>[4*u+3,4*v]));
  assert.equal(ham(n,a),ham(4*n,b,false));hcases++;
  for(let i=0;i<internal.length;i++) {
   assert.equal(ham(4*n,internal.filter((_,j)=>j!==i).concat(a.map(([u,v])=>[4*u+3,4*v])),false),false);
   hcases++;
  }
 }
}
let orig=[];for(let u=0;u<2;u++)for(let i=0;i<3;i++)for(let j=0;j<3;j++)if(i!==j)orig.push([3*u+i,3*u+j]);
let crosses=[[1,3],[2,3],[4,0],[5,0]], all=orig.concat(crosses), pcases=0,gcases=0;
for(let mask=0;mask<(1<<all.length);mask++){
 let a=all.filter((_,i)=>mask>>i&1), actual=ham(6,a);
 let q=ham(2,[[0,1],[1,0]].filter((_,i)=>((mask>>(orig.length+2*i))&3)!==0));
 assert(!actual||q);pcases++;
 let good=true;
 for(let u=0;u<2;u++) {
   let sub=a.filter(([i,j])=>Math.floor(i/3)===u&&Math.floor(j/3)===u).map(([i,j])=>[i%3,j%3]);
   for(let i=1;i<=2;i++)if(!hp(3,sub,0,i))good=false;
 }
 if(good){assert.equal(actual,q);gcases++}
}
function choose(n,k){let x=1n;for(let i=1;i<=k;i++)x=x*BigInt(n-i+1)/BigInt(i);return x}
let rCases=0;
for(let m=0;m<=3;m++){
 const B=1n<<BigInt(4*m+4);
 for(let f=0;f<(1<<(1<<m));f++){
   const b=Array(m+1).fill(0n);
   for(let s=0;s<(1<<m);s++)if(f>>s&1){let j=0;for(let u=s;u;u&=u-1)j++;b[j]++}
   let J=0n;for(let j=0;j<=m;j++)J+=b[j]*(B-1n)**BigInt(m-j);
   let c=Array(m+1).fill(0n);
   for(let i=m;i>=0;i--){let z=(J%B+B)%B;if(2n*z>=B)z-=B;c[i]=z;J=(J-z)/B;}
   assert.equal(J,0n);
   let a=[];
   for(let i=0;i<=m;i++){let x=c[i];for(let j=0;j<i;j++)x-=(i-j)%2?-a[j]*choose(m-j,i-j):a[j]*choose(m-j,i-j);a.push(x);}
   assert.deepEqual(a,b);rCases++;
 }
}
console.log("PASS",hcases,"bipartite forced-path tests,",pcases,"unique-entry projection tests,",gcases,"good-block converse tests,",rCases,"exact balanced-radix tests");