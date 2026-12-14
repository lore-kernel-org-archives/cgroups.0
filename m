Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259513;
	b=d3l6Q1FBp3SctfM0GdwYSckkInq2xrrwbtStRKwMwkZq2kumvI5j6a8KzWgI0N5FJjVx
	 Pq6jfJ5ThLlcD10FyyyI0tPOrySsZdxSJIy7PU7/PjTNHfVqoAd1hq0dhAbh5MKplo7dw
	 KdMlS3hViKSnb14hmGn47dtMcNKPr180ckF3y9oVL79SvACRr8eGwCIeDe0e9PBS9WsAl
	 gONWdpXfKUCNY+rqxIw5JxsAiyc8fjaMTj3JnA0zGacECfW0yP0Wak6FfKvo8EJXLdtRv
	 1rwNzKJJTdesN3NTxU199wIeyt2767JuNOLUX+U979tFkew99v1k2/RC/eBPz+pUz2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259513;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=a6YBzt2zUbSrl1JU0gxEnsCiMgdD5iUelgh9W1/7iVg=;
	b=HCqB++U7e9FfcIr8WIKt2Iwh2InLl9076CG+LKIfZU2o0gjUdAOj8KZPMp/NdLsw8Ifr
	 K1+vr9ERCES90vdzgej3WJMHgaUCfIcQaO2HSvobJ7bCpZgVNDeTggJGhBYvyR39m1+Zm
	 cGpm3rZBmyHTYPnIMtYbKqcIay1BiPVUSDm3jV0HsD5TP6lEzoaQv2gRHQpqUqoX6UXCh
	 a5aHkgnCzZdK0PXGMLEIL/56tofvpRIxcD2FCRRHTUGxOkdqpSVfJx9kEq5566BP9a2Rp
	 2yL1ckMXa4dSpKcRPXRQbjATc+Ik1zjd3pdvJZbMWup3uSyUmkzYNCcOqYkCi4ppFqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=VmWDN3q3;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4E1F606A33A;
	Mon, 14 Dec 2026 14:45:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4E1F606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=VmWDN3q3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797259511;
	bh=a6YBzt2zUbSrl1JU0gxEnsCiMgdD5iUelgh9W1/7iVg=;
	h=From:To:Cc:Subject:Date:From;
	b=VmWDN3q36eu6u6EBHjat5jrtHwClJq/ajUBEoiqt+bvje5Mb0ZnbYbyf1X4gqybv/
	 jSXP2L2SXpf2j9HM7hmMPAS8sHKQ8knMiJmzR/1JSxVpGgit/FDWf9JfRR+9c0zAXM
	 0pOr6VBnDLNspx8Upv5Sr0PyIeFSGhcSuRj1OJXt22Xc3/+LE0A5qhRpPR+9yadzrD
	 OJhXDJUSHSEh+mvfus4xPjny6bnSiEDTFZABShDUz9gRMrD6DBDlC7tXL7IdecKaqB
	 j7iN4bv5e6B/z7dejsqTEwhcWkeAHq/c5XO5R/oLlF8ZqeBnzqyd5+vXcbcwaH+ZAl
	 sKAbRajlXCUjA==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jp2yt68stzgTg;
	Mon, 14 Dec 2026 09:45:10 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: juri.lelli@redhat.com,
	peterz@infradead.org,
	mingo@redhat.com,
	vincent.guittot@linaro.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	tglx@kernel.org,
	anna-maria@linutronix.de,
	frederic@kernel.org,
	will@kernel.org,
	boqun@kernel.org,
	dietmar.eggemann@arm.com,
	rostedt@goodmis.org,
	bsegall@google.com,
	mgorman@suse.de,
	vschneid@redhat.com,
	kprateek.nayak@amd.com,
	luca.abeni@santannapisa.it,
	tommaso.cucinotta@gmail.com,
	mathieu.poirier@linaro.org,
	longman@redhat.com,
	ridong.chen@linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	shuah@kernel.org,
	bigeasy@linutronix.de,
	clrkwllms@kernel.org,
	parri.andrea@gmail.com,
	m.szyprowski@samsung.com,
	kayracizmeci@gmail.com,
	weihengqiuu@gmail.com,
	linux-kernel@vger.kernel.org,
	cgroups@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	oleg@redhat.com,
	brauner@kernel.org
Subject: [PATCH v16 00/58] sched/deadline: bandwidth accounting fixes and selftests
Date: Mon, 14 Dec 2026 09:44:11 -0500
Message-ID: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Ingo, Juri,

This is v16. It fixes bugs of SCHED_DEADLINE in 42 patches. It
applies on tip sched/core, which now has the first series of these
fixes [1].

Most of the bugs are in the bandwidth accounting. Some leave total_bw
of a root domain wrong. The root domain then admits deadline tasks
beyond its capacity, or refuses tasks that would fit. Others leave
running_bw, this_bw or extra_bw of a runqueue wrong.
SCHED_FLAG_RECLAIM tasks then reclaim too much or too little, and
schedutil can keep a raised minimum frequency. The other bugs give a
task more runtime than its reservation. Deadline tasks can then miss
their deadlines. Patches 10 and 58 fix the admissions of the dl
servers during a rebuild. These could fail, or pass beyond the
capacity of the root domain. On tip sched/core, during rebuilds in a
loop, about 46% of the writes to a fair server in debugfs failed with
EBUSY.

