Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796653193;
	b=TWpYcjV0IyfPzee0+O9eHLAld1dLs2l4XFSSTDsMSar+h5UgtSeC9i4fLLUD/7ORHbll
	 hlBQQihnOTv1lE8SqpzZO9ZtOXvQ7USKGiAqBWJL/2ZvNBFjQSvHKI94MhEjH1RqQzRqW
	 XHOjaDzQ7he5+libTazPXl1hONgol4P7EufmjWPVnChHl9vwt6aacea5LWT9zZIp/xMPn
	 g8JIjvL2oKvqv7lRruOP//xSRf5OFDecIsjCJoRUtH2wUzrnLJUHUqrto6nUUIYkeWiE1
	 6SP8JU/zWKZit1QqL3DTZyk3amqtRW6DxEpEFw8mT3bsiV2z9/m18GjAwCyKwNfDAvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653193;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7F5U7eTxiIWkvfd5RuDxyOeLjk/4vC2YBBk73QGB0Bw=;
	b=KVyht0Jdwg/9WvdCoUvA9Tp9AlY0toFvpj62Y0aIkrVt5h5OHgQQsPhggG02FGXYeOp6
	 vgg1aGwH1vasohKQBI82BhfIPdvzglBYUfObibG+17ABuTB5n8/TzTnJxNFhqsdAcmmqV
	 /krW3Hls7TD7SDeedJeJADOx8gu7tU3GLiUSqw7AMinh1oyPO2l3PBRQ4dhq70F0aVXbI
	 I/j1i1xm9qi0JMmXikmnJPBkeQr3CAF8wFn/BFezYGj1i8newgNcXJY0YneeEd6fybPAM
	 TYdO0zR/S8vCfdQPe0d1FUk5Nr+IixA2jdn79poApYMb6Y6+NMNSKx0i5ULVN/2SlIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BIlIRBVi;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 342FE606A68F
	for <cgroups@vger.kernel.org>; Mon,  7 Dec 2026 14:19:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 342FE606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BIlIRBVi
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-845788309b4so1452286a34.1
        for <cgroups@vger.kernel.org>; Mon, 07 Dec 2026 06:19:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796653192; x=1797257992; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7F5U7eTxiIWkvfd5RuDxyOeLjk/4vC2YBBk73QGB0Bw=;
        b=BIlIRBVi7we0QDrCMRB/FxlLjO4zTRjV9ianTugsqHZa0oBCeIv4vQEwI6NkqlIIsl
         4GMIju7NjaWacR1Wyo0bUMdw4DWLPK/NmV9H1NxOJnGoXmLvz3OAN+MjVsybkvV7jd5I
         PgqRBi0+aNZ+PJY2ddD17KKvujyysz/jjYc2DQfAcvtOk4Py+Hx9q9+5X0iAMCzsf/7N
         DN2RbbLaInGsn40v05kQ4vkeIINd/8QABb0fvdmazEfaOaUwjTe6nAfsVIYq81uQA/aG
         1odO4/5z4smNdNFS56BztFRqRri5qVhTVxtFF0eRngTcPjHxRKsTprCxaDEr/5H6+uqE
         vd2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796653192; x=1797257992;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7F5U7eTxiIWkvfd5RuDxyOeLjk/4vC2YBBk73QGB0Bw=;
        b=CDNmYXxdstFuNRtq8B6Zr6/7TXQa/U6TLa2bXuxWFIiW19zSbQ/uPX0sdnLc0e0Hii
         MQllnvq0dYnqipZANkD71GLzJKvrsrT0Ao5fus8SJDdhpQTAEDaxLcJmnvQCvKoYi4Um
         9ML3Cktdlv+WEbYm3uZE449Sb7UDJjxkgZNfHFzQ64FrEEQfbt9GZkxR8Ogx2EvV3WoK
         tItaZSWWZLMau3iaDzFQ7pJ5QUfhAhbL5dv2MaIOf4qrjTKiVGBWHSdamaIc6aISyQmb
         vf7+5h57ttcWoGOZCHmfyn9IFSCgooYtQHHxIv2SRW6etmJxadws5ZBAtZBL3IvRybJv
         l+Dg==
