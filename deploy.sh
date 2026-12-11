#!/bin/bash

set -e

# 웹 페이지 파일 배포
install -m 644 /opt/cicd-web/index.html /var/www/html/index.html

# Apache 실행 상태 확인
systemctl enable --now httpd

# 웹 서버 응답 확인
curl -fsS http://localhost/

echo "Deployment Success!"