Three outcomes are worse:
- With isolcpus=domain and admission control off, a rebuild would hit
  its BUG_ON() (patch 31). Found by reading.
- A task would never run again (patch 3). Found by reading.
- An rt_mutex owner can keep an exited task as its deadline donor.
  KASAN then reports a use after free (patches 1 and 2). Reproduced in
  a VM.

v16 has the same 58 patches as v15. It fixes bugs that the Sashiko AI
review of v15 found by reading. Its mails, and the replies, are in the
v15 thread. Three of the bugs were serious:
- Patch 1 could still leave an old donor to the owners below. This
  happened when an owner lost its last waiter while the chain walk had
  dropped its locks.
- The checks of patches 37 and 38 took a time cubic in the depth of a
  cgroup tree. Patch 37 did so even with no deadline task on the
  system. A write to cpuset.cpus in a deep tree could then cause a soft
  lockup or an RCU stall. A delegated cgroup subtree is enough to build
  such a tree.
- Patch 48 could crash x86-64 with a divide error, under the rq lock.
  This needed a raised sched_deadline_period_max_us, and a
  sched_setattr() on a task that a boost left with more runtime than
  its own.
The replies say what v16 changes for each finding. The findings that
v16 does not fix are in "Known limits" or in the questions. "Changes
since v15" lists every change.

As Juri asked, the fixes he named come first: 2 to 9. Patch 2 relies
on patch 1, so patch 1 comes before them. As Juri asked in v13, most
changes to priority inheritance moved out into a series of their own.
It applies on top of this one, and is not posted yet. Patches 1 to 3
stay here for the outcomes above.

Patches 5 and 9 also fix a regression of the first series, from its
commits dbb46475fc1e and 5582a6d907c9. Since these commits, a
constrained task can leave the class and come back between its 0-lag
time and its next period. It then starts a new period at once, and
gets more than its bandwidth. The first series is in tip sched/core,
so patches 5 and 9 should reach the same release.

Juri, patch 15 replaces your fix 1/4 [2], which Ingo dropped from
sched/urgent. A sugov kthread hit the BUG_ON() of that fix during CPU
hotplug. Your fix read the task's mask at each check and each move.
During hotplug, that mask can have no active CPU. Patch 15 records a
CPU of the root domain that counts the bandwidth. Only a move reads
the new mask, and it records an active CPU of that mask. When the
destination cpuset is one root domain, the attach reserved the
bandwidth in the root domain of that CPU. Patch 28 makes this hold in
the other cases too. The other three fixes are in the first series.

The groups
==========

The patches come in groups, one per theme. A group of fixes ends with
its test cases.

The fixes that need none of the later patches (1-10):
 1  Pass a change of deadline donor down the chain walk of rt_mutex.
 2  Hold a reference on the deadline donor of a boosted task.
 3  Replenish a throttled task boosted while asleep, so that it runs
    again.
 4  Divide a change of total_bw by the number of CPUs on 64 bits.
 5  Count the 0-lag time from the next period, not from the deadline.
 6  Clear dl_overrun under the rq lock.
 7  Admit a returning task without the old bandwidth it still holds.
 8  Leave an active task alone in the inactive timer.
 9  Keep the deadline of a constrained task when its bandwidth is
    released.
 10 Clear the default root domain in a rebuild of the accounting.

The rebuild of the root domains' accounting (11-20):
 11 Keep the exec_start of a running task at sysrq-n. This is patch 1
    of [4], unchanged.
 12 Keep the bandwidth of departed tasks across a rebuild. A departed
    task left the class, or died, before its 0-lag time.
 13 Rebuild the accounting from the task list, also without cpusets.
 14 Leave a sugov kthread out of a bandwidth move.
 15 Record the root domain that holds a task's bandwidth.
 16 Admit a sleeping task in the root domain it runs in.
 17 Leave out of a rebuild a dead task that released its bandwidth.
 18 Add deadline_rebuild_test.
 19 Skip the hotplug cases of deadline_bw_test under sched_ext.
 20 Add 8 test cases to deadline_bw_test.

cpuset attach (21-29):
 21 Move a task's bandwidth only where an attach made room for it.
 22 Wait for an attach before rebuilding the sched domains.
 23 Make a policy change of a deadline task, or to deadline, wait for
    a cpuset attach.
 24 Give back the bandwidth an attach did not move.
 25 Add dl_task_bw_reserve_cpu(). No functional change.
 26 Make sched_setaffinity() of a deadline task wait for a cpuset
    attach. First part of the fix of patch 28.
 27 Keep a rebuild out of sched_setaffinity() of a deadline task,
    without cpusets. Patch 26 does that with cpusets.
 28 Reserve an attach's bandwidth in the root domain each task moves to.
    Second part of the fix.
 29 Add 26 test cases: 25 for this group, and one for patch 10.

