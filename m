Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798559419;
	b=VK48dZmG852xqA6EGOrVyZD/nmFFNyJfHNT7WS8uRu4IVgSbjUMTPBnyoUQlJW9P0XD1
	 avqFXAX4Gbq3DSfIbPzTYARjVbOLU91NAiFZHXz/otolF6QFHWz99LygqE7SOYolIqMH3
	 HqHi/CFUKD25krNqQBhb//YfISFWjEttzhucaPWB7+00Njc4eXw2ETTw+VwA8hklQrWM7
	 fegY77PlIK1xb6owAzY3R/7bM8Se0AE7E7S7PFKnnV2vnPP6G7/aIjb0juPNfvegewXYq
	 Xtr7Fw6CG8K7lH1tp6ExaMjBmWleB1ybrBnAUOwCdkJMfoCu9y55HcPW91zee8c2Oew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798559419;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=o6Mb7vKz9DLsSHmlvbuMvn1bp7MjRECyKzGQrYxKZZo=;
	b=tKZKRQI4WprizftKYD7B3JwvbRstelGoBfgAIZADuzfCAW6t2FL2np/hO0dnZ17Vy5GC
	 NeFZ4DwR0aKOi6C9mKAJTMUsdN2Oc8bobGFW5N64JCt5i+gEEKcrP0ZIkJY7sEpWH/lfT
	 CiWeuJu3JXbAr9h9GdwJqpCiSEEmYo0IT4qW63Qg5E9QuDtNX5HmrL0UDLoQ326czrDPn
	 DEVSHS4UBO5/tMSBCZ8VXDUX6a0u+RZWbUg+gFIp4N5OQ7oorBaFkFyyc9Gdnb0YucpXg
	 Thn5oCyQIRHFqNo4W42TFOHtaDs4BvJaP6kVynKJby40AF5VmcuHixppI4WxBlM80sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YRyXL1cX;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28915606A68B
	for <cgroups@vger.kernel.org>; Tue, 29 Dec 2026 15:50:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28915606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YRyXL1cX
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c559e9bf774so801936766b.2
        for <cgroups@vger.kernel.org>; Tue, 29 Dec 2026 07:50:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798559417; x=1799164217; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o6Mb7vKz9DLsSHmlvbuMvn1bp7MjRECyKzGQrYxKZZo=;
        b=YRyXL1cXJqsoi8NtehsSwcMbgHlgl8rDhjiT+Rkhro3q1c8CTYmXAR8Qae8IRNohzP
         d1ch+LiPf3drapzOspXo06iytLanMKZwDXpiLh2znr8xVyOOeDO4q6V8bTcOmfaTBM0J
         o2dvlDxzgymfW2OEvYSiVBDDI64e6Cjb/110LXPsUCJc0UOic2lynmJ2EPwHAfrHBrgp
         4N443R/L1WVEoLAqJ2FAn9R9yoCMSU2KXprRw8Bs0/87C25frUhMpr6Dd3+rlB4QcjuM
         Lw4UZXC4wqmv1xoOnOlUZLsbNwCAfdJWwpPbip50kR0Ho/L7EdwnO9y+0TOjsZ1PYKQG
         esWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798559417; x=1799164217;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=o6Mb7vKz9DLsSHmlvbuMvn1bp7MjRECyKzGQrYxKZZo=;
        b=TuV9V1ohckrOYnMRaDLUx8IvDpHGEQ+8Al/kS0PP+WNV/zt+Ct1Hx3/Tqo2CbOEAgU
         U3gFciRRg/Y5HOpPqRS85583SzK2qm1HUY9PhEE2tMSstVvM2I7zKmkEpNoZcegeKtNy
         1RDS6X1RypbcQa6kaxKzgkjZsU5GevbaAq8Jc9W1jdB2dcDLoq8te348wh/Mgl9oOX/F
         tfe4iJUqLU6viC0f49UmIlXQYsPYyS4wHPoVj1rope2Ev6uitMy5O/BwJKIAmMgMutKY
         vyfBMPMFxZfHv5jjBgz7hGe5JvjE1WS9bJSZvQftbecX9E1XSFguaXr/Qb//zUlRjzUC
         euTg==
