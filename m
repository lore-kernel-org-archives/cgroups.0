Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796972763;
	b=sqJ1smSiCPIdij2p67TyClAUGafOXWibdM/zwg0xvqzvTUXQ98qrD7JlnHU7ZUvpedlo
	 BbMG5ssOJoebduEVSw8ZvXE2xlkigkRyJB3MPNvTpXKPxk0FzmxORKAOUWmkkUGdfiB7d
	 5pzcE84QfMFB7gsrNxOo8nMvSZB3TEfN1RN/NiLBF6GFWluWIwLMvu60wx8vdw8z+yziE
	 BawBHFiQ4iGd1YPzOf8CD0tWidRap0IUPrFJJ0w/tqZdviZWxh6epXInRYZeeUU9rKxp6
	 Qo6v9dHDmuzFf3z5uTOOYRgDikT4LPP8cTJOF+dioo8qQB//J+HMPKbw75we0uYn2bA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796972763;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bpiP+1vTKAbCAG0M/0gI2rHp/ez5mHT/aMqydZggwR8=;
	b=xjJCVOPIH2rU4NHtlQrCchOs/yO/NZGAwLg3M03NbXfhGdKlZyFgeM6dgSojHI4m+4Bk
	 OWQlovdgDSEP0MukZRWCTQ0JhhpupxJZSqgvjwhypTuh89mtKrrbL/v0KGLENgI/n52vx
	 xIrSpKASk6yEWlI1BVn/qJ6oFSAgbczy6LOsnNM/N74jqKZVCqT0kAxTQyur6xRElepVj
	 ms+rhc4tzOXxHGhp1xI8XKiIUpl3UFEJTYGP8cX+uY+E5502qsOvs6nfFSwqOaSKKuhHb
	 L03rBbm6lEJQd1fKAvX5rKvNozn9bFWh/Q7nmwfN0QFIdW0cC0pOXwtpcpctZOhnA+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bdX2o1ed;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0400606D57D;
	Fri, 11 Dec 2026 07:06:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bdX2o1ed
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972762;
	b=y5LgejHCtPVc+nB5uUAWQNUisC7MAUccvWW0s8q4oC0Pka5vzLsvymcXKK/kdwaXq1wd
	 NxChlVkpxDQLWOR5brUfxrcYrw/ns/PEckF7gSUTSF3WTvI9iajuIIUcXmu8kdBAmyPM4
	 jhDiaubX+983joTQLO7rDDyEuqedvrkLV8Bul4KtU7lpLrHN7RXmsGpZXbWMxEYwgad5s
	 whiAFLISDGuMcg4R3rf4PTNs3AdAtGnRX+NDwFbpv7uqAbHnRZwKNAeQf8cCoqAF2t9x5
	 YS4V5n+VwMv1vih0Izu5uMTjjuvIBZHAWpgO3BbWmEFuma0KFjcXF1d7tSpLNwNHKRQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972762;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bpiP+1vTKAbCAG0M/0gI2rHp/ez5mHT/aMqydZggwR8=;
	b=v5vi2pf8hanMVmlv07sfszMVORJZt1jhdQJSHCGvoZjn5WYtcaRRJolimsOlObs0rI78
	 5J7z4isxPR6n+QO6QWXUQ4g17bEys0mgItfqxQvWbNnWzMyz6VNi3mLauQKB+kjlUO5D8
	 en9CIs39UPN5E4xSJmP+IzWgehSIc8kUI9RLq8mqy4ap5LE+ho68LATjWkHMt9PQYS3fq
	 CeTT0t96tMqGE2vcONY2GrLsnFm9lDIB6SobnKwvqUp+4MIaSlkkf5QAe4XlcFbZeHfmg
	 /E/E4uKB55dRNPfBBbE/zS6TizyI/ZbMoURtCneY/oDThg1f1jlm6lDiQdnVaQYlHJw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F25A11F00A06;
	Fri, 11 Dec 2026 07:05:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972762;
	bh=bpiP+1vTKAbCAG0M/0gI2rHp/ez5mHT/aMqydZggwR8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=bdX2o1edmzLyGu6jP/y+DwznkBtwB6XIr3lWWiPvXyTBSrwSvdvhLDpo2u64BmxHQ
	 Ak7KCtPKQ8oitocfNIiyTfbP4GZeQT6cvePbhXmwFskcfqlbS8YjAaMdLJTM2mot/P
	 bu68YxikbS4E21H2JqG6IdjjPiFWEwNovhgh5lBOtKULxMgikzLi8dJ5w6AxX+G8eg
	 m3kYjFHhPkv/oeWX/AnmYjrONYu2OYvZOWjRdpkWEOse+9Dr+xcroz+JE+BqLp+dlb
	 q+g+ZUOtLLSe1v4lFBEzAMngxh9AIvHY+/K2owRGqo9bPKMxY1CcQEKvOWF3qKeo4w
	 xAK8ALfquI7PQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6CDCA5265F;
	Fri, 11 Dec 2026 07:05:28 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:05:21 -0500
