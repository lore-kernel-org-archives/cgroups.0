Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798639198;
	b=FIwJRB+nUG7mytXKjI6NU2pIZnB0EGlhotAkBFrlPHxj5nkYhE+x3D56s8wWRzzzp8Mr
	 +ghx9ObDgVAvT3USKTgtGpzcTJYWfloxk+R0NwPaJqdUY0vetp21yUI2PEweQv9gJyBb+
	 VQm3oIlqzYWfTVs2VcaZLeTAewD+A5j3Hnpm91l55x1KBf/y2zTupBpve867ba8fvtG5Z
	 yp2621cBRh0kCFYgm5XY5zUZ3LmiFr8vH35eM8cJcH2Bhu7kUU7a2BiDQ1tfyhHT1iBEK
	 wmoJjzLu80LC7JnquYHhmlWUNKYANe6YqOHrcBSfCjR0NdxE0Hdpu+AI6SJ1iaeqPLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798639198;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=j67AI6ho00O7yGdyDcqRsKCh66zqb/HLheLU5/lYnJA=;
	b=AImFnTl00jKCTE2omBA3mIH4oQzGQMz71iCF/fbaU3QlUxdVa7wXr0XpmdQDv6YW4clv
	 +q+PrYVNgM28uMGrz5OY3CX/i2S69MzvsM0Tl6aFUULwAGjbbd+G5zBVXz2qzyyrRoRgP
	 YWJM9IT0j7QPridpEs/d/YYSd3FKrwD11PJQbcRAZz1vYvRDKfcT4uC3HX+PQIF1LABIU
	 gNAon6Qqa1FwW4HiOjkWnimbxZw4UjhZGTwlz2wk8GbMIOOXpi5IV7jT7W05eFFNKjB7j
	 mihgH5Fh14+hhgxuVMCKNkCHQdGvblh2s5X3Bj0sEm89ag2OHJ543Hq+2t5BzyYIcng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hZSW9vIU;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67BA4606A31F
	for <cgroups@vger.kernel.org>; Wed, 30 Dec 2026 13:59:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67BA4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hZSW9vIU
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c559930c761so920887866b.2
        for <cgroups@vger.kernel.org>; Wed, 30 Dec 2026 05:59:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798639197; x=1799243997; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j67AI6ho00O7yGdyDcqRsKCh66zqb/HLheLU5/lYnJA=;
        b=hZSW9vIUFkYcEsU7zcLNRwp+oqajk+T24f0zXw1CtRvjR7I5Ms/whgkEuPxcriY8FE
         S7ixUpxlKRrfVz9HLUAgPkWrhudKgJ+QJTe9hMS+0yRjDufGCnry6VywWebvhwvaXqkP
         vMb8PTNd+5D/cE6c5Z45/goGNzbzOIVNQZZcwtv/ejUmv+tHn2uuQNLdessjx8VbaiEJ
         WOku7POkmw+5qycOtvG8in8DljwOcBUZy46qKgQmRkgOTXn3hwyTaIzqB+x6OB3vsDjS
         XSCZ5ADaM6F02bWm4N5V4VTebqacpzIBv70q7MvKaM71aeFyAHCMSvcMqZEmGxOPUVoB
         cEYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798639197; x=1799243997;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=j67AI6ho00O7yGdyDcqRsKCh66zqb/HLheLU5/lYnJA=;
        b=XuGio2c0nPOKZJCDvm2SIZ0XTCjgPetDCf+DuuCy+JMCQ7/nJu2D+yrDmlj8rTVzl1
         I9oxgFf7B/Ju7/X9r9+YyGQSf3WOKuP3suWHBYQaok8YeOQrHgUL5mQ/vckfan+6SWz6
         8on9sDmtmgLGITOQlrHEj+haAs2Szh5UjRgfkvnayOOzqiciWbs6+j6zQGU0uiah3PwV
         9ppZ2QyRAofINSNfnVTPiPETT3rTD3AUGmWfPHgwog/dBa+b0pkcfexWKReYRe1wRS2s
         qgq0cz1NxN7nGJ6HkC7A/PPesNnPgmqeJFjTuTbYJIXpadEOd6gJdFvfVXW3j+PdEOki
         gAUg==
X-Forwarded-Encrypted: i=1; AL+hErHlwsdrEP+hnGovq9QohGfIniuVW7j6Rg8jmb/E579P2tuIfdSaZuaeDgmNVFb63v+F/Kithkrx@vger.kernel.org
X-Gm-Message-State: AB4q+uGUe+P0cTindQbi0GoXPGQHDDVcifLTTy14uGgHgnqnVvVAe6cU
	OqQHGY1RiAs+zHDtr6datvncqnbVlTBevMF+2p/biq0Hr5TfrtPK9kAG
