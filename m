Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797887136;
	b=ti5JMeHdODaGcYAO+QNdJExSwfK1Zd5KCjezg4ycRgJaNq4c0UsfFTl8lVtwaSu30vLQ
	 1J4GqGrdvL0FwYDpQN3th4S8Dcl2ryqzQPTxGwJN04Ic8TWNgc5ObA0fwRlRzkpsZu/Yu
	 Acx9x3yCzjAnJy5HgBbpiyfNZgNtucRuF+SBkSlSWmdhvB9ORYC1JnQE8XY8Uw2k98LSv
	 Px4GjBekxEt0VRMRo7Z7Yg4npG88Dwt8H9sK2NTGz3kM816YAEaZAOVnh8z5/QM2W99he
	 zwa3w4O/EIdNc9CDVJtQOUdG2G+JgeVnPAaYgnHmHBAWcIXYeCGiR/IdE9FA4JGLSUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797887136;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=WAFCV7ow6siyNDlSlg4y+g1sHCPCM8NIoD6pGCw6kH8=;
	b=ksJ6SOWr4dFsWo+QIAGXo8QYGbgHGHY42Ox4fmL0+1VscRGskCqmgHRHYjLIg1Czm+YT
	 GXNuztad8UpBcbM5zCEcZtlRKJ4zmr3P9k6dJWfYgejLu7WPbhoUh/6VXu8nFEEpNwqzZ
	 Q1EPY+rPEN+fTdfR+fvKBa+4kJaHJVJLKeGaC28gOuvkNMMlfOXVqDDW+NJv68RiolFsp
	 f37I5CJLUE2YIDOZfq/BFhIcsPnzXo5wujr+ZT1wioHNXnLzsPBFjX4OqMBxy+bCy+UZe
	 6H1z6LzJ71pBcKJzIAURE/k+iS6UJVhUHzwScCKMVT3Q+NOHqIRIgKctRn1mzBlxeyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=vl4MH+pl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C39F606A31A;
	Mon, 21 Dec 2026 21:05:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=vl4MH+pl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2EB741F000D9;
	Mon, 21 Dec 2026 21:05:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797887135;
	bh=WAFCV7ow6siyNDlSlg4y+g1sHCPCM8NIoD6pGCw6kH8=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=vl4MH+plqYUeCxbMsOdCKAFwfOrc/olzi1IwEoYp2sMfEuQltei/ci4APBYVJCLKj
	 AN6Ov5nCE0/Gzy/j+o0NlBZcZ1CegeN6yj9wfArSvcWue5Z6z9NQb8omrFbyygEDZP
	 RDVace5KaF2k4Jy8YwAZWf3YzoRAsq1vbnQwnuoY=
Date: Mon, 21 Dec 2026 13:05:34 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Julian Sun <sunjunchao@bytedance.com>
Cc: David Hildenbrand <david@kernel.org>, Tejun Heo <tj@kernel.org>, Jan
 Kara <jack@suse.cz>, Jens Axboe <axboe@kernel.dk>, Johannes Weiner
 <hannes@cmpxchg.org>, Shakeel Butt <shakeel.butt@linux.dev>,
 "Liam R . Howlett" <liam@infradead.org>, Vlastimil Babka
 <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko
 <mhocko@suse.com>, linux-mm@kvack.org, linux-fsdevel@vger.kernel.org,
 cgroups@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] backing-dev: convert cgwb_release_mutex to
 rw_semaphore
Message-Id: <20261221130534.5d259c40dee0122287bbc72f@linux-foundation.org>
In-Reply-To: <e413d2fe-61e9-4a97-a215-03104b05f3c9@bytedance.com>
References: <20261220114842.3175722-1-sunjunchao@bytedance.com>
	<20261220214435.0564bd1652dcc1aeb64eb2c8@linux-foundation.org>
	<e413d2fe-61e9-4a97-a215-03104b05f3c9@bytedance.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 21 Dec 2026 14:12:27 +0800 Julian Sun <sunjunchao@bytedance.com> wrote:

