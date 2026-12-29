let n=0,nneg=0,npos=0,proj=0,bump=0,endpoint=0;
for(let c=1;c<=8;c++)for(let C=c;C<=8;C++)for(let ph=-8;ph<=8;ph++)for(let b=-8;b<=8;b++)for(let sE=0;sE<=15;sE++)for(let s=sE;s<=15;s++){
// c,C are divided by 8, phi', b,sE,s integers, check pointwise sufficient bounds.
if(s<Math.abs(ph)||8*sE<8*ph+C*b)continue;
const F=8*ph+c*b,D=s-sE;
// c D <= s-F (both times 8)
if(c*D>8*s-F)throw "phase";
n++;if(b<0)nneg++;else npos++;
}
// exact pythagorean triples projection gap cauchy pointwise, and radial normalization bump derivative
for(let a=1;a<=24;a++)for(let b=0;b<=24;b++){let s=a*a+b*b,t=Math.abs(a*a-b*b),z=2*a*b;if(z*z!==s*s-t*t||z*z>2*s*(s-t))throw "projection";proj++;}
for(let h=1;h<=24;h++)for(let f=0;f<=24;f++)for(let fp=-24;fp<=24;fp++){// h,f use denominator 10; f' same denominator. h² f² denominator 10^4
let q=10000n,rf=BigInt(h*h*f*f),rp=BigInt(h*h*fp*fp),den=q+rf;
// derivative formula 1/(1+rf/q)+(rp/q)/(1+rf/q)^2 <= 1+rp/q
if((q*den+rp*q)*q>(q+rp)*den*den)throw "bump";bump++;}
for(let p=1;p<=15;p++)for(let q=p+1;q<=25;q++){// sin α=2pq/(p²+q²), cos α=(q²-p²)/(p²+q²), a=1/sin α.
let T=BigInt(2*p*q),C=BigInt(q*q-p*p),Z=BigInt(p*p+q*q);
// D=(Z²-T²)/(TZ)=C²/(TZ); tanα=c/D => T/Z / (C/Z)=T/C = (C/Z)/(C²/(TZ)).
if(T*T+C*C!==Z*Z||Z*Z-T*T!==C*C)throw "rect";endpoint++;}
console.log({n,nneg,npos,proj,bump,endpoint});