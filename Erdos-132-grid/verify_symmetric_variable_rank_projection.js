
const gcd=(a,b)=>b?gcd(b,a%b):Math.abs(a);
function rows(r){
 const R=new Map,E=[];
 for(let i=-1;i<r;i++)for(let j=-1;j<r;j++){
  let a=Array(r).fill(0);if(i>=0)a[i]++;if(j>=0)a[j]--;if(i===j&&i!==-1)continue;
  E.push(a);
 }
 for(let a of E)for(let b of E){
  add(a.map((x,i)=>[x+b[i],0]));add(a.map((x,i)=>[b[i],x]));
 }
 function add(w){
  if(w.every(p=>!p[0]&&!p[1]))return;
  // homogeneous rows: remove a common factor nonzero throughout 0<s<1.
  let k=w.find(p=>p[0]||p[1]);
  if(w.every(p=>p[0]*k[1]===p[1]*k[0])){
   if(k[0]===0)w=w.map(p=>[p[1],0]);
   else if(k[1]===0||k[0]*(k[0]+k[1])>=0)w=w.map(p=>[p[0],0]);
  }
  let x=w.flat(),g=x.reduce(gcd,0),first=x.find(d=>d!==0);g=first>0?g:-g;x=x.map(d=>d/g);
  R.set(x.join(),x);
 }
 return [...R.values()];
}

function norm(x){let g=x.reduce(gcd,0);if(!g)return null;if(x.find(d=>d!==0)<0)g=-g;return x.map(d=>d/g);}
function wed(a,b,r){
 const W=[];
 for(let i=0;i<r;i++)for(let j=i+1;j<r;j++){
   const x=2*i,y=2*j;
   W.push(a[x]*b[y]-a[y]*b[x],a[x]*b[y+1]+a[x+1]*b[y]-a[y]*b[x+1]-a[y+1]*b[x],a[x+1]*b[y+1]-a[y+1]*b[x+1]);
 }
 return norm(W);
}
function wedges(r){
 const R=rows(r), M=new Map;
 for(let i=0;i<R.length;i++)for(let j=0;j<i;j++){
  let w=wed(R[i],R[j],r);if(w)M.set(w.join(),w);
 }
 return [...M.values()];
}
function perm(N){
 let A=[];
 function rec(p){if(p.length===N){A.push(p);return;}for(let i=0;i<N;i++)if(!p.includes(i))rec([...p,i]);}
 rec([]);return A;
}
const I=[[0,1],[0,2],[0,3],[1,2],[1,3],[2,3]],ind=(a,b)=>I.findIndex(([x,y])=>x===a&&y===b);
function lifted(w){
 const z=[];
 for(let k=0;k<3;k++){
  let b=Array.from({length:5},()=>Array(5).fill(0));
  for(let j=0;j<I.length;j++){let [x,y]=I[j];b[x][y]=w[3*j+k];b[y][x]=-w[3*j+k];}
  for(let i=0;i<4;i++){b[i][4]=-b[i].reduce((p,q)=>p+q,0);b[4][i]=-b[i][4];}
  z.push(b);
 }
 return z;
}
function orbit(w,P){
 let Q=lifted(w);return P.map(p=>norm(I.flatMap(([x,y])=>Q.map(M=>M[p[x]][p[y]]))));
}
function polyAdd(A,B,s=1){for(let i=0;i<B.length;i++)A[i]+=s*B[i];}
function mul(a,b){let v=Array(a.length+b.length-1).fill(0);for(let i=0;i<a.length;i++)for(let j=0;j<b.length;j++)v[i+j]+=a[i]*b[j];return v;}
function d3(w,a){
 let R=Array(4).fill(0);
 polyAdd(R,mul(w.slice(0,3),a.slice(4,6)));
 polyAdd(R,mul(w.slice(3,6),a.slice(2,4)),-1);
 polyAdd(R,mul(w.slice(6,9),a.slice(0,2)));
 return norm(R);
}
function d4(w,z){
 const R=[0,0,0,0,0];
 for(let i=0;i<6;i++){let s=(i===1||i===4)?-1:1,k=3*i,l=3*(5-i);
  for(let a=0;a<3;a++)for(let b=0;b<3;b++)R[a+b]+=s*w[k+a]*z[l+b];}
 return norm(R);
}
function collectRank(){
 const F=new Map;
 const take=p=>{if(!p)return;while(p.length&&!p.at(-1))p.pop();while(p.length&&!p[0])p.shift();if(p.length>1)F.set(p.join(),p);};
 let W2=wedges(2),W3=wedges(3),W4=wedges(4);
 for(let w of W2)take(w);
 const R3=rows(3);for(let w of W3)for(let a of R3)take(d3(w,a));
 const P=perm(5),seen=new Set,R=[],keys=new Set(W4.map(w=>w.join()));
 for(let w of W4){let key=w.join();if(seen.has(key))continue;R.push(w);for(let a of orbit(w,P)){if(!keys.has(a.join()))throw Error('S5 orbit failure');seen.add(a.join());}}
 if(seen.size!==keys.size)throw Error('S5 orbit coverage');
 for(let w of R)for(let z of W4)take(d4(w,z));
 return {W2:W2.length,W3:W3.length,W4:W4.length,orbit:R.length,F:[...F.values()]};
}

const p=collectRank();if([p.W2,p.W3,p.W4,p.orbit,p.F.length].join()!=="17,1784,19565,219,1828")throw Error("rank projection totals");console.log(JSON.stringify(p));
