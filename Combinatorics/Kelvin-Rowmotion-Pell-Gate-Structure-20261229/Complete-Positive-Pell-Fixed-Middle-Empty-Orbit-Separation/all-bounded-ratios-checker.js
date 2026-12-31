const SIGN=1;
// Exact rational polyhedron clipping in normalized coordinates u=n/w,v=h/w,s=1/w.
function gcd(a,b){a=a<0n?-a:a;b=b<0n?-b:b;while(b){let z=a%b;a=b;b=z}return a}
function norm(p){if(p[3]<0n)p=p.map(x=>-x);let d=p.reduce(gcd,0n);return p.map(x=>x/d)}
function ev(H,p){return H.reduce((s,x,i)=>s+x*p[i],0n)}
function clip(P,H){let raw=P.V.map(p=>ev(H,p));if(raw.every(x=>x>=0n))return P;if(raw.every(x=>x<0n))return null;let V=P.V.filter((p,i)=>raw[i]>=0n),seen=new Set(V.map(x=>x.join(',')));let active=P.V.map(p=>P.H.map((h,i)=>ev(h,p)===0n?i:-1).filter(x=>x>=0));
for(let i=0;i<P.V.length;i++)if(raw[i]>0n)for(let j=0;j<P.V.length;j++)if(raw[j]<0n){if(active[i].filter(x=>active[j].includes(x)).length<2)continue;let p=norm(P.V[i].map((x,k)=>raw[i]*P.V[j][k]-raw[j]*x));let key=p.join(',');if(!seen.has(key)){seen.add(key);V.push(p)}}
if(!V.length||V.every(p=>p[2]===0n))return null;return {V,H:P.H.concat([H])}}
function box(l,u,D,w){l=BigInt(l);u=BigInt(u);D=BigInt(D);w=BigInt(w);let V=[];for(let U of [l,u])for(let S of [0n,1n])for(let h of [0,1]){let den=D*l*u*w;let v=h?D*D*u*w:D*D*l*w-S*D*l*u;V.push(norm([U*l*u*w,v,S*D*l*u,den]))}return {V,H:[[D,0n,0n,-l],[-D,0n,0n,u],[0n,u,u,-D],[0n,-l,0n,D],[0n,0n,1n,0n],[0n,0n,-w,1n]]}}
function fH(x){return [BigInt(x[0]),BigInt(x[2]),BigInt(x[3]),BigInt(x[1])]}
let maxCoeff=0;function bounded(x){if(!Number.isSafeInteger(x))throw Error('unsafe affine coefficient');maxCoeff=Math.max(maxCoeff,Math.abs(x));return x}function cert(P,bias,limit=1000,goal=0){let count=0,zero=[0,0,0,0],one=[0,0,0,12],add=(x,y)=>x.map((v,i)=>bounded(v+y[i])),sub=(x,y)=>x.map((v,i)=>bounded(v-y[i])),eq=(x,y)=>x.every((v,i)=>v===y[i]);function ge(x,y){count++;let H=fH(sub(x,y));return P.V.every(p=>ev(H,p)>=0n)}function cmp(x,y){if(eq(x,y)||ge(x,y)&&ge(y,x))return 0;if(ge(x,add(y,one)))return 1;if(ge(y,add(x,one)))return -1;throw {split:sub(x,y)};}function min(...A){return A.reduce((x,y)=>cmp(x,y)<=0?x:y)}function max(...A){return A.reduce((x,y)=>cmp(x,y)>=0?x:y)}let a=[36,24-12*bias,0,12],b=[24,12,6*SIGN,6],c=[12,12*bias,0,0],i=zero,j=zero,l=zero,H=[zero,zero,zero,zero],evn=0;try{do{if(++evn>limit)return {limit,H,evn,count};for(let [x,y] of [[i,j],[j,l],[l,zero],[a,i],[b,j],[c,l]])if(!ge(x,y))throw {state:[i,j,l],evn};let w=+(cmp(i,j)>0)+ +(cmp(j,l)>0)+ +(cmp(l,zero)>0);H[w]=add(H[w],one);if(goal&&ge(H[2],[0,0,0,goal*12]))return {goal,H,evn,count};let m=cmp(i,j)>0&&cmp(j,l)>0?min(sub(a,i),sub(b,j),sub(c,l)):zero;if(cmp(m,zero)>0){i=add(i,m);j=add(j,m);l=add(l,m);H[3]=add(H[3],sub(m,one));continue}let p=cmp(i,a)<0?add(i,one):zero,q=cmp(i,j)>0&&cmp(j,b)<0?add(j,one):zero,r=cmp(j,l)>0&&cmp(l,c)<0?add(l,one):zero;[i,j,l]=[max(p,q,r),max(q,r),r];}while(cmp(i,zero)>0||cmp(j,zero)>0||cmp(l,zero)>0);return {H,evn,count}}catch(e){return {e,H,evn,count}}}
function split(P,f){let h=fH(f),pos=h.slice(),neg=h.map(x=>-x);pos[2]-=12n;neg[2]-=12n;return [clip(P,pos),clip(P,neg),(()=>{let t=clip(P,h);return t?clip(t,h.map(x=>-x)):null})()].filter(Boolean)}
function explore(P,cap=10000,lim=300){let Q=[[P,null]],done=0,fail=[],nodes=0,maxEvents=0,branches=0;
while(Q.length&&nodes<cap){let [P,A]=Q.pop();nodes++;if(A===null){let x=cert(P,0,lim);maxEvents=Math.max(maxEvents,x.evn);if(x.e&&x.e.split){for(let T of split(P,x.e.split))Q.push([T,null]);branches++;continue}if(x.e||x.limit){fail.push({phase:0,x,P});continue}A=x}
let B=cert(P,1,lim,A.H[2][3]/12+1);maxEvents=Math.max(maxEvents,B.evn);if(B.goal){done++;continue}if(B.e&&B.e.split){for(let T of split(P,B.e.split))Q.push([T,A]);branches++;continue}if(B.e||B.limit){fail.push({phase:1,B,A,P});continue}
if(A.H[2][3]!==B.H[2][3]||A.H[1][3]!==B.H[1][3]){done++;continue}
let d=A.H[3].map((x,i)=>x-B.H[3][i]);if(P.V.every(p=>ev(fH(d),p)>=12n*p[2])||P.V.every(p=>ev(fH(d),p)<=-12n*p[2])){done++;continue}
fail.push({phase:2,A,B,P})}
return {nodes,done,branches,maxEvents,fail,Q}}

