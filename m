Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796972787;
	b=tAnr3ifiQ4hDCJtC5n37nxUXoO9wmDlckYdOFfzObI3rVo34jFx+itt+S6oI5YqpX1yD
	 1z++RLO19wWfDI0WZDVWb95hwIZ8XB2zkAQ/JeTtN2McYWlPpGXdzavCvx8bhLXSZHkIy
	 EmEGniKgvliV6zeMiy8GLkvhJYXdx4MbODRXnyorzFDI1OXDekF+uPiUxfG2D22I+Escz
	 uXC85XXGDZilXtchmIjZz7sewY0WjyVww72KpHs/iWAViGhU3BZ+Xtb/IQMfZGz1U6BBt
	 duMDWefojZ0wNAtfhXRaC7TIX6ZprfguBJ2ckRK8Dm6fkCgnFttk5968zKSDL8R8iFg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796972787;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Ih4wsG5CiNSaRZMbeHGCcs8JEnHJ2de2SE5xklXyGpc=;
	b=NEgmBA80dCrWhi1ZZgCTFUo7WWDvcJlGhoHE9vDlYX6TOJX4/fgs7emDBbGlIRJtZtQG
	 2dxN+zGGVeoYViROWbxm5OUjjza3nGnZQJTRhpWpFVr5oLgCUJI3Gxioi86qK0+nmg4vx
	 b6LaC3674bmAOa0KRlj3t2ctIxv/Q0DD96iEjGyY7MHMmO30jvwlZXPNiOb+CjYqwKvad
	 gz3fLivjsmeKATpeeJ06Tbgw2+TkT+ikbmqKEH72itQORAp2MV3UJzOuhYnmL5PjG4upP
	 j0uomICfXKKrip3vPpNACc/XsiHc32pK6cIsDjYeggYC4HDzXBDrKa3+bh4053iVyQQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gs8zmo93;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA4376079B92;
	Fri, 11 Dec 2026 07:06:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gs8zmo93
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972787;
	b=IzugE0V+PEJmczSTyHfAGKpbaZuYQ0D6+5ldj4ePT5SW81QjYSkGgfecxXV1TZzDXZ1g
	 JP4CY7f5besIwR7/oWGiF2dW527qpsoXX9JxPFleQQgVwLtFvVKHSh+3uw1RyfQLgqofc
	 qObV14D1SgrTK4Dix0U4TR+2PY7a9MMOY/p7T0QnVnA8AGhAENYT3P2ZFVnxqvgr18r5C
	 J9r6nDn0tYoPI/MUcYnSXhfeWuTSPfK+m9mbZcDs9d35wzrp9gNkshahw4sVBdRPjEN/c
	 hEyl/r8TOU4UqK6UwKuMpXBqshczdLKA9982x7mf3KcrF74j1Q06eBZdFdovgU7y3Gg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972787;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Ih4wsG5CiNSaRZMbeHGCcs8JEnHJ2de2SE5xklXyGpc=;
	b=HW7+6P/7N3WUZ/bCvzv+4giOUrS/3pJo7Xv7/ak5JPKOpowfIQVFp34QInImXFYv9KDR
	 vS9Mo+O4G7wXYwD4J8vVqVTK5GLj+5jiG/pIWuKS7qVT77L4uSz3t/cMCMWtxsshEkng1
	 znGnMY2yZJGaei/zJBNOEOMgQEvqMaX5/QhcslRo4SQSHSajxKSUURrBD1DHs5c/+yK3t
	 tvjB7XydkF+yLdS1CK+Pc91aylNERk8DIFIBQUKka0723MIEOHGJVw/AAX0L4ZmZt2F2u
	 mVor888p0qsTSRzR/mkqqHRbSgMccW3hLsVcnEMSc4ljIOgfgxOQYlzc8fgXRbO0IuA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2159C1F00ACB;
	Fri, 11 Dec 2026 07:06:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972787;
	bh=Ih4wsG5CiNSaRZMbeHGCcs8JEnHJ2de2SE5xklXyGpc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=gs8zmo93ztoRfbadKq7iQUqgh4W+TkfAZcF26XjvFpJq5i9sYLVxjta133Kt+knGW
	 NUyPHYVL4IOKzDqIdxS4TCCT/sVC1vmLSGWrrzaSeWJa5kHl3SexssrKKMusgUBKRm
	 ekgdofpWO8EZpAaLWMRAShhSxycK4dgWBH2JEdqDRgh7jOCSoqdD3SuadODDeF8ltX
	 mLG7wXoZTtWrkQ6KUyQAf8f/Gem1NjLdPNTwktITu5wH4LWcHlBSN7rF/u33FBO0l5
	 Ln7rItT5YX7V0WPGyzanjd+UsCLLXyFoC9FW3pl+IxfR+YzRIpqfWXDpBK6e/XDDbg
	 gB5GRR0xlkdEQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 14EEC526B3;
	Fri, 11 Dec 2026 07:05:33 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:05:43 -0500
