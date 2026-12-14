Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259517;
	b=rnVcXgPgbUXm98f2JlsFXCOTdWGehNH/aY6vC20UQCkm5VjWjqOne0TYkGtzSwAlFRW2
	 kES/93ugJk+iIWkxFAkG2g3Xk5KsHkAdiBfxT2o/gIXk1L4c1XRuIx+rmEzqszjwxXagJ
	 AfJeoGeluNIYbf5Wh/Tr+Ib3LnqBzPHvN+RTiKeX16dJb2BCgRd/6nZlbyGMuLbbMfna6
	 uErfvZVzc2JDP0tNBnjl4htQhBexgUlocM2YSETLYLrhkkjyr4pM6KNCZ8QqwosG4yNfb
	 EEDSgbclpqFfkaAaW0SoCB+Mb6smSmnR6K8vPRuLuAP1xaSrRVm6AFHJbs2EY/HPLGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259517;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=F4B267Tbqdg0+35B5rGAk2fuQxtVDLLSIYJc3rE9ygQ=;
	b=FlSRIfaIY1ceHLtzSmc8gvuRAWgRmFRM2vGiabVrOqXojmw8dmOLaBsfCa7GUWPQ5Ldz
	 ZwB2YKdp6asGwVXiwheI+v/yeLuW+30lt+pBcYBBRhbiuVd7E0V+KcbFGm9LCKdBFg5Vr
	 NurbuWT3yfF8UTkUz9FPVLAfdg+FCUOXyo1UulOJHEk44jHhIUxxrkJCetBJbtmiLN+GZ
	 EGNZ8yzUhqDfaKA39swlCIKBmcoDAY1Dqeswbad+DMnP4RhDx/Uk0w8E+QD5HH9NrN+qp
	 sh/VisXJd0+RoScg9apDyoLYAZv2vWAZNYgROkmuTkYIMmHs2fhIcy61jbyv6bup0+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=H8DbELyF;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1769160A5BCF;
	Mon, 14 Dec 2026 14:45:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1769160A5BCF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=H8DbELyF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797259514;
	bh=F4B267Tbqdg0+35B5rGAk2fuQxtVDLLSIYJc3rE9ygQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=H8DbELyFk+zT8983uiNLeuEv9A3QsxmSZdjXvd/12+givtVZsKmK9fIYOsIHSYJyo
	 c3vUxgPpmebjQ/Dqs/N5kcltEua9Ap5PNEHdX6DE5wAB9UOrkhCJQXi1wKSvFrUHLK
	 VxvO4noFlI1Nw2r0QWdWITTXkoisudIGVy/Kgu2pLfVPaG7GCR+2Rex9LXBfr2eVIn
	 XH0weU6WrfIRiW7bSM1+r+FJQQhUu7DDQeGrRvPwTHetbHY50PNwvVRk+U4ubaXndM
	 UXOVpnZlDlDAW9m4GD6Zo0YYW6a/tdmbKXLDSfUw9obgdDiW+PBRvaDnaSG2uJRbYP
	 KLfXozO0zznoQ==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jp2yy0MyjzgcG;
	Mon, 14 Dec 2026 09:45:14 -0500 (EST)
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
Subject: [PATCH v16 17/58] sched/deadline: Leave a released dead task out of a rebuild
Date: Mon, 14 Dec 2026 09:44:28 -0500
Message-ID: <922a04eaa864ceb0eb5f376395d898f410c9efd8.1797258820.git.mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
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
index 0af8d23fe718..fea152ed7e5c 100644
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

