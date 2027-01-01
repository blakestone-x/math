"use strict";
const out=typeof text==="function"?text:console.log;
const mul=(a,b)=>{let c=0;for(;b;b>>=1){if(b&1)c^=a;a<<=1;if(a&4)a^=7;}return c;};
const sq=a=>mul(a,a), inv=a=>{if(!a)throw Error("inv0");return sq(a)};
const va=(v,w)=>[v[0]^w[0],v[1]^w[1]];
const sc=(a,v)=>v.map(x=>mul(a,x));
const mv=(g,v)=>[mul(g[0],v[0])^mul(g[1],v[1]),mul(g[2],v[0])^mul(g[3],v[1])];
const det=(v,w)=>mul(v[0],w[1])^mul(v[1],w[0]);
const A=(y,v)=>[mul(y[0],v[1]),mul(y[1],v[0])];
const C=(v,w)=>sc(2,va(A(w.map(sq),v),A(v.map(sq),w)));
const pack=(v,w,t)=>v[0]|(v[1]<<2)|(w<<4)|(t[0]<<6)|(t[1]<<8);
const unpack=(x)=>[[x&3,(x>>2)&3],(x>>4)&3,[(x>>6)&3,(x>>8)&3]];
const br=(x,y)=>{let [v,w,t]=unpack(x),[u,z,s]=unpack(y);return pack([0,0],det(v,u),va(C(v,u),va(sc(z,v),sc(w,u))));};
const basis=Array.from({length:10},(_,i)=>1<<i);
let jac=0;for(let x of basis)for(let y of basis)for(let z of basis){jac++;if(br(x,br(y,z))^br(y,br(z,x))^br(z,br(x,y))) throw Error("Jacobi");}
for(let x=0;x<1024;x++)if(br(x,x))throw Error("alternation");
const autos=[];let gl=0, mats=0;
for(let a=0;a<4;a++)for(let b=0;b<4;b++)for(let c=0;c<4;c++)for(let e=0;e<4;e++){
 let g=[a,b,c,e],d=mul(a,e)^mul(b,c);if(!d)continue;gl++;
 // lambda(y) is scalar difference, evaluate left product on basis with g^-1.
 const lam=y=>{let gi=[mul(e,inv(d)),mul(b,inv(d)),mul(c,inv(d)),mul(a,inv(d))];
  let col=[1,0],L=sc(d,mv(g,A(y,mv(gi,col)))),R=A(mv(g.map(sq),y),col),D=va(L,R);
  let col2=[0,1],L2=sc(d,mv(g,A(y,mv(gi,col2)))),R2=A(mv(g.map(sq),y),col2),D2=va(L2,R2);
  if(D[1]||D2[0]||D[0]!==D2[1])throw Error("scalar identity");mats++;return D[0];};
 const ell=[lam([1,0]),lam([0,1])];for(let y0=0;y0<4;y0++)for(let y1=0;y1<4;y1++)if(lam([y0,y1])!==(mul(ell[0],y0)^mul(ell[1],y1)))throw Error("linear scalar");
 autos.push(x=>{let[v,w,t]=unpack(x);return pack(mv(g,v),mul(d,w)^mul(2,mul(ell[0],sq(v[0]))^mul(ell[1],sq(v[1]))),sc(d,mv(g,t)));});
}
for(let l0=0;l0<4;l0++)for(let l1=0;l1<4;l1++)autos.push(x=>{let[v,w,t]=unpack(x);return pack(v,w^mul(l0,v[0])^mul(l1,v[1]),va(t,sc(w,[l1,l0])));});
// all elementary F2-linear V-to-T central shifts
for(let vi=0;vi<4;vi++)for(let ti=0;ti<4;ti++)autos.push(x=>x^(((x>>vi)&1)<<(6+ti)));
let preservation=0,bij=0;
for(let f of autos){
 let seen=new Set;for(let x=0;x<1024;x++)seen.add(f(x));if(seen.size!==1024)throw Error("nonbijective");bij++;
 for(let x of basis)for(let y of basis){preservation++;if(br(f(x),f(y))!==f(br(x,y)))throw Error("bracket preservation");}
}
const x0=pack([1,0],0,[0,0]),w0=pack([0,0],1,[0,0]),t0=pack([0,0],0,[1,0]);
const U=Array.from({length:8},(_,i)=>(i&1?x0:0)^(i&2?w0:0)^(i&4?t0:0));
for(let x of U)for(let y of U)if(!U.includes(br(x,y)))throw Error("subalgebra");
let seen=new Set(U),todo=U.slice();for(let k=0;k<todo.length;k++)for(let f of autos){let y=f(todo[k]);if(!seen.has(y)){seen.add(y);todo.push(y);}}
if(seen.size!==1024)throw Error("not covering");
let basisBracketSet=new Set;for(let x of basis)for(let y of basis)basisBracketSet.add(br(x,y));
const rank=(arr)=>{let rows=Array(10).fill(0),r=0;for(let a of arr){for(let i=9;i>=0;i--)if(a>>i&1){if(rows[i])a^=rows[i];else{rows[i]=a;r++;break;}}}return {r,rows}};
let g2=rank(basisBracketSet),g3=rank(g2.rows.flatMap(x=>basis.map(y=>br(x,y)))),g4=rank(g3.rows.flatMap(x=>basis.map(y=>br(x,y))));
if(g2.r!==6||g3.r!==4||g4.r!==0)throw Error("class dimensions");
out({field:"F4=F2[w]/(w^2+w+1)",lambda:"omega",jacobiBasisTriples:jac,alternation:1024,GL2:gl,scalarColumnChecks:mats,automorphismMaps:autos.length,bijectiveMaps:bij,basisBracketChecks:preservation,coveredElements:seen.size,lowerCentralDimensions:[10,g2.r,g3.r,g4.r],status:"PASS"});

