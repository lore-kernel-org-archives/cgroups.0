Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796653194;
	b=UNZpn2lIn6fcup0J86wbVZY9IDUEykmQZtrYtoG/SCZs8aGBcfSho5bNhDnwUFDyqRVO
	 MPn+bPibOuD6kHDcK4S9kU+3X714uB97yroVs2uzZMMJQeLX+lA5r7rO845UprXRjLys4
	 /ZqGpkduvuyQ0+m7aPnluQFvn2ndTZXV3EK4FzudXJK05otyJI2bSO1ohgOcoDe3EAhbq
	 /bax+067fPrHZzmFnYwgvOZTO8nON+cOhFeYiuE+neCNz4cvToR4FpsFxrHF/Qk9eiAYT
	 0a/wbsrwkjwR35qyRdTDq86lNdpDhj60e4Q81zMsDtoUc8qnRueGVSnwV3AK6N6dclQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653194;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eo0A8efpB5AMcT0Dc929pjYdCB4sQDDAHRCaC7+vqV0=;
	b=Xh2TjVbQ3TUikrAarIXfl1nk3ZECqYEuWjoDYZzwKuVblp7QKPOyop/Jfkm8XoQjAMyN
	 dTiQVGJ6spRbO1YYEmLuJ+4rO3HHaEYBZ8WvctGkiapvpACURss416yOkA5p/nYMQbfBC
	 WR0w8qc+t5kr5HWzoUWxd177ilFuYIN1jOLW6kTv/T2uTyB3OBEUui//3A07Ooh+2Humr
	 xj0jWgNNroB+KDJ4cgRhgLIe/+3vZG4di5+MwH+kpdEvJMxZSrjZyDpKwWeuSw4Js5rkC
	 Oc5DoCDRiJul+VfQzSZIXknLaSA8gCO2cg2Kohn56byZri1YthrPky1n/XugYYVhMfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=deDeLWvG;
	arc=none smtp.remote-ip=209.85.167.170
Received: from mail-oi1-f170.google.com (mail-oi1-f170.google.com [209.85.167.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 492CF606A6B3
	for <cgroups@vger.kernel.org>; Mon,  7 Dec 2026 14:19:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 492CF606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=deDeLWvG
Received: by mail-oi1-f170.google.com with SMTP id 5614622812f47-57e49de1d8bso1736630b6e.2
        for <cgroups@vger.kernel.org>; Mon, 07 Dec 2026 06:19:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796653193; x=1797257993; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eo0A8efpB5AMcT0Dc929pjYdCB4sQDDAHRCaC7+vqV0=;
        b=deDeLWvGKjmzjkvSqVJ5b1Mzxvm1yEwkEyPhNEaeHfsud5wpGXztGaj714LVOBJURG
         xMVoP9E5AU9tDIQZioK+KomA9JWKaGNV2SrZBryyPj4jyzUE6iZE67KM6v0g3Ng//b5V
         bkQTJlqmhV/DOp7RQvfoxgyryhGN36heUfHPCRtSMMgZFZz2/kGxULIWYwBZ+1JmB9fu
         g2kAmjXnN44/KEWDLd11gWeYIlarePW+6WYvCeds7OsdgBEX4+9NAxPYCup86bGUk9KY
         tqxDJ3UHD0sT7u5zzVmym0naTKKGnVfq+765Y0pUVD7Y2Lpog9aGXX7BXG7aNOddMwk3
         bwiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796653193; x=1797257993;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eo0A8efpB5AMcT0Dc929pjYdCB4sQDDAHRCaC7+vqV0=;
        b=vavRkFQHeRnPJ8+GbalN8o5k3DEr7IvOx7JN6FzzoD+F8NKkLksK7gZYs+xQ/nkY5J
         LN9hkErjju+3zYm4LUmR7KlC4o+TH5PCQDuEloraNkYmBl0YbSQ2yLd+06UzJEsx8JTk
         QKQBGFaZM46bCB4KgkJlWGvUy4L1DivjH02EzCkaC9y0M2j+UlzsmCL+Tp2/sSVKpq/J
         PXvslJlrTuP5iC0ONMGWjjt+3xEBf35vybpexFc6QBqbvpLfEE3ZfxQ5PxPt4pSlOBCJ
         UtYGtssWQvgSiZBsC9iiz+WRpjsEjXY4b4pZ23rFeMtHVIaTCllZCkOxOZ7JO8SRbCDT
         pH9g==
X-Forwarded-Encrypted: i=1; AL+hErE1GkSEOZfjxI5ebL7jqm8YGqRm5zcH73rcCvrHxqpw5+rhloBKMPon/mVMntGndqZRbFXmhMt0@vger.kernel.org
X-Gm-Message-State: AB4q+uH4dKTBB4+wnv2J60exra1fuDCC9Ll4JA2kZBxVALtbNjk1HlxF
	tQFhnFWy7lJug/fhODfJobAf/4VbyIbn8E43U2H0XLr7mAZoXXe6w60H
X-Gm-Gg: AZFdTZfllDUrQcxd4AZ9Y1u+wJWNZUXk5R7l9YhQU0utmlA3Kw+SxPNGPSVu8+FLTMd
	wICuyDYXHJNZMrerW34KELsj6AF5oAKkMy7eBVef1WYv73umCg0OIFSv+x48Y2EpuHa15rzjRem
	2bri4FEsZ3hCkRPQwOF5eiHgQwzWReAL40uGkU5+CfahFe9cziG4IjQeIJyJPORIMY+5WCZf5dw
	WwQ28fnku06JKdmcRTEDdyD7o0zY7uWchP0OO+O704NPX1B66idXNgkotpp4087YSQJkS7ZHdqG
	5o9vHTBuleMlm7gYso78D3cTtTowmctr+j6o8AVNpQ4qbvvI33ag4w4AMarCQ1sa+l9nf9RNqeL
	aOSunL6arjXvj9WhatlvEJO+B3v7xoX6neznwFo9YtCYn19cmKOup3WJrFDF6c5+hfdb8VhjzUA
	RjVGNBYKtLutSS8xmQQwA18NSUMcw7OWICXzNY7d2S1LnKpEg7OSVydwcUlDoupd5tFUaSI/jI0
	CKVhYwatnlYWE+0KXHuhl1/l78aPIsKxGHpYY5HexYA4fulvMQfBywEhSMDCei9sq1Bz9wm8UnU
	Qzz/iSymdDvqxEaJ9dYCmpj3fIQpoqh/GuH4ZtaF9l5SuwIvjBnzSyLI2P9w
X-Received: by 2002:a05:6808:50a7:b0:4dd:18c7:544d with SMTP id 5614622812f47-57f207123bemr10263680b6e.31.1796653193228;
        Mon, 07 Dec 2026 06:19:53 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:5d::])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f4316d6sm7886083b6e.2.2026.12.07.06.19.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:19:52 -0800 (PST)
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
Subject: [PATCH v9 RESEND 7/7] mm/memcontrol: restrict memory stock to leaf cgroups on v2
Date: Mon,  7 Dec 2026 06:19:40 -0800
Message-ID: <20261207141943.3506310-8-joshua.hahnjy@gmail.com>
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

