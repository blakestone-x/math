// Node.js >=16. Exact rational polynomial elimination for the three
// continuous symmetric six-collinear, seven-distance anchor families.

const Z=0n,O=1n;
const sq=x=>m(x,x);
const zero=x=>x.every(y=>y===Z);
const trim=a=>{while(a.length>1&&!a.at(-1))a.pop();return a;};
const plus=(a,b,k=O)=>trim(Array.from({length:Math.max(a.length,b.length)},(_,j)=>(a[j]??Z)+(b[j]??Z)*k));
const scale=(a,k)=>trim(a.map(x=>x*k));
function m(a,b){let c=Array(a.length+b.length-1).fill(Z);for(let i=0;i<a.length;i++)for(let j=0;j<b.length;j++)c[i+j]+=a[i]*b[j];return trim(c);}
const ig=(a,b)=>{if(a<Z)a=-a;if(b<Z)b=-b;while(b)[a,b]=[b,a%b];return a;};
function primitive(a){
 if(zero(a))return [Z];let g=a.reduce((u,v)=>ig(u,v),Z);if(a.at(-1)<Z)g=-g;
 return a.map(x=>x/g);
}
function gcd(a,b){
 a=primitive(a);b=primitive(b);
 while(!zero(b)){
   if(b.length===1)return [O];
   const B=b.at(-1);
   while(a.length>=b.length&&!zero(a)){
     const d=a.length-b.length,A=a.at(-1);
     a=primitive(scale(a,B).map((v,i)=>v-A*(b[i-d]??Z)));
   }
   [a,b]=[b,a];
 }
 return a;
}
function init(caseN){
 const p=[O],q=[Z,O],r=caseN===0?[2n]:caseN===1?[2n,O]:caseN===2?[Z,O]:[6n];
 const a=p,b=caseN===3?[3n]:plus(a,q),c=plus(b,r);
 const S=[scale(c,-O),scale(b,-O),scale(a,-O),a,b,c];
 const DD=new Map;
 for(let j=1;j<6;j++)for(let i=0;i<j;i++){
   const v=sq(plus(S[j],S[i],-O));DD.set(v.join(),v);
 }
 return [S,[...DD.values()]];
}

function quot(a,b){
 a=primitive(a);b=primitive(b);
 const B=b.at(-1), q=Array(Math.max(1,a.length-b.length+1)).fill(Z);
 while(a.length>=b.length&&!zero(a)){
  const d=a.length-b.length,A=a.at(-1);
  for(let i=0;i<q.length;i++)q[i]*=B;
  q[d]+=A;
  a=trim(scale(a,B).map((v,i)=>v-A*(b[i-d]??Z)));
 }
 if(!zero(a))throw Error("nonexact division");
 return primitive(q);
}