function tight(l,u,D,w){let P=box(l,u,D,w);l=BigInt(l);u=BigInt(u);D=BigInt(D);w=BigInt(w);P=clip(P,[-D*D,-l*u,0n,D*(l+u)]);for(let a of [l,u]){P=clip(P,[D*D*l*w,a*a*l*w,D*a*a,-2n*D*a*l*w]);if(!P)break}return P}

function explore2(P,cap=10000,lim=300,initial=0){let Q=[[P,initial,null]],done=0,fail=[],nodes=0,maxEvents=0,branches=0;
while(Q.length&&nodes<cap){let [P,bias,A]=Q.pop();nodes++;if(A===null){let x=cert(P,bias,lim);maxEvents=Math.max(maxEvents,x.evn);if(x.e&&x.e.split){for(let T of split(P,x.e.split))Q.push([T,bias,null]);branches++;continue}if(x.e){fail.push({phase:0,x,P});continue}if(x.limit){if(bias===initial){Q.push([P,1-initial,null]);continue}fail.push({phase:0,x,P,bias});continue}A=x}
let B=cert(P,1-bias,lim,A.H[2][3]/12+1);maxEvents=Math.max(maxEvents,B.evn);if(B.goal){done++;continue}if(B.e&&B.e.split){for(let T of split(P,B.e.split))Q.push([T,bias,A]);branches++;continue}if(B.e||B.limit){fail.push({phase:1,B,A,P,bias});continue}
if(A.H[2][3]!==B.H[2][3]||A.H[1][3]!==B.H[1][3]){done++;continue}
let d=A.H[3].map((x,i)=>x-B.H[3][i]);if(P.V.every(p=>ev(fH(d),p)>=12n*p[2])||P.V.every(p=>ev(fH(d),p)<=-12n*p[2])){done++;continue}
fail.push({phase:2,A,B,P})}
return {nodes,done,branches,maxEvents,fail,Q}}

function pellbox(l,u,D,w){l=BigInt(l);u=BigInt(u);D=BigInt(D);w=BigInt(w);let V=[],a=209n,b=181n,c=1154701n,d=1000000n;for(let U of [l,u])for(let S of [0n,1n])for(let v of [0,1]){let den=D*b*d*w;V.push(norm([U*b*d*w,v?c*D*b*w:a*D*d*w,S*D*b*d,den]))}return clip({V,H:[[D,0n,0n,-l],[-D,0n,0n,u],[0n,b,0n,-a],[0n,-d,0n,c],[0n,0n,1n,0n],[0n,0n,-w,1n]]},[2n,-1n,1n,0n])}

let total=0,leaves=0,empty=0,exceptions=0;for(let l=8;l<80;l++){let P=pellbox(l,l+1,16,181);if(!P){empty++;continue}let x=explore2(P,5000,500);if(x.Q.length)throw Error('unresolved queue '+l);for(let g of x.fail){if(!g.P.V.every(p=>ev([2n,-1n,-1n,0n],p)===0n))throw Error('unresolved nonexception '+l);exceptions++;}total+=x.nodes;leaves+=x.done;}console.log(JSON.stringify({sectors:72,total,leaves,empty,exceptions,maxCoeff}));