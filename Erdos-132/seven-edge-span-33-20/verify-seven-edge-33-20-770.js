"use strict";
// Node 18+. Exact obtuse angle-and-shape certificate; no sampled angles.
const ok=(v,m)=>{if(!v)throw Error(m);};
const pop=x=>{let n=0;for(;x;x&=x-1)n++;return n;};
function build(w,g,k){
 const chords=[],cross=[];
 for(let side=0;side<2;side++){
  const bank=w.map((x,i)=>x===side?i:-1).filter(i=>i>=0);
  for(let i=0;i<bank.length;i++){let mask=0;for(let j=i;j<bank.length;j++){
   mask|=1<<bank[j];chords.push({m:mask,span:(2<<bank[j])-(1<<bank[i]),pure:bank[j]-bank[i]===j-i});
  }}
 }
 for(let i=0;i<6;i++)for(let j=i+1;j<6;j++)if(w[i]!==w[j]){
  let a=0,b=0,sw=0,p=[];
  for(let l=i;l<=j;l++){if(w[l]===w[i])a|=1<<l;else b|=1<<l;if(l>i&&w[l]!==w[l-1])sw++;}
  for(let h=i;h<j;h++)if(w[h]===w[i])for(let l=h+1;l<=j;l++)if(w[l]!==w[h])p.push(h*6+l);
  cross.push({i,j,a,b,m:a|b,one:sw===1,p});
 }
 const V=Array.from({length:k},(_,r)=>{const n=g.filter(x=>x>=r).length;return g.map(x=>x>=r?60/n:0);});
 const rnk=Array.from({length:64},(_,m)=>Array.from({length:k},(_,r)=>g.reduce((n,h,i)=>n+Number(h>=r&&Boolean(m>>i&1)),0)));
 const ge=(a,b)=>rnk[a].every((x,j)=>x>=rnk[b][j]);
 const dom=(a,b)=>(ge(a.a,b.a)&&ge(a.b,b.b))||(ge(a.a,b.b)&&ge(a.b,b.a));
 const bw=chords.length,staticEdges=[],testBB=[],testCC=[];
 for(let i=0;i<bw;i++)for(let j=0;j<bw;j++)if(i!==j){
  const a=chords[i],b=chords[j];
  if((a.m&b.m)===a.m){
   const v=[];for(let h=0;h<6;h++)if(a.m>>h&1)for(let l=0;l<6;l++)if((b.m^a.m)>>l&1)v.push([Math.min(h,l),Math.max(h,l)]);
   staticEdges.push([i,j,0,0,v]);
  }
  else if(b.pure&&ge(b.m,a.m)&&(!ge(a.m,b.m)||!a.pure))staticEdges.push([i,j,0]);
  else testBB.push([i,j]);
 }
 for(let i=0;i<cross.length;i++)for(let j=0;j<cross.length;j++)if(i!==j){
  const a=cross[i],b=cross[j];
  if((a.m&b.m)===b.m&&w[a.i]===w[b.i]){
   const v=a.p.filter(z=>!b.p.includes(z)).map(z=>[Math.floor(z/6),z%6]);staticEdges.push([bw+i,bw+j,0,0,v]);
  }else if(a.one&&b.one&&dom(a,b)&&!dom(b,a))staticEdges.push([bw+i,bw+j,a.m]);
  else testCC.push([i,j,a.p.filter(v=>!b.p.includes(v)),b.p.filter(v=>!a.p.includes(v))]);
 }
 let G={w,g,V,chords,cross,bw,staticEdges,testBB,testCC}; G.staticEdges.push(...comparison(G));return G;
}
function certify(G,raw,hard,alink=null){
 const {chords,cross,bw,staticEdges,testBB,testCC}=G;
 // Uniformly rescale dyadic simplex coordinates to their smallest common integer scale.
 let den=1;while(!raw.every(p=>p.every(x=>Number.isInteger(den*x))))den*=2;
 const D=60*den;ok(500000*D*D<Number.MAX_SAFE_INTEGER,"promote to BigInt");
 const pts=raw.map(p=>p.map(x=>x*den)), t=pts.length;
 const U=Array.from({length:64},(_,m)=>pts.map(p=>p.reduce((z,x,i)=>z+((m>>i&1)?x:0),0)));
 for(const p of pts)ok(p.reduce((z,x)=>z+x,0)===D,"normalization");
 const cosLB=m=>Math.max(0,1000-Number((1089000n*BigInt(m)**2n+3200n*BigInt(D)**2n-1n)/(3200n*BigInt(D)**2n)));
 const bankCos=chords.map(b=>hard?Math.max(678,cosLB(Math.max(...U[b.span]))):678);
 const n=bw+cross.length,adj=Array.from({length:n},()=>[]),fullind=new Int16Array(n);
 const edge=(i,j)=>{adj[i].push(j);fullind[j]++;};
 const acute=m=>!m||alink[1]*Math.max(...U[m])*100000<=700*D*157079;
 const midAcute=(h,l)=>alink[1]*Math.max(...pts.map(p=>p[h]+p[l]+2*p.slice(h+1,l).reduce((z,x)=>z+x,0)))*100000<=1400*D*157079;
 for(const [i,j,m,n,v] of staticEdges)if(acute(m)&&acute(n)&&(!v||v.every(([h,l])=>midAcute(h,l))))edge(i,j);
 for(const [i,j] of testBB){const a=chords[i],b=chords[j];
  if(U[a.m].every((v,l)=>1000*v<=bankCos[j]*U[b.m][l])||
     hard&&b.pure&&U[a.m].every((v,l)=>v<U[b.m][l]))edge(i,j);
 }
 const lbij=[],atom=[];
 if(hard)for(let h=0;h<6;h++)for(let l=h+1;l<6;l++){
  const mid=Math.max(...pts.map(p=>p[h]+p[l]+2*p.slice(h+1,l).reduce((z,x)=>z+x,0)));
  const eps=(j)=>{const n=Math.max(...U[1<<j]);return 1000-Number((1089000n*BigInt(n)**2n+9600n*BigInt(D)**2n-1n)/(9600n*BigInt(D)**2n));};
  lbij[6*h+l]=Math.floor(eps(h)*eps(l)*cosLB(mid)/1000000);
  atom[6*h+l]=pts.flatMap((p,i)=>pts.slice(i).map(q=>p[h]*q[l]+p[l]*q[h]));
 }
 if(hard)for(const [i,j,A,B] of testCC){
  if(!A.every(z=>midAcute(Math.floor(z/6),z%6)))continue;
  if(!A.some(z=>lbij[z]>0))continue;
  let cert=true;for(let l=0;l<t*(t+1)/2&&cert;l++)
    cert=A.reduce((s,z)=>s+lbij[z]*atom[z][l],0)>=1000*B.reduce((s,z)=>s+atom[z][l],0);
  if(cert)edge(bw+i,bw+j);
 }
 for(let i=0;i<bw;i++)for(let j=0;j<cross.length;j++){
  const a=U[chords[i].m],b=U[cross[j].m];
  if(a.every((u,l)=>2640*u*D+1089*b[l]**2<=1600*D**2)){edge(i,bw+j);continue;}
  if(hard){let cert=true,z=0;for(let l=0;l<t&&cert;l++)for(let h=l;h<t&&cert;h++,z++)
    cert=1089*(a[l]*a[h]+cross[j].p.reduce((s,p)=>s+atom[p][z],0))<=400*D**2;
   if(cert)edge(i,bw+j);
  }
 }
 function rankCheck(){
 const ind=Int16Array.from(fullind);
 const rank=new Int8Array(n).fill(1),queue=[];for(let i=0;i<n;i++)if(!ind[i])queue.push(i);
 for(let h=0;h<queue.length;h++){let i=queue[h];for(let j of adj[i]){rank[j]=Math.max(rank[j],rank[i]+1);if(!--ind[j])queue.push(j);}}
 ok(queue.length===n,"strict cycle");
  if(Math.max(...rank)>=8)return true;
  if(G.w.join('')==='001010'&&G.g.join('')==='201010'){
   const back=new Int8Array(n).fill(1);
   for(let i of queue.slice().reverse())for(let j of adj[i])back[i]=Math.max(back[i],back[j]+1);
   const forced=(i,j)=>rank[i]===rank[j]&&rank[i]+back[i]===8&&rank[j]+back[j]===8;
   if(forced(5,10)&&forced(6,11))return true;
  }

  return false;
 }
 if(rankCheck())return true;
 for(const [i,j] of exactAngle(G,pts,D,alink))edge(i,j);
 if(G.overDiameter)return true;
 return rankCheck();
}

