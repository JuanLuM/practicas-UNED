 
#!/bin/sh

#####################################
# CORTAFUEGOS EQUIPO (SERVIDOR WEB) #
#####################################

sudo docker exec --privileged servidor_web iptables -A INPUT -d 192.168.10.15 -p tcp --dport 80 -j ACCEPT
sudo docker exec --privileged servidor_web iptables -A OUTPUT -s 192.168.10.15 -p tcp --sport 80 -j ACCEPT

sudo docker exec --privileged servidor_web iptables -A INPUT -d 192.168.10.15 -p tcp --dport 22 -j ACCEPT
sudo docker exec --privileged servidor_web iptables -A OUTPUT -s 192.168.10.15 -p tcp --sport 22 -j ACCEPT

sudo docker exec --privileged servidor_web iptables -P INPUT DROP
sudo docker exec --privileged servidor_web iptables -P OUTPUT DROP

############################
# CORTAFUEGOS RED (ROUTER) #
############################


sudo docker exec --privileged router iptables -F
sudo docker exec --privileged router iptables -X
sudo docker exec --privileged router iptables -Z
sudo docker exec --privileged router iptables -t nat -F



sudo docker exec --privileged router iptables -P INPUT DROP
sudo docker exec --privileged router iptables -P OUTPUT DROP
sudo docker exec --privileged router iptables -P FORWARD DROP

#echo 1 > /proc/sys/net/ipv4/ip_forward

sudo docker exec --privileged router iptables -A FORWARD -i eth1 -s 192.168.20.5 -o eth0 -d 192.168.10.15 -m state --state NEW,ESTABLISHED,RELATED -p tcp --dport 80 -j ACCEPT
sudo docker exec --privileged router iptables -A FORWARD -i eth1 -s 192.168.20.6 -o eth0 -d 192.168.10.15 -m state --state NEW,ESTABLISHED,RELATED -p tcp --dport 80 -j ACCEPT

sudo docker exec --privileged router iptables -A FORWARD -i eth0 -s 192.168.10.15 -o eth1 -d 192.168.20.5 -m state --state ESTABLISHED,RELATED -p tcp --sport 80 -j ACCEPT
sudo docker exec --privileged router iptables -A FORWARD -i eth0 -s 192.168.10.15 -o eth1 -d 192.168.20.6 -m state --state ESTABLISHED,RELATED -p tcp --sport 80 -j ACCEPT

sudo docker exec --privileged router iptables -A FORWARD -i eth1 -s 192.168.20.6 -o eth0 -d 192.168.10.15 -m state --state NEW,ESTABLISHED,RELATED -p tcp --dport 22 -j ACCEPT
sudo docker exec --privileged router iptables -A FORWARD -i eth0 -s 192.168.10.15 -o eth1 -d 192.168.20.6 -m state --state ESTABLISHED,RELATED -p tcp --sport 22 -j ACCEPT

sudo docker exec --privileged router iptables -t nat -A POSTROUTING -o eth0 -j MASQUERADE


#########
# RUTAS #
#########

# CLIENTE 1

sudo docker exec --privileged cliente1 ip route del
sudo docker exec --privileged cliente1 ip route add default via 192.168.20.12

# CLIENTE 2

sudo docker exec --privileged cliente2 ip route del
sudo docker exec --privileged cliente2 ip route add default via 192.168.20.12
