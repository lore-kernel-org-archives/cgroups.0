Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797614208;
	b=2jyPSmJWsc1VH1Q/JfZ18h4mdfWNzLuebNWU3LgVfYxyiDFp/sFbCc8ImJu/y/6MXKvh
	 a9N4+sPLVOnnk48DXu2UmY5U91rh9WcnXIyQRVkVQy8XXsMECvDEHvc4u0HzxO/btHPn7
	 KTP390te+58okeOyu24AMuQpy8xJC7P+Bmhkt2KojrE5BpUC3mUGmnzEc9W/yJ8gsbVac
	 ANhMSFUlixurntQsmAfPR+h6psM0JIW8dNI6pvXX4AaQ3DnPPqDBS5ADG4kvUGGYwlxSo
	 +W6ZUooSf9BC2jq8LlmNSClj0RN4fjc5EEfdHrZ+YSNiEiMhDK87dAy49UKuBznPIlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614208;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=OyHqWRc58n4/6d0O4s8Rue/hntv8LQe4Txn9zE8d5NM=;
	b=YJyd0piGGfGFyOiULCeB94wpyw1myEaugp1zYxFEmQE7t8JoZqR+qSQiH75NLRRiJzT3
	 WrFiPEZUof98vI+i5tpRnYe6AaQFF+3dj39Aqy/pIUhmB+VbsyfDuKfpSEmo3HAS+6Zpw
	 1kI0Iq8s9R85d1V6G2YKNQzd3yvh/8z7shlD7rWFz8DdGnPnFWzizmTW3h9N8g/zMF2L0
	 9gXv+zkjYCDRxXEp3MIikLq9S0HrCQiM4+VDACIiNDzTSbpC2ChoDFdq2F5tINfpvUnx6
	 ooL6aO8dUV+OcJNQkXDHeP7uACBzQkynAWlN4/HIsf59WK+TZVb4QgpN46tRrU1eU8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=WQMscGv1;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7D69606A32F;
	Fri, 18 Dec 2026 17:16:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7D69606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=WQMscGv1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797614205;
	bh=OyHqWRc58n4/6d0O4s8Rue/hntv8LQe4Txn9zE8d5NM=;
	h=From:To:Cc:Subject:Date:From;
	b=WQMscGv1roWii8zt3Ks8574iYlJGsmw2js9UydH25jQ86i6TNHDAUumswFSPT0dy7
	 GU9W61Z3R5pO39sOAl0N7pYNBaLsciHqiiwKTRJuvqKes0XK5sZWF2Mljvp7vHPlG+
	 F2q7o0ad60JvzOXknbI+JXAAabrBoaE4hUFpJFPq+CkHh2Oc8nciYmz/r38DlHA1Bg
	 pzmKkmeqFGr+ekdXN4Ra52Jk9pPwpUiMb5BB2nHlv9OY+x9qDJhYt16GNsP7oWlRNZ
	 NoS705DgavrIDFFCoB1Q4OAMn+AdXkm4m3dX4wB5CZ18L/O+PfyWBk7B9F4AX27W0w
	 2Axls+Fs5CduQ==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jrZ7x4tNKzhZR;
	Fri, 18 Dec 2026 12:16:45 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: juri.lelli@redhat.com,
	peterz@infradead.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org,
	keisuke.nishimura@inria.fr,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	longman@redhat.com,
	ridong.chen@linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	cgroups@vger.kernel.org,
	bigeasy@linutronix.de,
	clrkwllms@kernel.org,
	rostedt@goodmis.org,
	linux-rt-devel@lists.linux.dev,
	oleg@redhat.com,
	brauner@kernel.org,
	void@manifault.com,
	arighi@nvidia.com,
	changwoo@igalia.com,
	sched-ext@lists.linux.dev
Subject: [RFC PATCH v17 00/51] sched/deadline: bandwidth accounting fixes and selftests
Date: Fri, 18 Dec 2026 12:15:52 -0500
Message-ID: <cover.1797611986.git.mathieu.desnoyers@efficios.com>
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

Hi Juri, Peter,