> On 12/21/26 1:44 PM, Andrew Morton wrote:
> > On Sun, 20 Dec 2026 19:48:42 +0800 Julian Sun <sunjunchao@bytedance.com> wrote:
> > 
> >> Commit 3ee7e8697d58 ("bdi: Fix another oops in wb_workfn()") introduced
> >> bdi->cgwb_release_mutex to synchronize cgwb_bdi_unregister() with
> >> concurrent cgwb_release_workfn() executions.
> >>
> >> Because cgwb_release_wq is a WQ_PERCPU workqueue (max_active = 1 per
> >> CPU), multiple cgwb_release_workfn() workers for distinct dying cgroup
> >> writeback structures on the same bdi can execute concurrently across
> >> CPUs.  Using a mutex serializes all of them: if one worker stalls in
> >> wb_shutdown() -> flush_delayed_work(&wb->dwork), all other
> >> cgwb_release_workfn() workers on that bdi block behind it, delaying
> >> memcg/blkcg teardown across the host.  We have observed this in
> >> production, with multiple cgwb_release_workfn() workers blocked in
> >> D state waiting on cgwb_release_mutex behind a stalled wb_shutdown().
> >>
> >> All operations performed by cgwb_release_workfn() under the lock act on
> >> per-wb state or are already synchronized internally (wb->work_lock is
> >> per-wb, cgwb_remove_from_bdi_list() acquires cgwb_lock, and css_put()
> >> and blkcg_unpin_online() are atomic).  Only cgwb_bdi_unregister() needs
> >> exclusive synchronization against in-flight cgwb_release_workfn()
> >> workers.
> > 
> > Looks like a decent change just for more-concurrency reasons, but what
> > is causing workers to get stuck like this?
> 
> Inside cgwb_release_workfn(), wb_shutdown(wb) calls 
> flush_delayed_work(&wb->dwork), waiting for any in-flight wb_workfn()
> on that dying cgroup to finish.  On multi-tenant hosts, a single dying
> cgroup can stall in wb_workfn() for minutes (e.g. draining a large dirty
> backlog under tight blk-throttle/iocost limits or slow/degraded storage).
> 

I have a reliable repro for this stall.

tl;dr: your diagnosis is close but not fully accurate.  This patch
doesn't help.  This problem and your colleague Jia's
(https://lore.kernel.org/20261221144045.20429-1-zhujia.zj@bytedance.com)
have almost the same root cause.  A workaround is to increase
/sys/devices/virtual/workqueue/writeback/max_active.

- The stall is not a cgroup draining a large dirty backlog:
  cgwb_release_workfn() runs only after the last reference to the
  struct bdi_writeback is dropped, every attached inode holds one, so
  there is nothing left to write.  The release waits because its final
  wb_workfn() run, requested by wb_shutdown(), cannot start: all
  max_active work items of the workqueue bdi_wq are other cgroups'
  wb_workfn() instances asleep in blk_mq_get_tag().

- The stall lasts until IO completion lets one of the sleeping
  wb_workfn() callers free up a bdi_wq slot.

- This rw_semaphore patch does not shorten the stall.  It moves the
  wait from bdi->cgwb_release_mutex into wb_shutdown().

- Your stall and Jia's have the same root cause: code waits for a
  wb_workfn() run and the device makes it slow.  They differ in where
  the waiter is queued.


A way to attack this might be to prevent exiting cgroups from getting
stuck waiting for a bdi_wq slot when possible.  The common case is for
this path to finally obtain that slot then to do nothing useful with it
- there's no dirty memory, no writeback is in flight, wb->work_list is
empty.

This won't help Jia's stall - there a waiter sits on one wb's
work_list, not on a bdi_wq slot.  Fixing this looks...  more involved.



So I dunno.  Maintainers call, but my vote is "do nothing".  I don't
many people are hitting this and you can work around it by increasing
max_active.  Mainline defaults max_active to 1024 and your 5.15 kernel
defaults to 256 so maybe the mainline default is enough.


How to reproduce the cgwb_release_workfn() stall:

- Kernel with CONFIG_CGROUP_WRITEBACK and CONFIG_BLK_CGROUP.  ext4 on
  a device-mapper device whose I/O can be stopped with "dmsetup
  suspend" and restarted with "dmsetup resume".

- Lower /sys/devices/virtual/workqueue/writeback/max_active to 16, so
  that few cgroups are needed.

- Create max_active + 8 cgroups, with one dirty writer in each, then
  run "dmsetup suspend".  The writers' wb_workfn() instances now sleep
  in blk_mq_get_tag() and fill every slot of bdi_wq.

- rmdir more cgroups that have an inode attached, so that each has a
  struct bdi_writeback to release.  Time their cgwb_release_workfn()
  calls.

- The releases stall until "dmsetup resume", then all finish within
  4 to 8 milliseconds.  With two fewer sleeping writers than
  max_active, they finish at once.

- /proc/PID/stack of the release workers: the first is in
  __flush_work() called from wb_shutdown(), the others are in
  __mutex_lock().  show_all_workqueues() shows the "writeback"
  workqueue with "inactive: wb_workfn".


A script which does this:

#!/bin/bash
# cgwb-release-stall-repro.sh - cgroup writeback release stall
#
# Removing a cgroup that wrote to a block device makes the kernel run
# cgwb_release_workfn(), which calls wb_shutdown() and waits for one last
# wb_workfn() run on the "writeback" workqueue (bdi_wq).  If all max_active
# slots of that workqueue hold wb_workfn() instances asleep in
# blk_mq_get_tag() (the device does not complete I/O), the release waits
# until the device moves; later releases of the bdi wait on
# bdi->cgwb_release_mutex.  The script stops a dm-delay device, fills the
# workqueue, removes cgroups and times the releases; a control pass keeps
# two slots free.  Needs root, cgroup v2 (io, memory), tracefs,
# CONFIG_CGROUP_WRITEBACK, dm-delay, loop, mkfs.ext4.  Use a throwaway VM.
# Usage: cgwb-release-stall-repro.sh [-m SLOTS] [-k EXTRA] [-t SECONDS]
#   [-r RELEASES] [-n]  defaults 16, 8, 20, 8; -n never stops the device
# Runtime about two minutes.  max_active is restored on exit.

M=16 K=8 T=20 R=8 NOSTOP=0
while getopts "m:k:t:r:nh" o; do
	case $o in
	m) M=$OPTARG ;; k) K=$OPTARG ;; t) T=$OPTARG ;; r) R=$OPTARG ;;
	n) NOSTOP=1 ;; *) sed -n '2,16p' "$0"; exit 2 ;;
	esac
