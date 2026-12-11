Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796972765;
	b=F9Yre9MVXWfBw4wciYLjYUJu6F/bvwofZn5PbTwCxeEi+uNNx1oOWN/I4TJo3hu/2BOw
	 pFpdfoOFMnDBZdnJTkTtgtEeD68ryILFp3QpeOhOUKeWH/yiOoI8g+4HhfzlQbJUJOzDs
	 rh/S43Z2YW92JFeU+5NkQHDNx+z7CQN2EVKkDeLfxAws2oQMR/YKxSY990k6yybwYLvbO
	 2MPE0OYu0LB0LslmrLK8Dj/briBU0qT7EIrS/ZG34h7alo+sjShbKUrSxUsHbo91sO/nj
	 czau1tH9C6tqnWEmtgl4BFPcCqqllwtV4BzANLPh/O7MvYn7OVi0T+74v+eTFEkvNAw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796972765;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=veXK37Zsd/XtzZzKICzgTN8BNB7CXw5Lms5e1uMm9Hk=;
	b=KzUzovYFHnt0v7OI/kmz2ORXpATCMYvB/ZsG3oAQfvcQj+a4lkmDg013edzkfyq2iGUH
	 2a+TpowgHrhMdHIlHOXhf5siUtrdbKFqQ3IVfFQFQuPBRU6bT6u7w3a4gnhjjHEzy9Ehb
	 OB2I+gzc0VPIMTPhdKoF0KfIsOPi3NGVPRvmwfhQnlIiqx99P1j4aeUwrChNjm/wPLGpN
	 GCFa2mUYkxCNQnervDqYSvS9v0PPdbQtYEY+bC7dTa8rx92wfQ3qNYrYnYE3AN0AT5FTP
	 NO/+OYUDqOsmx8IvitD4SCQ7qAu6og6k7SLIwhRXioEY47A/fOKrtMPGGuMgmPft38w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=POTKDhAf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B29106071291;
	Fri, 11 Dec 2026 07:06:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=POTKDhAf
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972765;
	b=Bht2ILYHLtn5JCvzanYZ5mFhSZQFMqVqDuo+CFamtTLOi1WN4p23jNw00q5f1C4gCt9U
	 BQqkSsOZnzAnCL0gELyaw3zi3dVRfpoFvXu9EoOi5UyI1b4rVekCbnVgWdU3PTvVjXQIQ
	 maGW9Gi9s+4hS9FWsVwkVXRGgDbNcf/nyDW1VOw0mYuPGeyFmPD6JQa3OYfpfg1BiYzj1
	 K1AVLhRGEe4UllYlkxFQviIaA2Mo2/lH+rzZezRI07mr11DoP8M5JtdpQVDOb92yOIMGa
	 UmDuACBxvWlZ0jBdqw51d4CHEPfd4ODGmYfnZ3USrThvsP9HjdVYik6OSTV6q4Ep3rg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972765;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=veXK37Zsd/XtzZzKICzgTN8BNB7CXw5Lms5e1uMm9Hk=;
	b=D8aTwCgVzP94CIA5CUHZcb6Il+QWqjyfzCebyuAfFMOcDzZPLH4zuNvXQntXTMZ89njX
	 Dxg/m6+G7XFXj7LacADUpdg4WrYwoCo8UZ0RmcpLbGPiR1flX/eq9lHIchSMQPnTIUabr
	 NjNid4sB8Qr74ZvvmwZx5QFhXwCUmVss4Scb2t0XEJ3XnH9mXEeh4mazBmoB5AbxGNQSN
	 kkzs5JHAgiNxNlqH7q2nB58+dy1Nybo9BeKeGAJ7oQ05cUBf0wv9YjGrdjT+HeBNIiZsI
	 QkDPsyF3r/eMh7x6kusIq7yok5CtfORAKF+r/qgb3rOZ6Oj5w43vnsN3hxuKSjPD+Qw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 27B541F00A13;
	Fri, 11 Dec 2026 07:06:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972765;
	bh=veXK37Zsd/XtzZzKICzgTN8BNB7CXw5Lms5e1uMm9Hk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=POTKDhAfERYaJWhISd39IS/9jwvznnw54o1xpBakzV771d2N81131kHYii1/GKBTg
	 gRAdrgGzMdy2bkUS5VMAPIyajsE0dYXDO+IcrUrZllzGzNWTTG3+ImmtVmTSKUdKyr
	 tphfeOjy+CK9o7kyEA2sUUOQdcHkhrMUEuQN22NTP02mNJ6H3j9PaF0QQZbVhfU6AS
	 nu/wjuIPLTOHho84uX4PaUfSvzLCuuq46PBifJaxweSYzMdsl9ATJugJOuZ1PQGAeY
	 AN4abCeWvkT7+Z7+oS0Kc8T7bm02viK0DY+TanXuEJ+3FY2dOmQfUqXWKcX4j0sm4h
	 YNvlqubtzrzlw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5111A52681;
	Fri, 11 Dec 2026 07:05:30 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:05:30 -0500
