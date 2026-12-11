Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796972740;
	b=vSbwccttXDByHIg4hPTkbYyxQnGdGmH0aCygyKo5a9tdLjs7d37lcQB2AorSrxOH8Zos
	 EbZesa9IB3JK9hN756rnheoshd2WBKNCqiruhM24pE+U1Ratoosb4Z2DcUYLjEXaNYgXa
	 nR6aj5JpnA441mswHSifdOfCUkVkw3TAem0zx3Eb88ZacIJ6N/TrYqgm0zRo+XY2ZORs1
	 OhHOUd7hjFTlapLj2JiTIOhtDpuHuAMPRMq9twCioB5U7SPbrdXaFkx8E3UZ6fcaghHPq
	 hNraTDvLiUYcCVoDyCjSzg0ovjHoLBAi/vxP8uYtWN7ANJ/kReB99HYfr8eFTC35xRA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796972740;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=CW0hN+ALRMUqW5piw1FedCAhXIGVV+9Xke8Y8t3N5mI=;
	b=Aq5BSGptf6jBK18TZLhvdVZ7q1xwu9BhpSME5Bmisc+ZvySHNiv/zFL5sYPvCIpfckxJ
	 LqUZD0IbpWsvh3LFYqtlDveJMUP9jQvBD5Nn3HRce9YpRdtp9PgMuGf2Dg2YowcVNK62I
	 PtU+BwLeN29YTUUDB6Kjwwi7T5xRAYMZO854aBqCOytTA5Q+Gxdo0SY31TvmfSdIIrO6a
	 J56l28bFwUbpIPvl6mthZSDKYDCGdcXZadU8of4wvbeZ0nc7sC41T5ncNezh71QFnNYym
	 dJKfWgR/3O7AVx856XMHlhe6Nr6Z8OCHQpFbpUDhsifAYIT6EhXT5xUKC75xIdtsZdw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="CQW/xICI";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEAFE606A685;
	Fri, 11 Dec 2026 07:05:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CQW/xICI
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972740;
	b=e0hjRFqlg702H0S3fCchxvzkrIbln74Zk9125GK0tv3O2X31V8TnQ4kD5FwRULbEvgaM
	 RvZJ5sb6zGDV7L3jiOqExanfbeVYgbD6J6VKzjegxw4csGszxStPoZhy9eqIm46LjRV6+
	 5TmU1Jqj+EUZfigNsqWa6ALNzE1GX9NLLy3cbwuSrHGZdEdVoI8W5eL1gqN8fbqienCmv
	 lC1Z6S4oNUrdb3ZO96Tc01wQhTuzM4+cy8VQjqd5TDhVk//h55Zaphr219QUKV8MaP/hx
	 xpwY65HuWrL+kUaEg1yK54Pq4xNTY+gfZj/jttuy93G+HwcyDezoMYo4mzieFr+yvkQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972740;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=CW0hN+ALRMUqW5piw1FedCAhXIGVV+9Xke8Y8t3N5mI=;
	b=yjFHFugv5RUKcDNcPTfrZA3bsJQcXs+53r8Ipm3iTihU4zxn6E6TS7VAzX3wG2Fh4fZv
	 kB50PrpHkf5bcLEj/sm4vhLNiBfVxKpYBPoythBIdZDSNilKW1FqitesttwINpCyJu8oQ
	 Z5CUIugmxuWRvHU7QJKzHAh/lazm57UPdKVEGQY4TnvES0tMjixKANVxnynI9Drj42Uxa
	 rDlXu6FHt7w0R5WGOKCZjsi+4mfIRQ1Ucme+TmCWViSx6kqHFtqvOUyLbrNZp03WIzyB9
	 PLkpxX+wFHrZOr4gUJCrFqqs9x9w5Q+v9DRcuTrWRBZhlfG/xumGNZDcSY7MfNvHKZg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 41A091F00A25;
	Fri, 11 Dec 2026 07:05:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972740;
	bh=CW0hN+ALRMUqW5piw1FedCAhXIGVV+9Xke8Y8t3N5mI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=CQW/xICIUqBH26Bu0V5bFWCbZk3mJFwFX+NZtD5oyZ8JyJK57shvc0xCtnYX5mPXL
	 13BwPItnuM5yceHyOd5+LUNmYC8nGtwMvkRUIFJ1MG4sfiUbJUiS9QmA8vbjsFLMK7
	 l0Ieoc/1Bz9vEcpTIIYUZFr+nU7z4xrrki8dspmZnVBBjehwcnf9BUyQE8MhOzopzz
	 BhCJy6amEdLmqN4PjDmES0bWwZ14iV2QrISaP8kXXlMfkMFuB4XOe+KXfwU2vHGaYG
	 bxpWjv28DF3gZvceS6qzX0+gVyLJPvgOHuxIURQlN9rfWSexWgUDqpUQQMAiAcmV10
	 xL3Jr1aATOYWA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CB8055261E;
	Fri, 11 Dec 2026 07:05:24 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:05:04 -0500
Subject: [PATCH v7 18/65] mm/khugepaged: base the recommended
 min_free_kbytes on common memory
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
Message-Id: <20261211-private-numa-nodes-v7-18-1be29f58c80f@gourry.net>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972716; l=820;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=ZK88Rca63fW6Rz78dnK3rngTD73HUqCnKHeuoYtTHPE=;
 b=5voEvzyK5n6zRMUYFcjUdvdacpR1ZCKR6Mb013KiCu7jNPZX9eq0G8Lv9HvhFLN/ykhfPhXrk
 W2CkCLEyO5PCfcfOcp9nWV7i3wHBojziqeFKKTBTwNLNDk2CJ8pSZbh
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit

From: "Gregory Price (Meta)" <gourry@gourry.net>

set_recommended_min_free_kbytes() reserves two pageblocks per populated
zone to help THP allocations avoid fragmentation. The reserve serves
ordinary allocations, which use only common memory, so count only the
zones on N_MEMORY_COMMON nodes.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/khugepaged.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/mm/khugepaged.c b/mm/khugepaged.c
index 9826d5c8de84..cad9cb7b39ad 100644
--- a/mm/khugepaged.c
+++ b/mm/khugepaged.c
@@ -3151,6 +3151,9 @@ void set_recommended_min_free_kbytes(void)
 	}
 
 	for_each_populated_zone(zone) {
+		if (!node_state(zone_to_nid(zone), N_MEMORY_COMMON))
+			continue;
+
 		/*
 		 * We don't need to worry about fragmentation of
 		 * ZONE_MOVABLE since it only has movable pages.

-- 
2.56.1


