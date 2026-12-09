"use strict";
// Node 18+. Rational Cartesian aperture/shape coverage, with one exact forced-tie identity.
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
  if((a.m&b.m)===a.m||b.pure&&ge(b.m,a.m)&&(!ge(a.m,b.m)||!a.pure))staticEdges.push([i,j]);
  else testBB.push([i,j]);
 }
 for(let i=0;i<cross.length;i++)for(let j=0;j<cross.length;j++)if(i!==j){
  const a=cross[i],b=cross[j];
  if((a.m&b.m)===b.m&&w[a.i]===w[b.i]||a.one&&b.one&&dom(a,b)&&!dom(b,a))staticEdges.push([bw+i,bw+j]);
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
 const cosLB=m=>Math.max(0,1000-Number((121000n*BigInt(m)**2n+392n*BigInt(D)**2n-1n)/(392n*BigInt(D)**2n)));
 const bankCos=chords.map(b=>hard?Math.max(707,cosLB(Math.max(...U[b.span]))):707);
 const n=bw+cross.length,adj=Array.from({length:n},()=>[]),ind=new Int16Array(n);
 const edge=(i,j)=>{adj[i].push(j);ind[j]++;};
 for(const [i,j] of staticEdges)edge(i,j);
 for(const [i,j] of testBB){const a=chords[i],b=chords[j];
  if(U[a.m].every((v,l)=>1000*v<=bankCos[j]*U[b.m][l])||
     hard&&b.pure&&U[a.m].every((v,l)=>v<U[b.m][l]))edge(i,j);
 }
 const lbij=[],atom=[];
 if(hard)for(let h=0;h<6;h++)for(let l=h+1;l<6;l++){
  const mid=Math.max(...pts.map(p=>p[h]+p[l]+2*p.slice(h+1,l).reduce((z,x)=>z+x,0)));
  const eps=(j)=>{const n=Math.max(...U[1<<j]);return 1000-Number((121000n*BigInt(n)**2n+1176n*BigInt(D)**2n-1n)/(1176n*BigInt(D)**2n));};
  lbij[6*h+l]=Math.floor(eps(h)*eps(l)*cosLB(mid)/1000000);
  atom[6*h+l]=pts.flatMap((p,i)=>pts.slice(i).map(q=>p[h]*q[l]+p[l]*q[h]));
 }
 if(hard)for(const [i,j,A,B] of testCC){
  if(!A.some(z=>lbij[z]>0))continue;
  let cert=true;for(let l=0;l<t*(t+1)/2&&cert;l++)
    cert=A.reduce((s,z)=>s+lbij[z]*atom[z][l],0)>=1000*B.reduce((s,z)=>s+atom[z][l],0);
  if(cert)edge(bw+i,bw+j);
 }
 for(let i=0;i<bw;i++)for(let j=0;j<cross.length;j++){
  const a=U[chords[i].m],b=U[cross[j].m];
  if(a.every((u,l)=>308*u*D+121*b[l]**2<=196*D**2)){edge(i,bw+j);continue;}
  if(hard){let cert=true,z=0;for(let l=0;l<t&&cert;l++)for(let h=l;h<t&&cert;h++,z++)
    cert=121*(a[l]*a[h]+cross[j].p.reduce((s,p)=>s+atom[p][z],0))<=49*D**2;
   if(cert)edge(i,bw+j);
  }
 }
 G.usedTie=false;
 if(alink)for(const [i,j] of exactAngle(G,pts,D,alink))edge(i,j);
 const rank=new Int8Array(n).fill(1),queue=[];for(let i=0;i<n;i++)if(!ind[i])queue.push(i);
 for(let h=0;h<queue.length;h++){let i=queue[h];for(let j of adj[i]){rank[j]=Math.max(rank[j],rank[i]+1);if(!--ind[j])queue.push(j);}}
 ok(queue.length===n,"strict cycle");if(Math.max(...rank)<8){let back=new Int8Array(n).fill(1);for(let i of queue.slice().reverse())for(let j of adj[i])back[i]=Math.max(back[i],back[j]+1);let ties=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)if(rank[i]===rank[j]&&rank[i]+back[i]===8&&rank[j]+back[j]===8)ties.push([i,j]);G.last={height:Math.max(...rank),ties,rank:Array.from(rank)};if(G.allowTies&&G.w.join('')==='001010'&&G.g.join('')==='201010'&&ties.some(([i,j])=>i===5&&j===10)&&ties.some(([i,j])=>i===6&&j===11)){G.usedTie=true;return true;}}return Math.max(...rank)>=8;
}

function comparison(G){
 const {w,g,chords,cross,bw}=G;
 const cnt=m=>[0,1,2].map(r=>g.reduce((n,h,i)=>n+Number(((m>>i)&1)&&h>=r),0));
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
     (a.S.some((x,r)=>!cmp(x,S[r]))||a.H.some((x,r)=>!cmp(H[r],x)))){out.push([i,j]);break;}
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
  if(find(0,0,false))out.push([bw+i,bw+j]);
 }
 return out;
}


