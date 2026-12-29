// Integer-only checks: all values scaled to common mass M.
let seed=185904213;const rnd=n=>{seed=(Math.imul(seed,1664525)+1013904223)>>>0;return (seed>>>5)%n};
const sq=x=>x*x,pos=x=>Math.max(0,x);
function G4(a,b,c){let z=[a,b,c].sort((x,y)=>x-y);return 4*z[0]*z[1]-sq(pos(z[0]+z[1]-z[2]))}
let identities=0;for(let a=0;a<=25;a++)for(let b=0;b<=25;b++)for(let c=0;c<=75;c++){
if(G4(a,b,c)!==4*a*b-sq(pos(a+b-c))+sq(pos(Math.abs(a-b)-c)))throw Error('G identity');identities++}
let tested=0,near=0,conditional=0,sharp=0,triples=0,variance=0,maxExcess=0;
function test(g,kind){
let q=g.length,N=q/3,M=g.reduce((a,b)=>a+b,0),T=0,E=0,P=0,S=0;let A=[0,0,0];g.forEach((x,i)=>A[i%3]+=x);
for(let x=0;x<q;x++)for(let z=0;z<q;z++){let y=((3*z-x)%q+q)%q,a=g[x],b=g[y],c=3*g[z];T+=G4(a,b,c);triples++;
let t1=x%3===0&&z%3!==0, t2=x%3!==0&&z%3===0;
if(t1||t2){let e=sq(pos(Math.abs(a-b)-c));E+=e;}
if(t1)P+=sq(pos(a+b-c));
if(t2)S+=sq(pos(a+b-c));
}
if(!Number.isSafeInteger(T+E))throw Error('overflow');
let u=A[0],v=A[1],w=A[2];
let j=48*(u*u+2*v*w)-2*sq(pos(4*u-3*(v+w)))-8*sq(pos(v+w-3*u));
if(4*(T-E)>j||13*(T-E)>60*M*M)throw Error('Jensen or global bound')
if(E===0){conditional++;if(13*T>60*M*M)throw Error('conditional');if(13*T===60*M*M){if(g.some((a,i)=>a*13*N!==M*(i%3?2:9)))throw Error('unique equality');sharp++}}
if(kind==='near'){
near++;let err=g.reduce((a,x,i)=>a+sq(13*N*x-M*(i%3?2:9)),0);
if(E!==0|| (60*M*M-13*T)*169*N*N <26*N*err)throw Error('local deficit');
let F=g.filter((_,i)=>i%3===0),G=g.filter((_,i)=>i%3!==0);
let f2=F.reduce((s,x)=>s+sq(N*x-u),0),g2=G.reduce((s,x)=>s+sq(2*N*x-(v+w)),0);
// variance expression 4N² times active-square Jensen surplus
let V=0;for(let x=0;x<q;x+=3)for(let z=0;z<q;z++)if(z%3){let y=((3*z-x)%q+q)%q;V+=sq(2*N*(g[x]+g[y]-3*g[z])-(4*u-3*(v+w)))}
if(V <8*N*f2+9*N*g2)throw Error('reflection variance');variance++;
}
tested++;
}
for(let q of [3,9,27,81,243]){let N=q/3;
 for(let r=0;r<120;r++){
 let g=Array.from({length:q},()=>rnd(200));if(!g.some(x=>x))g[0]=1;test(g,'random');
 let h=Array.from({length:q},(_,i)=>i%3?200:900);
 for(let t=0;t<q*3;t++){let i=rnd(q),j=rnd(q),lo=i%3?100:800,hi=j%3?300:1000,k=Math.min(h[i]-lo,hi-h[j],rnd(60));if(i!==j&&k>0){h[i]-=k;h[j]+=k}}
 test(h,'near');
 }test(Array.from({length:q},(_,i)=>i%3?200:900),'near')
}
console.log(JSON.stringify({identities,tested,near,conditional,sharp,triples,variance}));