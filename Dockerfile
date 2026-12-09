# 골동품 닦는 가게: 정적 파일(index.html)을 nginx로 서비스
FROM nginx:1.27-alpine
# 호스팅 서비스가 PORT 환경변수를 주면 그 포트로, 없으면 80으로 연다
ENV PORT=80
COPY nginx.conf.template /etc/nginx/templates/default.conf.template
COPY index.html /usr/share/nginx/html/index.html
EXPOSE 80
