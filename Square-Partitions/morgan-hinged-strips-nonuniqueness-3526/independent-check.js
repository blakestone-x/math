// Independent BigInt reconstruction of the 15-bubble reference certificate. Run `node independent-check.js`.

const M=10n**27n;
const mn=(a,b)=>a<b?a:b,mx=(a,b)=>a>b?a:b;
function fl(n,d){return n>=0n?n/d:-((-n+d-1n)/d)}
const b=(x)=>Array.isArray(x)?x:[BigInt(x)*M,BigInt(x)*M];
function A(...xx){return xx.reduce(([l,u],v)=>{v=b(v);return[l+v[0],u+v[1]]},b(0));}
function N(a){a=b(a);return[-a[1],-a[0]]}
function S(a,c){return A(a,N(c))}
function T(...xx){return xx.reduce(([l,u],v)=>{v=b(v);const z=[l*v[0],l*v[1],u*v[0],u*v[1]];return[fl(z.reduce(mn),M),-fl(-z.reduce(mx),M)]},b(1));}
function Q(a,c){c=b(c);if(c[1]<0n)return N(Q(a,N(c)));if(c[0]<=0n)throw Error("division zero");return T(a,[fl(M*M,c[1]),-fl(-M*M,c[0])]);}
function isq(x){if(x<0n)throw Error("negative sqrt");if(x<2n)return x;let a=1n<<BigInt((x.toString(2).length+1)>>1);while(true){const y=(a+x/a)>>1n;if(y>=a)return a;a=y;}}
function R(a){a=b(a);if(a[0]<=0n)throw Error("sqrt");return[isq(a[0]*M),isq(a[1]*M)+1n];}
const pos=a=>b(a)[0]>0n; const neg=a=>b(a)[1]<0n;
function at4(z){if(!pos(z)||!pos(S(1,T(2,z))))throw Error("atan range"); let s=b(0),p=z;for(let i=0;i<60;i++){s=A(s,Q(p,2*i+1));p=T(-1,p,z,z);}return T(4,[s[0],A(s,Q(p,121))[1]]);}
const PAdd=(x,y)=>[A(x[0],y[0]),A(x[1],y[1])], PM=(a,x)=>[T(a,x[0]),T(a,x[1])], PS=(x,y)=>PAdd(x,PM(-1,y)), J=x=>[N(x[1]),x[0]], pd=(x,y)=>A(T(x[0],y[0]),T(x[1],y[1])), cross=(x,y)=>pd(J(x),y), plen=x=>R(pd(x,x)), pmid=(x,y)=>PM(Q(1,2),PAdd(x,y)), U=x=>PM(Q(1,plen(x)),x);
const sr=R(3), d=Q(sr,2),w=Q(R(11),2),p=Q(S(R(11),R(2)),6),q=Q(A(1,R(22)),6),c=S(T(q,q),T(p,p)),s=T(2,p,q),v0=[c,N(s)], v1=[b(1),b(0)],v2=[c,s],v3=[Q(-25,313),Q(312,313)];
const e=[v0,v1,v2,v3,...[v0,v1,v2,v3].map(x=>PM(-1,x))];
const cp=[[b(0),b(0)]];for(let i=0;i<7;i++)cp.push(PAdd(cp[i],e[i]));
const mid=cp.map((x,i)=>PAdd(x,PM(Q(1,2),e[i])));
const cb=mid.map((x,i)=>i%4===3?null:PS(x,PM(w,J(e[i]))));
const V=new Map(), id=(t,i)=>t+(i+8)%8;
for(let i=0;i<8;i++){V.set(id("A",i),PAdd(mid[i],PM(d,J(e[i]))));V.set(id("U",i),PAdd(mid[i],PM(cb[i]?S(w,sr):N(d),J(e[i]))));
 if(i%4===0||i%4===3){const turn=i%4===0?-1:1,j=i%4===0?i:i-1;V.set(id("V",i),PAdd(cp[i],PM(Q(turn,sr),J(PS(cb[j],cp[i])))));}else{
 const n=J(PM(Q(1,2),PS(cb[i],cb[i-1]))), m=pmid(cb[i],cb[i-1]);
 V.set(id("V",i),PAdd(m,PM(S(T(2,R(2)),sr),n)));V.set(id("W",i),PS(m,PM(sr,n)));}}
