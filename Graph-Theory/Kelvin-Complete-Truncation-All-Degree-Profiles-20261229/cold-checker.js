// Independent symmetric perturbation; ordinary and vanishing-leading coefficient modes.
function run(zeroMode){


const P=65521, mod=x=>((x%P)+P)%P;
function inv(a){a=mod(a);if(!a)throw 'inverse zero';let s=1,e=P-2;while(e){if(e&1)s=mod(s*a);a=mod(a*a);e>>>=1;}return s;}
function pow(a,e){let s=1;while(e-- >0)s=mod(s*a);return s;}
function det(A){A=A.map(r=>r.slice());let n=A.length,s=1;for(let i=0;i<n;i++){let j=i;while(j<n&&!A[j][i])j++;if(j===n)return 0;if(j!==i){[A[i],A[j]]=[A[j],A[i]];s=mod(-s);}let x=A[i][i];s=mod(s*x);let y=inv(x);for(j=i+1;j<n;j++){let f=mod(A[j][i]*y);if(!f)continue;for(let k=i+1;k<n;k++)A[j][k]=mod(A[j][k]-f*A[i][k]);A[j][i]=0;}}return s;}
function interpolate(y){let n=y.length;let d=y.slice(),poly=[1],fac=1,out=Array(n).fill(0);for(let j=0;j<n;j++){let c=mod(d[0]*inv(fac));for(let k=0;k<poly.length;k++)out[k]=mod(out[k]+c*poly[k]);for(let k=0;k<d.length-1;k++)d[k]=mod(d[k+1]-d[k]);d.pop();let p=Array(poly.length+1).fill(0);for(let k=0;k<poly.length;k++){p[k]=mod(p[k]-j*poly[k]);p[k+1]=mod(p[k+1]+poly[k]);}poly=p;fac=mod(fac*(j+1));}return out;}
function graphs(n){let es=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)es.push([i,j]);let out=[];for(let m=1;m<2**es.length;m++){if(n===6&&m%127!==19)continue;let edges=es.filter((e,j)=>m>>j&1);let d=Array(n).fill(0);for(let [i,j] of edges){d[i]++;d[j]++;}if(d.every(Boolean))out.push({d,edges});}return out;}
let cases=0,checks=0,degreetest=0,zeros=0,hom=0,portsTotal=0,evals=0;
for(let n=2;n<=6;n++)for(let {d,edges} of graphs(n)){
 if(n===5&&((cases*17+edges.length)%7)>3){} // no selection, all fixtures
 cases++;let ports=2*edges.length, per=Array.from({length:n},()=>[]);for(let [k,[i,j]] of edges.entries()){per[i].push(2*k);per[j].push(2*k+1);}
 for(let a of new Set(d)){
  let u=3,z=b=>zeroMode ? u*(a-1) : 11+b*7;
  let s=edges.filter(([i,j])=>((d[i]===a)!==(d[j]===a))).length;
  let pred=1;
  for(let [i,j] of edges)if((d[i]===a)!==(d[j]===a)){let b=d[i]===a?d[j]:d[i];pred=mod(pred*2*(u+z(b)));}
  for(let i=0;i<n;i++)if(d[i]===a){let f=1,nb=0;for(let [j,k] of edges){let v=j===i?k:k===i?j:-1;if(v>=0&&d[v]!==a){nb++;f=mod(f-u*inv(u+z(d[v])));}}if(!nb)hom++;pred=mod(pred*f);}
  let vals=[];
  for(let e=0;e<=ports;e++){
   let A=Array.from({length:ports},(_,i)=>Array.from({length:ports},(_,j)=>i===j?1:0));
   for(let i=0;i<n;i++)if(d[i]===a)for(let j of per[i])for(let k of per[i])if(j!==k)A[j][k]=mod(-2*e*u);
   for(let [k,[i,j]] of edges.entries()){let a1=d[i],a2=d[j],w=a1===a&&a2===a?2*e*u:a1===a||a2===a?1-e*z(a1===a?a2:a1):0;A[2*k][2*k+1]=A[2*k+1][2*k]=mod(-w);}
   vals.push(det(A));evals++;
  }
  let poly=interpolate(vals);
  for(let j=0;j<s;j++){if(poly[j])throw ['lower',n,a,s,j];checks++;}
  if(poly[s]!==pred)throw ['lead',n,a,s,poly[s],pred];
  checks++;degreetest++;portsTotal+=ports;if(!pred)zeros++;
 }
}
return {cases,degreetest,checks,hom,zeros,portsTotal,evals};


}
console.log(JSON.stringify({ordinary:run(false),vanishing:run(true)}));
