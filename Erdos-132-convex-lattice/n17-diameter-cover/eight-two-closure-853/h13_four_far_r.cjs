'use strict';
const Q=1n<<40n,pt=n=>[BigInt(n)*Q,BigInt(n)*Q],sub=(x,y)=>[x[0]-y[1],x[1]-y[0]],add=(x,y)=>[x[0]+y[0],x[1]+y[1]],mn=a=>a.reduce((s,x)=>s<x?s:x),mx=a=>a.reduce((s,x)=>s>x?s:x),flo=(a,b)=>a>=0n?a/b:-((-a+b-1n)/b),cei=(a,b)=>-flo(-a,b),mul=(x,y)=>{let a=x.flatMap(v=>y.map(w=>v*w));return [flo(mn(a),Q),cei(mx(a),Q)]},sq=x=>{let a=x.map(v=>v*v);return [x[0]<=0n&&x[1]>=0n?0n:flo(mn(a),Q),cei(mx(a),Q)]},div=(x,y)=>{if(y[0]<=0n)throw Error('denom');let lo=x.flatMap(v=>y.map(w=>flo(v*Q,w))),hi=x.flatMap(v=>y.map(w=>cei(v*Q,w)));return [mn(lo),mx(hi)]},ir=n=>{if(n<0n)throw Error();if(!n)return 0n;let x=1n<<BigInt((n.toString(2).length+1)>>1);for(;;){let k=(x+n/x)>>1n;if(k>=x)return x;x=k;}},root=x=>x[1]<0n?null:[ir((x[0]>0n?x[0]:0n)*Q),ir(x[1]*Q)+1n],ov=(x,y)=>x[0]<=y[1]&&y[0]<=x[1],half=x=>[flo(x[0],2n),cei(x[1],2n)],C=pt(1),O=pt(0);
const dist=(P,R)=>add(sq(sub(P[0],R[0])),sq(sub(P[1],R[1])));
const neg=x=>[-x[1],-x[0]],ref=P=>[P[0],neg(P[1])],den=[1,3,15,105,945,11340,147420].map(BigInt);
function disj(list){let last=-1n,number=0;for(let x of [...list].sort((a,b)=>a[1]<b[1]?-1:a[1]>b[1]?1:0))if(x[0]>last){number++;last=x[1];}return number;}
function ttCover(pat,maxDepth=47,early=false){
let [i,j,k,l,n,m]=pat.split('').map(Number),need=n||m;
function ok(K){let [A,z,w=O]=K,B=A;if(A[1]<B[0])return false;
let a=mul(A,z),b=mul(B,z),s2=sub(C,mul(mul(A,B),z)),t2=sub(C,mul(a,b)),delta=need?mul(m?b:a,w):O,r2=sub(s2,delta),h=root(sub(C,sq(half(add(a,b)))));
if(!h||s2[1]<0n||need&&r2[1]<0n||sq(a)[0]>t2[1]||sq(b)[0]>t2[1])return false;
let ratio=[A[1]>0n?flo(B[0]*Q,A[1]):0n,A[0]>0n?mn([Q,cei(B[1]*Q,A[0])]):Q],leftcorr=n?(m?mul(w,ratio):w):O,rightcorr=m?w:O;
const corner=(f,right,lower,corr)=>{let F=right?A:B,g=right?a:b,v=right?b:a,base=f===2?F:f===1?sub(F,g):O,y=half(add(base,corr)),rad=[s2,t2,C][f],xx=root(sub(rad,sq(add(y,half(v)))));if(!xx||xx[0]>h[1])return null;return [right?sub(h,xx):xx,lower?neg(y):y];};
let P=corner(i+1,0,0,O),M=corner(j,0,1,leftcorr),G=corner(k+1,1,0,O),Z=corner(l,1,1,rightcorr);if([P,M,G,Z].some(v=>!v))return false;
let X=[O,half(a)],U=[O,neg(half(a))],Y=[h,half(b)],V=[h,neg(half(b))],H=[X,U,Y,V,P,M,G,Z],d1=dist(P,Z),d2=dist(M,G),D=[mx([Q,d1[0],d2[0]]),mn([d1[1],d2[1]])];if(D[0]>D[1]||P[0][1]<=G[0][0]||Z[0][0]>=M[0][1])return false;
let poly=[P,G,X,U,Z,M,V,Y];for(let x=0;x<8;x++)for(let y=x+1;y<8;y++)for(let q=y+1;q<8;q++){let A=poly[x],B=poly[y],C=poly[q],o=sub(mul(sub(B[0],A[0]),sub(C[1],A[1])),mul(sub(B[1],A[1]),sub(C[0],A[0])));if(o[1]<=0n)return false;}
let L=dist(P,G),S=dist(Z,M);if(need&&L[1]<r2[0])return false;
let prods=[[dist(P,Y),dist(Z,U)],[dist(G,X),dist(M,V)]];for(let [p,q] of prods)for(let [x,y] of [[p,q],[q,p]])for(let last of [4,6])for(let g=1;g<=Math.min(last,4);g++)if(x[1]*(den[last]/den[g])**2n<(last===4?s2[0]:Q)&&4n*y[1]*den[g-1]**2n<3n*Q)return false;
if(dist(P,M)[0]>t2[1]||dist(G,Z)[0]>t2[1])return false;
let known=[s2,t2,C,sq(a),sq(b),...need?[r2]:[]];for(let u=0;u<8;u++)for(let v=u+1;v<8;v++){if(u===4&&v===7||u===5&&v===6)continue;let e=dist(H[u],H[v]);if(e[0]>Q||e[0]>s2[1]&&!ov(e,t2)&&!ov(e,C))return false;if(need&&e[0]>r2[1]&&!ov(e,s2)&&!ov(e,t2)&&!ov(e,C))return false;known.push(e);}
let dd=root(D),ed=sq([mx([0n,dd[0]-Q]),dd[1]-Q]);known.push([ed[0],cei(4n*ed[1],3n)]);let rankTest=(b,num)=>disj(known.filter(v=>v[1]<b))<=num;
if(disj(known.filter(v=>v[0]>L[1]))>3||disj(known.filter(v=>v[0]>S[1]))>4)return false;if(disj(known)>7||!rankTest(s2[0],4)||need&&!rankTest(r2[0],3))return false;
for(let [e,t] of [[dist(G,U),i?2:1],[dist(P,V),k?2:1],[dist(Z,X),j+1],[dist(M,Y),l+1]])if(!rankTest(e[0],t))return false;
for(let [e,top] of [[4,s2],[6,C],...need?[[3,r2]]:[]])for(let t=0;t<=e;t++)if(disj(known.filter(v=>v[1]*(den[e]/den[t])**2n<top[0]))>t)return false;
return true;}
let bins=0,depth=0,rem=0;function rec(K,d){if(early&&rem)return;bins++;depth=Math.max(depth,d);if(!ok(K))return;if(d===maxDepth){rem++;return;}let widths=K.map(v=>v[1]-v[0]),p=widths.indexOf(mx(widths)),v=K[p],c=(v[0]+v[1])>>1n;for(let b of [[v[0],c],[c,v[1]]]){let T=[...K];T[p]=b;rec(T,d+1);}}
rec([[0n,3n*Q],[0n,Q],...need?[[0n,2n*Q]]:[]],0);return [pat,bins,depth,rem];}
let v=ttCover('121211');if(v[1]!==52685||v[2]!==27||v[3])throw Error(v);console.log(...v);
