/* Auto-converted from YASM to GNU as (intel syntax) */
.intel_syntax noprefix
.text
.section .text.nosys,"ax"
.globl nosys
nosys:
mov rax, 0
mov r10, rcx
syscall
jc set_err
ret
.section .text.sys_exit,"ax"
.globl sys_exit
sys_exit:
mov rax, 1
mov r10, rcx
syscall
jc set_err
ret
.section .text.fork,"ax"
.globl fork
fork:
mov rax, 2
mov r10, rcx
syscall
jc set_err
ret
.section .text.read,"ax"
.globl read
read:
mov rax, 3
mov r10, rcx
syscall
jc set_err
ret
.section .text.write,"ax"
.globl write
write:
mov rax, 4
mov r10, rcx
syscall
jc set_err
ret
.section .text.open,"ax"
.globl open
open:
mov rax, 5
mov r10, rcx
syscall
jc set_err
ret
.section .text.close,"ax"
.globl close
close:
mov rax, 6
mov r10, rcx
syscall
jc set_err
ret
.section .text.wait4,"ax"
.globl wait4
wait4:
mov rax, 7
mov r10, rcx
syscall
jc set_err
ret
.section .text.link,"ax"
.globl link
link:
mov rax, 9
mov r10, rcx
syscall
jc set_err
ret
.section .text.unlink,"ax"
.globl unlink
unlink:
mov rax, 10
mov r10, rcx
syscall
jc set_err
ret
.section .text.kexec,"ax"
.globl kexec
kexec:
mov rax, 11
mov r10, rcx
syscall
jc set_err
ret
.section .text.chdir,"ax"
.globl chdir
chdir:
mov rax, 12
mov r10, rcx
syscall
jc set_err
ret
.section .text.fchdir,"ax"
.globl fchdir
fchdir:
mov rax, 13
mov r10, rcx
syscall
jc set_err
ret
.section .text.mknod,"ax"
.globl mknod
mknod:
mov rax, 14
mov r10, rcx
syscall
jc set_err
ret
.section .text.chmod,"ax"
.globl chmod
chmod:
mov rax, 15
mov r10, rcx
syscall
jc set_err
ret
.section .text.chown,"ax"
.globl chown
chown:
mov rax, 16
mov r10, rcx
syscall
jc set_err
ret
.section .text.obreak,"ax"
.globl obreak
obreak:
mov rax, 17
mov r10, rcx
syscall
jc set_err
ret
.section .text.getpid,"ax"
.globl getpid
getpid:
mov rax, 20
mov r10, rcx
syscall
jc set_err
ret
.section .text.mount,"ax"
.globl mount
mount:
mov rax, 21
mov r10, rcx
syscall
jc set_err
ret
.section .text.unmount,"ax"
.globl unmount
unmount:
mov rax, 22
mov r10, rcx
syscall
jc set_err
ret
.section .text.setuid,"ax"
.globl setuid
setuid:
mov rax, 23
mov r10, rcx
syscall
jc set_err
ret
.section .text.getuid,"ax"
.globl getuid
getuid:
mov rax, 24
mov r10, rcx
syscall
jc set_err
ret
.section .text.geteuid,"ax"
.globl geteuid
geteuid:
mov rax, 25
mov r10, rcx
syscall
jc set_err
ret
.section .text.ptrace,"ax"
.globl ptrace
ptrace:
mov rax, 26
mov r10, rcx
syscall
jc set_err
ret
.section .text.recvmsg,"ax"
.globl recvmsg
recvmsg:
mov rax, 27
mov r10, rcx
syscall
jc set_err
ret
.section .text.sendmsg,"ax"
.globl sendmsg
sendmsg:
mov rax, 28
mov r10, rcx
syscall
jc set_err
ret
.section .text.recvfrom,"ax"
.globl recvfrom
recvfrom:
mov rax, 29
mov r10, rcx
syscall
jc set_err
ret
.section .text.accept,"ax"
.globl accept
accept:
mov rax, 30
mov r10, rcx
syscall
jc set_err
ret
.section .text.getpeername,"ax"
.globl getpeername
getpeername:
mov rax, 31
mov r10, rcx
syscall
jc set_err
ret
.section .text.getsockname,"ax"
.globl getsockname
getsockname:
mov rax, 32
mov r10, rcx
syscall
jc set_err
ret
.section .text.access,"ax"
.globl access
access:
mov rax, 33
mov r10, rcx
syscall
jc set_err
ret
.section .text.chflags,"ax"
.globl chflags
chflags:
mov rax, 34
mov r10, rcx
syscall
jc set_err
ret
.section .text.fchflags,"ax"
.globl fchflags
fchflags:
mov rax, 35
mov r10, rcx
syscall
jc set_err
ret
.section .text.sync,"ax"
.globl sync
sync:
mov rax, 36
mov r10, rcx
syscall
jc set_err
ret
.section .text.kill,"ax"
.globl kill
kill:
mov rax, 37
mov r10, rcx
syscall
jc set_err
ret
.section .text.getppid,"ax"
.globl getppid
getppid:
mov rax, 39
mov r10, rcx
syscall
jc set_err
ret
.section .text.dup,"ax"
.globl dup
dup:
mov rax, 41
mov r10, rcx
syscall
jc set_err
ret
.section .text.pipe,"ax"
.globl pipe
pipe:
mov rax, 42
mov r10, rcx
syscall
jc set_err
ret
.section .text.getegid,"ax"
.globl getegid
getegid:
mov rax, 43
mov r10, rcx
syscall
jc set_err
ret
.section .text.profil,"ax"
.globl profil
profil:
mov rax, 44
mov r10, rcx
syscall
jc set_err
ret
.section .text.ktrace,"ax"
.globl ktrace
ktrace:
mov rax, 45
mov r10, rcx
syscall
jc set_err
ret
.section .text.getgid,"ax"
.globl getgid
getgid:
mov rax, 47
mov r10, rcx
syscall
jc set_err
ret
.section .text.getlogin,"ax"
.globl getlogin
getlogin:
mov rax, 49
mov r10, rcx
syscall
jc set_err
ret
.section .text.setlogin,"ax"
.globl setlogin
setlogin:
mov rax, 50
mov r10, rcx
syscall
jc set_err
ret
.section .text.acct,"ax"
.globl acct
acct:
mov rax, 51
mov r10, rcx
syscall
jc set_err
ret
.section .text.sigaltstack,"ax"
.globl sigaltstack
sigaltstack:
mov rax, 53
mov r10, rcx
syscall
jc set_err
ret
.section .text.ioctl,"ax"
.globl ioctl
ioctl:
mov rax, 54
mov r10, rcx
syscall
jc set_err
ret
.section .text.reboot,"ax"
.globl reboot
reboot:
mov rax, 55
mov r10, rcx
syscall
jc set_err
ret
.section .text.revoke,"ax"
.globl revoke
revoke:
mov rax, 56
mov r10, rcx
syscall
jc set_err
ret
.section .text.symlink,"ax"
.globl symlink
symlink:
mov rax, 57
mov r10, rcx
syscall
jc set_err
ret
.section .text.readlink,"ax"
.globl readlink
readlink:
mov rax, 58
mov r10, rcx
syscall
jc set_err
ret
.section .text.execve,"ax"
.globl execve
execve:
mov rax, 59
mov r10, rcx
syscall
jc set_err
ret
.section .text.umask,"ax"
.globl umask
umask:
mov rax, 60
mov r10, rcx
syscall
jc set_err
ret
.section .text.chroot,"ax"
.globl chroot
chroot:
mov rax, 61
mov r10, rcx
syscall
jc set_err
ret
.section .text.msync,"ax"
.globl msync
msync:
mov rax, 65
mov r10, rcx
syscall
jc set_err
ret
.section .text.vfork,"ax"
.globl vfork
vfork:
mov rax, 66
mov r10, rcx
syscall
jc set_err
ret
.section .text.sbrk,"ax"
.globl sbrk
sbrk:
mov rax, 69
mov r10, rcx
syscall
jc set_err
ret
.section .text.sstk,"ax"
.globl sstk
sstk:
mov rax, 70
mov r10, rcx
syscall
jc set_err
ret
.section .text.ovadvise,"ax"
.globl ovadvise
ovadvise:
mov rax, 72
mov r10, rcx
syscall
jc set_err
ret
.section .text.munmap,"ax"
.globl munmap
munmap:
mov rax, 73
mov r10, rcx
syscall
jc set_err
ret
.section .text.mprotect,"ax"
.globl mprotect
mprotect:
mov rax, 74
mov r10, rcx
syscall
jc set_err
ret
.section .text.madvise,"ax"
.globl madvise
madvise:
mov rax, 75
mov r10, rcx
syscall
jc set_err
ret
.section .text.mincore,"ax"
.globl mincore
mincore:
mov rax, 78
mov r10, rcx
syscall
jc set_err
ret
.section .text.getgroups,"ax"
.globl getgroups
getgroups:
mov rax, 79
mov r10, rcx
syscall
jc set_err
ret
.section .text.setgroups,"ax"
.globl setgroups
setgroups:
mov rax, 80
mov r10, rcx
syscall
jc set_err
ret
.section .text.getpgrp,"ax"
.globl getpgrp
getpgrp:
mov rax, 81
mov r10, rcx
syscall
jc set_err
ret
.section .text.setpgid,"ax"
.globl setpgid
setpgid:
mov rax, 82
mov r10, rcx
syscall
jc set_err
ret
.section .text.setitimer,"ax"
.globl setitimer
setitimer:
mov rax, 83
mov r10, rcx
syscall
jc set_err
ret
.section .text.swapon,"ax"
.globl swapon
swapon:
mov rax, 85
mov r10, rcx
syscall
jc set_err
ret
.section .text.getitimer,"ax"
.globl getitimer
getitimer:
mov rax, 86
mov r10, rcx
syscall
jc set_err
ret
.section .text.getdtablesize,"ax"
.globl getdtablesize
getdtablesize:
mov rax, 89
mov r10, rcx
syscall
jc set_err
ret
.section .text.dup2,"ax"
.globl dup2
dup2:
mov rax, 90
mov r10, rcx
syscall
jc set_err
ret
.section .text.fcntl,"ax"
.globl fcntl
fcntl:
mov rax, 92
mov r10, rcx
syscall
jc set_err
ret
.section .text.select,"ax"
.globl select
select:
mov rax, 93
mov r10, rcx
syscall
jc set_err
ret
.section .text.fsync,"ax"
.globl fsync
fsync:
mov rax, 95
mov r10, rcx
syscall
jc set_err
ret
.section .text.setpriority,"ax"
.globl setpriority
setpriority:
mov rax, 96
mov r10, rcx
syscall
jc set_err
ret
.section .text.socket,"ax"
.globl socket
socket:
mov rax, 97
mov r10, rcx
syscall
jc set_err
ret
.section .text.connect,"ax"
.globl connect
connect:
mov rax, 98
mov r10, rcx
syscall
jc set_err
ret
.section .text.netcontrol,"ax"
.globl netcontrol
netcontrol:
mov rax, 99
mov r10, rcx
syscall
jc set_err
ret
.section .text.getpriority,"ax"
.globl getpriority
getpriority:
mov rax, 100
mov r10, rcx
syscall
jc set_err
ret
.section .text.netabort,"ax"
.globl netabort
netabort:
mov rax, 101
mov r10, rcx
syscall
jc set_err
ret
.section .text.netgetsockinfo,"ax"
.globl netgetsockinfo
netgetsockinfo:
mov rax, 102
mov r10, rcx
syscall
jc set_err
ret
.section .text.bind,"ax"
.globl bind
bind:
mov rax, 104
mov r10, rcx
syscall
jc set_err
ret
.section .text.setsockopt,"ax"
.globl setsockopt
setsockopt:
mov rax, 105
mov r10, rcx
syscall
jc set_err
ret
.section .text.listen,"ax"
.globl listen
listen:
mov rax, 106
mov r10, rcx
syscall
jc set_err
ret
.section .text.socketex,"ax"
.globl socketex
socketex:
mov rax, 113
mov r10, rcx
syscall
jc set_err
ret
.section .text.socketclose,"ax"
.globl socketclose
socketclose:
mov rax, 114
mov r10, rcx
syscall
jc set_err
ret
.section .text.gettimeofday,"ax"
.globl gettimeofday
gettimeofday:
mov rax, 116
mov r10, rcx
syscall
jc set_err
ret
.section .text.getrusage,"ax"
.globl getrusage
getrusage:
mov rax, 117
mov r10, rcx
syscall
jc set_err
ret
.section .text.getsockopt,"ax"
.globl getsockopt
getsockopt:
mov rax, 118
mov r10, rcx
syscall
jc set_err
ret
.section .text.readv,"ax"
.globl readv
readv:
mov rax, 120
mov r10, rcx
syscall
jc set_err
ret
.section .text.writev,"ax"
.globl writev
writev:
mov rax, 121
mov r10, rcx
syscall
jc set_err
ret
.section .text.settimeofday,"ax"
.globl settimeofday
settimeofday:
mov rax, 122
mov r10, rcx
syscall
jc set_err
ret
.section .text.fchown,"ax"
.globl fchown
fchown:
mov rax, 123
mov r10, rcx
syscall
jc set_err
ret
.section .text.fchmod,"ax"
.globl fchmod
fchmod:
mov rax, 124
mov r10, rcx
syscall
jc set_err
ret
.section .text.netgetiflist,"ax"
.globl netgetiflist
netgetiflist:
mov rax, 125
mov r10, rcx
syscall
jc set_err
ret
.section .text.setreuid,"ax"
.globl setreuid
setreuid:
mov rax, 126
mov r10, rcx
syscall
jc set_err
ret
.section .text.setregid,"ax"
.globl setregid
setregid:
mov rax, 127
mov r10, rcx
syscall
jc set_err
ret
.section .text.rename,"ax"
.globl rename
rename:
mov rax, 128
mov r10, rcx
syscall
jc set_err
ret
.section .text.flock,"ax"
.globl flock
flock:
mov rax, 131
mov r10, rcx
syscall
jc set_err
ret
.section .text.mkfifo,"ax"
.globl mkfifo
mkfifo:
mov rax, 132
mov r10, rcx
syscall
jc set_err
ret
.section .text.sendto,"ax"
.globl sendto
sendto:
mov rax, 133
mov r10, rcx
syscall
jc set_err
ret
.section .text.shutdown,"ax"
.globl shutdown
shutdown:
mov rax, 134
mov r10, rcx
syscall
jc set_err
ret
.section .text.socketpair,"ax"
.globl socketpair
socketpair:
mov rax, 135
mov r10, rcx
syscall
jc set_err
ret
.section .text.mkdir,"ax"
.globl mkdir
mkdir:
mov rax, 136
mov r10, rcx
syscall
jc set_err
ret
.section .text.rmdir,"ax"
.globl rmdir
rmdir:
mov rax, 137
mov r10, rcx
syscall
jc set_err
ret
.section .text.utimes,"ax"
.globl utimes
utimes:
mov rax, 138
mov r10, rcx
syscall
jc set_err
ret
.section .text.adjtime,"ax"
.globl adjtime
adjtime:
mov rax, 140
mov r10, rcx
syscall
jc set_err
ret
.section .text.kqueueex,"ax"
.globl kqueueex
kqueueex:
mov rax, 141
mov r10, rcx
syscall
jc set_err
ret
.section .text.setsid,"ax"
.globl setsid
setsid:
mov rax, 147
mov r10, rcx
syscall
jc set_err
ret
.section .text.quotactl,"ax"
.globl quotactl
quotactl:
mov rax, 148
mov r10, rcx
syscall
jc set_err
ret
.section .text.lgetfh,"ax"
.globl lgetfh
lgetfh:
mov rax, 160
mov r10, rcx
syscall
jc set_err
ret
.section .text.getfh,"ax"
.globl getfh
getfh:
mov rax, 161
mov r10, rcx
syscall
jc set_err
ret
.section .text.sysarch,"ax"
.globl sysarch
sysarch:
mov rax, 165
mov r10, rcx
syscall
jc set_err
ret
.section .text.rtprio,"ax"
.globl rtprio
rtprio:
mov rax, 166
mov r10, rcx
syscall
jc set_err
ret
.section .text.freebsd6_pread,"ax"
.globl freebsd6_pread
freebsd6_pread:
mov rax, 173
mov r10, rcx
syscall
jc set_err
ret
.section .text.freebsd6_pwrite,"ax"
.globl freebsd6_pwrite
freebsd6_pwrite:
mov rax, 174
mov r10, rcx
syscall
jc set_err
ret
.section .text.setfib,"ax"
.globl setfib
setfib:
mov rax, 175
mov r10, rcx
syscall
jc set_err
ret
.section .text.ntp_adjtime,"ax"
.globl ntp_adjtime
ntp_adjtime:
mov rax, 176
mov r10, rcx
syscall
jc set_err
ret
.section .text.setgid,"ax"
.globl setgid
setgid:
mov rax, 181
mov r10, rcx
syscall
jc set_err
ret
.section .text.setegid,"ax"
.globl setegid
setegid:
mov rax, 182
mov r10, rcx
syscall
jc set_err
ret
.section .text.seteuid,"ax"
.globl seteuid
seteuid:
mov rax, 183
mov r10, rcx
syscall
jc set_err
ret
.section .text.stat,"ax"
.globl stat
stat:
mov rax, 188
mov r10, rcx
syscall
jc set_err
ret
.section .text.fstat,"ax"
.globl fstat
fstat:
mov rax, 189
mov r10, rcx
syscall
jc set_err
ret
.section .text.lstat,"ax"
.globl lstat
lstat:
mov rax, 190
mov r10, rcx
syscall
jc set_err
ret
.section .text.pathconf,"ax"
.globl pathconf
pathconf:
mov rax, 191
mov r10, rcx
syscall
jc set_err
ret
.section .text.fpathconf,"ax"
.globl fpathconf
fpathconf:
mov rax, 192
mov r10, rcx
syscall
jc set_err
ret
.section .text.getrlimit,"ax"
.globl getrlimit
getrlimit:
mov rax, 194
mov r10, rcx
syscall
jc set_err
ret
.section .text.setrlimit,"ax"
.globl setrlimit
setrlimit:
mov rax, 195
mov r10, rcx
syscall
jc set_err
ret
.section .text.getdirentries,"ax"
.globl getdirentries
getdirentries:
mov rax, 196
mov r10, rcx
syscall
jc set_err
ret
.section .text.freebsd6_mmap,"ax"
.globl freebsd6_mmap
freebsd6_mmap:
mov rax, 197
mov r10, rcx
syscall
jc set_err
ret
.section .text.freebsd6_lseek,"ax"
.globl freebsd6_lseek
freebsd6_lseek:
mov rax, 199
mov r10, rcx
syscall
jc set_err
ret
.section .text.freebsd6_truncate,"ax"
.globl freebsd6_truncate
freebsd6_truncate:
mov rax, 200
mov r10, rcx
syscall
jc set_err
ret
.section .text.freebsd6_ftruncate,"ax"
.globl freebsd6_ftruncate
freebsd6_ftruncate:
mov rax, 201
mov r10, rcx
syscall
jc set_err
ret
.section .text.__sysctl,"ax"
.globl __sysctl
__sysctl:
mov rax, 202
mov r10, rcx
syscall
jc set_err
ret
.section .text.mlock,"ax"
.globl mlock
mlock:
mov rax, 203
mov r10, rcx
syscall
jc set_err
ret
.section .text.munlock,"ax"
.globl munlock
munlock:
mov rax, 204
mov r10, rcx
syscall
jc set_err
ret
.section .text.undelete,"ax"
.globl undelete
undelete:
mov rax, 205
mov r10, rcx
syscall
jc set_err
ret
.section .text.futimes,"ax"
.globl futimes
futimes:
mov rax, 206
mov r10, rcx
syscall
jc set_err
ret
.section .text.getpgid,"ax"
.globl getpgid
getpgid:
mov rax, 207
mov r10, rcx
syscall
jc set_err
ret
.section .text.poll,"ax"
.globl poll
poll:
mov rax, 209
mov r10, rcx
syscall
jc set_err
ret
.section .text.clock_gettime,"ax"
.globl clock_gettime
clock_gettime:
mov rax, 232
mov r10, rcx
syscall
jc set_err
ret
.section .text.clock_settime,"ax"
.globl clock_settime
clock_settime:
mov rax, 233
mov r10, rcx
syscall
jc set_err
ret
.section .text.clock_getres,"ax"
.globl clock_getres
clock_getres:
mov rax, 234
mov r10, rcx
syscall
jc set_err
ret
.section .text.ktimer_create,"ax"
.globl ktimer_create
ktimer_create:
mov rax, 235
mov r10, rcx
syscall
jc set_err
ret
.section .text.ktimer_delete,"ax"
.globl ktimer_delete
ktimer_delete:
mov rax, 236
mov r10, rcx
syscall
jc set_err
ret
.section .text.ktimer_settime,"ax"
.globl ktimer_settime
ktimer_settime:
mov rax, 237
mov r10, rcx
syscall
jc set_err
ret
.section .text.ktimer_gettime,"ax"
.globl ktimer_gettime
ktimer_gettime:
mov rax, 238
mov r10, rcx
syscall
jc set_err
ret
.section .text.ktimer_getoverrun,"ax"
.globl ktimer_getoverrun
ktimer_getoverrun:
mov rax, 239
mov r10, rcx
syscall
jc set_err
ret
.section .text.nanosleep,"ax"
.globl nanosleep
nanosleep:
mov rax, 240
mov r10, rcx
syscall
jc set_err
ret
.section .text.clock_getcpuclockid2,"ax"
.globl clock_getcpuclockid2
clock_getcpuclockid2:
mov rax, 247
mov r10, rcx
syscall
jc set_err
ret
.section .text.ntp_gettime,"ax"
.globl ntp_gettime
ntp_gettime:
mov rax, 248
mov r10, rcx
syscall
jc set_err
ret
.section .text.minherit,"ax"
.globl minherit
minherit:
mov rax, 250
mov r10, rcx
syscall
jc set_err
ret
.section .text.rfork,"ax"
.globl rfork
rfork:
mov rax, 251
mov r10, rcx
syscall
jc set_err
ret
.section .text.openbsd_poll,"ax"
.globl openbsd_poll
openbsd_poll:
mov rax, 252
mov r10, rcx
syscall
jc set_err
ret
.section .text.issetugid,"ax"
.globl issetugid
issetugid:
mov rax, 253
mov r10, rcx
syscall
jc set_err
ret
.section .text.lchown,"ax"
.globl lchown
lchown:
mov rax, 254
mov r10, rcx
syscall
jc set_err
ret
.section .text.getdents,"ax"
.globl getdents
getdents:
mov rax, 272
mov r10, rcx
syscall
jc set_err
ret
.section .text.lchmod,"ax"
.globl lchmod
lchmod:
mov rax, 274
mov r10, rcx
syscall
jc set_err
ret
.section .text.lutimes,"ax"
.globl lutimes
lutimes:
mov rax, 276
mov r10, rcx
syscall
jc set_err
ret
.section .text.nstat,"ax"
.globl nstat
nstat:
mov rax, 278
mov r10, rcx
syscall
jc set_err
ret
.section .text.nfstat,"ax"
.globl nfstat
nfstat:
mov rax, 279
mov r10, rcx
syscall
jc set_err
ret
.section .text.nlstat,"ax"
.globl nlstat
nlstat:
mov rax, 280
mov r10, rcx
syscall
jc set_err
ret
.section .text.preadv,"ax"
.globl preadv
preadv:
mov rax, 289
mov r10, rcx
syscall
jc set_err
ret
.section .text.pwritev,"ax"
.globl pwritev
pwritev:
mov rax, 290
mov r10, rcx
syscall
jc set_err
ret
.section .text.fhopen,"ax"
.globl fhopen
fhopen:
mov rax, 298
mov r10, rcx
syscall
jc set_err
ret
.section .text.fhstat,"ax"
.globl fhstat
fhstat:
mov rax, 299
mov r10, rcx
syscall
jc set_err
ret
.section .text.modnext,"ax"
.globl modnext
modnext:
mov rax, 300
mov r10, rcx
syscall
jc set_err
ret
.section .text.modstat,"ax"
.globl modstat
modstat:
mov rax, 301
mov r10, rcx
syscall
jc set_err
ret
.section .text.modfnext,"ax"
.globl modfnext
modfnext:
mov rax, 302
mov r10, rcx
syscall
jc set_err
ret
.section .text.modfind,"ax"
.globl modfind
modfind:
mov rax, 303
mov r10, rcx
syscall
jc set_err
ret
.section .text.kldload,"ax"
.globl kldload
kldload:
mov rax, 304
mov r10, rcx
syscall
jc set_err
ret
.section .text.kldunload,"ax"
.globl kldunload
kldunload:
mov rax, 305
mov r10, rcx
syscall
jc set_err
ret
.section .text.kldfind,"ax"
.globl kldfind
kldfind:
mov rax, 306
mov r10, rcx
syscall
jc set_err
ret
.section .text.kldnext,"ax"
.globl kldnext
kldnext:
mov rax, 307
mov r10, rcx
syscall
jc set_err
ret
.section .text.kldstat,"ax"
.globl kldstat
kldstat:
mov rax, 308
mov r10, rcx
syscall
jc set_err
ret
.section .text.kldfirstmod,"ax"
.globl kldfirstmod
kldfirstmod:
mov rax, 309
mov r10, rcx
syscall
jc set_err
ret
.section .text.getsid,"ax"
.globl getsid
getsid:
mov rax, 310
mov r10, rcx
syscall
jc set_err
ret
.section .text.setresuid,"ax"
.globl setresuid
setresuid:
mov rax, 311
mov r10, rcx
syscall
jc set_err
ret
.section .text.setresgid,"ax"
.globl setresgid
setresgid:
mov rax, 312
mov r10, rcx
syscall
jc set_err
ret
.section .text.yield,"ax"
.globl yield
yield:
mov rax, 321
mov r10, rcx
syscall
jc set_err
ret
.section .text.mlockall,"ax"
.globl mlockall
mlockall:
mov rax, 324
mov r10, rcx
syscall
jc set_err
ret
.section .text.munlockall,"ax"
.globl munlockall
munlockall:
mov rax, 325
mov r10, rcx
syscall
jc set_err
ret
.section .text.__getcwd,"ax"
.globl __getcwd
__getcwd:
mov rax, 326
mov r10, rcx
syscall
jc set_err
ret
.section .text.sched_setparam,"ax"
.globl sched_setparam
sched_setparam:
mov rax, 327
mov r10, rcx
syscall
jc set_err
ret
.section .text.sched_getparam,"ax"
.globl sched_getparam
sched_getparam:
mov rax, 328
mov r10, rcx
syscall
jc set_err
ret
.section .text.sched_setscheduler,"ax"
.globl sched_setscheduler
sched_setscheduler:
mov rax, 329
mov r10, rcx
syscall
jc set_err
ret
.section .text.sched_getscheduler,"ax"
.globl sched_getscheduler
sched_getscheduler:
mov rax, 330
mov r10, rcx
syscall
jc set_err
ret
.section .text.sched_yield,"ax"
.globl sched_yield
sched_yield:
mov rax, 331
mov r10, rcx
syscall
jc set_err
ret
.section .text.sched_get_priority_max,"ax"
.globl sched_get_priority_max
sched_get_priority_max:
mov rax, 332
mov r10, rcx
syscall
jc set_err
ret
.section .text.sched_get_priority_min,"ax"
.globl sched_get_priority_min
sched_get_priority_min:
mov rax, 333
mov r10, rcx
syscall
jc set_err
ret
.section .text.sched_rr_get_interval,"ax"
.globl sched_rr_get_interval
sched_rr_get_interval:
mov rax, 334
mov r10, rcx
syscall
jc set_err
ret
.section .text.utrace,"ax"
.globl utrace
utrace:
mov rax, 335
mov r10, rcx
syscall
jc set_err
ret
.section .text.kldsym,"ax"
.globl kldsym
kldsym:
mov rax, 337
mov r10, rcx
syscall
jc set_err
ret
.section .text.jail,"ax"
.globl jail
jail:
mov rax, 338
mov r10, rcx
syscall
jc set_err
ret
.section .text.sigprocmask,"ax"
.globl sigprocmask
sigprocmask:
mov rax, 340
mov r10, rcx
syscall
jc set_err
ret
.section .text.sigsuspend,"ax"
.globl sigsuspend
sigsuspend:
mov rax, 341
mov r10, rcx
syscall
jc set_err
ret
.section .text.sigpending,"ax"
.globl sigpending
sigpending:
mov rax, 343
mov r10, rcx
syscall
jc set_err
ret
.section .text.sigtimedwait,"ax"
.globl sigtimedwait
sigtimedwait:
mov rax, 345
mov r10, rcx
syscall
jc set_err
ret
.section .text.sigwaitinfo,"ax"
.globl sigwaitinfo
sigwaitinfo:
mov rax, 346
mov r10, rcx
syscall
jc set_err
ret
.section .text.__acl_get_file,"ax"
.globl __acl_get_file
__acl_get_file:
mov rax, 347
mov r10, rcx
syscall
jc set_err
ret
.section .text.__acl_set_file,"ax"
.globl __acl_set_file
__acl_set_file:
mov rax, 348
mov r10, rcx
syscall
jc set_err
ret
.section .text.__acl_get_fd,"ax"
.globl __acl_get_fd
__acl_get_fd:
mov rax, 349
mov r10, rcx
syscall
jc set_err
ret
.section .text.__acl_set_fd,"ax"
.globl __acl_set_fd
__acl_set_fd:
mov rax, 350
mov r10, rcx
syscall
jc set_err
ret
.section .text.__acl_delete_file,"ax"
.globl __acl_delete_file
__acl_delete_file:
mov rax, 351
mov r10, rcx
syscall
jc set_err
ret
.section .text.__acl_delete_fd,"ax"
.globl __acl_delete_fd
__acl_delete_fd:
mov rax, 352
mov r10, rcx
syscall
jc set_err
ret
.section .text.__acl_aclcheck_file,"ax"
.globl __acl_aclcheck_file
__acl_aclcheck_file:
mov rax, 353
mov r10, rcx
syscall
jc set_err
ret
.section .text.__acl_aclcheck_fd,"ax"
.globl __acl_aclcheck_fd
__acl_aclcheck_fd:
mov rax, 354
mov r10, rcx
syscall
jc set_err
ret
.section .text.extattrctl,"ax"
.globl extattrctl
extattrctl:
mov rax, 355
mov r10, rcx
syscall
jc set_err
ret
.section .text.extattr_set_file,"ax"
.globl extattr_set_file
extattr_set_file:
mov rax, 356
mov r10, rcx
syscall
jc set_err
ret
.section .text.extattr_get_file,"ax"
.globl extattr_get_file
extattr_get_file:
mov rax, 357
mov r10, rcx
syscall
jc set_err
ret
.section .text.extattr_delete_file,"ax"
.globl extattr_delete_file
extattr_delete_file:
mov rax, 358
mov r10, rcx
syscall
jc set_err
ret
.section .text.getresuid,"ax"
.globl getresuid
getresuid:
mov rax, 360
mov r10, rcx
syscall
jc set_err
ret
.section .text.getresgid,"ax"
.globl getresgid
getresgid:
mov rax, 361
mov r10, rcx
syscall
jc set_err
ret
.section .text.kqueue,"ax"
.globl kqueue
kqueue:
mov rax, 362
mov r10, rcx
syscall
jc set_err
ret
.section .text.kevent,"ax"
.globl kevent
kevent:
mov rax, 363
mov r10, rcx
syscall
jc set_err
ret
.section .text.extattr_set_fd,"ax"
.globl extattr_set_fd
extattr_set_fd:
mov rax, 371
mov r10, rcx
syscall
jc set_err
ret
.section .text.extattr_get_fd,"ax"
.globl extattr_get_fd
extattr_get_fd:
mov rax, 372
mov r10, rcx
syscall
jc set_err
ret
.section .text.extattr_delete_fd,"ax"
.globl extattr_delete_fd
extattr_delete_fd:
mov rax, 373
mov r10, rcx
syscall
jc set_err
ret
.section .text.__setugid,"ax"
.globl __setugid
__setugid:
mov rax, 374
mov r10, rcx
syscall
jc set_err
ret
.section .text.eaccess,"ax"
.globl eaccess
eaccess:
mov rax, 376
mov r10, rcx
syscall
jc set_err
ret
.section .text.nmount,"ax"
.globl nmount
nmount:
mov rax, 378
mov r10, rcx
syscall
jc set_err
ret
.section .text.mtypeprotect,"ax"
.globl mtypeprotect
mtypeprotect:
mov rax, 379
mov r10, rcx
syscall
jc set_err
ret
.section .text.__mac_get_proc,"ax"
.globl __mac_get_proc
__mac_get_proc:
mov rax, 384
mov r10, rcx
syscall
jc set_err
ret
.section .text.__mac_set_proc,"ax"
.globl __mac_set_proc
__mac_set_proc:
mov rax, 385
mov r10, rcx
syscall
jc set_err
ret
.section .text.__mac_get_fd,"ax"
.globl __mac_get_fd
__mac_get_fd:
mov rax, 386
mov r10, rcx
syscall
jc set_err
ret
.section .text.__mac_get_file,"ax"
.globl __mac_get_file
__mac_get_file:
mov rax, 387
mov r10, rcx
syscall
jc set_err
ret
.section .text.__mac_set_fd,"ax"
.globl __mac_set_fd
__mac_set_fd:
mov rax, 388
mov r10, rcx
syscall
jc set_err
ret
.section .text.__mac_set_file,"ax"
.globl __mac_set_file
__mac_set_file:
mov rax, 389
mov r10, rcx
syscall
jc set_err
ret
.section .text.kenv,"ax"
.globl kenv
kenv:
mov rax, 390
mov r10, rcx
syscall
jc set_err
ret
.section .text.lchflags,"ax"
.globl lchflags
lchflags:
mov rax, 391
mov r10, rcx
syscall
jc set_err
ret
.section .text.uuidgen,"ax"
.globl uuidgen
uuidgen:
mov rax, 392
mov r10, rcx
syscall
jc set_err
ret
.section .text.sendfile,"ax"
.globl sendfile
sendfile:
mov rax, 393
mov r10, rcx
syscall
jc set_err
ret
.section .text.mac_syscall,"ax"
.globl mac_syscall
mac_syscall:
mov rax, 394
mov r10, rcx
syscall
jc set_err
ret
.section .text.getfsstat,"ax"
.globl getfsstat
getfsstat:
mov rax, 395
mov r10, rcx
syscall
jc set_err
ret
.section .text.statfs,"ax"
.globl statfs
statfs:
mov rax, 396
mov r10, rcx
syscall
jc set_err
ret
.section .text.fstatfs,"ax"
.globl fstatfs
fstatfs:
mov rax, 397
mov r10, rcx
syscall
jc set_err
ret
.section .text.fhstatfs,"ax"
.globl fhstatfs
fhstatfs:
mov rax, 398
mov r10, rcx
syscall
jc set_err
ret
.section .text.__mac_get_pid,"ax"
.globl __mac_get_pid
__mac_get_pid:
mov rax, 409
mov r10, rcx
syscall
jc set_err
ret
.section .text.__mac_get_link,"ax"
.globl __mac_get_link
__mac_get_link:
mov rax, 410
mov r10, rcx
syscall
jc set_err
ret
.section .text.__mac_set_link,"ax"
.globl __mac_set_link
__mac_set_link:
mov rax, 411
mov r10, rcx
syscall
jc set_err
ret
.section .text.extattr_set_link,"ax"
.globl extattr_set_link
extattr_set_link:
mov rax, 412
mov r10, rcx
syscall
jc set_err
ret
.section .text.extattr_get_link,"ax"
.globl extattr_get_link
extattr_get_link:
mov rax, 413
mov r10, rcx
syscall
jc set_err
ret
.section .text.extattr_delete_link,"ax"
.globl extattr_delete_link
extattr_delete_link:
mov rax, 414
mov r10, rcx
syscall
jc set_err
ret
.section .text.__mac_execve,"ax"
.globl __mac_execve
__mac_execve:
mov rax, 415
mov r10, rcx
syscall
jc set_err
ret
.section .text.sigaction,"ax"
.globl sigaction
sigaction:
mov rax, 416
mov r10, rcx
syscall
jc set_err
ret
.section .text.sigreturn,"ax"
.globl sigreturn
sigreturn:
mov rax, 417
mov r10, rcx
syscall
jc set_err
ret
.section .text.getcontext,"ax"
.globl getcontext
getcontext:
mov rax, 421
mov r10, rcx
syscall
jc set_err
ret
.section .text.setcontext,"ax"
.globl setcontext
setcontext:
mov rax, 422
mov r10, rcx
syscall
jc set_err
ret
.section .text.swapcontext,"ax"
.globl swapcontext
swapcontext:
mov rax, 423
mov r10, rcx
syscall
jc set_err
ret
.section .text.swapoff,"ax"
.globl swapoff
swapoff:
mov rax, 424
mov r10, rcx
syscall
jc set_err
ret
.section .text.__acl_get_link,"ax"
.globl __acl_get_link
__acl_get_link:
mov rax, 425
mov r10, rcx
syscall
jc set_err
ret
.section .text.__acl_set_link,"ax"
.globl __acl_set_link
__acl_set_link:
mov rax, 426
mov r10, rcx
syscall
jc set_err
ret
.section .text.__acl_delete_link,"ax"
.globl __acl_delete_link
__acl_delete_link:
mov rax, 427
mov r10, rcx
syscall
jc set_err
ret
.section .text.__acl_aclcheck_link,"ax"
.globl __acl_aclcheck_link
__acl_aclcheck_link:
mov rax, 428
mov r10, rcx
syscall
jc set_err
ret
.section .text.sigwait,"ax"
.globl sigwait
sigwait:
mov rax, 429
mov r10, rcx
syscall
jc set_err
ret
.section .text.thr_create,"ax"
.globl thr_create
thr_create:
mov rax, 430
mov r10, rcx
syscall
jc set_err
ret
.section .text.thr_exit,"ax"
.globl thr_exit
thr_exit:
mov rax, 431
mov r10, rcx
syscall
jc set_err
ret
.section .text.thr_self,"ax"
.globl thr_self
thr_self:
mov rax, 432
mov r10, rcx
syscall
jc set_err
ret
.section .text.thr_kill,"ax"
.globl thr_kill
thr_kill:
mov rax, 433
mov r10, rcx
syscall
jc set_err
ret
.section .text._umtx_lock,"ax"
.globl _umtx_lock
_umtx_lock:
mov rax, 434
mov r10, rcx
syscall
jc set_err
ret
.section .text._umtx_unlock,"ax"
.globl _umtx_unlock
_umtx_unlock:
mov rax, 435
mov r10, rcx
syscall
jc set_err
ret
.section .text.jail_attach,"ax"
.globl jail_attach
jail_attach:
mov rax, 436
mov r10, rcx
syscall
jc set_err
ret
.section .text.extattr_list_fd,"ax"
.globl extattr_list_fd
extattr_list_fd:
mov rax, 437
mov r10, rcx
syscall
jc set_err
ret
.section .text.extattr_list_file,"ax"
.globl extattr_list_file
extattr_list_file:
mov rax, 438
mov r10, rcx
syscall
jc set_err
ret
.section .text.extattr_list_link,"ax"
.globl extattr_list_link
extattr_list_link:
mov rax, 439
mov r10, rcx
syscall
jc set_err
ret
.section .text.thr_suspend,"ax"
.globl thr_suspend
thr_suspend:
mov rax, 442
mov r10, rcx
syscall
jc set_err
ret
.section .text.thr_wake,"ax"
.globl thr_wake
thr_wake:
mov rax, 443
mov r10, rcx
syscall
jc set_err
ret
.section .text.kldunloadf,"ax"
.globl kldunloadf
kldunloadf:
mov rax, 444
mov r10, rcx
syscall
jc set_err
ret
.section .text.audit,"ax"
.globl audit
audit:
mov rax, 445
mov r10, rcx
syscall
jc set_err
ret
.section .text.auditon,"ax"
.globl auditon
auditon:
mov rax, 446
mov r10, rcx
syscall
jc set_err
ret
.section .text.getauid,"ax"
.globl getauid
getauid:
mov rax, 447
mov r10, rcx
syscall
jc set_err
ret
.section .text.setauid,"ax"
.globl setauid
setauid:
mov rax, 448
mov r10, rcx
syscall
jc set_err
ret
.section .text.getaudit,"ax"
.globl getaudit
getaudit:
mov rax, 449
mov r10, rcx
syscall
jc set_err
ret
.section .text.setaudit,"ax"
.globl setaudit
setaudit:
mov rax, 450
mov r10, rcx
syscall
jc set_err
ret
.section .text.getaudit_addr,"ax"
.globl getaudit_addr
getaudit_addr:
mov rax, 451
mov r10, rcx
syscall
jc set_err
ret
.section .text.setaudit_addr,"ax"
.globl setaudit_addr
setaudit_addr:
mov rax, 452
mov r10, rcx
syscall
jc set_err
ret
.section .text.auditctl,"ax"
.globl auditctl
auditctl:
mov rax, 453
mov r10, rcx
syscall
jc set_err
ret
.section .text._umtx_op,"ax"
.globl _umtx_op
_umtx_op:
mov rax, 454
mov r10, rcx
syscall
jc set_err
ret
.section .text.thr_new,"ax"
.globl thr_new
thr_new:
mov rax, 455
mov r10, rcx
syscall
jc set_err
ret
.section .text.sigqueue,"ax"
.globl sigqueue
sigqueue:
mov rax, 456
mov r10, rcx
syscall
jc set_err
ret
.section .text.abort2,"ax"
.globl abort2
abort2:
mov rax, 463
mov r10, rcx
syscall
jc set_err
ret
.section .text.thr_set_name,"ax"
.globl thr_set_name
thr_set_name:
mov rax, 464
mov r10, rcx
syscall
jc set_err
ret
.section .text.rtprio_thread,"ax"
.globl rtprio_thread
rtprio_thread:
mov rax, 466
mov r10, rcx
syscall
jc set_err
ret
.section .text.sctp_peeloff,"ax"
.globl sctp_peeloff
sctp_peeloff:
mov rax, 471
mov r10, rcx
syscall
jc set_err
ret
.section .text.sctp_generic_sendmsg,"ax"
.globl sctp_generic_sendmsg
sctp_generic_sendmsg:
mov rax, 472
mov r10, rcx
syscall
jc set_err
ret
.section .text.sctp_generic_sendmsg_iov,"ax"
.globl sctp_generic_sendmsg_iov
sctp_generic_sendmsg_iov:
mov rax, 473
mov r10, rcx
syscall
jc set_err
ret
.section .text.sctp_generic_recvmsg,"ax"
.globl sctp_generic_recvmsg
sctp_generic_recvmsg:
mov rax, 474
mov r10, rcx
syscall
jc set_err
ret
.section .text.pread,"ax"
.globl pread
pread:
mov rax, 475
mov r10, rcx
syscall
jc set_err
ret
.section .text.pwrite,"ax"
.globl pwrite
pwrite:
mov rax, 476
mov r10, rcx
syscall
jc set_err
ret
.section .text.mmap,"ax"
.globl mmap
mmap:
mov rax, 477
mov r10, rcx
syscall
jc set_err
ret
.section .text.lseek,"ax"
.globl lseek
lseek:
mov rax, 478
mov r10, rcx
syscall
jc set_err
ret
.section .text.truncate,"ax"
.globl truncate
truncate:
mov rax, 479
mov r10, rcx
syscall
jc set_err
ret
.section .text.ftruncate,"ax"
.globl ftruncate
ftruncate:
mov rax, 480
mov r10, rcx
syscall
jc set_err
ret
.section .text.thr_kill2,"ax"
.globl thr_kill2
thr_kill2:
mov rax, 481
mov r10, rcx
syscall
jc set_err
ret
.section .text.shm_open,"ax"
.globl shm_open
shm_open:
mov rax, 482
mov r10, rcx
syscall
jc set_err
ret
.section .text.shm_unlink,"ax"
.globl shm_unlink
shm_unlink:
mov rax, 483
mov r10, rcx
syscall
jc set_err
ret
.section .text.cpuset,"ax"
.globl cpuset
cpuset:
mov rax, 484
mov r10, rcx
syscall
jc set_err
ret
.section .text.cpuset_setid,"ax"
.globl cpuset_setid
cpuset_setid:
mov rax, 485
mov r10, rcx
syscall
jc set_err
ret
.section .text.cpuset_getid,"ax"
.globl cpuset_getid
cpuset_getid:
mov rax, 486
mov r10, rcx
syscall
jc set_err
ret
.section .text.cpuset_getaffinity,"ax"
.globl cpuset_getaffinity
cpuset_getaffinity:
mov rax, 487
mov r10, rcx
syscall
jc set_err
ret
.section .text.cpuset_setaffinity,"ax"
.globl cpuset_setaffinity
cpuset_setaffinity:
mov rax, 488
mov r10, rcx
syscall
jc set_err
ret
.section .text.faccessat,"ax"
.globl faccessat
faccessat:
mov rax, 489
mov r10, rcx
syscall
jc set_err
ret
.section .text.fchmodat,"ax"
.globl fchmodat
fchmodat:
mov rax, 490
mov r10, rcx
syscall
jc set_err
ret
.section .text.fchownat,"ax"
.globl fchownat
fchownat:
mov rax, 491
mov r10, rcx
syscall
jc set_err
ret
.section .text.fexecve,"ax"
.globl fexecve
fexecve:
mov rax, 492
mov r10, rcx
syscall
jc set_err
ret
.section .text.fstatat,"ax"
.globl fstatat
fstatat:
mov rax, 493
mov r10, rcx
syscall
jc set_err
ret
.section .text.futimesat,"ax"
.globl futimesat
futimesat:
mov rax, 494
mov r10, rcx
syscall
jc set_err
ret
.section .text.linkat,"ax"
.globl linkat
linkat:
mov rax, 495
mov r10, rcx
syscall
jc set_err
ret
.section .text.mkdirat,"ax"
.globl mkdirat
mkdirat:
mov rax, 496
mov r10, rcx
syscall
jc set_err
ret
.section .text.mkfifoat,"ax"
.globl mkfifoat
mkfifoat:
mov rax, 497
mov r10, rcx
syscall
jc set_err
ret
.section .text.mknodat,"ax"
.globl mknodat
mknodat:
mov rax, 498
mov r10, rcx
syscall
jc set_err
ret
.section .text.openat,"ax"
.globl openat
openat:
mov rax, 499
mov r10, rcx
syscall
jc set_err
ret
.section .text.readlinkat,"ax"
.globl readlinkat
readlinkat:
mov rax, 500
mov r10, rcx
syscall
jc set_err
ret
.section .text.renameat,"ax"
.globl renameat
renameat:
mov rax, 501
mov r10, rcx
syscall
jc set_err
ret
.section .text.symlinkat,"ax"
.globl symlinkat
symlinkat:
mov rax, 502
mov r10, rcx
syscall
jc set_err
ret
.section .text.unlinkat,"ax"
.globl unlinkat
unlinkat:
mov rax, 503
mov r10, rcx
syscall
jc set_err
ret
.section .text.posix_openpt,"ax"
.globl posix_openpt
posix_openpt:
mov rax, 504
mov r10, rcx
syscall
jc set_err
ret
.section .text.jail_get,"ax"
.globl jail_get
jail_get:
mov rax, 506
mov r10, rcx
syscall
jc set_err
ret
.section .text.jail_set,"ax"
.globl jail_set
jail_set:
mov rax, 507
mov r10, rcx
syscall
jc set_err
ret
.section .text.jail_remove,"ax"
.globl jail_remove
jail_remove:
mov rax, 508
mov r10, rcx
syscall
jc set_err
ret
.section .text.closefrom,"ax"
.globl closefrom
closefrom:
mov rax, 509
mov r10, rcx
syscall
jc set_err
ret
.section .text.lpathconf,"ax"
.globl lpathconf
lpathconf:
mov rax, 513
mov r10, rcx
syscall
jc set_err
ret
.section .text.cap_new,"ax"
.globl cap_new
cap_new:
mov rax, 514
mov r10, rcx
syscall
jc set_err
ret
.section .text.cap_getrights,"ax"
.globl cap_getrights
cap_getrights:
mov rax, 515
mov r10, rcx
syscall
jc set_err
ret
.section .text.cap_enter,"ax"
.globl cap_enter
cap_enter:
mov rax, 516
mov r10, rcx
syscall
jc set_err
ret
.section .text.cap_getmode,"ax"
.globl cap_getmode
cap_getmode:
mov rax, 517
mov r10, rcx
syscall
jc set_err
ret
.section .text.pdfork,"ax"
.globl pdfork
pdfork:
mov rax, 518
mov r10, rcx
syscall
jc set_err
ret
.section .text.pdkill,"ax"
.globl pdkill
pdkill:
mov rax, 519
mov r10, rcx
syscall
jc set_err
ret
.section .text.pdgetpid,"ax"
.globl pdgetpid
pdgetpid:
mov rax, 520
mov r10, rcx
syscall
jc set_err
ret
.section .text.pselect,"ax"
.globl pselect
pselect:
mov rax, 522
mov r10, rcx
syscall
jc set_err
ret
.section .text.getloginclass,"ax"
.globl getloginclass
getloginclass:
mov rax, 523
mov r10, rcx
syscall
jc set_err
ret
.section .text.setloginclass,"ax"
.globl setloginclass
setloginclass:
mov rax, 524
mov r10, rcx
syscall
jc set_err
ret
.section .text.rctl_get_racct,"ax"
.globl rctl_get_racct
rctl_get_racct:
mov rax, 525
mov r10, rcx
syscall
jc set_err
ret
.section .text.rctl_get_rules,"ax"
.globl rctl_get_rules
rctl_get_rules:
mov rax, 526
mov r10, rcx
syscall
jc set_err
ret
.section .text.rctl_get_limits,"ax"
.globl rctl_get_limits
rctl_get_limits:
mov rax, 527
mov r10, rcx
syscall
jc set_err
ret
.section .text.rctl_add_rule,"ax"
.globl rctl_add_rule
rctl_add_rule:
mov rax, 528
mov r10, rcx
syscall
jc set_err
ret
.section .text.rctl_remove_rule,"ax"
.globl rctl_remove_rule
rctl_remove_rule:
mov rax, 529
mov r10, rcx
syscall
jc set_err
ret
.section .text.posix_fallocate,"ax"
.globl posix_fallocate
posix_fallocate:
mov rax, 530
mov r10, rcx
syscall
jc set_err
ret
.section .text.posix_fadvise,"ax"
.globl posix_fadvise
posix_fadvise:
mov rax, 531
mov r10, rcx
syscall
jc set_err
ret
.section .text.regmgr_call,"ax"
.globl regmgr_call
regmgr_call:
mov rax, 532
mov r10, rcx
syscall
jc set_err
ret
.section .text.jitshm_create,"ax"
.globl jitshm_create
jitshm_create:
mov rax, 533
mov r10, rcx
syscall
jc set_err
ret
.section .text.jitshm_alias,"ax"
.globl jitshm_alias
jitshm_alias:
mov rax, 534
mov r10, rcx
syscall
jc set_err
ret
.section .text.dl_get_list,"ax"
.globl dl_get_list
dl_get_list:
mov rax, 535
mov r10, rcx
syscall
jc set_err
ret
.section .text.dl_get_info,"ax"
.globl dl_get_info
dl_get_info:
mov rax, 536
mov r10, rcx
syscall
jc set_err
ret
.section .text.dl_notify_event,"ax"
.globl dl_notify_event
dl_notify_event:
mov rax, 537
mov r10, rcx
syscall
jc set_err
ret
.section .text.evf_create,"ax"
.globl evf_create
evf_create:
mov rax, 538
mov r10, rcx
syscall
jc set_err
ret
.section .text.evf_delete,"ax"
.globl evf_delete
evf_delete:
mov rax, 539
mov r10, rcx
syscall
jc set_err
ret
.section .text.evf_open,"ax"
.globl evf_open
evf_open:
mov rax, 540
mov r10, rcx
syscall
jc set_err
ret
.section .text.evf_close,"ax"
.globl evf_close
evf_close:
mov rax, 541
mov r10, rcx
syscall
jc set_err
ret
.section .text.evf_wait,"ax"
.globl evf_wait
evf_wait:
mov rax, 542
mov r10, rcx
syscall
jc set_err
ret
.section .text.evf_trywait,"ax"
.globl evf_trywait
evf_trywait:
mov rax, 543
mov r10, rcx
syscall
jc set_err
ret
.section .text.evf_set,"ax"
.globl evf_set
evf_set:
mov rax, 544
mov r10, rcx
syscall
jc set_err
ret
.section .text.evf_clear,"ax"
.globl evf_clear
evf_clear:
mov rax, 545
mov r10, rcx
syscall
jc set_err
ret
.section .text.evf_cancel,"ax"
.globl evf_cancel
evf_cancel:
mov rax, 546
mov r10, rcx
syscall
jc set_err
ret
.section .text.query_memory_protection,"ax"
.globl query_memory_protection
query_memory_protection:
mov rax, 547
mov r10, rcx
syscall
jc set_err
ret
.section .text.batch_map,"ax"
.globl batch_map
batch_map:
mov rax, 548
mov r10, rcx
syscall
jc set_err
ret
.section .text.osem_create,"ax"
.globl osem_create
osem_create:
mov rax, 549
mov r10, rcx
syscall
jc set_err
ret
.section .text.osem_delete,"ax"
.globl osem_delete
osem_delete:
mov rax, 550
mov r10, rcx
syscall
jc set_err
ret
.section .text.osem_open,"ax"
.globl osem_open
osem_open:
mov rax, 551
mov r10, rcx
syscall
jc set_err
ret
.section .text.osem_close,"ax"
.globl osem_close
osem_close:
mov rax, 552
mov r10, rcx
syscall
jc set_err
ret
.section .text.osem_wait,"ax"
.globl osem_wait
osem_wait:
mov rax, 553
mov r10, rcx
syscall
jc set_err
ret
.section .text.osem_trywait,"ax"
.globl osem_trywait
osem_trywait:
mov rax, 554
mov r10, rcx
syscall
jc set_err
ret
.section .text.osem_post,"ax"
.globl osem_post
osem_post:
mov rax, 555
mov r10, rcx
syscall
jc set_err
ret
.section .text.osem_cancel,"ax"
.globl osem_cancel
osem_cancel:
mov rax, 556
mov r10, rcx
syscall
jc set_err
ret
.section .text.namedobj_create,"ax"
.globl namedobj_create
namedobj_create:
mov rax, 557
mov r10, rcx
syscall
jc set_err
ret
.section .text.namedobj_delete,"ax"
.globl namedobj_delete
namedobj_delete:
mov rax, 558
mov r10, rcx
syscall
jc set_err
ret
.section .text.set_vm_container,"ax"
.globl set_vm_container
set_vm_container:
mov rax, 559
mov r10, rcx
syscall
jc set_err
ret
.section .text.debug_init,"ax"
.globl debug_init
debug_init:
mov rax, 560
mov r10, rcx
syscall
jc set_err
ret
.section .text.suspend_process,"ax"
.globl suspend_process
suspend_process:
mov rax, 561
mov r10, rcx
syscall
jc set_err
ret
.section .text.resume_process,"ax"
.globl resume_process
resume_process:
mov rax, 562
mov r10, rcx
syscall
jc set_err
ret
.section .text.opmc_enable,"ax"
.globl opmc_enable
opmc_enable:
mov rax, 563
mov r10, rcx
syscall
jc set_err
ret
.section .text.opmc_disable,"ax"
.globl opmc_disable
opmc_disable:
mov rax, 564
mov r10, rcx
syscall
jc set_err
ret
.section .text.opmc_set_ctl,"ax"
.globl opmc_set_ctl
opmc_set_ctl:
mov rax, 565
mov r10, rcx
syscall
jc set_err
ret
.section .text.opmc_set_ctr,"ax"
.globl opmc_set_ctr
opmc_set_ctr:
mov rax, 566
mov r10, rcx
syscall
jc set_err
ret
.section .text.opmc_get_ctr,"ax"
.globl opmc_get_ctr
opmc_get_ctr:
mov rax, 567
mov r10, rcx
syscall
jc set_err
ret
.section .text.budget_create,"ax"
.globl budget_create
budget_create:
mov rax, 568
mov r10, rcx
syscall
jc set_err
ret
.section .text.budget_delete,"ax"
.globl budget_delete
budget_delete:
mov rax, 569
mov r10, rcx
syscall
jc set_err
ret
.section .text.budget_get,"ax"
.globl budget_get
budget_get:
mov rax, 570
mov r10, rcx
syscall
jc set_err
ret
.section .text.budget_set,"ax"
.globl budget_set
budget_set:
mov rax, 571
mov r10, rcx
syscall
jc set_err
ret
.section .text.virtual_query,"ax"
.globl virtual_query
virtual_query:
mov rax, 572
mov r10, rcx
syscall
jc set_err
ret
.section .text.mdbg_call,"ax"
.globl mdbg_call
mdbg_call:
mov rax, 573
mov r10, rcx
syscall
jc set_err
ret
.section .text.sblock_create,"ax"
.globl sblock_create
sblock_create:
mov rax, 574
mov r10, rcx
syscall
jc set_err
ret
.section .text.sblock_delete,"ax"
.globl sblock_delete
sblock_delete:
mov rax, 575
mov r10, rcx
syscall
jc set_err
ret
.section .text.sblock_enter,"ax"
.globl sblock_enter
sblock_enter:
mov rax, 576
mov r10, rcx
syscall
jc set_err
ret
.section .text.sblock_exit,"ax"
.globl sblock_exit
sblock_exit:
mov rax, 577
mov r10, rcx
syscall
jc set_err
ret
.section .text.sblock_xenter,"ax"
.globl sblock_xenter
sblock_xenter:
mov rax, 578
mov r10, rcx
syscall
jc set_err
ret
.section .text.sblock_xexit,"ax"
.globl sblock_xexit
sblock_xexit:
mov rax, 579
mov r10, rcx
syscall
jc set_err
ret
.section .text.eport_create,"ax"
.globl eport_create
eport_create:
mov rax, 580
mov r10, rcx
syscall
jc set_err
ret
.section .text.eport_delete,"ax"
.globl eport_delete
eport_delete:
mov rax, 581
mov r10, rcx
syscall
jc set_err
ret
.section .text.eport_trigger,"ax"
.globl eport_trigger
eport_trigger:
mov rax, 582
mov r10, rcx
syscall
jc set_err
ret
.section .text.eport_open,"ax"
.globl eport_open
eport_open:
mov rax, 583
mov r10, rcx
syscall
jc set_err
ret
.section .text.eport_close,"ax"
.globl eport_close
eport_close:
mov rax, 584
mov r10, rcx
syscall
jc set_err
ret
.section .text.is_in_sandbox,"ax"
.globl is_in_sandbox
is_in_sandbox:
mov rax, 585
mov r10, rcx
syscall
jc set_err
ret
.section .text.dmem_container,"ax"
.globl dmem_container
dmem_container:
mov rax, 586
mov r10, rcx
syscall
jc set_err
ret
.section .text.get_authinfo,"ax"
.globl get_authinfo
get_authinfo:
mov rax, 587
mov r10, rcx
syscall
jc set_err
ret
.section .text.mname,"ax"
.globl mname
mname:
mov rax, 588
mov r10, rcx
syscall
jc set_err
ret
.section .text.dynlib_dlopen,"ax"
.globl dynlib_dlopen
dynlib_dlopen:
mov rax, 589
mov r10, rcx
syscall
jc set_err
ret
.section .text.dynlib_dlclose,"ax"
.globl dynlib_dlclose
dynlib_dlclose:
mov rax, 590
mov r10, rcx
syscall
jc set_err
ret
.section .text.dynlib_dlsym,"ax"
.globl dynlib_dlsym
dynlib_dlsym:
mov rax, 591
mov r10, rcx
syscall
jc set_err
ret
.section .text.dynlib_get_list,"ax"
.globl dynlib_get_list
dynlib_get_list:
mov rax, 592
mov r10, rcx
syscall
jc set_err
ret
.section .text.dynlib_get_info,"ax"
.globl dynlib_get_info
dynlib_get_info:
mov rax, 593
mov r10, rcx
syscall
jc set_err
ret
.section .text.dynlib_load_prx,"ax"
.globl dynlib_load_prx
dynlib_load_prx:
mov rax, 594
mov r10, rcx
syscall
jc set_err
ret
.section .text.dynlib_unload_prx,"ax"
.globl dynlib_unload_prx
dynlib_unload_prx:
mov rax, 595
mov r10, rcx
syscall
jc set_err
ret
.section .text.dynlib_do_copy_relocations,"ax"
.globl dynlib_do_copy_relocations
dynlib_do_copy_relocations:
mov rax, 596
mov r10, rcx
syscall
jc set_err
ret
.section .text.dynlib_prepare_dlclose,"ax"
.globl dynlib_prepare_dlclose
dynlib_prepare_dlclose:
mov rax, 597
mov r10, rcx
syscall
jc set_err
ret
.section .text.dynlib_get_proc_param,"ax"
.globl dynlib_get_proc_param
dynlib_get_proc_param:
mov rax, 598
mov r10, rcx
syscall
jc set_err
ret
.section .text.dynlib_process_needed_and_relocate,"ax"
.globl dynlib_process_needed_and_relocate
dynlib_process_needed_and_relocate:
mov rax, 599
mov r10, rcx
syscall
jc set_err
ret
.section .text.sandbox_path,"ax"
.globl sandbox_path
sandbox_path:
mov rax, 600
mov r10, rcx
syscall
jc set_err
ret
.section .text.mdbg_service,"ax"
.globl mdbg_service
mdbg_service:
mov rax, 601
mov r10, rcx
syscall
jc set_err
ret
.section .text.randomized_path,"ax"
.globl randomized_path
randomized_path:
mov rax, 602
mov r10, rcx
syscall
jc set_err
ret
.section .text.rdup,"ax"
.globl rdup
rdup:
mov rax, 603
mov r10, rcx
syscall
jc set_err
ret
.section .text.dl_get_metadata,"ax"
.globl dl_get_metadata
dl_get_metadata:
mov rax, 604
mov r10, rcx
syscall
jc set_err
ret
.section .text.workaround8849,"ax"
.globl workaround8849
workaround8849:
mov rax, 605
mov r10, rcx
syscall
jc set_err
ret
.section .text.is_development_mode,"ax"
.globl is_development_mode
is_development_mode:
mov rax, 606
mov r10, rcx
syscall
jc set_err
ret
.section .text.get_self_auth_info,"ax"
.globl get_self_auth_info
get_self_auth_info:
mov rax, 607
mov r10, rcx
syscall
jc set_err
ret
.section .text.dynlib_get_info_ex,"ax"
.globl dynlib_get_info_ex
dynlib_get_info_ex:
mov rax, 608
mov r10, rcx
syscall
jc set_err
ret
.section .text.budget_getid,"ax"
.globl budget_getid
budget_getid:
mov rax, 609
mov r10, rcx
syscall
jc set_err
ret
.section .text.budget_get_ptype,"ax"
.globl budget_get_ptype
budget_get_ptype:
mov rax, 610
mov r10, rcx
syscall
jc set_err
ret
.section .text.get_paging_stats_of_all_threads,"ax"
.globl get_paging_stats_of_all_threads
get_paging_stats_of_all_threads:
mov rax, 611
mov r10, rcx
syscall
jc set_err
ret
.section .text.get_proc_type_info,"ax"
.globl get_proc_type_info
get_proc_type_info:
mov rax, 612
mov r10, rcx
syscall
jc set_err
ret
.section .text.get_resident_count,"ax"
.globl get_resident_count
get_resident_count:
mov rax, 613
mov r10, rcx
syscall
jc set_err
ret
.section .text.prepare_to_suspend_process,"ax"
.globl prepare_to_suspend_process
prepare_to_suspend_process:
mov rax, 614
mov r10, rcx
syscall
jc set_err
ret
.section .text.get_resident_fmem_count,"ax"
.globl get_resident_fmem_count
get_resident_fmem_count:
mov rax, 615
mov r10, rcx
syscall
jc set_err
ret
.section .text.thr_get_name,"ax"
.globl thr_get_name
thr_get_name:
mov rax, 616
mov r10, rcx
syscall
jc set_err
ret
.section .text.set_gpo,"ax"
.globl set_gpo
set_gpo:
mov rax, 617
mov r10, rcx
syscall
jc set_err
ret
.section .text.get_paging_stats_of_all_objects,"ax"
.globl get_paging_stats_of_all_objects
get_paging_stats_of_all_objects:
mov rax, 618
mov r10, rcx
syscall
jc set_err
ret
.section .text.test_debug_rwmem,"ax"
.globl test_debug_rwmem
test_debug_rwmem:
mov rax, 619
mov r10, rcx
syscall
jc set_err
ret
.section .text.free_stack,"ax"
.globl free_stack
free_stack:
mov rax, 620
mov r10, rcx
syscall
jc set_err
ret
.section .text.suspend_system,"ax"
.globl suspend_system
suspend_system:
mov rax, 621
mov r10, rcx
syscall
jc set_err
ret
.section .text.ipmimgr_call,"ax"
.globl ipmimgr_call
ipmimgr_call:
mov rax, 622
mov r10, rcx
syscall
jc set_err
ret
.section .text.get_gpo,"ax"
.globl get_gpo
get_gpo:
mov rax, 623
mov r10, rcx
syscall
jc set_err
ret
.section .text.get_vm_map_timestamp,"ax"
.globl get_vm_map_timestamp
get_vm_map_timestamp:
mov rax, 624
mov r10, rcx
syscall
jc set_err
ret
.section .text.opmc_set_hw,"ax"
.globl opmc_set_hw
opmc_set_hw:
mov rax, 625
mov r10, rcx
syscall
jc set_err
ret
.section .text.opmc_get_hw,"ax"
.globl opmc_get_hw
opmc_get_hw:
mov rax, 626
mov r10, rcx
syscall
jc set_err
ret
.section .text.get_cpu_usage_all,"ax"
.globl get_cpu_usage_all
get_cpu_usage_all:
mov rax, 627
mov r10, rcx
syscall
jc set_err
ret
.section .text.mmap_dmem,"ax"
.globl mmap_dmem
mmap_dmem:
mov rax, 628
mov r10, rcx
syscall
jc set_err
ret
.section .text.physhm_open,"ax"
.globl physhm_open
physhm_open:
mov rax, 629
mov r10, rcx
syscall
jc set_err
ret
.section .text.physhm_unlink,"ax"
.globl physhm_unlink
physhm_unlink:
mov rax, 630
mov r10, rcx
syscall
jc set_err
ret
.section .text.resume_internal_hdd,"ax"
.globl resume_internal_hdd
resume_internal_hdd:
mov rax, 631
mov r10, rcx
syscall
jc set_err
ret
.section .text.thr_suspend_ucontext,"ax"
.globl thr_suspend_ucontext
thr_suspend_ucontext:
mov rax, 632
mov r10, rcx
syscall
jc set_err
ret
.section .text.thr_resume_ucontext,"ax"
.globl thr_resume_ucontext
thr_resume_ucontext:
mov rax, 633
mov r10, rcx
syscall
jc set_err
ret
.section .text.thr_get_ucontext,"ax"
.globl thr_get_ucontext
thr_get_ucontext:
mov rax, 634
mov r10, rcx
syscall
jc set_err
ret
.section .text.thr_set_ucontext,"ax"
.globl thr_set_ucontext
thr_set_ucontext:
mov rax, 635
mov r10, rcx
syscall
jc set_err
ret
.section .text.set_timezone_info,"ax"
.globl set_timezone_info
set_timezone_info:
mov rax, 636
mov r10, rcx
syscall
jc set_err
ret
.section .text.set_phys_fmem_limit,"ax"
.globl set_phys_fmem_limit
set_phys_fmem_limit:
mov rax, 637
mov r10, rcx
syscall
jc set_err
ret
.section .text.utc_to_localtime,"ax"
.globl utc_to_localtime
utc_to_localtime:
mov rax, 638
mov r10, rcx
syscall
jc set_err
ret
.section .text.localtime_to_utc,"ax"
.globl localtime_to_utc
localtime_to_utc:
mov rax, 639
mov r10, rcx
syscall
jc set_err
ret
.section .text.set_uevt,"ax"
.globl set_uevt
set_uevt:
mov rax, 640
mov r10, rcx
syscall
jc set_err
ret
.section .text.get_cpu_usage_proc,"ax"
.globl get_cpu_usage_proc
get_cpu_usage_proc:
mov rax, 641
mov r10, rcx
syscall
jc set_err
ret
.section .text.get_map_statistics,"ax"
.globl get_map_statistics
get_map_statistics:
mov rax, 642
mov r10, rcx
syscall
jc set_err
ret
.section .text.set_chicken_switches,"ax"
.globl set_chicken_switches
set_chicken_switches:
mov rax, 643
mov r10, rcx
syscall
jc set_err
ret
.section .text.extend_page_table_pool,"ax"
.globl extend_page_table_pool
extend_page_table_pool:
mov rax, 644
mov r10, rcx
syscall
jc set_err
ret
.section .text.extend_page_table_pool2,"ax"
.globl extend_page_table_pool2
extend_page_table_pool2:
mov rax, 645
mov r10, rcx
syscall
jc set_err
ret
.section .text.get_kernel_mem_statistics,"ax"
.globl get_kernel_mem_statistics
get_kernel_mem_statistics:
mov rax, 646
mov r10, rcx
syscall
jc set_err
ret
.section .text.get_sdk_compiled_version,"ax"
.globl get_sdk_compiled_version
get_sdk_compiled_version:
mov rax, 647
mov r10, rcx
syscall
jc set_err
ret
.section .text.app_state_change,"ax"
.globl app_state_change
app_state_change:
mov rax, 648
mov r10, rcx
syscall
jc set_err
ret
.section .text.dynlib_get_obj_member,"ax"
.globl dynlib_get_obj_member
dynlib_get_obj_member:
mov rax, 649
mov r10, rcx
syscall
jc set_err
ret
.section .text.budget_get_ptype_of_budget,"ax"
.globl budget_get_ptype_of_budget
budget_get_ptype_of_budget:
mov rax, 650
mov r10, rcx
syscall
jc set_err
ret
.section .text.prepare_to_resume_process,"ax"
.globl prepare_to_resume_process
prepare_to_resume_process:
mov rax, 651
mov r10, rcx
syscall
jc set_err
ret
.section .text.process_terminate,"ax"
.globl process_terminate
process_terminate:
mov rax, 652
mov r10, rcx
syscall
jc set_err
ret
.section .text.blockpool_open,"ax"
.globl blockpool_open
blockpool_open:
mov rax, 653
mov r10, rcx
syscall
jc set_err
ret
.section .text.blockpool_map,"ax"
.globl blockpool_map
blockpool_map:
mov rax, 654
mov r10, rcx
syscall
jc set_err
ret
.section .text.blockpool_unmap,"ax"
.globl blockpool_unmap
blockpool_unmap:
mov rax, 655
mov r10, rcx
syscall
jc set_err
ret
.section .text.dynlib_get_info_for_libdbg,"ax"
.globl dynlib_get_info_for_libdbg
dynlib_get_info_for_libdbg:
mov rax, 656
mov r10, rcx
syscall
jc set_err
ret
.section .text.blockpool_batch,"ax"
.globl blockpool_batch
blockpool_batch:
mov rax, 657
mov r10, rcx
syscall
jc set_err
ret
.section .text.fdatasync,"ax"
.globl fdatasync
fdatasync:
mov rax, 658
mov r10, rcx
syscall
jc set_err
ret
.section .text.dynlib_get_list2,"ax"
.globl dynlib_get_list2
dynlib_get_list2:
mov rax, 659
mov r10, rcx
syscall
jc set_err
ret
.section .text.dynlib_get_info2,"ax"
.globl dynlib_get_info2
dynlib_get_info2:
mov rax, 660
mov r10, rcx
syscall
jc set_err
ret
.section .text.aio_submit,"ax"
.globl aio_submit
aio_submit:
mov rax, 661
mov r10, rcx
syscall
jc set_err
ret
.section .text.aio_multi_delete,"ax"
.globl aio_multi_delete
aio_multi_delete:
mov rax, 662
mov r10, rcx
syscall
jc set_err
ret
.section .text.aio_multi_wait,"ax"
.globl aio_multi_wait
aio_multi_wait:
mov rax, 663
mov r10, rcx
syscall
jc set_err
ret
.section .text.aio_multi_poll,"ax"
.globl aio_multi_poll
aio_multi_poll:
mov rax, 664
mov r10, rcx
syscall
jc set_err
ret
.section .text.aio_get_data,"ax"
.globl aio_get_data
aio_get_data:
mov rax, 665
mov r10, rcx
syscall
jc set_err
ret
.section .text.aio_multi_cancel,"ax"
.globl aio_multi_cancel
aio_multi_cancel:
mov rax, 666
mov r10, rcx
syscall
jc set_err
ret
.section .text.get_bio_usage_all,"ax"
.globl get_bio_usage_all
get_bio_usage_all:
mov rax, 667
mov r10, rcx
syscall
jc set_err
ret
.section .text.aio_create,"ax"
.globl aio_create
aio_create:
mov rax, 668
mov r10, rcx
syscall
jc set_err
ret
.section .text.aio_submit_cmd,"ax"
.globl aio_submit_cmd
aio_submit_cmd:
mov rax, 669
mov r10, rcx
syscall
jc set_err
ret
.section .text.aio_init,"ax"
.globl aio_init
aio_init:
mov rax, 670
mov r10, rcx
syscall
jc set_err
ret
.section .text.get_page_table_stats,"ax"
.globl get_page_table_stats
get_page_table_stats:
mov rax, 671
mov r10, rcx
syscall
jc set_err
ret
.section .text.dynlib_get_list_for_libdbg,"ax"
.globl dynlib_get_list_for_libdbg
dynlib_get_list_for_libdbg:
mov rax, 672
mov r10, rcx
syscall
jc set_err
ret
.section .text.blockpool_move,"ax"
.globl blockpool_move
blockpool_move:
mov rax, 673
mov r10, rcx
syscall
jc set_err
ret
.section .text.virtual_query_all,"ax"
.globl virtual_query_all
virtual_query_all:
mov rax, 674
mov r10, rcx
syscall
jc set_err
ret
.section .text.reserve_2mb_page,"ax"
.globl reserve_2mb_page
reserve_2mb_page:
mov rax, 675
mov r10, rcx
syscall
jc set_err
ret
.section .text.cpumode_yield,"ax"
.globl cpumode_yield
cpumode_yield:
mov rax, 676
mov r10, rcx
syscall
jc set_err
ret
.section .text.get_phys_page_size,"ax"
.globl get_phys_page_size
get_phys_page_size:
mov rax, 677
mov r10, rcx
syscall
jc set_err
ret
.section .text.set_err,"ax"
set_err:
mov DWORD PTR [rip + errno], eax
xor rax, rax
dec rax
ret
.section .bss,"aw"
.globl errno
errno:
.zero 2
