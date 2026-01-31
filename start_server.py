#!/usr/bin/env python3
import http.server
import socketserver
import os

PORT = 8000
DIRECTORY = "/root/clawd/办公资料/杨晨个人网站"

class Handler(http.server.SimpleHTTPRequestHandler):
    def __init__(self, *args, **kwargs):
        super().__init__(*args, directory=DIRECTORY, **kwargs)
        self.end_headers = lambda: None

if __name__ == "__main__":
    os.chdir(DIRECTORY)
    with socketserver.TCPServer(("", PORT), Handler) as httpd:
        print(f"✅ 服务器已启动: http://0.0.0.0:{PORT}/")
        print(f"📁 目录: {DIRECTORY}")
        print(f"⚠️  如需公网访问，请在云服务商安全组中开放端口 {PORT}")
        print(f"🌍 或使用 GitHub Pages 部署（推荐）")
        print(f"\n按 Ctrl+C 停止服务器")
        try:
            httpd.serve_forever()
        except KeyboardInterrupt:
            print("\n🛑 服务器已停止")