function ck(ok,msg){if(!ok)throw Error(msg);}
function remove(a,f){
 let g;
 while(a.length>1&&(g=gcd(a,f)).length>1)a=quot(a,g);
 return a;
}
function allowPositive(a){
 if(zero(a))return a;
 // Drop Y=0 and use only the necessary Descartes-sign condition:
 // nonzero same-sign coefficients cannot vanish for Y>0.
 a=a.slice(a.findIndex(v=>v!==Z));
 return a.length>1&&!a.every(v=>v>=Z)?a:[O];
}
function family(caseN){
 const [S,W]=init(caseN), bad=[];
 ck(W.length===7,"wrong generic old level count");
 for(let i=0;i<W.length;i++)for(let j=i+1;j<W.length;j++)bad.push(plus(W[i],W[j],-O));
 const memo=new Map(), rr=new Map();
 function removeCollisions(a){
  const key=a.join();
  if(!memo.has(key)){
   let g=a;
   for(const f of bad)g=remove(g,f);
   memo.set(key,g);
  }
  return memo.get(key);
 }
 let total=0, noHeight=0, impossible=0, stage2=0, fullyClosed=0, passed=0;
 for(let i=0;i<3;i++)for(let j=i+1;j<4;j++){
  const span=plus(S[j],S[i],-O), D=scale(span,2n), D2=sq(D);
  for(const a of W)for(const b of W){
   const U=plus(sq(span),plus(a,b,-O));
   const H=plus(m(D2,a),sq(U),-O);
   const X=plus(m(D,S[i]),U);
   const allD=S.map(s=>plus(H,sq(plus(X,m(D,s),-O))));
   const expected=W.map(w=>m(D2,w));
   const V=allD.map(d=>expected.map(w=>primitive(plus(d,w,-O))));
   for(let k=j+1;k<5;k++)for(let l=k+1;l<6;l++)for(let u=0;u<W.length;u++)for(let v=0;v<W.length;v++){
    total++;
    if(zero(H)){noHeight++;continue;}
    let g0=gcd(V[k][u],V[l][v]);
    if(!zero(g0))g0=allowPositive(remove(removeCollisions(g0),H));
    if(g0.length===1&&g0[0]===O){impossible++;continue;}
    stage2++;
    const [is,js]=[0,1,2,3,4,5].filter(x=>![i,j,k,l].includes(x));
    const other=[...V[is],...V[js],primitive(plus(allD[is],allD[js],-O))];
    let some=false;
    for(const f of other){
     let g=zero(g0)?f:gcd(g0,f);
     ck(!zero(g),"unbounded profile (identical constraint)");
     if(zero(g0))g=remove(removeCollisions(g),H);
     g=allowPositive(g);
     if(g.length===1)continue;
     some=true;passed++;
     const id=g.join();
     if(!rr.has(id))rr.set(id,{g,L:new Set()});
     rr.get(id).L.add([X,D,H].map(v=>v.join()).join(";"));
    }
    if(!some)fullyClosed++;
   }
  }
 }
 const rows=[...rr.values()];
 let maxUpper=0;
 // For each possible phase, every simultaneously active row has
 // its polynomial vanish there. Weight by all its listed profiles,
 // even if two rows might produce the same geometric point.
 function bound(shared,i,weight){
  maxUpper=Math.max(maxUpper,weight);
  for(let j=i;j<rows.length;j++){
   const {g,L}=rows[j],p=shared?allowPositive(gcd(shared,g)):g;
   if(p.length>1)bound(p,j+1,weight+L.size);
  }
 }
 bound(null,0,0);
 return {total,noHeight,impossible,stage2,fullyClosed,passed,polynomials:rows.length,maxUpper};
}

function structure(){
 const F=[[2,0,0],[2,2,0],[2,2,2],[0,1,0],[0,0,1],[0,1,1],[2,1,0],[2,1,1],[2,2,1]];
 const intg=(a,b)=>b?intg(b,a%b):Math.abs(a);
 const vg=a=>a.reduce((x,y)=>intg(x,y),0);
 const N=new Map();
 for(let i=0;i<9;i++)for(let j=i+1;j<9;j++){
  let n=F[i].map((a,k)=>a-F[j][k]);
  if(!n.some(a=>a<0)||!n.some(a=>a>0))continue;
  const m=Math.sign(n.find(Boolean))*vg(n);n=n.map(a=>a/m);
  const k=n.join();
  if(!N.has(k))N.set(k,{n,pairs:0});
  N.get(k).pairs++;
 }
 const normals=[...N.values()];
 const families=normals.filter(({pairs})=>pairs>1).map(({n})=>n.join());
 ck(families.join(";")==="2,0,-1;2,1,-1;0,1,-1","wrong dependent-collision families");
 const rays=new Map();
 for(let i=0;i<normals.length;i++)for(let j=i+1;j<normals.length;j++){
  const a=normals[i].n,b=normals[j].n;
  let r=a.map((_,i)=>a[(i+1)%3]*b[(i+2)%3]-a[(i+2)%3]*b[(i+1)%3]);
  if(r.every(x=>x<0))r=r.map(x=>-x);
  if(!r.every(x=>x>0))continue;
  const z=vg(r);r=r.map(x=>x/z);
  const d=new Set(F.map(f=>f.reduce((s,x,i)=>s+x*r[i],0))).size;
  rays.set(r.join(),d);
 }
 const scope=[...rays].filter(([_,d])=>d===7).map(([r])=>r);
 ck(scope.join()==="1,2,6","wrong isolated ratio");
 console.log(JSON.stringify({normals,rays:[...rays],families,scope}));
}

structure();
for(let c=0;c<3;c++){
 const C=family(c);
 ck(C.total===36015&&C.maxUpper<=2,"symmetric phase audit changed");
 console.log(JSON.stringify({case:c,...C}));
}