X-Forwarded-Encrypted: i=1; AL+hErGgMHlETGpCa7O/13oP4HlTARyt0lTwnKr57BQ+CssUkMav4RNIcNDLtdI87lTj9TytGiMz0EeF@vger.kernel.org
X-Gm-Message-State: AB4q+uGy64SLIenGE1n5EPW/UAQTiOe5PB6voKRmm5vtq0T5s++BeDjY
	ztMVS9EfnwbsqbRgI5HfjkaTih2OzvX8xgbVHxnKV5o1hQrDNVGevTEa
X-Gm-Gg: AZFdTZd0i4zi6GXaR8W5yCnq+g2FEmDzN2qXvQZu0pfoqqAmCOPvXvh7zpmF/pZLYol
	zB6gH2euuUPaZzXEdKfpQdL7ronmbstnOrpxwXiee1DpVhm4SCd9BqRAVzooo8PMOL2kp5xdW2h
	6CWfFfCJg1duIwkDudeRZpoq8IHf3Y+0OzBqApaJtpip+UVeVp+13OsmXt6sA5U8/LgHhJZnL9w
	b6O+5MJd7k5ynT9GLCL5kzXqbGxHevj1NUIgFHpe/m0eGzdBY5cCIb+yPbIMV2tRH6kMaEKQGXv
	8T6lU1eqifQKmUW5950qPT6hdUpx/rwKmZTaARluH1Wxum2M0E+1+Mo7bsIzg9DZukrNyAAdqHq
	plQMBkIrnkLbivfufhJwh8uP+39ro0239tMARfyJj96FayI3mtoTvh9ar8g6idHP4XFP9hwMugL
	L6Tpba4ANIVg8IsLvsueXcxvBJbPyGYsoH39lrYkM1ikX3Osvy2WEcxH6peDgyy3kgReTNWMY63
	qw2zEoqtL8EoMHV+IHUPPgB7TNLp0z1v7XGdg8f+1p52H1Aax2BOg4pK7fdj5WjezD3CDOj/P0G
	xBYaZDX6FZhEEUKnPG7Er1BhlHCqTvdKp3ImFLazmwAhKE3IzXG0qY8cydmtuqN7AQewUeefEZ3
	COBrltjaC9/Ff97gRMP0e0ApxikBNty4vt0A=
X-Received: by 2002:a17:907:1611:b0:c35:babe:ab44 with SMTP id a640c23a62f3a-c59ea4a0363mr1401769866b.0.1798559417268;
        Tue, 29 Dec 2026 07:50:17 -0800 (PST)
