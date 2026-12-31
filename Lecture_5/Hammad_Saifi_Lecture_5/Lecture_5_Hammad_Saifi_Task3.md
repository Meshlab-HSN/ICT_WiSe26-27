# Lecture 5 - Task 3: Data Manipulation

## Part A - sed

### Replace root with ROOT
```bash
sed -i 's/root/ROOT/g' processes.log
```

### Output
```
ROOT           1  0.0  0.5  27744 18056 ?        Ss   15:13   0:01 /usr/lib/systemd/systemd --switched-ROOT --system --deserialize=55
ROOT           2  0.0  0.0      0     0 ?        S    15:13   0:00 [kthreadd]
ROOT           3  0.0  0.0      0     0 ?        S    15:13   0:00 [pool_workqueue_release]
ROOT           4  0.0  0.0      0     0 ?        I<   15:13   0:00 [kworker/R-rcu_gp]
ROOT           5  0.0  0.0      0     0 ?        I<   15:13   0:00 [kworker/R-sync_wq]
ROOT           6  0.0  0.0      0     0 ?        I<   15:13   0:00 [kworker/R-kvfree_rcu_reclaim]
ROOT           7  0.0  0.0      0     0 ?        I<   15:13   0:00 [kworker/R-slub_flushwq]
ROOT           8  0.0  0.0      0     0 ?        I<   15:13   0:00 [kworker/R-netns]
ROOT          10  0.0  0.0      0     0 ?        I<   15:13   0:00 [kworker/0:0H-kblockd]
ROOT          13  0.0  0.0      0     0 ?        I<   15:13   0:00 [kworker/R-mm_percpu_wq]
ROOT          14  0.0  0.0      0     0 ?        S    15:13   0:00 [ksoftirqd/0]
ROOT          15  0.0  0.0      0     0 ?        I    15:13   0:00 [rcu_preempt]
ROOT          16  0.0  0.0      0     0 ?        S    15:13   0:00 [rcu_exp_par_gp_kthread_worker/0]
ROOT          17  0.0  0.0      0     0 ?        S    15:13   0:00 [rcu_exp_gp_kthread_worker]
ROOT          18  0.0  0.0      0     0 ?        S    15:13   0:00 [migration/0]
ROOT          19  0.0  0.0      0     0 ?        S    15:13   0:00 [idle_inject/0]
ROOT          20  0.0  0.0      0     0 ?        S    15:13   0:00 [cpuhp/0]
ROOT          21  0.0  0.0      0     0 ?        S    15:13   0:00 [cpuhp/1]
ROOT          22  0.0  0.0      0     0 ?        S    15:13   0:00 [idle_inject/1]
ROOT          23  0.0  0.0      0     0 ?        S    15:13   0:00 [migration/1]
ROOT          24  0.0  0.0      0     0 ?        S    15:13   0:00 [ksoftirqd/1]
ROOT          26  0.0  0.0      0     0 ?        I<   15:13   0:00 [kworker/1:0H-kblockd]
ROOT          27  0.0  0.0      0     0 ?        S    15:13   0:00 [cpuhp/2]
ROOT          28  0.0  0.0      0     0 ?        S    15:13   0:00 [idle_inject/2]
ROOT          29  0.0  0.0      0     0 ?        S    15:13   0:00 [migration/2]
ROOT          30  0.0  0.0      0     0 ?        S    15:13   0:00 [ksoftirqd/2]
ROOT          32  0.0  0.0      0     0 ?        I<   15:13   0:00 [kworker/2:0H-kblockd]
ROOT          33  0.0  0.0      0     0 ?        S    15:13   0:00 [cpuhp/3]
ROOT          34  0.0  0.0      0     0 ?        S    15:13   0:00 [idle_inject/3]
ROOT          35  0.0  0.0      0     0 ?        S    15:13   0:00 [migration/3]
ROOT          36  0.0  0.0      0     0 ?        S    15:13   0:00 [ksoftirqd/3]
ROOT          38  0.0  0.0      0     0 ?        I<   15:13   0:00 [kworker/3:0H-kblockd]
ROOT          39  0.0  0.0      0     0 ?        S    15:13   0:00 [kdevtmpfs]
ROOT          40  0.0  0.0      0     0 ?        I<   15:13   0:00 [kworker/R-inet_frag_wq]
ROOT          41  0.0  0.0      0     0 ?        I    15:13   0:00 [rcu_tasks_kthread]
ROOT          42  0.0  0.0      0     0 ?        I    15:13   0:00 [rcu_tasks_rude_kthread]
ROOT          43  0.0  0.0      0     0 ?        S    15:13   0:00 [kauditd]
ROOT          44  0.0  0.0      0     0 ?        S    15:13   0:00 [khungtaskd]
ROOT          45  0.0  0.0      0     0 ?        S    15:13   0:00 [oom_reaper]
ROOT          47  0.0  0.0      0     0 ?        I<   15:13   0:00 [kworker/R-writeback]
ROOT          48  0.0  0.0      0     0 ?        S    15:13   0:00 [kcompactd0]
ROOT          49  0.0  0.0      0     0 ?        SN   15:13   0:00 [ksmd]
ROOT          51  0.0  0.0      0     0 ?        SN   15:13   0:00 [khugepaged]
ROOT          52  0.0  0.0      0     0 ?        I<   15:13   0:00 [kworker/R-kblockd]
ROOT          53  0.0  0.0      0     0 ?        I<   15:13   0:00 [kworker/R-blkcg_punt_bio]
ROOT          54  0.0  0.0      0     0 ?        I<   15:13   0:00 [kworker/R-kintegrityd]
ROOT          57  0.0  0.0      0     0 ?        S<   15:13   0:00 [pr/ttyAMA-1]
ROOT          59  0.0  0.0      0     0 ?        I<   15:13   0:00 [kworker/R-tpm_dev_wq]
ROOT          60  0.0  0.0      0     0 ?        I<   15:13   0:00 [kworker/R-ata_sff]
ROOT          61  0.0  0.0      0     0 ?        I<   15:13   0:00 [kworker/R-md_bitmap]
ROOT          62  0.0  0.0      0     0 ?        I<   15:13   0:00 [kworker/R-md_llbitmap_io]
ROOT          63  0.0  0.0      0     0 ?        I<   15:13   0:00 [kworker/R-md_llbitmap_unplug]
ROOT          64  0.0  0.0      0     0 ?        I<   15:13   0:00 [kworker/R-edac-poller]
ROOT          65  0.0  0.0      0     0 ?        I<   15:13   0:00 [kworker/R-devfreq_wq]
ROOT          66  0.0  0.0      0     0 ?        S    15:13   0:00 [watchdogd]
ROOT          67  0.0  0.0      0     0 ?        I<   15:13   0:00 [kworker/R-quota_events_unbound]
ROOT          68  0.0  0.0      0     0 ?        S    15:13   0:00 [kswapd0]
ROOT          69  0.0  0.0      0     0 ?        S    15:13   0:00 [ecryptfs-kthread]
ROOT          70  0.0  0.0      0     0 ?        I<   15:13   0:00 [kworker/R-kthrotld]
ROOT          71  0.0  0.0      0     0 ?        S    15:13   0:00 [irq/49-ACPI:Ged]
ROOT          72  0.0  0.0      0     0 ?        I<   15:13   0:00 [kworker/R-acpi_thermal_pm]
ROOT          73  0.0  0.0      0     0 ?        I<   15:13   0:00 [kworker/R-mld]
ROOT          74  0.0  0.0      0     0 ?        I<   15:13   0:00 [kworker/R-ipv6_addrconf]
ROOT          75  0.0  0.0      0     0 ?        I<   15:13   0:00 [kworker/R-kstrp]
ROOT          77  0.0  0.0      0     0 ?        I<   15:13   0:00 [kworker/u17:0]
ROOT          81  0.0  0.0      0     0 ?        I<   15:13   0:00 [kworker/R-charger_manager]
ROOT          82  0.0  0.0      0     0 ?        S    15:13   0:00 [hwrng]
ROOT         338  0.0  0.0      0     0 ?        S    15:13   0:00 [card0-crtc0]
ROOT         370  0.0  0.0      0     0 ?        S    15:14   0:00 [scsi_eh_0]
ROOT         371  0.0  0.0      0     0 ?        I<   15:14   0:00 [kworker/R-scsi_tmf_0]
ROOT         372  0.0  0.0      0     0 ?        S    15:14   0:02 [usb-storage]
ROOT         373  0.0  0.0      0     0 ?        I<   15:14   0:00 [kworker/R-uas]
ROOT         401  0.0  0.0      0     0 ?        I<   15:14   0:00 [kworker/R-kdmflush/252:0]
ROOT         432  0.0  0.0      0     0 ?        I<   15:14   0:00 [kworker/3:1H-kblockd]
ROOT         436  0.0  0.0      0     0 ?        S    15:14   0:00 [jbd2/dm-0-8]
ROOT         437  0.0  0.0      0     0 ?        I<   15:14   0:00 [kworker/R-ext4-rsv-conversion]
ROOT         541  0.0  0.4  50232 16592 ?        S<s  15:14   0:00 /usr/lib/systemd/systemd-journald
ROOT         553  0.0  0.0      0     0 ?        I<   15:14   0:00 [kworker/R-kmpathd]
ROOT         554  0.0  0.0      0     0 ?        I<   15:14   0:00 [kworker/R-kmpath_handlerd]
ROOT         562  0.0  0.0      0     0 ?        I<   15:14   0:00 [kworker/0:1H-kblockd]
ROOT         573  0.0  0.5 281396 17504 ?        SLsl 15:14   0:02 /usr/sbin/multipathd -d -s
ROOT         582  0.0  0.0      0     0 ?        I<   15:14   0:00 [kworker/2:1H-kblockd]
ROOT         604  0.0  0.4  41908 14252 ?        Ss   15:14   0:00 /usr/lib/systemd/systemd-udevd
ROOT         606  0.0  0.0      0     0 ?        S    15:14   0:00 [psimon]
ROOT         767  0.0  0.0      0     0 ?        S    15:14   0:00 [jbd2/vda2-8]
ROOT         769  0.0  0.0      0     0 ?        I<   15:14   0:00 [kworker/R-ext4-rsv-conversion]
ROOT        1013  0.0  0.0      0     0 ?        I<   15:14   0:00 [kworker/R-cfg80211]
ROOT        1043  0.0  0.0   3040  1624 ?        Ss   15:14   0:00 /bin/sh /usr/lib/systemd/scripts/chronyd-starter.sh -n -F 1
ROOT        1045  0.0  0.0   5236  2468 ?        Ss   15:14   0:00 /usr/sbin/cron -f -P
ROOT        1055  0.0  0.8  46900 30296 ?        Ss   15:14   0:00 /usr/bin/python3 /usr/bin/networkd-dispatcher --run-startup-triggers
ROOT        1065  0.0  0.3  19956 10408 ?        Ss   15:14   0:00 /usr/lib/systemd/systemd-logind
ROOT        1067  0.0  0.7 548540 27612 ?        Ssl  15:14   0:00 /usr/libexec/udisks2/udisksd
ROOT        1094  0.0  0.2  10460  7304 ?        Ss   15:14   0:00 sshd: /usr/sbin/sshd -D [listener] 0 of 10-100 startups
ROOT        1114  0.0  0.0   9252  2140 ?        Ss+  15:14   0:00 /usr/sbin/agetty --noreset --noclear --issue-file=/etc/issue:/etc/issue.d:/run/issue.d:/usr/lib/issue.d --keep-baud 115200,57600,38400,9600 - vt220
ROOT        1147  0.0  0.1  11068  4160 ?        Ss   15:14   0:00 login -- gazi
ROOT        1152  0.0  1.0 126512 35336 ?        Ssl  15:14   0:00 /usr/bin/python3 /usr/share/unattended-upgrades/unattended-upgrade-shutdown --wait-for-signal
ROOT        1161  0.0  0.0      0     0 ?        I<   15:14   0:00 [kworker/1:1H-kblockd]
ROOT        1182  0.0  0.6 399144 22944 ?        Ssl  15:14   0:00 /usr/sbin/ModemManager
ROOT        1718  0.0  0.0      0     0 ?        S    15:20   0:00 [psimon]
ROOT        1723  0.0  0.3  21700 12348 ?        Ss   15:22   0:00 sshd-session: gazi [priv]
ROOT        2972  0.0  0.3  22228 12592 ?        Ss   16:18   0:00 sshd-session: gazi [priv]
ROOT        3400  0.0  0.0      0     0 ?        I    16:40   0:01 [kworker/1:3-events]
ROOT        4131  0.0  0.0      0     0 ?        I    17:20   0:00 [kworker/u16:0-events_power_efficient]
ROOT        4176  0.0  0.0      0     0 ?        I    17:40   0:00 [kworker/2:0-events]
ROOT        4178  0.0  0.0      0     0 ?        I    17:40   0:00 [kworker/u16:4-flush-252:0]
ROOT        4339  0.0  0.0      0     0 ?        I    17:43   0:00 [kworker/u16:5-events_power_efficient]
ROOT        4448  0.0  0.0      0     0 ?        I    17:49   0:00 [kworker/0:0-events]
ROOT        4501  0.0  0.0      0     0 ?        I    17:52   0:00 [kworker/1:0-cgroup_free]
ROOT        4504  0.0  0.0      0     0 ?        I    17:55   0:00 [kworker/3:1-events]
ROOT        4505  0.0  0.0      0     0 ?        I    17:56   0:00 [kworker/2:1-events]
ROOT        4507  0.0  0.0      0     0 ?        I    17:58   0:00 [kworker/1:1-mm_percpu_wq]
ROOT        4508  0.0  0.0      0     0 ?        I    17:59   0:00 [kworker/0:1-events]
ROOT        4514  0.0  0.0      0     0 ?        I    18:01   0:00 [kworker/3:2-events]
ROOT        4515  0.0  0.0      0     0 ?        I    18:02   0:00 [kworker/2:2-events]
ROOT        4517  0.0  0.0      0     0 ?        I    18:03   0:00 [kworker/1:2]
ROOT        4530  0.0  0.0      0     0 ?        I    18:03   0:00 [kworker/u16:1-events_unbound]
ROOT        4531  0.0  0.0      0     0 ?        I    18:03   0:00 [kworker/u16:2-events_power_efficient]
ROOT        4533  0.0  0.0      0     0 ?        I    18:05   0:00 [kworker/0:2-events]
ROOT        4536  0.0  0.3  20528 10568 ?        Ss   18:05   0:00 sshd-session: gazi [priv]
ROOT        4691  0.0  0.0      0     0 ?        I    18:07   0:00 [kworker/3:0]
```

