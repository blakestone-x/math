"use strict";
const A=b=>{if(!b)throw Error("assert")};
let s=12263001;const R=n=>((s=Math.imul(s,1664525)+1013904223|0)>>>8)%n;
let tests=0,columns=0,edges=0;
for(let it=0;it<400;it++){
 const m=3+2*R(8),n=4+R(20),part=Array.from({length:n},(_,i)=>i%2);
 const E=Array.from({length:n-1},(_,i)=>[i,i+1]);
 for(let j=0;j<n;j++){let a=R(n),b=R(n);if((a^b)&1&&!E.some(([x,y])=>x===a&&y===b||x===b&&y===a))E.push([a,b]);}
 const F=Array.from({length:n},()=>Array(m+1).fill(0)),N=40;let targets=Array(m).fill(0);
 for(let q=0;q<N;q++){
   // Generate a valid map via bipartite graph distances to a random seed and reflection across ends.
   let start=R(n),f=Array(n).fill(-1),front=[start];f[start]=0;
   for(let st=0;st<front.length;st++){let u=front[st];for(const [a,b]of E){let v=a===u?b:b===u?a:-1;if(v>=0&&f[v]<0){f[v]=1+f[u];front.push(v);}}}
   let off=2*R(m)+part[start],fold=x=>{x%=2*m;return Math.min(x,2*m-x);};
   f=f.map(d=>fold(off+d));
   for(let v=0;v<n;v++)for(let j=f[v];j<=m;j++)F[v][j]++;
   for(const [a,b]of E){A(Math.abs(f[a]-f[b])===1);targets[Math.min(f[a],f[b])]++;}
 }
 let found=Array(m).fill(0),acc=Array.from({length:n},()=>Array(m+1).fill(0));
 for(let k=1;k<=N;k++){
   const f=F.map(row=>row.findIndex(a=>a>=k));
   for(let v=0;v<n;v++){A(f[v]%2===part[v]);for(let j=f[v];j<=m;j++)acc[v][j]++;}
   for(const [a,b]of E){A(Math.abs(f[a]-f[b])===1);found[Math.min(f[a],f[b])]++;}
   columns++;
 }
 for(let j=0;j<m;j++){let sum=0;for(const [a,b]of E){let d=F[a][j]-F[b][j];if(part[a]!==j%2)d=-d;A(d>=0);sum+=d;}A(sum===found[j]&&sum===targets[j]);}
 A(JSON.stringify(F)===JSON.stringify(acc));tests++;edges+=E.length;
}
console.log({tests,columns,edges});
