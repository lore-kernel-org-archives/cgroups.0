Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259516;
	b=fy0sKmnkWJXwcymne3JHW6Xpxsfw4/4xAVKaN/DDCqyPjcbUm0+wM+0U8HMqh8hegoxL
	 IYyUyKNAP/Al8f8cjC1c8Tmh8ng4T5QOcQsA9eFltd9uEB5mrWXKTOVWxREbE73QX1Kh+
	 CD7W7MTwwa2nR9R7FC+l7YLd6rLDE/OovxqsPyOXWRI0L2dUFyl0wv85uoHMxwJIA0GjS
	 qySqfRfDLq6fPhcjZUCG1sKs+iVA0XCl7Lfuo3pd/ldJcTTU4ubAS8mYTNrTUsgJ3lADB
	 cuibvrV2Z/p9gut40uFOEidtc512r3RpLInWnIB3B9BVZqH9FHDvvlu6ezIP3rDUuWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259516;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zr1cFRk1tc1v7w+s4Ri01KLBMZ3mua9h2GL6vKmr3tY=;
	b=vwGt5rC0yNA/XcWzq43/AtlDYnFQyxeVyPp5DZhwLDGGb1sBxsDyXR5QlUPpPS/LKxTB
	 L7xDmje9u8ueXkQSbijQsg3ByBH6HaTCIjhTc761fTS3keuMvhjHC8YlWJZUoQZnOPrIB
	 1JPgMNwFt/9AfrKmey2AtK2ZLAquy7Rm2z4CTtNQxENTxF2+EJrqip1tuPbMjvwOxtNZN
	 ojGdPTRzD54vTtrB6Xua0qAuebDDKscEXeWISYsVG94AHlem9IdLi2wjypT5JFVm3cVlD
	 rrxMO+kct7HCAebYUUIHz4+DNsVxjuSMyFcTgFhx7NYWafyWdsHhjJMHYKmiaPn3/qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=Sixa+ULF;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3C7760A2636;
	Mon, 14 Dec 2026 14:45:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3C7760A2636
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=Sixa+ULF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797259513;
	bh=zr1cFRk1tc1v7w+s4Ri01KLBMZ3mua9h2GL6vKmr3tY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Sixa+ULFjcQIhNKYLpiiFXHJO5hM+FOHcnjdo3cLMy60ggTsLak/S/6UnKAu2n2S2
	 ch7eiBWtPEbMNHlI1EWUp6DyLwsrgcQbwDniyXd8kvjfeCfqllu5vxf9d86m5W5HY1
	 k5egj9nx0qY43UOEg/AkRDLX3Hd9VgDNu8X8uvObjajhPnzkhSqXBszCLq4rMCWd/H
	 C6xmNNiBq5y18p3yor2VBr891qsjQFZZmtwMPgo1AdD3j8Lj8Ij6aNU3AgtXBbFFfA
	 R/yRuZEJY8GK6Uy++D9YQXJi8HbWXEybMX9/zkcsf9z4pM8ZujwRtkpvrHn2P3ZR17
	 9bMGQSTLBCiwA==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jp2yx3RV8zgcC;
	Mon, 14 Dec 2026 09:45:13 -0500 (EST)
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
Subject: [PATCH v16 14/58] sched/deadline: Leave a sugov kthread out of a bandwidth move
Date: Mon, 14 Dec 2026 09:44:25 -0500
Message-ID: <af7a05409ecfaf5ad99d1714b524c7e482288943.1797258820.git.mathieu.desnoyers@efficios.com>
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

