let seed=87463391;function R(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n}
let total=0,congr=0,balanced=0,near=0,sharp=0,variance=0,identity=0;
const sq=x=>x*x,p=x=>Math.max(0,x);
function G4(a,b,c){let t=[a,b,c].sort((x,y)=>x-y);return 4*t[0]*t[1]-sq(p(t[0]+t[1]-t[2]));}
for(let a=0;a<=33;a++)for(let b=0;b<=33;b++)for(let c=0;c<=33;c++){
 if(G4(a,b,c)!==4*a*b-sq(p(a+b-c))+sq(p(Math.abs(a-b)-c)))throw Error("scalar");identity++}
function check(g){let q=g.length,N=q/3,S=g.reduce((x,y)=>x+y,0);if(!S)return;let U=0,V=0,W=0;for(let i=0;i<q;i++)if(i%3===0)U+=g[i];else if(i%3===1)V+=g[i];else W+=g[i];
 let E=0,T=0,AA=0,BB=0,D1=0,D2=0,VA=0,mean=4*U-3*(V+W);
 for(let z=0;z<q;z++)for(let x=0;x<q;x++){
 let y=(3*z-x+q)%q,a=g[x],b=g[y],c=3*g[z];T+=G4(a,b,c);congr++;
 if(x%3===0&&z%3!==0){AA++;D1+=2*(a+b-c);VA+=sq(2*N*(a+b-c)-mean); E+=sq(p(Math.abs(a-b)-c));}
 if(x%3!==0&&z%3===0){BB++;D2+=a+b-c;E+=sq(p(Math.abs(a-b)-c));}
 }
 if(AA!==2*N*N||BB!==2*N*N||D1!==2*N*mean||D2!==2*N*(V+W-3*U))throw Error("count/mean");
 if(2*T>24*(U*U+2*V*W)-sq(p(mean))-4*sq(p(V+W-3*U))+2*E)throw Error("excess");
 if(13*T>60*S*S+13*E)throw Error("global");
 if(!E){balanced++;if(13*T===60*S*S){sharp++;if(g.some((x,i)=>13*N*x!==S*(i%3===0?9:2)))throw Error("equality")}}
 let F4=0,G4sum=0;for(let i=0;i<q;i++)if(i%3===0)F4+=sq(2*N*g[i]-2*U);else G4sum+=sq(2*N*g[i]-(V+W));
 if(VA<2*N*F4+9*N*G4sum)throw Error("variance");variance++;
 // all arithmetic integer after scaling the local inequality
 if(g.every((x,i)=>Math.abs(13*N*x-S*(i%3===0?9:2))<=S)){
 near++;let d=g.reduce((sum,x,i)=>sum+sq(13*N*x-S*(i%3===0?9:2)),0);
 if(13*N*(60*S*S-13*T)<2*d)throw Error("near");
 }
 total++;
}
function comp(q,S){let a=[];function f(i,left){if(i===q-1){check([...a,left]);return}for(let x=0;x<=left;x++){a.push(x);f(i+1,left-x);a.pop()}}f(0,S)}
comp(3,30);comp(9,5);
for(let q of [3,9,27,81,243]){for(let j=0;j<60;j++)check(Array.from({length:q},()=>R(17)));
 let g0=Array.from({length:q},(_,i)=>8*(i%3===0?9:2));check(g0);
 for(let j=0;j<60;j++){let a=g0.slice();for(let k=0;k<4*q;k++){let u=R(q),v=R(q);if(a[u]>g0[u]-8&&a[v]<g0[v]+8){a[u]--;a[v]++;}}check(a)}
}
console.log({total,congr,balanced,near,sharp,variance,identity});