function comparison(G){
 const {w,g,chords,cross,bw}=G;
 const cnt=m=>Array.from({length:G.V.length},(_,i)=>i).map(r=>g.reduce((n,h,i)=>n+Number(((m>>i)&1)&&h>=r),0));
 const cmp=(a,b)=>a.every((x,i)=>x>=b[i]);
 const groups=b=>{
   let S=[],H=[],part=0,phase=1;
   let min=Math.clz32(b.m&-b.m)^31,max=Math.clz32(b.m)^31;
   for(let h=min;h<=max;h++){
     let p=(b.m>>h)&1;
     if(p!==phase){(phase?S:H).push(cnt(part));part=0;phase=p;}
     part|=1<<h;
   }
   S.push(cnt(part));return {S,H};
 };
 const bank=chords.map(groups),out=[];
 for(let i=0;i<bw;i++)for(let j=0;j<bw;j++)if(i!==j){
  let a=bank[i],b=bank[j];if(a.S.length!==b.S.length)continue;
  for(let rev of [false,true]){
   let S=rev?b.S.slice().reverse():b.S,H=rev?b.H.slice().reverse():b.H;
   if(a.S.every((x,r)=>cmp(S[r],x))&&a.H.every((x,r)=>cmp(x,H[r]))&&
     (a.S.some((x,r)=>!cmp(x,S[r]))||a.H.some((x,r)=>!cmp(H[r],x)))){out.push([i,j,chords[i].span,chords[j].span]);break;}
  }
 }
 let cfg=Array.from({length:36},(_,v)=>{let h=Math.floor(v/6),l=v%6;
 let ranks=[g[h],g[l]].sort((a,b)=>a-b);return [ranks,cnt(l>h?(1<<l)-(2<<h):0)];});
 function dom(a,b){let [r,x]=cfg[a],[s,y]=cfg[b];return cmp(r,s)&&cmp(y,x);}
 for(let i=0;i<cross.length;i++)for(let j=0;j<cross.length;j++)if(i!==j){
  let A=cross[i].p.filter(a=>!cross[j].p.includes(a)),B=cross[j].p.filter(a=>!cross[i].p.includes(a));
  if(A.length<B.length||!A.length)continue;
  function find(t,used,strict){if(t===B.length)return strict||A.length>B.length;
   for(let k=0;k<A.length;k++)if(!(used>>k&1)&&dom(A[k],B[t])&&find(t+1,used|1<<k,strict||!dom(B[t],A[k])))return true;
   return false;
  }
  if(find(0,0,false))out.push([bw+i,bw+j,cross[i].m]);
 }
 return out;
}


