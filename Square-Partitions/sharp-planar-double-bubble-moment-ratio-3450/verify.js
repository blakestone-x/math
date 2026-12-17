"use strict";
// Exact outward dyadic intervals, with fourth-order normalized Taylor jets.
// There are no library dependencies.  No binary floating-point operations
// are used for interval endpoints.
const LIMIT=4, M=176;
const BITS=82n, Q=1n<<BITS, zero=[0n,0n], one=[Q,Q];
function check(x,m='verification failure'){if(!x)throw new Error(m);}
function fl(a,b){return a>=0n?a/b:-((-a+b-1n)/b);}
function rat(a,b=1){a=BigInt(a)*Q;b=BigInt(b);check(b>0n);return [fl(a,b),-fl(-a,b)];}
// i*: interval sum, difference, integer multiple, product, reciprocal and square root.
function ip(a,b){return [a[0]+b[0],a[1]+b[1]];}
function im(a,b){return [a[0]-b[1],a[1]-b[0]];}
function it(a,n){n=BigInt(n);return n>=0?[a[0]*n,a[1]*n]:[a[1]*n,a[0]*n];}
function ix(a,b){
  let [l,h]=a,[p,q]=b,u,v;
  if(p>=0n){u=l>=0n?l*p:l*q; v=h>=0n?h*q:h*p;}
  else if(q<=0n){u=h<=0n?h*q:h*p; v=l<=0n?l*p:l*q;}
  else if(l>=0n){u=h*p;v=h*q;}
  else if(h<=0n){u=l*q;v=l*p;}
  else{let x=l*q,y=h*p;u=x<y?x:y;x=l*p;y=h*q;v=x>y?x:y;}
  return [u>>BITS,-((-v)>>BITS)];
}
function ir(a){let [l,h]=a;check(l>0n);return [(Q*Q)/h,(Q*Q+l-1n)/l];}
function root(a){check(a>0n);let z=Q;while(z*z<a)z*=2n;for(;;){let b=(z+a/z)>>1n;if(b>=z)return z;z=b;}}
function isqrt(a){return [root(a[0]*Q),root(a[1]*Q)+1n];}
function ataninv(n){let s=zero;for(let k=0;k<24;k++)s=ip(s,rat(k%2?-1:1,BigInt(2*k+1)*BigInt(n)**BigInt(2*k+1)));
return [s[0],s[1]+rat(1,49n*BigInt(n)**49n)[1]];}
const pi=im(it(ataninv(5),16),it(ataninv(239),4)),sqrt3=isqrt(rat(3));
// j*: jets of intervals, entry j enclosing the jth derivative divided by j!.
function jc(a){return [a,zero,zero,zero,zero];}
function cn(a,b=1){return jc(rat(a,b));}
function jt(a,n){return a.map(x=>it(x,n));}
function jp(a,b){return a.map((x,j)=>ip(x,b[j]));}
function jm(a,b){return a.map((x,j)=>im(x,b[j]));}
function jx(a,b){let r=[];for(let j=0;j<=LIMIT;j++){
 let u=ix(a[0],b[j]);for(let k=1;k<=j;k++)u=ip(u,ix(a[k],b[j-k]));r.push(u);
}return r;}
function mul(...a){return a.reduce(jx);}
function jr(a){let b=[ir(a[0])];for(let j=1;j<=LIMIT;j++){
 let v=zero;for(let k=1;k<=j;k++)v=ip(v,ix(a[k],b[j-k]));b.push(ix(it(v,-1),b[0]));
}return b;}
function jsqrt(a){let b=[isqrt(a[0])],r=ir(it(b[0],2));for(let j=1;j<=LIMIT;j++){
 let v=a[j];for(let k=1;k<j;k++)v=im(v,ix(b[k],b[j-k]));b.push(ix(v,r));
}return b;}
function bin(n,k){let z=1n;for(let i=1;i<=k;i++)z=z*BigInt(n+1-i)/BigInt(i);return z;}
// (-1)^m binom(l+3/2,m) B(l+5/2+m,k+1), as dyadic enclosures.
const idx=[[0,0],[1,0],[2,0],[3,0],[0,1],[1,1]];
const coeff=idx.map(([k,l])=>{
 let a=1n,b=1n,out=[];
 for(let j=0;j<=k;j++){a*=2n*BigInt(j||1);b*=BigInt(2*l+5+2*j);}
 out.push(rat(a,b));
 for(let m=0;m<M;m++){
   a*=BigInt(2*m-2*l-3)*BigInt(2*l+5+2*m);
   b*=BigInt(2*m+2)*BigInt(2*l+5+2*m+2*k+2);
   out.push(rat(a,b));
 }
 return out;
});
const tail=[0,1,2,3,4].map(j=>{
 // sum_{m>M} binom(m,j)(3/4)^(m-j). Ratio <= 3(M+2)/(4(M+2-j)).
 let a=bin(M+1,j)*3n**BigInt(M+1-j)*BigInt(4*(M+2-j));
 let b=4n**BigInt(M+1-j)*BigInt(M+2-4*j);
 let e=rat(a,b)[1];return [-e,e];
});
// Horner first for normalized rho derivatives, then substitution in the s jet.
function ser(c,rho){
 const x=rho[0];let h=[zero,zero,zero,zero,zero];
 for(let m=M;m>=0;m--){for(let j=4;j>=1;j--)h[j]=ip(ix(h[j],x),h[j-1]);h[0]=ip(ix(h[0],x),c[m]);}
 let z=rho.slice();z[0]=zero;
 let a=jc(ip(h[4],tail[4]));for(let j=3;j>=0;j--){a=jx(a,z);a[0]=ip(h[j],tail[j]);}
 return a;
}
// Six cap moments in idx order. The exact rho range is [0,3/4].
function caps(t){
 let t2=jx(t,t),den=jp(cn(1),t2),r=jm(cn(1),jr(den));
 r[0]=[r[0][0]>0n?r[0][0]:0n,r[0][1]<(Q*3n/4n)?r[0][1]:Q*3n/4n];
 check(r[0][0]<=r[0][1]);
 let v=jsqrt(den),v3=jx(den,v),pow=[t2];
 for(let k=1;k<=3;k++)pow.push(jx(pow[k-1],t));
 return idx.map(([k,l],j)=>mul(cn(4,(2*l+1)*(2*l+3)),pow[k],l?v3:v,ser(coeff[j],r)));
}
// U1,U2,U3 and V1 are translated excess moments after removing powers of z.
function numerDen(s){
 let minus=jm(cn(3),s),plus=jp(cn(3),s),s2=jx(s,s),ri=jr(jp(cn(3),s2));
 let a=jx(jm(cn(3),s2),ri),z=mul(jc(it(sqrt3,2)),s,ri);
 let t1=mul(s,jc(ir(sqrt3))),t2=mul(jc(sqrt3),jp(cn(1),s),jr(minus)),
 t3=mul(jc(sqrt3),jm(cn(1),s),jr(plus));
 let c1=caps(t1),c2=caps(t2),c3=caps(t3);
 let [D00,D10,D20,D30,D01,D11]=idx.map(([k,l],j)=>jp(jm(c2[j],c1[j]),jt(c3[j],k%2?-1:1)));
 let z2=jx(z,z),z3=jx(z2,z),z5=jx(z2,z3),z6=jx(z3,z3);
 let a2=jx(a,a);
 let U1=jp(jx(a,D00),jx(z,D10)),
 U2=jp(jp(jx(a2,D00),jt(mul(a,z,D10),2)),jx(z2,D20)),
 U3=jp(jp(mul(a2,a,D00),jt(mul(a2,z,D10),3)),jp(jt(mul(a,z2,D20),3),jx(z3,D30))),
 V1=jp(jx(a,D01),jx(z,D11));
 let B0=jc(ix(pi,rat(1,4))),B2=jc(ix(pi,rat(1,24)));
 let mass=jp(B0,jx(z3,D00)),X2=jp(B2,jx(z3,U2)),Z2=jp(B2,jx(z5,D01)),mm=jx(mass,mass);
 let N=jp(jm(jx(U3,mm),jt(mul(U1,X2,mass),3)),jt(mul(z6,U1,U1,U1),2)),
 D=jm(mul(U1,Z2,mass),mul(z2,V1,mm));
 return [N,D];
}
// Only orders 0 through 3 of W are used; N,D are known through order 4.
function wronskian(l,h){
 let [N,D]=numerDen([[l,h],one,zero,zero,zero]);
 let DJ=a=>[it(a[1],1),it(a[2],2),it(a[3],3),it(a[4],4),zero];
 return [jm(jx(DJ(N),D),jx(N,DJ(D))).slice(0,4),D];
}

