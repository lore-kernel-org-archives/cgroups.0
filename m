Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008625;
	b=CQ4sYZKZhqiBqLHhMIY5U8Z7qM9fzMen8KtqiRNP/enWySOpYp9h0ShyoWv50QAFcs2Q
	 czM2rCjbsn7uRTcUFZEQPIiq8HohvpSV3rkkyNhIm2/YUwc27CyR4+uaAy+9P6Y7QrsRE
	 QsEVqtcf/QxZ5jCq1GIiniYtOIGBsgg713Lml8xzBqCRYrdJMxwxrErw7l5c49Z/HqvSw
	 MAKbKi2wXT2IFAIgJaCgGwgsXYeq7bysAVHxpbFC1DU3dMdyF08j6LPX9sUOobf5/rJL0
	 bYzEt4cWxMpuvD3wnWWDIhrYKIgBpcX88KZbZf6T+LlsI/BzofHy48uGGHWu8bGxf1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008625;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zr1cFRk1tc1v7w+s4Ri01KLBMZ3mua9h2GL6vKmr3tY=;
	b=yU6eclwCpWhzsLzShacVHnbQRP9xpgCi7yDiXqeFooL9BYW4dmO2tVZKptWk3W6kmfeN
	 UyZKaNG/v7JLojW46EgDtWY4ZHlMTWNWxbRkCHQCzLS/b4UzQBEIeIHzvAKTPXpfzK0iy
	 5DhpVtqV74b5MYDc4f40VttcgKmuaEVyoZJxbxjpIoQiE8Eu61E10fFRyfl1skbSOB/+D
	 38MbMvqV/ruiaG/QLqrLVIdh7auwjIHMSDxE2VlEQDkraDbiJrJ0dqepCzau3al6DwCr8
	 th/X0P+G+tzCW33/3S0kEDCAYUbHpM1cPbxmgx/RVxTtB4vzJ8LlYgX8wy88S962bsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=pMGDI0EF;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7170A60A2613;
	Fri, 11 Dec 2026 17:03:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7170A60A2613
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=pMGDI0EF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797008618;
	bh=zr1cFRk1tc1v7w+s4Ri01KLBMZ3mua9h2GL6vKmr3tY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=pMGDI0EFC7qBZln5uViW7sDPC2+g43cvdyXBg8h3CTUgEB70wBJ+Rud2hux2J/7dr
	 8mzi6LdC6usyKznMQuxF+1rWy5YhnlnPE1jQgw1Cu/N23POoCC5MKF1krLRK6kBmPA
	 vpYq4HqYYb0B3Rk1C1AbBYVfgYRX0UtNG+zU3fdraL6qX0jDeiPULl8oHqhU9m7YC9
	 /kKmqTy9Hy+yrLiOTtY5n8pJr9S3j0XOn/bxflqdRyx1NKT6uxWGIom2GPvSNPNDUC
	 jUtdzWciUEvH6rTKUDDA+PknGdZ1eSNz6mPzaUsn0jGLZv/2AzuZIngOt5Cpcg8AWY
	 md/14BQ/FbyJg==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jmGB25wzVzdRK;
	Fri, 11 Dec 2026 12:03:38 -0500 (EST)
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
Subject: [PATCH v15 14/58] sched/deadline: Leave a sugov kthread out of a bandwidth move
Date: Fri, 11 Dec 2026 12:02:49 -0500
Message-ID: <d5d38a90f9924641433601802c3af4a67e87c03d.1797008330.git.mathieu.desnoyers@efficios.com>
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

When a cpufreq driver does not support fast switching, a sugov kthread
changes the CPU frequency for all other tasks. So it is a special
SCHED_DEADLINE task. Its bandwidth of 1 ms every 10 ms is fake.
Neither admission control nor a rebuild of the root domains'
accounting counts it.

When a deadline task moves to another root domain,
set_cpus_allowed_dl() takes its bandwidth from the source. A cpuset
move first adds it to the destination, in cpuset_can_attach(). Neither
skips a sugov kthread. So its move takes 10% of a CPU from a root
domain that never counted it.

When schedutil sets up a policy, it makes its new kthread
SCHED_DEADLINE while the kthread is still on a CPU of kthreadd. Then
it binds the kthread to the CPUs of the policy. With isolcpus=domain
or a cpuset partition, these CPUs can all be in another root domain.
If the driver sets dvfs_possible_from_any_cpu, the kthread is not
bound. Root can then move it with sched_setaffinity() or a cpuset.

The root domain that loses the bandwidth would admit deadline tasks
beyond its capacity. If it counts less than 10% of a CPU, its total_bw
would wrap around. It would then refuse small deadline tasks with
EBUSY, and admit large ones. It could also refuse a CPU offline. The
destination of a cpuset move would refuse tasks that fit. The errors
add up until the next rebuild.

Fix this by returning false from dl_task_needs_bw_move() for a special
entity. set_cpus_allowed_dl() and cpuset_can_attach() both call it.

This was found by reading.

Trees without commit 5dd74441cbf4 ("cgroup/cpuset: Reserve DL bandwidth
only for root-domain moves") need the check in set_cpus_allowed_dl()
and in cpuset_can_attach() instead. Before v6.5, the second check goes
in task_can_attach().

Fixes: 794a56ebd9a5 ("sched/cpufreq: Change the worker kthread to SCHED_DEADLINE")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: stable@vger.kernel.org
---
 kernel/sched/deadline.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index 16176f80c45a..137a8509cfe1 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -3718,6 +3718,13 @@ static void set_cpus_allowed_dl(struct task_struct *p,
 bool dl_task_needs_bw_move(struct task_struct *p,
 			   const struct cpumask *new_mask)
 {
+	/*
+	 * No root domain counts the bandwidth of a special entity:
+	 * sched_dl_overflow() and dl_add_task_root_domain() leave it out.
+	 */
+	if (dl_entity_is_special(&p->dl))
+		return false;
+
 	guard(rcu)();
 	return !cpumask_intersects(rcu_dereference_root_domain(task_rq(p)->rd)->span, new_mask);
 }
-- 
2.47.3