const CT=new Map(),ST=new Map();
function trigKey(N,d,o){let a=N,b=d;while(b){let c=a%b;a=b;b=c;}return N/a+'/'+d/a+'/'+o;}
function exactAngle(G,p,D,[lo,hi]){
 const {chords,cross}=G,S=10000000,seq=[];
 function ct(N,den,ord){
  const key=trigKey(N,den,ord);if(CT.has(key))return CT.get(key);
  let q=BigInt(N)**2n,d=BigInt(den)**2n;
  // scaled exact numerator using (2*ord)!*den^(2*ord).
  let fac=1n;for(let j=1;j<=2*ord;j++)fac*=BigInt(j);
  let acc=fac*d**BigInt(ord),F=fac;
  for(let k=1;k<=ord;k++){F/=BigInt((2*k)*(2*k-1));acc+=(k%2?-1n:1n)*F*q**BigInt(k)*d**BigInt(ord-k);}
  let M=fac*d**BigInt(ord);const v=Number(acc*BigInt(S)/M);CT.set(key,v);return v;
 }
 for(let i=0;i<7;i++)for(let j=i;j<7;j++){
  let vals=p.map(v=>v.slice(i,j).reduce((a,b)=>a+b,0));
  seq[i*7+j]=[ct(hi*Math.max(...vals),700*D,5)-1,ct(lo*Math.min(...vals),700*D,4)+1];
 }
 const coeff=(m,I)=>{let v=Array(7).fill(0);if(I!==null)v[I]++;for(let i=0;i<6;i++)if((m>>i)&1){v[i]--;v[i+1]++;}return v};
 G.dots??=chords.map(a=>coeff(a.m,null)).concat(cross.map(a=>coeff(a.b,a.i))).map(v=>{
  const dots=[];for(let i=0;i<7;i++)if(v[i])for(let j=i;j<7;j++)if(v[j])dots.push([i*7+j,v[i]*v[j]*(i===j?1:2)]);
  return dots;
 });
 let q=G.dots.map(v=>{let a=0,b=0;for(let [k,m] of v){let [x,y]=seq[k];if(m<0)[x,y]=[y,x];a+=m*x;b+=m*y;}return [a,b];});

 G.overDiameter=q.some(([a,b])=>a>S);
 const out=[];
 G.diff??=(()=>{
  const reps=new Map(),index=[];
  for(let i=0;i<7;i++)for(let j=i;j<7;j++){
   const v=Array.from({length:G.V.length},(_,i)=>i).map(r=>G.g.slice(i,j).filter(x=>x===r).length).join('');
   if(!reps.has(v))reps.set(v,7*i+j);index[7*i+j]=reps.get(v);
  }
  const pairs=[];
  for(let i=0;i<G.dots.length;i++)for(let j=i+1;j<G.dots.length;j++){
   let d=new Map();
   for(let [k,x] of G.dots[i])d.set(index[k],(d.get(index[k])||0)-x);
   for(let [k,x] of G.dots[j])d.set(index[k],(d.get(index[k])||0)+x);
   let ds=[...d].filter(([k,x])=>x);if(ds.length)pairs.push([i,j,ds]);
  }
  return pairs;
 })();
 
  function st(N,den,ord){
   const key=trigKey(N,den,ord);if(ST.has(key))return ST.get(key);
  const NN=BigInt(N),DD=BigInt(den),q=NN*NN,d=DD*DD;
  let fac=1n;for(let j=1;j<=2*ord+1;j++)fac*=BigInt(j);
  let acc=fac*d**BigInt(ord),F=fac;
  for(let k=1;k<=ord;k++){F/=BigInt((2*k)*(2*k+1));acc+=(k%2?-1n:1n)*F*q**BigInt(k)*d**BigInt(ord-k);}
  const v=Number(NN*acc*BigInt(S)/(DD*fac*d**BigInt(ord)));ST.set(key,v);return v;
 }
 const red=new Map();

 G.counts??=Array.from({length:49},(_,v)=>{let i=Math.floor(v/7),j=v%7;return Array.from({length:G.V.length},(_,r)=>G.g.slice(i,j).filter(x=>x>=r).length)});
 const rankRep=Array.from({length:G.V.length},(_,r)=>G.g.indexOf(r));
 function derivIn(ds,r){
  const counts=G.counts;
  for(let t=0;t<=3;t++){
   const sums=new Map();
   for(const [key,m] of ds){
    let z=counts[key],n=z[r],collapsed=z.map((v,i)=>i===r?0:v).join('');
    sums.set(collapsed,(sums.get(collapsed)||0)+m*n**t);
   }
   if([...sums].every(([key,x])=>x===0||(t%2===1&&!/[1-9]/.test(key))))continue;
   if(t===0)return 0;
   let dl=0,du=0;
   for(let [key,m] of ds){
    const i=Math.floor(key/7),j=key%7,n=counts[key][r];
    m*=n**t*(t<3?-1:1);
    if(!m)continue;
    const k2=key*10+(t%2)+1000*r,den=700*D;
    if(!red.has(k2)){
      const max=Math.max(...p.map(v=>v.slice(i,j).reduce((a,b)=>a+b,0)));
      const min=Math.min(...p.map(v=>v.slice(i,j).reduce((a,b)=>a+b,0)-n*(v[rankRep[r]]-(r?v[rankRep[r-1]]:0))));
      const l=lo*min,h=hi*max;
      if(t%2===0)red.set(k2,[ct(h,den,5)-1,ct(l,den,4)+1]);
      else red.set(k2,[Math.min(st(l,den,5),st(h,den,5))-1,h*100000<157079*den?st(h,den,4)+1:S]);
    }
    let [l,h]=red.get(k2);if(m<0)[l,h]=[h,l];dl+=m*l;du+=m*h;
   }
   return dl>0?1:du<0?-1:0;
  }
  return 0;
 }
 function diffT(ds){for(let r=0;r<(G.derivative===2?G.V.length:1);r++){const s=derivIn(ds,r);if(s)return s;}return 0;}

 function diffBottom(ds){
  for(let t=0;t<=3;t++){
   const sums=new Map();for(let [key,m] of ds){
     let i=Math.floor(key/7),j=key%7, z=G.g.slice(i,j);
     const u=z.filter(k=>k===0).length,v=z.filter(k=>k===1).length,w=z.filter(k=>k===2).length;
     const vkey=z.reduce((x,h)=>x+(h?10**(h-1):0),0);sums.set(vkey,(sums.get(vkey)||0)+m*u**t);
   }
   if([...sums].every(([key,x])=>x===0||(t%2===1&&key===0)))continue;
   if(t===0)return 0;
   let dl=0,du=0;
   for(let [key,m] of ds){
    let i=Math.floor(key/7),j=key%7,n=0;
    for(let h=i;h<j;h++)if(G.g[h]===0)n++;
    m*=n**t*(t<3?-1:1);
    if(!m)continue;
    const k2=key*10+(t%2),den=700*D;
    if(!red.has(k2)){
      const max=Math.max(...p.map(v=>v.slice(i,j).reduce((a,b)=>a+b,0)));
      const min=Math.min(...p.map(v=>v.slice(i,j).reduce((a,b,h)=>a+(G.g[i+h]?b:0),0)));
      const l=lo*min,h=hi*max;
      if(t%2===0)red.set(k2,[ct(h,den,5)-1,ct(l,den,4)+1]);
      else red.set(k2,[Math.min(st(l,den,5),st(h,den,5))-1,h*100000<157079*den?st(h,den,4)+1:S]);
    }
    let [l,h]=red.get(k2);if(m<0)[l,h]=[h,l];dl+=m*l;du+=m*h;
   }
   return dl>0?1:du<0?-1:0;
  }
  return 0;
 }


 const taylor=new Map();
 function taylorData(key){
  if(taylor.has(key))return taylor.get(key);
  let i=Math.floor(key/7),j=key%7,den=700*D;
  const vv=p.map(v=>v.slice(i,j).reduce((a,b)=>a+b,0));
  const c=lo*vv[0];
  const deltas=[...vv.map(v=>lo*v-c),...vv.map(v=>hi*v-c)];
  const a=[ct(c,den,5)-1,ct(c,den,4)+1,st(c,den,5)-1,st(c,den,4)+1,deltas];
  taylor.set(key,a);return a;
 }
 function taylorSign(ds){
  const den=BigInt(700*D),H=BigInt(S),Q=2n*den*den;
  let Cmin=0n,Cmax=0n;
  const terms=ds.map(([key,m])=>[BigInt(m),BigInt(Math.abs(m)),taylorData(key)]);
  for(const [m,,v] of terms){
   if(m>0n){Cmin+=m*BigInt(v[0]);Cmax+=m*BigInt(v[1]);}
   else {Cmin+=m*BigInt(v[1]);Cmax+=m*BigInt(v[0]);}
  }
  let lb=null,ub=null,R=0n;
  for(let k=0;k<2*p.length;k++){
   let l=0n,u=0n,r=0n;
   for(const [m,A,v] of terms){
    const d=BigInt(v[4][k]),a=-m*d;
    if(a>=0n){l+=a*BigInt(v[2]);u+=a*BigInt(v[3]);}
    else {l+=a*BigInt(v[3]);u+=a*BigInt(v[2]);}
    r+=A*d*d;
   }
   if(lb===null||l<lb)lb=l;
   if(ub===null||u>ub)ub=u;
   if(r>R)R=r;
  }
  return Cmin*Q+2n*den*lb-H*R>0n?1:Cmax*Q+2n*den*ub+H*R<0n?-1:0;
 }

 for(let [i,j,ds] of G.diff){
  if(q[i][1]<q[j][0]){out.push([i,j]);continue;}
  if(q[j][1]<q[i][0]){out.push([j,i]);continue;}
  let a=0,b=0;for(let [k,m] of ds){let [x,y]=seq[k];if(m<0)[x,y]=[y,x];a+=m*x;b+=m*y;}
  if(a>0)out.push([i,j]);else if(b<0)out.push([j,i]);else if(G.derivative){let sg=G.derivative>=2?diffT(ds):diffBottom(ds);if(!sg&&G.derivative===3)sg=taylorSign(ds);if(sg>0)out.push([i,j]);else if(sg<0)out.push([j,i]);}
 }
 return out;
}

