Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796972745;
	b=iCUi5BCUGgjnK/cvj6f7x84nUEAbp27eBvNFaxno66DjdvxkyftxDHNV+lRkfbdmu85q
	 G42KEmXYPygaMO0A/mcCVRssZVP+eGLb4v3L5wp+9VLjl4deZQwLlMhxuQf0iNFsgHg06
	 VJ5kwJwLHLGPfju1+s3qcGzAPc2DyFnxoXBRPcJIit1AmwqDSwsL7b7XODjYRsHyjLElh
	 kjyatUCEI4SE58vcPAGApJHOWrDDA61tIVKL68wyCKq3eBVHguX7JHFW1idpkNGJPKrpf
	 lzU4NPIx+/Q3Uq3wPuLmBpmfl/QLsyeIb77mRXbZy7ZpuGIHHVtGirWb/1S0xzLO2ng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796972745;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=OhxYQ1t87aw22m4bEo1h8zcjPgEbzQ/GjLT18/2u4TQ=;
	b=K5kIr6WVABm3amm/du+Z9h19GvqCw2ZXO3JUD0YkVSWRbQSHuwaaT+Le9+0zfjVjQa+z
	 FU/Ip3XHCMCABwMd/OE5ScRWh/rw34GK/nF0t1ONOwtBy7zNL+JGm8zwguy/k7NgzNLpX
	 0/Zhohfuq2Vk7wJNJ5zibfZ8O/y2Nu8jhLvPQWE7mLjucLgpQFT0AfmP3Lmj4fn5B2q99
	 GRD+PB7tsT+aswM4BdyrrZuXHBZBBqEWyDxNs0T1z8SwTxcrDFnhyMfjd79RI/7ldkqqx
	 UiAlFaQVATioT0dF0QlxH3saRtffNszLxQXMsH5/2YkOvYe2VPfLHxeDpljlsG6nTFA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ANGUX0Zq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C60F7606B43E;
	Fri, 11 Dec 2026 07:05:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ANGUX0Zq
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972745;
	b=Gyj90EenWEPVvehSSy1B98TUII4hdHY+zjwyf+4yyscOGnKuByMFjHyWoR7OfwlFdnA9
	 tlkoAR5gfUTa0YzxklzZoQwS0q+yLwdR1IibxoCeRjjYxsLKV3pii5DLQXSwvaBMjWUPv
	 p/lUPSVfbMGUV4anGF8VUBi1Ut3CBVwUB+3OwajEjZW/qqEwFZ5ZCIXaYLE1Mu1rPe+1l
	 DNnQv4GkzwyYKM20eNC2lZ1QZ5yTXGAfXdg5Fy3LT1vdWe5Db8Y/DTdFih9LsyicPEZrO
	 xxw8HFFnX1nQDaN3NrCB5JEVSgV1HSrKStkcuVqCJHmpj4xwtZRiuCDL82ks0Sf92xA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972745;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=OhxYQ1t87aw22m4bEo1h8zcjPgEbzQ/GjLT18/2u4TQ=;
	b=DCHSA6qwYuyDqlumDlTHgcQQtKwSXE7pnfHqlq7ojGadhDc11l/pKBsS8wP+yhD6Nqpu
	 FRbqYED49iRBOKkGDVzeSs7Mxl6gYiEePS2W/ZFAqVCpq+4ggmRb1XcgBz0vsSidRPIDf
	 oDu9pVf9YUDxmqdPfrOFO1LhVe41xwu5z5kANtG8ppKLkMwgWWtlrLHTTUEPSX9n4ha7I
	 PWuRwW0mHSr9ij/6KmlIWwAOYJHftQ59YSILODX5aSEPr5YO6G3qb6u4RHbNwyMjWbp2Q
	 V5dOhgUr6Q28hFunhRske5YrRjaaI3Dr5N+7EtiAjaYcfcW7FTwmQVoBdWREUAaQMWA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 31C4C1F00AC6;
	Fri, 11 Dec 2026 07:05:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972745;
	bh=OhxYQ1t87aw22m4bEo1h8zcjPgEbzQ/GjLT18/2u4TQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ANGUX0ZqUgyyvbjMYdvWCSLOHOu3DFKxal2MxPpdA8ANdk3CvlW2aiU4CMyzh1yG9
	 /duiAY6aXoRm6j5/W0Iv1zTa3ACV6jg0ujmEP9PWc9YCHutQppY8oqk5swdR+siga3
	 nxouR/qoey0lFzB+DHiiYSv/i7rlZYK3fnukzoi9rl3oiOyKBB0K828SxoPpbGefad
	 xvcu1HF8AXZaqW4/cv5r30vK5n1Q70qKb+e44lwC2pizazYOsqylL5z7YAXwEjvIaB
	 blxjcZWKqN/CACG1NqHh9N1GsKb17uZkbcIVPtcByOVxwy+GFRiqki95io9TEJ7Tpu
	 BwzyMqadBIxBQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0E55D52622;
	Fri, 11 Dec 2026 07:05:25 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:05:05 -0500
Subject: [PATCH v7 19/65] mm: add folio_is_common_memory() and
 page_is_common_memory()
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
Message-Id: <20261211-private-numa-nodes-v7-19-1be29f58c80f@gourry.net>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972716; l=1535;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=UqYFeE2ENFpzhWCfb9a161yFvjMVYDDfXFr/JL0sZAE=;
 b=wcR3UukrfXQxGrZZE+vdkx7PRdC0hmkFlT8W84UzUp57fl18NdMGjwrPBkGaGNLTgyhPktGJw
 zo/xjsB6jBsCK2TrnXlq5mk4G2CEjSdzE3FGGR392KclY+X8F3NbI5e
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit

From: "Gregory Price (Meta)" <gourry@gourry.net>

N_MEMORY_COMMON decides where ordinary allocations and node-scoped
services go, but MM services that walk folios reach them through page
tables, physical addresses or LRU lists, whatever node they are on.

Add folio_is_common_memory() and page_is_common_memory() for those
services. ZONE_DEVICE folios are never common memory, so the helpers
can replace the folio_is_zone_device() and page_is_zone_device() checks
those services already make. Following commits convert them.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/internal.h | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/mm/internal.h b/mm/internal.h
index 1503ae305f75..c584651a1115 100644
--- a/mm/internal.h
+++ b/mm/internal.h
@@ -66,6 +66,21 @@ bool madvise_free_try_prepare_folio(struct folio *folio, int nr_mappings);
 void node_set_memory_state(int nid);
 void node_clear_memory_state(int nid);
 
+/*
+ * Common memory is available to generic MM services. ZONE_DEVICE folios do
+ * not qualify even when their NUMA node is common.
+ */
+static inline bool folio_is_common_memory(struct folio *folio)
+{
+	return !folio_is_zone_device(folio) &&
+	       node_state(folio_nid(folio), N_MEMORY_COMMON);
+}
+
+static inline bool page_is_common_memory(struct page *page)
+{
+	return folio_is_common_memory(page_folio(page));
+}
+
 /* mm/vmscan.c */
 unsigned long zone_reclaimable_pages(struct zone *zone);
 unsigned long try_to_free_pages(struct zonelist *zonelist, int order,

-- 
2.56.1


