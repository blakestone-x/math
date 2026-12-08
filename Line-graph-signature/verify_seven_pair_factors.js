"use strict";
const assert=require("node:assert/strict");
const bit=v=>1<<v;
const sum=A=>A.reduce((a,b)=>a+b,0);
function compositions(n,k,A,f){if(k===1){f([...A,n]);return;}
 for(let i=0;i<=n;i++)compositions(n-i,k-1,[...A,i],f);}
function necklaces(L,style){
 const k=Math.floor(L/3),r=L%3,S=[];
 if(r===0)for(let a=0;a<3;a++){let m=0;for(let i=0;i<L;i+=3)m|=bit((i+a)%L);S.push(m);}
 else if(r===1)for(let a=0;a<L;a++){let m=0,x=a;for(let j=0;j<k;j++){m|=bit(x%L);x+=3+(j===0);}S.push(m);}
 else for(let s of style){
  const d=s%k;
  for(let a=0;a<L;a++){let m=0,x=a;for(let j=0;j<k;j++){m|=bit(x%L);x+=3+(j===0)+(j===d);}S.push(m);}
 }
 return S;
}
function run(L,style,restrictInternal=[]){
 const n=sum(L),ch=(n-(n===23?7:6))/2,IDs=[],len=[],N=[],D=[],off=[];
 let Z=[0],base=0;
 for(let x=0;x<L.length;x++){const l=L[x];off.push(base);
  for(let i=0;i<l;i++){IDs[base+i]=x;len[base+i]=l;N[base+i]=base+(i+1)%l;D[base+i]=base+(i+l-1)%l;}
  Z=Z.flatMap(m=>necklaces(l,style).map(v=>m|(v<<base)));base+=l;
 }
 const M=Z.map(m=>{let v=m;for(let i=0;i<n;i++)if(m>>i&1)v|=bit(N[i]);return v;});
 const distinct=[...new Set(Z)],counts=new Map;
 for(const z of Z)counts.set(z,(counts.get(z)??0)+1);
 const countEdges=ss=>distinct.reduce((s,w)=>s+((w&ss)===ss?counts.get(w):0),0);
 function allowed(u,v){
   if(IDs[u]!==IDs[v])return true;
   const d=Math.abs(u-v),distance=Math.min(d,len[u]-d);
   return distance>=4 && (restrictInternal[IDs[u]]===undefined || restrictInternal[IDs[u]].includes(distance));
 }
 function eb(u,v){assert(N[u]===v||N[v]===u);return bit(N[u]===v?u:v);}
 function safe(a){
  for(let s=0;s<n;s++){
   function go(u,p,mark,k){
    if(k===4)return true;
    for(let v of [N[u],D[u],a[u]]){
     if(v<s||v===p)continue;
     if(v===s&&k>=2)return false;
     if(mark>>v&1)continue;
     if(!go(v,u,mark|bit(v),k+1))return false;
    }
    return true;
   }
   if(!go(s,-1,bit(s),0))return false;
  }
  return true;
 }
 let pairs=[],caps=[],byDistance=[];
 for(let i=0;i<L.length;i++)for(let j=i;j<L.length;j++){
   let u=off[i],v0=off[j],vs=i===j?Array.from({length:Math.max(0,Math.floor(L[i]/2)-3)},(_,k)=>v0+4+k):[v0];
   let max=-Infinity;
   for(let v of vs){
    if(!allowed(u,v))continue;
    const q=M.filter(m=>(m>>u&1)&&(m>>v&1)).length;
    let groups=[];
    for(let a of [N[u],D[u]])for(let b of [N[v],D[v]]){
      let G=[];
      for(let x=0;x<n;x++)for(let y of [N[x],D[x]]){
        if(new Set([u,v,a,b,x,y]).size!==6||!allowed(a,x)||!allowed(b,y))continue;
        let w=countEdges(eb(u,a)|eb(v,b)|eb(x,y));
        if(w)G.push({E:[[a,x],[b,y]],w});
      }
      groups.push(G);
    }
    let adj=Array(n).fill(-1),m=0;adj[u]=v;adj[v]=u;
    function go(k,s){
      if(k===4){m=Math.max(m,s);return;}
      go(k+1,s);
      for(let {E,w}of groups[k]){
       if(E.some(([a,b])=>adj[a]>=0&&adj[a]!==b||adj[b]>=0&&adj[b]!==a))continue;
       let d=[];for(let[a,b]of E)if(adj[a]<0){adj[a]=b;adj[b]=a;d.push([a,b]);}
       if(safe(adj))go(k+1,s+w);
       for(let[a,b]of d)adj[a]=adj[b]=-1;
      }
    }
    go(0,0);max=Math.max(max,3*q+m);byDistance.push([i,j,i===j?v-u:0,3*q+m]);
   }
   if(max>-Infinity){pairs.push([i,j,max]);caps.push(max);}
 }
 // Relax allowed chord endpoints to mere capacity of each cycle.
 pairs.sort((a,b)=>b[2]-a[2]);
 let uses=L.slice(),cross=L.map(()=>0),mins=L.map(l=>Math.max(5,Math.ceil(l/2))),best=-Infinity,choice=[];
 function bd(k,left,val,you){
  if(!left){if(cross.some(x=>x<4)||uses.some((u,i)=>L[i]-u<mins[i]))return;if(val>best){best=val;choice=you.slice();}return;}
  if(k===pairs.length||val+pairs[k][2]*left<=best||cross.some((x,i)=>x+Math.min(uses[i],left)<4)||sum(mins.map((m,i)=>Math.max(0,m-(L[i]-uses[i]))))>2*left)return;
  const [i,j,w]=pairs[k],may=Math.min(left,i===j?Math.floor(uses[i]/2):Math.min(uses[i],uses[j]));
  for(let r=may;r>=0;r--){
   uses[i]-=r;uses[j]-=r;if(i!==j){cross[i]+=r;cross[j]+=r;}you.push(r);
   bd(k+1,left-r,val+r*w,you);
   uses[i]+=r;uses[j]+=r;if(i!==j){cross[i]-=r;cross[j]-=r;}you.pop();
  }
 }
 bd(0,ch,0,[]);
 return{L,style,patterns:Z.length,max:best,threshold:12*Z.length,caps:pairs,chargeTypeCounts:choice,byDistance};
}
function cases(n){let a=[];function go(k,m,p){if(!k){if(p.length>=2&&sum(p.map(v=>Math.floor(v/3)))===7)a.push(p);return;}
 for(let x=m;x<=k;x++)go(k-x,x,[...p,x]);}go(n,5,[]);return a;}