The root domain of a task, with partitions and isolcpus=domain (30-39):
 30 Find the CPUs isolated at boot with HK_TYPE_DOMAIN_BOOT in a
    rebuild.
 31 Count a task in the root domain it runs in, at a rebuild.
 32 Move a task's bandwidth to the root domain it runs in.
 33 Pick a task's CPU in the root domain that counts its bandwidth.
 34 Add the cpuset helpers of the check of patch 35. No functional
    change.
 35 Refuse an offline that moves a task to another root domain.
 36 Add dl_task_keeps_root_domain(). No functional change.
 37 Refuse a write to cpuset.cpus that moves a deadline task to
    another root domain.
 38 Refuse, or make invalid, a partition change that does the same.
 39 Add 43 test cases.

extra_bw (40):
 40 Count only the active CPUs when a change of total_bw is spread
    over extra_bw.

Parameter changes (41-49):
 41 Cancel the replenishment timer with the parameters.
 42 Cap the runtime left of a constrained task at dl_runtime.
 43 Check the runtime of a task that comes back to the class runnable.
 44 Record the start of the period. No functional change.
 45 Throttle a task queued with no runtime before its deadline.
 46 Add the flag dl_new_params. No functional change.
 47 Check the new parameters of a task blocked on an rt_mutex. No
    functional change: nothing sets the flag yet.
 48 Apply new parameters to the period in progress, and keep the debt.
 49 Add 26 test cases: for this group, and for patches 5, 7 and 9.

Departed tasks across a rebuild (50-56):
 50 Add cpuset_cpus_allowed_rcu(), for a caller that holds the rq
    lock. No functional change.
 51 Count a task that departs while a rebuild walks the tasks.
 52 Count again a departed task that a boost brings back.
 53 Keep a reaped deadline task in a rebuild.
 54 Count a task that departs as its CPU goes offline.
 55 Warn when a runqueue keeps the bandwidth of a task out of the
    class.
 56 Add the test case of this group.

Priority inheritance can trigger the bugs of patches 51 and 52. Both
fixes are in the accounting, so they stay in this series.

The rest (57-58):
 57 Move the helpers of the three deadline selftests to a header.
 58 Make the dl server admissions of debugfs and sched_ext wait for a
    rebuild of the accounting.

Questions
=========

Peter, patches 1 to 3 touch priority inheritance. Patch 1 changes
the chain walk in kernel/locking/rtmutex.c. Could you review them?

Peter, two questions on the cost of the rebuild:
- Patch 12 takes one global lock for the departed tasks, with
  interrupts off. A rebuild holds it for the whole clear of the root
  domains, so that a release never sees a clear half done. Departures
  and releases in every partition wait for it. The clear itself is as
  on tip. It puts back the bandwidth of the dl servers one CPU at a
  time, and each of these updates every CPU of the root domain. So its
  cost grows with the square of the size of a root domain. tip
  sched/core clears one root domain at a time, under the lock of that
  root domain. Here, one section clears them all. Is one lock
  acceptable?
- Patch 13: once a task holds deadline bandwidth, every rebuild walks
  every thread under tasklist_lock. Without PREEMPT_RT, preemption is
  off for the walk. With 10000 threads in a 64-vCPU guest, a rebuild
  that walks took up to 1.2 ms. A suspend runs one rebuild per CPU. Is
  this cost acceptable?

Ingo, 23 patches with Cc: stable are over the 100 lines of the
stable rules (see "Backporting"). Should they keep Cc: stable, or carry
stable+noautosel, to be backported as a group by hand?

Juri, your Reviewed-by is still on five patches: 4, 5, 17, 22 and 41.
None of them changed since v15. Each of them changed since v14, and
the "Changes since v14" of the v15 cover says how. 4, 5 and 41 have
the same code as in v14, with new wording in their messages. 17 has a
new message and a new comment, and the same code. 22 changes code.
Does your tag still hold on them? I dropped it on patches 2 and 3,
which changed after your review. Could you look at them again?

Juri, questions on the design:
- Patch 9: a departed constrained task keeps its deadline. A boost
  that starts while the task sleeps leaves that deadline in place. If
  the task wakes up before that deadline, it is queued with it, and
  with no runtime. A task that never had a deadline starts a new
  period at that wakeup, from the parameters of its donor. By reading,
  the departed task does so only after it has run once. Until then it
  waits behind tasks with an earlier deadline, and its donor waits for
  the lock. Should that wakeup start a new period from the parameters
  of the donor? The task would then lose its kept deadline, as it does
  when the boost finds it runnable (see "Known limits").
- Patch 12: a cpuset write can put the recorded CPU of a departed task
  in a new partition root. The rebuild then counts the task there,
  with no test for room. Over capacity, extra_bw of these CPUs wraps
  below 0, and a SCHED_FLAG_RECLAIM task can reclaim too much. tip
  sched/core drops that bandwidth. Should patch 12 drop it too?
- Patch 13 removes nr_deadline_tasks. It keeps the refusal of a policy
  change of an exited deadline task, so that sched_setattr() still
  returns ESRCH. The comment of the refusal gave as its reason a
  second decrement of nr_deadline_tasks. Is the refusal still needed?
- Patch 31: during a rebuild, a wakeup or a migration can move a task
  between the default root domain and another one. The task stays
  counted in the old one. It then runs in one root domain while the
  other one counts it, until its next wakeup (from patch 32 on), move
  or rebuild. By reading, two more races open the same window:
  - Patches 32 and 52 write and read the recorded CPU and dl_bw_gen
    with no ordering between them. A reader can pair an old CPU with a
    new dl_bw_gen.
  - Patch 33 reads the span of a root domain that a rebuild changes.
  Is that window acceptable?