This is the rest of "sched/deadline: bandwidth accounting fixes and
selftests" (v16 [1]). Juri proposed to split v16, and Peter agreed. The
fixes that need no design decision went out as a series of their own,
the Xmas edition [2]. This series applies on top of it, on tip
sched/core at commit af472be82873 ("sched/numa: Only pick a fair task
as a swap partner"). It keeps the version count of v16. It is an RFC
because design questions are still open.

It goes to Juri and Peter, with lkml in Cc. Others get this cover
letter and the patches below:
- the maintainers of cpuset: 4, 5, 13 to 16, 18 to 20, 28, 31, 32 and
  42;
- the maintainers of the selftests: 3, 10 to 12, 21, 33, 40, 41, 48,
  49 and 51;
- the maintainers of kernel/exit.c: 45;
- the maintainers of PREEMPT_RT: 39 and 44;
- the maintainers of sched_ext: 50;
- Keisuke: 2, the fix to his patch 1.
Anyone who wants the whole series in Cc of the next versions can ask
me.

Most of these bugs are in the bandwidth accounting. A root domain can
count a task where the task does not run, or drop its bandwidth. It
then admits deadline tasks beyond its capacity, or refuses tasks that
would fit. This happens at a rebuild of the root domains, at a cpuset
attach, at a CPU offline and at a cpuset partition change. Other bugs
give a task the wrong runtime after a change of its parameters.

Three outcomes are worse:
- With isolcpus=domain and admission control off, a rebuild would hit
  its BUG_ON() (patch 23). Found by reading.
- A throttled task with migration disabled is moved off a CPU that
  goes offline. Two warnings fire, and the offline hangs (patch 25).
  Reproduced on PREEMPT_RT.
- A task moved off an offline CPU can keep a mask with no active CPU.
  A later offline then reaches BUG() in select_fallback_rq() (patch
  26). Reproduced on PREEMPT_RT, with the rest of this series. On tip
  sched/core, the reproducer shows the mask with no active CPU.

Patches 1 to 3 are new. Patch 1 is Keisuke Nishimura's v2 [3], as he
posted it. Patch 2 is my fix to it. It stays a separate patch, so that
Keisuke and Juri can decide whether to fold it. Patch 3 is Juri's test
for patch 1 [4].

The groups
==========

The patches come in groups, one per theme. A group of fixes ends with
its test cases.

The affinity checks with an offline CPU (1-3):
 1  Check the mask of a deadline task against the active CPUs of its
    root domain. From Keisuke.
 2  Also require the offline isolated CPUs in that mask.
 3  Add two test cases. From Juri.

The rebuild of the root domains' accounting (4-12):
 4  Keep the bandwidth of departed tasks across a rebuild. A departed
    task left the class, or died, before its 0-lag time.
 5  Rebuild the accounting from the task list, also without cpusets.
 6  Leave a sugov kthread out of a bandwidth move.
 7  Record the root domain that holds a task's bandwidth. This replaces
    Juri's fix 1/4 [5], which Ingo dropped from sched/urgent.
 8  Admit a sleeping task in the root domain it runs in.
 9  Leave out of a rebuild a dead task that released its bandwidth.
 10 Add deadline_rebuild_test.
 11 Skip the hotplug cases of deadline_bw_test under sched_ext.
 12 Add 8 test cases to deadline_bw_test.

cpuset attach (13-21):
 13 Move a task's bandwidth only where an attach made room for it.
 14 Wait for an attach before rebuilding the sched domains.
 15 Make a policy change of a deadline task, or to deadline, wait for
    a cpuset attach.
 16 Give back the bandwidth an attach did not move.
 17 Add dl_task_bw_reserve_cpu(). No functional change.
 18 Make sched_setaffinity() of a deadline task wait for a cpuset
    attach. First part of the fix of patch 20.
 19 Keep a rebuild out of sched_setaffinity() of a deadline task,
    without cpusets. Patch 18 does that with cpusets.
 20 Reserve an attach's bandwidth in the root domain each task moves
    to. Second part of the fix.
 21 Add 25 test cases.

The root domain of a task, with partitions and isolcpus=domain (22-33):
 22 Find the CPUs isolated at boot with HK_TYPE_DOMAIN_BOOT in a
    rebuild.
 23 Count a task in the root domain it runs in, at a rebuild.
 24 Move a task's bandwidth to the root domain it runs in.
 25 Keep a migration-disabled task on its CPU at an offline.
 26 Give a task moved off an offline CPU a mask with an active CPU.
 27 Keep a task in the root domain that counts its bandwidth.
 28 Add the cpuset helpers of the check of patch 29. No functional
    change.
 29 Refuse an offline that moves a task to another root domain.
 30 Add dl_task_keeps_root_domain(). No functional change.
 31 Refuse a write to cpuset.cpus that moves a deadline task to
    another root domain.
 32 Refuse, or make invalid, a partition change that does the same.
 33 Add 46 test cases.

extra_bw (34):
 34 Count only the active CPUs when a change of total_bw is spread
    over extra_bw.

Parameter changes (35-41):
 35 Cancel the replenishment timer with the parameters.
 36 Record the start of the period. No functional change.
 37 Throttle a task queued with no runtime before its deadline.
 38 Add the flag dl_new_params. No functional change.
 39 Check the new parameters of a task blocked on an rt_mutex. No
    functional change: nothing sets the flag yet.
 40 Apply new parameters to the period in progress, and keep the debt.
 41 Add 18 test cases.

Departed tasks across a rebuild (42-48):
 42 Add cpuset_cpus_allowed_rcu(), for a caller that holds the rq
    lock. No functional change.
 43 Count a task that departs while a rebuild walks the tasks.
 44 Count again a departed task that a boost brings back.
 45 Keep a reaped deadline task in a rebuild.
 46 Count a task that departs as its CPU goes offline.
 47 Warn when a runqueue keeps the bandwidth of a task out of the
    class.
 48 Add the test case of this group.

Priority inheritance can trigger the bugs of patches 43 and 44. Both
fixes are in the accounting, so they stay in this series.

The rest (49-51):
 49 Move the helpers of the three deadline selftests to a header.
 50 Make the dl server admissions of debugfs and sched_ext wait for a
    rebuild of the accounting.
 51 Add a test case for patch 30: a cpuset mask that takes out a
    boosted departed task.

Questions
=========

Juri and Keisuke, should patch 2 be folded into patch 1?

Peter, two questions on the cost of the rebuild:
- Patch 4 clears all the root domains in one section, under one global
  lock with interrupts off. tip sched/core clears one root domain at a
  time, under the lock of that root domain. The lock of patch 4 is the
  lock of the departed tasks. A rebuild holds it for the whole clear,
  so that a release never sees a clear half done. Departures and
  releases in every partition wait for it. The clear itself is as on
  tip. It puts back the bandwidth of the dl servers one CPU at a time,
  and each of these updates every CPU of the root domain. So its cost
  grows with the square of the size of a root domain. Is one lock
  acceptable?
- Patch 5: once a task holds deadline bandwidth, every rebuild walks
  every thread under tasklist_lock. Without PREEMPT_RT, preemption is
  off for the walk. With 10000 threads in a 64-vCPU guest, a rebuild
  that walks took up to 1.2 ms. A suspend runs one rebuild per CPU. Is
  this cost acceptable?

Juri, your Reviewed-by from v16 is on patches 9, 14 and 35. Their code
is as in v16. 14 and 35 changed only in their messages. 9 changed in
its message and in one comment. That comment now gives its claim
first, and has one more clause. Does your tag still hold on these
three?

Juri, questions on the design:
- Patch 4: a cpuset write can put the recorded CPU of a departed task
  in a new partition root. A CPU offline that makes a partition invalid
  can also move that CPU, to the root domain of the parent partition.
  The rebuild then counts the task there, with no test for room. Over
  capacity, extra_bw of these CPUs wraps below 0, and a
  SCHED_FLAG_RECLAIM task can reclaim too much. tip sched/core drops
  that bandwidth. Should patch 4 drop it too?
- Patch 5 removes nr_deadline_tasks. It keeps the refusal of a policy
  change of an exited deadline task, so that sched_setattr() still
  returns ESRCH. The comment of the refusal gave as its reason a
  second decrement of nr_deadline_tasks. Is the refusal still needed?
- Patch 23: during a rebuild, a wakeup or a migration can move a task
  between the default root domain and another one. The task stays
  counted in the old one. It then runs in one root domain while the
  other one counts it, until its next wakeup (from patch 24 on), move
  or rebuild. By reading, two more races open the same window:
  - Patches 24 and 44 write and read the recorded CPU and dl_bw_gen
    with no ordering between them. A reader can pair an old CPU with a
    new dl_bw_gen.
  - Patch 27 reads the span of a root domain that a rebuild changes.
  Is that window acceptable?
- Patch 27: with isolcpus=domain, a wakeup during a rebuild can send a
  housekeeping task to an isolated CPU. That wakeup can come after the
  walk of the rebuild, and so can a later migration. Either one then
  moves the bandwidth to the root domain of the isolated CPUs, with no
  test for room. Should that move be skipped, or test for room?
- Patch 32: a cpuset write that splits a root domain does not test the
  room of the new one, as today. In a test, the new one counted 125%
  of its capacity. A test for room would refuse partitions that every
  kernel accepts so far. Is that acceptable?

Waiman, questions on cpuset:
- Patch 27: an offline can leave a deadline task no active CPU in its
  root domain. The task then gets the CPUs of that root domain until
  the cpuset update, even outside its cpuset. Is that acceptable?
- Patch 29 runs its check before the cpuset hotplug update. So the
  helpers of patch 28 predict that update, but not its order. With
  nested partitions, patch 29 can then refuse an offline that keeps
  each task in place. Would you prefer cpuset to offer a dry run of
  that update?
- Today, cpuset updates a parent partition before its children at a
  hotplug event. So an offline can leave a parent partition valid with
  tasks and no CPU, until the next hotplug event (CC_NESTED in patch
  33). Patch 29 has to predict that outcome. Is that state intended?
- Patch 31 tests the mask that a deadline task would get, within its
  user affinity. So a write to cpuset.cpus that only adds CPUs can
  fail with EBUSY. Moving the task to a cpuset in the other root
  domain works. Is EBUSY acceptable for such a write?
- Patch 32 refuses with EBUSY an isolated partition root that gives
  housekeeping CPUs back to a parent that is not isolated. A task of
  the parent that keeps only these CPUs moves to no other root domain.
  Making the partition root a member first works. Is EBUSY acceptable
  there?
- Patch 32: if Juri finds a root domain over its limit after a split
  not acceptable, should the partition be invalid? With which reason?
- Patch 42 adds cpuset_cpus_allowed_rcu() for a caller that holds the
  rq lock. It calls guarantee_active_cpus() under RCU alone. The
  comment of that function asked for callback_lock or cpuset_mutex,
  and patch 42 changes it. Under RCU alone, effective_cpus can be
  empty for a moment. guarantee_active_cpus() then goes on to the
  parent. Outside a rebuild, the helper can still return the CPUs of
  the old cpuset (see "Known limits"). Is this helper acceptable?

Known limits
============

These limits stay open, next to those of the questions above. The
message of the patch named explains each limit marked (*).

A root domain can count a task where the task does not run, or drop
its bandwidth. It can then admit deadline tasks beyond its capacity:
- 4 (*): by reading, a rebuild can still drop the bandwidth of a
  departed task. This needs sched_setattr() to make a task on the last
  CPU of a root domain a deadline task, after the offline check of that
  CPU. The task must then depart before the rebuild.
- 19 (*): on arm64 with allow_mismatched_32bit_el0,
  relax_compatible_cpus_allowed_ptr() and compat_elf_check_arch() check
  the span in execve(). They hold neither cpuset_mutex nor
  dl_accounting_mutex.
- On arm64 with 32-bit tasks that run only on some CPUs, by reading,
  the series does not apply task_cpu_possible_mask() everywhere:
  - Patch 27 gives up the root domain when one of its CPUs cannot run
    the task, even if another one can. The task then runs in another
    root domain. This needs a suspend, admission control off, or a
    task of the top cpuset whose user affinity holds only the CPU going
    offline.
  - Patch 31 tests CPUs that the task cannot run on. A write can then
    pass the check and still take the task out of its root domain. A
    write that keeps the task in its root domain can also fail with
    EBUSY. A task of the top cpuset can get CPUs outside the mask that
    the check tests.
  - At an offline, __select_fallback_rq() can move a task out of its
    root domain. This needs a root domain with a CPU the task cannot
    run on. The cpuset.cpus of the task must hold no CPU of its
    parent. Its user affinity must hold only the CPU going offline.
  - An attach can race with a forced change of the mask in execve().
    The task then runs in a root domain that did not reserve its
    bandwidth (patch 20). Patch 24 moves the bandwidth there, with no
    test for room.
- 20: by reading, sched_setaffinity() waits for an attach only for a
  task with the SCHED_DEADLINE policy. A departed task that a boost
  brings back has another policy. Its mask can then change between the
  reservation of an attach and the move.
- 23 (*): on cgroup v1, a mask can span more than two root domains.
- 24 (*): a task's bandwidth follows it with no test for room.
- 28: by reading, the offline check misses the split of a root domain
  on cgroup v1. There, two load-balanced cpusets that share a CPU form
  one root domain. The offline of that CPU splits it in two, and
  nothing tests the room of the new ones. tip sched/core does the
  same.
- 29 (*): the new check is skipped during a suspend, and with
  admission control off.
- 29 (*): by reading, the offline check misses three cases:
  - a task that enters a partition left valid with no CPU;
  - a task made a deadline task during the offline;
  - a child forked into the cgroup during the offline.
- 31: by reading, a partition change that takes CPUs from the top
  cpuset can leave a task of the top cpuset in the new partition. This
  needs an offline CPU in the user affinity of the task.
- 31 (*): by reading, the check misses a boost that starts after it.
  The check accepts any mask for a departed task that is not boosted. A
  later boost brings the task back into the class. Its bandwidth then
  follows it with no test for room.
- 32 (*): a write of "member" to cpuset.cpus.partition is not checked.
  cpuset always allows it, and it is the way out of a refused change.
- 32 (*): by reading, a write that makes a partition root invalid does
  not check its siblings.
- 32 (*): the check estimates the CPUs that a partition gets. By
  reading, a wrong estimate can let a write move a deadline task out
  of its root domain. These writes can do it:
  - a write that makes a root partition give back to its parent the
    CPUs of an isolated child partition;
  - a write that makes a remote partition invalid.
- 32 (*): by reading, a valid partition can take more CPUs from its
  parent at a CPU online or at an update of its parent. Nothing checks
  this. A deadline task of the parent can then leave its root domain.
- 32 (*): by reading, one write can make a root partition take CPUs
  from its parent and give it others. A deadline task of the parent can
  then move to a CPU that isolcpus=domain isolates. Its bandwidth
  follows it there with no test for room.
- 32: by reading, at a CPU online, the check sees the new CPU in the
  span of def_root_domain. The rebuild at the end of the hotplug
  update then moves it to the root domain of the top cpuset. A
  deadline task counted in def_root_domain that keeps only that CPU
  moves with it.
- 42 (*): by reading, as on tip, another task can make a child a
  deadline task before cgroup_post_fork(). If the child's mask has no
  active CPU, a rebuild then counts it with the CPUs of the top cpuset.
- 42 (*): by reading, cpuset_cpus_allowed_rcu() can return the CPUs
  of the old cpuset of a task, outside a rebuild. The bandwidth of the
  task then stays in the root domain of the old cpuset until its
  release. Patches 44 and 45 reach this case, through
  dl_task_count_cpu().
- 45 (*): by reading, sched_setaffinity() can change the mask of a
  boosted exited task while a rebuild reads it.
- The XXX in dl_bw_capacity() stays. The default root domain admits a
  task against the capacity of all its active CPUs, not of the CPU the
  task runs on.

A root domain can release a bandwidth too early, and admit a task
before there is room:
- 40 (*): when sched_setattr() lowers the bandwidth of a task, a task
  admitted into the freed bandwidth can miss a deadline close to the
  change.
- A cpuset attach frees the bandwidth of a task in the root domain it
  leaves at once, up to one period too early [8].

A root domain can refuse what would fit:
- 4 (*): a task that comes back in another root domain has its old
  bandwidth removed after the admission.
- 24 (*): by reading, a task can move to the destination root domain
  of a cpuset attach before the attach reserves room there. The test
  for room then counts the task twice, and the attach can fail with
  EBUSY.
- 28: by reading, the offline check does not see the tasks of a child
  cgroup that has no cpuset controller. cpuset does not see them
  either, and keeps their partition valid with no CPU. The check
  predicts that they take the CPUs of the parent instead. It can then
  refuse an offline that moves no deadline task.
- 31: by reading, a write to cpuset.cpus that makes an invalid
  partition valid again can get EBUSY. This needs isolcpus=domain and
  cpuset.cpus.exclusive set. The check tests the CPUs that a member
  would get, not the exclusive CPUs that the partition gets. Writing
  cpuset.cpus.partition again makes the partition valid.
- 32 (*): a write that moves no deadline task can get a new outcome. A
  write gives partition root P new CPUs, which would make an invalid
  child partition valid. When the child's task runs on these CPUs, the
  write succeeds and the child stays invalid. Two writes reach the
  state asked for: give P the CPUs, then make the child a partition
  root.
- 32 (*): a write can give a partition root new CPUs that cpuset
  cannot give it, and drop others. It can get EBUSY. The check counts
  the new CPUs as taken from the parent.
- 32 (*): a write to cpuset.cpus.exclusive of a member with an empty
  cpuset.cpus can get EBUSY when it makes a partition below it invalid.
  The check sees no CPU for that partition.

A task can get the wrong runtime or deadline:
- 35 (*): by reading, a stalled replenishment timer handler can leave
  the timer armed after a change to SCHED_OTHER. A return to the class
  can then get the refill of the old reservation.
- 39 (*): a deboost of a blocked task requeues its waiter with an
  unchecked deadline.
- 40 (*): with a constrained deadline, a job that already used the new
  dl_runtime ends at the change.
- 40 (*): with a constrained deadline, a task that keeps no runtime at
  the change waits at least dl_period after the release of its job. It
  can lose up to one dl_period of service.
- 40 (*): changing a constrained dl_deadline back and forth delays the
  next period. Only a cap of about 146 years bounds the delay. The
  bandwidth of the task stays counted meanwhile, also after it leaves
  the class.
- 40: by reading, a sleeping deadline task that is boosted keeps its
  own deadline at its wakeup. A debt can move that deadline to a later
  time. The task then waits longer behind tasks with an earlier
  deadline.
- A task moved while runnable keeps its runtime and deadline in the
  root domain it arrives in (Example 3 of [9]).

One wait cannot be interrupted:
- 18 (*): no signal ends the wait of the second mask update of
  sched_setaffinity(), after a race with a cpuset update. The update
  must bring the mask back into the cpuset.

The selftests assume a host like the test guests:
- They read some lists of CPUs from sysfs into 4 KiB buffers. On a
  large system, a longer list is cut without notice.
- Some cases assume the default limits of sched_rt_runtime_us and of
  the fair server. With a tighter limit, they fail, not skip.
- The timing cases of deadline_bw_test need the HRTICK_DL feature. It
  is off by default without CONFIG_HRTIMER_REARM_DEFERRED, as on arm64,
  arm and powerpc. These cases can fail there.
- On CPUs of different capacity, hotplug_departed (patch 12) can fail
  where it should skip.
- The case of patch 48 (pi_deboost_during_rebuild) assumes that 18ms of
  CPU time uses 18ms of runtime. Below full CPU speed, the kernel
  scales the runtime used. So on bare metal, the case can fail.

Other series
============

The series [6] is "sched: Fix the sysrq-n resets and the rt/dl wait
statistics". It applies on the Xmas series with no conflict. On this
series, it conflicts with patch 49. Its patch 7 adds a case to
deadline_switch_test.c, and patch 49 moves report() to
deadline_util.h. Fixup: keep the new case, and drop the local
report().

A note for the merge: Guopeng Zhang's fix [7] adds an argument to
tasks_nocpu_error(), and patch 32 adds a call to it. The second one
applied must update that call.

Backporting
===========

Every fix from patch 4 on carries Cc: stable, but patch 40. So do the
preparation patches 17, 28, 30 and 42. Patches 36, 38, 39, 47 and the
test patches do not. Patch 40 changes what sched_setattr() does for a
running task, and its rules are still open for review, so it stays out
of stable. Patch 1 is Keisuke's as posted, with no Cc: stable. Patch 2
fixes it, and has none either.

These patches with Cc: stable are over 100 lines, with the context:
4, 5, 7, 8, 13, 16 to 18, 20, 23, 24, 27 to 32, 43 to 46 and 50.
Patches 4, 5, 7, 20, 27, 28 and 32 are over 400 lines each.

The order between the patches. "Applies" was checked with git apply:
- Patches 4 to 32 go together. They apply on top of the Xmas series.
  Patch 4 changes the admission check of Xmas patch 9.
- Alone, Xmas patch 9 can still admit beyond capacity. A task that
  moved while out of the class holds its old bandwidth in another root
  domain. Patch 4 closes this case.
- Patches 25 and 26 also apply on tip sched/core alone.
- Patch 35 applies on top of patches 4 to 7. Patches 36 to 40 apply on
  top of patches 4 to 7 and 35. Patch 40 needs patches 36 to 39.
- Patches 37 and 50 apply on tip sched/core alone. Patch 50 also needs
  dl_accounting_lock(), from patch 5, to build.
- Patches 34 and 42 to 46 come after patches 4 to 32. Patch 43 needs
  patch 42. Patch 46 closes a window that patches 4 to 45 leave open,
  so a backport of these patches needs it.

A backport of patch 4 should also take patch 1 of [6]. Without it,
sysrq-n moves the 0-lag time of a running deadline task far ahead:
ten times the uptime for a task of 100us every 1ms. Until then, the
root domain keeps the task's bandwidth, and can refuse new deadline
tasks with EBUSY. On tip sched/core, the next rebuild drops that
bandwidth. From patch 4 on, the rebuild keeps it.

The messages of patches 6, 7, 14, 15, 32 and 50 name the commits that
older trees need.

Testing
=======

On the base above with the Xmas series, in QEMU guests:
- Each patch builds kernel/sched with no warning. This holds with and
  without CONFIG_CPUSETS.
- The last patch builds with no warning with proxy execution, with
  PREEMPT_RT and without CONFIG_CPUSETS. The selftests build with no
  warning.
- The three deadline selftests ran in five guests. No case reported
  "not ok". The cases that reported "ok", per guest:
  - with proxy execution: 172;
  - with PREEMPT_RT: 172;
  - booted with isolcpus=domain,2: 172;
  - booted with isolcpus=domain,2, with PREEMPT_RT: 172;
  - without CONFIG_CPUSETS: 163.
  No guest printed a WARNING, a BUG, a hung task or a stall.
  hotplug_isolated (patch 3) skips under isolcpus=domain and without
  CONFIG_CPUSETS.
These runs used the code of this series. Only comments changed since.

The test patches say which cases fail without which fix. The messages
of the fixes with no test case say how the bug was found.

Not tested: cgroup v1 cpusets, threaded cgroups (one case apart), and
CPUs of unequal capacity.

Changes since v16
=================

The Xmas series [2] holds v16 patches 1 to 10, 42 and 43. v16 patch 11
is patch 1 of [6]. The other v16 patches are here:
- v16 12 to 32 are now 4 to 24;
- v16 33 to 41 are now 27 to 35;
- v16 44 to 58 are now 36 to 50.
Patches 1 to 3, 25, 26 and 51 are new. These changed:
- 10: a task shows S in /proc before schedule() takes it off its
  runqueue. A case that then made it a deadline task started a period
  for it, and its total_bw check could fail. The test now also reads
  /proc/<pid>/wchan, and waits until the task is off its runqueue. The
  Sashiko AI review of v16 found this.
- 12: hotplug_departed skips if its CPU offline ends near or past the
  0-lag time of its task. The case would then pass without testing the
  rebuild. The Sashiko AI review of v16 found this. deadline_bw_test
  gets the fix of 10, in proc_state_of(), in the Xmas series [2].
- 20: in cgroup v2, an attach between cpusets with the same effective
  CPUs and memory nodes changes no mask. It now reserves no bandwidth.
  Before, a failed reservation could refuse with EBUSY a move that
  changes nothing. The Sashiko AI review of v16 found this.
- 21: move_vs_rebuild fails, and no longer skips, if rewriting
  sched_rt_runtime_us with its own value gets EBUSY. That error means
  that a root domain counts more bandwidth than it has. The Sashiko AI
  review of v16 found this.
- 21 and 41: nine cases of v16 patches 29 and 49 test fixes now in
  the Xmas series. They moved there, with the helpers they need.
- 22: the CPUs isolated at boot can all be offline. A task allowed only
  on them now gets the active CPUs of the default root domain. Before,
  a rebuild at this patch would hit the BUG_ON() of
  dl_add_task_root_domain(). Patch 23 replaces this code. The Sashiko
  AI review of v16 found this.
- 23: proxy execution can queue a task on the CPU of a mutex owner. A
  rebuild now tests p->is_blocked for such a task, not blocked_on. A
  mutex unlock clears blocked_on before its wakeup takes p->pi_lock. So
  the rebuild could count such a task on the CPU of the owner, out of
  its mask. The Sashiko AI review of v16 found this.
- 24: the comment and the message now give the reason why a move
  waits for the walk of the task list. No root domain counts a task
  that the walk has not reached yet. A move could then count it in a
  root domain that never admitted it, with no test for room.
- 25 and 26: new fixes of CPU offline (see above). The Sashiko AI
  review of v16 found the bug of 26.
- 27: it builds on 26. 26 now gives the task a new mask, and 27 only
  adds the rule that keeps the task in its root domain. Its message
  named two cases that leave a task no active CPU in its root domain:
  a suspend, and an offline without admission control. There is a
  third. A task of the top cpuset can have a user affinity that holds
  only the CPU going offline, while its root domain keeps other CPUs.
  The task then loses its user affinity.
- 28, 29 and 30: the checks no longer test the policy of a task. 28
  tests the class, 29 and 30 test the bandwidth (dl_bw). A task that
  left the class keeps its bandwidth until its 0-lag time. A boost
  from a deadline waiter brings it back into the class, and its root
  domain counts it again. An offline or a cpuset write could take such
  a task out of its root domain. The Sashiko AI review of v16 found the
  same cause in the three checks. At an offline, cpuset does not
  change the mask of a task of the top cpuset. 28 now handles such a
  task as one that cpuset gives no new CPUs. The Sashiko AI review of
  v16 found this too.
- 31 and 32: the cost of the checks grew with the square of the depth
  of a chain of cpusets. The Sashiko AI review of v16 found this. The
  checks now give each cpuset a trial mask, dl_trial_cpus, computed
  from the trial mask of its parent. The walk skips a cpuset whose mask
  stays the same, with the cpusets below it. So a write costs one step
  per cpuset whose mask changes. The message of 32 also says that the
  check skips a write which makes a member a partition root with the
  same CPUs. 32 now also checks a write to a cpuset above a remote
  partition. A write to cpuset.cpus.exclusive of a member can make a
  remote partition below it give CPUs back, or make it invalid. The
  check computes the new exclusive CPUs of each cpuset below, from the
  top down. So it also checks partitions two or more levels below. The
  Sashiko AI review of v16 found these writes.
- 33: three new cases. hotplug_top_pinned_kept tests the top cpuset
  case of 28. remote_exclusive_gives_back_refused and
  remote_exclusive_invalidate_refused test the remote partitions of 32.
  They failed on v16 and pass with v17. gives_back_case() read the
  housekeeping root domain through a CPU that the case isolates. It
  now reads it through a CPU that no cpuset of the case takes. The
  Sashiko AI review of v16 found this.
- 40: three changes.
  - dl_entity_overflow() could report an overflow where there is none,
    when the deadline is far ahead. A constrained task then got up to
    2^44 ns of runtime. The Sashiko AI review of v16 found this. In
    v16, a reproducer reached it through a deboost. The next change
    removes that path. By reading, a task still gets there when it
    changes its constrained dl_deadline back and forth while it waits.
    When the deadline is at least dl_deadline ahead,
    dl_entity_overflow() now checks the product of the time left and
    dl_runtime. If it does not fit in an s64, it reports no overflow.
  - The first enqueue after a deboost fits the period of the task to
    the new parameters. sched_setattr() does the same for a task that
    is not boosted. Before, the next period could stay where the old
    parameters put it: 43 days ahead in a reproducer.
  - The task now records the release of its job. A change to a
    constrained deadline counts from that release, not from the
    deadline.
- 41: the comments of deadline_widened_asleep and period_shrunk_running
  gave wrong times. They now match the code. In
  constrained_gap_change_running, the main thread starts the deadline
  task H, then the deadline task T. It now waits more than a period
  after H is ready, before it starts T. Without the wait, a delay of
  the main thread could cut the runtime of H, and the case could fail.
  The Sashiko AI review of v16 found this.
- 50: it also names this commit in a Fixes: tag:
  commit 97e1c7d467d0 ("sched_ext: Attach fair_server before tasks fall back to fair on disable")
  It added the attach of the fair server at a sched_ext disable, which
  this patch locks. The Sashiko AI review of v16 found this.
- 51: new. The case pi_departed_mask_refused tests the bandwidth check
  of 30, through the cpuset.cpus write of 31. It failed in each run
  when 30 tested the policy, as in v16, and passed when 30 tests
  dl_bw.
- These messages now state more limits:
  - 4: a CPU offline that makes a partition invalid can also move the
    recorded CPU of a departed task.
  - 12: on CPUs of different capacity, hotplug_departed can fail where
    it should skip.
  - 24: a move during a cpuset attach can count the task twice in the
    test for room.
  - 31: the check misses a boost that starts after it.
  - 35: a stalled timer handler can leave the timer armed after a
    change to SCHED_OTHER. A return can then get the old refill.
  - 40: a constrained task that keeps no runtime at a change can lose
    up to one dl_period of service.
- All patches: messages and comments give the claim first, and the
  locking and the return value last. Juri's comment on v16 02 asked
  for this order.

How this was developed
======================

Patch 1 is Keisuke's, with its message. Patch 3 is Juri's, with its
message. An LLM coding assistant wrote the rest, under my direction
and review.

[1] https://lore.kernel.org/all/cover.1797258819.git.mathieu.desnoyers@efficios.com/
[2] https://lore.kernel.org/all/cover.1797608828.git.mathieu.desnoyers@efficios.com/
[3] https://lore.kernel.org/all/20261218002631.799257-1-keisuke.nishimura@inria.fr/
[4] https://github.com/jlelli/linux, branch tests/dl-offline
[5] https://lore.kernel.org/all/20261103-b4-sched-dl-bw-fixes-v1-1-dd761fe005b4@redhat.com/
[6] https://lore.kernel.org/all/20261210144311.615876-1-mathieu.desnoyers@efficios.com/
[7] https://lore.kernel.org/all/20261111134250.16852-2-guopeng.zhang@linux.dev/
[8] T. Cucinotta, L. Abeni, "Migrating Constant Bandwidth Servers on
    Multi-Cores", RTNS 2021, section 4
[9] S. Tang, J. H. Anderson, L. Abeni, "On the Defectiveness of
    SCHED_DEADLINE w.r.t. Tardiness and Affinities, and a Partial Fix",
    RTNS 2021, https://doi.org/10.1145/3453417.3453440
v16: https://lore.kernel.org/all/cover.1797258819.git.mathieu.desnoyers@efficios.com/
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

Juri Lelli (1):
  selftests/sched: Test deadline affinity checks with an offline CPU

Keisuke Nishimura (1):
  sched/deadline: Use active CPUs of root domain for DL affinity checks

Mathieu Desnoyers (49):
  sched/deadline: Count the offline isolated CPUs in the affinity checks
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
  sched/deadline: Keep a migration-disabled task on its CPU at an
    offline
  sched/deadline: Give a task moved off an offline CPU an active mask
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
  selftests/sched: Test a cpuset mask that takes out a boosted departed
    task

 include/linux/cpuset.h                        |    35 +-
 include/linux/sched.h                         |    72 +
 include/linux/sched/deadline.h                |    46 +-
 kernel/cgroup/cgroup.c                        |     3 -
 kernel/cgroup/cpuset-internal.h               |    29 +-
 kernel/cgroup/cpuset.c                        |  1394 ++-
 kernel/exit.c                                 |     2 +
 kernel/sched/core.c                           |   161 +-
 kernel/sched/deadline.c                       |  2374 +++-
 kernel/sched/debug.c                          |    24 +-
 kernel/sched/ext/ext.c                        |    40 +-
 kernel/sched/sched.h                          |    16 +-
 kernel/sched/syscalls.c                       |   226 +-
 kernel/sched/topology.c                       |    13 +
 .../selftests/sched/deadline/.gitignore       |     1 +
 .../testing/selftests/sched/deadline/Makefile |     4 +-
 .../sched/deadline/deadline_bw_test.c         | 10384 +++++++++++++++-
 .../sched/deadline/deadline_rebuild_test.c    |   634 +
 .../sched/deadline/deadline_switch_test.c     |    36 +-
 .../selftests/sched/deadline/deadline_util.h  |   106 +
 20 files changed, 15045 insertions(+), 555 deletions(-)
 create mode 100644 tools/testing/selftests/sched/deadline/deadline_rebuild_test.c
 create mode 100644 tools/testing/selftests/sched/deadline/deadline_util.h


base-commit: af472be82873f9e0f184a44ec22aabb3a88c9577
prerequisite-patch-id: 46bca338d1c41da88ff2b37afae53f07ebc3bab6
prerequisite-patch-id: 28aba556e17e1e3f60c76bad113eb1c502e7e384
prerequisite-patch-id: 909be94b78cf0992453b834b2dcf0cd50e25377e
prerequisite-patch-id: 563693f5464ead2249f4fbe9656d90a7c813784d
prerequisite-patch-id: 6aaff2386d63ba9dcb02ee1ecf3eb885ac1ffca1
prerequisite-patch-id: 8797b735cbabfb5769fac478f6e6bdfb84b11479
prerequisite-patch-id: 32c620d284ff366eb6d8559c0baa9114fd6dfbc8
prerequisite-patch-id: 6d5043a0a239bcff39019c8203a163fce05122f2
prerequisite-patch-id: 4fb997ca92af5148b140cb6fed28dec3bd561c8a
prerequisite-patch-id: 7b58523f2b11415b1926d90ce438e3c4d7d4d949
prerequisite-patch-id: 5b66e303f4f4213463bc8e531c1ca53f3ed3a17a
prerequisite-patch-id: 8d19acad6d138dfb233593f5f0c80d7b01a14e18
prerequisite-patch-id: 2b05a90a0e4141285ab02a0904457cdb33dc38e7
prerequisite-patch-id: c69780c6bc4727d4ed38ce632b34e08d2a634646
prerequisite-patch-id: 46fc73dc74066fcba7a2371bd02264d3dcd55caa
prerequisite-patch-id: e75c2a336c5f231af51f80516133c3dddb0e3676
prerequisite-patch-id: 6fe52e27e3a2ed658ea3083e05fbd3b7fdf30c91
-- 
2.47.3

