Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006904;
	b=P7ejA+AMoKZT9vaMfQPOgYPRSfqqwIkMC++xEBPWihB+6Wwcz9BE14Ba7ScAQvjplIrF
	 84ogmb79oijJLNAxFGsazYELHgBt+8gIzTiw+4R+l6vpKmRZLQ3hbrg2vYHt79D263+c2
	 mz3g78UDFcFS1/VL7UfZw4d5a+oMr/Fc6pO7A10cPC+WjUVGFfmvxCSwfZrsicCVMyHoR
	 6zC5TnksdnFWAQtbCDqq8Z/zcKapD8MOuh+6YmyNYvUhBOi63Y/RaXP/DF1KUcLZ4UajI
	 zPb6bdVB5HZSpKK3oKh65D1e1/fBC64WOTNsIamyPpn4VOqF0x0tZp6L8oOJKooDLbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006904;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hARk2MIj7b/u440odi43cekB4Qrt9cJFbo7Trib3HKM=;
	b=2NoWjsnwf62+7vh71y3T1LOiVYnai/Mg2z5C/arjne9wYOi+I3epifF4sbkxJUE/AXXL
	 VBucFFRGH3mx1X01A8Kvdrk/53+pm3ZDipwelVtPqrVFiBKJtDcF77IybJNThmAk2auiQ
	 /4kMJQYCAM/fjdQmekPZBZ200Z6D1X1EIvzGmHJihiOlYD2CbPJT/m1jFrhkmZbJ1IErp
	 jdVLiryWX5mQNKmIjM5b1pOGjBhVl5Npl2B5kj4tbvy40Yi/oJoMdxWNJuqbbUmMpn+Tk
	 7ZEBU4Z3834XinZQgk1jTEY+v0Eitox0nkpgFe7pFx+Vjs9oWzFIlAT9TOAdZ8Mml5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vQ8wWF9Q;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44F16606A6B8
	for <cgroups@vger.kernel.org>; Fri, 11 Dec 2026 16:35:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44F16606A6B8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vQ8wWF9Q
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-86103aaac12so457905a34.0
        for <cgroups@vger.kernel.org>; Fri, 11 Dec 2026 08:35:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797006903; x=1797611703; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hARk2MIj7b/u440odi43cekB4Qrt9cJFbo7Trib3HKM=;
        b=vQ8wWF9QFOEvqaZG6/ZPv2DY6Su1NcfTUAhW3G9C0E19eg4juCzpgulj/gegDcN/cG
         ML76A9LK3Sb17NvIgVr3xMmIvbdXdw1byF6c4gZxqLtMrYNcY/IQwRcXBZxLWhOe8k3l
         srYbU0ah5QV4k83bGXxpJy2QnVG1asdNRa+uDJdipnwlqo7WHyEvGgk3h64YXfcRtfP/
         MaNbp4k53Jb76c/TfVqnC5eBfKjVfb6y0YCiBzotY4nODNEKVQr0Z8NiDoYbKJdO+qW5
         eP9X7CX/gqQZWbpPCsNYk58w8VR/0P+PinzAHXiSi1nY1Dxz0008yy4w++DvWvEyi+L2
         NMoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006903; x=1797611703;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hARk2MIj7b/u440odi43cekB4Qrt9cJFbo7Trib3HKM=;
        b=18Mu4+EvA9de/dGEv8gKhq0oabsX0Deiztka8KmXdiNxZtOLaWj15JSwAhp7jMZuZ3
         UBMU6vuKDp3hwC36fjSJIj+g1avTjifLpg/ap5dWQfd+IEtKdm8YohM9kon1tYRfCDQk
         ozCD+VmQk0BFUx7TOGekBUI6yU6UEDVInkneiG3gbQd4xvgPzOnXe1FeuT05STFCXlSl
         ZJ2wlxiWaTK9Td1EZ1JqhmTxd7tim6Ys3+WmK9EQfdZvjMjE+IQbru3LiJnlIrG4pmyz
         IEdLcyaxGggipQyTYZxla9Q+5ehgnpLEhEgXFGgbAH73A/4wzNLtVeuVWBravC/MmACR
         TdzQ==
X-Forwarded-Encrypted: i=1; AL+hErFFTVnNqVE05DpvbrUu8m/y/ZP+nGm1GSF6+fvq9ydtP+UChZXgMPtxg9/FuET+CfBcesbSCX6C@vger.kernel.org
X-Gm-Message-State: APuU4Z+BxIocEfXohqawDunwg79Ir4Co/DAIxm70arXEVkuhH+EmT9+f
	oco/37UdA3tGTFQrN2VenzmBdMZfq/B1VmqenOW7Yhrfkof50lmMnxaK
