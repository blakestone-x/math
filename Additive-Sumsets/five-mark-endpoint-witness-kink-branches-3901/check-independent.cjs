const W=[2n,3n,2n,2n,-2n,-3n,1n,2n,-2n], ns=[[0,0,1],[0,1,0],[1,-1,0],[1,-1,1],[1,0,0],[1,0,1]].map(v=>v.map(BigInt)), fs=[[0,-1,-1],[1,0,1],[0,1,-1],[1,1,-1],[1,1,1],[1,0,-1]].map(v=>v.map(BigInt)), l=[4n,4n,3n,3n,4n,3n];
const abs=a=>a<0n?-a:a, gcd=(a,b)=>b?gcd(b,a%b):abs(a), sign=a=>a>0n?1n:a<0n?-1n:0n;
const q=(a,b=1n)=>{if(b<0n){a=-a;b=-b}let g=gcd(a,b);return[a/g,b/g]}, add=([a,b],[c,d])=>q(a*d+b*c,b*d), sub=([a,b],[c,d])=>q(a*d-b*c,b*d), mul=([a,b],[c,d])=>q(a*c,b*d), div=([a,b],[c,d])=>q(a*d,b*c), neg=([a,b])=>[-a,b];
const zq=q(0n), qt=x=>x[1]===1n?String(x[0]):x.join("/");
const dot=(a,b)=>a.reduce((s,x,j)=>s+x*b[j],0n), tensor=(f,n)=>f.flatMap(x=>n.map(y=>x*y));
const df=(n)=>[0,1,2].map(i=>dot(W.slice(3*i,3*i+3),n));
function det([a,b,c,d,e,f,g,h,i]){return a*(e*i-f*h)-b*(d*i-f*g)+c*(d*h-e*g)}
const A=ns.map((n,i)=>tensor(fs[i],n)), H=[...Array(9)].map((_,i)=>[...Array(9)].map((_,j)=>{const w1=W.map((x,k)=>x+BigInt(i===k)),w2=W.map((x,k)=>x+BigInt(j===k));return det(w1.map((x,k)=>x+BigInt(j===k)))-det(w1)-det(w2)+det(W)}));
const M=[...H.map((r,i)=>[...r,...A.map(x=>-x[i])]),...A.map(r=>[...r,...Array(6).fill(0n)])];
function solve(M,r){let a=M.map((row,i)=>[...row.map(x=>q(x)),q(r[i])]);let n=M.length;
for(let i=0;i<n;i++){const j=a.findIndex((row,k)=>k>=i&&row[i][0]);if(j<0)throw Error("singular");[a[i],a[j]]=[a[j],a[i]];let p=a[i][i];a[i]=a[i].map(x=>div(x,p));for(let k=0;k<n;k++)if(k!==i){const p=a[k][i];a[k]=a[k].map((x,j)=>sub(x,mul(p,a[i][j])))}}
return a.map(x=>x[n])}
const F=[[1n,0n],[0n,1n],[-1n,-1n]];const vv=ns.map(df), N=[0n,1n,1n], V=df(N);
function dabs(v,w){return v>0n?w:v<0n?neg(w):q(abs(w[0]),w[1])}
for(let i=0;i<3;i++)for(let j=0;j<3;j++)if(i!==j)for(let e of [-1n,1n]){
 const B=vv.map(([x,y,z],k)=>tensor([...F[j].map(a=>a*(sign(e*z)+sign(dot(F[3-i-j],[x,y])))/2n),0n],ns[k]));
 const val=B.map(b=>dot(b,W)), r=[...H.map((_,i)=>l.reduce((s,x,j)=>s+x*B[j][i],0n)),...val.map(x=>-x)], x=solve(M,r);
 const dz=[0,1,2].map(i=>x.slice(i*3,i*3+3).reduce((s,a,j)=>add(s,mul(a,q(N[j]))),zq));
 const X=dot(F[i],V.slice(0,2)),Y=dot(F[j],V.slice(0,2)),Z=e*V[2];
 const t=[i,j].map(k=>F[k].reduce((s,a,j)=>add(s,mul(q(a),dz[j])),zq)), T=mul(q(e),dz[2]);
 const ans=mul(q(1n,2n),[dabs(X,t[0]),dabs(Y,t[1]),dabs(Z,T),dabs(Z,add(T,q(Y))),dabs(X+Y,sub(add(...t),q(Y)))].reduce(add,zq));
 if(String(-dot(val,l))!==(j===2?"11":"12")||qt(ans)!==(j===2?"-10":"47/6"))throw Error("relaxed branch");
}
for(let i of [0,1])for(let j of [2])for(let e of [-1n,1n]){
 const B=vv.map(([x,y,z],k)=>tensor([...F[j].map(a=>a*(sign(e*z)+sign(dot(F[3-i-j],[x,y])))/2n),0n],ns[k]));
 const val=B.map(b=>dot(b,W)), r=[...H.map((_,i)=>l.reduce((s,x,j)=>s+x*B[j][i],0n)),...val.map(x=>-x)];
 const sg=sign(dot(F[i],V.slice(0,2)));
 for(let sy of [-1n,1n]) for(let sz of [-1n,1n]) for(let sz2 of [-1n,1n]){
  const F7=tensor(F[i].map((x,k)=>sg*x+(sg+sy)*F[j][k]/2n).concat(e*(sz+sz2)/2n),N);
  const AF=[...A,F7], MM=[...H.map((row,i)=>[...row,...AF.map(x=>-x[i])]),...AF.map(rr=>[...rr,...Array(7).fill(0n)])];
  let x;try{x=solve(MM,[...r,0n])}catch{throw Error("rank-seven");}
  const quad=mul(q(1n,2n),H.reduce((s,row,i)=>add(s,mul(x[i],row.reduce((t,v,j)=>add(t,mul(x[j],q(v))),zq))),zq));
  const lin=l.reduce((s,v,j)=>add(s,mul(q(v),B[j].reduce((t,b,k)=>add(t,mul(q(b),x[k])),zq))),zq);
  if(qt(x[15])!==(sz===sz2?"24/7":"15/4")||qt(sub(quad,lin))!==(sz===sz2?"117/35":"99/20"))throw Error("kink branch");
 }
}
console.log({relaxedEmbeddings:12,kinkDisjuncts:32});


