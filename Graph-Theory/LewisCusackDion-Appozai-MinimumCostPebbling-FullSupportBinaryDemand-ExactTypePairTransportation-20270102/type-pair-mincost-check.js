// Exact small full-support type-pair price regression, no LP or floats.
let seed=847206143;function rand(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n;}
function cap(s,F,R,M){if(M<Math.max(0,...s.map(x=>-x))||R>s.length*M-F)return false;
let U=0,P=0,Q=0,L=0;for(let x of s){let u=Math.min(M,Math.floor((M+x)/3));if(u<0)return false;U+=u;P+=Math.min(u,Math.floor(Math.max(0,x)/2));Q+=Math.min(u,Math.ceil(Math.max(0,x)/2));L+=Math.max(0,-x);}
return F<=U&&R>=L+Math.max(0,F-P)+Math.max(0,F-Q);}
function capbrute(s,F,R,M){function f(i,a,b){if(i===s.length)return a===F&&b===R;for(let x=0;x<=Math.min(M,F-a);x++)for(let y=Math.max(0,2*x-s[i]);y<=Math.min(M-x,R-b);y++)if(f(i+1,a+x,b+y))return true;return false;}return f(0,0,0);}
let local=0;for(let n=1;n<=3;n++){let s=Array(n).fill(-2);for(let t=0;t<5**n;t++){let x=t;for(let i=0;i<n;i++){s[i]=x%5-2;x=Math.floor(x/5);}for(let M=0;M<=4;M++)for(let F=0;F<=6;F++)for(let R=0;R<=6;R++){if(cap(s,F,R,M)!==capbrute(s,F,R,M))throw Error("local");local++;}}}
function legal(C,D,arcs){let memo=new Map;function rec(S){let key=S.join(",");if(memo.has(key))return memo.get(key);if(S.every((x,i)=>x>=D[i]))return 0;let best=Infinity;for(let [u,v,c] of arcs)if(S[u]>=2){let B=S.slice();B[u]-=2;B[v]++;best=Math.min(best,c+rec(B));}memo.set(key,best);return best;}return rec(C);}
function aggregate(C,D,types,allowed,cost){let q=types.length,ar=[];for(let i=0;i<q;i++)for(let j=0;j<q;j++)if(allowed[i][j])ar.push([i,j,cost[i][j]]);let F=Array(q).fill(0),R=F.slice(),S=F.slice(),B=C.reduce((a,b)=>a+b,0),best=Infinity;let sur=types.map(L=>L.map(v=>C[v]-D[v]));
function check(){for(let i=0;i<q;i++){let good=false;for(let M=0;M<=F[i]+R[i];M++)if(cap(sur[i],F[i],R[i],M)&&(!allowed[i][i]||S[i]<=F[i]+R[i]-M)){good=true;break;}if(!good)return false;}return true;}
function f(i,left,c){if(c>=best)return;if(i===ar.length){if(check())best=c;return;}let [u,v,w]=ar[i];for(let j=0;j<=left;j++){F[u]+=j;R[v]+=j;if(u===v)S[u]=j;f(i+1,left-j,c+w*j);F[u]-=j;R[v]-=j;}if(u===v)S[u]=0;}f(0,B,0);return best;}
let checked=0,yes=0,multi=0,internal=0;for(let j=0;j<800;j++){let q=1+rand(3),types=Array.from({length:q},()=>[]),n=0;for(let i=0;i<q;i++)for(let z=0,k=1+rand(3);z<k;z++)types[i].push(n++);
let allowed=Array.from({length:q},()=>Array(q).fill(false)),cost=Array.from({length:q},()=>Array.from({length:q},()=>rand(5)));for(let i=0;i<q;i++){allowed[i][i]=types[i].length>1&&!!rand(2);for(let k=i+1;k<q;k++)allowed[i][k]=allowed[k][i]=!!rand(2);}
let arcs=[];for(let i=0;i<q;i++)for(let k=0;k<q;k++)if(allowed[i][k])for(let u of types[i])for(let v of types[k])if(u!==v)arcs.push([u,v,cost[i][k]]);
let C=Array(n).fill(0),D=C.slice();for(let t=0,k=rand(7);t<k;t++)C[rand(n)]++;for(let t=0,k=rand(5);t<k;t++)D[rand(n)]++;
let A=legal(C,D,arcs),Z=aggregate(C,D,types,allowed,cost);if(A!==Z)throw Error(JSON.stringify({types,allowed,cost,C,D,A,Z}));checked++;yes+=Number.isFinite(A);multi+=D.filter(x=>x>0).length>1;internal+=allowed.some((L,i)=>L[i]);}
console.log("PASS",{local,checked,yes,multi,internal});