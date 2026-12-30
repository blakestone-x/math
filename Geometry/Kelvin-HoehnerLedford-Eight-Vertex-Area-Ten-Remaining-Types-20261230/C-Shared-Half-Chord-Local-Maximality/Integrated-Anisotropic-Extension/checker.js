
const O=1,Z=0; const buf=new ArrayBuffer(8),dv=new DataView(buf);
function bitUp(x){if(x===Infinity)return x;if(x===0)return Number.MIN_VALUE;if(!Number.isFinite(x))throw Error("nonfinite");dv.setFloat64(0,x,false);let h=dv.getUint32(0,false),l=dv.getUint32(4,false);if(x>0){if(l===0xffffffff){l=0;h++}else l++}else{if(l===0){l=0xffffffff;h--}else l--}dv.setUint32(0,h,false);dv.setUint32(4,l,false);return dv.getFloat64(0,false)}
function up(x){if(x===Infinity)return x;if(!Number.isFinite(x))throw Error('nonfinite');let y=x+Math.abs(x)*3.552713678800501e-15+Number.MIN_VALUE;return y>x?y:bitUp(x)}
function dn(x){return -up(-x)}
const I=x=>[x,x],one=I(1),two=I(2);
function add(a,b){return[dn(a[0]+b[0]),up(a[1]+b[1])]}
function neg(a){return[-a[1],-a[0]]}
function sub(a,b){return add(a,neg(b))}
function mul(a,b){let c=[a[0]*b[0],a[0]*b[1],a[1]*b[0],a[1]*b[1]];return[dn(Math.min(...c)),up(Math.max(...c))]}
function div(a,b){if(b[0]<=0)throw Error("denominator");let c=[a[0]/b[0],a[0]/b[1],a[1]/b[0],a[1]/b[1]];return[dn(Math.min(...c)),up(Math.max(...c))]}
function sq(a){if(a[0]>=0)return[Math.max(0,dn(a[0]*a[0])),up(a[1]*a[1])];if(a[1]<=0)return sq(neg(a));return[0,up(Math.max(a[0]*a[0],a[1]*a[1]))]}
function R(n,d){return div(I(n),I(d))}

function sqrtI(a){let l=Math.max(0,a[0]),h=Math.max(0,a[1]);let lo=Math.sqrt(l),hi=Math.sqrt(h);while(sq(I(lo))[1]>l&&lo>0)lo=dn(lo);while(sq(I(hi))[0]<h)hi=up(hi);return[Math.max(0,lo),hi]}

const EPS=R(4,1e12), X=[R(333008573856,1e12)[0],R(333008573864,1e12)[1]],Y=[R(748665692316,1e12)[0],R(748665692324,1e12)[1]];
const F=[[0,1,4],[0,1,7],[0,4,5],[0,5,6],[0,6,7],[1,2,4],[1,2,7],[2,3,4],[2,3,7],[3,4,5],[3,5,6],[3,6,7]];
const E=[...new Set(F.flatMap(f=>[[f[0],f[1]],[f[0],f[2]],[f[1],f[2]]].map(e=>e.join(','))))].map(x=>x.split(',').map(Number)).sort((a,b)=>a[0]-b[0]||a[1]-b[1]);
const FI=F.map(f=>f.map((_,i)=>E.findIndex(e=>e.join(',')===f.filter((_,j)=>j!==i).join(','))));
const inner=new Set([1,2,5,6]);
const sqsum=a=>a.map(sq).reduce(add,I(0)),dot=(a,b)=>a.map((x,i)=>mul(x,b[i])).reduce(add,I(0));
function geometry(x,y){let xx=sq(x),yy=sq(y),v=div(sub(one,xx),add(one,xx)),s=div(mul(two,x),add(one,xx)),u=div(sub(one,yy),add(one,yy)),r=div(mul(two,y),add(one,yy)),z=I(0);
 let P=[[r,z,neg(u)],[s,z,v],[neg(s),z,v],[neg(r),z,neg(u)],[z,neg(r),u],[z,neg(s),neg(v)],[z,s,neg(v)],[z,r,u]];return E.map(([i,j])=>div(sub(one,dot(P[i],P[j])),two));}
