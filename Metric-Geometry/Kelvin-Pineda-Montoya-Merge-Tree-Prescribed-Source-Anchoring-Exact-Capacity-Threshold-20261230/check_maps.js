const M=[[6,12,15],[12,5,15],[15,15,4]],N=[[5,8,6],[8,0,8],[6,8,-1]],a=[6,5,4],b=[5,0,-1],n=3,m=3,k=3;
const maps=[];for(let i=0;i<3;i++)for(let j=0;j<3;j++)for(let l=0;l<3;l++)maps.push([i,j,l]);
const pairs=[];for(const sig of maps)for(const tau of maps){
let e=0;for(let i=0;i<n;i++){e=Math.max(e,M[i][tau[sig[i]]]-a[i]);for(let j=0;j<n;j++)e=Math.max(e,2*(N[sig[i]][sig[j]]-M[i][j]))}for(let i=0;i<m;i++){e=Math.max(e,N[i][sig[tau[i]]]-b[i]);for(let j=0;j<m;j++)e=Math.max(e,2*(M[tau[i]][tau[j]]-N[i][j]))}pairs.push({e,sig,tau,anchored:tau[sig[2]]===2})}
const subsets=[];for(let i=0;i<6;i++)for(let j=i+1;j<6;j++)for(let k=j+1;k<6;k++)for(let l=k+1;l<6;l++)subsets.push([i,j,k,l]);
function test(L,p){let {sig,tau}=p,I=[0,1,2,...tau],J=[...sig,0,1,2],max=0,traces=[];for(let t=0;t<=2*L;t++){let bt=2*L-t,theta=[...a.map(x=>4*x+t),...b.map(x=>4*x+bt)];let C=theta.map((x,u)=>theta.map((y,v)=>Math.max(x,y,4*M[I[u]][I[v]]-t,4*N[J[u]][J[v]]-bt)));let witness=subsets.find(s=>s.every((u,i)=>s.slice(i+1).every(v=>C[u][v]>Math.max(theta[u],theta[v]))));if(witness)return {pass:false,t,witness};traces.push(theta.map((x,u)=>u).filter(u=>!theta.some((y,v)=>y<=theta[u]&&(y<theta[u]||v<u)&&C[u][v]===theta[u])).length);}
return {pass:true,traces,max:Math.max(...traces)}}
let report=[];for(let L=0;L<=20;L++){let feasible=pairs.filter(p=>p.e<=L),anc=feasible.filter(p=>p.anchored),all=feasible.map(p=>({...p,...test(L,p)})),good=all.filter(p=>p.pass),badanc=all.filter(p=>p.anchored&&!p.pass);report.push({L,feasible:feasible.length,anc:anc.length,good:good.length,goodAnc:good.filter(p=>p.anchored).length,goodExample:good[0]??null,badanc:L===12?badanc:undefined});}
console.log(JSON.stringify(report));