### Create and clean users.txt
```bash
cp /etc/passwd users.txt
sed -i '/nologin/d' users.txt
```

### users.txt output
```
root:x:0:0:root:/root:/bin/bash
sync:x:4:65534:sync:/bin:/bin/sync
dhcpcd:x:997:997:DHCP Client Daemon:/usr/lib/dhcpcd:/bin/false
gazi:x:1000:1000:hammad:/home/gazi:/bin/bash
```

## Part B - awk

### 1. Users, UID and GID
```bash
awk -F: '{printf "User %s has UID %s and GID %s\n", $1, $3, $4}' /etc/passwd
```
```
User root has UID 0 and GID 0
User daemon has UID 1 and GID 1
User bin has UID 2 and GID 2
User sys has UID 3 and GID 3
User sync has UID 4 and GID 65534
User games has UID 5 and GID 60
User man has UID 6 and GID 12
User lp has UID 7 and GID 7
User mail has UID 8 and GID 8
User news has UID 9 and GID 9
User uucp has UID 10 and GID 10
User proxy has UID 13 and GID 13
User www-data has UID 33 and GID 33
User backup has UID 34 and GID 34
User list has UID 38 and GID 38
User irc has UID 39 and GID 39
User _apt has UID 42 and GID 65534
User nobody has UID 65534 and GID 65534
User systemd-network has UID 998 and GID 998
User dhcpcd has UID 997 and GID 997
User messagebus has UID 996 and GID 996
User systemd-resolve has UID 990 and GID 990
User _chrony has UID 989 and GID 989
User polkitd has UID 988 and GID 988
User syslog has UID 100 and GID 103
User uuidd has UID 101 and GID 104
User tcpdump has UID 986 and GID 986
User landscape has UID 102 and GID 106
User fwupd-refresh has UID 985 and GID 985
User gazi has UID 1000 and GID 1000
User sshd has UID 984 and GID 65534
```