X-Forwarded-Encrypted: i=1; AL+hErExizxdE0oVnQ2pir8pAXRNE7ZSwqOX8sL7auFwXMF941NaLGAyzOJAwwqCySAVSGjCduyKxVDW@vger.kernel.org
X-Gm-Message-State: APuU4Z+WlRSiZpDMKaaVL198D8Olo8eFiEIkXXhlMrHBZkimY8uFhGIM
	67XUZ+G4z0iIH0Ef0BCDaSJfEXWqOq/tQeYxjsSW24ivOwxOY/P795Db
X-Gm-Gg: AZFdTZfliJ0hyC1xXVGVTq4XALpMyaBEmewQB90UhfEmGK5Zx6fJ5q1sJfQzWG+c1ql
	pb6j2jtJtQ3QL8d5fyzBUCxCfs8+wfChfgW+ibKRE7tgLYQQsHGgiyWKm+3Vk4+b+xoYj9zRXk/
	zgg1crpot/iyKOcB4JCmHu6MBeYDLli917bMKLLAS8euEzyWYV12Q1/UxdVEL1o/WsZPv3l1hML
	iZgd2/u0NiITQx+IE41o+snuUsydPPI6gQqhYZZJAPWXEmaUO+1l47hahHHX5Yg4ECJRo7+AqYg
	74hPCoUL5YiFheo7zaTgxtQ39M1zjFoCKwcn655eIffsG3nh7WE3UMT9WZzagX0arTC7e3ZHrPe
	lxeeDiAiiKnMIuKDCZvaEHBayqECA8Rkb7CTijaWOr8bqlF5WPs5W2pLwZtzQgRYJAbdR5BHJWu
	LdbGqZepIMTF+IHcBzDEQSrvTQ6SyZqmqromGaqX+UYKaRaTK0a9EIrBLtNChOkBTdqYjQiinWj
	VHNijBYCkaMIgTAXmqBz6ws+b/iYIO4pIpsNjxwUauD+kaueKf2//ka5xiIt8aSFBIDXtjIBNhL
	DRt+pOVBzu5vAzg0GUnDbqLBj/rLeEURSHUa+dBsUz1ArCv9jGp8xu1ZB9Em5A==
X-Received: by 2002:a05:6830:230b:b0:862:c3b7:c2b0 with SMTP id 46e09a7af769-863f898c267mr11058473a34.9.1796653192243;
        Mon, 07 Dec 2026 06:19:52 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:1a::])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8313e75sm10688441a34.18.2026.12.07.06.19.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:19:51 -0800 (PST)
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: Johannes Weiner <hannes@cmpxchg.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Michal Hocko <mhocko@kernel.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>
Cc: Roman Gushchin <roman.gushchin@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Harry Yoo <harry@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Maarten Lankhorst <dev@lankhorst.se>,
	Maxime Ripard <mripard@kernel.org>,
	Natalie Vock <nat@pixelcluster.dev>,
	Tejun Heo <tj@kernel.org>,
	Oscar Salvador <osalvador@suse.de>,
	Balbir Singh <balbirs@nvidia.com>,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kernel-team@meta.com
Subject: [PATCH v9 RESEND 6/7] mm/memcontrol: add stock to the memsw page counter
Date: Mon,  7 Dec 2026 06:19:39 -0800
Message-ID: <20261207141943.3506310-7-joshua.hahnjy@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261207141943.3506310-1-joshua.hahnjy@gmail.com>
References: <20261207141943.3506310-1-joshua.hahnjy@gmail.com>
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

Attach legacy memsw page counters to their own seven-slot per-CPU
stock. Charge, refill, drain, and hotplug handling now operate on the
memory and memsw banks independently.

