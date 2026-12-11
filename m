Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008626;
	b=IlzSf08UInE51QsakAAkjrGsZ5Y2wDFMhqYrO0R0JJT+elqAFpwk2aiD3kELQbV92dh2
	 yWMZ+zvqYg9HrRaydrew5fuL7aCMltf4rgf7BooVmN4GuKtBHznfrqZ3w1ygt1Wnv90f0
	 B6C0nvw+RAnnZxVdO0Tr++oshkgSB2THTawptHwqCng/OdXtvA6Ke5l494zbcP/4SQjoy
	 uLoaemOzvnrvcIFhjKvFrGC+nBP3F4UtbsvldLHaZyxBX/Qjtef+I+K7R3l9cpnjXZGea
	 TQ+P1QA9km4PNbJhGQ+QWQ1k4z7NBW5EwA2u+nrd9e/rjPCFKH5VIGG5694DqSiAn9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008626;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FR7i2jIjZfbAEYmdQ63n5Smoomkqu5fxxMB5oww8IRY=;
	b=iQFEZtB4IDXWERjaOoebmTxTMqZXEyeAL7DUezwvH835PcX1aVzi1l7VFFBI1HuVw7Hh
	 aI2t0WNF1nnrkRD7oMiwq0ky+krToHNzlEVyr+Z6E6BYQzdJsYLQhv+TRKuyO0viVzgMs
	 yFYc+ycJDigGDozkFhz/GZMUDult7Hz+om4mKD0s/jjBJyxHFd5YxtHElfYVm7riOCGDj
	 fMOacgcwoOlvRWh83cQA7hHNHMe6wXRVKJHL10Bz+GqmT4dNVB7X1IiUIo1VDq+rJwupR
	 Yun/u19u8sR6992smMyfKz0AgzXqGLMcsYWyPPZMUFdnlviQl3+SGui8gSKX5xSVxzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=VLr32aXu;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C70EC606A6A0;
	Fri, 11 Dec 2026 17:03:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C70EC606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=VLr32aXu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797008619;
	bh=FR7i2jIjZfbAEYmdQ63n5Smoomkqu5fxxMB5oww8IRY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=VLr32aXu0Cx4Mws4qzFH20D6R/4BbcM9xeuGhTiArTcqxkk85rJbijKf4i303cb45
	 /HW8w9ALtuCMdBFvhg8pQLlmnl2T+iTdhyPbYBJ/jkyxPsqX61N6C42A9MsJyhg0fB
	 7PefxPwXDE7v4E9wpwz6HVstBkHe1EvtwfXoOA+L9IxtSE0gmGGOYKopXQPZMdap+7
	 lcc+ZXcFOVYEecjh36LkT6uLQs8i1vS2j/tE/QpfVhSpaBsoULtK4ODZTCp4WuKNeN
	 UUARJlf1qcuRewgEtAX5+AOg97G3YfVTW9AaTatcKssa7R3jmy0kPo3mt6gs/38hY2
	 /5gx2Lcq1/EBg==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jmGB32wtrzdRM;
	Fri, 11 Dec 2026 12:03:39 -0500 (EST)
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
Subject: [PATCH v15 17/58] sched/deadline: Leave a released dead task out of a rebuild
Date: Fri, 11 Dec 2026 12:02:52 -0500
Message-ID: <029c2c2399058f879ea8cd162f540e069d8c7915.1797008330.git.mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797008330.git.mathieu.desnoyers@efficios.com>
References: <cover.1797008330.git.mathieu.desnoyers@efficios.com>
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

A rebuild of the root domains' accounting clears total_bw. Then it
adds the dl_bw of each deadline task it finds. The walk of the task
list, added earlier in this series, finds a dead task until it is
reaped. By reading, the walk of each cpuset in mainline finds one too
during its last schedule, if its process has other live threads. This
holds since commit d245698d727a ("cgroup: Defer task cgroup unlink
until after the task is done switching out").

At its last schedule, a dead task past its 0-lag time releases its
bandwidth. Then it sets dl_bw to 0, under the same rq lock.
dl_add_task_root_domain() took that lock, so it never saw the task in
between. Commit 318e18ed22e8 ("sched/deadline: Walk up cpuset
hierarchy to decide root domain when hot-unplug") reads the root
domain from the cpuset of the task. It no longer takes the rq lock.

T exits on CPU 0, and CPU 1 rebuilds the accounting. bw is the dl_bw
of T, and dl_bw_cpu the CPU recorded with it:

  CPU 0 (T)                                  CPU 1 (rebuild)

  do_task_dead(): TASK_DEAD, under pi_lock
  __schedule(): T's rq lock taken
    task_non_contending(T)
      dl_task_release_bw(T)
        total_bw -= bw
        dl_bw_cpu = -1
                                             dl_rebuild_rd_accounting()
                                               dl_clear_root_domains()
                                                 total_bw reset
                                               dl_add_task_root_domain(T)
                                                 T's pi_lock taken
                                                 dl_bw != 0
                                                 total_bw += bw
      dl_release_params(T): dl_bw = 0

The walk skips a task that released its bandwidth after the clear. T
released it before, so the walk counts bw again, and nothing releases
it. Until the next rebuild, sched_setattr() would fail with EBUSY for
a deadline task that fits in the root domain. Taking one of its CPUs
offline could fail too. This needs a deadline task to exit while a
CPU hotplug or a cpuset partition change rebuilds the accounting.

Fix this by leaving out a dead task with no CPU recorded. The release
clears dl_bw_cpu under dl_departed_lock, which the walk holds. So the
walk needs no extra lock per task.

These earlier patches of this series go to stable with this one:
- "sched/deadline: Keep departing bandwidth across a root domain
  rebuild"
- "sched/deadline: Rebuild the root domains' accounting from the task
  list"
- "sched/deadline: Record the root domain holding a task's bandwidth"

The Sashiko AI review of this series found this window, by reading.

Fixes: 318e18ed22e8 ("sched/deadline: Walk up cpuset hierarchy to decide root domain when hot-unplug")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Reviewed-by: Juri Lelli <juri.lelli@redhat.com>
Cc: stable@vger.kernel.org
---
 kernel/sched/deadline.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index dc45753f811e..d285a12db42c 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -3930,6 +3930,20 @@ static void dl_add_task_root_domain(struct task_struct *p)
 		if (recorded < 0 || !cpu_active(recorded))
 			goto unlock;
 		cpu = recorded;
+	} else if (READ_ONCE(p->__state) == TASK_DEAD && p->dl.dl_bw_cpu < 0) {
+		/*
+		 * Skip a dead task that is not on the departed list and has
+		 * no CPU recorded. Either its last schedule released its
+		 * bandwidth and is about to set dl_bw to 0, so counting it
+		 * would leak. Or a move to a mask with no active CPU left
+		 * its bandwidth in no root domain, and it stays out. The
+		 * release clears dl_bw_cpu under dl_departed_lock, which
+		 * this walk holds, so this test needs no rq lock. A dead
+		 * task with a CPU recorded is counted: its last schedule
+		 * releases the bandwidth, or puts the task on the departed
+		 * list.
+		 */
+		goto unlock;
 	}
 	rq = cpu_rq(cpu);
 	dl_b = &rcu_dereference_root_domain(rq->rd)->dl_bw;
-- 
2.47.3