### 2. Username and process name
```
ROOT /usr/lib/systemd/systemd
ROOT [kthreadd]
ROOT [pool_workqueue_release]
ROOT [kworker/R-rcu_gp]
ROOT [kworker/R-sync_wq]
ROOT [kworker/R-kvfree_rcu_reclaim]
ROOT [kworker/R-slub_flushwq]
ROOT [kworker/R-netns]
ROOT [kworker/0:0H-kblockd]
ROOT [kworker/R-mm_percpu_wq]
ROOT [ksoftirqd/0]
ROOT [rcu_preempt]
ROOT [rcu_exp_par_gp_kthread_worker/0]
ROOT [rcu_exp_gp_kthread_worker]
ROOT [migration/0]
ROOT [idle_inject/0]
ROOT [cpuhp/0]
ROOT [cpuhp/1]
ROOT [idle_inject/1]
ROOT [migration/1]
ROOT [ksoftirqd/1]
ROOT [kworker/1:0H-kblockd]
ROOT [cpuhp/2]
ROOT [idle_inject/2]
ROOT [migration/2]
ROOT [ksoftirqd/2]
ROOT [kworker/2:0H-kblockd]
ROOT [cpuhp/3]
ROOT [idle_inject/3]
ROOT [migration/3]
ROOT [ksoftirqd/3]
ROOT [kworker/3:0H-kblockd]
ROOT [kdevtmpfs]
ROOT [kworker/R-inet_frag_wq]
ROOT [rcu_tasks_kthread]
ROOT [rcu_tasks_rude_kthread]
ROOT [kauditd]
ROOT [khungtaskd]
ROOT [oom_reaper]
ROOT [kworker/R-writeback]
ROOT [kcompactd0]
ROOT [ksmd]
ROOT [khugepaged]
ROOT [kworker/R-kblockd]
ROOT [kworker/R-blkcg_punt_bio]
ROOT [kworker/R-kintegrityd]
ROOT [pr/ttyAMA-1]
ROOT [kworker/R-tpm_dev_wq]
ROOT [kworker/R-ata_sff]
ROOT [kworker/R-md_bitmap]
ROOT [kworker/R-md_llbitmap_io]
ROOT [kworker/R-md_llbitmap_unplug]
ROOT [kworker/R-edac-poller]
ROOT [kworker/R-devfreq_wq]
ROOT [watchdogd]
ROOT [kworker/R-quota_events_unbound]
ROOT [kswapd0]
ROOT [ecryptfs-kthread]
ROOT [kworker/R-kthrotld]
ROOT [irq/49-ACPI:Ged]
ROOT [kworker/R-acpi_thermal_pm]
ROOT [kworker/R-mld]
ROOT [kworker/R-ipv6_addrconf]
ROOT [kworker/R-kstrp]
ROOT [kworker/u17:0]
ROOT [kworker/R-charger_manager]
ROOT [hwrng]
ROOT [card0-crtc0]
ROOT [scsi_eh_0]
ROOT [kworker/R-scsi_tmf_0]
ROOT [usb-storage]
ROOT [kworker/R-uas]
ROOT [kworker/R-kdmflush/252:0]
ROOT [kworker/3:1H-kblockd]
ROOT [jbd2/dm-0-8]
ROOT [kworker/R-ext4-rsv-conversion]
ROOT /usr/lib/systemd/systemd-journald
ROOT [kworker/R-kmpathd]
ROOT [kworker/R-kmpath_handlerd]
ROOT [kworker/0:1H-kblockd]
ROOT /usr/sbin/multipathd
ROOT [kworker/2:1H-kblockd]
systemd+ /usr/lib/systemd/systemd-resolved
ROOT /usr/lib/systemd/systemd-udevd
ROOT [psimon]
ROOT [jbd2/vda2-8]
ROOT [kworker/R-ext4-rsv-conversion]
systemd+ /usr/lib/systemd/systemd-networkd
ROOT [kworker/R-cfg80211]
ROOT /bin/sh
ROOT /usr/sbin/cron
message+ @dbus-daemon
ROOT /usr/bin/python3
polkitd /usr/lib/polkit-1/polkitd
ROOT /usr/lib/systemd/systemd-logind
ROOT /usr/libexec/udisks2/udisksd
ROOT sshd:
ROOT /usr/sbin/agetty
ROOT login
ROOT /usr/bin/python3
_chrony /usr/sbin/chronyd
ROOT [kworker/1:1H-kblockd]
_chrony /usr/sbin/chronyd
ROOT /usr/sbin/ModemManager
syslog /usr/sbin/rsyslogd
gazi /usr/lib/systemd/systemd
gazi (sd-pam)
gazi bash
ROOT [psimon]
gazi ssh
ROOT sshd-session:
gazi sshd-session:
gazi -bash
ROOT sshd-session:
gazi sshd-session:
gazi -bash
ROOT [kworker/1:3-events]
ROOT [kworker/u16:0-events_power_efficient]
ROOT [kworker/2:0-events]
ROOT [kworker/u16:4-flush-252:0]
ROOT [kworker/u16:5-events_power_efficient]
ROOT [kworker/0:0-events]
ROOT [kworker/1:0-cgroup_free]
ROOT [kworker/3:1-events]
ROOT [kworker/2:1-events]
ROOT [kworker/1:1-mm_percpu_wq]
ROOT [kworker/0:1-events]
ROOT [kworker/3:2-events]
ROOT [kworker/2:2-events]
ROOT [kworker/1:2]
ROOT [kworker/u16:1-events_unbound]
ROOT [kworker/u16:2-events_power_efficient]
ROOT [kworker/0:2-events]
ROOT sshd-session:
gazi sshd-session:
gazi -bash
ROOT [kworker/3:0]
gazi ps
```

