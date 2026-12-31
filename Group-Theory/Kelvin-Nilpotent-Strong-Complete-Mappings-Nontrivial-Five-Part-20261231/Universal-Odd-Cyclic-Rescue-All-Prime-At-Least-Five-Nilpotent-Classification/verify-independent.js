// Independent actual group multiplication and boundary transition audit.
const T=[
[[[10,14,12,6,5,1,13,15],[10,0,12,8,11,1,3,15]],[[9,15,8,6,5,1,14,10],[9,0,8,12,10,1,3,15],[10,5,11,12,1,6,8,15],[14,4,10,12,5,15,13,3],[8,10,15,6,5,11,12,3]]],
[[[2,4,10,15,0,6,13,8],[9,4,1,15,6,13,11,3]],[[2,4,10,12,0,6,13,9],[3,14,10,6,15,1,4,9],[2,4,15,11,0,6,13,9],[8,13,0,6,15,10,7,3],[9,3,5,15,0,13,11,4]]]];
const mod=(x,n)=>(x%n+n)%n;
// Actual permutations r^x s^j on square vertices.
const D=Array.from({length:8},(_,g)=>Array.from({length:4},(_,x)=>mod(g%4+(g<4?x:-x),4)));
const dm=(a,b)=>D.findIndex(c=>c.every((x,i)=>x===D[a][D[b][i]]));
// Actual unit quaternions 1,i,-1,-i,j,k,-j,-k.
const Q=[[1,0,0,0],[0,1,0,0],[-1,0,0,0],[0,-1,0,0],[0,0,1,0],[0,0,0,1],[0,0,-1,0],[0,0,0,-1]];
function qm(a,b){let [w,x,y,z]=Q[a],[u,v,s,t]=Q[b];let R=[w*u-x*v-y*s-z*t,w*v+x*u+y*t-z*s,w*s-x*t+y*u+z*v,w*t+x*s-y*v+z*u];return Q.findIndex(q=>q.every((v,i)=>v===R[i]))}
let transitions=0,cycles=0,normalized=0,actual=0,inputs=0,boundary=[];
for(let kind=0;kind<2;kind++){
 let mul=kind?qm:dm, M=Array.from({length:8},(_,g)=>Array.from({length:8},(_,h)=>mul(g,h))),I=M.map(r=>r.indexOf(0));
 if(M.some(r=>new Set(r).size!==8)||I.some(i=>i<0))throw Error("not group");
 function emit(table,t,g){let b=table[mod(t,table.length)][g],h=b%8,a=Math.floor(b/8);return [[t+3*a,h],[t+2*a,M[g][h]],[t+6*a,M[I[g]][h]]];}
 function incoming(table){let S=Array.from({length:3},()=>new Uint8Array(48));for(let t=-6;t<0;t++)for(let g=0;g<8;g++)emit(table,t,g).forEach(([u,h],c)=>{if(u>=0)S[c][8*u+h]++});if(S.some(s=>s.some(v=>v>1)))throw Error("incoming duplicates");return S;}
 let S=incoming(T[kind][0]),V=incoming(T[kind][1]);if(S.some((s,c)=>s.some((v,i)=>v!==V[c][i])))throw Error("state mismatch");
 boundary.push(S.map(s=>Array.from({length:6},(_,t)=>s.slice(t*8,t*8+8).reduce((mask,v,i)=>mask+v*2**i,0))));
 for(let table of T[kind]){
  let L=table.length,E=Array.from({length:3},()=>new Uint8Array(8*(L+6)));for(let c=0;c<3;c++)E[c].set(S[c]);
  for(let t=0;t<L;t++)for(let g=0;g<8;g++)emit(table,t,g).forEach(([u,h],c)=>E[c][8*u+h]++);
  for(let c=0;c<3;c++){if(E[c].slice(0,8*L).some(v=>v!==1)||E[c].slice(8*L).some((v,i)=>v!==S[c][i]))throw Error("transition failure");}
  transitions++;
 }
 // Every nonempty string of 2/5 blocks through 8 blocks, arbitrary order.
 for(let m=1;m<=8;m++)for(let bits=0;bits<2**m;bits++){
  let table=[];for(let i=0;i<m;i++)table.push(...T[kind][(bits>>i)&1]);
  let n=table.length,seen=Array.from({length:3},()=>new Uint8Array(8*n));
  for(let t=0;t<n;t++)for(let g=0;g<8;g++)emit(table,t,g).forEach(([u,h],c)=>{seen[c][8*mod(u,n)+h]++;normalized++});
  if(seen.some(s=>s.some(v=>v!==1)))throw Error("normalized concatenation");
  if(n%2&&n%3){let A=Array.from({length:3},()=>new Uint8Array(8*n));for(let t=0;t<n;t++)for(let g=0;g<8;g++){
    let b=table[t][g],h=b%8,a=Math.floor(b/8),s=mod(2*t+6*a,n);
    [8*s+h,8*mod(s+t,n)+M[g][h],8*mod(s-t,n)+M[I[g]][h]].forEach((v,c)=>{A[c][v]++;actual++});inputs++;
  }if(A.some(s=>s.some(v=>v!==1)))throw Error("SCM failure");}
  cycles++;
 }
}
console.log(JSON.stringify({transitions,cycles,normalized,actual,inputs,boundary,status:"PASS"}));