- Patch 33: with isolcpus=domain, a wakeup during a rebuild can send a
  housekeeping task to an isolated CPU. That wakeup can come after the
  walk of the rebuild, and so can a later migration. Either one then
  moves the bandwidth to the root domain of the isolated CPUs, with no
  test for room. Should that move be skipped, or test for room?
- Patch 38: a cpuset write that splits a root domain does not test the
  room of the new one, as today. In a test, the new one counted 125%
  of its capacity. A test for room would refuse partitions that every
  kernel accepts so far. Is that acceptable?

Waiman, questions on cpuset:
- Patch 33: an offline can leave a deadline task no active CPU in its
  root domain. The task then gets the CPUs of that root domain until
  the cpuset update, even outside its cpuset. Is that acceptable?
- Patch 35 runs its check before the cpuset hotplug update. So the
  helpers of patch 34 predict that update, but not its order. With
  nested partitions, patch 35 can then refuse an offline that keeps
  each task in place. Would you prefer cpuset to offer a dry run of
  that update?
- Today, cpuset updates a parent partition before its children at a
  hotplug event. So an offline can leave a parent partition valid with
  tasks and no CPU, until the next hotplug event (CC_NESTED in patch
  39). Patch 35 has to predict that outcome. Is that state intended?
- Patch 37 tests the mask that a deadline task would get, within its
  user affinity. So a write to cpuset.cpus that only adds CPUs can
  fail with EBUSY. Moving the task to a cpuset in the other root
  domain works. Is EBUSY acceptable for such a write?
- Patch 38 refuses with EBUSY an isolated partition root that gives
  housekeeping CPUs back to a parent that is not isolated. A task of
  the parent that keeps only these CPUs moves to no other root domain.
  Making the partition root a member first works. Is EBUSY acceptable
  there?
- Patch 38: if Juri finds a root domain over its limit after a split
  not acceptable, should the partition be invalid? With which reason?
- Patch 50 adds cpuset_cpus_allowed_rcu() for a caller that holds the
  rq lock. It calls guarantee_active_cpus() under RCU alone. The
  comment of that function asked for callback_lock or cpuset_mutex,
  and patch 50 changes it. Under RCU alone, effective_cpus can be
  empty for a moment. guarantee_active_cpus() then goes on to the
  parent. Outside a rebuild, the helper can still return a CPU of the
  old cpuset (see "Known limits"). Is this helper acceptable?

A note for the merge: Guopeng Zhang's fix [5] adds an argument to
tasks_nocpu_error(), and patch 38 adds a call to it. The second one
applied must update that call.

Known limits
============

These limits stay open. The questions above give others. The message
of the patch named explains those marked (*).

A root domain can count a task where the task does not run, or drop
its bandwidth. It can then admit deadline tasks beyond its capacity:
- 12 (*): by reading, a rebuild can still drop the bandwidth of a
  departed task. sched_setattr() must make it a deadline task after
  the offline check of the last CPU of its root domain. The task must
  then depart before the rebuild.
- 27 (*): on arm64, relax_compatible_cpus_allowed_ptr() and
  compat_elf_check_arch() run the span check in execve() with neither
  lock.
- On arm64 with 32-bit tasks that run only on some CPUs, by reading,
  the series does not apply task_cpu_possible_mask() everywhere:
  - The fallback of patch 33 to the span of the root domain can pick
    a CPU that cannot run the task. tip sched/core has the same
    gap with admission control off, in its last fallback
    cpumask_any(cpu_active_mask).
  - Patch 33 gives up the root domain when one of its CPUs cannot run
    the task, even if another one can. The task then runs in another
    root domain. This needs a suspend, or admission control off.
  - Patch 37 tests CPUs that the task cannot run on. A write can then
    pass the check and still take the task out of its root domain.
  - An attach can race with a forced change of the mask in execve().
    The task can then run in another root domain than its bandwidth
    (patch 28).
- 28: by reading, sched_setaffinity() waits for an attach only for a
  task with the SCHED_DEADLINE policy. A departed task that a boost
  brings back has another policy. Its mask can then change between the
  reservation of an attach and the move.
- 31 (*): on cgroup v1, a mask can span more than two root domains.
- 32 (*): a task's bandwidth follows it with no test for room.
- 34: by reading, the offline check misses the split of a root domain
  on cgroup v1. There, two load-balanced cpusets that share a CPU form
  one root domain. The offline of that CPU splits it in two, and
  nothing tests the room of the new ones. tip sched/core does the
  same.
- 35 (*): the new check is skipped during a suspend, and with
  admission control off.
- 35 (*): by reading, the offline check misses three cases:
  - a task that enters a partition left valid with no CPU;
  - a task made a deadline task during the offline;
  - a child forked into the cgroup during the offline.
- 37: by reading, a partition change that takes CPUs from the top
  cpuset can leave a task of the top cpuset in the new partition. This
  needs an offline CPU in the user affinity of the task.
- 38 (*): a write of "member" to cpuset.cpus.partition is not checked.
  cpuset always allows it, and it is the way out of a refused change.
- 38 (*): by reading, a write that makes a partition root invalid does
  not check its siblings.