### 3. Total CPU usage
```
Total CPU usage: 100.10%
```

## AWK - Username and process name output
```
ROOT /usr/lib/systemd/systemd
ROOT [kthreadd]
ROOT [pool_workqueue_release]
ROOT [kworker/R-rcu_gp]
ROOT [kworker/R-sync_wq]
ROOT [kworker/R-kvfree_rcu_reclaim]
ROOT [kworker/R-slub_flushwq]
ROOT [kworker/R-netns]
ROOT [kworker/0:0H-kblockd]
ROOT [kworker/R-mm_percpu_wq]
ROOT [ksoftirqd/0]
ROOT [rcu_preempt]
ROOT [rcu_exp_par_gp_kthread_worker/0]
ROOT [rcu_exp_gp_kthread_worker]
ROOT [migration/0]
ROOT [idle_inject/0]
ROOT [cpuhp/0]
ROOT [cpuhp/1]
ROOT [idle_inject/1]
ROOT [migration/1]
ROOT [ksoftirqd/1]
ROOT [kworker/1:0H-kblockd]
ROOT [cpuhp/2]
ROOT [idle_inject/2]
ROOT [migration/2]
ROOT [ksoftirqd/2]
ROOT [kworker/2:0H-kblockd]
ROOT [cpuhp/3]
ROOT [idle_inject/3]
ROOT [migration/3]
ROOT [ksoftirqd/3]
ROOT [kworker/3:0H-kblockd]
ROOT [kdevtmpfs]
ROOT [kworker/R-inet_frag_wq]
ROOT [rcu_tasks_kthread]
ROOT [rcu_tasks_rude_kthread]
ROOT [kauditd]
ROOT [khungtaskd]
ROOT [oom_reaper]
ROOT [kworker/R-writeback]
ROOT [kcompactd0]
ROOT [ksmd]
ROOT [khugepaged]
ROOT [kworker/R-kblockd]
ROOT [kworker/R-blkcg_punt_bio]
ROOT [kworker/R-kintegrityd]
ROOT [pr/ttyAMA-1]
ROOT [kworker/R-tpm_dev_wq]
ROOT [kworker/R-ata_sff]
ROOT [kworker/R-md_bitmap]
ROOT [kworker/R-md_llbitmap_io]
ROOT [kworker/R-md_llbitmap_unplug]
ROOT [kworker/R-edac-poller]
ROOT [kworker/R-devfreq_wq]
ROOT [watchdogd]
ROOT [kworker/R-quota_events_unbound]
ROOT [kswapd0]
ROOT [ecryptfs-kthread]
ROOT [kworker/R-kthrotld]
ROOT [irq/49-ACPI:Ged]
ROOT [kworker/R-acpi_thermal_pm]
ROOT [kworker/R-mld]
ROOT [kworker/R-ipv6_addrconf]
ROOT [kworker/R-kstrp]
ROOT [kworker/u17:0]
ROOT [kworker/R-charger_manager]
ROOT [hwrng]
ROOT [card0-crtc0]
ROOT [scsi_eh_0]
ROOT [kworker/R-scsi_tmf_0]
ROOT [usb-storage]
ROOT [kworker/R-uas]
ROOT [kworker/R-kdmflush/252:0]
ROOT [kworker/3:1H-kblockd]
ROOT [jbd2/dm-0-8]
ROOT [kworker/R-ext4-rsv-conversion]
ROOT /usr/lib/systemd/systemd-journald
ROOT [kworker/R-kmpathd]
ROOT [kworker/R-kmpath_handlerd]
ROOT [kworker/0:1H-kblockd]
ROOT /usr/sbin/multipathd
ROOT [kworker/2:1H-kblockd]
systemd+ /usr/lib/systemd/systemd-resolved
ROOT /usr/lib/systemd/systemd-udevd
ROOT [psimon]
ROOT [jbd2/vda2-8]
ROOT [kworker/R-ext4-rsv-conversion]
systemd+ /usr/lib/systemd/systemd-networkd
ROOT [kworker/R-cfg80211]
ROOT /bin/sh
ROOT /usr/sbin/cron
message+ @dbus-daemon
ROOT /usr/bin/python3
polkitd /usr/lib/polkit-1/polkitd
ROOT /usr/lib/systemd/systemd-logind
ROOT /usr/libexec/udisks2/udisksd
ROOT sshd:
ROOT /usr/sbin/agetty
ROOT login
ROOT /usr/bin/python3
_chrony /usr/sbin/chronyd
ROOT [kworker/1:1H-kblockd]
_chrony /usr/sbin/chronyd
ROOT /usr/sbin/ModemManager
syslog /usr/sbin/rsyslogd
gazi /usr/lib/systemd/systemd
gazi (sd-pam)
gazi bash
ROOT [psimon]
gazi ssh
ROOT sshd-session:
gazi sshd-session:
gazi -bash
ROOT sshd-session:
gazi sshd-session:
gazi -bash
ROOT [kworker/1:3-events]
ROOT [kworker/u16:0-events_power_efficient]
ROOT [kworker/2:0-events]
ROOT [kworker/u16:4-flush-252:0]
ROOT [kworker/u16:5-events_power_efficient]
ROOT [kworker/0:0-events]
ROOT [kworker/1:0-cgroup_free]
ROOT [kworker/3:1-events]
ROOT [kworker/2:1-events]
ROOT [kworker/1:1-mm_percpu_wq]
ROOT [kworker/0:1-events]
ROOT [kworker/3:2-events]
ROOT [kworker/2:2-events]
ROOT [kworker/1:2]
ROOT [kworker/u16:1-events_unbound]
ROOT [kworker/u16:2-events_power_efficient]
ROOT [kworker/0:2-events]
ROOT sshd-session:
gazi sshd-session:
gazi -bash
ROOT [kworker/3:0]
gazi ps
```

## AWK - Total CPU usage output
```
Total CPU usage: 100.10%
```
