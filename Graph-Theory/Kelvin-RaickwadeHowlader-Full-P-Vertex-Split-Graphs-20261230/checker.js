const gcd=(a,b)=>{a=a<0n?-a:a;b=b<0n?-b:b;while(b)[a,b]=[b,a%b];return a};
const F=(a,b=1n)=>{a=BigInt(a);b=BigInt(b);const g=gcd(a,b);return b<0n?[-a/g,-b/g]:[a/g,b/g]};
const add=(x,y)=>F(x[0]*y[1]+x[1]*y[0],x[1]*y[1]);const neg=x=>[-x[0],x[1]];const sub=(x,y)=>add(x,neg(y));const mul=(x,y)=>F(x[0]*y[0],x[1]*y[1]);const div=(x,y)=>F(x[0]*y[1],x[1]*y[0]);const zero=x=>x[0]===0n;const eq=(x,y)=>x[0]===y[0]&&x[1]===y[1];
const mat=(n,m,f)=>Array.from({length:n},(_,i)=>Array.from({length:m},(_,j)=>f(i,j)));
const tr=A=>mat(A[0].length,A.length,(i,j)=>A[j][i]);const mm=(A,B)=>mat(A.length,B[0].length,(i,j)=>A[i].reduce((s,a,l)=>add(s,mul(a,B[l][j])),F(0)));const ma=(A,B)=>mat(A.length,A[0].length,(i,j)=>add(A[i][j],B[i][j]));
const inv=A=>{const n=A.length,T=mat(n,2*n,(i,j)=>j<n?A[i][j]:F(j-n===i?1:0));for(let i=0;i<n;i++){let p=i;while(p<n&&zero(T[p][i]))p++;if(p===n)throw Error("singular");[T[i],T[p]]=[T[p],T[i]];const d=T[i][i];T[i]=T[i].map(v=>div(v,d));for(let j=0;j<n;j++)if(j!==i){const f=T[j][i];T[j]=T[j].map((v,l)=>sub(v,mul(f,T[i][l])));}}return T.map(r=>r.slice(n));};
let seed=20261230n;const rnd=()=>{seed=(1664525n*seed+1013904223n)%4294967296n;return Number(seed%31n)+1};
const bits=(x,k)=>Array.from({length:k},(_,i)=>(x>>i)&1).reduce((a,b)=>a+b,0);
function build(k,S){const m=S.length;
if(k===2&&m===2){return [[0,0,1,1],[0,0,1,2],[1,1,F(2,3),1],[1,2,1,F(4,3)]].map(r=>r.map(x=>Array.isArray(x)?x:F(x)))}
if(k===3&&S.every(s=>bits(s,k)===2)&&[3,5,6].some(s=>S.filter(x=>x===s).length===1)){
  let p=[3,5,6].find(s=>S.filter(x=>x===s).length===1),ids=[0,1,2].filter(i=>p&(1<<i));ids.push([0,1,2].find(i=>!(p&(1<<i))));
  const x=S.indexOf(p),W=[...Array(m).keys()].filter(i=>i!==x),R=3+m;
  const H=[[2*R-2,2*R-1,1-R],[2*R-1,2*R,-R],[1-R,-R,0]].map(r=>r.map(x=>F(x)));
  const A=mat(m+k,m+k,()=>F(0));
  for(let i=0;i<m;i++)for(let u=0;u<k;u++)if(S[i]&(1<<u))A[i][m+u]=A[m+u][i]=F(1);
  for(let i of W){const a=!!(S[i]&(1<<ids[0]));A[i][i]=F(a?-2:2);const u=a?0:1;for(let s of [u,2])for(let t of [u,2])H[s][t]=add(H[s][t],F(a?-1:1,2));}
  for(let s=0;s<k;s++)for(let t=0;t<k;t++)A[m+ids[s]][m+ids[t]]=H[s][t];
  return A;
}
for(let trial=0;trial<1000;trial++){
  let A=mat(m+k,m+k,()=>F(0)),B=mat(m,k,(i,j)=>F(S[i]&(1<<j)?rnd():0)),K=mat(k,k,(i,j)=>F(i===j?2-k:1,k-1));
  for(let i=0;i<m;i++){let d=F(0);for(let u=0;u<k;u++)for(let v=u+1;v<k;v++)d=sub(d,mul(F(2),mul(B[i][u],B[i][v])));A[i][i]=d;for(let u=0;u<k;u++){A[i][m+u]=A[m+u][i]=B[i][u];for(let v=0;v<k;v++)K[u][v]=add(K[u][v],div(mul(B[i][u],B[i][v]),d));}}
  if(K.some((row,i)=>row.some((v,j)=>i!==j&&zero(v))))continue;
  for(let u=0;u<k;u++)for(let v=0;v<k;v++)A[m+u][m+v]=K[u][v];return A;
}
throw Error("no rational parameters")
}
let count=0,entry=0,diag=0,branches=[0,0,0];
function test(k,S){let A=build(k,S),B=inv(A),n=A.length,m=S.length;count++;if(k===2&&m===2)branches[0]++;else if(k===3&&S.every(s=>bits(s,k)===2)&&[3,5,6].some(s=>S.filter(x=>x===s).length===1))branches[1]++;else branches[2]++;for(let i=0;i<n;i++){if(!zero(B[i][i]))throw Error("nonhollow");diag++;for(let j=0;j<n;j++)if(i!==j){let edge=i>=m&&j>=m || i<m&&j>=m&&!!(S[i]&(1<<(j-m))) || j<m&&i>=m&&!!(S[j]&(1<<(i-m)));if(edge===zero(A[i][j]))throw Error("support");entry++;}}}
for(let k=2;k<=5;k++){let S=Array.from({length:1<<k},(_,i)=>i).filter(s=>bits(s,k)>=2);function rec(a,i){test(k,a);if(a.length===3)return;for(let j=i;j<S.length;j++)rec([...a,S[j]],j);}rec([],0)}
for(let k=2;k<=7;k++)for(let i=0;i<30;i++){let S=Array.from({length:4+i%5},()=>{let x;do{x=rnd()%(1<<k)}while(bits(x,k)<2);return x});test(k,S)}
console.log(JSON.stringify({count,diag,entry,branches}));