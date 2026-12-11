Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796972744;
	b=OZJktSUlh+12Ft00yMZqvAK/HUiCP6mTMuv8XWD7Wio5OzvM3fNSEpeKJlC6c77/evpg
	 tEMospH03cEMSKQUwFWcG3GENsM32LUN+o3lBOLJ5tuBhKoWf6NzPsyJqVsvfyREcHq4K
	 jR7uXgYMOoeCkQ2DoeQILIo5xLBRTjh0KzzmRoCv9N0q8Y6Siztq1h9Gz7A3OpRw8aO8t
	 RUZp4fp0uCio35GMbqXvF7sCSyUHPix+TILT13/n48uzebj/bmoXMs50sOcr/qLf8D+Tr
	 zo6cYUQznFohrWS2x7mwqPj1SfpI0NYDzLB2MI7L4Ytc65P/eSsOzcCLyA40JrcLICQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796972744;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=LejErj0TtoVHHM/Z8BqHQMkp6mNgJ3ElaHbWT2yURhw=;
	b=Fcc/o5bu8h6cM8RQvOo1P+3LfOIEh4Vh3oIrIPmrkSkFnlmTDrrF9VICwNfqefBDbNJr
	 gBkerokt82Hvx36EcPKXhafKslSzfwhfIJGNSaQo9e37u/MKAG/O3osXH7xuWR8yAqgPM
	 3izEMM6X8looBMZMFHJg+2y5H2KC7vRPaMWEhh3AyKLZhPZHS1Py/l1wFKGcAGnLkQqGV
	 R2gKLW15o9EXcRjLSm5wSi3xk4EQ++Vhyq1fhD4ZKY1TpyGqV8Jfh9yBiz8YEgbAPWGLt
	 cAIZWfg51ZmM7Fd85dkOC+fi5wvlq1QOlUZoVmwW2JbVr0I7kuN1M5wyrq9TK6qVf+g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WwUs84PN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8A5860A2634;
	Fri, 11 Dec 2026 07:05:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WwUs84PN
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972744;
	b=wgBP0MfZ2+rDYu36T7Ld6jYVTF2GHbPD+CzLFX0o8S6A6jY9tUhrjt1rBChJxLoxDRUi
	 14cz4PeaDP791z15MkeVK3nERAnK6RmlFJAmA9YCyjaM3YxdChq/jvFzlcVM1jnMg4sc6
	 WoQ7hXznlZaHnapO5wmMmesbLKLG8KuQAhnp6L8I/V31W1Ich5pKcsgdcPd0zvMv7WOTd
	 biqeBCabQF9scheb9w2ujBMQpZhKURaXgX3ko8DHgQowesshMINro2czijFZBqxnUbQj1
	 zTKdhDA1C7FmRDjqaT1yictTPJRGvDlGBXjsR9sOXBv/25JeXfLWdS+9KTKHEmMR8YQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972744;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=LejErj0TtoVHHM/Z8BqHQMkp6mNgJ3ElaHbWT2yURhw=;
	b=E6UYXgTOjtwzPcNVPUNAzT5216KnaX6gQmMy2KNIrKU9XCyC5VcW6DOWl2mMFTgy9bjV
	 26We9meAzFo7/JeL3mEV8jzFoyQdaaIcoivLPYtf7grsjGHZNYRxRCu7AmS8k7BStygqr
	 ZvAFUjk/pA3KONt9TBUP+UE9l6FwgHSU/jisuBZkfKjYM9i5VV0chkTj8GdXF5o5hJ5t9
	 PKUjx20T2y1cX08Q62GcAnHBtAOMAljgfM1PKrFgabA8bXBnj7gElxQQC4Dc37Xehj6Kz
	 96rKL+AzofR6U4zaUSGr+KbCLZmc7/cp/3d1XsJ+J4+NBG3YNfdRL1HI6p8KnN51cBA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A0B231F01833;
	Fri, 11 Dec 2026 07:05:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972744;
	bh=LejErj0TtoVHHM/Z8BqHQMkp6mNgJ3ElaHbWT2yURhw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=WwUs84PNo36B67V/4LvmCUJvG69EO0dtU8rDXbA1AAsabbB5Xg//OPYXkB7JjBjPq
	 tVvFhipDtI6Cky+d+O1f5NbX8GFiuGOXEYG7BR2nTnQijpfIvxk5GchqLSzemWB3uB
	 vO1twW/R0BqD/vMls6Ekw7MWKSJF7gQoq2O7ZZ7ZzuGW+kgBlDrGOSedNNt8VF7Ga8
	 qohbpqfNoqINP1va/IDNbpePfm/9pFIz/F5l5ENONOPnXkIHxNmw4Ws/Q5OYQYwokX
	 cv6ORwht9zYNC3LLD2YgIyo5EGRfOkTrIrR57nSvgJTi8AaoYipbNLS/DxyQZCR90V
	 EJvuIMxkACcpQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2F84E52613;
	Fri, 11 Dec 2026 07:05:24 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:05:01 -0500
Subject: [PATCH v7 15/65] mm/page_alloc: count common memory nodes for
 kswapd recovery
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
Message-Id: <20261211-private-numa-nodes-v7-15-1be29f58c80f@gourry.net>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972716; l=954;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=508jWqEtFm4UPYcxGZ+CM5djYyhMVmH+swrW9lt7XqI=;
 b=KiZxabbCBlLbIaYpQq02AwA4LTiN7iU3tWfHyqWOkjLiKpqNT01Bbo8hTXnT7Nju1/IXQbLSW
 FtdiyEcuQd9Dj7ezAezlmucJgZiDpurKmW/K+uLAnR0rfyQYxyLWtah
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit

From: "Gregory Price (Meta)" <gourry@gourry.net>

When a zone recovers above its high watermark, free_frozen_page_commit()
clears a hopeless kswapd state if more than one memory node exists,
since allocations could then have fallen back to another node without
triggering direct reclaim here.

Only common nodes provide allocation fallbacks, so count those nodes.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/page_alloc.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index 0448d04e048a..1ec7d8000792 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -2958,7 +2958,7 @@ static bool free_frozen_page_commit(struct zone *zone,
 		 * kswapd work again by resetting kswapd_failures.
 		 */
 		if (kswapd_test_hopeless(pgdat) &&
-		    num_node_state(N_MEMORY) > 1)
+		    num_node_state(N_MEMORY_COMMON) > 1)
 			kswapd_clear_hopeless(pgdat, KSWAPD_CLEAR_HOPELESS_PCP);
 	}
 	return ret;

-- 
2.56.1