const adj=new Map([...V].map(([k])=>[k,[]])), ar=Array.from({length:16},()=>b(0)), E=[];
function edge(vi,vj,l,r,ep,K,C){
 const p=V.get(vi),q=V.get(vj),c=plen(PS(q,p)),u=PM(Q(1,c),PS(q,p));let pts=[[p,q]],sBT=b(0),start=u,end=u,k=b(1),st=b(0),T0=b(0);
 if(K!==null){const f=PM(K,PS(p,C)),g=PM(K,PS(q,C)),h=Q(T(K,c),2);
 st=T(ep,h);k=Q(T(ep,cross(f,g)),T(c,K));T0=T(ep,at4(Q(h,A(1,k,R(A(2,T(2,k)))))));
 sBT=Q(S(T0,T(st,k)),T(K,K));start=PM(ep,J(f));end=PM(ep,J(g));
 const m=PAdd(PM(k,f),PM(st,J(f))), Qr=[f,U(PAdd(f,m)),m,U(PAdd(m,g)),g];
 const X=[p,...Qr.slice(1,4).map(n=>PAdd(C,PM(Q(1,K),n))),q];
 pts=[];for(let i=0;i<4;i++){const [a,d]=Qr.slice(i,i+2);if(!pos(pd(a,d))||!pos(T(ep,cross(a,d))))throw Error("quarter");pts.push([X[i],PAdd(C,PM(Q(1,T(K,A(1,pd(a,d)))),PAdd(a,d))),X[i+1]]);}}
 const a=ep===1?l:r,bb=ep===1?r:l,green=A(Q(cross(p,q),2),sBT);
 ar[a]=A(ar[a],green);ar[bb]=S(ar[bb],green);
 adj.get(vi).push([a,bb,start]);adj.get(vj).push([bb,a,PM(-1,end)]);
 E.push({p,q,vi,vj,sBT,c,u,ep,K,k,st,T0,pts});}
const lab=i=>1+(i+8)%8, bl=i=>9+i-Math.floor(i/4);
const half=Q(1,2);
for(let i=0;i<8;i++){const j=(i+1)%8;
 edge(id("A",i-1),id("A",i),lab(i),15,-1,b(1),cp[i]);
 edge(id("A",i),id("U",i),lab(i),lab(j),-1,null);
 if(cb[i]){edge(id("V",i),id("U",i),lab(i),bl(i),1,half,PS(PM(2,cp[i]),cb[i]));edge(id("U",i),id("V",j),lab(j),bl(i),1,half,PS(PM(2,cp[j]),cb[i]));edge(V.has(id("W",i))?id("W",i):id("V",i),V.has(id("W",j))?id("W",j):id("V",j),bl(i),0,1,half,cb[i]);}
 if(i%4===0)edge(id("U",i-1),id("V",i),lab(i),0,1,b(1),cp[i]);
 else if(i%4===3)edge(id("V",i),id("U",i),lab(i),0,1,b(1),cp[i]);
 else edge(id("V",i),id("W",i),bl(i-1),bl(i),-1,null);}
