"""Shared loopback fixture; never points clients at a live board."""
import json
import sys
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
from pathlib import Path
from urllib.parse import parse_qs, urlsplit

class Board(BaseHTTPRequestHandler):
    def log_message(self, *_): pass

    def answer(self, status, data, *, plain=False):
        payload = data.encode() if plain else json.dumps(data).encode()
        self.send_response(status)
        self.send_header("Content-Type", "text/plain" if plain else "application/json")
        self.send_header("Content-Length", str(len(payload)))
        self.end_headers()
        self.wfile.write(payload)

    def do_GET(self):
        parsed = urlsplit(self.path)
        path, query = parsed.path, parse_qs(parsed.query)
        auth = self.headers.get("Authorization")
        if path == "/api/v1":
            return self.answer(200, dict(name="rbb",version="0.7.0",endpoints=[]))
        if path == "/api/v1/forums":
            return self.answer(200, dict(forums=[dict(fid=9,pid=0,name="General",description="",type="f",linkto="",threads=0,posts=0,open=True,password=False,lastpost=None)]))
        if path == "/api/v1/me":
            if auth != "Bearer test-token":
                return self.answer(401, dict(error="Please log in to continue."))
            return self.answer(200, dict(uid=42,username="tester",usergroup=2,postnum=3,threadnum=1,reputation=0,unreadpms=0,unreadalerts=0,regdate=0,avatar="",timezone="UTC"))
        if path == "/api/v1/forums/9/threads":
            if auth != "Bearer test-token":
                return self.answer(403, dict(error="Missing token"))
            if query == {"per_page":["1"]}:
                item=dict(tid=7,fid=9,subject="Test",prefix=0,uid=42,username="tester",dateline=1,lastpost=1,lastposter="tester",lastposteruid=42,replies=0,views=0,sticky=False,closed=False,poll=False,visible=1)
                return self.answer(200,dict(page=1,per_page=1,next="0.1.7",threads=[item]))
            if query == {"per_page":["1"],"after":["0.1.7"]}:
                return self.answer(200,dict(page=1,per_page=1,next=None,threads=[]))
            return self.answer(400,dict(error="Unexpected pagination query"))
        if path == "/api/v1/search" and query == {"q":["two words + café"]}:
            return self.answer(429,"Slow down",plain=True)
        return self.answer(404,dict(error="fixture route not found"))

    def do_POST(self):
        if self.path != "/api/v1/threads/7/posts":
            return self.answer(404,dict(error="fixture route not found"))
        if self.headers.get("Authorization") != "Bearer test-token":
            return self.answer(403,dict(error="Missing token"))
        if "application/json" not in self.headers.get("Content-Type",""):
            return self.answer(415,dict(error="Missing JSON content type"))
        data = json.loads(self.rfile.read(int(self.headers["Content-Length"])))
        if data != {"message":"Hello from the SDK"}:
            return self.answer(422,dict(error="Unexpected JSON body"))
        self.answer(200,dict(pid=11,visible=1,merged=False))

if __name__ == "__main__":
    with ThreadingHTTPServer(("127.0.0.1",0),Board) as server:
        Path(sys.argv[1]).write_text(f"http://127.0.0.1:{server.server_port}")
        server.serve_forever()