In the old memcg_stock world, non-leaf cgroups in cgroup v2 usually did
not get directly charged, since new processes can only live in leaf
cgroups. This meant that stocking was usuaully only for leaf cgroups.

In the new page_counter_stock world, stock belongs to each page_counter.
To prevent unused stock from accumulating in non-leaf cgroups, prevent
stock refills on cgroups once they have children, and schedule drains on
non-isolated CPUs that stock the parent.

CPUs that are not drained because they are isolated or because there was
a race with a refill may keep a stale slot for the parent. This is OK,
since the slot is never consumed or refilled, and will eventually get
drained like any other stale stock through stock eviction or draining.

One behavioral change is that processes that do charge directly to
interior cgroups now do not stock. Reparented objcgs or swap-in
charges used to refill and leave stock in non-leaf cgroups, but we drop
this in favor of not stranding unusable charges in parent cgroups.

Signed-off-by: Joshua Hahn <joshua.hahnjy@gmail.com>
---
 mm/memcontrol.c | 33 +++++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index a9f32e31369d5..ac7f67b535446 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -2229,6 +2229,22 @@ static void schedule_stock_drain(struct page_counter_stock_pcp __percpu *stock,
 		clear_bit(FLUSHING_CACHED_CHARGE, &pcp_stock->flags);
 }
 
+static void mem_cgroup_disable_stock(struct mem_cgroup *memcg)
+{
+	struct page_counter_stock_pcp __percpu *stock;
+	int cpu, curcpu;
+
+	stock = xchg(&memcg->memory.stock, NULL);
+	if (!stock)
+		return;
+
+	migrate_disable();
+	curcpu = smp_processor_id();
+	for_each_online_cpu(cpu)
+		schedule_stock_drain(stock, &memcg->css, cpu, curcpu);
+	migrate_enable();
+}
+
 /*
  * Drains all per-CPU charge caches for given root_memcg resp. subtree
  * of the hierarchy under it.
@@ -4341,6 +4357,9 @@ static int mem_cgroup_css_online(struct cgroup_subsys_state *css)
 	 */
 	xa_store(&mem_cgroup_private_ids, memcg->private_id, memcg->private_id_objcg, GFP_KERNEL);
 
+	if (cgroup_subsys_on_dfl(memory_cgrp_subsys) && css->parent)
+		mem_cgroup_disable_stock(parent_mem_cgroup(memcg));
+
 	return 0;
 free_objcg:
 	for_each_node(nid) {
@@ -4393,6 +4412,20 @@ static void mem_cgroup_css_offline(struct cgroup_subsys_state *css)
 	drain_all_stock(memcg);
 
 	mem_cgroup_private_id_kill(memcg);
+
+	if (cgroup_subsys_on_dfl(memory_cgrp_subsys)) {
+		struct mem_cgroup *parent = parent_mem_cgroup(memcg);
+
+		/*
+		 * The parent's online_cnt counts itself and its children.
+		 * Once the current css is offlined, a parent with an online_cnt
+		 * of 2 will become a leaf again.
+		 */
+		if (parent && !css_is_dying(&parent->css) &&
+		    atomic_read(&parent->css.online_cnt) == 2 &&
+		    !mem_cgroup_is_root(parent))
+			WRITE_ONCE(parent->memory.stock, &memory_stock);
+	}
 }
 
 static void mem_cgroup_css_released(struct cgroup_subsys_state *css)
-- 
2.53.1-Meta

