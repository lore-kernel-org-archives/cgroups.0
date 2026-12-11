Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796972731;
	b=NF9MXNkU7K5urTlUWWb7HgmCnYU/orcbaC7vZrcmpaH1WMUYsHGDCS+0e/J4LOS3kLUx
	 qNMdDLfnIt8kPZD8NwOq/arZiKKkLBfdwwXgkp05GzMMh6pdSDYEaesJm24FWowFQuW24
	 Ex/cHYmLjm07MGVylibXC9d8k9bRt7tYxRiYNb3UuqHrf4rk/cYhFHjnF/7YRinUbh/jV
	 qIQFXF5iWnRZ6WI1wGPYPOaTbHF5dPdzmHYQzPNUja6+8gVJZB04tr/SfEDW6YK7m1HVF
	 lmSdKOE2xCbS0IYo57bKDJy2aW6ExhT5niTva0mCr0KLtN3vAXfW/ttZqBEERJURbRw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796972731;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=MaSTefAfa9beqMDUzP5ij8033bQJvp2k/KETic08G/A=;
	b=B9kQmAA553SPedklF860QDjMygyh/WXaD2GsaY9U2IFsdOmOjFpvSIoJhgorbSO54q6V
	 yfNyZSxhts1O+bEPmjo9O3qOfKOBC5Py5/JzYsP3f4hoPxNNuFnkVy6XbnfiMuESDaRAY
	 FYpfkXtTtHhg/yy+mLk+IwUggaWrqMBETQpIqYtbjB2uZBMCyLMjeCEYHBUkV7C/HA3hC
	 MSOt0YbmlCSHPk0Gs/qMUvkrSzz/NmkL778Ez7APiL6zvYhHrHKdUShwDpgLfdT1kEHTC
	 JAw+OKYG0UIMGFJDNlhSexAChrFp81PgvcJZ/7HaIIYGSsMQsRfU3qeM261LSEynsPw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NnkNMLU4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 364D960A260E;
	Fri, 11 Dec 2026 07:05:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NnkNMLU4
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972731;
	b=iq5R1Ym8F5Ckq9p1i9UiYL5qpgzXZCih5zD4dZ++dPGMGFnVGZx7xhf4BtPCmAhunFq4
	 kgbYs/Bnnoi21rg2kb+btDgTIONfloVfYXQPHiX9tDwFv2g4F+tRlvn97jMwIWDUXg+YR
	 lD/gfxagE9mpKfXRwUjK9s40VlV4MH07W+2R+C7XDxksWIxYlNi8h/9J6cJbwKRKeL9NT
	 zVDGs6W3eWniWh+fp9fpG05BJMDNs86V0GzetXIx9vYW+MWQ9ZcCzjY6X9VFkW/hgyZ/e
	 PQx/sbWv+U51Kkuy91akZU0SUfUYz7Z/b7Snq9KktiRjli1zQr4qfwT5T7/Gt10enFg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972731;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=MaSTefAfa9beqMDUzP5ij8033bQJvp2k/KETic08G/A=;
	b=0VMWCY8eCKg2540ZzuXZIUV5ZXRjLHJo9sf56tN7m/7BUEG3qQorER2S+0iy4qUF6S4y
	 vUTVRGmJzqDyUhEuur6V0hliG/MCkCnVGxHA9ihH/R/vNMXiUdRJebsfzWZzt4GXTK2T2
	 QwKwiSAFc2nzvopwNziv8vM/kwwzkZBqmebBcDHlWXvW95note4hzVRfDmx2VBHUZEfYN
	 iwqVkoNStIlvGEJVUAS0Eut1ejGLfbUyk/9b/iUml+3cpRiSve4lq4HC15CXqwUtn3UeZ
	 20YcC59hcQwcTmEL/1UByJgT8coLGldGi5UwIj1wilbg4HcvwR1Fmki74NOFEzc6Qng==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8CB891F00A13;
	Fri, 11 Dec 2026 07:05:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972731;
	bh=MaSTefAfa9beqMDUzP5ij8033bQJvp2k/KETic08G/A=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=NnkNMLU4qW7WbMyFWyt4gNJARqEXIFs8FzhZxLhOqSd6HhbsQ9XjsiNhYXpvAMvIi
	 aFa9wecvUKbo5CZKywP18ABecy3H2zDsLz3cz9N8lSKQzDn8xHh81ih6+/IdiPLLJy
	 vC1XEB6EGBTCzxvcmfHf+ykaXcy0jOPD9OBazmi5FEF+pvpJRgSGy/pMZv/Or482cq
	 BeAmxWg8RV+yDNif6dSQ0ZKj9D3z5GSJhsfKM1Gy4AT+Sx8TMJ+/Iztgq+wUt3Qg54
	 kbEZlMkymUhq5Zf+MVCHHXAZS3w/EzEPxdflcSRlRnuQG2WtA/RK8cVOp/tD5CVSc9
	 VC2aHqB62V3WQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BE4F6525F7;
	Fri, 11 Dec 2026 07:05:22 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:04:54 -0500
Subject: [PATCH v7 08/65] mm/migrate: reject move_pages() destinations
 outside common memory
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
Message-Id: <20261211-private-numa-nodes-v7-8-1be29f58c80f@gourry.net>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972715; l=835;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=E+KRxITMP11YU6aPQJok1XxR1BqgGqBbouN9K44ngIY=;
 b=tgj1a601qeQpUwvSzADzZWGmN9laDVcTM12gYKb4qmkIalowifpUlUquDeDK7pM5LEF2m+1Hn
 7likQ+M7AP8CUOMeJrKiHzm0MsO+5xzpQqJ9bxVeXeWx6VnSfq5Qz8d
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit

From: "Gregory Price (Meta)" <gourry@gourry.net>

move_pages(2) places user memory on a node the caller picks. As with
memory policies, the destination should be general purpose memory.

Reject a destination outside N_MEMORY_COMMON with -ENODEV, exactly
the same as a node without memory is rejected today.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/migrate.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/migrate.c b/mm/migrate.c
index d033f149d696..ed628f3dcd61 100644
--- a/mm/migrate.c
+++ b/mm/migrate.c
@@ -2477,7 +2477,7 @@ static int do_pages_move(struct mm_struct *mm, nodemask_t task_nodes,
 		err = -ENODEV;
 		if (node < 0 || node >= MAX_NUMNODES)
 			goto out_flush;
-		if (!node_state(node, N_MEMORY))
+		if (!node_state(node, N_MEMORY_COMMON))
 			goto out_flush;
 
 		err = -EACCES;

-- 
2.56.1