if(!neg(ar[0])||!ar.slice(1).every(pos))throw Error("areas");
for(const aa of adj.values()){if(aa.length!==3||new Set(aa.map(x=>x[0])).size!==3)throw Error("star size");for(const [a,b,v] of aa){const n=aa.filter(x=>x[1]===a);if(n.length!==1||a===b||!pos(cross(v,n[0][2])))throw Error("star order");}}
const AX=x=>x.map((r,i)=>J(PS(r,x[(i+x.length-1)%x.length])));
function sep(A0,B0){const p=A0.find(x=>B0.includes(x));if(p){const dirs=[...A0.filter(x=>x!==p).map(x=>PS(x,p)),...B0.filter(x=>x!==p).map(x=>PS(p,x))];const n=dirs.map(U).reduce(PAdd,[b(0),b(0)]);return dirs.every(x=>pos(pd(x,n)));}
 return [[b(1),b(0)],[b(0),b(1)],...AX(A0),...AX(B0)].some(n=>{
  const a=A0.map(x=>pd(x,n)),d=B0.map(x=>pd(x,n));
  return a.every(x=>d.every(y=>x[1]<y[0]))||a.every(x=>d.every(y=>y[1]<x[0]));});}
let count=0;for(let j=0;j<E.length;j++)for(let i=0;i<j;i++)for(const F of E[i].pts)for(const G of E[j].pts){if(!sep(F,G))throw Error("intersection "+i+" "+j);count++;}
let D0=0;const z=new Map(),psi=new Map();
const basis=()=>[[D0++,b(1)]];
for(const v of [...V.keys()].reverse()){z.set(v,v==="V0"?[[],[]]:[basis(),v==="V3"?[]:basis()]);}
for(const v of [...V.keys()].sort()){psi.set(v,v==="V0"?[]:basis());}
if(D0!==80)throw Error("dimension");const Mat=Array.from({length:D0},()=>Array.from({length:D0},()=>b(0)));
const ms=(a,x)=>x.map(([i,d])=>[i,T(a,d)]), fd=(x,u)=>[...ms(u[0],x[0]),...ms(u[1],x[1])];
function ff(c,x,y){for(const[i,a] of x)for(const[j,d] of y){const v=Q(T(c,a,d),2);Mat[i][j]=A(Mat[i][j],v);Mat[j][i]=A(Mat[j][i],v);}}
for(const {vi,vj,p,q,c,u,ep,K,k,st,T0,sBT} of E){
 const X=z.get(vi),Y=z.get(vj),Z=[Y[0].concat(ms(-1,X[0])),Y[1].concat(ms(-1,X[1]))];
 const da=fd(Z,u),ds=fd(Z,J(u));
 const db=[...psi.get(vj),...ms(-1,psi.get(vi)),...ms(half,fd(X,J(q))),...ms(N(half),fd(Y,J(p)))];
 ff(Q(k,c),ds,ds);
 if(K===null){ff(Q(12,T(c,c,c)),db,db);continue;}
 const b_t=Q(T(c,c,S(st,T(T0,k))),T(2,st,st,st));
 const dt=ms(Q(1,b_t),db.concat(ms(Q(T(-2,sBT),c),da)));
 ff(1,ms(N(st),da).concat(ms(Q(T(2,k),c),db)),dt);
 ff(Q(T(-2,st),T(c,c)),da,db);
 ff(T(-ep,K),X[0],Y[1]);ff(T(ep,K),X[1],Y[0]);
}
const widths=Mat.map(row=>row.reduce((s,v)=>s+S(v[1],v[0])[0]/M,0n));
const L=Mat.map((r,i)=>r.map((b,j)=>b[0]-(i===j?widths[i]+M/(10n**8n):0n)));
let prev=1n;let signs=0;
for(let i=0;i<80;i++){const p=L[i][i];if(p<=0n)throw Error("pivot "+i);signs++;for(let j=i+1;j<80;j++)for(let k=j;k<80;k++){const u=p*L[j][k]-L[i][j]*L[i][k];if(u%prev!==0n)throw Error("exact division");L[j][k]=u/prev;}prev=p;}
console.log(JSON.stringify({precision:M.toString(),piecePairs:count,positiveMinors:signs,modDetScaled:(prev%1000000007n).toString(),width:widths.reduce(mx).toString(),positiveFaces:15,vertices:V.size,edges:E.length}));