done
D=4	# requests the stopped device holds; those writers return at once
WQ=/sys/devices/virtual/workqueue/writeback
CG=/sys/fs/cgroup/repro
MNT=/mnt/repro
say() { echo "[$(date +%T)] $*"; }
die() { echo "ERROR: $*" >&2; exit 1; }
now() { date +%s.%N; }
sec() { awk -v a="$1" -v b="$2" 'BEGIN{printf "%.3f", b-a}'; }

# ---- 1. checks
say "1. checking requirements"
[ "$(id -u)" = 0 ] || die "run as root"
[ "$(stat -fc %T /sys/fs/cgroup)" = cgroup2fs ] || die "cgroup v2 is not mounted on /sys/fs/cgroup"
for c in memory io; do
	grep -qw $c /sys/fs/cgroup/cgroup.controllers || die "cgroup controller $c missing"
done
for c in dmsetup mkfs.ext4 losetup taskset; do
	command -v $c >/dev/null || die "$c not found"
done
[ -d $WQ ] || die "$WQ missing: kernel too old for the writeback workqueue sysfs"
modprobe loop 2>/dev/null; modprobe dm-delay 2>/dev/null
dmsetup targets | grep -qw delay || die "dm-delay target not available"
[ -d /sys/kernel/tracing/events ] ||
	mount -t tracefs none /sys/kernel/tracing 2>/dev/null
TR=/sys/kernel/tracing
[ -w $TR/trace_marker ] || die "tracefs not available"
cfg=unknown
if [ -r /proc/config.gz ]; then
	cfg=$(zcat /proc/config.gz | grep '^CONFIG_CGROUP_WRITEBACK=' || echo "not set")
fi
say "   CONFIG_CGROUP_WRITEBACK: $cfg"
case "$cfg" in "not set") die "CONFIG_CGROUP_WRITEBACK is not enabled" ;; esac
nodes=$(ls -d /sys/devices/system/node/node[0-9]* 2>/dev/null | wc -l)
[ "$nodes" -le 1 ] || say "   note: $nodes NUMA nodes; max_active may be split per node"
BACK=/var/tmp
[ "$(stat -fc %T /dev/shm 2>/dev/null)" = tmpfs ] && BACK=/dev/shm
say "   backing file directory: $BACK"
say "   kernel: $(uname -r)"