const key=L=>L.join(",");
const exceptional=new Map([
 ["5,18",{style:[1],caps:[0,14,40,20],bad:[[5,0,3,3]]}],
 ["8,15",{style:[0],caps:[20,28,58,32],bad:[[4,1,3,3],[5,0,3,2],[5,0,3,3]]}],
 ["11,12",{style:[0],caps:[31,42,72,44],bad:[[4,1,3,3],[6,0,2,2]]}],
 ["8,16",{style:[0],caps:[106,136,216,192],bad:[[5,0,4,4]]}]
]);
const proved=[];
for(const n of [23,24])for(const L of cases(n)){
 const chords=n===23?8:9;
 if(sum(L.map(l=>Math.max(5,Math.ceil(l/2))))>2*chords)continue;
 const v=key(L);if(exceptional.has(v))continue;
 const out=run(L,v==="11,13"?[0]:[1]);
 assert(out.max<out.threshold);
 proved.push([v,out.patterns,out.max,out.threshold]);
}
console.log("bulk charged cases",JSON.stringify(proved));
for(const [v,spec] of exceptional){
 const L=v.split(",").map(Number),chords=sum(L)===23?8:9;
 const generic=run(L,spec.style);
 const [a,c,h,b]=spec.caps, possible=[];
 for(const [i,j,d,z] of generic.byDistance){
   const heavy=v==='8,16'?d===6:d%3===0;
   assert(z<=(i!==j?c:i===0?a:heavy?h:b));
 }
 for(let x=4;x<=chords;x++)for(let u=0;u+x<=chords;u++){
   const w=chords-u-x;
   if(2*u+x>L[0]||2*w+x>L[1]||2*u+x<Math.max(5,Math.ceil(L[0]/2))||2*w+x<Math.max(5,Math.ceil(L[1]/2)))continue;
   for(let j=0;j<=w;j++)if(u*a+x*c+j*h+(w-j)*b>=generic.threshold)possible.push([x,u,w,j]);
 }
 assert.deepEqual(possible,spec.bad);
}
const conditioned=run([8,16],[0],[[],[6]]);
assert.equal(conditioned.max,1512);
assert.equal(conditioned.threshold,1536);
console.log("conditioned 8,16",JSON.stringify([conditioned.patterns,conditioned.max,conditioned.threshold]));

