'use strict';
const A=(b)=>{if(!b)throw Error('assert')};
const P='r01 u4 q2 u0 r31 b1 r22 a2 f2 u1 f4 b2 r11 a0 p2 s2 s3 q0 h2 p0 s0 s1 p1 z0 w0 z1 w1 z2 w2 f1 v0 r02 v4 q1 h3 f3 b0 r00 v2 f5 h0 r32 u2 r12 r30 v1 f0 r21 h1 r20 a1 r10'.split(' ');
const T=[...[0,1,2].flatMap(i=>[['z'+i,'u'+i,'p'+i],['v'+i,'z'+i,'q'+i],['u'+i,'w'+i,'a'+i],['w'+i,'v'+i,'b'+i]]),...[0,1,2,3].flatMap(j=>[0,1,2].map(k=>['s'+j,'h'+j,'r'+j+k])),...[0,1,2,3,4,5].map(j=>['u4','v4','f'+j])];
const Z=new Set('z0 w0 z1 w1 z2 w2 s0 s1 s2 s3'.split(' ')),D=new Set('a0 b0 a1 b1 a2 b2'.split(' '));
const heads=T.map(([u,v,l])=>l[0]==='p'?v:l[0]==='q'?u:l[0]==='a'?v:l[0]==='b'?u:l[0]==='r'?v:l==='f0'?u:v);
function weightCertificate(P,T,Z,D,heads){
 const B=new Set(T.flatMap(([u,v])=>[u,v]));const w=x=>D.has(x)||B.has(x)&&!Z.has(x)?-1:1;
 const counts=new Map([...B].map(x=>[x,0]));A(P.length===new Set(P).size&&T.flat().every(x=>P.includes(x)));
 for(let j=0;j<T.length;j++){const [u,v,l]=T[j],h=heads[j];A([u,v].includes(h)&&w(h)+w(l)<=0);counts.set(h,counts.get(h)+1)}
 for(const [x,c] of counts)A(c%2===(Z.has(x)?0:1));
 for(let j=1;j<P.length;j++){let [u,v]=[P[j-1],P[j]];A(w(u)+w(v)>=0);A(!T.some(t=>t.includes(u)&&t.includes(v)));if(Z.has(u)!==Z.has(v))A(w(u)>0&&w(v)>0);}
}
weightCertificate(P,T,Z,D,heads);
const lookup=(x,y)=>T.flatMap((t,i)=>t.includes(x)&&t.includes(y)?[i]:[]);
let candidates=0;
for(let omit=-1;omit<P.length-1;omit++){if(omit===0)continue;
 const U=P.filter((_,j)=>j!==omit);
 for(let j=1;j<U.length;j++)for(let k=j+1;k<U.length;k++){
   if(omit>0&&j!==omit&&k!==omit)continue;
   const [a,b,c,d]=[U[j-1],U[j],U[k-1],U[k]];
   const L=lookup(a,c),R=lookup(b,d);
   A(!L.some(x=>R.some(y=>x!==y)));candidates++;
 }
}
const edges=P.slice(1).map((v,i)=>[P[i],v]).filter(([u,v])=>!['r02:v4','h3:f3','h0:r32'].includes(u+':'+v));
for(const [u,j,v] of [['r02',14,'h0'],['r32',23,'h3'],['f3',27,'v4']]){A(T[j].includes(u)&&T[j].includes(v));edges.push([u,'t'+j],['t'+j,v]);}
const adj=new Map();for(const [u,v] of edges){if(!adj.has(u))adj.set(u,[]);if(!adj.has(v))adj.set(v,[]);adj.get(u).push(v);adj.get(v).push(u)}
const seen=new Set();let cur=P[0],old=null;while(cur!==undefined){A(!seen.has(cur));seen.add(cur);const go=adj.get(cur).filter(v=>v!==old);A(go.length<2);old=cur;cur=go[0]}
A(old===P.at(-1)&&seen.size===55&&P.every(v=>seen.has(v)));
function family(k){
 const N=Array.from({length:k},(_,i)=>i),M=Array.from({length:2*k},(_,i)=>i);
 const To=N.flatMap(i=>[['z'+i,'u'+i,'p'+i],['v'+i,'z'+i,'q'+i],['u'+i,'w'+i,'a'+i],['w'+i,'v'+i,'b'+i]]);
 const Ho=N.flatMap(i=>['u'+i,'v'+i,'w'+i,'w'+i]);
 for(const j of M)for(let v=0;v<3;v++){To.push(['s'+j,'h'+j,'r'+j+':'+v]);Ho.push('h'+j);}
 const tokens=[N.flatMap(i=>['z'+i,'w'+i]),['q0','U','q1','V','q2'],...N.map(i=>['p'+i,'s'+2*i,'s'+(2*i+1),'r'+((2*i+2)%(2*k))+':0'])];
 const fixed=new Set(tokens.flat());for(const v of new Set(To.flat()))if(!fixed.has(v))tokens.push([v]);
 const num=tokens.length+1+((tokens.length+1)%2);
 const po=tokens.flatMap((v,j)=>['f'+j,...v]);for(let j=tokens.length;j<num;j++)po.push('f'+j);
 for(let j=0;j<num;j++){To.push(['U','V','f'+j]);Ho.push(j===0?'U':'V')}
 weightCertificate(po,To,new Set([...N.flatMap(i=>['z'+i,'w'+i]),...M.map(i=>'s'+i)]),new Set(N.flatMap(i=>['a'+i,'b'+i])),Ho);return po.length-1;
}
let adjacencies=0;for(let k=3;k<=128;k++)adjacencies+=family(k);
console.log({candidates,spanning:seen.size,adjacencies});