Factor the common drain scheduling into schedule_stock_drain() now
that both stocks use it.

If the memory charge fails, roll back only nr_pages from memsw. Any
batch surplus the memsw charge already placed in the memsw stock
stays cached, like any other stock slot.

The separate banks can hit, contend, evict, and drain independently,
so their raw counters can temporarily drift by their cached amounts.
The previous patch preserves the user-visible cgroup-v1
memory <= memory + swap invariant by reporting memory.usage_in_bytes
as the smaller raw value.

Signed-off-by: Joshua Hahn <joshua.hahnjy@gmail.com>
---
 mm/memcontrol.c | 64 ++++++++++++++++++++++++++++++++++++-------------
 1 file changed, 48 insertions(+), 16 deletions(-)

diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index 3d35b80569397..a9f32e31369d5 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -2101,6 +2101,13 @@ static DEFINE_PER_CPU_ALIGNED(struct page_counter_stock_pcp, memory_stock) = {
 	.base = &memory_stock,
 };
 
+#ifdef CONFIG_MEMCG_V1
+static DEFINE_PER_CPU_ALIGNED(struct page_counter_stock_pcp, memsw_stock) = {
+	.lock = INIT_LOCAL_TRYLOCK(lock),
+	.base = &memsw_stock,
+};
+#endif
+
 /*
  * NR_OBJ_STOCK is sized so the entire hot path of obj_stock_pcp
  * (lock, accounting metadata, nr_bytes[] and cached[]) fits within a
@@ -2205,12 +2212,30 @@ static bool schedule_drain_work(int cpu, struct work_struct *work)
 	return true;
 }
 
+static void schedule_stock_drain(struct page_counter_stock_pcp __percpu *stock,
+				 struct cgroup_subsys_state *root_css,
+				 int cpu, int curcpu)
+{
+	struct page_counter_stock_pcp *pcp_stock = per_cpu_ptr(stock, cpu);
+
+	if (test_bit(FLUSHING_CACHED_CHARGE, &pcp_stock->flags) ||
+	    !page_counter_stock_flush_required(pcp_stock, root_css) ||
+	    test_and_set_bit(FLUSHING_CACHED_CHARGE, &pcp_stock->flags))
+		return;
+
+	if (cpu == curcpu)
+		drain_local_stock(&pcp_stock->work);
+	else if (!schedule_drain_work(cpu, &pcp_stock->work))
+		clear_bit(FLUSHING_CACHED_CHARGE, &pcp_stock->flags);
+}
+
 /*
  * Drains all per-CPU charge caches for given root_memcg resp. subtree
  * of the hierarchy under it.
  */
 void drain_all_stock(struct mem_cgroup *root_memcg)
 {
+	struct cgroup_subsys_state *root_css = &root_memcg->css;
 	int cpu, curcpu;
 
 	/* If someone's already draining, avoid adding running more workers. */
@@ -2225,21 +2250,13 @@ void drain_all_stock(struct mem_cgroup *root_memcg)
 	migrate_disable();
 	curcpu = smp_processor_id();
 	for_each_online_cpu(cpu) {
-		struct page_counter_stock_pcp *memory_st =
-			per_cpu_ptr(&memory_stock, cpu);
 		struct obj_stock_pcp *obj_st = &per_cpu(obj_stock, cpu);
 
-		if (!test_bit(FLUSHING_CACHED_CHARGE, &memory_st->flags) &&
-		    page_counter_stock_flush_required(memory_st,
-						      &root_memcg->css) &&
-		    !test_and_set_bit(FLUSHING_CACHED_CHARGE,
-				      &memory_st->flags)) {
-			if (cpu == curcpu)
-				drain_local_stock(&memory_st->work);
-			else if (!schedule_drain_work(cpu, &memory_st->work))
-				clear_bit(FLUSHING_CACHED_CHARGE,
-					  &memory_st->flags);
-		}
+		schedule_stock_drain(&memory_stock, root_css, cpu, curcpu);
+#ifdef CONFIG_MEMCG_V1
+		if (do_memsw_account())
+			schedule_stock_drain(&memsw_stock, root_css, cpu, curcpu);
+#endif
 
 		if (!test_bit(FLUSHING_CACHED_CHARGE, &obj_st->flags) &&
 		    obj_stock_flush_required(obj_st, root_memcg) &&
@@ -2265,6 +2282,9 @@ static int memcg_hotplug_cpu_dead(unsigned int cpu)
 	/* no need for the local lock */
 	drain_obj_stock(obj_st);
 	page_counter_drain_stock_fully(memory_st);
+#ifdef CONFIG_MEMCG_V1
+	page_counter_drain_stock_fully(per_cpu_ptr(&memsw_stock, cpu));
+#endif
 
 	/*
 	 * A drain work queued before the CPU went away is executed by an
@@ -2273,6 +2293,10 @@ static int memcg_hotplug_cpu_dead(unsigned int cpu)
 	 * the CPU comes back online.
 	 */
 	clear_bit(FLUSHING_CACHED_CHARGE, &memory_st->flags);
+#ifdef CONFIG_MEMCG_V1
+	clear_bit(FLUSHING_CACHED_CHARGE,
+		  &per_cpu_ptr(&memsw_stock, cpu)->flags);
+#endif
 	clear_bit(FLUSHING_CACHED_CHARGE, &obj_st->flags);
 
 	return 0;
@@ -2662,8 +2686,8 @@ static int try_charge_memcg(struct mem_cgroup *memcg, gfp_t gfp_mask,
 
 retry:
 	if (do_memsw_account() &&
-	    !page_counter_try_charge(&memcg->memsw, nr_pages, &counter, false,
-				     NULL)) {
+	    !page_counter_try_charge(&memcg->memsw, nr_pages, &counter,
+				     may_batch, NULL)) {
 		mem_over_limit = mem_cgroup_from_counter(counter, memsw);
 		goto reclaim;
 	}
@@ -3100,7 +3124,7 @@ static void obj_cgroup_uncharge_pages(struct obj_cgroup *objcg,
 	if (!mem_cgroup_is_root(memcg)) {
 		page_counter_refill_stock(&memcg->memory, nr_pages);
 		if (do_memsw_account())
-			page_counter_uncharge(&memcg->memsw, nr_pages);
+			page_counter_refill_stock(&memcg->memsw, nr_pages);
 	}
 
 	css_put(&memcg->css);
@@ -4230,6 +4254,10 @@ mem_cgroup_css_alloc(struct cgroup_subsys_state *parent_css)
 		memcg->memory.stock_css = &memcg->css;
 		page_counter_init(&memcg->swap, &parent->swap, false);
 #ifdef CONFIG_MEMCG_V1
+		if (!memcg_on_dfl) {
+			memcg->memsw.stock = &memsw_stock;
+			memcg->memsw.stock_css = &memcg->css;
+		}
 		WRITE_ONCE(memcg->swappiness, mem_cgroup_swappiness(parent));
 		memcg->memory.track_failcnt = !memcg_on_dfl;
 		memcg->memsw.track_failcnt = !memcg_on_dfl;
@@ -5863,6 +5891,10 @@ int __init mem_cgroup_init(void)
 	for_each_possible_cpu(cpu) {
 		INIT_WORK(&per_cpu_ptr(&memory_stock, cpu)->work,
 			  drain_local_stock);
+#ifdef CONFIG_MEMCG_V1
+		INIT_WORK(&per_cpu_ptr(&memsw_stock, cpu)->work,
+			  drain_local_stock);
+#endif
 		INIT_WORK(&per_cpu_ptr(&obj_stock, cpu)->work,
 			  drain_local_obj_stock);
 	}
-- 
2.53.1-Meta

