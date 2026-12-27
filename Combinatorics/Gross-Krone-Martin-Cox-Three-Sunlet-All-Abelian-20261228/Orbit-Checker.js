// Exact modular rank of reduced ordinary 3-sunlet Jacobian.
const P=1009, mod=x=>((x%P)+P)%P;
function pow(x,k){let z=1;while(k){if(k&1)z=mod(z*x);x=mod(x*x);k>>=1}return z}
function rank(R,N){let d=0;for(let c=0;c<N&&d<R.length;c++){let i=d;while(i<R.length&&!R[i][c])i++;if(i==R.length)continue;[R[i],R[d]]=[R[d],R[i]];let r=R[d],z=pow(r[c],P-2);for(let j=c;j<N;j++)r[j]=mod(r[j]*z);for(let i=d+1;i<R.length;i++){let v=R[i][c];if(v)for(let j=c;j<N;j++)R[i][j]=mod(R[i][j]-v*r[j])}d++}return d}
function gcd(a,b){while(b)[a,b]=[b,a%b];return a}

function subgroups(m) {
 let U=[];for(let a=1;a<m;a++)if(gcd(a,m)==1)U.push(a);
 let seen=new Map([["1",[1]]]),todo=[[1]];
 while(todo.length){let S=todo.pop();for(let u of U)if(!S.includes(u)){let H=new Set(S),p=u;while(p!=1){for(let s of S)H.add(s*p%m);p=p*u%m}let L=[...H].sort((a,b)=>a-b),key=L.join(",");if(!seen.has(key)){seen.set(key,L);todo.push(L)}}}return [...seen.values()];
}
function primeFactors(m){let z=[];for(let d=2;d<=m;d++)if(m%d==0){z.push(d);while(m%d==0)m/=d}return z}
function test(m,B){
 let orb=Array(m).fill(-1),reps=[];for(let a=0;a<m;a++)if(orb[a]<0){for(let u of B)orb[a*u%m]=reps.length;reps.push(a)}
 let r=reps.length,units=reps.map((a,i)=>gcd(a,m)==1?i:-1).filter(i=>i>=0),fac=primeFactors(m),E=Array(r).fill(1),F=Array(r).fill(0),expected=5*r-4,kind;
 if(units.length>=2){kind="partition";F[units[1]]=1;E[units[1]]=0; // If B trivial, use inverse pairs, not singletons.
 if(B.length==1){E.fill(1);F.fill(0);let a=reps[units[1]],t;
 if(m==6){for(let b of [2,3]){E[orb[b]]=0;F[orb[b]]=1}}
 else{let pairs=reps.filter(a=>a<m-a&&gcd(a,m)==1);let u=pairs[1];for(let b of [u,m-u]){E[orb[b]]=0;F[orb[b]]=1}}
 }
 }else if(fac.length>=2){kind="partition";for(let a=1;a<r;a++)if(gcd(reps[a],m)>1){E[a]=0;F[a]=1}}
 else if(m==fac[0]){kind="JC";expected=5}
 else{kind="mixed";F[units[0]]=1}
 let max=0;for(let trial=1;trial<=4;trial++){let seed=97*trial+17;let D=Array.from({length:r},()=>{seed=(seed*137+31)%1000003;return 1+seed%(P-1)});
 let R=[];for(let a=0;a<m;a++)for(let b=0;b<m;b++){let A=orb[a],BB=orb[b],C=orb[(a+b)%m],z=mod(E[A]*D[C]+F[A]*D[BB]),v=Array(5*r).fill(0);
 v[BB]=z;v[r+C]=z;v[2*r+C]=mod(v[2*r+C]+E[A]*D[C]);v[2*r+BB]=mod(v[2*r+BB]+F[A]*D[BB]);v[3*r+A]=D[C];v[4*r+A]=D[BB];R.push(v)}
 max=Math.max(max,rank(R,5*r));if(max==expected)break
 }
 if(max!=expected)throw Error("rank defect "+[m,B,kind,max,expected]);return kind;
}
let stats={};for(let m of [...Array.from({length:22},(_,i)=>i+5),27,32,49]) {let z={};for(let B of subgroups(m)){let k=test(m,B);z[k]=(z[k]||0)+1;stats[k]=(stats[k]||0)+1}console.log(JSON.stringify({m,z}))}console.log(JSON.stringify(stats));