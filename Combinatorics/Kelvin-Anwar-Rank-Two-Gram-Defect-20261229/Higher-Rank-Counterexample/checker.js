const H2=[[1,1],[1,-1]],H4=[[1,1,1,1],[1,-1,1,-1],[1,1,-1,-1],[1,-1,-1,1]];
const tr=A=>A[0].map((_,j)=>A.map(r=>r[j]));
const mm=(A,B)=>A.map(r=>B[0].map((_,j)=>r.reduce((s,x,k)=>s+x*B[k][j],0)));
const I=n=>Array.from({length:n},(_,i)=>Array.from({length:n},(_,j)=>+(i===j)));
const kron=(A,B)=>A.flatMap(r=>B.map(s=>r.flatMap(a=>s.map(b=>a*b))));
const W0=[[1,1,0,0],[1,-1,0,0],[0,0,1,1],[0,0,1,-1]],P0=[[0,0,1,0],[0,0,0,1],[1,0,0,0],[0,1,0,0]];
const missing=W0.map((r,i)=>r.findIndex((x,j)=>x===0&&P0[i][j]===0));
const W=W0.map(r=>missing.map(j=>r[j])),P=P0.map(r=>missing.map(j=>r[j]));
const A=W.map((r,i)=>r.map((v,j)=>v+P[i][j])),B=W.map((r,i)=>r.map((v,j)=>v-P[i][j]));
const C=A.map((r,i)=>r.concat(B[i])).concat(B.map((r,i)=>r.concat(A[i])));
const D=kron(H2,I(4)),E=kron(H2,H4),F=kron(H2,H4.map(r=>r.map((x,j)=>j===0?-x:x)));
const G=tr(mm(mm(tr(E),D),tr(F)).map(r=>r.map(x=>-x/4)));
let checks=0;function assert(b,msg){checks++;if(!b)throw Error(msg);}
for(let i=0;i<8;i++)for(let j=0;j<8;j++){assert(Math.abs(C[i][j])+Math.abs(D[i][j])===1,'complementary supports');assert(Math.abs(G[i][j])===1,'G sign');}
const H=Array.from({length:24},(_,i)=>Array.from({length:24},(_,j)=>{
 if(i<16&&j<16){let p=i>>1,q=j>>1;return D[p][q]+C[p][q]*(i%2===j%2?1:-1);}
 if(i<16)return E[i>>1][j-16]; if(j<16)return F[i-16][j>>1];return G[i-16][j-16];}));
assert(H.flat().every(x=>Math.abs(x)===1),'H sign');
let HH=mm(H,tr(H)),HtH=mm(tr(H),H);
for(let i=0;i<24;i++)for(let j=0;j<24;j++){
const expected=i===j?24: i<16&&j<16&&((i>>1)^(j>>1))===4?4*(i%2===j%2?1:-1):0;
assert(HH[i][j]===expected,'row Gram');assert(HtH[i][j]===expected,'col Gram');}
let perm=[16,...Array.from({length:24},(_,j)=>j).filter(j=>j!==16)];let K=perm.map(i=>perm.map(j=>H[i][j]));
K=K.map((r,i)=>r.map((v,j)=>v*K[0][j]*K[i][0]*K[0][0]));
const M=K.slice(1).map(r=>r.slice(1).map(v=>(1-v)/2));
assert(M.every(r=>r.reduce((a,b)=>a+b,0)===12),'row degree');assert(tr(M).every(r=>r.reduce((a,b)=>a+b,0)===12),'col degree');
let Gram=mm(M,tr(M));let defect=Gram.map((r,i)=>r.map((x,j)=>x-(i===j?12:6)));
let s=defect.flat().reduce((a,x)=>a+x*x,0);
assert(s===32,'defect');assert(s<8*(6-1),'counterexample');
console.log({checks,s,mu:6,n:23,k:12,W,P,C,D,E,F,G,M,defect});