- 38 (*): the check estimates the CPUs that a partition gets. By
  reading, a wrong estimate can let a write move a deadline task out
  of its root domain. These writes can do it:
  - a write that makes a root partition give back to its parent the
    CPUs of an isolated child partition;
  - a write that makes a partition two or more levels below invalid,
    while it keeps CPUs;
  - a write that makes a remote partition invalid.
- 38 (*): by reading, a valid partition that takes more CPUs from its
  parent at a CPU online, or at an update of its parent, is not
  checked. A deadline task of the parent can then leave its root
  domain.
- 38: by reading, at a CPU online, the check sees the new CPU in the
  span of def_root_domain. The rebuild at the end of the hotplug
  update then moves it to the root domain of the top cpuset. A
  deadline task counted in def_root_domain that keeps only that CPU
  moves with it.
- 50 (*): by reading, as on tip, another task can make a child a
  deadline task before cgroup_post_fork(). If the child's mask has no
  active CPU, a rebuild then counts it with the CPUs of the top cpuset.
- 50 (*): by reading, cpuset_cpus_allowed_rcu() can return a CPU of
  the old cpuset outside a rebuild. Patches 52 and 53 reach it there,
  through dl_task_count_cpu().
- 53 (*): by reading, sched_setaffinity() can change the mask of a
  boosted exited task while a rebuild reads it.
- The XXX in dl_bw_capacity() stays. The default root domain admits a
  task against the capacity of all its active CPUs, not of the CPU the
  task runs on.

A root domain can release a bandwidth too early, and admit a task
before there is room:
- 9 (*): a stalled inactive timer handler can release the bandwidth
  before the 0-lag time. Juri asked to list it.
- 48 (*): when sched_setattr() lowers the bandwidth of a task, a task
  admitted into the freed bandwidth can miss a deadline close to the
  change.
- A cpuset attach frees the bandwidth of a task in the root domain it
  leaves at once, up to one period too early [6].

A root domain can refuse what would fit:
- 12 (*): a task that comes back in another root domain has its old
  bandwidth removed after the admission.
- 34: by reading, the offline check does not see the tasks of a child
  cgroup that has no cpuset controller. cpuset does not see them
  either, and keeps their partition valid with no CPU. The check
  predicts that they take the CPUs of the parent instead. It can then
  refuse an offline that moves no deadline task.
- 37: by reading, a write to cpuset.cpus that makes an invalid
  partition valid again can get EBUSY. This needs isolcpus=domain and
  cpuset.cpus.exclusive set. The check tests the CPUs that a member
  would get, not the exclusive CPUs that the partition gets. Writing
  cpuset.cpus.partition again makes the partition valid.
- 38 (*): a write that moves no deadline task can get a new outcome. A
  write gives partition root P new CPUs, which would make an invalid
  child partition valid. When the child's task runs on these CPUs, the
  write succeeds and the child stays invalid. Two writes reach the state
  asked for: give P the CPUs, then make the child a partition root.

A task can get the wrong runtime or deadline:
- 9 (*): a constrained task that comes back between its 0-lag time
  and its deadline can have no runtime until its next period.
- 9 (*): a boost of a runnable departed task replaces its kept
  deadline. A return before its next period then starts a new period.
- 9 (*): the kept deadline does not age. A task that comes back much
  later, with a longer dl_period, can be throttled until the kept start
  of its period plus the new dl_period.
- 9: by reading, the first case has a second cause. With an overrun,
  the replenishment timer can refill a departed constrained task before
  its 0-lag time. The task then keeps the deadline of its next period.
  A return in that period waits for the one after.
- 47 (*): a deboost of a blocked task requeues its waiter with an
  unchecked deadline.
- 48 (*): with a constrained deadline, a job that already used the new
  dl_runtime ends at the change.
- 48 (*): changing a constrained dl_deadline back and forth delays the
  next period with no bound.
- 48 (*): a boosted task can lose its debt at its deboost.
- 48: by reading, a sleeping deadline task that is boosted keeps its
  own deadline at its wakeup. A debt can move that deadline to a later
  time. The task then waits longer behind tasks with an earlier
  deadline.
- A task moved while runnable keeps its runtime and deadline in the
  root domain it arrives in (Example 3 of [7]).

One wait cannot be interrupted:
- 26 (*): no signal ends the wait of the second mask update of
  sched_setaffinity(), after a race with a cpuset update. The update
  must bring the mask back into the cpuset.

The selftests assume a host like the test guests:
- They read some lists of CPUs from sysfs into 4 KiB buffers. On a
  large system, a longer list is cut without notice.
- Some cases assume the default limits of sched_rt_runtime_us and of
  the fair server. With a tighter limit, they fail, not skip.
- The timing cases of deadline_bw_test need the HRTICK_DL feature. It
  is off by default on arm64 and arm, and these cases can fail there.
- One case of patch 56 assumes that 18ms of CPU time uses 18ms of
  runtime. Below full CPU speed, the kernel scales the runtime used. So
  on bare metal, the case can fail.

Other series
============

The rtmutex series [8] conflicts with patch 1. Its patch 4,
"locking/rtmutex: Do not stop the chain walk at an owner whose top
waiter changed", removes the top waiter check. It keeps one check:
whether the owner still has a waiter. Patch 1 makes the walk go past
that check too, when the donor changed. Fixup: keep the line of [8],
and add the test of patch 1 to it:

	if (top_waiter && !donor_changed && !task_has_pi_waiters(task))
		goto out_unlock_pi;