const eqv=(u,v)=>u.join()===v.join();
const tet=(vec,i,j,e)=>{
 const F3=F.map(x=>[...x,0n]),X=F3[i],Y=F3[j],Z=[0n,0n,e];
 const fun=(A,B,r)=>A.map((x,i)=>x+r*B[i]);
 const a=[X,Y,Z,Z,fun(X,Y,1n)],b=[[0n,0n,0n],[0n,0n,0n],[0n,0n,0n],Y,fun([0n,0n,0n],Y,-1n)];
 return [a,b,a.map(f=>sign(dot(f,vec)))];
};
for(let i=0;i<3;i++)for(let j=0;j<3;j++)if(i!==j)for(const e of [-1n,1n]){
 for(let k=0;k<6;k++){
  const [a,b,s]=tet(vv[k],i,j,e),t=A=>A[0].map((_,l)=>A.reduce((x,f,m)=>x+f[l]*s[m],0n));
  if(s.some(x=>!x)||!eqv(t(a),fs[k].map(x=>2n*x)))throw Error("smooth normal");
  const E=t(b),tB=[...F[j].map(a=>a*(sign(e*vv[k][2])+sign(dot(F[3-i-j],vv[k].slice(0,2))))),0n];
  if(!eqv(E,tB))throw Error("derivative normal");
 }
 if(j!==2)continue;
 const [a,b]=tet(V,i,j,e);
 const X=a[0],Y=a[1],Z=a[2],sig=sign(dot(X,V));
 for(const sy of [-1n,1n])for(const sz of [-1n,1n])for(const sw of [-1n,1n]){
  const s=[sig,sy,sz,sw,sig],t=A=>A[0].map((_,l)=>A.reduce((x,f,m)=>x+f[l]*s[m],0n));
  const E=t(a),FF=X.map((v,k)=>2n*sig*v+(sig+sy)*Y[k]+(sz+sw)*Z[k]);
  if(!eqv(E,FF)||dot(t(b),V)!==0n)throw Error("disjunct normal");
 }
}
console.log({directSmoothNormals:72,directKinkNormals:32});
