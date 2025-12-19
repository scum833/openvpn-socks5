FROM alpine:latest

# 安装 openvpn 和 dante-server (sockd)
RUN apk add --no-cache openvpn dante-server supervisor

# 创建配置目录
RUN mkdir -p /etc/openvpn /var/log/supervisor

# 复制配置文件
COPY supervisord.conf /etc/supervisord.conf
COPY sockd.conf /etc/sockd.conf

EXPOSE 1080

CMD ["/usr/bin/supervisord", "-c", "/etc/supervisord.conf"]