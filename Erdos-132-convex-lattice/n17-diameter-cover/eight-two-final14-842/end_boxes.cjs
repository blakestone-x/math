'use strict';
const Q=1n<<40n,pt=n=>[BigInt(n)*Q,BigInt(n)*Q],sub=(x,y)=>[x[0]-y[1],x[1]-y[0]],add=(x,y)=>[x[0]+y[0],x[1]+y[1]],mn=a=>a.reduce((s,x)=>s<x?s:x),mx=a=>a.reduce((s,x)=>s>x?s:x),flo=(a,b)=>a>=0n?a/b:-((-a+b-1n)/b),cei=(a,b)=>-flo(-a,b),mul=(x,y)=>{let a=x.flatMap(v=>y.map(w=>v*w));return [flo(mn(a),Q),cei(mx(a),Q)]},sq=x=>{let a=x.map(v=>v*v);return [x[0]<=0n&&x[1]>=0n?0n:flo(mn(a),Q),cei(mx(a),Q)]},div=(x,y)=>{if(y[0]<=0n)throw Error('denom');let lo=x.flatMap(v=>y.map(w=>flo(v*Q,w))),hi=x.flatMap(v=>y.map(w=>cei(v*Q,w)));return [mn(lo),mx(hi)]},ir=n=>{if(n<0n)throw Error();if(!n)return 0n;let x=1n<<BigInt((n.toString(2).length+1)>>1);for(;;){let k=(x+n/x)>>1n;if(k>=x)return x;x=k;}},root=x=>x[1]<0n?null:[ir((x[0]>0n?x[0]:0n)*Q),ir(x[1]*Q)+1n],ov=(x,y)=>x[0]<=y[1]&&y[0]<=x[1],half=x=>[flo(x[0],2n),cei(x[1],2n)],C=pt(1),O=pt(0);
const dist=(P,R)=>add(sq(sub(P[0],R[0])),sq(sub(P[1],R[1])));
const neg=x=>[-x[1],-x[0]],ref=P=>[P[0],neg(P[1])],den=[1,3,15,105,945,11340,147420].map(BigInt);
function disj(list){let last=-1n,number=0;for(let x of [...list].sort((a,b)=>a[1]<b[1]?-1:a[1]>b[1]?1:0))if(x[0]>last){number++;last=x[1];}return number;}
function cover(mask){
const [i,j,k,l]=mask.split('').map(Number);
function possible(R){let [A,B,z]=R,a=mul(A,z),b=mul(B,z),s2=sub(C,mul(mul(A,B),z)),t2=sub(C,mul(a,b)),h=root(sub(C,sq(half(add(a,b)))));
if(!h||s2[1]<0n||a[0]>=Q||b[0]>=Q||sq(a)[0]>t2[1]||sq(b)[0]>t2[1])return false;
const corner=(bit,right,lower)=>{let w=right?a:b,v=right?b:a,F=right?A:B,y=half(bit?F:sub(F,w)),xx=root(sub(bit?C:t2,sq(add(y,half(v)))));if(!xx||xx[0]>h[1])return null;let P=[right?sub(h,xx):xx,y];return lower?ref(P):P;};
let P=corner(i,0,0),M=corner(j,0,1),G=corner(k,1,0),Z=corner(l,1,1);if([P,M,G,Z].some(p=>!p))return false;
let X=[O,half(a)],U=[O,neg(half(a))],Y=[h,half(b)],V=[h,neg(half(b))],anchors=[X,U,Y,V,P,M,G,Z],D2=dist(M,G);if(D2[1]<Q)return false;
if(mask!=='1110'&&!ov(dist(P,Z),C))return false;
if(j&&k){let p2=dist(M,V),q2=dist(G,X);if(mx([p2[1],q2[1]])<mn([flo(s2[0],81n),flo(Q,300n)]))return false;}
let rays=[t2,s2,C,sq(a),sq(b)];for(let r=0;r<8;r++)for(let c=r+1;c<8;c++){if(r===5&&c===6)continue;let v=dist(anchors[r],anchors[c]);if(v[0]>Q||v[0]>s2[1]&&!ov(v,t2)&&!ov(v,C))return false;rays.push(v);}
let D=root(D2),delta=sq([D[0]>Q?D[0]-Q:0n,D[1]-Q]);rays.push([delta[0],cei(4n*delta[1],3n)]);
if(disj(rays)>7||disj(rays.filter(v=>v[1]<s2[0]))>4)return false;
let rhoLeft=dist(G,U),rhoRight=dist(P,V);
if(disj(rays.filter(v=>v[1]<rhoLeft[0]))> (i?2:1)||disj(rays.filter(v=>v[1]<rhoRight[0]))>(k?2:1))return false;
for(let last of [4,6])for(let e=0;e<=last;e++){let factor=(den[last]/den[e])**2n,lim=(last===4?s2[0]:Q);if(disj(rays.filter(v=>v[1]*factor<lim))>e)return false;}
return true;}
let boxes=0,depth=0,rem=0;function walk(R,d){boxes++;depth=Math.max(d,depth);if(!possible(R))return;if(d===45){rem++;return;}let widths=R.map(v=>v[1]-v[0]),i=widths.indexOf(mx(widths)),v=R[i],m=(v[0]+v[1])>>1n;for(let b of [[v[0],m],[m,v[1]]]){let w=[...R];w[i]=b;walk(w,d+1);}}
walk([[0n,3n*Q],[0n,3n*Q],[0n,Q]],0);return [mask,boxes,depth,rem];}
const masks=['1110','1010','0110','0111','0101'],expect=[[13869,30],[10105,24],[27065,33],[20039,31],[9647,24]];for(let i=0;i<masks.length;i++){let row=cover(masks[i]);if(row[1]!==expect[i][0]||row[2]!==expect[i][1]||row[3]!==0)throw Error(JSON.stringify(row));console.log(...row);}
