// The 521st Mersenne number is proved prime by the Lucas-Lehmer test here.
function must(q){if(!q)throw Error("modular generic certificate mismatch")}
const n=521,p=(1n<<BigInt(n))-1n;
for(let d=2;d*d<=n;d++)must(n%d!==0);
let lucas=4n;for(let j=0;j<n-2;j++)lucas=(lucas*lucas-2n)%p;must(lucas===0n);
const H=12960n,T=H+1n;must(p>H*T**30n);function md(a){let z=a%p;return z<0n?z+p:z}
let IC=new Map;
function inv(a){if(IC.has(a))return IC.get(a);let q=p,u=1n,v=0n,b=a;
 while(b){let k=q/b;[q,b]=[b,q-k*b];[v,u]=[u,v-k*u];}
 if(q!==1n)throw Error('inverse');let x=md(v);IC.set(a,x);return x;
}
const ax=(w,r,mul)=>w.map((x,i)=>md(x-mul*r[i]));
function push(B,w){
 for(let [i,r] of B)if(w[i])w=ax(w,r,w[i]);
 let i=w.findIndex(x=>x);if(i<0)return B;if(i===2)return null;
 const v=inv(w[i]);w=w.map(x=>md(x*v));
 return [...B.map(([i,r])=>[i,r[w.findIndex(x=>x)]?ax(r,w,r[w.findIndex(x=>x)]):r]),[i,w]].sort((a,b)=>a[0]-b[0]);
}
const rowk=B=>B.map(([i,r])=>r.join()).join(':');
function constant(B,a){for(let[i,r]of B)if(a[i])a=ax(a,r,a[i]);return a[0]||a[1]?null:a[2]}
function scan(u,v){
 let A=[0n,1n,1n+u,1n+u+v],L=[1n,u,v,1n+u,u+v,1n+u+v],T=L.map(x=>[0n,0n,md(x*x)]).concat([[1n,0n,0n],[0n,1n,0n]]);
 let B0=[],H={},crit=[];
 for(let i=0;i<8;i++)for(let j=0;j<8;j++)for(let k=0;k<8;k++)for(let l=0;l<8;l++){
  let ix=[i,j,k,l];if(ix.some(c=>ix.filter(x=>x===c).length>2))continue;
  let z=T[i], y=T[j], R=[z,y,T[k],T[l]],B=[];
  for(let h=2;h<4;h++){
   const s=A[h];let w=z.map((x,i)=>md(R[h][i]+(s-1n)*x-s*y[i]));w[2]=md(w[2]+s*(1n-s));B=push(B,w);if(!B)break;
  }
  if(B)B0.push({ix,B});
 }
 function ok(B){
  const K=B.map(([i,r])=>r),C=T.map(x=>constant(B,x)).filter(x=>x!==null);
  return !C.some(x=>x===0n)&&new Set(C).size===C.length;
 }
 const K=new Map;
 function keep(B){if(B&&ok(B))K.set(rowk(B),B);}
 keep([]);
 for(const f of B0)keep(f.B);
 const r=B0.filter(f=>f.B.length===1);
 for(let j=0;j<r.length;j++)for(let i=0;i<j;i++)keep(push(r[i].B,r[j].B[0][1]));
 let rank={},histo={}; 
 function active(B,rows){
  for(let [j,w0] of rows){let w=w0;
    for(let [i,r] of B)if(w[i])w=ax(w,r,w[i]);
    if(w[0]||w[1]||w[2])return false;
  }
  return true;
 }
 for(const B of K.values()){
   rank[B.length]=(rank[B.length]||0)+1;
   const size=B0.reduce((c,f)=>c+(active(B,f.B)?1:0),0);
   histo[size]=(histo[size]||0)+1;
   if(size>=7)crit.push({B,size});
 }
 return {pats:B0.length,rank,histo,crit};
}
const S=scan(T,T**6n);
must(S.crit.length===0&&S.pats===584&&S.rank[0]===1&&!S.rank[1]&&S.rank[2]===552&&S.histo[0]===1&&S.histo[1]===552&&Object.keys(S.histo).length===2);
console.log(JSON.stringify(S));