X-Gm-Gg: AZFdTZeiRfe77RlbWeLK4Yj35urxgNkod148tyCEhU+nIns7BPVo52+tDPUSA6K8Wbm
	/Mq/S3sqlVO640aKvIgX6WfRGV5nVmS1iT2Sfb3cWEEvZXJ0FF/Yrri+d1/9h8AoTry03z/3SYR
	dGKs3zg7go+4AW2AFexuzlVvuDKbGip+ma2gBsqJIQtQZY2p7gAEaokixDVc1GX0O0vQba4EYNx
	/y6LPt1/WB78e2YH4iTWqLtpZtyIsuYwfV1l2PTfwQlDQ64d18qwn7HQqgGTh5aPSVQMPCy7NyQ
	vB9KHsZX4YggSsIZvdcTSjbKL6OILUGxoyiTsGmWqRFsjFy5S78vt322L/0nnFPs7fGifdft8FA
	jAz87T833VGnQh9R5sOZQKTyZidScHLVb/s8EPrK6YAEH3pHzZj5nKpI93sFxB9hKpMjjKDS9Jr
	nqHQS/ey4ii33zcwN0ttlPxkgBKi5DvwqRcyhUmiq/UwELOCqM572aLTLi3aCqiGkehgph4PFON
	CRQgeeZ9/eKkxS098o32ULtdAc9WHTaIKEfLQEX51YEVR8f3PnbdZVL8HgNQJcZThZu7qdJL38b
	BU7k4BUSPDQCZdNKpCvysCKejNal8//mB4QarCletjE6nwChrkDeGRnbhUfq83gItjJZKBPatIt
	gaUy7DEz+8peFCl+n3M+qOXxP5/swDkFFdw==
X-Received: by 2002:a17:906:7307:b0:c56:cc8e:ea5a with SMTP id a640c23a62f3a-c59ea5fc8c6mr1522113366b.3.1798639196457;
        Wed, 30 Dec 2026 05:59:56 -0800 (PST)