Subject: [PATCH v7 35/65] mm/mempolicy: don't rebind policies onto private
 nodes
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
Message-Id: <20261211-private-numa-nodes-v7-35-1be29f58c80f@gourry.net>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972716; l=2633;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=RUlFePA/4OlIiIMYfuYUzSyD2Qamqhq9bdUwqYoK/Mg=;
 b=qkE/r8k0iFKQluH5t2sYwfSoORAANdfeaK1pJK5+Fq532FnLEyiRb8X8KSJ6xdr6cdxmL+fTt
 CZslPw86xwlAbYba77MqOditjoubfrI4K7jtIuN85Jil6MBuFPCWvvc
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit

From: "Gregory Price (Meta)" <gourry@gourry.net>

A cpuset can allow private nodes, and rebinding a policy to a new cpuset
mask can move its nodes onto them:
  - a static policy reapplies the raw user mask.
  - relative and remapped policies follow node positions in the cpuset
    mask.

Ordinary policies cannot use private nodes.

Rebind policies over the cpuset's nodes other than private ones, and
record the remap base the same way, so adding or removing a private node
moves no policy.

Cpusets keep common memory in every effective mask, so a mask with no
node left is a bug. Warn, and keep the whole mask rather than leave the
policy empty.

On systems without a private node, rebinding is unchanged.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/mempolicy.c | 22 +++++++++++++++++++---
 1 file changed, 19 insertions(+), 3 deletions(-)

diff --git a/mm/mempolicy.c b/mm/mempolicy.c
index 0e06273efd80..bc8c07bf540c 100644
--- a/mm/mempolicy.c
+++ b/mm/mempolicy.c
@@ -418,6 +418,18 @@ static int mpol_new_preferred(struct mempolicy *pol, const nodemask_t *nodes)
 	return 0;
 }
 
+/*
+ * Policies are rebound over the cpuset's nodes other than private ones. A node
+ * removed since the remap base was recorded keeps its position.
+ */
+static void mpol_rebindable_mems(nodemask_t *dst, const nodemask_t *nodes)
+{
+	nodes_andnot(*dst, *nodes, node_states[N_MEMORY_PRIVATE]);
+	/* Cpusets keep common memory in every effective mask. */
+	if (WARN_ON_ONCE(nodes_empty(*dst)))
+		*dst = *nodes;
+}
+
 /*
  * mpol_set_nodemask is called after mpol_new() to set up the nodemask, if
  * any, for the new policy.  mpol_new() has already validated the nodes
@@ -459,7 +471,8 @@ static int mpol_set_nodemask(struct mempolicy *pol,
 	if (mpol_store_user_nodemask(pol))
 		pol->w.user_nodemask = *nodes;
 	else
-		pol->w.cpuset_mems_allowed = cpuset_current_mems_allowed;
+		mpol_rebindable_mems(&pol->w.cpuset_mems_allowed,
+				     &cpuset_current_mems_allowed);
 
 	ret = mpol_ops[pol->mode].create(pol, &nsc->mask2);
 	return ret;
@@ -567,13 +580,16 @@ static void mpol_rebind_preferred(struct mempolicy *pol,
  */
 static void mpol_rebind_policy(struct mempolicy *pol, const nodemask_t *newmask)
 {
+	nodemask_t mems;
+
 	if (!pol || pol->mode == MPOL_LOCAL)
 		return;
+	mpol_rebindable_mems(&mems, newmask);
 	if (!mpol_store_user_nodemask(pol) &&
-	    nodes_equal(pol->w.cpuset_mems_allowed, *newmask))
+	    nodes_equal(pol->w.cpuset_mems_allowed, mems))
 		return;
 
-	mpol_ops[pol->mode].rebind(pol, newmask);
+	mpol_ops[pol->mode].rebind(pol, &mems);
 }
 
 /*

-- 
2.56.1


