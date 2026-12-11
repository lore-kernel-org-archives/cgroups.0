Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796972754;
	b=VjArvTt3Bt0QdUn54saVt7bR3uhnfqv6bt5awM138HYm1+lP31DQ5HsNB3CPXl3zYrrK
	 lZRPcZtALqqlLvoRSPms5zW+QPUUTzcdNB0Eei6xMpQDapFiWWxJEktxJseRGmp0WVb9a
	 jYIpxMfRX4aXGwY2zJbG8purCQ+mmrsJ4zysbnViSQfe8v2qwMm3Wy7zt9LcmiYz5aF+U
	 c60xMIfBJL0JzFAb8XtiRFmuQwWRs9N+At4VPdlbmzNzgMalX2Teq+Sf4uTTJt9AlgO0m
	 aiU4xpOS5F/JBRzUDh7jeaQCLs+ykv5W0Eo9OKWcCU7xgXqwYXc3Jski1Uyx07zTpgA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796972754;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kqWD4qzRbNOTj2OxCrdyFjv/U57LhwkJ7FPI6HbNABI=;
	b=wD8n1PucYySNC17Pe1MhB+uy/OhJgZn1uWPdyS2iuNF7I32vCJtzH5XOHBXe7wDNiXG9
	 sdValD1mPCTL7J/SJaHF7mWRWbpeVQorak1vr5/uTuiu2bAJTkUsg1XjmIr89YuyAYi3b
	 AQfsJtFgdVIafPq6LGlOPeTkxoZV6qfLEEihXknlybagab/sLz0jxC1/ToEqtFBOqqFeq
	 Syyxr0aOd8qNZkmHfXuGdMyCnOUIscaAfRr6Q7a7xNNCZUS1z4nHdyH3TlUg1mXodOJ1n
	 aZfrqXU5OfqFX8yh4HoO/772j9ZzZnz7O5dHURu9zlkNIzWHEBp/+f310jHy5XtLS0Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gcTyRQ6C;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20B7060A5BE6;
	Fri, 11 Dec 2026 07:05:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gcTyRQ6C
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972753;
	b=GvVdftb8Gyl5z9O9dRj2ys7xGmgMpaniyAlgfMXpq0AolnRGCKOZUNJccPZdakyb+Iz9
	 1jpkFIlo6tjLt1OJSN9c2C6Lh+SX1VmJWYyqDEYo92gTC6xOBgieNnwU8k/v3JkNSIuho
	 qS7IpsrMLSO/t/WIiTSec8uJKQ9F0fDCmG/ghAJFERjeDwBdHzIUybQbVR0yTEmgHqYm8
	 R8vRinsfUdx6FMew0P/zQ5cMc81dbQDhRB/Cl/LgGQBfd5Atrj69WR5TF9K6c4GN8Nff0
	 KRAqnr9yu1bnq9PJ1zVUxADh+WbPGJ1GaxoE+/iHHxrcpo2EZbBfKQLghr20CXiYLOA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972753;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kqWD4qzRbNOTj2OxCrdyFjv/U57LhwkJ7FPI6HbNABI=;
	b=MfHbuNEMTdqrIZDdKWk1ao10nPR+vAfxS2fO6GbGmbrTxBiPvkx5Xtix84mAlmhExdMv
	 SAGZD/m/6sklIYwjuOdq1Dg4HDYBwguNUTUPvOpIuP5XKPDbOjjn+c3WgMv2pB6TVprSk
	 95Apshv54SVsoOeOs5M6HwEY20ztmFFg24t/N+FDeXrE1Ejnn8D5h1fs58NmXjO55mGy5
	 Ycgj4E1wVTbD/ug2GnOhrJq8sqF9BpIKoIsNQYbWIM1tvdiiQj9LGO1NqXwAV+li/TPwx
	 O+eeHwbn8H6XwwMT3X1oTtPqNKcstB6FywfwFqf2TbmCYIUQlWRlBbHSOVI3Xu1GVFA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 18C711F00A1B;
	Fri, 11 Dec 2026 07:05:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972753;
	bh=kqWD4qzRbNOTj2OxCrdyFjv/U57LhwkJ7FPI6HbNABI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=gcTyRQ6C3IEard7aDe6XJaRWewlLa/eexL/y58IgOZVCH4Qwnp3hdfu5nABfboJQK
	 NFAQAvjRmYsBZ2jiloYNQZH2vMcSkT7Y8UHTzZXH5yinzaEpMdft5j0cJuG5rIX/xm
	 ZxM8HPPJWaP2JJxVtRgB5QXgN23fXw9F8eolDwg/bULDoSgKd5Mf4d5Q5qmiyp0R6J
	 SsAlUvkr0ZGtMkgWac1UcmLEUDxkydGK0QElkhGcmX0/7kNzzIj1XQhr+lmSR5Gzo2
	 iGUlx0HZEPOlpaewPdGky3rwvPR+mbBudX0ATSkLQ/rJqciYlt+GnEgBLk+cIIQVC8
	 Shou+s2xIw1Rg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DAF1A525DF;
	Fri, 11 Dec 2026 07:05:25 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:05:09 -0500
