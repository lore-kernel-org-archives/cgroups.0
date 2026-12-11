Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006906;
	b=qSAf15WzEOQyeUwHugZ2aQppLj8tsNUYJsMVW3QPigV15r2UokUAdQS5s/JANl2AfPXL
	 r5bjGusFkpiX7C1JKndlBOWy055+smr0DcjYV3yKcQZ30doE+UO136mFN5pPwdrceK4ER
	 udUxH73rDVl7/1hGtj6hFCgwccNSgWH/8lLQq3Oh2QWIaOsr5G4X8phQw77trNiy+yeLI
	 b4bIReoBhtH0/DvOmzLnAa4DWnhCg+Sxi0JCT7CquWHwPh+sy03ZkSMGs8z2SWFsenPiT
	 kCfjhuF8Cgpp1chY5YgHrPRM7FsqqYNevOCY5IzKVAIupWOJSN1x5+nbsnlYD43GKVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006906;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=apH6eJ8GHYKywpLRueRgzq+eojad2XLMNr3CBGM/z2w=;
	b=5uECZuaOhmTsumAGgtFXvRgqzILFFqYvo/W988nNgM8BjeBEiUU+Z+kiyYB4Wf+K0iUP
	 C+GBM4uRbEyJ0QGSg5q3P6t8AYY2zkJ+HhHK9UwcX+3nFlqQY38arbqi12IBTIvrCh7Wn
	 CM6HXWtBM4CRLCRK88leUXNCZ2tdcPw8ccrd+CykNvZrhV8yJw7Di61vpmmoQ7m8EWig2
	 Hgpe4HaX+MuefC934b/TK8TfOm5lVjhVsVMWVpr2bodscTLkSiaZPKcUH22m5zYHn6TO9
	 AZSu+hEVeByVK8PnexMB1ekMesf5XemScpU9OcD9fnZpANOhh8lGkJvPZ7vJTNxX+lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=reEN0tCr;
	arc=none smtp.remote-ip=209.85.161.50
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com [209.85.161.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EE33606A689
	for <cgroups@vger.kernel.org>; Fri, 11 Dec 2026 16:35:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EE33606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=reEN0tCr
Received: by mail-oo1-f50.google.com with SMTP id 006d021491bc7-6e560e00a86so599856eaf.1
        for <cgroups@vger.kernel.org>; Fri, 11 Dec 2026 08:35:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797006904; x=1797611704; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=apH6eJ8GHYKywpLRueRgzq+eojad2XLMNr3CBGM/z2w=;
        b=reEN0tCrH/9OUJsqar/nVBHCWCewZQ2/M7QxC36zGDSuhwX4tm+dB+3te781Q04czC
         4ZrOEXRaCr+DSnXUWiGavzPhjkY7hJ1Q7+z5kT9v2AhTklFfaO/SNm3cOeuJ2Ea4YGDC
         Nd707dEu1zLMAnsjqeM4jQQhnKZ2ipCEAkFl0FBzYZRmtSUegGx6qRDmZ90Is9dTtX9x
         2Q06wOWvkEHo7zCTgDJS41ZuZMlpQteQMQKqWLHUnzNn09aWgXZR9+NsZrIdbrKsJlTR
         NeccUGFIEgTnJAdLn8fg0ud+M/DEdtOEZ9gh2vFKUMP5E5HNztOMN04QY3U5NNHppZ/B
         /g5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006904; x=1797611704;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=apH6eJ8GHYKywpLRueRgzq+eojad2XLMNr3CBGM/z2w=;
        b=oIInXyJ7/XzXJhdlEo3chV0L3+SoCs2uQbvorufwMi9eeeAgU8tbnJLNQilic+nWDY
         +AvDvrmarqZzjEAxQcHiTqrrTdDF12xgOIrXQe3gQwyxs999DV1P4RvkiT1fKYx8sCUC
         3ank7hh4jzjKg+QY5aJ0826faCPR0D0uawv46czbAVvNm1OAlwQp62SFWl6WHwtkCnCB
         P+lpRLO7hsFtnL9BuCRmbCUMCQmzxJDslxXIt8qiUj+wu21Nfoe667a0SWYB3fMZHpOt
         3i0hy78fctCDTQGT41UYC/AgUG6+3HejC/pYpNvwrcQt/qYu92bRZygdgsSGEPh400tx
         kpRA==
X-Forwarded-Encrypted: i=1; AL+hErHiH6yqmZE0+XXTfuIwJC6WDXevyq3AxsE8Nk+Ek5GMcGydvGPhfH768HGvesTMc1YaE9E/4w7e@vger.kernel.org
X-Gm-Message-State: APuU4Z89vHZjPFqQDB5/n7KF1qXk71jg8Asdu8RoXOgCV4GGZJHU01dF
	fgS4Iu0wzg8gxdz7KQWqTDNSOPwhC/TsiuJMD6IGWAZ02FNkvwvHb0t6
X-Gm-Gg: AZFdTZfrrVRRbDj+0F8JBIf+mmg7H82CHHdsSrtIpiVsRd7cQI00PtYekgUedCRG6aD
	htobPOVpNhgWzmgI06DBXulw1Puh1dwnqM+K+JkD2Mt9qEMikVeqoKpkfpMvMH7aMrOKyDaMqfy
	atvoPUTMXSjrVDiNAJ9Mh1RL1II3Deaj2L0hSIpgXtBp11iK20iILaDJyENqpcoT2SX9qXLHNVs
	KdyKGAZFTdzFXK2j6ahRcflLlI78Cgiuw8jjKbGzHzO2bh4bhqQ/0y2vlvKEOnYZA/opVEByG9p
	Y/Ol07ZdZarw6EFX8hUE/QyLX8we+zNoG25zlJUnaIeKGdkB+hJNnhS2frRBrclkaHYOrd49Rnb
	YpTF+t9jqzi8nboVZqjaE5N3luXgScgft2E+UIwgJQjM5BYjYHWPUmvLc6WN8fBFJZ4dWGFwjEr
	JsCDXLZnDfm0zVuYOvP7rYQJiUTyZNp64y6L3gEo75JrgpCb2zc/PcoQbqIk18VnHCZgw9JCwHK
	bdqrRl7juqpTDVhAvfWJmejP0Mr60MugDQZJc0CA8BstbmnUUE86KBXN/ai6Hvd+yMkCloyF+7d
	6/w4uwJb9D76cFRXOwa25nYocigocQysqTo+KO4kqnU5fzl+Wr8jKWCnmYkoCR0sdCJJEgLyw+a
	UecOIKw==
X-Received: by 2002:a05:6820:1889:b0:71b:7a02:9597 with SMTP id 006d021491bc7-71c4cf62d7emr2338260eaf.50.1797006904341;
        Fri, 11 Dec 2026 08:35:04 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:17::])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4fadd209bb8sm2378070fac.5.2026.12.11.08.35.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:35:04 -0800 (PST)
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
Subject: [PATCH v10 7/7] mm/memcontrol: restrict memory stock to leaf cgroups on v2
Date: Fri, 11 Dec 2026 08:34:54 -0800
Message-ID: <20261211163455.2088401-8-joshua.hahnjy@gmail.com>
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

