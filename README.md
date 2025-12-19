将OpenVPN关进容器内，暴露一个socks5端口。

# 使用

## 1. 创建 docker-compose
```yaml
services:
  openvpn-socks5:
    image: scum833/openvpn-socks5
    container_name: openvpn-socks5
    cap_add:    # 必须
      - NET_ADMIN   
    devices:    # 必须
      - /dev/net/tun:/dev/net/tun
    # 映射端口
    ports:
      - "1080:1080"
    environment:
      - TZ=Asia/Shanghai

    volumes:
      # 映射你自己ovpn文件
      - ./vpn-config.ovpn:/etc/openvpn/client.conf:ro
      # 如果有密码文件，取消下面这行注释
      # - ./pass.txt:/etc/openvpn/pass.txt:ro
```

## 2. 修改ovpn文件
将文件中的
```text
auth-user-pass
```
改为
```text
auth-user-pass /etc/openvpn/pass.txt
```

## 3. 创建 pass.txt
第一行是用户名
第二行是密码
```text
username
password
```

## 4. 连通性测试
```shell
curl --socks5-hostname 127.0.0.1:1080 http://yourservice
```