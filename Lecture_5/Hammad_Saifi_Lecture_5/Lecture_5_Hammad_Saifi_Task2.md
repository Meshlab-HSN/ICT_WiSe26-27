# Lecture 5 - Task 2: Search and Filter

## 2.1 - Processes belonging to my user
```
root        1147  0.0  0.1  11068  4160 ?        Ss   15:14   0:00 login -- gazi
gazi        1452  0.0  0.4  23968 14004 ?        Ss   15:14   0:00 /usr/lib/systemd/systemd --user
gazi        1457  0.0  0.1  25228  3964 ?        S    15:14   0:00 (sd-pam)
gazi        1477  0.0  0.2  10332  7476 tty1     Ss   15:14   0:00 bash
gazi        1722  0.0  0.3  19116 11712 tty1     S+   15:22   0:04 ssh gazi@192.168.64.6
root        1723  0.0  0.3  21700 12348 ?        Ss   15:22   0:00 sshd-session: gazi [priv]
gazi        1783  0.0  0.2  21700  8760 ?        S    15:23   0:02 sshd-session: gazi@pts/0
gazi        1784  0.0  0.1   8868  5764 pts/0    Ss+  15:23   0:00 -bash
root        2972  0.0  0.3  22228 12592 ?        Ss   16:18   0:00 sshd-session: gazi [priv]
gazi        3031  0.0  0.2  22228  9188 ?        S    16:18   0:00 sshd-session: gazi@pts/1
gazi        3032  0.0  0.1   9764  6908 pts/1    Ss+  16:18   0:00 -bash
root        4536  0.0  0.3  20528 10568 ?        Ss   18:05   0:00 sshd-session: gazi [priv]
gazi        4596  0.1  0.2  20528  7420 ?        S    18:05   0:00 sshd-session: gazi@pts/2
gazi        4597  0.0  0.1   8676  5640 pts/2    Ss   18:05   0:00 -bash
gazi        4827  0.0  0.1   9216  4080 pts/2    R+   18:11   0:00 ps aux
gazi        4828  0.0  0.0   6728  2408 pts/2    S+   18:11   0:00 grep --color=auto gazi
```

## 2.2 - Regex filter for my user
```
gazi        1452  0.0  0.4  23968 14004 ?        Ss   15:14   0:00 /usr/lib/systemd/systemd --user
gazi        1457  0.0  0.1  25228  3964 ?        S    15:14   0:00 (sd-pam)
gazi        1477  0.0  0.2  10332  7476 tty1     Ss   15:14   0:00 bash
gazi        1722  0.0  0.3  19116 11712 tty1     S+   15:22   0:04 ssh gazi@192.168.64.6
gazi        1783  0.0  0.2  21700  8760 ?        S    15:23   0:02 sshd-session: gazi@pts/0
gazi        1784  0.0  0.1   8868  5764 pts/0    Ss+  15:23   0:00 -bash
gazi        3031  0.0  0.2  22228  9188 ?        S    16:18   0:00 sshd-session: gazi@pts/1
gazi        3032  0.0  0.1   9764  6908 pts/1    Ss+  16:18   0:00 -bash
gazi        4596  0.1  0.2  20528  7420 ?        S    18:05   0:00 sshd-session: gazi@pts/2
gazi        4597  0.0  0.1   8676  5640 pts/2    Ss   18:05   0:00 -bash
gazi        4829  0.0  0.1  10432  5388 pts/2    R+   18:11   0:00 ps aux
gazi        4830  0.0  0.0   8020  2412 pts/2    S+   18:11   0:00 grep --color=auto -E ^gazi[[:space:]]
```

## 2.3 - All processes except root
```
USER         PID %CPU %MEM    VSZ   RSS TTY      STAT START   TIME COMMAND
systemd+     600  0.0  0.3  22392 13480 ?        Ss   15:14   0:00 /usr/lib/systemd/systemd-resolved
systemd+    1004  0.0  0.3  22920 13264 ?        Ss   15:14   0:00 /usr/lib/systemd/systemd-networkd
message+    1049  0.0  0.1   8044  4688 ?        Ss   15:14   0:00 @dbus-daemon --system --address=systemd: --nofork --nopidfile --systemd-activation --syslog-only
polkitd     1057  0.0  0.4 308416 15512 ?        Ssl  15:14   0:00 /usr/lib/polkit-1/polkitd --no-debug --log-level=notice
_chrony     1159  0.0  0.3  24548 10748 ?        S    15:14   0:00 /usr/sbin/chronyd -n -F 1
_chrony     1166  0.0  0.0  12196  2168 ?        S    15:14   0:00 /usr/sbin/chronyd -n -F 1
syslog      1185  0.0  0.2 220732 10296 ?        Ssl  15:14   0:00 /usr/sbin/rsyslogd -n -iNONE
gazi        1452  0.0  0.4  23968 14004 ?        Ss   15:14   0:00 /usr/lib/systemd/systemd --user
gazi        1457  0.0  0.1  25228  3964 ?        S    15:14   0:00 (sd-pam)
gazi        1477  0.0  0.2  10332  7476 tty1     Ss   15:14   0:00 bash
gazi        1722  0.0  0.3  19116 11712 tty1     S+   15:22   0:04 ssh gazi@192.168.64.6
gazi        1783  0.0  0.2  21700  8760 ?        S    15:23   0:02 sshd-session: gazi@pts/0
gazi        1784  0.0  0.1   8868  5764 pts/0    Ss+  15:23   0:00 -bash
gazi        3031  0.0  0.2  22228  9188 ?        S    16:18   0:00 sshd-session: gazi@pts/1
gazi        3032  0.0  0.1   9764  6908 pts/1    Ss+  16:18   0:00 -bash
gazi        4596  0.1  0.2  20528  7420 ?        S    18:05   0:00 sshd-session: gazi@pts/2
gazi        4597  0.0  0.1   8676  5640 pts/2    Ss   18:05   0:00 -bash
gazi        4831  0.0  0.1   9440  4080 pts/2    R+   18:11   0:00 ps aux
gazi        4832  0.0  0.0   7840  2412 pts/2    S+   18:11   0:00 grep --color=auto -vE ^root[[:space:]]
```

