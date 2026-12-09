import os,json,socket,hmac
from http.server import BaseHTTPRequestHandler,ThreadingHTTPServer
TOKEN=os.environ["MINER_TOKEN"]
ORIGIN=os.environ.get("STORE_ORIGIN","https://professorakarinygeo-cloud.github.io")
if len(TOKEN)<32: raise ValueError("MINER_TOKEN must have at least 32 characters")
class Handler(BaseHTTPRequestHandler):
 def send(self,status,data):
  self.send_response(status)
  self.send_header("Content-Type","application/json")
  self.send_header("Access-Control-Allow-Origin",ORIGIN)
  self.send_header("Access-Control-Allow-Headers","Authorization")
  self.send_header("Access-Control-Allow-Methods","GET, OPTIONS")
  self.send_header("Cache-Control","no-store")
  self.end_headers()
  self.wfile.write(json.dumps(data).encode())
 def do_OPTIONS(self): self.send(200,{})
 def do_GET(self):
  if not hmac.compare_digest(self.headers.get("Authorization","").encode(),("Bearer "+TOKEN).encode()): return self.send(401,{"error":"Unauthorized"})
  if self.path!="/summary": return self.send(404,{})
  try:
   with socket.create_connection(("127.0.0.1",4028),timeout=5) as s:
    s.sendall(b'{"command":"summary"}')
    data=b''
    while len(data)<262144:
     part=s.recv(4096)
     if not part: break
     data+=part
     if b'\x00' in data: break
   result=json.loads(data.rstrip(b'\x00'))
   self.send(200,{"summary":result.get("SUMMARY",[]),"status":result.get("STATUS",[])})
  except Exception: self.send(503,{"error":"CGMiner unavailable"})
ThreadingHTTPServer(("127.0.0.1",8787),Handler).serve_forever()