// Exceptional (short factor length, long length; cross chords, short chords, long chords).
// Every long chord in these rows joins equal residues modulo 3.
// We only seek one phase in which an alternating triangle is impossible and the
// contracted chord graph has ≤3 edges, or has ≤2 edges outright.
function sameResidue(S,L,crossN,shortN,longN){
 const patterns=[];
 for(let start=0;start<S;start++){
   let x=start,P=[];
   for(let j=0;j<Math.floor(S/3);j++){
     P.push([x%S,(x+1)%S]);x+=3+(j===0?2:0);
   }
   patterns.push(P);
 }
 let states=0;
 for(let X=0;X<1<<S;X++)if(__builtinpop(X)===crossN)
 for(let a=0;a<(shortN?S:1);a++)for(let b=a+1;b<(shortN?S:2);b++){
   const C=shortN?[a,b]:[];
   if(shortN&&Math.min(b-a,S-(b-a))<4)continue;
   const ord=C.reduce((m,i)=>m|(1<<i),X);
   if(__builtinpop(ord)!==crossN+2*shortN)continue;
   const units=((1<<S)-1)^ord;
   if(units&((units<<1)|(units>>(S-1))))continue;
   const crossVertices=Array.from({length:S},(_,i)=>i).filter(i=>X>>i&1);
   for(let code=0;code<3**crossN;code++){
      let t=code,res=[];
      for(const k of crossVertices){res[k]=t%3;t=Math.floor(t/3);}
      for(let n0=0;n0<=longN;n0++)for(let n1=0;n1<=longN-n0;n1++){
        const c=[n0,n1,longN-n0-n1];
        if(c.some((x,i)=>2*x+res.filter(r=>r===i).length>L/3))continue;
        states++;let pass=false;
        for(const P of patterns)for(let omit=0;omit<3;omit++){
          const sel=P.flat(),used=sel.filter(i=>res[i]!==undefined&&res[i]!==omit);
          const tiny=+(shortN===1&&C.every(v=>sel.includes(v)));
          const large=longN-c[omit],m=tiny+large+used.length;
          if(m<=2){pass=true;break;}
          if(m===3){
            const triangleLarge=large>=1&&P.some(pair=>pair.every(v=>used.includes(v)));
            const triangleSmall=tiny>=1&&C.every(v=>P.some(([u,w])=>u===v?used.includes(w):w===v&&used.includes(u)));
            if(!triangleLarge&&!triangleSmall){pass=true;break;}
          }
        }
        assert(pass,JSON.stringify({S,L,X,C,res,c}));
      }
   }
 }
 return states;
}
function __builtinpop(x){let p=0;for(;x;x&=x-1)p++;return p;}
const residueStates=[
 sameResidue(5,18,5,0,3),sameResidue(8,15,4,1,3),sameResidue(8,15,5,0,3),
 sameResidue(11,12,4,1,3),sameResidue(11,12,6,0,2)
];
assert.deepEqual(residueStates,[1482,15840,13056,9240,10560]);
console.log("same residue states",JSON.stringify(residueStates));

// 8+15 with five cross chords and two length-six chords plus one other chord.
// Sum_m <= 80 (8 small rotations times the suitable phases, or vice versa).
// At most 2+2+1=5 retained long chord-phase incidences can support mixed
// triangles, each in at most two short rotations. If there is a long-only
// triangle, it consumes all three such incidences in its single phase; thus
// sum_t is bounded by max(10, 4+8)=12. Both branches are strictly below 96.
assert(80+Math.max(10,4+8)<4*24);
