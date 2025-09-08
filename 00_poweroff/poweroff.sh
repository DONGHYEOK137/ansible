#!/bin/bash

WORKDIR=/home/ansible/ansible/00_poweroff
cd $WORKDIR

# ansible.cfg 파일 생성
cat <<EOF > ansible.cfg
[defaults]
inventory = inventory

[privilege_escalation]
become = true
EOF

# inventory 파일 생성 (기본 호스트 추가)
cat <<EOF > inventory
ansible1
ansible2
ansible3
ansible4
EOF

# 살아있는 IP 추가
NET=192.168.10
for i in 11 12 13 14
do
    IP="$NET.$i"
    ping -c 1 -W 1 $IP >/dev/null 2>&1
    if [ $? -eq 0 ]; then
        echo "$IP" >> inventory
    fi
done

# 플레이북 실행
ansible-playbook targethost.yml
sleep 5
ansible-playbook controlnode.yml
