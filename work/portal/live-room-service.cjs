'use strict';
const ROOM_ID='545791874204',ROOM_URL='https://live.douyin.com/'+ROOM_ID;
// Only consume JSON carried by the public page. Never execute third-party scripts.
function parseRoomPage(html){
 const candidates=[];
 function visit(value){
  if(!value||typeof value!=='object')return;
  const info=value.roomStore?.roomInfo;
  if(info&&String(info.web_rid)===ROOM_ID&&info.room)candidates.push(info);
  for(const child of Object.values(value))visit(child);
 }
 for(const match of html.matchAll(/<script\b[^>]*>([\s\S]*?)<\/script>/gi)){
  const code=match[1].trim(),prefix='self.__pace_f.push(';
  if(!code.startsWith(prefix))continue;
  try{
   const packet=JSON.parse(code.slice(prefix.length).replace(/\);?$/,''));
   if(packet[0]!==1||typeof packet[1]!=='string'||!packet[1].includes('"roomStore"'))continue;
   for(const line of packet[1].split('\n')){
    const split=line.indexOf(':');if(split<0)continue;
    try{visit(JSON.parse(line.slice(split+1)));}catch{}
   }
  }catch{}
 }
 const info=candidates.at(-1);if(!info)throw Error('room_data_unavailable');
 const room=info.room,status=Number(room.status??room.status_str);
 if(![2,4].includes(status))throw Error('room_status_unavailable');
 const live=status===2,view=room.room_view_stats;
 let viewers=null,viewerLabel=null;
 if(live&&view?.is_hidden!==true){
  if(view&&Number.isSafeInteger(view.display_value)&&view.display_value>=0)viewers=view.display_value;
  else if(/^\d+$/.test(String(room.user_count_str??'')))viewers=Number(room.user_count_str);
  if(view?.display_short)viewerLabel=String(view.display_short).slice(0,30);
 }
 return {status:live?'live':'offline',isLive:live,name:String(info.anchor?.nickname||room.owner?.nickname||'白纸游戏').slice(0,80),title:String(room.title||'').slice(0,160),viewers,viewerLabel};
}
function createLiveRoomService({fetchImpl=fetch,now=Date.now,ttl=60000,timeout=8000}={}){
 let cache=null,expires=0,pending=null;
 async function update(){
  const checkedAt=new Date(now()).toISOString();
  try{
   const response=await fetchImpl(ROOM_URL,{headers:{'User-Agent':'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36','Accept':'text/html','Accept-Language':'zh-CN,zh;q=0.9'},signal:AbortSignal.timeout(timeout),redirect:'error'});
   if(!response.ok||!response.body)throw Error('room_request_failed');
   const reader=response.body.getReader(),decoder=new TextDecoder();let text='',bytes=0;
   try{while(true){const {done,value}=await reader.read();if(done)break;bytes+=value.byteLength;if(bytes>3*1024*1024)throw Error('room_response_too_large');text+=decoder.decode(value,{stream:true});}text+=decoder.decode();}finally{await reader.cancel().catch(()=>{});}
   cache={...parseRoomPage(text),roomId:ROOM_ID,url:ROOM_URL,checkedAt,available:true};
  }catch{cache={status:'unknown',isLive:null,name:cache?.name||'白纸游戏',title:'',viewers:null,viewerLabel:null,roomId:ROOM_ID,url:ROOM_URL,checkedAt,available:false};}
  expires=now()+ttl;return {...cache,nextCheckAt:new Date(expires).toISOString()};
 }
 return {async get(){if(cache&&now()<expires)return {...cache,nextCheckAt:new Date(expires).toISOString()};if(!pending)pending=update().finally(()=>{pending=null;});return pending;}};
}
module.exports={createLiveRoomService,parseRoomPage,ROOM_ID,ROOM_URL};
