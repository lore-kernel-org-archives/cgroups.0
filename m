Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796972745;
	b=K6ctk0dLBTvQZKwt5oVHl1BSNnHbNI7ejBaLevAdxWGohlu8p+KKjk16aNxvTKxJQsh8
	 7j0ABjmOV0kKQd3Vt5NAr5bCSxNcEmV8yEsF8V8vNP1JDaqArBzfFCM3TX9/QQPCGEHQJ
	 HCeH+uZ69kGcZWh6vQKZ5eFG49UOgQZTDcv1Bdz2hja18l2Y6slDi6gAEKtpxioFBqQOJ
	 F7Tf2rYLBPUFoNLV2g/Q7+p6UL4ZbjcUcbvtaxj45SUbIrcx5yzR0mD8aQ4U4PRwHKsPt
	 O9ZKNX2b3baWQZIoT/JdTU2aqjLuAQZi/jroWBASeQxYIjcOohDCVEHsBeYWmd9ZZGQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796972745;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=MF9hFjjF57VIaGk1y+IjKrJJAFvxym5PkoaGX9YooRg=;
	b=K6tuzJms4xQNG5DirKAUqW0pJjuTGsffjC19WXaMAbjsox1JkHD5LIPES5hYHIu7hqS9
	 QUSBlGrcbQ4oZoCto3HeXNVk1UXZHxmKNklLSkYUljjJQHMjYPYZ4TXZVJ4jw3/PJuKH3
	 IbxVWJU5jt4wLcZANI8z8fH8pGHb33RSbXLQYMKEGF32JBui1dw8D6ZddNq4WAKQ/bLns
	 sm16xkj3xissJ6T6PtakwxJ1dVoazB5AKyFUV3WnARP5m9PYJETLjU8nDLfrvfibY0wN2
	 pz/hGjy2Wurl7vmgayJH1mTQ+tXN0xpb5xqIpwyg20mWt4sUTJ2uA7BaN+TqHDDGyGg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WuX5as2+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 499DC606B410;
	Fri, 11 Dec 2026 07:05:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WuX5as2+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972744;
	b=S7JN/zER9hkkJ4hcIfqN/oTRQt4krKrO8mkrtnwOye4tmcBIOSM9v7hu746LAI1V2Rp6
	 RtkU3NwhOdk6xf0o1nT3O/wgJDa6ApZGxRHMV6CoUaHFS1d68uORi1FflClL+cVdPi+oQ
	 Fr9lgl/uRQzz+uNm5ddVrJC+i4B/2OGRDDN37Ru6k/tLmbxmE1z4PokYv5Iz9saQx3YTu
	 /4EbuOh7gI/EUKyI/gyJwQGciqIewm6sNlpXSU6ZPJgynsnAf3BbweApkDZfcYwkIU14U
	 1CLbT19/IhMrXDW8OXqigOyoF6UvJv2D9WheNKxpi9U9iputE/nMphXEOGG6PNgiy1Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972744;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=MF9hFjjF57VIaGk1y+IjKrJJAFvxym5PkoaGX9YooRg=;
	b=xkOiZR7gRKsfvZ2IKJc1MvKFtB5D5pAkYoM4JU66OncEIKieX4GbbZiz3DbqS1N3fdoF
	 4HByj90yRbl0tW2ebnNI55oGfrzIPcCZbHT8WlJaDtYOnaNGLyctabVlSlMmeJjvrmV8t
	 4o5ImHGJnt7O8KHALW2a3dSV+fnffIfL3sGtJAD3iVKkjhGW2DcObGqWAC7PUtvTerhhb
	 hVI/np+y4Nt1UdhxjqjqSKT+n8T6UeXKsLhPuDwhTlWORNHCSlO8t9SVzooBjqrQZCShy
	 ZiiSoyED2yZZA63bSfwR2n0ZE4UmhZHPW4NZQw7LHBPr2CuPd4AuQqTryTuv4WTHKYw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B5E691F00A1F;
	Fri, 11 Dec 2026 07:05:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972744;
	bh=MF9hFjjF57VIaGk1y+IjKrJJAFvxym5PkoaGX9YooRg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=WuX5as2+Q27rvmOEEjLck4WmylLQSYJw+80x4EJR+60FnF+oT40dVIam/YPq4Orkp
	 ayDNqFZqm2+X3Mr8fvRVO6lwcVEKrgqjkcyFNWy1+WHLjfvsNU/HRmMOHTbOF+ODOw
	 9kev2iOlVy0jLNiCzb96nslgiXzsKwLy2jHI6JuBToP540LHLG14NW5qX00q11vInl
	 v/X80ed0yQl06XVh/2lpHx+Obd4b1oT2f/lzCmVWqBN8c+H67EJn0w4g2nCe+4VmdY
	 JiT5RJ+8b6f2AkRBFAZXQZzCbYVVVBEJsgvFdUOVy6mlubwt+INjhfkMRQaw5ZaCYN
	 VIh6P8cwqT+gQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4005F52626;
	Fri, 11 Dec 2026 07:05:25 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:05:06 -0500
Subject: [PATCH v7 20/65] mm/ksm: restrict merging to common memory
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
Message-Id: <20261211-private-numa-nodes-v7-20-1be29f58c80f@gourry.net>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972716; l=1590;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=JjIGjcOD8O2nHzxK0EVfWf7telfnHN1Dgb9OFCfz1Mc=;
 b=ge83tx4MTaz4EMRFLtQm14eCl4aGec+8T8/mT3u4+ywTkH/V7Ygg7XxGw5gLyT/HylI971ORS
 HH7cHY99zZaA+feH4YNKUOIAqoBfbBdpcZOOodCJqYXS0Ted/pRquei
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit

From: "Gregory Price (Meta)" <gourry@gourry.net>

KSM is an opportunistic MM service and should leave memory outside
the ordinary memory pool alone - as it already does for ZONE_DEVICE
folios where its scan picks up candidate pages.

Use folio_is_common_memory() at those same sites, which still rejects
ZONE_DEVICE folios.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/ksm.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/mm/ksm.c b/mm/ksm.c
index c4556f6a81de..63a8461a8985 100644
--- a/mm/ksm.c
+++ b/mm/ksm.c
@@ -831,7 +831,7 @@ static struct page *get_mergeable_page(struct ksm_rmap_item *rmap_item)
 
 	folio = folio_walk_start(&fw, vma, addr, 0);
 	if (folio) {
-		if (!folio_is_zone_device(folio) &&
+		if (folio_is_common_memory(folio) &&
 		    folio_test_anon(folio)) {
 			folio_get(folio);
 			page = fw.page;
@@ -2571,7 +2571,8 @@ static int ksm_next_page_pmd_entry(pmd_t *pmdp, unsigned long addr, unsigned lon
 				goto not_found_unlock;
 			folio = page_folio(page);
 
-			if (folio_is_zone_device(folio) || !folio_test_anon(folio))
+			if (!folio_is_common_memory(folio) ||
+			    !folio_test_anon(folio))
 				goto not_found_unlock;
 
 			page += ((addr & (PMD_SIZE - 1)) >> PAGE_SHIFT);
@@ -2595,7 +2596,8 @@ static int ksm_next_page_pmd_entry(pmd_t *pmdp, unsigned long addr, unsigned lon
 			continue;
 		folio = page_folio(page);
 
-		if (folio_is_zone_device(folio) || !folio_test_anon(folio))
+		if (!folio_is_common_memory(folio) ||
+		    !folio_test_anon(folio))
 			continue;
 		goto found_unlock;
 	}

-- 
2.56.1


