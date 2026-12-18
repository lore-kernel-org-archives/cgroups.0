Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608908;
	b=SndZNaTyr3JIf4+eJ+mmRnNRbzlLV7/1aI/HaxQoblyRi+0OtWpAF8suDcRG0zmzdd9Z
	 xdMvRv8ZsDNkACGP5ms3r+nCBLHdrx9eGsMHDN248wZmbXs3tq4YV0LGLpPXzkE5NZMf4
	 r84upRHtYiGve8qqgL4YMtWUQ/jqZwZQxdzQX/YFZlCMPRFruu57EcxFqTR0h4HuV1uRX
	 bkXy96vSXRILrSLnzURxHvWiv9OMBPy+YoKYTO6p6c0OmSd3voJ31ZSwful6R+LGnWeBC
	 zY6xwh7c6UZICBfpZckUJX3pQt6yjqc1XAHK5l2DbVWrOOfxqbsIoDN5jsyldxr1tmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608908;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=YjOrK21SAB5HcymFJlb+qhmSBjfNw72ALWT6ftMbmx8=;
	b=guwCdgUzJFM6bJuLb9trbB0W4ak3VNHr/wHzh3d9Xkyf+YxHc09MXP67NeufPO+CDrhu
	 lHrwLajDWsTFlQH9n2Mv+VxBMvUwFFA03ZnBrkG+7uztP8Rfb9k3cyhfo65el4QHBa9cF
	 Uzoy+A459vXCAcGIpV9u5ycgd1/bbtsysxOQmRQE3QBTa6S3jA1XKoygq3SmIg1NtcB3t
	 Rk44mmIMKT/yI3ocn5AaI8JNYQw1t+eqZs6UbP3pLU13X63ed8nTaRQuepQW4y46dDWJE
	 JpEgJZOodYekwAfLAMfxOBriV9M+DR9cMjJdO4vqb7S7TWaHTU7pSY1pWzBx9Y2CYzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=rMfBfiKC;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 904F9606A33B;
	Fri, 18 Dec 2026 15:48:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 904F9606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=rMfBfiKC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797608899;
	bh=YjOrK21SAB5HcymFJlb+qhmSBjfNw72ALWT6ftMbmx8=;
	h=From:To:Cc:Subject:Date:From;
	b=rMfBfiKC/xot6pE/tDRvy2R0B/LwYf78F1Jacqu8GsKIah4rsLqaSHFy14EIKnDlb
	 O+bkfTpApVCUuqdeSFQ4UTxhR4tb0E2d/YQxykX+4DdS4faKHjjmfGAFBWqn5oj7wF
	 DglKo8OeRm7KC0obvhi8WxThTHNzkqhyb1glTnb0B5Dj3G4WR+LE+3pP26smG7ixJO
	 LCEDfxsY7pbLgaDt/dfdEKaJ4aaCg7TFOycpKKyJfvDV+FMQiEaAQx6yFnPKDaNi5e
	 kwQ646mhPWSgLh/PElakUdm6vwv2Ka8ioDPTb3UM36C+NyaxcDnQpoboJfUAbYo0iq
	 fyVy8zy3ooBDQ==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jrX9v4Mp2zglC;
	Fri, 18 Dec 2026 10:48:19 -0500 (EST)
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
	brauner@kernel.org,
	keisuke.nishimura@inria.fr
Subject: [PATCH v1 00/17] sched/deadline: second bandwidth accounting fixes and selftests (Xmas edition)
Date: Fri, 18 Dec 2026 10:48:01 -0500
Message-ID: <cover.1797608828.git.mathieu.desnoyers@efficios.com>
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

Hi Ingo, Juri, Peter,

This series takes 13 fixes of SCHED_DEADLINE out of "sched/deadline:
bandwidth accounting fixes and selftests" (v16 [1]). It adds a fix from
Juri, a fix from Keisuke Nishimura [5], and two test patches. Juri
proposed this split in his reply to v16. The first series was split
out of the same work, and is in tip sched/core [2]. The 15 fixes apply
on tip sched/core as they are, and add about 350 lines. The rest of
v16 holds the design questions still under review. It is not in this
series. It will continue as an RFC series to Juri and Peter, with lkml
in Cc. Tell me if you want to stay in Cc of it.

The bugs:
- An rt_mutex owner can keep an exited task as its deadline donor.
  KASAN then reports a use after free (patches 1 and 3). Reproduced in
  a VM. Patch 2 is needed with patch 1: without it, each walk of the
  chain refills the boosted owners.
