Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796972757;
	b=EWIM560M2nAG9+1a/eqtXBtxtuI8fpqJOZi+nWvj3nFUGsOsdjQoIPj/J5/3aua/SkwG
	 1rbq34DAywAFkJAwq+FuPgABE8bqQzr9EKKu9pITnHPm++VnFgG3oMhNS8k9UMnB5CeXQ
	 9wwbFKHgq9lvhhK2bYNFg4lpIao49DCuMCRrmdYiDvlmMtbT6avuHPaTn2hE9UrMdRJPH
	 +cmZ1lvfZQ4wgjP7ctyIcOacZOtB3bIodoL7CIB6orCpF4cwI2oOzUtT27lG0XTE/O6a/
	 law/H2QDpN7KiPyv+JqEnwS8o54B5pqzWqNkcebP3CXsMfjKvUZudBVrfJb3yFX+nKA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796972757;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=eKX0RB14SrO8MSlvAvn7IMjS5/sMIKMxhgrFABjz11A=;
	b=mBf1ZJ8x3E+yqeBcz+DnelC1wVy6VV7C5hVVtWiufgXI28kLpXEDp0bP0uAzuSHKnl4/
	 Zmgrtp3zaV/7kpf/W1ktX7sDBrOsGffKuuJtE2mf/oLSHVhejCxa9KrKFNPr3rY6bFdIE
	 zY2IRvbhbO9jjuWby4G4C/KvkNtOkLcoVwsN8xfUkX38WwgQFbr97MgiZ7CUCf75jeRby
	 Vbd/WW30jY6WiOEZIoBjtqbzGy74riUJAyE1Q8UUPzw7nA2qSDGOWn1E4PGUJdeM7yubo
	 9oP82gANwux7djtMS5gPIQrhyAq0QhBufpZIMdLHM3hPPVpuOAcF5FMYFOuymuodnAQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D7IO55WW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C76B860A6F50;
	Fri, 11 Dec 2026 07:05:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D7IO55WW
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972757;
	b=XGQiMQDPUtr0K2Ycsw6nSJD2X2GuqeDZ1Lomd8FNZR0mbFa5ZV6KbRk9McQTjM23tv5x
	 sr7Y8mXUZWWpH1/NSz5oiNguUufiXeESZ0ikod9oLTL9wDUO/7eikvK3+K9Oqh9JeLE0h
	 PkTa/qx68O2et5c/kzestqFhhWfk/sNXmldq/99AhpC0KTnMIPiDKiz653vbVawF6ZSNj
	 cq7QdMkpa2GzKLE/17L8y03wGXTIifPCySfeSTFfvKUSthrLzHMUYKKXOtZX41BdF5OW9
	 qJ9YyDXPE9MIWfQU1Z4KzY44okNZSEgaf0NuldEocdkc6/NJRrCNsSfQa/niNgc272g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972757;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=eKX0RB14SrO8MSlvAvn7IMjS5/sMIKMxhgrFABjz11A=;
	b=R9XJowMCdyFSGaY8A0C1i8owxZqQkGsRCGn6ub/+VRG/TmID/vjBg4A+1Q4WlH9EenLb
	 w0W1KUBvFAHPoC164Bb8kF3oMp+Ff/Bm3kJ+RiRisHKcRFctvhsmg4mA6wQT6P7z/ePDb
	 pxcdfi1xrlV72cxbOrEydtg6CKphd2bpBB+ZhlgiStrKgI308mDqHRqcegMY+4gE72oV9
	 iKglzyaFPZuF165wtwOPXTUO9ZkwcDqkvSAVxvOg9zNUMmXOeXSWt77t+x6rC6eeyRUKj
	 AWKret4Nn/2qTKJv8U33aUDVEQ3FtZdLXLwm7mlU9wyMu9LPdh3YmfoDpnkY4mBc+GA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 540291F01821;
	Fri, 11 Dec 2026 07:05:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972757;
	bh=eKX0RB14SrO8MSlvAvn7IMjS5/sMIKMxhgrFABjz11A=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=D7IO55WWfRMH09K3ATrLNUt+blnLR3O+EJWbLDwrWmRozr4fjycaqu+gKgz8bTNTX
	 2inYsDxgq2hgLJjuFtWuFV5uGXXco7ctSRk9RD6ElKVW1VVUrRNv47Ljri+o1LPZqx
	 RqfP638SQy+AMthlu3Oct1q/NyKq5oUF0XGOYxXeuiFHXdfjrJndAfGLUpcSATDYxc
	 laeuponQSSVoJkVtXz6Lxr1876W0IUu7czDw60quwzetXnWR4TiZ7yXGCWa6OOflwV
	 Q/IkY16RYUgccosNAg5p9ytj2LrA3rfa4mJ4F9ZKx/j29frqw+kDtRMSfFK/sBSbZc
	 MIvKBSt2Uvvhw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A159052663;
	Fri, 11 Dec 2026 07:05:28 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:05:22 -0500
Subject: [PATCH v7 36/65] mm/mempolicy: keep private nodes out of
 migrate_pages() destinations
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
Message-Id: <20261211-private-numa-nodes-v7-36-1be29f58c80f@gourry.net>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972716; l=1091;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=NRtYak6drFDx+3GcnTACBG5bYeH2j2iCFAqDeg4POEM=;
 b=cobq0o89+ka6EPjahb3LcHVCa2yTR5joQTix4CMgJBEhTK/8F6tfoj31CyEhkOmLMF2PWgdZv
 5d13I/wr4QJBvukyzx9l7F2JX0HkhoqGE/Cu5tuxJxhXoe9Rf/19NfW
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit

From: "Gregory Price (Meta)" <gourry@gourry.net>

migrate_pages(2) intersects its destination nodes with the caller's
cpuset, which can include private nodes.

A private destination gets mapped to some source node, and every page
bound for it attempts a __GFP_THISNODE allocation. A private node is not
on its own __GFP_THISNODE zonelist, so the allocations cannot succeed.

Leave private nodes out of the destination mask, as move_pages(2)
already rejects them. Return -EINVAL if filtering leaves the
destination mask empty.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/mempolicy.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/mm/mempolicy.c b/mm/mempolicy.c
index bc8c07bf540c..1e3a39e2cced 100644
--- a/mm/mempolicy.c
+++ b/mm/mempolicy.c
@@ -1962,6 +1962,8 @@ static int kernel_migrate_pages(pid_t pid, unsigned long maxnode,
 	}
 
 	task_nodes = cpuset_mems_allowed(current);
+	/* Private memory is not a migration destination. */
+	nodes_andnot(task_nodes, task_nodes, node_states[N_MEMORY_PRIVATE]);
 	if (!nodes_and(*new, *new, task_nodes))
 		goto out_put;
 

-- 
2.56.1


