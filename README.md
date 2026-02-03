

Я создал ansible playbook на хостовой машине.

Создал таски с настройками

После выполнение playbook на ubuntu мы видим что пользователь создан и prometheus работает в sysemd

```bash
artem@ubuntu-server:~$ id admin1
uid=1001(admin1) gid=1004(admin1) groups=1004(admin1),1002(admins),1003(docker)
artem@ubuntu-server:~$ systemctl status prometheus-node-exporter
● prometheus-node-exporter.service - Prometheus exporter for machine metrics
     Loaded: loaded (/lib/systemd/system/prometheus-node-exporter.service; enabled; vendor preset: enabled)
     Active: active (running) since Tue 2026-02-03 19:17:39 UTC; 4min 24s ago
       Docs: https://github.com/prometheus/node_exporter
   Main PID: 6817 (prometheus-node)
      Tasks: 5 (limit: 4017)
     Memory: 2.4M
        CPU: 20ms
     CGroup: /system.slice/prometheus-node-exporter.service
             └─6817 /usr/bin/prometheus-node-exporter
artem@ubuntu-server:~$ id developer1
uid=1002(developer1) gid=1005(developer1) groups=1005(developer1),1002(admins),1003(docker)
artem@ubuntu-server:~$ 
```


после выполнения playbook ansible показал

```
ubuntu_vm                  : ok=15   changed=13   unreachable=0    failed=0    skipped=0    rescued=0    ignored=0
```


Также я прописал правила для алёртинга 



