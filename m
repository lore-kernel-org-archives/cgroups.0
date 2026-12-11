Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796972749;
	b=3uOsawhfNdr71FJ1Mv/gViTfRDQfov9WSZceKJpcebm2dUxuZPWKeLRjJnc00hiO+i4q
	 jB2SbhvCldFGS8l9X+s/06JM+P5yXB753gZIdln4ZupNzN+tpvKKUsvvNeJhJAD9uBtUw
	 eneeiS8hR9BVJOo8+sKMQVtDkNjjmQtfHAZB7Fw2SMXFYcgpdhYeuqXqaKjwfYyW3XYoq
	 l26lDt0rRv3m0p0Uj2AJSa5ksOrUcePQ1InflA6V0rdiFQC4lwSq22QzVDgoWOCD73Q/V
	 e0lgHsUHlkgKVzoUi7YPNhsY6wtuEqZvY7Av7tpVBeYxrLn8Tk5dfHMpSB4TK7wrNRw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796972749;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=e9qapYsp9JIVQ077YgyqDRzvztMaeuEpuL3TZCH1rq4=;
	b=ve3S7b/T79/iH51HmB+C9ODD0FJUTjtV2+RgwGBoYn82No9/xYXz5wZbkUtW8bkaxu07
	 M0Hpz1XC0ra6HvRjMWi8MyKkTFk5IhK8Zky2m4iWoS9bV3sAVE5ZpmQd64sPK78bdf/Iq
	 Rxu7mbYZIflK/7wrFgQQLTfTqDg6Xc1fpeIRuD4OJaTrxbKabmlyJLkg9D1VbHssu0iG0
	 /o0p2IpJb8/QDX4OC+EjffppET97pusgBla5MTbIsECIgF2dV5WsuVRIIgw8q6ZYCpcp/
	 J1ef0TokR3j+vmYhQ8k2zsHQBa/4XF6H8yTgp4ti+1s8E9tD/sgMFTZx80I0OdwXPUw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SYDTDv22;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59AC0606A6BD;
	Fri, 11 Dec 2026 07:05:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SYDTDv22
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972749;
	b=wTB8kam29Yo/gzV8FL/6weH0cSIZ4nml5ELdADv4YQkOmGO6iBQhPg6mo/Kjl88SVkLe
	 p9KYSLYX2uBf0+tgXrRq2Z/H+JXtG5dykAtsWr+Empy4oSI70T3kl5XFR2x64wcgPdym4
	 ZeMY/9N1Ss0c0KDNnILqn4IH1owxuwnOCNnv92U0qikK2tSlu0b5JOGpgjZuyWVo1qQFe
	 AjMHAirdO1nfWmKuSVrMVjgjY8tWVupCz7e9WeNtwfoezhVIaUzyVg4XtIfHYdBcdZCe3
	 T8RgaUWuUwJlLuKL/TaT/dPMEsie39/hKc/D9EY/42XO1nEc8/qL7C2fAHBxQXOMLSQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972749;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=e9qapYsp9JIVQ077YgyqDRzvztMaeuEpuL3TZCH1rq4=;
	b=U43atznwmBGiT2y/j5cOBMSMw/ob1Q6OboaPfc8rk+5IgWk9lkaCePYTyQYwk/PuMxaH
	 +aUuz6rd2s47of0YCNo6LwNtwY1jCJ1gR0weZ/CPdx2rvBpiZNGrLr3dNkZsgnVDkTwE5
	 biVGUNKNfMpAicr1Cj2N2dFzbY2ObvxhrCtvxStQv+JSTz+1xkdBW+3bb5jRvR3zazbMW
	 4WAySjyP1ZP54p2sjUFjL8yDu7m0FL0mWC4z2U5qKlEFV5S1h89eewphdNzf1Rvn6RKDF
	 07mLn77TErEaezLNoVMvGV6fV4WP7FPA+J3gctpYEbBT0uuk6J1WzoHB/qtCPrkgbjQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 91C301F02ED9;
	Fri, 11 Dec 2026 07:05:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972749;
	bh=e9qapYsp9JIVQ077YgyqDRzvztMaeuEpuL3TZCH1rq4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=SYDTDv226/HY384q3Ho1PFYnlOLmX7944jX/3rk8PitQV/JJ8/04qJ8+xNkvUXi/w
	 r7Vqm5sZ4gjX7hGSpE+x5ZbKMSVcHYTYsqXeASOT2zAaugLXED/RDKJ47AqMh66UlF
	 qez5f0+7GHq40idmIUJ/SOjw4nYyE1HXe8RbZmkXUZOG6M4u0Zsx97nB6MZw8kwkf6
	 FIlebCGsbKt8y4VYvDtSJt5WXhnpxA9zO8fZnczKqI5Ku8/v8rdq/9Ft/7o0o0V2dD
	 p7Z0jWuajbmdpctrNB8f3HvgQt/I5RkbYrkpHb2li4Kmq2ZkAYC2gV8k3mPU1i5ztD
	 2W2gdB2hJawKQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AA2605262D;
	Fri, 11 Dec 2026 07:05:25 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:05:08 -0500
Subject: [PATCH v7 22/65] mm/mempolicy: don't NUMA-hint folios outside
 common memory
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
Message-Id: <20261211-private-numa-nodes-v7-22-1be29f58c80f@gourry.net>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972716; l=1010;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=AKYkSOI0VqDETJ3OI1y7rFOf92/dprmBgBCCwXYtnko=;
 b=5CDJ8YDUgh/DZN1KHPJQPvQXgq6JQ6K3efCfzTgDjAopvUFC343zv85m+S4V0zLQLjwN/90MT
 f1BeWj3IuqbBXahux7KDVvsvnNixa2HN7FxBB3oPcWysyfRDiFywMRG
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit

From: "Gregory Price (Meta)" <gourry@gourry.net>

The NUMA balancing scanner installs PROT_NONE only on folios that
balancing may migrate.

folio_can_map_prot_numa() already skips ZONE_DEVICE folios. Skip folios
outside the common memory pool (N_MEMORY_COMMON) as well. Do not inject
hint faults on those folios or migrate them.

Convert the zone_device check to a common memory check (which includes
the zone device check explicitly).

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/mempolicy.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/mempolicy.c b/mm/mempolicy.c
index 0bd4a02f4393..a0bba9f835a6 100644
--- a/mm/mempolicy.c
+++ b/mm/mempolicy.c
@@ -869,7 +869,7 @@ bool folio_can_map_prot_numa(struct folio *folio, struct vm_area_struct *vma,
 {
 	int nid;
 
-	if (!folio || folio_is_zone_device(folio) || folio_test_ksm(folio))
+	if (!folio || !folio_is_common_memory(folio) || folio_test_ksm(folio))
 		return false;
 
 	/* Also skip shared copy-on-write folios */

-- 
2.56.1


