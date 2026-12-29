"use strict";
function trim(p){while(p.length&&!p.at(-1))p.pop();return p;}
function gcd(a,b){a=a<0n?-a:a;b=b<0n?-b:b;while(b)[a,b]=[b,a%b];return a;}
function primitive(p){p=trim(p.slice());if(!p.length)return p;let g=0n;for(let x of p)g=gcd(g,x);if(p.at(-1)<0n)g=-g;return p.map(x=>x/g);}
function pgcd(p,q){p=primitive(p);q=primitive(q);while(q.length){let r=p.slice();while(r.length>=q.length){let e=r.length-q.length,z=r.at(-1),w=q.at(-1);r=r.map(x=>x*w);for(let i=0;i<q.length;i++)r[i+e]-=z*q[i];r=primitive(r);}p=q;q=r;}return primitive(p);}
function div(p,q){p=trim(p.slice());q=trim(q.slice());if(!q.length)throw Error("zero divisor");let r=Array(Math.max(0,p.length-q.length+1)).fill(0n);while(p.length>=q.length){let e=p.length-q.length,z=p.at(-1),w=q.at(-1);if(z%w)throw Error("nonintegral div");r[e]=z/w;for(let i=0;i<q.length;i++)p[i+e]-=r[e]*q[i];trim(p);}if(p.length)throw Error("remainder");return trim(r);}
function mul(p,q){let r=Array(Math.max(0,p.length+q.length-1)).fill(0n);for(let i=0;i<p.length;i++)for(let j=0;j<q.length;j++)r[i+j]+=p[i]*q[j];return trim(r);}
function arr(p){return p.map(BigInt)}
function shiftOff(p){let i=p.findIndex(x=>!!x);return i<0?[]:p.slice(i);}
function stripGcd(p,q){return pgcd(shiftOff(p),shiftOff(q));}
function Laurent(p){let m=new Map;for(let i=0;i<p.length;i++)if(p[i])m.set(i,p[i]);return m;}
function Lstar(p){return new Map([...p].map(([i,z])=>[-i,z]));}
function Lmul(p,q){let r=new Map;for(let [i,a]of p)for(let[j,b]of q){let k=i+j;r.set(k,(r.get(k)||0n)+a*b)}for(let [i,z]of r)if(!z)r.delete(i);return r;}
function Ladd(p,q){let r=new Map(p);for(let [i,z]of q)r.set(i,(r.get(i)||0n)+z);for(let [i,z]of r)if(!z)r.delete(i);return r;}
function Lneg(p){return new Map([...p].map(([i,z])=>[i,-z]));}
function eq(p,q){return p.size===q.size&&[...p].every(([i,z])=>q.get(i)===z)}
function Ldiv(p,q){if(!p.size)return new Map;if(!q.size)throw Error("zero divisor");let i=Math.min(...p.keys()),j=Math.min(...q.keys());let a=Array(Math.max(...p.keys())-i+1).fill(0n),b=Array(Math.max(...q.keys())-j+1).fill(0n);for(let[k,z]of p)a[k-i]=z;for(let[k,z]of q)b[k-j]=z;return new Map([...Laurent(div(a,b))].map(([k,z])=>[k+i-j,z]));}
function norm(p,q){return Ladd(Lmul(p,Lstar(p)),Lmul(q,Lstar(q)));}
function unitcoeff(p){return [...p.values()].every(z=>z===1n||z===-1n);}
let cnt={arrays:0,pairs:0,positiveWidth:0,graphConnected:0,closureGain:0,edges:0,factorRows:0,weight:0};
function keyAC(A,w,h,neg=false){let v=[];for(let dy=0;dy<h;dy++)for(let dx=-(w-1);dx<w;dx++){if(dy===0&&dx<=0)continue;let z=0;for(let y=0;y+dy<h;y++)for(let x=0;x<w;x++)if(x+dx>=0&&x+dx<w)z+=A[y*w+x]*A[(y+dy)*w+x+dx];v.push(neg?-z:z)}return v.join(",")}
function rows(A,w,h,axis){let v=[];for(let y=0;y<(axis?h:w);y++){let p=[];for(let x=0;x<(axis?w:h);x++)p.push(BigInt(A[axis?y*w+x:x*w+y]));v.push(trim(p));}while(v.length&&!v[0].length)v.shift();while(v.length&&!v.at(-1).length)v.pop();return v;}
function check(A,B,w,h,axis){let a=rows(A,w,h,axis),b=rows(B,w,h,axis);if(a.length!==b.length)throw Error("width");if(a.length<2)return;cnt.positiveWidth++;let L=[];for(let i=0;i<a.length;i++)if(a[i].length||b[i].length)L.push(i);let M=new Map;for(let u of L)for(let v of L)if(v>u){let z=M.get(v-u)||[];z.push([u,v]);M.set(v-u,z)}let E=[...M.values()].filter(z=>z.length===1).map(z=>z[0]),C,comp,initialCC=-1;
while(true){C=new Map;comp=new Map;let cc=0;for(let s of L)if(!C.has(s)){C.set(s,0);comp.set(s,cc++);let Q=[s];for(let u of Q)for(let [v,z]of E){let x=v===u?z:z===u?v:-1;if(x<0)continue;if(!C.has(x)){C.set(x,1-C.get(u));comp.set(x,comp.get(u));Q.push(x)}else if(C.get(x)===C.get(u))throw Error("odd cycle");}}
if(initialCC<0)initialCC=cc;
if(cc===1){if(initialCC>1)cnt.closureGain++;break;}
let next=[];for(let list of M.values()){let rest=list.filter(([u,v])=>!(comp.get(u)===comp.get(v)&&C.get(u)!==C.get(v)));if(rest.length===1)next.push(rest[0]);}if(!next.length)return;E.push(...next);
}
cnt.graphConnected++;cnt.edges+=E.length;
let d0=stripGcd(a[0],b[0]),c=Laurent(div(a[0],d0)),d=Laurent(div(b[0],d0));if(!c.size||!d.size)throw Error("degenerate");let s=norm(c,d);if(s.size!==1||!s.has(0)||s.get(0)<2n)throw Error("first norm");if(!unitcoeff(c)||!unitcoeff(d))throw Error("first ternary");let gg=new Map,hh=new Map;
for(let i of L){let ap=Laurent(a[i]),bp=Laurent(b[i]);let t=C.get(i)?Ldiv(ap,Lstar(d)):Ldiv(ap,c);let aa=C.get(i)?Lmul(t,Lstar(d)):Lmul(t,c),bb=C.get(i)?Lneg(Lmul(t,Lstar(c))):Lmul(t,d);if(!eq(aa,ap)||!eq(bb,bp))throw Error("row factor");if(!unitcoeff(t))throw Error("second ternary");(C.get(i)?hh:gg).set(i,t);cnt.factorRows++}
let z=new Map;for(let p of [gg,hh])for(let[i,k]of p)for(let[j,l]of p){let r=Lmul(k,Lstar(l));z.set(i-j,Ladd(z.get(i-j)||new Map,r));}for(let [i,p]of z)if(i!==0&&p.size)throw Error("second y norm");let m=z.get(0);if(m.size!==1||!m.has(0)||m.get(0)<2n)throw Error("second norm");let actual=A.filter(Boolean).length+B.filter(Boolean).length;if(BigInt(actual)!==s.get(0)*m.get(0))throw Error("weight");cnt.weight++;
}
for(let [w,h]of [[2,2],[3,2],[3,3]]){
 let M=new Map;for(let q=1;q<3**(w*h);q++){let z=q,A=[];for(let j=0;j<w*h;j++){A.push(z%3-1);z=Math.floor(z/3)}if(!A.some(Boolean))continue;cnt.arrays++;let k=keyAC(A,w,h),l=M.get(k)||[];l.push(A);M.set(k,l);}
 // all nonzero arrays enumerated; q=0 corresponds all -1 and must include
 let all=Array(w*h).fill(-1),ka=keyAC(all,w,h),la=M.get(ka)||[];la.push(all);M.set(ka,la);cnt.arrays++;
 for(let L of M.values())for(let A of L){let R=M.get(keyAC(A,w,h,true))||[];for(let B of R){cnt.pairs++;for(let axis of [0,1])check(A,B,w,h,axis)}}
}
let generated=0,multi=0;
for(let sx=1;sx<=3;sx++)for(let dx=-2;dx<=2;dx++)for(let sy=1;sy<=3;sy++)for(let M=4;M<=9;M++)for(let slope of [-1,0,1]){
 let c=new Map([[0,1n],[2*sx,1n]]),d=new Map([[dx,1n],[dx+sx,1n],[dx+2*sx,-1n]]);
 let A=new Map,B=new Map;
 function row(g,y,shift,sign){for(let[x,z]of g)A.set([x+shift,y].join(","),Number(z)*sign)}
 for(let [k,sg]of [[0,1],[2,1]]){let y=k*sy,sh=slope*y;for(let[x,z]of c)A.set([x+sh,y].join(","),Number(z)*sg);for(let[x,z]of d)B.set([x+sh,y].join(","),Number(z)*sg)}
 for(let [k,sg]of [[0,1],[1,1],[2,-1]]){let y=(M+k)*sy,sh=slope*k*sy+dx;for(let[x,z]of Lstar(d))A.set([x+sh,y].join(","),Number(z)*sg);for(let[x,z]of Lstar(c))B.set([x+sh,y].join(","),-Number(z)*sg)}
 let xs=[...A.keys(),...B.keys()].map(k=>Number(k.split(",")[0])),lo=Math.min(...xs),w=Math.max(...xs)-lo+1,h=(M+2)*sy+1;
 let aa=Array(w*h).fill(0),bb=Array(w*h).fill(0);
 for(let [k,z]of A){let[x,y]=k.split(",").map(Number);aa[y*w+x-lo]=z;}for(let [k,z]of B){let[x,y]=k.split(",").map(Number);bb[y*w+x-lo]=z;}
 let ac=keyAC(aa,w,h),bc=keyAC(bb,w,h,true);if(ac!==bc)throw Error("generated not complementary");
 let before=cnt.graphConnected;check(aa,bb,w,h,1);if(cnt.graphConnected!==before+1)throw Error("expected connected");generated++;multi+=5;
}
console.log(JSON.stringify({cnt,generated,multi}));
let four={triples:0,allowed:0,rejected:0};
for(let a=1;a<=50;a++)for(let b=1;b<=50;b++)for(let c=1;c<=50;c++){
let L=[0,a,a+b,a+b+c],M=new Map;for(let i=0;i<4;i++)for(let j=i+1;j<4;j++){let d=L[j]-L[i],list=M.get(d)||[];list.push([i,j]);M.set(d,list);}
let E=[...M.values()].filter(z=>z.length===1).map(z=>z[0]);let co=Array(4).fill(-1),odd=false;
for(let i=0;i<4;i++)if(co[i]<0){co[i]=0;let Q=[i];for(let u of Q)for(let [v,z]of E){let x=v===u?z:z===u?v:-1;if(x<0)continue;if(co[x]<0){co[x]=1-co[u];Q.push(x)}else if(co[x]===co[u])odd=true;}}
let expected=a===c||(a===b&&c===2*a)||(c===b&&a===2*c);if(expected===odd)throw Error("four-level");
four.triples++;if(expected)four.allowed++;else four.rejected++;
}
console.log(JSON.stringify(four));