const d0=geometry(X,Y);
function faceCore(d){
 let c=d.map(a=>sub(one,mul(two,a))),c2=c.map(sq),T=sub(mul(I(2),add(add(mul(d[0],d[1]),mul(d[0],d[2])),mul(d[1],d[2]))),sqsum(d));
 if(T[0]<=0)throw Error('area');let A=sqrtI(T),A3=mul(sq(A),A),AD=d.map((x,i)=>sub(add(d[(i+1)%3],d[(i+2)%3]),x)),Ag=AD.map(x=>div(x,A)),Ah=AD.map((x,i)=>AD.map((y,j)=>sub(div(I(i===j?-1:1),A),div(mul(x,y),A3))));
 let Delta=sub(add(one,mul(two,mul(c[0],mul(c[1],c[2])))),c2.reduce(add,I(0)));
 if(Delta[0]<=0)throw Error('Gram');let Y=sqrtI(Delta),Y3=mul(sq(Y),Y),Gd=c.map((_,i)=>mul(I(-4),sub(mul(c[(i+1)%3],c[(i+2)%3]),c[i])));
 let D=c2.map(x=>sub(one,x)),GA=Array.from({length:3},(_,i)=>c.map((_,j)=>i===j?div(two,Y):div(mul(I(-2),sub(c[3-i-j],mul(c[i],c[j]))),mul(D[j],Y))));
 return {d,c,D,Y,Y3,Gd,Ag,Ah,GA};
}
function weightedH(z,a){
 let {c,D,Y,Y3,Gd}=z, B=[],N=[];
 for(let j=0;j<3;j++){let i=(j+1)%3,k=(j+2)%3;
  N[j]=add(mul(a[i],sub(c[k],mul(c[i],c[j]))),mul(a[k],sub(c[i],mul(c[k],c[j]))));B[j]=sub(a[j],div(N[j],D[j]));}
 return B.map((b,j)=>B.map((_,l)=>{let i=(j+1)%3,k=(j+2)%3;
  let dn=add(mul(a[i],I(l===k?-2:0)),mul(a[k],I(l===i?-2:0)));
  if(l===i)dn=add(dn,mul(two,mul(a[i],c[j])));if(l===k)dn=add(dn,mul(two,mul(a[k],c[j])));if(l===j)dn=add(dn,mul(two,add(mul(a[i],c[i]),mul(a[k],c[k]))));
  let dd=l===j?mul(I(4),c[j]):I(0), db=add(neg(div(dn,D[j])),div(mul(N[j],dd),sq(D[j])));
  return sub(div(mul(two,db),Y),div(mul(b,Gd[l]),Y3));
 }));
}
function zeros(n,m){return Array.from({length:n},()=>Array.from({length:m},()=>I(0)))}
let L=zeros(2,2),rhs=[I(0),I(0)],select=[E.findIndex(e=>e.every(v=>inner.has(v))),E.findIndex(e=>e.every(v=>!inner.has(v))&&e.join(',')==='0,4')];
for(let f=0;f<F.length;f++){let z=faceCore(FI[f].map(e=>d0[e]));for(let k=0;k<2;k++){let j=FI[f].indexOf(select[k]);if(j<0)continue;rhs[k]=add(rhs[k],z.Ag[j]);for(let i=0;i<3;i++){let a=inner.has(F[f][i])?0:1;L[k][a]=add(L[k][a],z.GA[i][j]);}}}
let det=sub(mul(L[0][0],L[1][1]),mul(L[0][1],L[1][0]));let dsign=det[1]<0?-1:1;let ai=div(mul(I(dsign),sub(mul(rhs[0],L[1][1]),mul(rhs[1],L[0][1]))),mul(I(dsign),det)),ao=div(mul(I(dsign),sub(mul(L[0][0],rhs[1]),mul(L[1][0],rhs[0]))),mul(I(dsign),det));
let J0=zeros(8,18);for(let f=0;f<F.length;f++){let z=faceCore(FI[f].map(e=>d0[e]));for(let i=0;i<3;i++)for(let j=0;j<3;j++)J0[F[f][i]][FI[f][j]]=add(J0[F[f][i]][FI[f][j]],z.GA[i][j]);}
console.log(JSON.stringify({ai,ao,det,select,d0}));
function Hbox(rad){let H=zeros(18,18);let J=zeros(8,18),HV=Array.from({length:8},()=>zeros(18,18));for(let f=0;f<F.length;f++){let ds=FI[f].map(e=>{let rr=rad===0?0:E[e].every(v=>!inner.has(v))?R(16,1000)[1]:rad;return add(d0[e],[-rr,rr])}),z=faceCore(ds),a=F[f].map(v=>inner.has(v)?ai:ao),w=weightedH(z,a);for(let i=0;i<3;i++)for(let j=0;j<3;j++){let h=div(sub(z.Ah[i][j],w[i][j]),two);H[FI[f][i]][FI[f][j]]=add(H[FI[f][i]][FI[f][j]],h);J[F[f][i]][FI[f][j]]=add(J[F[f][i]][FI[f][j]],z.GA[i][j]);}
 for(let i=0;i<3;i++){let a=F[f].map((_,j)=>I(i===j?1:0)),h=weightedH(z,a);for(let j=0;j<3;j++)for(let k=0;k<3;k++)HV[F[f][i]][FI[f][j]][FI[f][k]]=add(HV[F[f][i]][FI[f][j]][FI[f][k]],h[j][k]);}
 }
 for(let i=0;i<18;i++)for(let j=i+1;j<18;j++){let x=[Math.max(H[i][j][0],H[j][i][0]),Math.min(H[i][j][1],H[j][i][1])];if(x[0]>x[1])throw Error('sym');H[i][j]=H[j][i]=x;}
 return {H,J,HV};
}
function LDL(M){let n=M.length,L=zeros(n,n),D=[],lowest=Infinity;for(let i=0;i<n;i++){let v=M[i][i];for(let j=0;j<i;j++)v=sub(v,mul(sq(L[i][j]),D[j]));if(v[0]<=0)return{fail:i,pivot:v};lowest=Math.min(lowest,v[0]);D.push(v);for(let k=i+1;k<n;k++){let x=M[k][i];for(let j=0;j<i;j++)x=sub(x,mul(mul(L[k][j],L[i][j]),D[j]));L[k][i]=div(x,v)}}return{lowest}}

