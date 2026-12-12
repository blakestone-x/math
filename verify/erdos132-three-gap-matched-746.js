"use strict";
// Node 18+. Uniform angular proof: no pointwise samples of angles or lengths.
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
function certify(G,raw,hard){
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
 const rank=new Int8Array(n).fill(1),queue=[];for(let i=0;i<n;i++)if(!ind[i])queue.push(i);
 for(let h=0;h<queue.length;h++){let i=queue[h];for(let j of adj[i]){rank[j]=Math.max(rank[j],rank[i]+1);if(!--ind[j])queue.push(j);}}
 ok(queue.length===n,"strict cycle");return Math.max(...rank)>=8;
}
function run(k){
 const W=[];for(let m=0;m<64;m++){
  const w=Array.from({length:6},(_,i)=>m>>i&1);
  if(!w.some((c,i)=>i>=2&&c===w[i-1]&&c===w[i-2]))W.push(w);
 }
 const residual=[]; const cnt={total:0,saturation:0,fast:0,hard:0,uncovered:0,leaves:0,depth:0};
 for(let n=0;n<k**6;n++){
  let tmp=n;const g=Array.from({length:6},()=>{let v=tmp%k;tmp=Math.floor(tmp/k);return v;});
  if(new Set(g).size!==k)continue;
  for(let w of W){if(w[0])continue;let wr=w.slice().reverse().map(x=>x^w[5]),gr=g.slice().reverse();if(w.join('')+g.join('')>wr.join('')+gr.join(''))continue;cnt.total++;
   const sizes=[0,1].map(b=>{const list=g.filter((x,i)=>w[i]===b);return list.length+Math.max(...list);});
   if(Math.max(...sizes)>=8||Math.min(...sizes)===7){cnt.saturation++;continue;}
   const G=build(w,g,k);
   if(certify(G,G.V,false)){cnt.fast++;continue;}
   function split(pts,depth){
    if(certify(G,pts,true)){cnt.leaves++;cnt.depth=Math.max(cnt.depth,depth);return true;}
    if(depth>=14)return false;
    let mx=-1,ij;for(let a=0;a<pts.length;a++)for(let b=a+1;b<pts.length;b++){
     const d=pts[a].reduce((z,x,j)=>z+(x-pts[b][j])**2,0);
     if(d>mx){mx=d;ij=[a,b];}
    }
    const [a,b]=ij,mid=pts[a].map((x,j)=>(x+pts[b][j])/2);
    const L=pts.slice(),R=pts.slice();L[a]=mid;R[b]=mid;
    return split(L,depth+1)&&split(R,depth+1);
   }
   if(split(G.V,0))cnt.hard++;else{cnt.uncovered++;residual.push(w.join('')+' '+g.join(''));}
  }
 }
 console.log(JSON.stringify({k,...cnt,residual}));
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

run(3);
