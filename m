Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796972732;
	b=v8Kc/zLc/xDekMwEEJgJo6LhYDRdwMIoThZWPzyVz9AKr1gjXSJ7c4oi4fKmI4KB/UQ/
	 dICyVMHsyixZPBAjztzCqS9vg6sp2Jcia4UoiVGORb1M4gNYym/b33ud8r5+4OJvXEfN3
	 Iqu9LpVpvIJ0ianpoHOne49MH719aGZw8o2SYjhlUFFPNB/zog6elI9PYa+IYSytIi+Z8
	 0lAYZARDDVGzJKXkUfKo6fgQjMUmoM67W7dwYOdGveqhZBtDXTpqaWzca4My3zhCPMzlO
	 /NY1ohe+06WbfDR5AAuWVTRgns1HegKPlVod+lLM0Krfply+f/HgRWrfp4THKJyXEdA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796972732;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=AeqmhIfrezJskZpyEpsniEXgp7kuuMY+eyZx/CetZmM=;
	b=5cDzCd+H4bYAMg6QLlmEgUG8T0/xEezMYLSa73A4cysAap5iqHBjh2rD0wWr8zPKMJDE
	 jdzV0yH5EJKhzlE5W5ef0kbwcVYmeIiF7WRueUxJb2QrH0L0HqlySnmbOstd/H2XMzCZ8
	 hvRbQG0lxDAL2c+1S7GiB59X+2/A6zviYeOdUWlEtEDAJcevV32OGyMR3/xket5EJGppj
	 n3FDbvxO6OsUKrEv9brI3NhJt2BOKGgRyI31IKizdxJB9o3LEcK+36nG4AfuVegIKTLLv
	 r1m02f3QUBbfSUe6Q0HAKoYdrWp6c6q6VrLdJvBX8FKDU/GENqgNqjSeyK1R9x2Xr9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="oe7C/yke";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 396F960A2623;
	Fri, 11 Dec 2026 07:05:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oe7C/yke
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972732;
	b=XIYEadvVtsqoLaDXesBXFaM+uzDo4uOoerrcsEgr58Bw3wTNPW6n8AwBLGxR9B3yBCWp
	 NP2pf5OXfsGFLPdhoPiyPpmCTXiEbtRdt0EsZMZU4/5wQ6JSILwbhq/4lM46vucxWXFrR
	 CiqRGbNP3EgNO+itglomRj3MZZUfD6vYi3OkU1l8yceTBe+8VpRdK9/La/dVe4p3yR158
	 DWuJvYZy84thVlG0h2y/mQgtw9hcI0w38lxbX38Lxh5W02192WYX/sgvW1BWrDawTb2di
	 ykAnSgImlEZ/GaCRIRNJtlD3JstIjIXB+w0Ya0oMLYKmTSEbvPfBYhWDMDl0vB2nYzw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972732;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=AeqmhIfrezJskZpyEpsniEXgp7kuuMY+eyZx/CetZmM=;
	b=GNxfjrFTj8Ln6OgImLYDeu9AW7Vi3HBuucsSacd7nVSQnjX+lr2RTSfC4JetJxA9rBGR
	 AesdBfcKrEskajo/k3w1ihX0ypn5/YNKUfMzOFqBWAFWESZtSi4JG876tDzntJbxBnL50
	 LDMDEd898MZQpyvVg0XHF6gJKuwhK/bL/UC2noBFef/UcrMgopQdkSbzgy3Dekpofpgk5
	 UL8tsiySM7Iem932tvgbu1IyT32xL5vv+S0vqnJr7/5uENVNXm44vT0Y0OmQinnVHMJQV
	 w0Y07QnPArC/arnENae3LsXGoJnGx2D7/w8JsXGEbYRH+OF6EBEbZL5Q4PUdUjwIXsA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D4B6C1F00A22;
	Fri, 11 Dec 2026 07:05:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972732;
	bh=AeqmhIfrezJskZpyEpsniEXgp7kuuMY+eyZx/CetZmM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=oe7C/ykewlkzpGXL8XdCstls1vH8+k10QhnaXAQZ6GYUQ68MsnK+vpA+iqXLSYY8q
	 Aq6E0RYHJ89lO2fD/KuI3oeVm2vdJ5OlapPUIq2RTQfeN/3LqQ57ivkP2Y5kptICAX
	 OkHF6ewu4+l9o3i1HtfLiQb8612LVwKUVnoWvPfgWxH8qus13L6CJjg9cb0Ug0wooc
	 w0lHtbil5euVZpRzXEl8zmd+hRTqxQ3jSGTglb2Dce75JdGyKQ4k3HNdNg2UPlBM60
	 FtCD6wfTIEGqSmjF+CW16J23orUTJy5vzw2emJhbn4+7574pYzrQIA3x+48oCzo12z
	 /ekIVAcmLgygg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 557F2525EF;
	Fri, 11 Dec 2026 07:05:22 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:04:52 -0500
Subject: [PATCH v7 06/65] mm/memory_hotplug: migrate offlined pages to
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
Message-Id: <20261211-private-numa-nodes-v7-6-1be29f58c80f@gourry.net>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972715; l=1800;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=FIX9jOgIOS+M+djtGOLs+6LNXa9knK7V7wV8euSZ3bg=;
 b=mAgskFFgpXYSHL3hhLCC+E/SUD3DExp2HeMchNK3tTyDPcysoIvFLOPOZ+DqUov0LCNTkTJoX
 QYYXyl69WrGAHMdRw2Eum6YuuqQUbezmK1a+aV1HDlQU3BDYGYa1xyF
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit

From: "Gregory Price (Meta)" <gourry@gourry.net>

When offlining part of the only common node, migration may need to
allocate elsewhere on that node. do_migrate_range() removes the source
from its destination mask and adds it back if the mask is empty. An
unreachable private node keeps the old N_MEMORY mask nonempty and
prevents that fallback.

Start with N_MEMORY_COMMON so the destination mask reflects the nodes
the allocator can reach. The source can still be used when offlining
part of the only common node.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/memory_hotplug.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/mm/memory_hotplug.c b/mm/memory_hotplug.c
index e5cb770e4b09..1d3d1792074c 100644
--- a/mm/memory_hotplug.c
+++ b/mm/memory_hotplug.c
@@ -1926,7 +1926,7 @@ static void do_migrate_range(unsigned long start_pfn, unsigned long end_pfn)
 		folio_put(folio);
 	}
 	if (!list_empty(&source)) {
-		nodemask_t nmask = node_states[N_MEMORY];
+		nodemask_t nmask = node_states[N_MEMORY_COMMON];
 		struct migration_target_control mtc = {
 			.nmask = &nmask,
 			.gfp_mask = GFP_KERNEL | __GFP_MOVABLE | __GFP_RETRY_MAYFAIL,
@@ -1941,9 +1941,9 @@ static void do_migrate_range(unsigned long start_pfn, unsigned long end_pfn)
 		mtc.nid = folio_nid(list_first_entry(&source, struct folio, lru));
 
 		/*
-		 * try to allocate from a different node but reuse this node
-		 * if there are no other online nodes to be used (e.g. we are
-		 * offlining a part of the only existing node)
+		 * try to allocate from a different common node but reuse this
+		 * node if there are no other common nodes to be used (e.g. we
+		 * are offlining a part of the only common node)
 		 */
 		node_clear(mtc.nid, nmask);
 		if (nodes_empty(nmask))

-- 
2.56.1