function faceL(d,types){let z=faceCore(d),w=weightedH(z,types.map(t=>t?ai:ao)),H=z.Ah.map((r,i)=>r.map((a,j)=>div(sub(a,w[i][j]),two)));for(let i=0;i<3;i++)for(let j=i+1;j<3;j++){let x=[Math.max(H[i][j][0],H[j][i][0]),Math.min(H[i][j][1],H[j][i][1])];if(x[0]>x[1])throw Error('sym');H[i][j]=H[j][i]=x;}return H}
function envelope(f,rad,rO,bound){let ref=FI[f].map(e=>d0[e]),types=F[f].map(v=>inner.has(v)),H0=faceL(ref,types),stack=[ref.map((d,i)=>{let rr=F[f].filter((_,j)=>j!==i).every(v=>!inner.has(v))?rO:rad;return add(d,[-rr,rr])})],nodes=0,accept=0,minp=Infinity;while(stack.length){let X=stack.pop();++nodes;let H=faceL(X,types),M=H.map((r,i)=>r.map((a,j)=>sub(I(i===j?(Array.isArray(bound)?bound[i]:bound):0),sub(a,H0[i][j])))),p=LDL(M);if(!p.fail&&p.lowest!==undefined){accept++;minp=Math.min(minp,p.lowest);continue}if(nodes>2000000)return{fail:'budget',nodes,accept,X,p};let j=X.reduce((j,a,i)=>a[1]-a[0]>X[j][1]-X[j][0]?i:j,0),m=(X[j][0]+X[j][1])/2,a=X.map(v=>v.slice()),b=X.map(v=>v.slice());if(m===X[j][0]||m===X[j][1])return{fail:'split',nodes,accept,X,p};a[j][1]=m;b[j][0]=m;stack.push(a,b)}return{nodes,accept,minp}}


const rad=R(1,100)[1],rO=R(16,1000)[1],eps=R(2,1000)[0],K=R(8,1000);
const sE=new Set(["0,1","2,3","4,5","6,7"]),ctype=e=>E[e].every(v=>!inner.has(v))?0:sE.has(E[e].join(','))?1:2;
const table=[17,34,51,69,88,108,128,148].map((x,k)=>[R(x,1000)[1],R(x,1000)[1],R(x,1000)[1],R(55*(k+1),10000)[1]]);
const W=[15,13,11,9,7,5,3,1].map(x=>R(x,64)), effective=table[0].map((_,i)=>dot(table.map(r=>I(r[i])),W)[1]);
let H=Hbox(0).H,C=E.map((_,i)=>F.reduce((t,f,j)=>FI[j].includes(i)?up(t+effective[f.filter(v=>inner.has(v)).length===2?3:ctype(i)]):t,0));
let rv=E.map(e=>e.every(v=>!inner.has(v))?rO:rad),HV=Hbox(rad).HV;
let mv=HV.map(H=>H.map(r=>r.reduce((s,v,j)=>up(s+mul(I(Math.max(Math.abs(v[0]),Math.abs(v[1]))),I(rv[j]))[1]),0)));
let Mv=mv.map(r=>dot(r.map(I),rv.map(I))[1]);
let loss=E.map((_,i)=>mul(div(K,I(4)),mv.reduce((s,r,v)=>add(s,div(mul(I(Mv[v]),I(r[i])),I(rv[i]))),I(0)))[1]);
let M=H.map((r,i)=>r.map((v,j)=>sub(add(neg(v),mul(K,dot(J0.map(r=>r[i]),J0.map(r=>r[j])))),I(i===j?up(up(C[i]+loss[i])+eps):0))));let Q=LDL(M);
console.log(JSON.stringify({Q,effective,loss,C,eps}));if(Q.fail)throw Error('global matrix');
for(let k=1;k<=8;k++){let t=R(k,8),a=mul(I(rad),t)[1],b=mul(I(rO),t)[1],pM=envelope(0,a,b,FI[0].map(e=>table[k-1][ctype(e)])),pI=envelope(5,a,b,table[k-1][3]);console.log(JSON.stringify({k,a,b,pM,pI}));if(pM.fail||pI.fail)throw Error('envelope')}
