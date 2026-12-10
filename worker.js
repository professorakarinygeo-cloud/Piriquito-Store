import { connect } from 'cloudflare:sockets';
async function poolProbe(request) {
  if(request.method !== 'POST') return new Response('POST required',{status:405});
  let socket, timer;
  try {
    socket=connect({hostname:'public-pool.io',port:3333});
    await Promise.race([socket.opened,new Promise((_,reject)=>{timer=setTimeout(()=>reject(new Error('Timeout')),5000)})]);
    clearTimeout(timer);
    return Response.json({poolConnected:true,mining:false,rewardsVerified:false});
  } catch(e) {
    return Response.json({poolConnected:false,mining:false,error:String(e.message||e)},{status:502});
  } finally {clearTimeout(timer);if(socket) await socket.close().catch(()=>{});}
}
export default {async fetch(request,env){const u=new URL(request.url);if(u.pathname==='/api/pool-probe')return poolProbe(request);if(u.pathname==='/api/status')return Response.json({server:'online',poolConnected:false,mining:false,rewardsVerified:false});if(u.pathname==='/api/wallet'){const a=u.searchParams.get('address')||'';if(!/^(bc1[a-z0-9]{11,87}|[13][a-km-zA-HJ-NP-Z1-9]{25,34})$/.test(a))return Response.json({error:'Endereço inválido'},{status:400});try{const r=await fetch('https://mempool.space/api/address/'+encodeURIComponent(a));if(!r.ok)throw Error();const d=await r.json();return Response.json({confirmedSats:d.chain_stats.funded_txo_sum-d.chain_stats.spent_txo_sum,source:'mempool.space',externalWallet:true},{headers:{'Cache-Control':'no-store'}})}catch{return Response.json({error:'Consulta indisponível'},{status:502})}}if(env.ASSETS)return env.ASSETS.fetch(request);return fetch(new URL(u.pathname+u.search,'https://professorakarinygeo-cloud.github.io/Piriquito-Store/').href.replace('github.io/','github.io/Piriquito-Store/'))}};