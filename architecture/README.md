# Modules 11-15: Servers, APIs and Application Architecture

Hands-on notes and labs from my DevOps learning journey.

## Topics covered
| Module | Topic | What I did |
|---|---|---|
| 11 | Servers | Installed and configured nginx on CentOS |
| 12 | APIs | Called a REST API with curl (GET returned 200, POST returned 201) |
| 13 | Monolith vs Microservices | Compared deployment, scaling and failure handling |
| 14 | Web application architecture | Studied 1-tier, 2-tier and 3-tier designs |
| 15 | Proxy and load balancing | Built an nginx reverse proxy in front of a Python backend |

## Lab: nginx reverse proxy
Client -> nginx (port 80, public) -> Python backend (port 9000, hidden)

- Config: `configs/nginx-reverse-proxy.conf`
- Backend script: `scripts/start-backend.sh`
- Test results: `outputs/`

### How to run
```bash
dnf install nginx python3 -y
./scripts/start-backend.sh
cp configs/nginx-reverse-proxy.conf /etc/nginx/default.d/app.conf
nginx -t && systemctl reload nginx
curl localhost/app/
```

## Troubleshooting lesson: 502 Bad Gateway
| Error log message | Cause | Fix |
|---|---|---|
| `(111: Connection refused)` | Backend not running | Start the backend |
| `(13: Permission denied)` | SELinux blocked nginx | `setsebool -P httpd_can_network_connect 1` |

## My takeaway
(Write 2-3 sentences here in your own words: what a reverse proxy does and why it is useful.)