# ---- saved state, restored by cleanup
old_max=$(cat $WQ/max_active)
old_scope=$(cat $WQ/affinity_scope 2>/dev/null)
old_wb=$(cat /proc/sys/vm/dirty_writeback_centisecs)
old_db=$(cat /proc/sys/vm/dirty_bytes)
old_bb=$(cat /proc/sys/vm/dirty_background_bytes)
old_dr=$(cat /proc/sys/vm/dirty_ratio)
old_br=$(cat /proc/sys/vm/dirty_background_ratio)
GATE=0 LOOP1= LOOP0= SYNCPID= MADE_FS=0 NF=0
cleanup() {
	trap - EXIT INT TERM
	say "8. cleanup"
	[ $GATE = 1 ] && dmsetup resume repro_gate 2>/dev/null
	[ -n "$SYNCPID" ] && kill $SYNCPID 2>/dev/null
	for i in $(seq 1 20); do
		[ -z "$(grep -ls blk_mq_get_tag /proc/[0-9]*/stack 2>/dev/null)" ] && break
		sleep 1
	done
	for d in $CG/*/; do rmdir "$d" 2>/dev/null; done
	[ $MADE_FS = 1 ] && umount $MNT 2>/dev/null
	rmdir $MNT 2>/dev/null
	[ -n "$LOOP0" ] && losetup -d $LOOP0 2>/dev/null
	dmsetup remove --retry repro_gate 2>/dev/null
	[ -n "$LOOP1" ] && losetup -d $LOOP1 2>/dev/null
	rm -f $BACK/repro-gate.img
	rmdir $CG 2>/dev/null
	echo $old_wb > /proc/sys/vm/dirty_writeback_centisecs
	if [ "$old_db" != 0 ]; then echo $old_db > /proc/sys/vm/dirty_bytes
	else echo $old_dr > /proc/sys/vm/dirty_ratio; fi
	if [ "$old_bb" != 0 ]; then
		echo $old_bb > /proc/sys/vm/dirty_background_bytes
	else echo $old_br > /proc/sys/vm/dirty_background_ratio; fi
	[ -n "$TR" ] && echo 0 > $TR/events/workqueue/workqueue_execute_end/enable
	[ -n "$old_scope" ] && echo "$old_scope" | sed 's/ .*//' > $WQ/affinity_scope 2>/dev/null
	echo $old_max > $WQ/max_active
	say "   restored max_active=$old_max"
}
trap cleanup EXIT INT TERM

# ---- 2. workqueue
say "2. writeback workqueue max_active $old_max -> $M, affinity_scope -> system"
[ -w $WQ/affinity_scope ] && echo system > $WQ/affinity_scope
echo $M > $WQ/max_active || die "cannot set max_active"
echo 1073741824 > /proc/sys/vm/dirty_background_bytes
echo 2147483648 > /proc/sys/vm/dirty_bytes