Subject: [PATCH v7 57/65] mm: restrict explicit migration to
 N_MEMORY_MEMPOLICY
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
Message-Id: <20261211-private-numa-nodes-v7-57-1be29f58c80f@gourry.net>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972717; l=2835;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=0+Y7fjQkHqv6/in+0kGUgUMDdPIygutNNHDvF2u/zhc=;
 b=SoSYuX65zYjSLs8h82r8foq4P1OV428Pt/OMEo/MFwqGDDRov2ZvNkaQ9OH/lVSMqlPdvYrG4
 st84mL0EjQCBSX/XQMZ5D6SFu689YibEpoFGuvGvqB45ZSSe14b64xw
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit

From: "Gregory Price (Meta)" <gourry@gourry.net>

mbind(MPOL_MF_MOVE), migrate_pages() and move_pages() act only on folios
on common memory.

N_MEMORY_MEMPOLICY nodes are the nodes memory policy and explicit
migration may target - so let them act on those private node folios.

Add folio_allows_mempolicy(), which requires the folio's node to permit
memory policy, and use it instead.

Memory on other private nodes is still left alone:
 - move_pages() refuses to migrate it.
 - mbind(MPOL_MF_MOVE) and migrate_pages() skip its folios.

Cpuset migration still never acts on private nodes. It is not explicit
migration but a side effect of a cgroup write, and it passes only
common source and destination nodes, so it never queues private folios.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/internal.h  | 7 +++++++
 mm/mempolicy.c | 4 ++--
 mm/migrate.c   | 2 +-
 3 files changed, 10 insertions(+), 3 deletions(-)

diff --git a/mm/internal.h b/mm/internal.h
index 4904aa1e4f98..1d346dac7853 100644
--- a/mm/internal.h
+++ b/mm/internal.h
@@ -110,6 +110,13 @@ static inline bool folio_allows_reclaim(struct folio *folio)
 	       node_state(folio_nid(folio), N_MEMORY_RECLAIM);
 }
 
+/* May userspace NUMA operations act on this folio's memory? */
+static inline bool folio_allows_mempolicy(struct folio *folio)
+{
+	return !folio_is_zone_device(folio) &&
+	       node_state(folio_nid(folio), N_MEMORY_MEMPOLICY);
+}
+
 /* mm/vmscan.c */
 unsigned long zone_reclaimable_pages(struct zone *zone);
 unsigned long try_to_free_pages(struct zonelist *zonelist, int order,
diff --git a/mm/mempolicy.c b/mm/mempolicy.c
index 1e3a39e2cced..42afffa0e740 100644
--- a/mm/mempolicy.c
+++ b/mm/mempolicy.c
@@ -709,7 +709,7 @@ static void queue_folios_pmd(pmd_t *pmd, unsigned long addr,
 		return;
 	}
 	folio = vm_normal_folio_pmd(walk->vma, addr, pmdval);
-	if (!folio || !folio_is_common_memory(folio))
+	if (!folio || !folio_allows_mempolicy(folio))
 		return;
 	if (!queue_folio_required(folio, qp))
 		return;
@@ -767,7 +767,7 @@ static int queue_folios_pte_range(pmd_t *pmd, unsigned long addr,
 			continue;
 		}
 		folio = vm_normal_folio(vma, addr, ptent);
-		if (!folio || !folio_is_common_memory(folio))
+		if (!folio || !folio_allows_mempolicy(folio))
 			continue;
 		if (folio_test_large(folio) && max_nr != 1)
 			nr = folio_pte_batch(folio, pte, ptent, max_nr);
diff --git a/mm/migrate.c b/mm/migrate.c
index f7177cf024de..64c8245dbb3d 100644
--- a/mm/migrate.c
+++ b/mm/migrate.c
@@ -2347,7 +2347,7 @@ static int __add_folio_for_migration(struct folio *folio,
 	if (is_zero_folio(folio) || is_huge_zero_folio(folio))
 		return -EFAULT;
 
-	if (!folio_is_common_memory(folio))
+	if (!folio_allows_mempolicy(folio))
 		return -ENOENT;
 
 	if (folio_nid(folio) == node)

-- 
2.56.1


