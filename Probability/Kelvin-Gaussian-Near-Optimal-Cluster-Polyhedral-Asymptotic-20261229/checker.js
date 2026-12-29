// Integer exact combinatorial indicator and one-dimensional affine polyhedron tests.
// Rational arithmetic for endpoints.
function gcd(a,b){a=a<0n?-a:a;b=b<0n?-b:b;while(b){let r=a%b;a=b;b=r}return a||1n}
class Q{constructor(a,b=1n){a=BigInt(a);b=BigInt(b);if(b<0n){a=-a;b=-b}let g=gcd(a,b);this.a=a/g;this.b=b/g}add(v){return new Q(this.a*v.b+v.a*this.b,this.b*v.b)}sub(v){return new Q(this.a*v.b-v.a*this.b,this.b*v.b)}mul(v){return new Q(this.a*v.a,this.b*v.b)}div(v){return new Q(this.a*v.b,this.b*v.a)}cmp(v){let x=this.a*v.b-v.a*this.b;return x<0n?-1:x>0n?1:0}}
let O=new Q(1),Z=new Q(0),M=new Q(-1),q=x=>new Q(x);
function bin(n,k){if(k<0||k>n)return 0n;let s=1n;for(let i=1;i<=k;i++)s=s*BigInt(n-i+1)/BigInt(i);return s}
let comb=0,intervals=0,expansion=0,clusters=0;
for(let n=0;n<=100;n++)for(let k=1;k<=101;k++){let v=0n;for(let j=k;j<=n;j++)v+=BigInt((-1)**(j-k))*bin(j-1,k-1)*bin(n,j);if(v!==BigInt(n>=k))throw Error("Möbius");comb++}
function interval(f,mask,e){
 let lo=M,hi=O; // bounded artificial domain for exact geometric check only
 for(let i=0;i<f.length;i++)if(mask>>i&1)for(let j=0;j<f.length;j++){
 let a=f[j][0]-f[i][0],b=q(f[i][1]-f[j][1]).add(e);
 if(a===0){if(b.cmp(Z)<0)return null}else{let v=b.div(q(a));if(a>0&&v.cmp(hi)<0)hi=v;if(a<0&&v.cmp(lo)>0)lo=v}
 }if(lo.cmp(hi)>0)return null;return [lo,hi]
}
function len(iv){return iv?iv[1].sub(iv[0]):Z}
function pc(m){let n=0;for(;m;m&=m-1)n++;return n}
let seed=9137;function rnd(n){seed=(1664525*seed+1013904223)>>>0;return seed%n}
for(let p=2;p<=7;p++)for(let trial=0;trial<70;trial++){
 let f=Array.from({length:p},()=>[rnd(9)-4,rnd(9)-4]), e1=new Q(1,10000),e2=new Q(2,10000);
 let data=[];
 for(let S=1;S<(1<<p);S++){
 let I0=interval(f,S,Z),I1=interval(f,S,e1),I2=interval(f,S,e2);
 if(!I0){if(I1||I2)throw Error("inaccessible tie");data[S]=[Z,Z];intervals++;continue}
 let a=len(I0),slope=len(I1).sub(a).div(e1);
 if(len(I2).cmp(a.add(slope.mul(e2))))throw Error("linear interval expansion");expansion++;
 data[S]=[a,slope];
 }
 // Independent union intervals for size-k subsets versus all-subset Möbius formula at zero and small η.
 for(let k=1;k<=p;k++)for(let e of [Z,e1,e2]){
 let ivs=[];for(let S=1;S<(1<<p);S++)if(pc(S)===k){let I=interval(f,S,e);if(I)ivs.push(I)}
 ivs.sort((a,b)=>a[0].cmp(b[0]));let U=Z,cur=null;
 for(let I of ivs){if(cur===null){cur=[...I];continue}if(I[0].cmp(cur[1])<=0){if(I[1].cmp(cur[1])>0)cur[1]=I[1]}else{U=U.add(len(cur));cur=[...I]}}
 if(cur)U=U.add(len(cur));let V=Z;
 for(let S=1;S<(1<<p);S++)if(pc(S)>=k){let [a,b]=data[S];let c=new Q(BigInt((-1)**(pc(S)-k))*bin(pc(S)-1,k-1));V=V.add(c.mul(a.add(b.mul(e))))}
 if(U.cmp(V))throw Error("union coefficient");clusters++;
 }
}
console.log({comb,intervals,expansion,clusters});
