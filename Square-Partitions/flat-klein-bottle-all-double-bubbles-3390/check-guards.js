// Run: node check-guards.js. Optional exact rational arithmetic, not a geometric proof.
const S=10n**15n;
const q=(n,d=1)=>{n=BigInt(n);d=BigInt(d);return [n*S/d,(n*S+d-1n)/d]};
const add=([a,b],[c,d])=>[a+c,b+d], sub=([a,b],[c,d])=>[a-d,b-c];
const mul=([a,b],[c,d])=>{if(a<0n||c<0n)throw Error("nonpositive factor");return [a*c/S,(b*d+S-1n)/S]};
const div=([a,b],[c,d])=>{if(a<0n||c<=0n)throw Error("division");return [a*S/d,(b*S+c-1n)/c]};
const fs=n=>{let a=0n,b=n+1n;while(b-a>1n){const z=(a+b)/2n;if(z*z<=n)a=z;else b=z}return a};
const sqrt=([a,b])=>[fs(a*S),fs(b*S)+1n];
const lt=([a,b],[c,d],name)=>{if(!(b<c))throw Error(name);};
const pi=[q(314159,100000)[0],q(314160,100000)[1]], r3=[q(173205,100000)[0],q(173206,100000)[1]];
const Cp=sub(mul(q(8,3),pi),mul(q(2),r3)),c=sqrt(Cp);
const k=mul(q(4),sqrt(add(mul(q(2,3),pi),mul(q(1,4),r3))));
const M=sub(mul(q(1,3),pi),mul(q(1,2),r3));
lt(Cp,q(5),"pressure cap");
lt(add(div(q(1),r3),q(1,15)),div(q(4),Cp),"positive stress");
lt(div(mul(q(2),k),sub(k,c)),pi,"universal planar fit");
lt(k,mul(q(3),c),"horizontal lens fit");
lt(sqrt(mul(pi,M)),mul(q(1,3),pi),"zero-chord escape");
lt(mul(c,sqrt(M)),mul(q(2,3),pi),"extreme ratio escape");
for(const [v,n] of [[72,3],[144,4]])
 lt(sub(mul(q(1,2),add(c,sqrt(add(Cp,q(v))))),mul(q(n),sqrt(pi))),q(1,5),"slack endpoints");
lt(q(1,5),mul(q(1,6),mul(pi,sub(q(2),sqrt(q(2))))),"split excess");
lt(q(1,5),mul(q(3),sub(sqrt(sqrt(q(12))),sqrt(pi))),"hexagon excess");
globalThis.console?.log("PASS: ten strict rational comparison guards.");
"PASS";