X-Gm-Gg: AZFdTZchvXW6O/QhmfCbRSKP/nsXn63ne9uu9or3cAJvryG4iQMQ7D49oShPb5AICUj
	4TP0WtoI8syt3mMjaaZ2wLjylXdvIvF2s95r9jWOUUsA4QRS8yE3/aurz9iJZiEw0OhYYguOck2
	9RbB0jFO7XLW90UoO3UO0XiiJvND6WQbxYX+682mEBcHUSut6K7btylEx9/YhUpOzIxevxsRJEd
	PG1+8O06s8HNzDBZMuqGK3KfVRbrBRIgYRZC2L831d8GyRVYLopvtB4u3YnZQyqf0nvqkz8pzBT
	ItMvIEgp2kbyxtP3LrfUHck6mj0hLWyesV2ljXtbuWq+6lX4RKa721/gfQ4vbvw+xZM1ZaT9qHO
	kF5JBQwsoFNcgBKvOVt7A8JeZ4kNy15K4kZNfYGZZhew9jgrRHinpPu7gU8e/TxpdV4EX9jd6MF
	qb1bQo32GVZ3Ntsso6XNe6UpP4r4x/ceEL6ubZsVRQEjbXjjP3wOuNJG1srzWuo5NTxg5Dgz/Aj
	YkYHGbwcPLfIAh3gw2MAT/6Tps2he1tADomQdDaA+0l2iZ1dFxSFDJOpf3BGY6Z7jqSuTzeAojf
	wcvEVT7q3w4t79Y/ikZc9kO2+8NQohhBXZWp9ujLen7/JsFqhuzdpjP3+MDC
X-Received: by 2002:a05:6830:270b:b0:862:af88:e9bb with SMTP id 46e09a7af769-8645faa1271mr1680416a34.1.1797006903171;
        Fri, 11 Dec 2026 08:35:03 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:d::])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86460d98bc3sm1880991a34.22.2026.12.11.08.35.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:35:02 -0800 (PST)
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
	Chris Down <chris@chrisdown.name>,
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
Subject: [PATCH v10 6/7] mm/memcontrol: add stock to the memsw page counter
Date: Fri, 11 Dec 2026 08:34:53 -0800
Message-ID: <20261211163455.2088401-7-joshua.hahnjy@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261211163455.2088401-1-joshua.hahnjy@gmail.com>
References: <20261211163455.2088401-1-joshua.hahnjy@gmail.com>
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
index bd14e6b84b726..5f05a268c7144 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -2103,6 +2103,13 @@ static DEFINE_PER_CPU_ALIGNED(struct page_counter_stock_pcp, memory_stock) = {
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
@@ -2207,12 +2214,30 @@ static bool schedule_drain_work(int cpu, struct work_struct *work)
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
@@ -2227,21 +2252,13 @@ void drain_all_stock(struct mem_cgroup *root_memcg)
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
@@ -2267,6 +2284,9 @@ static int memcg_hotplug_cpu_dead(unsigned int cpu)
 	/* no need for the local lock */
 	drain_obj_stock(obj_st);
 	page_counter_drain_stock_fully(memory_st);
+#ifdef CONFIG_MEMCG_V1
+	page_counter_drain_stock_fully(per_cpu_ptr(&memsw_stock, cpu));
+#endif
 
 	/*
 	 * A drain work queued before the CPU went away is executed by an
@@ -2275,6 +2295,10 @@ static int memcg_hotplug_cpu_dead(unsigned int cpu)
 	 * the CPU comes back online.
 	 */
 	clear_bit(FLUSHING_CACHED_CHARGE, &memory_st->flags);
+#ifdef CONFIG_MEMCG_V1
+	clear_bit(FLUSHING_CACHED_CHARGE,
+		  &per_cpu_ptr(&memsw_stock, cpu)->flags);
+#endif
 	clear_bit(FLUSHING_CACHED_CHARGE, &obj_st->flags);
 
 	return 0;
@@ -2671,8 +2695,8 @@ static int try_charge_memcg(struct mem_cgroup *memcg, gfp_t gfp_mask,
 
 retry:
 	if (do_memsw_account() &&
-	    !page_counter_try_charge(&memcg->memsw, nr_pages, &counter, false,
-				     NULL)) {
+	    !page_counter_try_charge(&memcg->memsw, nr_pages, &counter,
+				     may_batch, NULL)) {
 		mem_over_limit = mem_cgroup_from_counter(counter, memsw);
 		goto reclaim;
 	}
@@ -3109,7 +3133,7 @@ static void obj_cgroup_uncharge_pages(struct obj_cgroup *objcg,
 	if (!mem_cgroup_is_root(memcg)) {
 		page_counter_refill_stock(&memcg->memory, nr_pages);
 		if (do_memsw_account())
-			page_counter_uncharge(&memcg->memsw, nr_pages);
+			page_counter_refill_stock(&memcg->memsw, nr_pages);
 	}
 
 	css_put(&memcg->css);
@@ -4239,6 +4263,10 @@ mem_cgroup_css_alloc(struct cgroup_subsys_state *parent_css)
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
@@ -5872,6 +5900,10 @@ int __init mem_cgroup_init(void)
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