Received: from arch-btw.tailf950c7.ts.net ([2001:861:6694:f720:d072:fc40:ecbf:7b2d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a43eb7dsm889786766b.9.2026.12.29.07.50.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:50:16 -0800 (PST)
From: Mohamed Bekheira <moha.bekh.pro@gmail.com>
To: Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Muchun Song <muchun.song@linux.dev>,
	Vlastimil Babka <vbabka@kernel.org>,
	Harry Yoo <harry@kernel.org>,
	Hao Li <hao.li@linux.dev>,
	Alexei Starovoitov <ast@kernel.org>,
	Tejun Heo <tj@kernel.org>,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	bpf@vger.kernel.org,
	sched-ext@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/1] mm: memcg: do not drop stock references from kmalloc_nolock()
Date: Tue, 29 Dec 2026 16:49:55 +0100
Message-ID: <20261229154955.141199-2-moha.bekh.pro@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229154955.141199-1-moha.bekh.pro@gmail.com>
References: <20261229154955.141199-1-moha.bekh.pro@gmail.com>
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

kmalloc_nolock() is meant to be callable from any context, including
with a raw spinlock held. BPF uses it for local storage, so it runs from
sched_ext callbacks and from tracepoints with a runqueue lock held, and
charges the map's memory cgroup through __memcg_slab_post_alloc_hook().

That charge can end up dropping a css reference that is the last one of
an offline memcg. When the per-CPU objcg stock gets a new slot,
__refill_obj_stock() may uncharge whole pages, and
obj_cgroup_uncharge_pages() hands them to refill_stock(). If the memcg
is not cached in the per-CPU memcg stock and there is no free slot,
refill_stock() evicts another memcg from its slot and drops the stock's
css reference to it. A memcg that went offline while it still had live
sockets (a container that exits) can be pinned only by that stock slot,
since its socket memory is charged and uncharged through the stock after
rmdir. The css_put() then releases it, and css_release() queues
css->destroy_work, which wakes up a worker: try_to_wake_up() takes the
runqueue lock of another CPU while this CPU holds its own.

This deadlocked a 24-CPU host (v7.3.7, where the eviction goes through
drain_stock()) running a sched_ext scheduler whose ops.running() creates
task local storage, with Docker containers being started and stopped.
CPU 16 holds its rq lock:

  raw_spin_rq_lock_nested+0x27/0xb0
  try_to_wake_up+0x261/0x860
  __queue_work+0x191/0x5c0
  queue_work_on+0x91/0xb0
  drain_stock+0xaa/0xb0
  refill_stock+0xb3/0x1d0
  obj_cgroup_uncharge_pages+0x47/0xe0
  __memcg_slab_post_alloc_hook+0x405/0x540
  __kmalloc_nolock_noprof+0x473/0x4c0
  _kmalloc_nolock_noprof+0x4b/0x70
  bpf_map_kmalloc_nolock+0x46/0x80
  bpf_selem_alloc+0x6e/0x250
  bpf_local_storage_update+0x3d0/0x6a0
  bpf_task_storage_get+0xb8/0xd0
  bpf_prog_a8bff38abf6f14c2_aegis_running+0x1e9/0x13a8
  bpf__sched_ext_ops_running+0x4c/0xac
  scx_start_task_running+0x10a/0x130
  set_next_task_scx+0x189/0x230
  __pick_next_task+0x1b1/0x230
  __schedule+0x155/0x17c0

while CPU 15, holding its own rq lock, waits for CPU 16's in
ops.dispatch() -> scx_bpf_dsq_move_to_local() -> switch_rq_lock(), and
other CPUs pile up behind both.

The same path can be hit without sched_ext: a tp_btf/sched_switch
program that creates task storage, with offline memcgs pinned by
sockets in the memcg stock of its CPU. In a 4-CPU lockdep VM running
mainline, this gives on the first trigger:

  WARNING: possible circular locking dependency detected
  memcg_nolock/119 is trying to acquire lock:
   (&pool->lock){-.-.}-{2:2}, at: __queue_work+0x10e/0x800
  but task is already holding lock:
   (&rq->__lock){-.-.}-{2:2}, at: raw_spin_rq_lock_nested+0x28/0xc0
  [...]
   __queue_work+0x10e/0x800
   queue_work_on+0x61/0xc0
   css_put+0x11d/0x130
   __refill_obj_stock+0xec/0x3e0
   __memcg_slab_post_alloc_hook+0x4a8/0x6f0
   __kmalloc_nolock_noprof+0x5bc/0x660
   [...]
   bpf_task_storage_get+0xaf/0xc0
   bpf_prog_2d1adad092bd89be_mnl_switch+0x81/0xa8
   bpf_trace_run4+0x205/0x4d0
   __schedule+0x921/0x1d60

(refill_stock() is inlined into __refill_obj_stock() and tail-calls
css_put() on the evicted memcg), and the CPU then hangs in
try_to_wake_up() (RCU stall).

try_charge_memcg() already avoids refilling the memcg stock when
spinning is not allowed. Do the same on the uncharge side:

- obj_cgroup_uncharge_pages() gets an allow_spinning argument. When
  spinning is not allowed, it does not touch the memcg stock and
  uncharges the page counters directly, and it looks up the memcg under
  RCU instead of taking and dropping a css reference.

- __refill_obj_stock() does not evict another objcg from the objcg stock
  when spinning is not allowed, because drain_obj_stock_slot() drops an
  objcg reference and a css reference of its own. It falls back to
  objcg->nr_charged_bytes, as when the stock lock cannot be taken.

- The flag comes from the slab allocation flags in
  __memcg_slab_post_alloc_hook() and from kfree_nolock() through
  memcg_slab_free_hook().

The deadlock was found while developing a sched_ext scheduler, and the
analysis, the reproducer and this patch were prepared with the help of
Claude (Anthropic's AI coding assistant). I reviewed the change and the
test results myself.

Fixes: af92793e52c3 ("slab: Introduce kmalloc_nolock() and kfree_nolock().")
Signed-off-by: Mohamed Bekheira <moha.bekh.pro@gmail.com>
---
 mm/memcontrol.c | 67 +++++++++++++++++++++++++++++++++++++------------
 mm/slab.h       |  3 ++-
 mm/slub.c       | 16 ++++++------
 3 files changed, 61 insertions(+), 25 deletions(-)

diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index d2f747b..8497675 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -3267,12 +3267,34 @@ static inline void account_kmem_nmi_safe(struct mem_cgroup *memcg, int val)
  * obj_cgroup_uncharge_pages: uncharge a number of kernel pages from a objcg
  * @objcg: object cgroup to uncharge
  * @nr_pages: number of pages to uncharge
+ * @allow_spinning: false when called from kmalloc_nolock() or kfree_nolock()
  */
 static void obj_cgroup_uncharge_pages(struct obj_cgroup *objcg,
-				      unsigned int nr_pages)
+				      unsigned int nr_pages,
+				      bool allow_spinning)
 {
 	struct mem_cgroup *memcg;
 
+	if (!allow_spinning) {
+		/*
+		 * The caller may hold a raw spinlock such as a runqueue lock
+		 * (e.g. a BPF program in a scheduler callback). Refilling the
+		 * memcg stock can evict another cached memcg and drop what may
+		 * be the last reference of an offline memcg, and css_release()
+		 * then queues a work item, which may wake up a worker. Neither
+		 * the css reference nor the stock are needed here: uncharge the
+		 * page counters directly, under RCU.
+		 */
+		rcu_read_lock();
+		memcg = obj_cgroup_memcg(objcg);
+		account_kmem_nmi_safe(memcg, -nr_pages);
+		memcg1_account_kmem(memcg, -nr_pages);
+		if (!mem_cgroup_is_root(memcg))
+			memcg_uncharge(memcg, nr_pages);
+		rcu_read_unlock();
+		return;
+	}
+
 	memcg = get_mem_cgroup_from_objcg(objcg);
 
 	account_kmem_nmi_safe(memcg, -nr_pages);
@@ -3366,7 +3388,7 @@ void __memcg_kmem_uncharge_page(struct page *page, int order)
 	if (!objcg)
 		return;
 
-	obj_cgroup_uncharge_pages(objcg, nr_pages);
+	obj_cgroup_uncharge_pages(objcg, nr_pages, true);
 	page->memcg_data = 0;
 	obj_cgroup_put(objcg);
 }
@@ -3596,20 +3618,15 @@ static bool obj_stock_flush_required(struct obj_stock_pcp *stock,
 static void __refill_obj_stock(struct obj_cgroup *objcg,
 			       struct obj_stock_pcp *stock,
 			       unsigned int nr_bytes,
-			       bool allow_uncharge)
+			       bool allow_uncharge,
+			       bool allow_spinning)
 {
 	unsigned int nr_pages = 0;
 	unsigned int stock_nr_bytes;
 	int i, slot = -1, empty_slot = -1;
 
-	if (!stock) {
-		nr_bytes += atomic_read(&objcg->nr_charged_bytes)
-			? atomic_xchg(&objcg->nr_charged_bytes, 0) : 0;
-		nr_pages = nr_bytes >> PAGE_SHIFT;
-		nr_bytes = nr_bytes & (PAGE_SIZE - 1);
-		atomic_add(nr_bytes, &objcg->nr_charged_bytes);
-		goto out;
-	}
+	if (!stock)
+		goto direct;
 
 	for (i = 0; i < NR_OBJ_STOCK; ++i) {
 		struct obj_cgroup *cached = READ_ONCE(stock->cached[i]);
@@ -3628,6 +3645,13 @@ static void __refill_obj_stock(struct obj_cgroup *objcg,
 	if (slot == -1) {
 		slot = empty_slot;
 		if (slot == -1) {
+			/*
+			 * Draining a slot may drop the last reference of the
+			 * cached objcg or memcg, which cannot be done from a
+			 * context that cannot spin.
+			 */
+			if (!allow_spinning)
+				goto direct;
 			slot = stock->drain_idx++;
 			if (stock->drain_idx == NR_OBJ_STOCK)
 				stock->drain_idx = 0;
@@ -3657,10 +3681,17 @@ static void __refill_obj_stock(struct obj_cgroup *objcg,
 		stock_nr_bytes &= (PAGE_SIZE - 1);
 	}
 	stock->nr_bytes[slot] = stock_nr_bytes;
+	goto out;
 
+direct:
+	nr_bytes += atomic_read(&objcg->nr_charged_bytes)
+		? atomic_xchg(&objcg->nr_charged_bytes, 0) : 0;
+	nr_pages = nr_bytes >> PAGE_SHIFT;
+	nr_bytes = nr_bytes & (PAGE_SIZE - 1);
+	atomic_add(nr_bytes, &objcg->nr_charged_bytes);
 out:
 	if (nr_pages)
-		obj_cgroup_uncharge_pages(objcg, nr_pages);
+		obj_cgroup_uncharge_pages(objcg, nr_pages, allow_spinning);
 }
 
 static void refill_obj_stock(struct obj_cgroup *objcg,
@@ -3668,7 +3699,7 @@ static void refill_obj_stock(struct obj_cgroup *objcg,
 			     bool allow_uncharge)
 {
 	struct obj_stock_pcp *stock = trylock_stock();
-	__refill_obj_stock(objcg, stock, nr_bytes, allow_uncharge);
+	__refill_obj_stock(objcg, stock, nr_bytes, allow_uncharge, true);
 	unlock_stock(stock);
 }
 
@@ -3742,6 +3773,7 @@ bool __memcg_slab_post_alloc_hook(struct kmem_cache *s, struct list_lru *lru,
 				  gfp_t flags, unsigned int slab_alloc_flags,
 				  size_t size, void **p)
 {
+	bool allow_spinning = alloc_flags_allow_spinning(slab_alloc_flags);
 	size_t obj_size = obj_full_size(s);
 	struct obj_cgroup *objcg;
 	struct slab *slab;
@@ -3813,7 +3845,8 @@ bool __memcg_slab_post_alloc_hook(struct kmem_cache *s, struct list_lru *lru,
 				return false;
 			stock = trylock_stock();
 			if (remainder)
-				__refill_obj_stock(objcg, stock, remainder, false);
+				__refill_obj_stock(objcg, stock, remainder, false,
+						   allow_spinning);
 		}
 		__account_obj_stock(objcg, stock, obj_size,
 				    slab_pgdat(slab), cache_vmstat_idx(s));
@@ -3833,7 +3866,8 @@ bool __memcg_slab_post_alloc_hook(struct kmem_cache *s, struct list_lru *lru,
 }
 
 void __memcg_slab_free_hook(struct kmem_cache *s, struct slab *slab,
-			    void **p, int objects, unsigned long obj_exts)
+			    void **p, int objects, unsigned long obj_exts,
+			    bool allow_spinning)
 {
 	size_t obj_size = obj_full_size(s);
 
@@ -3850,7 +3884,8 @@ void __memcg_slab_free_hook(struct kmem_cache *s, struct slab *slab,
 		slab_obj_ext_set_objcg(slab, obj_ext, NULL);
 
 		stock = trylock_stock();
-		__refill_obj_stock(objcg, stock, obj_size, true);
+		__refill_obj_stock(objcg, stock, obj_size, true,
+				   allow_spinning);
 		__account_obj_stock(objcg, stock, -obj_size,
 				    slab_pgdat(slab), cache_vmstat_idx(s));
 		unlock_stock(stock);
diff --git a/mm/slab.h b/mm/slab.h
index 47a6cc8..5a69aea 100644
--- a/mm/slab.h
+++ b/mm/slab.h
@@ -853,7 +853,8 @@ bool __memcg_slab_post_alloc_hook(struct kmem_cache *s, struct list_lru *lru,
 				  gfp_t flags, unsigned int slab_alloc_flags,
 				  size_t size, void **p);
 void __memcg_slab_free_hook(struct kmem_cache *s, struct slab *slab,
-			    void **p, int objects, unsigned long obj_exts);
+			    void **p, int objects, unsigned long obj_exts,
+			    bool allow_spinning);
 #endif
 
 void kvfree_rcu_cb(struct rcu_head *head);
diff --git a/mm/slub.c b/mm/slub.c
index b7ed6a8..add87b7 100644
--- a/mm/slub.c
+++ b/mm/slub.c
@@ -2571,7 +2571,7 @@ bool memcg_slab_post_alloc_hook(struct kmem_cache *s, gfp_t flags,
 
 static __fastpath_inline
 void memcg_slab_free_hook(struct kmem_cache *s, struct slab *slab, void **p,
-			  int objects)
+			  int objects, bool allow_spin)
 {
 	unsigned long obj_exts;
 
@@ -2586,7 +2586,7 @@ void memcg_slab_free_hook(struct kmem_cache *s, struct slab *slab, void **p,
 		return;
 
 	get_slab_obj_exts(obj_exts);
-	__memcg_slab_free_hook(s, slab, p, objects, obj_exts);
+	__memcg_slab_free_hook(s, slab, p, objects, obj_exts, allow_spin);
 	put_slab_obj_exts(obj_exts);
 }
 
@@ -2659,7 +2659,7 @@ static inline bool memcg_slab_post_alloc_hook(struct kmem_cache *s,
 }
 
 static inline void memcg_slab_free_hook(struct kmem_cache *s, struct slab *slab,
-					void **p, int objects)
+					void **p, int objects, bool allow_spin)
 {
 }
 
@@ -3083,7 +3083,7 @@ static bool __rcu_free_sheaf_prepare(struct kmem_cache *s,
 	while (i < sheaf->size) {
 		struct slab *slab = virt_to_slab(p[i]);
 
-		memcg_slab_free_hook(s, slab, p + i, 1);
+		memcg_slab_free_hook(s, slab, p + i, 1, true);
 		alloc_tagging_slab_free_hook(s, slab, p + i, 1);
 
 		if (unlikely(!slab_free_hook(s, p[i], free_flags))) {
@@ -6562,7 +6562,7 @@ static void free_to_pcs_bulk(struct kmem_cache *s, size_t size, void **p)
 	for (unsigned int i = 0; i < size;) {
 		struct slab *slab = virt_to_slab(p[i]);
 
-		memcg_slab_free_hook(s, slab, p + i, 1);
+		memcg_slab_free_hook(s, slab, p + i, 1, true);
 		alloc_tagging_slab_free_hook(s, slab, p + i, 1);
 
 		if (unlikely(!slab_free_hook(s, p[i], free_flags))) {
@@ -6698,7 +6698,7 @@ void slab_free(struct kmem_cache *s, struct slab *slab, void *object,
 	if (slab_want_init_on_free(s))
 		free_flags |= SLAB_FREE_INIT;
 
-	memcg_slab_free_hook(s, slab, &object, 1);
+	memcg_slab_free_hook(s, slab, &object, 1, true);
 	alloc_tagging_slab_free_hook(s, slab, &object, 1);
 
 	if (unlikely(!slab_free_hook(s, object, free_flags)))
@@ -6742,7 +6742,7 @@ static __fastpath_inline
 void slab_free_bulk(struct kmem_cache *s, struct slab *slab, void *head,
 		    void *tail, void **p, int cnt, unsigned long addr)
 {
-	memcg_slab_free_hook(s, slab, p, cnt);
+	memcg_slab_free_hook(s, slab, p, cnt, true);
 	alloc_tagging_slab_free_hook(s, slab, p, cnt);
 	/*
 	 * With KASAN enabled slab_free_freelist_hook modifies the freelist
@@ -7042,7 +7042,7 @@ void kfree_nolock(const void *object)
 
 	s = slab->slab_cache;
 
-	memcg_slab_free_hook(s, slab, &x, 1);
+	memcg_slab_free_hook(s, slab, &x, 1, false);
 	alloc_tagging_slab_free_hook(s, slab, &x, 1);
 
 	if (slab_want_init_on_free(s))
-- 
2.56.1