# ---- 3. device, filesystem, cgroups
say "3. building the stoppable device: file in $BACK -> loop -> dm-delay -> loop (direct I/O) -> ext4"
truncate -s 512M $BACK/repro-gate.img
LOOP1=$(losetup -f --show $BACK/repro-gate.img) || die "losetup"
echo "0 1048576 delay $LOOP1 0 0" | dmsetup create repro_gate || die "dmsetup create"
LOOP0=$(losetup -f --show --direct-io=on /dev/mapper/repro_gate) || die "losetup direct-io"
b=${LOOP0#/dev/}
echo none > /sys/block/$b/queue/scheduler 2>/dev/null
echo $D > /sys/block/$b/queue/nr_requests
echo 0 > /sys/block/$b/queue/wbt_lat_usec 2>/dev/null
echo 4 > /sys/block/$b/queue/max_sectors_kb
mkfs.ext4 -q -F -O ^has_journal -E lazy_itable_init=0,lazy_journal_init=0,nodiscard $LOOP0 || die mkfs
mkdir -p $MNT; mount -o lazytime,noatime $LOOP0 $MNT || die mount; MADE_FS=1
say "   $LOOP0 nr_requests=$(cat /sys/block/$b/queue/nr_requests) scheduler=$(cat /sys/block/$b/queue/scheduler)"
echo "+io +memory" > /sys/fs/cgroup/cgroup.subtree_control 2>/dev/null
mkdir -p $CG; echo "+io +memory" > $CG/cgroup.subtree_control || die "cgroup controllers"
NF=$((M + D + K))
say "   creating $NF writer cgroups, one preallocated 4 KiB file each"
for i in $(seq 1 $NF); do
	mkdir $CG/w$i
	( echo $BASHPID > $CG/w$i/cgroup.procs
	  dd if=/dev/zero of=$MNT/w$i bs=4k count=1 conv=fsync status=none ) &
	[ $((i % 32)) = 0 ] && wait
done; wait; sync

# Finished releases are counted from the workqueue_execute_end trace event
# of cgwb_release_workfn; markers share its monotonic clock.
mark() { echo "$1" > $TR/trace_marker; }
blocked() { grep -ls blk_mq_get_tag /proc/[0-9]*/stack 2>/dev/null | wc -l; }
relstacks() { grep -ls cgwb_release_workfn /proc/[0-9]*/stack 2>/dev/null; }
# prints: releases done since "rmdir", of those done before "resume",
# seconds rmdir -> last release, seconds resume -> last release
relinfo() {
	awk '$5=="tracing_mark_write:" {m[$6]=$4+0}
	$5=="workqueue_execute_end:" && $NF=="cgwb_release_workfn" {e[++n]=$4+0}
	END {r=m["rmdir"]; s=m["resume"]; c=0; b=0; l=0
	for (i=1; i<=n; i++) if (e[i]>=r) {c++; l=e[i]; if (s && e[i]<s) b++}
	printf "%d %d %.3f %.3f\n", c, b, (c ? l-r : 0), (s && l ? l-s : 0)}' \
	$TR/trace
}

# pass NAME NWRITERS STOP(1|0) HOLD_SECONDS EXPECT_ASLEEP
# sets P_BLOCKED P_DURING (releases done while stopped) P_TOTAL P_AFTER
pass() {
	local name=$1 nw=$2 stop=$3 hold=$4 expect=$5 i p t0 info tick
	say "   [$name] staging $R release cgroups (write 4 KiB, fsync, unlink, sync)"
	for i in $(seq 1 $R); do
		mkdir $CG/$name-r$i
		( echo $BASHPID > $CG/$name-r$i/cgroup.procs
		  dd if=/dev/zero of=$MNT/$name-r$i bs=4k count=1 conv=fsync status=none
		  rm -f $MNT/$name-r$i ) &
	done; wait; sync
	say "   [$name] dirtying one page in each of $nw writer cgroups"
	for i in $(seq 1 $nw); do
		( echo $BASHPID > $CG/w$i/cgroup.procs
		  dd if=/dev/zero of=$MNT/w$i bs=4k count=1 conv=notrunc status=none ) &
		[ $((i % 32)) = 0 ] && wait
	done; wait
	echo mono > $TR/trace_clock; echo 16384 > $TR/buffer_size_kb
	echo 1 > $TR/events/workqueue/workqueue_execute_end/enable
	echo 1 > $TR/tracing_on; echo > $TR/trace
	if [ $stop = 1 ]; then
		say "   [$name] stopping the device (dmsetup suspend --noflush)"
		dmsetup suspend --noflush repro_gate; GATE=1
	fi
	say "   [$name] starting writeback in all writer cgroups"
	taskset -c 0 sh -c 'echo 360001 > /proc/sys/vm/dirty_writeback_centisecs; echo 360000 > /proc/sys/vm/dirty_writeback_centisecs'
	if [ $stop = 1 ]; then
		for tick in $(seq 1 120); do
			[ "$(blocked)" -ge "$expect" ] && break
			sleep 0.5
		done
		sleep 1
		P_BLOCKED=$(blocked)
		say "   [$name] $P_BLOCKED flush workers asleep in blk_mq_get_tag() (wanted $expect; max_active $M)"
		[ "$P_BLOCKED" -ge "$expect" ] || return 1
	else
		sleep 3; P_BLOCKED=$(blocked)
	fi
	say "   [$name] removing $R cgroups that each own a struct bdi_writeback"
	mark rmdir; t0=$(now)
	for i in $(seq 1 $R); do rmdir $CG/$name-r$i || return 1; done
	while :; do
		set -- $(relinfo); info=$1
		[ "$info" -ge $R ] && break
		[ $(awk -v a=$t0 -v b=$(now) -v h=$hold 'BEGIN{print (b-a>=h)}') = 1 ] && break
		sleep 0.05
	done
	if [ "$info" -lt $R ]; then
		say "   [$name] after $(sec $t0 $(now)) s: $info of $R releases finished"
		for p in $(relstacks | head -12); do
			p=${p#/proc/}; p=${p%/stack}
			if grep -q __flush_work /proc/$p/stack; then
				say "   [$name] release worker $p ($(cat /proc/$p/comm)), holds the mutex, waits for wb_workfn:"
				sed 's/^/        /' /proc/$p/stack | head -8
				break
			fi
		done
		for p in $(relstacks | head -12); do
			p=${p#/proc/}; p=${p%/stack}
			grep -q __flush_work /proc/$p/stack && continue
			say "   [$name] release worker $p ($(cat /proc/$p/comm)), waiting for the mutex (the mutex_lock call, offset 0x51):"
			sed 's/^/        /' /proc/$p/stack | head -3
			break
		done
		say "   [$name] tasks inside cgwb_release_workfn(): $(relstacks | wc -l), of which in __flush_work(): $(grep -ls __flush_work $(relstacks) 2>/dev/null | wc -l)"
	fi
	if [ $stop = 1 ]; then
		say "   [$name] resuming the device"
		mark resume; dmsetup resume repro_gate; GATE=0
	else
		mark resume
	fi
	for tick in $(seq 1 2400); do
		set -- $(relinfo); [ "$1" -ge $R ] && break
		sleep 0.01
	done
	set -- $(relinfo)
	P_DURING=$2; P_TOTAL=$3; P_AFTER=$4
	[ "$1" -ge $R ] || { P_TOTAL=never; P_AFTER=never; }
	for tick in $(seq 1 120); do
		[ "$(blocked)" = 0 ] && [ "$(awk '{print $1+$2}' /sys/block/$b/inflight)" = 0 ] && break
		sleep 1
	done
	sleep 1
	return 0
}

REPRO=0
if [ $NOSTOP = 1 ]; then
	say "4-6. never-stopped run (option -n)"
	pass nostop $NF 0 $T 0
	say "RESULT never-stopped: release took $P_TOTAL s (no stall expected)"
	exit 0
fi

say "4-6. stalled run: $((NF)) writers, device stopped for $T s"
pass stall $NF 1 $T $M || { say "   the writeback workqueue did not fill"; echo "NOT REPRODUCED: workqueue never filled ($P_BLOCKED asleep, wanted $M)"; exit 1; }
S_BLOCKED=$P_BLOCKED S_DURING=$P_DURING S_TOTAL=$P_TOTAL S_AFTER=$P_AFTER
say "7. control run: only $((M - 2)) slots held, two stay free"
pass ctrl $((M + D - 2)) 1 $T $((M - 2)) || { echo "NOT REPRODUCED: control did not set up"; exit 1; }
C_BLOCKED=$P_BLOCKED C_DURING=$P_DURING C_TOTAL=$P_TOTAL C_AFTER=$P_AFTER

echo
printf '%-9s %-8s %-18s %-22s %s\n' run "asleep" "done-while-stopped" "rmdir-to-all-done(s)" "after-resume(s)"
[ "$S_DURING" -ge $R ] && S_AFTER=n/a
printf '%-9s %-8s %-18s %-22s %s\n' stalled $S_BLOCKED $S_DURING $S_TOTAL $S_AFTER
[ "$C_DURING" -ge $R ] && C_AFTER=n/a
printf '%-9s %-8s %-18s %-22s %s\n' control $C_BLOCKED $C_DURING $C_TOTAL $C_AFTER
echo "(done-while-stopped: releases finished before the device was resumed, of $R)"
if [ "$S_DURING" = 0 ] && [ "$C_DURING" -ge $R ] &&
   [ $(awk -v s=$S_TOTAL -v t=$T 'BEGIN{print (s>=t)}') = 1 ] &&
   [ $(awk -v c=$C_TOTAL 'BEGIN{print (c<2)}') = 1 ]; then
	echo "REPRODUCED: release stalled $S_TOTAL s while the device was stopped $T s; control released in $C_TOTAL s"
else
	echo "NOT REPRODUCED: stalled run $S_TOTAL s (released while stopped: $S_DURING of $R), control $C_DURING of $R while stopped, $C_TOTAL s"
fi