function exactAngle(G,p,D,[lo,hi]){
 const {chords,cross}=G,S=10000000,seq=[];
 function ct(N,den,ord){
  let q=BigInt(N)**2n,d=BigInt(den)**2n;
  // scaled exact numerator using (2*ord)!*den^(2*ord).
  let fac=1n;for(let j=1;j<=2*ord;j++)fac*=BigInt(j);
  let acc=fac*d**BigInt(ord),F=fac;
  for(let k=1;k<=ord;k++){F/=BigInt((2*k)*(2*k-1));acc+=(k%2?-1n:1n)*F*q**BigInt(k)*d**BigInt(ord-k);}
  let M=fac*d**BigInt(ord);return Number(acc*BigInt(S)/M);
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

 const out=[];
 G.diff??=(()=>{
  const reps=new Map(),index=[];
  for(let i=0;i<7;i++)for(let j=i;j<7;j++){
   const v=[0,1,2].map(r=>G.g.slice(i,j).filter(x=>x===r).length).join('');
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
 for(let [i,j,ds] of G.diff){
  if(q[i][1]<q[j][0]){out.push([i,j]);continue;}
  if(q[j][1]<q[i][0]){out.push([j,i]);continue;}
  let a=0,b=0;for(let [k,m] of ds){let [x,y]=seq[k];if(m<0)[x,y]=[y,x];a+=m*x;b+=m*y;}
  if(a>0)out.push([i,j]);else if(b<0)out.push([j,i]);
 }
 return out;
}

const Z={leaves:0,depth:0,ties:0};
function plus(a,b){return {leaves:a.leaves+b.leaves,depth:Math.max(a.depth,b.depth),ties:a.ties+b.ties};}
function shape(G,pts,limit,A,d=0){
 if(certify(G,pts,true,A))return {leaves:1,depth:d,ties:Number(G.usedTie)};
 if(d>=limit)return null;
 let mx=-1,ij;
 for(let a=0;a<pts.length;a++)for(let b=a+1;b<pts.length;b++){
  const z=pts[a].reduce((v,x,j)=>v+(x-pts[b][j])**2,0);if(z>mx){mx=z;ij=[a,b];}
 }
 let [a,b]=ij,M=pts[a].map((x,j)=>(x+pts[b][j])/2),L=pts.slice(),R=pts.slice();L[a]=M;R[b]=M;
 const z=shape(G,L,limit,A,d+1);if(z===null)return null;
 const h=shape(G,R,limit,A,d+1);return h===null?null:plus(z,h);
}
function aperture(G,lo,hi,cap,split){
 const z=shape(G,G.V,cap,[lo,hi]);if(z!==null)return z;
 if(!split||hi-lo===1)return null;
 const m=Math.floor((lo+hi)/2),L=aperture(G,lo,m,cap,split);
 if(L===null)return null;
 const R=aperture(G,m,hi,cap,split);return R===null?null:plus(L,R);
}
function coverAngle(G,cap,split){
 let Z0=Z;for(let t=700;t<1100;t+=10){
   const B=aperture(G,t,t+10,cap,split);if(B===null)return null;Z0=plus(Z0,B);
 }return Z0;
}
function run(){
 const W=[];
 for(let n=0;n<64;n++){
  const w=Array.from({length:6},(_,i)=>n>>i&1);
  if(w[0]===0&&!w.some((x,i)=>i>=2&&x===w[i-1]&&x===w[i-2]))W.push(w);
 }
 const cnt={orbits:0,fast:0,uniform:0,angle14:0,angle18:0,uncovered:0};
 let first=Z,second=Z,third=Z,rem=[],angleOnly=[],fineOnly=[];
 for(let n=0;n<3**6;n++){
  const g=Array.from({length:6},(_,i)=>Math.floor(n/3**i)%3);if(new Set(g).size!==3)continue;
  for(let w of W){
   let wr=w.slice().reverse().map(x=>x^w[5]),gr=g.slice().reverse();
   if(w.join('')+g.join('')>wr.join('')+gr.join(''))continue;cnt.orbits++;
   const G=build(w,g,3),row=w.join('')+' '+g.join('');
   if(certify(G,G.V,false)){cnt.fast++;continue;}
   // The forced-tie relation is disabled in the initial uniform replay.
   G.allowTies=false;
   let z=shape(G,G.V,14,null);
   if(z!==null){cnt.uniform++;first=plus(first,z);continue;}
   G.allowTies=true;
   z=coverAngle(G,14,false);
   if(z!==null){cnt.angle14++;second=plus(second,z);angleOnly.push(row);continue;}
   z=coverAngle(G,18,true);
   if(z!==null){cnt.angle18++;third=plus(third,z);fineOnly.push(row);continue;}
   cnt.uncovered++;rem.push(row);
  }
 }
 console.log(JSON.stringify({count:cnt,shape:first,coarsePrisms:second,finePrisms:third,angleOnly,fineOnly,rem}));
 ok(cnt.orbits===3525&&cnt.uncovered===0,"not exhaustive");
}
run();