## 2.4 - Filter kworker and irq
```
USER         PID %CPU %MEM    VSZ   RSS TTY      STAT START   TIME COMMAND
root           1  0.0  0.5  27744 18056 ?        Ss   15:13   0:01 /usr/lib/systemd/systemd --switched-root --system --deserialize=55
root           2  0.0  0.0      0     0 ?        S    15:13   0:00 [kthreadd]
root           3  0.0  0.0      0     0 ?        S    15:13   0:00 [pool_workqueue_release]
root          15  0.0  0.0      0     0 ?        I    15:13   0:00 [rcu_preempt]
root          16  0.0  0.0      0     0 ?        S    15:13   0:00 [rcu_exp_par_gp_kthread_worker/0]
root          17  0.0  0.0      0     0 ?        S    15:13   0:00 [rcu_exp_gp_kthread_worker]
root          18  0.0  0.0      0     0 ?        S    15:13   0:00 [migration/0]
root          19  0.0  0.0      0     0 ?        S    15:13   0:00 [idle_inject/0]
root          20  0.0  0.0      0     0 ?        S    15:13   0:00 [cpuhp/0]
root          21  0.0  0.0      0     0 ?        S    15:13   0:00 [cpuhp/1]
root          22  0.0  0.0      0     0 ?        S    15:13   0:00 [idle_inject/1]
root          23  0.0  0.0      0     0 ?        S    15:13   0:00 [migration/1]
root          27  0.0  0.0      0     0 ?        S    15:13   0:00 [cpuhp/2]
root          28  0.0  0.0      0     0 ?        S    15:13   0:00 [idle_inject/2]
root          29  0.0  0.0      0     0 ?        S    15:13   0:00 [migration/2]
root          33  0.0  0.0      0     0 ?        S    15:13   0:00 [cpuhp/3]
root          34  0.0  0.0      0     0 ?        S    15:13   0:00 [idle_inject/3]
root          35  0.0  0.0      0     0 ?        S    15:13   0:00 [migration/3]
root          39  0.0  0.0      0     0 ?        S    15:13   0:00 [kdevtmpfs]
root          41  0.0  0.0      0     0 ?        I    15:13   0:00 [rcu_tasks_kthread]
root          42  0.0  0.0      0     0 ?        I    15:13   0:00 [rcu_tasks_rude_kthread]
root          43  0.0  0.0      0     0 ?        S    15:13   0:00 [kauditd]
root          44  0.0  0.0      0     0 ?        S    15:13   0:00 [khungtaskd]
root          45  0.0  0.0      0     0 ?        S    15:13   0:00 [oom_reaper]
root          48  0.0  0.0      0     0 ?        S    15:13   0:00 [kcompactd0]
root          49  0.0  0.0      0     0 ?        SN   15:13   0:00 [ksmd]
root          51  0.0  0.0      0     0 ?        SN   15:13   0:00 [khugepaged]
root          57  0.0  0.0      0     0 ?        S<   15:13   0:00 [pr/ttyAMA-1]
root          66  0.0  0.0      0     0 ?        S    15:13   0:00 [watchdogd]
root          68  0.0  0.0      0     0 ?        S    15:13   0:00 [kswapd0]
root          69  0.0  0.0      0     0 ?        S    15:13   0:00 [ecryptfs-kthread]
root          82  0.0  0.0      0     0 ?        S    15:13   0:00 [hwrng]
root         338  0.0  0.0      0     0 ?        S    15:13   0:00 [card0-crtc0]
root         370  0.0  0.0      0     0 ?        S    15:14   0:00 [scsi_eh_0]
root         372  0.0  0.0      0     0 ?        S    15:14   0:02 [usb-storage]
root         436  0.0  0.0      0     0 ?        S    15:14   0:00 [jbd2/dm-0-8]
root         541  0.0  0.4  50232 16600 ?        S<s  15:14   0:00 /usr/lib/systemd/systemd-journald
root         573  0.0  0.5 281396 17504 ?        SLsl 15:14   0:02 /usr/sbin/multipathd -d -s
systemd+     600  0.0  0.3  22392 13480 ?        Ss   15:14   0:00 /usr/lib/systemd/systemd-resolved
root         604  0.0  0.4  41908 14252 ?        Ss   15:14   0:00 /usr/lib/systemd/systemd-udevd
root         606  0.0  0.0      0     0 ?        S    15:14   0:00 [psimon]
root         767  0.0  0.0      0     0 ?        S    15:14   0:00 [jbd2/vda2-8]
systemd+    1004  0.0  0.3  22920 13264 ?        Ss   15:14   0:00 /usr/lib/systemd/systemd-networkd
root        1043  0.0  0.0   3040  1624 ?        Ss   15:14   0:00 /bin/sh /usr/lib/systemd/scripts/chronyd-starter.sh -n -F 1
root        1045  0.0  0.0   5236  2468 ?        Ss   15:14   0:00 /usr/sbin/cron -f -P
message+    1049  0.0  0.1   8044  4688 ?        Ss   15:14   0:00 @dbus-daemon --system --address=systemd: --nofork --nopidfile --systemd-activation --syslog-only
root        1055  0.0  0.8  46900 30296 ?        Ss   15:14   0:00 /usr/bin/python3 /usr/bin/networkd-dispatcher --run-startup-triggers
polkitd     1057  0.0  0.4 308416 15512 ?        Ssl  15:14   0:00 /usr/lib/polkit-1/polkitd --no-debug --log-level=notice
root        1065  0.0  0.3  19956 10408 ?        Ss   15:14   0:00 /usr/lib/systemd/systemd-logind
root        1067  0.0  0.7 548540 27612 ?        Ssl  15:14   0:00 /usr/libexec/udisks2/udisksd
root        1094  0.0  0.2  10460  7304 ?        Ss   15:14   0:00 sshd: /usr/sbin/sshd -D [listener] 0 of 10-100 startups
root        1114  0.0  0.0   9252  2140 ?        Ss+  15:14   0:00 /usr/sbin/agetty --noreset --noclear --issue-file=/etc/issue:/etc/issue.d:/run/issue.d:/usr/lib/issue.d --keep-baud 115200,57600,38400,9600 - vt220
root        1147  0.0  0.1  11068  4160 ?        Ss   15:14   0:00 login -- gazi
root        1152  0.0  1.0 126512 35336 ?        Ssl  15:14   0:00 /usr/bin/python3 /usr/share/unattended-upgrades/unattended-upgrade-shutdown --wait-for-signal
_chrony     1159  0.0  0.3  24548 10748 ?        S    15:14   0:00 /usr/sbin/chronyd -n -F 1
_chrony     1166  0.0  0.0  12196  2168 ?        S    15:14   0:00 /usr/sbin/chronyd -n -F 1
root        1182  0.0  0.6 399144 22944 ?        Ssl  15:14   0:00 /usr/sbin/ModemManager
syslog      1185  0.0  0.2 220732 10296 ?        Ssl  15:14   0:00 /usr/sbin/rsyslogd -n -iNONE
gazi        1452  0.0  0.4  23968 14004 ?        Ss   15:14   0:00 /usr/lib/systemd/systemd --user
gazi        1457  0.0  0.1  25228  3964 ?        S    15:14   0:00 (sd-pam)
gazi        1477  0.0  0.2  10332  7476 tty1     Ss   15:14   0:00 bash
root        1718  0.0  0.0      0     0 ?        S    15:20   0:00 [psimon]
gazi        1722  0.0  0.3  19116 11712 tty1     S+   15:22   0:04 ssh gazi@192.168.64.6
root        1723  0.0  0.3  21700 12348 ?        Ss   15:22   0:00 sshd-session: gazi [priv]
gazi        1783  0.0  0.2  21700  8760 ?        S    15:23   0:02 sshd-session: gazi@pts/0
gazi        1784  0.0  0.1   8868  5764 pts/0    Ss+  15:23   0:00 -bash
root        2972  0.0  0.3  22228 12592 ?        Ss   16:18   0:00 sshd-session: gazi [priv]
gazi        3031  0.0  0.2  22228  9188 ?        S    16:18   0:00 sshd-session: gazi@pts/1
gazi        3032  0.0  0.1   9764  6908 pts/1    Ss+  16:18   0:00 -bash
root        4536  0.0  0.3  20528 10568 ?        Ss   18:05   0:00 sshd-session: gazi [priv]
gazi        4596  0.1  0.2  20528  7420 ?        S    18:05   0:00 sshd-session: gazi@pts/2
gazi        4597  0.0  0.1   8676  5640 pts/2    Ss   18:05   0:00 -bash
root        4762  0.0  1.4 369660 51752 ?        Ssl  18:09   0:00 /usr/libexec/fwupd/fwupd
gazi        4833  0.0  0.1   9428  4080 pts/2    R+   18:11   0:00 ps aux
```