The rest of this series then applies, and builds.

The series "sched: Fix the sysrq-n resets and the rt/dl wait
statistics" [4] starts with patch 11 of this series, unchanged.
Whichever series is applied second must drop it. [4] also conflicts
with patch 57. Its patch 7 adds a case to deadline_switch_test.c, and
patch 57 moves report() to deadline_util.h. Fixup: keep the new case,
and drop the local report(). Its patch 4 conflicts with this series
too. git am -3 resolves that conflict.

Backporting
===========

Every fix but patch 48 carries Cc: stable. So do the preparation
patches 25, 34, 36 and 50. Patches 44, 46, 47, 55 and the test
patches do not. Patch 48 changes what sched_setattr() does for a
running task, and its rules are still open for review, so it stays
out of stable.

These patches with Cc: stable are over 100 lines, with the context:
1, 2, 5, 12, 13, 15, 16, 21, 24 to 26, 28, 31 to 34, 37, 38, 51 to 54
and 58. Patches 12, 13, 15, 28, 33, 34 and 38 are over 400 lines each.

The order between the patches. "Applies" was checked with git apply
on tip sched/core:
- Patch 2 needs patch 1. Patch 3 needs patch 2.
- Patches 4, 7, 8 and 10 apply on tip sched/core alone. Patch 6
  applies on top of patch 2. Patch 9 applies on top of patches 2
  and 5.
- Patch 11 applies on its own.
- Patch 12 applies on top of patches 2 and 5 to 10. It changes the
  admission check of patch 7.
- Patches 12 to 38 go together.
- Patch 41 applies on top of patches 1 to 15. Patches 42, 43, 45 and
  58 apply on top of patches 1 to 10.
- Patches 40 and 50 to 54 come after patches 12 to 38. Patch 51 needs
  patch 50. Patch 54 closes a window that patches 12 to 53 leave
  open, so a backport of these patches needs it.
- Patch 44 needs patch 9. Patch 48 needs patches 44 to 47.

A backport of dbb46475fc1e or 5582a6d907c9, from the first series,
needs patches 5 and 9.

A backport of patch 12 should also take patch 11. Without patch 11,
sysrq-n moves the 0-lag time of a running deadline task far ahead:
ten times the uptime for a task of 100us every 1ms. Until then, the
root domain keeps the task's bandwidth, and can refuse new deadline
tasks with EBUSY. On tip sched/core, the next rebuild drops that
bandwidth. From patch 12 on, the rebuild keeps it.

The messages of patches 2, 3, 5, 14, 15, 22, 23, 38 and 58 name the
commits that older trees need.

Testing
=======

With the series on tip sched/core, the 165 test cases of the three
deadline selftests pass wherever they run. Lockdep was on, and no
WARNING or BUG fired. They ran in 40 QEMU guests of 4 to 10 vCPUs:
- with proxy execution on and off;
- with PREEMPT_RT;
- without CONFIG_CPUSETS;
- with CONFIG_RT_GROUP_SCHED;
- booted with isolcpus=domain, some with PREEMPT_RT.
Three of them booted with nohz_full. Three with kmemleak
found no leak. deadline_bw_test also passed with scx_simple loaded.

On tip sched/core, the series builds at each of its 58 patches, also
with tinyconfig. The cpuset selftest test_cpuset_prs.sh passes.

In an earlier run of v15, a nohz_full guest printed "DL replenish
lagged too much" once. tip sched/core prints it too, with or without
the series: once in about 3000 runs of deadline_switch_test. Its
cause is not known.

The test patches say which cases fail without which fix. The messages
of the fixes with no test case say how the bug was found.

Not tested: cgroup v1 cpusets, threaded cgroups (one case apart), and
CPUs of unequal capacity.

How this was developed
======================

An LLM coding assistant wrote these patches, their messages and the
tests, under my direction and review. I know the concepts behind
SCHED_DEADLINE, but not its implementation well. So I ask those who
know this code for a careful reading of the fixes. A reproducer that
stops failing shows that the symptom goes away. It does not show that
the fix is the one you would have written.

The bugs came from:
- flaky cgroup selftests of a feature I am developing;
- the review of Juri's four fixes, and his reviews of v5 and v13;
- building deadline_bw_test, and reading the code;
- the Sashiko AI reviews of v1 to v15, and of the first series;
- second LLM reads of the fixes;
- Peter's question on the bound of 8 reads [3], which led to patch 1;
- a Spin model of the bandwidth accounting (patches 51 and 53).

Changes since v15
=================

Same patches, in the same order. These changed, from the Sashiko
review of v15:
- 1: a donor change also goes past the check that the owner still has
  a waiter. rt_mutex_adjust_pi() reads dl_prio() once, under the
  pi_lock.
- 9: the message lists two more limits: the kept deadline does not
  age, and a boost of a sleeping departed task keeps it.
- 15: the comment of dl_departed_lock names dl_bw_cpu.
- 16: the span check and the admission use the same CPU. A CPU
  hotplug could change it between the two. dl_task_admit_cpu() reads
  the fields of its lockless test with READ_ONCE().