- A task boosted while it sleeps never runs again (patch 4).
  Found by reading, then reproduced in a VM. Patch 5 fixes a second
  bug in the same timer.
- A bandwidth sum can be truncated to 32 bits (patch 6).
- A task that leaves the class and comes back can get more than its
  bandwidth, or hold bandwidth it does not use (patches 7 and 9
  to 11).
  Patches 7 and 11 also fix a regression of the first series, from its
  commits dbb46475fc1e and 5582a6d907c9. They should reach the same
  release as these commits.
- A rebuild of the accounting leaves the bandwidth of the dl servers
  in the default root domain (patch 12). The writes to a fair server
  in debugfs can then fail with EBUSY.
- A task can keep more runtime than its parameters allow after a
  change of parameters (patches 13 and 14).
- A clear of dl_overrun without the rq lock can undo a change to
  another flag of the task, such as dl_throttled (patch 8).
- A CPU that goes offline and comes back online can stay in cpupri and
  cpudl of the root domain it left (patch 16). RT and deadline tasks of
  that root domain can then be placed on it.

Patch 15 adds nine cases to deadline_bw_test, for six of the fixes,
as Juri asked on v16. Each fails on tip sched/core and passes with
this series. Patch 17 is Juri's test for patch 16.

Patches 1, 2 and 17 are Juri's. Patch 16 is Keisuke's v2, with Juri's
Reviewed-by. Juri asked for patches 16 and 17 in this series.

Peter, patch 1 changes the rtmutex chain walk, and patch 2 changes
rt_mutex_setprio().

Changes since v16
=================

v16 patch 1 keeps its number. v16 patches 2 and 3 are now 3 and 4.
v16 patches 4 to 10 are now 6 to 12. v16 42 and 43 are now 13 and 14.
Patches 2, 5 and 15 to 17 are new. v16 patch 11, "sched: Keep the
exec_start of a running task in normalize_rt_tasks()", goes to [3], as
Juri asked. These changed:
- 1: Juri's patch replaces mine, "rtmutex: Pass a deadline donor
  change down the chain". It only keeps the walk going at a task with
  a deadline priority.
- 2: Juri's check in rt_mutex_setprio(). It skips the re-enqueue when
  the priority and the donor did not change.
- 3: the comment of dl_set_donor() is Juri's, as he wrote it. The
  message states one more limit, found by reading.
- 4: as Juri suggested, dl_task_timer() lifts the throttle of a boosted
  task that sleeps. It no longer refills the task from the parameters
  of its donor.
- 5: the check for a timer armed again was part of v16 patch 3. It is
  now a patch of its own, with Fixes: feff2e65efd8.
- 11: a departed task with an implicit deadline also keeps its
  deadline. Before, a constrained task could lose its deadline. It
  came back while asleep as an implicit task, then left again. The
  Sashiko AI review of v16 found this. The limits about the kept
  deadline are now in the comment above dl_release_params(), in
  Juri's words.
- 14: the message tells older stable trees, without ENQUEUE_CLASS,
  where the check goes.
- 15: the nine cases come from v16 patches 29 and 49, with the
  helpers they need.
- Messages and comments give the claim first, and the locking and the
  return value last, as Juri asked on v16 02. References to the rest
  of v16 are gone.

Order and backports
===================

Every fix carries Cc: stable. I added it to patch 16, with a note.
Checked with git apply on tip sched/core:
- Patches 1 to 4, 6, 7, 9, 10 and 12 to 17 apply alone.
- Patch 5 needs patch 4. Patch 8 needs patch 3. Patch 11 needs
  patches 3 and 7.
- Patch 3 also needs patch 1 to fix the bug, so a backport of 3, 8 or
  11 takes patch 1 too. A backport of patch 1 takes patch 2.
- A backport of dbb46475fc1e or 5582a6d907c9, from the first series,
  needs patches 7 and 11.
- Patches 3, 7 and 11 are over the 100 lines of the stable rules,
  with context. The messages of 3, 7 and 14 name what older trees
  need.

Alone, patch 9 can still admit beyond capacity, as tip sched/core
can. A task that moved while out of the class holds its old bandwidth
in another root domain. The rest of v16 closes that case.

Other series
============