Received: from arch-btw.tailf950c7.ts.net ([2001:861:6694:f720:d072:fc40:ecbf:7b2d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c8eb6sm997701066b.22.2026.12.30.05.59.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 05:59:56 -0800 (PST)
From: Mohamed Bekheira <moha.bekh.pro@gmail.com>
To: Tejun Heo <tj@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>,
	Roman Gushchin <roman.gushchin@linux.dev>
Cc: Michal Hocko <mhocko@kernel.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Muchun Song <muchun.song@linux.dev>,
	Vlastimil Babka <vbabka@kernel.org>,
	Harry Yoo <harry@kernel.org>,
	Hao Li <hao.li@linux.dev>,
	Alexei Starovoitov <ast@kernel.org>,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	bpf@vger.kernel.org,
	sched-ext@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3] cgroup: queue css release work from irq_work
Date: Wed, 30 Dec 2026 14:59:34 +0100
Message-ID: <20261230135934.77825-1-moha.bekh.pro@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229214205.389094-1-moha.bekh.pro@gmail.com>
References: <20261229214205.389094-1-moha.bekh.pro@gmail.com>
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

kmalloc_nolock() can be called with a raw spinlock held. BPF local
storage uses it, so it runs from sched_ext callbacks and tracepoints
with a runqueue lock held, and charges the map's memcg there.

That charge can drop the last reference of an offline memcg: when the
per-CPU memcg stock is full, refill_stock() evicts another memcg with
drain_stock(), which calls css_put(). An offline memcg can be pinned
only by that stock, for example after a container exits with live
sockets. css_release() then queues css->destroy_work, and waking the
worker takes another CPU's runqueue lock while this CPU holds its own.

This deadlocked a 24-CPU host running a sched_ext scheduler that creates
task local storage in ops.running(), while Docker containers were
started and stopped. CPU 16 holds its rq lock:

  raw_spin_rq_lock_nested+0x27/0xb0
  try_to_wake_up+0x261/0x860
  __queue_work+0x191/0x5c0
  queue_work_on+0x91/0xb0
  drain_stock+0xaa/0xb0
  refill_stock+0xb3/0x1d0
  obj_cgroup_uncharge_pages+0x47/0xe0
  __memcg_slab_post_alloc_hook+0x405/0x540
  __kmalloc_nolock_noprof+0x473/0x4c0
  [...]
  bpf_task_storage_get+0xb8/0xd0
  bpf_prog_a8bff38abf6f14c2_aegis_running+0x1e9/0x13a8
  [...]
  __schedule+0x155/0x17c0

and CPU 15, holding its own rq lock, waits for CPU 16's in
ops.dispatch().

sched_ext is not needed: a tp_btf/sched_switch program that creates
task storage gives, in a 4-CPU lockdep VM, on the first trigger:

  WARNING: possible circular locking dependency detected
  memcg_nolock/114 is trying to acquire lock:
   (&pool->lock){-.-.}-{2:2}, at: __queue_work+0x110/0x780
  but task is already holding lock:
   (&rq->__lock){-.-.}-{2:2}, at: raw_spin_rq_lock_nested+0x28/0xc0

followed by an RCU stall in try_to_wake_up().

Any css_put() from such a context can hit this, not only the memcg
stocks. Do what obj_cgroup_release() does: css_release() adds the css to
a lockless list and queues an irq_work, which queues css->destroy_work
on cgroup_release_wq as before. llist_add() and irq_work_queue() are
safe in any context. release_node shares storage with destroy_work,
which is only set up after the css has been taken off the list.

Suggested-by: Roman Gushchin <roman.gushchin@linux.dev>
Fixes: af92793e52c3 ("slab: Introduce kmalloc_nolock() and kfree_nolock().")
Acked-by: Harry Yoo (Meta) <harry@kernel.org>
Signed-off-by: Mohamed Bekheira <moha.bekh.pro@gmail.com>
---
The deadlock was found while developing a sched_ext scheduler. The
analysis, the reproducer and this patch were prepared with the help of
Claude (Anthropic's AI coding assistant); I reviewed the change and the
test results myself.

Sorry about the verbose changelog in v2. These are among my first kernel
contributions and I am still learning the conventions; thanks for the
patience and the reviews.

v3:
- put release_node in a union with destroy_work, so struct
  cgroup_subsys_state keeps its size and css->parent its cacheline
  (Sashiko). destroy_work is only initialized and queued in
  css_release_irq_workfn(), after llist_for_each_entry_safe() has read
  release_node.next; css offlining uses destroy_rwork, not destroy_work.
- shorter changelog, AI note moved below the --- line (Harry Yoo).
- added Harry's Acked-by; the union is the only code change since v2.
v2: https://lore.kernel.org/all/20261229214205.389094-1-moha.bekh.pro@gmail.com/
- a different fix, as suggested by Roman Gushchin: make the last
  css_put() safe from any context instead of changing the memcg stocks.
  Nothing in mm/ changes.
v1: https://lore.kernel.org/all/20261229154955.141199-1-moha.bekh.pro@gmail.com/

Tested on a79543c10b20 with lockdep (PROVE_LOCKING, 4-CPU QEMU guest)
and the reproducer from v1:
- unpatched: lockdep report on the first trigger, then an RCU stall,
  3 of 3 boots;
- patched: 5 boots x 200 rounds, 91-95 offline memcgs released per boot,
  no lockdep report, no WARN, no hang, debug_locks=1;
- tools/testing/selftests/cgroup, 6 boots each: test_memcontrol 13 ok /
  6 not ok on both kernels; test_kmem 6/6 ok in 6 of 6 patched boots,
  and in 5 of 6 unpatched (test_kmem_memcg_deletion is flaky there);
- pahole: struct cgroup_subsys_state has the same size with and without
  the patch.
Not tested: PREEMPT_RT, the original sched_ext host workload on this
kernel.

 include/linux/cgroup-defs.h |  5 ++++-
 kernel/cgroup/cgroup.c      | 20 ++++++++++++++++++--
 2 files changed, 22 insertions(+), 3 deletions(-)

diff --git a/include/linux/cgroup-defs.h b/include/linux/cgroup-defs.h
index 01b7b6ae1a..1b4ecd41c1 100644
--- a/include/linux/cgroup-defs.h
+++ b/include/linux/cgroup-defs.h
@@ -237,7 +237,10 @@ struct cgroup_subsys_state {
 	atomic_t online_cnt;
 
 	/* percpu_ref killing and RCU release */
-	struct work_struct destroy_work;
+	union {
+		struct work_struct destroy_work;
+		struct llist_node release_node;
+	};
 	struct rcu_work destroy_rwork;
 
 	/*
diff --git a/kernel/cgroup/cgroup.c b/kernel/cgroup/cgroup.c
index d10e455d35..c448714d77 100644
--- a/kernel/cgroup/cgroup.c
+++ b/kernel/cgroup/cgroup.c
@@ -6052,13 +6052,29 @@ static void css_release_work_fn(struct work_struct *work)
 	queue_rcu_work(cgroup_free_wq, &css->destroy_rwork);
 }
 
+static LLIST_HEAD(css_release_llist);
+
+static void css_release_irq_workfn(struct irq_work *work)
+{
+	struct llist_node *head = llist_del_all(&css_release_llist);
+	struct cgroup_subsys_state *css, *tmp;
+
+	llist_for_each_entry_safe(css, tmp, head, release_node) {
+		INIT_WORK(&css->destroy_work, css_release_work_fn);
+		queue_work(cgroup_release_wq, &css->destroy_work);
+	}
+}
+
+static DEFINE_IRQ_WORK(css_release_irq_work, css_release_irq_workfn);
+
 static void css_release(struct percpu_ref *ref)
 {
 	struct cgroup_subsys_state *css =
 		container_of(ref, struct cgroup_subsys_state, refcnt);
 
-	INIT_WORK(&css->destroy_work, css_release_work_fn);
-	queue_work(cgroup_release_wq, &css->destroy_work);
+	/* The last put may come from a context that cannot wake up a worker */
+	if (llist_add(&css->release_node, &css_release_llist))
+		irq_work_queue(&css_release_irq_work);
 }
 
 /*

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.56.1