- 26: sched_setaffinity() starts over at most once. A thread that keeps
  changing the policy can no longer make it loop. The policy is read
  once, with READ_ONCE().
- 27: the comment of dl_task_admit_cpu() says that
  relax_compatible_cpus_allowed_ptr() also holds the pi_lock, and why
  no rebuild writes the record meanwhile.
- 31: a task blocked on a mutex is not counted on the CPU of the
  mutex owner, where proxy execution can queue it.
- 33: dl_task_bw_rd() tests the class, not the policy. A departed
  task that a boost brings back stays in the root domain that counts
  it.
- 34 and 37: the check of a write to cpuset.cpus returns at once
  with no deadline task. It finds the CPUs of a cpuset in one pass over
  the levels above it (34). It skips a subtree whose mask does not
  change (37). At a CPU offline, partition_child_lost() tests for
  tasks below only when the partition keeps CPUs (34).
- 36: the check counts only the active CPUs of the span.
- 38: the CPUs offered below a cpuset are its exclusive CPUs, also
  for a remote partition below a member cpuset. A partition left with
  only offline CPUs counts as gone. A write that makes the cpuset
  itself invalid is checked once. The check of a partition update
  returns at once with no deadline task. The message lists the writes
  that the estimate can miss.
- 45: the new throttle at enqueue emits the throttle tracepoint.
- 46: a throttled task keeps dl_new_params until its replenishment,
  which then checks the runtime left.
- 48: the debt computation caps the runtime at old_runtime: a boost
  can leave more, and the product could overflow. The check at the
  next enqueue runs on dl_new_params only, so its rounding no longer
  drops a debt. dl_setattr_period() emits the throttle tracepoint. The
  wait is capped, so that repeated changes cannot wrap the timer.
- 50: guarantee_active_cpus() under RCU alone goes on to the parent
  when it finds an empty mask.
- 53: release_task() skips a task already on dl_departed_list. It
  skips every task while no task holds deadline bandwidth.
- 54: every departure during a rebuild is marked. The clear then
  counts the task on the CPU that the walk would pick.
- 18, 20, 29, 39 and 56: test fixes from the Sashiko review. They fix
  false results and rare flakes. deadline_bw_test now skips with more
  than 1024 possible CPUs.

[1] https://lore.kernel.org/all/cover.1795115075.git.mathieu.desnoyers@efficios.com/
[2] https://lore.kernel.org/all/20261103-b4-sched-dl-bw-fixes-v1-1-dd761fe005b4@redhat.com/
[3] https://lore.kernel.org/all/20261204172648.GY2668804@noisy.programming.kicks-ass.net/
[4] https://lore.kernel.org/all/20261210144311.615876-1-mathieu.desnoyers@efficios.com/
[5] https://lore.kernel.org/all/20261111134250.16852-2-guopeng.zhang@linux.dev/
[6] T. Cucinotta, L. Abeni, "Migrating Constant Bandwidth Servers on
    Multi-Cores", RTNS 2021, section 4
[7] S. Tang, J. H. Anderson, L. Abeni, "On the Defectiveness of
    SCHED_DEADLINE w.r.t. Tardiness and Affinities, and a Partial Fix",
    RTNS 2021, https://doi.org/10.1145/3453417.3453440
[8] https://lore.kernel.org/all/20261209165638.570115-1-mathieu.desnoyers@efficios.com/
v15: https://lore.kernel.org/all/cover.1797008330.git.mathieu.desnoyers@efficios.com/
v14: https://lore.kernel.org/all/cover.1796296313.git.mathieu.desnoyers@efficios.com/
v13: https://lore.kernel.org/all/cover.1796146461.git.mathieu.desnoyers@efficios.com/
v12: https://lore.kernel.org/all/cover.1795771147.git.mathieu.desnoyers@efficios.com/
v11: https://lore.kernel.org/all/cover.1795646914.git.mathieu.desnoyers@efficios.com/
v10: https://lore.kernel.org/all/cover.1795207232.git.mathieu.desnoyers@efficios.com/
v9: https://lore.kernel.org/all/cover.1795181240.git.mathieu.desnoyers@efficios.com/
v8: https://lore.kernel.org/all/cover.1795116790.git.mathieu.desnoyers@efficios.com/
v7: https://lore.kernel.org/all/cover.1794922146.git.mathieu.desnoyers@efficios.com/
v6: https://lore.kernel.org/all/20261116190549.230119-1-mathieu.desnoyers@efficios.com/
v5: https://lore.kernel.org/all/20261108185406.1549770-1-mathieu.desnoyers@efficios.com/
v4: https://lore.kernel.org/all/20261107014451.1487825-1-mathieu.desnoyers@efficios.com/