Subject: [PATCH v7 44/65] mm/page_alloc: add an alloc_flags-aware folio
 allocator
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-private-numa-nodes-v7-44-1be29f58c80f@gourry.net>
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
 linux-kselftest@vger.kernel.org, 
 Brendan Jackman <brendan.jackman@google.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972717; l=2353;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=BaCTAMqzNZpBActCglRN9bRwKA+E6RTKET2NkMMYyYE=;
 b=0VaHmVaQDZfIsF0A8ikGQA2eAo2t4+1QwUeGrmHvPxqEAryiJB28JEa0pW4yWWJWVQELDgmPg
 F4ZBCOh5YecAtzYo3ebQrXOlCEhFpireKf2p0364zh73704lWMRL7AY
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net

From: Brendan Jackman <brendan.jackman@google.com>

The low-level page allocator accepts explicit allocator behavior flags,
but the folio helper hard-codes ALLOC_DEFAULT.

Add an MM-internal folio allocator that accepts alloc_flags. Keep the
exported __folio_alloc_noprof() interface as an ALLOC_DEFAULT wrapper.

No functional change intended.

Signed-off-by: Brendan Jackman <brendan.jackman@google.com>
Signed-off-by: Gregory Price <gourry@gourry.net>
---
 mm/page_alloc.c | 14 +++++++++++---
 mm/page_alloc.h |  6 ++++++
 2 files changed, 17 insertions(+), 3 deletions(-)

diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index 927059cdcffc..7d8ece0132ed 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -5642,13 +5642,21 @@ struct page *alloc_pages_node_noprof(int nid, gfp_t gfp_mask, unsigned int order
 }
 EXPORT_SYMBOL(alloc_pages_node_noprof);
 
-struct folio *__folio_alloc_noprof(gfp_t gfp, unsigned int order, int preferred_nid,
-		nodemask_t *nodemask)
+struct folio *__folio_alloc_flags_noprof(gfp_t gfp, unsigned int order,
+		int preferred_nid, nodemask_t *nodemask,
+		unsigned int alloc_flags)
 {
 	struct page *page = __alloc_pages_noprof(gfp | __GFP_COMP, order,
-					preferred_nid, nodemask, ALLOC_DEFAULT);
+					preferred_nid, nodemask, alloc_flags);
 	return page_rmappable_folio(page);
 }
+
+struct folio *__folio_alloc_noprof(gfp_t gfp, unsigned int order,
+		int preferred_nid, nodemask_t *nodemask)
+{
+	return __folio_alloc_flags_noprof(gfp, order, preferred_nid, nodemask,
+					 ALLOC_DEFAULT);
+}
 EXPORT_SYMBOL(__folio_alloc_noprof);
 
 /*
diff --git a/mm/page_alloc.h b/mm/page_alloc.h
index 3dd73ce641b5..dd031f5f4b41 100644
--- a/mm/page_alloc.h
+++ b/mm/page_alloc.h
@@ -279,6 +279,12 @@ struct page *__alloc_pages_noprof(gfp_t gfp, unsigned int order, int preferred_n
 		nodemask_t *nodemask, unsigned int alloc_flags);
 #define __alloc_pages(...)			alloc_hooks(__alloc_pages_noprof(__VA_ARGS__))
 
+struct folio *__folio_alloc_flags_noprof(gfp_t gfp, unsigned int order,
+		int preferred_nid, nodemask_t *nodemask,
+		unsigned int alloc_flags);
+#define __folio_alloc_flags(...) \
+	alloc_hooks(__folio_alloc_flags_noprof(__VA_ARGS__))
+
 extern void zone_pcp_reset(struct zone *zone);
 extern void zone_pcp_disable(struct zone *zone);
 extern void zone_pcp_enable(struct zone *zone);

-- 
2.56.1