const [NN,DD]=numerDen([one,one,zero,zero,zero]);
check(DD[1][1]<0n,'denominator derivative');
const Rstar=ix(it(NN[1],-1),ir(it(DD[1],-1)));
check(Rstar[0]>rat(4623357647,1000000000)[1]&&Rstar[1]<rat(4623357648,1000000000)[0],'endpoint value');
// Independent end-ratio expression from differentiating the symmetric figure.
function poly(a,b,c){return ip(ip(it(ix(pi,pi),a),it(ix(pi,sqrt3),b)),rat(c));}
const endpoint=ix(poly(134400,751680,1712421),ir(poly(89600,108000,69984)));
check(endpoint[0]>rat(4623357647,1000000000)[1]&&endpoint[1]<rat(4623357648,1000000000)[0],'closed form interval');
check(endpoint[0]<=Rstar[1]&&Rstar[0]<=endpoint[1],'incompatible end-ratio enclosures');

// Analytic endpoint vanishings are proved in the manuscript. Interior boxes
// use midpoint Taylor expansions with the final derivative on the entire box.
let left=0,right=0,interior=0,maxDepth=0,coverage=0n;
function cover(l,h,k){
 check(k<=24,'subdivision depth exceeded');
 const c=(l+h)>>1n;
 check(l<c&&c<h&&2n*c===l+h);
 const [w,D]=wronskian(l,h);
 if(l===0n&&w[1][0]>0n&&D[0][0]>0n){left++;}
 else if(h===Q&&w[3][1]<0n&&D[1][1]<0n){right++;}
 else{
  const [mid,dc]=wronskian(c,c),d=[l-c,h-c];
  let value=w[3];
  for(let j=2;j>=0;j--)value=ip(mid[j],ix(d,value));
  let bound=D[4];for(let j=3;j>=0;j--)bound=ip(dc[j],ix(d,bound));
  if(value[0]<=0n||bound[0]<=0n){cover(l,c,k+1);cover(c,h,k+1);return;}
  interior++;
 }
 if(k>maxDepth)maxDepth=k;
 coverage+=h-l;
}
cover(0n,Q,0);
check(left===1&&right===1&&coverage===Q);
console.log('PASS: D,W>0 on (0,1); 4.623357647<R*<4.623357648.');
console.log('left endpoint boxes:',left,'right endpoint boxes:',right,'interior boxes:',interior,'maximum depth:',maxDepth);
