"""Serves this folder on http://127.0.0.1:8775/ so the page can load the 3D files (a file:// page can't)."""
import http.server, os, socketserver, sys, webbrowser

PORT = 8775
os.chdir(os.path.dirname(os.path.abspath(__file__)))


class Handler(http.server.SimpleHTTPRequestHandler):
    extensions_map = {**http.server.SimpleHTTPRequestHandler.extensions_map,
                      '.js': 'text/javascript', '.json': 'application/json', '.html': 'text/html; charset=utf-8'}

    def end_headers(self):
        self.send_header('Cache-Control', 'no-store')
        super().end_headers()

    def log_message(self, *a):
        pass


class Server(socketserver.ThreadingMixIn, http.server.HTTPServer):
    daemon_threads = True
    allow_reuse_address = True


try:
    srv = Server(('127.0.0.1', PORT), Handler)
except OSError:
    print('이미 켜져 있어요. 브라우저만 엽니다.')
    webbrowser.open(f'http://127.0.0.1:{PORT}/')
    sys.exit(0)
print(f'체형 미리보기: http://127.0.0.1:{PORT}/  (끄려면 이 창을 닫으세요)')
if '--no-browser' not in sys.argv:
    webbrowser.open(f'http://127.0.0.1:{PORT}/')
srv.serve_forever()