Mathieu Desnoyers (58):
  rtmutex: Pass a deadline donor change down the chain
  sched/deadline: Hold a reference on the deadline donor of a boosted
    task
  sched/deadline: Replenish a throttled task boosted while asleep
  sched/deadline: Do not truncate a bandwidth to 32 bits in
    __dl_add/sub()
  sched/deadline: Count the 0-lag time from the next period
  sched/deadline: Clear dl_overrun under the rq lock
  sched/deadline: Admit a returning task without the bandwidth it holds
  sched/deadline: Leave an active task alone in the inactive timer
  sched/deadline: Keep the deadline of a departed constrained task
  sched/deadline: Clear the default root domain in a rebuild of the
    accounting
  sched: Keep the exec_start of a running task in normalize_rt_tasks()
  sched/deadline: Keep departing bandwidth across a root domain rebuild
  sched/deadline: Rebuild the root domains' accounting from the task
    list
  sched/deadline: Leave a sugov kthread out of a bandwidth move
  sched/deadline: Record the root domain holding a task's bandwidth
  sched/deadline: Admit a sleeping task in the root domain it runs in
  sched/deadline: Leave a released dead task out of a rebuild
  selftests/sched: Test SCHED_DEADLINE bandwidth across a root domain
    rebuild
  selftests/sched: Skip the hotplug cases of deadline_bw_test under
    sched_ext
  selftests/sched: Test the root domain rebuild in deadline_bw_test
  sched/deadline: Move a task's bandwidth only where room was made
  cgroup/cpuset: Wait for an attach before rebuilding the sched domains
  sched: Make deadline policy changes wait for a cpuset attach
  cgroup/cpuset: Give back the bandwidth an attach did not move
  sched/deadline: Add dl_task_bw_reserve_cpu()
  sched: Make sched_setaffinity() wait for a cpuset attach
  sched: Keep a rebuild out of sched_setaffinity() without cpusets
  cgroup/cpuset: Reserve the bandwidth in the root domain a task moves
    to
  selftests/sched: Test cpuset moves in deadline_bw_test
  sched/deadline: Use HK_TYPE_DOMAIN_BOOT for the isolated CPUs of a
    rebuild
  sched/deadline: Count a task in the root domain it runs in at a
    rebuild
  sched/deadline: Move a task's bandwidth to the root domain it runs in
  sched/deadline: Keep a task in the root domain that counts its
    bandwidth
  cgroup/cpuset: Add the helpers of a deadline check at CPU offline
  sched/deadline: Refuse an offline that moves a task to another root
    domain
  sched/deadline: Add dl_task_keeps_root_domain()
  cgroup/cpuset: Refuse to take a deadline task out of its root domain
  cgroup/cpuset: Refuse a partition change that moves a deadline task
  selftests/sched: Test the root domain of a task in deadline_bw_test
  sched/deadline: Count only active CPUs when spreading extra_bw
  sched/deadline: Cancel the replenishment timer with the parameters
  sched/deadline: Cap the runtime left of a constrained task at
    dl_runtime
  sched/deadline: Check the runtime of a task that comes back runnable
  sched/deadline: Record the start of the period
  sched/deadline: Throttle a task enqueued with no runtime
  sched/deadline: Add a flag to check the runtime at the next enqueue
  sched/deadline: Check the new parameters of a task blocked on an
    rt_mutex
  sched/deadline: Keep the debt of a task across a change of parameters
  selftests/sched: Test parameter changes in deadline_bw_test
  cgroup/cpuset: Add cpuset_cpus_allowed_rcu()
  sched/deadline: Count a task that departs while a rebuild walks the
    tasks
  sched/deadline: Count again a departed task that a boost brings back
  sched/deadline: Keep a reaped deadline task in a rebuild
  sched/deadline: Count a task that departs as its CPU goes offline
  sched/deadline: Warn when a runqueue keeps the bandwidth of a task
  selftests/sched: Test a deboost during a rebuild in deadline_bw_test
  selftests/sched: Share the helpers of the deadline tests
  sched/debug: Keep a dl server write out of a root domain rebuild

 Documentation/scheduler/sched-deadline.rst    |    12 +-
 include/linux/cpuset.h                        |    35 +-
 include/linux/sched.h                         |    55 +
 include/linux/sched/deadline.h                |    44 +-
 kernel/cgroup/cgroup.c                        |     3 -
 kernel/cgroup/cpuset-internal.h               |    15 +-
 kernel/cgroup/cpuset.c                        |  1249 +-
 kernel/exit.c                                 |     2 +
 kernel/locking/rtmutex.c                      |    43 +-
 kernel/locking/rtmutex_api.c                  |    14 +-
 kernel/sched/core.c                           |   170 +-
 kernel/sched/deadline.c                       |  2320 +++-
 kernel/sched/debug.c                          |    24 +-
 kernel/sched/ext/ext.c                        |    40 +-
 kernel/sched/sched.h                          |   106 +-
 kernel/sched/syscalls.c                       |   211 +-
 kernel/sched/topology.c                       |    13 +
 kernel/time/posix-cpu-timers.c                |     4 +-
 .../selftests/sched/deadline/.gitignore       |     1 +
 .../testing/selftests/sched/deadline/Makefile |     4 +-
 .../sched/deadline/deadline_bw_test.c         | 10341 +++++++++++++++-
 .../sched/deadline/deadline_rebuild_test.c    |   613 +
 .../sched/deadline/deadline_switch_test.c     |    36 +-
 .../selftests/sched/deadline/deadline_util.h  |   106 +
 24 files changed, 14866 insertions(+), 595 deletions(-)
 create mode 100644 tools/testing/selftests/sched/deadline/deadline_rebuild_test.c
 create mode 100644 tools/testing/selftests/sched/deadline/deadline_util.h


base-commit: af472be82873f9e0f184a44ec22aabb3a88c9577
-- 
2.47.3

