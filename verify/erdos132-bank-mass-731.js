"use strict";
// Exact rational unit rotations: tan(gap/2) = 1/d. Coordinates share Q.
const add=([a,b],[c,d])=>[a+c,b+d], sub=([a,b],[c,d])=>[a-c,b-d];
const mul=([a,b],[c,d])=>[a*c-b*d,a*d+b*c], norm=([a,b])=>a*a+b*b;
const scale=([a,b],n)=>[a*n,b*n];
const need=(b,s)=>{if(!b)throw Error(s);};
let retained=0,wide=0,crosses=0,banks=0,balanced=0;
for(let mask=0;mask<64;mask++){
 const w=Array.from({length:6},(_,i)=>mask>>i&1);
 if(w.some((x,i)=>i>=2&&x===w[i-1]&&x===w[i-2]))continue;
 for(let row=0;row<729;row++){
  let t=row;const ds=Array.from({length:6},()=>{let x=t%3;t=Math.floor(t/3);return [6n,11n,20n][x];});
  if(new Set(ds).size<3)continue;
  const us=ds.map(d=>[d*d-1n,2n*d]), den=ds.map(d=>d*d+1n);
  const Q=den.reduce((a,b)=>a*b,1n), O=[Q,0n], rot=(i,z)=>mul(z,us[i]).map(x=>{need(x%den[i]===0n,"noninteger");return x/den[i];});
  const v=[O];let s=[O,O];for(let i=0;i<6;i++){v.push(rot(i,v[i]));s[w[i]]=rot(i,s[w[i]]);}
  if(v[6][0]<0n)continue; // all total spans here are < pi.
  const maxcos=s[0][0]>s[1][0]?s[0][0]:s[1][0]; // cosine of smaller bank mass
  if(2n*(maxcos-v[6][0])>Q)continue;
  retained++;if(2n*v[6][0]<Q)wide++;if(s[0][0]===s[1][0])balanced++;
  const D=v.slice(1).map((x,i)=>sub(x,v[i]));
  const fb=norm(sub(add(O,v[6]),s[0])); let hi=0n,lo=Q*Q;
  for(let col=0;col<2;col++){
   const idx=w.map((x,i)=>x===col?i:-1).filter(i=>i>=0);
   for(let i=0;i<idx.length;i++){let chord=[0n,0n];for(let j=i;j<idx.length;j++){
    chord=add(chord,D[idx[j]]);let len=norm(chord);banks++;if(len>hi)hi=len;
    need(len<=2n*Q*(Q-s[col][0]),"bank bound");
   }}
  }
  for(let i=0;i<6;i++)for(let j=i+1;j<6;j++)if(w[i]!==w[j]){
   let c=v[i];for(let k=i;k<=j;k++)if(w[k]===w[j])c=add(c,D[k]);
   let len=norm(c); crosses++;if(len<lo)lo=len;
   need(len>fb && len<Q*Q,"strict cross bounds");
  }
  need(lo>hi,"separation");
 }
}
console.log({retained,wide,balanced,banks,crosses});