Subject: [PATCH v7 23/65] mm/damon: restrict DAMON-native folio operations
 to common memory
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-private-numa-nodes-v7-23-1be29f58c80f@gourry.net>
References: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
In-Reply-To: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
To: Yury Norov <yury.norov@gmail.com>, 
 Rasmus Villemoes <linux@rasmusvillemoes.dk>, 
 David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Oscar Salvador <osalvador@suse.de>, Johannes Weiner <hannes@cmpxchg.org>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
 Harry Yoo <harry@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>, 
 Johan Hovold <johan@kernel.org>, Gregory Price <gourry@gourry.net>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim <rakie.kim@sk.com>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>, 
 Alistair Popple <apopple@nvidia.com>, SJ Park <sj@kernel.org>, 
 Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
 Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 Dietmar Eggemann <dietmar.eggemann@arm.com>, 
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, 
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, 
 K Prateek Nayak <kprateek.nayak@amd.com>, Kees Cook <kees@kernel.org>, 
 Michal Hocko <mhocko@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Kairui Song <kasong@tencent.com>, 
 Barry Song <baohua@kernel.org>, Axel Rasmussen <axelrasmussen@google.com>, 
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
 Baoquan He <baoquan.he@linux.dev>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 David Rientjes <rientjes@google.com>, Len Brown <lenb@kernel.org>, 
 Pavel Machek <pavel@kernel.org>, Nico Pache <nico.pache@linux.dev>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Kiryl Shutsemau <kas@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Lorenzo Stoakes <ljs@kernel.org>, 
 Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
 Chris Li <chrisl@kernel.org>, Kemeng Shi <shikemeng@huaweicloud.com>, 
 Nhat Pham <nphamcs@gmail.com>, Youngjun Park <youngjun.park@lge.com>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>, 
 Waiman Long <longman@redhat.com>, Ridong Chen <ridong.chen@linux.dev>, 
 Tejun Heo <tj@kernel.org>, 
 =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>, 
 Dave Chinner <david@fromorbit.com>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, 
 Vishal Verma <vishal.l.verma@intel.com>, Dave Jiang <dave.jiang@intel.com>, 
 Alison Schofield <alison.schofield@intel.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 linux-cxl@vger.kernel.org, linux-doc@vger.kernel.org, 
 driver-core@lists.linux.dev, damon@lists.linux.dev, 
 linux-pm@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
 cgroups@vger.kernel.org, nvdimm@lists.linux.dev, 
 linux-kselftest@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972716; l=1598;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=QmXwcmDNfhrXTijtB5JA3Fgu6J8/KO0BfHGQ4pfP1bo=;
 b=A2TGVaXves1RswTkVWf6PJrIZ2e7aPYcG86GUMbnhexx5+PoOihsAxgJc5HiPQGvCEfBiDZj2
 l9GpdXiyp8pB8i8AS84uXlarNhQxBuj07xrGLkOSOTIrRBldhzHY26F
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit

From: "Gregory Price (Meta)" <gourry@gourry.net>

DAMON acquires folios to age them, check their accesses, and apply LRU
operations and migration. Treat these as general-purpose MM services
and restrict them to N_MEMORY_COMMON.

Memory outside N_MEMORY_COMMON can still hold ordinary LRU folios, so
it would pass the checks that keep ZONE_DEVICE memory out of these
operations.

Treat these folios like ZONE_DEVICE memory.

DAMON cannot acquire such a folio, so it never ages one and virtual
address monitoring reports it as accessed, and DAMOS cannot isolate
one for migration.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/damon/ops-common.c | 3 +++
 mm/damon/vaddr.c      | 2 +-
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/mm/damon/ops-common.c b/mm/damon/ops-common.c
index c20b69658a38..29bccc141535 100644
--- a/mm/damon/ops-common.c
+++ b/mm/damon/ops-common.c
@@ -17,6 +17,9 @@
 
 static bool damon_folio_acceptable(struct folio *folio, bool monitor)
 {
+	if (!folio_is_common_memory(folio))
+		return false;
+
 	return folio_test_lru(folio) ||
 		(monitor && folio_test_hugetlb(folio));
 }
diff --git a/mm/damon/vaddr.c b/mm/damon/vaddr.c
index 170f77f74e84..905c7a1d1b4c 100644
--- a/mm/damon/vaddr.c
+++ b/mm/damon/vaddr.c
@@ -831,7 +831,7 @@ static void damos_va_migrate_dests_add(struct folio *folio,
 	if (folio_nid(folio) == nid)
 		return;
 
-	if (!folio_isolate_lru(folio))
+	if (!folio_is_common_memory(folio) || !folio_isolate_lru(folio))
 		return;
 	node_stat_add_folio(folio, NR_ISOLATED_ANON +
 			folio_is_file_lru(folio));

-- 
2.56.1