In the old memcg_stock world, non-leaf cgroups in cgroup v2 usually did
not get directly charged, since new processes can only live in leaf
cgroups. This meant that stocking was usually only for leaf cgroups.

In the new page_counter_stock world, stock belongs to each page_counter.
To prevent unused stock from accumulating in non-leaf cgroups, prevent
stock refills on cgroups once they have children, and schedule drains on
non-isolated CPUs that stock the parent. When the parent becomes a leaf
again, re-enable stock.

CPUs that are not drained because they are isolated or because there was
a race with a refill may keep a stale slot for the parent. This is OK,
since the slot is never consumed or refilled, and will eventually get
drained like any other stale stock through stock eviction or draining.

One behavioral change is that processes that do charge directly to
interior cgroups now do not stock. Reparented objcgs or swap-in
charges used to refill and leave stock in non-leaf cgroups, but we drop
this in favor of not stranding unusable charges in parent cgroups.

Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>
Signed-off-by: Joshua Hahn <joshua.hahnjy@gmail.com>
---
 mm/memcontrol.c | 44 ++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)

diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index 5f05a268c7144..c2cc014e107bf 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -2231,6 +2231,44 @@ static void schedule_stock_drain(struct page_counter_stock_pcp __percpu *stock,
 		clear_bit(FLUSHING_CACHED_CHARGE, &pcp_stock->flags);
 }
 
+static void mem_cgroup_disable_stock(struct mem_cgroup *memcg)
+{
+	struct page_counter_stock_pcp __percpu *stock = memcg->memory.stock;
+	int cpu, curcpu;
+
+	if (!stock)
+		return;
+
+	WRITE_ONCE(memcg->memory.stock, NULL);
+	migrate_disable();
+	curcpu = smp_processor_id();
+	for_each_online_cpu(cpu)
+		schedule_stock_drain(stock, &memcg->css, cpu, curcpu);
+	migrate_enable();
+}
+
+/*
+ * Called when a child's memory css goes offline. @memcg is a leaf again once
+ * it has no live children, or once memory is disabled for them. Both are
+ * updated before the child's ->css_offline() runs.
+ */
+static void mem_cgroup_enable_stock(struct mem_cgroup *memcg)
+{
+	struct cgroup *cgrp = memcg->css.cgroup;
+
+	lockdep_assert_held(&cgroup_mutex);
+
+	if (memcg->memory.stock || mem_cgroup_is_root(memcg) ||
+	    css_is_dying(&memcg->css))
+		return;
+
+	if (cgrp->nr_descendants &&
+	    (cgrp->subtree_ss_mask & BIT(memory_cgrp_id)))
+		return;
+
+	WRITE_ONCE(memcg->memory.stock, &memory_stock);
+}
+
 /*
  * Drains all per-CPU charge caches for given root_memcg resp. subtree
  * of the hierarchy under it.
@@ -4350,6 +4388,9 @@ static int mem_cgroup_css_online(struct cgroup_subsys_state *css)
 	 */
 	xa_store(&mem_cgroup_private_ids, memcg->private_id, memcg->private_id_objcg, GFP_KERNEL);
 
+	if (cgroup_subsys_on_dfl(memory_cgrp_subsys) && css->parent)
+		mem_cgroup_disable_stock(parent_mem_cgroup(memcg));
+
 	return 0;
 free_objcg:
 	for_each_node(nid) {
@@ -4402,6 +4443,9 @@ static void mem_cgroup_css_offline(struct cgroup_subsys_state *css)
 	drain_all_stock(memcg);
 
 	mem_cgroup_private_id_kill(memcg);
+
+	if (cgroup_subsys_on_dfl(memory_cgrp_subsys) && css->parent)
+		mem_cgroup_enable_stock(parent_mem_cgroup(memcg));
 }
 
 static void mem_cgroup_css_released(struct cgroup_subsys_state *css)
-- 
2.53.1-Meta