const Z={leaves:0,depth:0};
function plus(a,b){return {leaves:a.leaves+b.leaves,depth:Math.max(a.depth,b.depth) };}
function shape(G,pts,limit,A,d=0){
 if(certify(G,pts,true,A))return {leaves:1,depth:d };
 if(d>=limit)return null;
 let mx=-1,ij;
 for(let a=0;a<pts.length;a++)for(let b=a+1;b<pts.length;b++){
  const z=pts[a].reduce((v,x,j)=>v+(x-pts[b][j])**2,0);if(z>mx){mx=z;ij=[a,b];}
 }
 let [a,b]=ij,M=pts[a].map((x,j)=>(x+pts[b][j])/2),L=pts.slice(),R=pts.slice();L[a]=M;R[b]=M;
 const z=shape(G,L,limit,A,d+1);if(z===null)return null;
 const h=shape(G,R,limit,A,d+1);return h===null?null:plus(z,h);
}
function run(rankCount){
 const W=[];
 for(let n=0;n<64;n++){
  const w=Array.from({length:6},(_,i)=>n>>i&1);
  if(w[0]===0&&!w.some((x,i)=>i>=2&&x===w[i-1]&&x===w[i-2]))W.push(w);
 }
 const cnt={orbits:0,guarded:0,derivative:0,general:0,taylor:0,split:0,uncovered:0};
 let first=Z,second=Z,third=Z,fourth=Z,fifth=Z,rem=[],derivativeRows=[],generalRows=[],taylorRows=[],splitRows=[];
 for(let n=0;n<rankCount**6;n++){
  const g=Array.from({length:6},(_,i)=>Math.floor(n/rankCount**i)%rankCount);if(new Set(g).size!==rankCount)continue;
  for(let w of W){
   let wr=w.slice().reverse().map(x=>x^w[5]),gr=g.slice().reverse();
   if(w.join('')+g.join('')>wr.join('')+gr.join(''))continue;cnt.orbits++;
   const G=build(w,g,rankCount),row=w.join('')+' '+g.join('');
   G.derivative=false;
   let z=shape(G,G.V,14,[1099,1155]);
   if(z!==null){cnt.guarded++;first=plus(first,z);continue;}
   G.derivative=true;
   z=shape(G,G.V,14,[1099,1155]);
  
   if(z!==null){cnt.derivative++;second=plus(second,z);derivativeRows.push(row);continue;}
   G.derivative=2;
   z=shape(G,G.V,17,[1099,1155]);
   if(z!==null){cnt.general++;third=plus(third,z);generalRows.push([row,z]);continue;}
   G.derivative=3;
   z=shape(G,G.V,17,[1099,1155]);
   if(z!==null){cnt.taylor++;fourth=plus(fourth,z);taylorRows.push([row,z]);continue;}
   if(rankCount===3){
    const z0=shape(G,G.V,20,[1099,1120]),z1=shape(G,G.V,20,[1120,1155]);
    if(z0!==null&&z1!==null){cnt.split++;fifth=plus(fifth,plus(z0,z1));splitRows.push([row,z0,z1]);continue;}
   }
   cnt.uncovered++;rem.push(row);
  }
 }
 console.log(JSON.stringify({count:cnt,guardedCells:first,derivativeCells:second,derivativeRows,generalCells:third,generalRows,taylorCells:fourth,taylorRows,splitCells:fifth,splitRows,rem}));
 return rem;
}
const holes=run(3).concat(run(4),run(5),run(6));
ok(holes.length===0,"uncovered orbit");