The rtmutex series [4] conflicts with patch 1. Its patch 4,
"locking/rtmutex: Do not stop the chain walk at an owner whose top
waiter changed", removes the top waiter check. It keeps one check:
whether the owner still has a waiter. Patch 1 makes the walk go past
that check too, at a task with a deadline priority. Fixup: keep the
line of [4], and add the test of patch 1 to it:

	if (top_waiter && !dl_walk && !task_has_pi_waiters(task))
		goto out_unlock_pi;

Testing
=======

On tip sched/core af472be82873, in QEMU guests:
- Each commit builds kernel/sched, kernel/cgroup, kernel/locking and
  kernel/time with no warning. This holds with and without
  CONFIG_CPUSETS. The head also builds with PREEMPT_RT, with kmemleak
  and with KASAN. The selftests build with no warning.
- The nine cases of patch 15 fail on tip sched/core in 4 of 4 runs.
  They pass in every run with this series. The runs used guests with
  and without PREEMPT_RT.
- The test of patch 17 needs isolcpus=domain. Without patch 16, it
  failed in 2 of 2 runs. With patch 16, it passed in 5 of 5 runs, 3 of
  them with PREEMPT_RT.
- The full deadline selftests pass on this series. Lockdep was on, and
  no guest printed a WARNING or a BUG. They ran in 10 guests of 5 to 8
  vCPUs:
  - with proxy execution on (two guests) and off;
  - with PREEMPT_RT;
  - without CONFIG_CPUSETS;
  - booted with isolcpus=domain;
  - with kmemleak, which found no leak;
  - with KASAN, which reported nothing.
  move_cancelled, already in tip, skips: it needs
  CONFIG_RT_GROUP_SCHED.

How this was developed
======================

Patches 1 and 17 are Juri's, with their messages. The code of patch 2
is also Juri's. Patch 16 is Keisuke's, with its message. An LLM coding
assistant wrote the rest, under my direction and review.

[1] https://lore.kernel.org/all/cover.1797258819.git.mathieu.desnoyers@efficios.com/
[2] https://lore.kernel.org/all/cover.1795115075.git.mathieu.desnoyers@efficios.com/
[3] https://lore.kernel.org/all/20261210144311.615876-1-mathieu.desnoyers@efficios.com/
[4] https://lore.kernel.org/all/20261217184253.949709-1-mathieu.desnoyers@efficios.com/
[5] https://lore.kernel.org/all/20261218002507.799120-1-keisuke.nishimura@inria.fr/

Juri Lelli (3):
  rtmutex: Do not stop the chain walk early at a deadline task
  sched/deadline: Do not refill a boosted owner whose donor did not
    change
  selftests/sched: Test that an offline CPU stays out of cpudl

Keisuke Nishimura (1):
  sched/deadline: Do not register offline runqueues in cpupri/cpudl

Mathieu Desnoyers (13):
  sched/deadline: Hold a reference on the deadline donor of a boosted
    task
  sched/deadline: Lift the throttle of a task boosted while asleep
  sched/deadline: Do not refill a task whose timer was armed again
  sched/deadline: Do not truncate a bandwidth to 32 bits in
    __dl_add/sub()
  sched/deadline: Count the 0-lag time from the next period
  sched/deadline: Clear dl_overrun under the rq lock
  sched/deadline: Admit a returning task without the bandwidth it holds
  sched/deadline: Leave an active task alone in the inactive timer
  sched/deadline: Keep the deadline of a departed task
  sched/deadline: Clear the default root domain in a rebuild of the
    accounting
  sched/deadline: Cap the runtime left of a constrained task at
    dl_runtime
  sched/deadline: Check the runtime of a task that comes back runnable
  selftests/sched: Test returns and parameter changes in
    deadline_bw_test

 Documentation/scheduler/sched-deadline.rst    |   12 +-
 include/linux/sched/deadline.h                |    3 +
 kernel/cgroup/cpuset.c                        |    1 +
 kernel/locking/rtmutex.c                      |   16 +-
 kernel/locking/rtmutex_api.c                  |    5 +-
 kernel/sched/core.c                           |   35 +-
 kernel/sched/deadline.c                       |  228 +++-
 kernel/sched/sched.h                          |   84 ++
 kernel/sched/syscalls.c                       |   15 +-
 kernel/time/posix-cpu-timers.c                |    4 +-
 .../sched/deadline/deadline_bw_test.c         | 1042 ++++++++++++++++-
 11 files changed, 1352 insertions(+), 93 deletions(-)


base-commit: af472be82873f9e0f184a44ec22aabb3a88c9577
-- 
2.47.3

