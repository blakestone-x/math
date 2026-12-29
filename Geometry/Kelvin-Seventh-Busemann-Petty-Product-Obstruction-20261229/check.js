// Exact arithmetic Q(phi), phi^2=phi+1, independent derivation of M_P.
const gcd=(a,b)=>{a=a<0n?-a:a;b=b<0n?-b:b;while(b){[a,b]=[b,a%b]}return a};
function F(a,b=0n,d=1n){a=BigInt(a);b=BigInt(b);d=BigInt(d);if(d<0){a=-a;b=-b;d=-d}if(!d)throw Error('zero');let g=gcd(gcd(a,b),d);return [a/g,b/g,d/g]}
const add=([a,b,d],[u,v,w])=>F(a*w+u*d,b*w+v*d,d*w);
const neg=([a,b,d])=>F(-a,-b,d);
const sub=(x,y)=>add(x,neg(y));
const mul=([a,b,d],[u,v,w])=>F(a*u+b*v,a*v+b*u+b*v,d*w);
const inv=([a,b,d])=>F(d*(a+b),-d*b,a*a+a*b-b*b);
const div=(x,y)=>mul(x,inv(y));
const phi=F(0,1),phi2=mul(phi,phi),phi4=mul(phi2,phi2),sqrt5=F(-1,2);
const hT2=div(phi4,F(3)),hP2=div(phi4,add(phi,F(2)));
const WT=mul(F(5),phi2),WP=mul(F(3),mul(sqrt5,mul(phi2,phi))),W=add(WT,WP);
const HT=add(hT2,mul(sub(phi2,hT2),F(1,0,4)));
const cos72=div(sub(phi,F(1)),F(2));
const HP=add(hP2,mul(sub(phi2,hP2),div(add(F(2),cos72),F(6))));
const E2=div(add(mul(WT,HT),mul(WP,HP)),W);
const EA2=div(add(div(WT,hT2),div(WP,hP2)),W);
const M=mul(F(1,0,2),mul(E2,EA2));
const expected=F(6516,-1707,6728);
if(M.toString()!==expected.toString())throw Error('M mismatch '+M);
function fmt(x){return x.map(String)}
console.log(JSON.stringify({hT2:fmt(hT2),hP2:fmt(hP2),WT:fmt(WT),WP:fmt(WP),W:fmt(W),HT:fmt(HT),HP:fmt(HP),E2:fmt(E2),EA2:fmt(EA2),M:fmt(M)}));

// Output {"hT2":["2","3","3"],"hP2":["3","4","5"],"WT":["5","5","1"],"WP":["9","12","1"],"W":["14","17","1"],"HT":["3","4","4"],"HP":["43","54","60"],"E2":["419","542","580"],"EA2":["330","-195","29"],"M":["6516","-1707","6728"]}
