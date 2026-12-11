Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796972750;
	b=tZQJt3y+z9gsEhIjkVk3eviUIkIrMvKe6p4dYNaL9OpEf6n3SQl0BvdosXla1YZ+1gV7
	 OEzf7NA68AaWz5ED0LIHuzrIE3+4cYX/wnmcxCFjbzmu6zizfHtTCvCcUtPUK3WmkxQ69
	 Q3tQf7OvtVWCf6bJh5y9ylfonHXG/4+eOuagrihsvj5NTCZeuKV6ERqgT2ZCTDdn7Qrl7
	 2VXwt2iOSGMpLCh7dyF3ElGf1ogfZ7cqhBw6UCpyeUn0thrzpJq8S0CHAuOUpaq7wFGw0
	 GpxtwY6s/MWMPEiyRVv/bas9GDl1vCRofNJCZbVz4Qtr6jlrS3m5IFT4rDES/CCH2lA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796972750;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ssb5grge6WVAxLX8lPlOOc2cG1sIpuPWqMhZH0M1Ud0=;
	b=yV3U8Q1DwJYAprfKfFbUEluVOHeiomKgJZ0HCIEcZ1K5B/bY5Zy9TZun7Ragoucdx/5v
	 NQ0POCpU+NXc/zqRZnfE34K+T3PGSVqg9aER9spKooAVkkzCTWfhNf43CtWIANzvjWita
	 yQi0c62AIBSyTVfUzg39IJJhv8YgRRxyI05j/omZ7AxWu2PJl8iXITjNrp2obqhtGRzTs
	 y1Aulpwzxd03yEdEGQM8YyWiM4vCiu+zdCtwzGI1KbQt9SsTxIZvx84Lhf4Dln1QQZVvJ
	 8XvlvvJB1tjT9szGDTwL30bpD4W2deYso+QBFGQtg0Bt5act0EPqiBstZyWJtrLCifA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GpJ01UMo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6251D60A3823;
	Fri, 11 Dec 2026 07:05:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GpJ01UMo
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972750;
	b=VuXCNfzRx5pp3ehQmo7E0/rNWTvwjdtzXmOonRll119yFQgivs5m/uxYrNeIPqzgIu9B
	 FxibuRhEQgsGNgSyxmvh5yYYkupKzK3cwyxNKjL5ZEOnFJGGa9gHZT2pQEYW9e0/gXLNx
	 3zZWXyWbtxg6wglfDlsaZk1HbvcL/F4HmvjhdupuOQLg2vbmuyVeeStcJTGcS3cV3Sb4O
	 z0/A/yi9TKgK8M08WCUjcjJjzs6MgncfaaQ8H7MsstfNyLhkcGoTLlI2qSUr1TISV8cy9
	 Ruym/ORGF4+/EEWmBcESD+LgNbJojrhaP+3uafrpreK2Kz+SuBCqyEqikxdQFdqj2Fg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972750;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ssb5grge6WVAxLX8lPlOOc2cG1sIpuPWqMhZH0M1Ud0=;
	b=Un1nl6y/HOGofqo2hEHHrWkSuw70w09w5co8qLS5mjSmItnQmA5X6rMzfPbSR26mR+Vl
	 b7BriolSeRmCqh8DGEY9V7x6b8Kf5gqF67LKn8sWHHVBNyPNcyvmk1KGiYv41XbgOYrkV
	 ioL0Zd0CLpkdASQ/shiMEfEN6+P91t1pU4ficNuqkVKQ+GC6X45MBY2Qs8WB0GQHg4LdW
	 eQH5Ypg422ucqWuAGBq8d4UEGlU+0k3/vmV37hBXxSJsTljJeq6W/72LPfWVlnJBc2j0V
	 1FfTUo9Hcd8kTuhPrj93b46r6/tKvt4eI9v4BdIiImDPMjgiHMRhckKdRQ+tq7RSjLQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BC5D21F01D44;
	Fri, 11 Dec 2026 07:05:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972750;
	bh=ssb5grge6WVAxLX8lPlOOc2cG1sIpuPWqMhZH0M1Ud0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=GpJ01UMoNydts48myoYU3G5TwEF2VqCqPtIQbUCwmruLQBp64gDJzmCpOFqiOekLC
	 9h3Z7Z5RWlVUqbi0e16HITyAFZPgTe1lmdd6p/NE0j1qGoe4QLhAQQJoz1CHf8Pcy9
	 TIcQRfSrI3uwnGk0b4OULoImgBpHiwhryHnWheBpV7UUjD8+4SpmhBLBQKGUVe207a
	 6daMaOGlfi+AZcXJURgLO4r8adqv1ZzvIFJdCU6Q8NG7eelCuFhUtEvzfy9AIZWVCs
	 U+TJwawvJF4rYBKoDOo840wbRdbpqrG5+NGs+K1Xi3Udq9h9kOejqWxhnsilwOzueH
	 HL/ihyEKE0R5A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5418752638;
	Fri, 11 Dec 2026 07:05:26 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:05:11 -0500
Subject: [PATCH v7 25/65] mm/mempolicy: queue only common memory for
 mbind() and migrate_pages()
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
Message-Id: <20261211-private-numa-nodes-v7-25-1be29f58c80f@gourry.net>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972716; l=1280;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=8izxy41rMTa/Awrpn0Hbp534/fpqYJrWBCAvsrwyVFw=;
 b=nmMORKC/JhFXKEsevF8vVZ6tdP6APJIA4unhzI0ljroq82P6JezfsCMg5olsverpqX/WSbb6b
 qmA7w3pT1lsAdAl8bh/QS9AoTlDYe3/sf5gBl28nfxDocOLu7pzw5DG
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit

From: "Gregory Price (Meta)" <gourry@gourry.net>

mbind(MPOL_MF_MOVE) and migrate_pages() queue folios from a task's
mappings for migration.

Queue only folios on common memory: convert the ZONE_DEVICE checks to
folio_is_common_memory(). As with ZONE_DEVICE folios, the skipped folios
do not count as failures, so MPOL_MF_STRICT does not report them.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/mempolicy.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/mm/mempolicy.c b/mm/mempolicy.c
index a0bba9f835a6..0e06273efd80 100644
--- a/mm/mempolicy.c
+++ b/mm/mempolicy.c
@@ -693,7 +693,7 @@ static void queue_folios_pmd(pmd_t *pmd, unsigned long addr,
 		return;
 	}
 	folio = vm_normal_folio_pmd(walk->vma, addr, pmdval);
-	if (!folio || folio_is_zone_device(folio))
+	if (!folio || !folio_is_common_memory(folio))
 		return;
 	if (!queue_folio_required(folio, qp))
 		return;
@@ -751,7 +751,7 @@ static int queue_folios_pte_range(pmd_t *pmd, unsigned long addr,
 			continue;
 		}
 		folio = vm_normal_folio(vma, addr, ptent);
-		if (!folio || folio_is_zone_device(folio))
+		if (!folio || !folio_is_common_memory(folio))
 			continue;
 		if (folio_test_large(folio) && max_nr != 1)
 			nr = folio_pte_batch(folio, pte, ptent, max_nr);

-- 
2.56.1


