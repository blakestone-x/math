// Finite local corroboration of exact component indices; not needed by proof.
const n=4,M=1<<n,mod=x=>((x%M)+M)%M;
function inv(a){for(let x=1;x<M;x+=2)if(mod(a*x)===1)return x;throw Error("bad denominator")}
function mul([a,b,c,d],[e,f,g,h]){return [mod(a*e-b*f-c*g-d*h),mod(a*f+b*e+c*h-d*g),mod(a*g-b*h+c*e+d*f),mod(a*h+b*g-c*f+d*e)]}
function perms(a){if(!a.length)return [[]];return a.flatMap((v,i)=>perms(a.slice(0,i).concat(a.slice(i+1))).map(x=>[v,...x]))}
const ps=perms([0,1,2]);
function signedOrbit(v){let out=[];for(let p of ps){let parity=0;for(let i=0;i<3;i++)for(let j=i+1;j<3;j++)parity^=+(p[i]>p[j]);for(let s=0;s<8;s++)if((s.toString(2).replaceAll("0","").length&1)===parity)out.push(p.map((x,i)=>mod(v[x]*(s>>i&1?-1:1))))}return out}
function close(gens){let a=[[1,0,0,0]],seen=new Set(["1,0,0,0"]);for(let i=0;i<a.length;i++)for(let s of gens){let x=mul(a[i],s),z=x.join(",");if(!seen.has(z)){seen.add(z);a.push(x)}}return a.length}
// A residue tuple mod 2^n lifts to integral norm1 iff norm ≡1 mod2^{n+1}:
// necessity immediate; sufficient by adjusting its unique odd entry by
// 2^n times a 2-adic integer, with derivative odd after dividing equation
// by 2^{n+1} (Hensel).
let tot=0;for(let a=0;a<M;a++)for(let b=0;b<M;b++)for(let c=0;c<M;c++)for(let d=0;d<M;d++)if((a*a+b*b+c*c+d*d)%(2*M)===1)tot++;
if(tot!==32*8**(n-2))throw Error("local quotient count");
const samples=[["eps+ w2 m1",-1,[2,2,0],3,24],["eps- w2 m1",1,[2,2,0],3,12],["eps+ w1 m2",-3,[4,0,0],5,96],["eps+ w2 m2",-7,[4,4,0],9,192],["eps+ w3 m2",-11,[4,4,4],13,384],["eps- w1 m2",3,[4,0,0],5,96],["eps- w2 m2",7,[4,4,0],9,96],["eps- w3 m2",11,[4,4,4],13,384]];
for(let [name,a,v,b,expected] of samples){
 if(a*a+v.reduce((s,x)=>s+x*x,0)!==b*b)throw Error("norm");
 const ii=inv(b),gens=signedOrbit(v.map(x=>mod(x*ii))).map(w=>[mod(a*ii),...w]),size=close(gens);
 if(3*tot/size!==expected)throw Error(name);
 console.log(name,size,expected);
}
const gens=signedOrbit([1,0,0]).map(w=>[0,...w]).concat(signedOrbit([-inv(3),2*inv(3),2*inv(3)]).map(w=>[0,...w]));
if(close(gens)!==tot)throw Error("q2");
console.log("PASS",tot);