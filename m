Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796972770;
	b=YeuBvThU9cuMdXWCA7LySM5fIrFESh32pzaIMLDRNs6uKYyhk0lBnV/xK4zzjyoORa4p
	 XD1hgTGBMsuyOezPFu/N95oqwK9/p0RtbsXJAu3qv2IrlptTbpS4s0ffYj1ksLInJbVRZ
	 K3wWO/V7YmgrYcpDhrblFz4zTvQl2zrAblCqxNurgstC91MPF1AbCWO9ZsBZtebY40qxK
	 d2kUYbN1qEtE90M7ixZB11acolhvQA7ovseUZVQcQChrNc2yvQvVB+QE3vWtJeqMf+KJi
	 qHsSpsuJY9reO9FgPtTE0J0s9DGTMPfHOhd1v9QVxjg/hSPuSrejlUNp/C9kOZpH3ig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796972770;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=T7ubgBEVggdReNDkQmL8kyW+ykhbqzfRElxNb0RTVLo=;
	b=cXtHQ6Af7MjfszbwFLw3rikkbzayJVhuysjn0fmXgYHuUj5iEyzNtyBU1owE7Vsx3xoi
	 fcq27OufxbiUfiyuBl7aI3PvN6G83GOr2u4R/lnKQd8NIetj5VKMWo5pArQSl2yLVq62j
	 txWlHCnc0XairBQWTE/6xYoF/SaCmXxPmSbmHH+egB9f4sjSLctFouuJR2As0imkQ+OQ3
	 oqSCyMasFO2mFa/QZRT9eSW/hQBNcM5c63TpnUQBvzV6Arsi0yyMMgqSStFOWzkbnqCV8
	 +Lqs+MLFtJ7YLXOVnKc0tosfYoTnU3k2iT2CXu1kr9mZ/zYDRYulLsV2R/L9VQBYu1w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=McZeMtP1;
	arc=fail smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25166606BB66;
	Fri, 11 Dec 2026 07:06:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=McZeMtP1
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972769;
	b=2Xm3hJSulpzf780uBOh/JXESRefrAWosPj4opkogS+gmDHRtRwJevSeGQqCboZ0ytmAc
	 u8ZUfkCwHvKxzJA647O/mvPoLzCpQcaSl2tQLiQdVe/2y5z6FwuOnQkAtqw/FRJHllvte
	 D9QISVoZRZo9v+iN+m2KUYM6UbDQVTfO/dDX5nvloHulvpq9zB7Rs1OPI7D2qOJObdgVC
	 AFxgc8ism81SXsSuDqdOkNLTkKLB32gvUmCrbWnzF7Ii8N2qUBJDJxzuTGEKgW6SdYWTj
	 nKVGeC3+MbkAc5OPgdMvbgOHS6w6GzSou+EOmbjTqBwMpyiEw8Get7Aiv5XVQL15Ixg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972769;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=T7ubgBEVggdReNDkQmL8kyW+ykhbqzfRElxNb0RTVLo=;
	b=aOBBLwjHuXp5vyEp2FuBbU+96psr/RNafOtYFAVGmPXjVtu7SiUPgtZ/pdimfyFI/udm
	 CG7Sq1qWPUiIa9oZOVxt8VG427ihOatW3lhE6gtUQG2jl+AeZznUyapsA6IhqrwDRolAh
	 eyu0+q/TA7/+TP1SyoSZ04Fm01wKqz1x1Ftm2wmMJQDIwmgRoV48654riMC9+L1uM17bD
	 HmJkfvQrmFBuMsel41Azl+Z2rinhOVHOeaZe/JLLqYWwgiCAA0zJiQ4ASbR574HtKyLSF
	 3/fgqNe5R9lX9JYNyJE4z10hPjZPrSb9+QUbmqUnPN+kOBWpF4SQIsUsDmN1fIcVb1A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 142AF1F00A22;
	Fri, 11 Dec 2026 07:05:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972769;
	bh=T7ubgBEVggdReNDkQmL8kyW+ykhbqzfRElxNb0RTVLo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=McZeMtP1EObSOwXu+cKQUqu0AQN4REFnE8sbHrsxq0Z5c7IaLprdvUDiJZHJzycak
	 K9ST93F9aobUCb0fRwQX/mXFCtVnjsaIz9G7vTe+WhOg5aMKZBVj99gCRdg637IZ8v
	 Y1hQM1YxOXkrEXNw1HkS2ussqqaP89ctUokzKGvaYTqjNtrF9f3amkoueNrvOpWoDP
	 HxSkU3HtA/LvnQObk2WUpqw8v1z2UWltZUnxyrseAAa1iivTgTmwJpgaG8GhKT8+91
	 C6IsfN01FYbIp2BAbtSnLmioNM2Ys9kkfFoc/TifHjzYfV/Q2akgQbbZwAn+zQ/cFG
	 LLWyEC9MKdL2A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 471CC5266E;
	Fri, 11 Dec 2026 07:05:29 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:05:25 -0500
Subject: [PATCH v7 39/65] mm/page_alloc: refuse contiguous allocation from
 private memory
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
Message-Id: <20261211-private-numa-nodes-v7-39-1be29f58c80f@gourry.net>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972717; l=1528;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=BXMoa5frRXE+1laBJAmKhA+OCZ46ObGBADfm5IePftQ=;
 b=MqVHDhNRS9FsAzpkxCb+ziWEjwWfFErzOIQ2hc6u+a4mJwd47HLUAFDFSGJV/CTCu6lWrnAw/
 zTJ++ixbcnwA2X0d1j8e8mlEazpJTVgZmuPKiFcdbI1ONPoph2uzxXI
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit

From: "Gregory Price (Meta)" <gourry@gourry.net>

Exact-PFN contiguous allocation bypasses the zonelists and can invoke
compaction and reclaim.

Reject a range on a private node with -EPERM before isolating any pages,
and document the error.

If a user of private ranges shows up, alloc_contig_range() can grow an
ACR flag or an exported api for private allocations.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/page_alloc.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index b7ab5bb7591d..c6dea4756ac6 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -7379,7 +7379,8 @@ static void __free_contig_frozen_range(unsigned long pfn, unsigned long nr_pages
  * free_frozen_pages() also could be used to free compound frozen pages
  * directly.
  *
- * Return: zero on success or negative error code.
+ * Return: zero on success or negative error code
+ *         -EPERM if the range is on a private memory node.
  */
 int alloc_contig_frozen_range_noprof(unsigned long start, unsigned long end,
 		acr_flags_t alloc_flags, gfp_t gfp_mask)
@@ -7410,6 +7411,9 @@ int alloc_contig_frozen_range_noprof(unsigned long start, unsigned long end,
 	if (WARN_ON_ONCE((gfp_mask & __GFP_COMP) && order > MAX_FOLIO_ORDER))
 		return -EINVAL;
 
+	if (node_state(zone_to_nid(cc.zone), N_MEMORY_PRIVATE))
+		return -EPERM;
+
 	gfp_mask = current_gfp_context(gfp_mask);
 	if (__alloc_contig_verify_gfp_mask(gfp_mask, (gfp_t *)&cc.gfp_mask))
 		return -EINVAL;

-- 
2.56.1


