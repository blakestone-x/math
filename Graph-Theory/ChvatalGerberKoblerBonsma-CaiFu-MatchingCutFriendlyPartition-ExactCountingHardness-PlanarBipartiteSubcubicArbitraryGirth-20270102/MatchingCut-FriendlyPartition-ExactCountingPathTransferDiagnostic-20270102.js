// Exact integer diagnostic for matching-cut path signatures and extrapolation.
const assert=(x,m)=>{if(!x)throw Error(m)}, bit=(x,j)=>(x>>j)&1;
let robust=0,factor=0,pathChecks=0;
for(let ext=0;ext<8;ext++) {
  let ok=[];
  for(let s=0;s<32;s++){
    const h0=bit(s,0),h1=bit(s,1);
    let a=0,b=0,c=true;
    for(let i=0;i<3;i++){let x=bit(s,i+2);a+=x^h0;b+=x^h1;
      if((x^h0)+(x^h1)+(x^bit(ext,i))>1)c=false}
    if(a<=1&&b<=1&&c)ok.push(s);
  }
  assert(ok.length===2&&ok[0]===0&&ok[1]===31,"robust");robust++;
}
let f=[];
for(let s=0;s<16;s++){let n=0;for(let t=0;t<8;t++){
  let x=bit(t,0),z=bit(t,1),y=bit(t,2);
  if((x^bit(s,0))+(x^bit(s,1))+(x^z)<=1&&(y^bit(s,2))+(y^bit(s,3))+(y^z)<=1&&(z^x)+(z^y)<=1)n++;
}assert(n===(s===0||s===15?1:2),"factor");f.push(n);factor++}
for(let s=0;s<16;s++){let v=0;for(let t=0;t<16;t++){let parity=0;for(let k=0;k<4;k++)parity^=bit(s&t,k);v+=(parity?-1:1)*f[t]}let wt=0;for(let k=0;k<4;k++)wt+=bit(s,k);assert(v===(wt===0?30:wt%2?0:-2),"Hadamard")}
function trans(L,z,p,q){ // signed local recursion, q omitted = arbitrary
  let a=p===0?1n:0n,b=p===1?BigInt(z):0n;
  for(let i=1;i<L;i++)[a,b]=[a+b,BigInt(z)*a];
  return q===undefined?a+b:q?b:a;
}
function W(L,c,p,q){return (trans(L,1,p,q)+(c?-1n:1n)*trans(L,-1,p,q))/2n}
function M(L,c,p){return (trans(L,1,p)+(c?-1n:1n)*trans(L,-1,p))/2n}
for(let L=1;L<=12;L++)for(let c=0;c<2;c++)for(let p=0;p<2;p++)for(let q=0;q<2;q++){
 let n=0n;for(let x=0;x<1<<L;x++){if((x&(x<<1))!==0||bit(x,0)!==p||bit(x,L-1)!==q)continue;let par=0;for(let i=0;i<L;i++)par^=bit(x,i);if(par===c)n++}
 assert(W(L,c,p,q)===n,"path");pathChecks++;
}
function polynomial(m){let luc=[2n,1n];while(luc.length<=6*m)luc.push(luc.at(-1)+luc.at(-2));
 let p=[-1n,0n,0n,1n];for(let d=1;d<=m;d++){let q=Array(p.length+6).fill(0n);for(let i=0;i<p.length;i++){q[i]+=p[i];q[i+3]-=p[i]*luc[6*d];q[i+6]+=p[i]}p=q}return p}
function recover(m,j0,fn){let p=polynomial(m),D=p.length-1,a=[];for(let j=j0;j<j0+D;j++)a.push(fn(j));for(let j=j0-1;j>=0;j--){let z=0n;for(let i=1;i<=D;i++)z+=p[i]*a[i-1];a.unshift(z);a.pop()}return a[0]}
let rec=0;for(let d=2;d<=3;d++)for(let s=0;s<2;s++)for(let t=0;t<1<<d;t++){
 let fn=j=>{let a=0n;for(let mask=0;mask<1<<d;mask++){if(mask&(mask-1))continue;let b=1n;for(let i=0;i<d;i++)b*=M(2*j,s^bit(t,i),bit(mask,i));a+=b}return a};
 assert(recover(d,2,fn)===(t===(s?(1<<d)-1:0)?1n:0n),"wire extrapolation");rec++
}
for(let n=3;n<=5;n++){
 let fn=j=>{let vals=Array.from({length:8},(_,i)=>W(1+2*j,bit(i,0),bit(i,1),bit(i,2)));let a=0n;for(let s=0;s<1<<n;s++)for(let p=0;p<1<<(2*n);p++){
  let b=1n;for(let i=0;i<n;i++){let prev=(i+n-1)%n;if(bit(p,2*i)+bit(p,2*prev+1)>1){b=0n;break}b*=vals[(bit(s,i)^bit(s,(i+1)%n))+2*bit(p,2*i)+4*bit(p,2*i+1)]}
 a+=b}return a};
 assert(recover(n,3,fn)===fn(0),"subdivision extrapolation");rec++
}
console.log({robust,factor,pathChecks,recurrenceChecks:rec,result:"PASS"});
