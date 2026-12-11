Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796972782;
	b=VWqVcGDfVBXpp5HZ4jx+vUyWdLGZ1Ag2Oolc0h5Efa+mMMrUVSBqWZb0aonxJdTg50rn
	 QUi12JIXVkGc+iwJsVlhkXHWYhcXD+X/ucYsfZyArpUsf5I3j0SWXNLTmFNxTlMQ4xXrn
	 JXP55nmFrF8bQMrywdk1AkGugTnHcX09XaAq4dsShmjBcQNqShfV//N5I3E7+0LXaOrw7
	 HRgdnvxGwbE5qhNDntHECuCn/3ebR7IGJZlOvnVZwyFbW25X2b2jAtqfel1DylUag6x4m
	 NE2zRKrojmhGA6v15XRFcD3QyvSW/dJ68tivZ622GHbdN8/vb6ojBkk46nGcoXM6oKw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796972782;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7TG1DNKal8lXynZEyQT6bRqy3ZjNk25F8nZd8AycLlk=;
	b=keVCAlRZXvmd82IHwjAAVD9WXhdrcRyYOUeCvKqSVWAiXtXgvIf9ygERDMn3dyvL0rsB
	 TxsozEBZ9ELGzx7ZKnCzMZyNirwec92wfbcVVxXVRse4fagU2AznlSB531/ygVNkI2xVi
	 UA9rCID7i959QPhu1/oIwKwQEP7KaN91jAT01UewLPdte+WOlGFpMbrCsQV+hY6oTqicI
	 q2eJztCHgL4xUnieFbs4YKWwN2AkeXaoyFKbx8OafThg1Epvxpre8DPXzsxjl+YVF5/4y
	 lso3TG+xGQyDlf++uB8Lhfi3usWO8M9CJkhHCvHEAHNRmFfVCnnGjb4R+v0zuJlEN7Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nEUJsNIy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5126F60785E7;
	Fri, 11 Dec 2026 07:06:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nEUJsNIy
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972782;
	b=QW/jziFalGfoJgjolDxpq7MSvk2voF8l+INWDVAz9fMmhlzJJ/TwxC1P1giOKXDMgEDj
	 IfNOJFf+BgMjxTVuPVHlR6eqvoYLtkU2W2bbbsXx9macQ0KHtdUjWaDzB5McxqD9FjKqX
	 JQgg55UiIoebBvRwp26xVIXYRsRKNdh8SJU+Uph8sTLEI+zNaH1VIopbM2OnKPdTvD9QT
	 s4I5EwisxyvEv9ubhhVfn1mls2PhU2MnjMhA4cYT8HBv72EV89AeOg5V3+2BGgv8IumFM
	 judgaCeos3G41mlJTc0iAwhQd/55gfoDZJTgmXhvHdO1RQUNcnG9mSgGVw0gvT5PBlA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972782;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7TG1DNKal8lXynZEyQT6bRqy3ZjNk25F8nZd8AycLlk=;
	b=y4Z85vE79dcYB6DowF88m2sj/Mu+RU7TSJpbZUJybormGInVMqssNw+xO39bKAJlpRf7
	 EO1bJe6nZ53xSlDGY1dFjGfLXi25+Vh4vopq6qL2xrVVSuM9dXPFevUKbhFLHjkh1V5+j
	 uKlFOWyN8bXc8wCDYkZXAwI0K2ZF98R8NirBFO9/0nsXR3sNsPiwX+wrDN5RABuwntdC/
	 8wi7KjU2Hbp8KAVXUePQjAXlg5zpfKocne+4FBcUWtBLIJJ1B1gk8gsUvtakB/MMHWT+S
	 7mtPnetOcUxcerV0yMbgRpr9RceIutCNkqG1hmJ/YLloUXOQsRfGXfFVMViLWPtlpHw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C744F1F0181E;
	Fri, 11 Dec 2026 07:06:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972782;
	bh=7TG1DNKal8lXynZEyQT6bRqy3ZjNk25F8nZd8AycLlk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=nEUJsNIyogquPfEf0D+rWseiTHpjcp2XpK6kwKbdwrfBKGXMkBnNEGR+bXGvYEG5z
	 sOFJJ+o3k5RJjE/bOeHbFRtu/jOY8q2pmu96iSDM+YiX+Cl6x2zKCGv1zA+XlnXaxa
	 uRA1Ru/PFyJTjQmyKAzSf/5i+/GpJOWmafhUhdeCAWraNaOsVRUQIQ99YA48JZH4jw
	 EJmwEZ9TlKm40F2ThTL1fy1eIfRMdE1kPCTu/Jx6ZkYIggEHsA3/NTwvc/Ryzy/yzG
	 lym/XG06vsc+g2NJaJAK0tabZdU+v2REUGDdUppudx98N1cE1uPa3tK/MkBztUMSXl
	 00oEo796gWFsw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3F347526A3;
	Fri, 11 Dec 2026 07:05:32 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:05:39 -0500
Subject: [PATCH v7 53/65] mm/vmscan: allow explicit reclaim of
 N_MEMORY_RECLAIM nodes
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
Message-Id: <20261211-private-numa-nodes-v7-53-1be29f58c80f@gourry.net>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972717; l=2444;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=q68yLL0ngi6K6IrrTtzIupVHLFeHj8J7ldPVaIN521g=;
 b=hy+q07DC4w9r8WXkTzOUMhaFzNJk9Q4B02zsGc0u3fDqbjFKdkBqJ36JekLkoTkW7JGEwSeCi
 6QGz5QECsNLB28xYXso2DbBY0gGFTtJ8aOyOEbai25FtZCM7QWWcDYU
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit

From: "Gregory Price (Meta)" <gourry@gourry.net>

nodeN/reclaim refuses private nodes, and MGLRU's debugfs interface
walks and accepts only common nodes. A private node that opts into
reclaim should be reachable through both.

Use N_MEMORY_RECLAIM instead:
 - walk N_MEMORY_RECLAIM nodes in MGLRU's debugfs interface.
 - reject nodeN/reclaim for nodes with memory but without
   N_MEMORY_RECLAIM. Memoryless nodes keep accepting the request.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/vmscan.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index 857d6a66a5d1..d244e51e4fdd 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -6101,7 +6101,7 @@ static void *lru_gen_seq_start(struct seq_file *m, loff_t *pos)
 	do {
 		int nid;
 
-		for_each_node_state(nid, N_MEMORY_COMMON) {
+		for_each_node_state(nid, N_MEMORY_RECLAIM) {
 			if (!nr_to_skip--)
 				return mem_cgroup_lruvec(memcg, NODE_DATA(nid));
 		}
@@ -6126,13 +6126,13 @@ static void *lru_gen_seq_next(struct seq_file *m, void *v, loff_t *pos)
 
 	++*pos;
 
-	nid = next_node_state(nid, N_MEMORY_COMMON);
+	nid = next_node_state(nid, N_MEMORY_RECLAIM);
 	if (nid == MAX_NUMNODES) {
 		memcg = mem_cgroup_iter(NULL, memcg, NULL);
 		if (!memcg)
 			return NULL;
 
-		nid = first_node_state(N_MEMORY_COMMON);
+		nid = first_node_state(N_MEMORY_RECLAIM);
 	}
 
 	return mem_cgroup_lruvec(memcg, NODE_DATA(nid));
@@ -6204,7 +6204,7 @@ static int lru_gen_seq_show(struct seq_file *m, void *v)
 	DEFINE_MAX_SEQ(lruvec);
 	DEFINE_MIN_SEQ(lruvec);
 
-	if (nid == first_node_state(N_MEMORY_COMMON)) {
+	if (nid == first_node_state(N_MEMORY_RECLAIM)) {
 		const char *path = memcg ? m->private : "";
 
 #ifdef CONFIG_MEMCG
@@ -6307,7 +6307,7 @@ static int run_cmd(char cmd, u64 memcg_id, int nid, unsigned long seq,
 	int err = -EINVAL;
 	struct mem_cgroup *memcg = NULL;
 
-	if (nid < 0 || nid >= MAX_NUMNODES || !node_state(nid, N_MEMORY_COMMON))
+	if (nid < 0 || nid >= MAX_NUMNODES || !node_state(nid, N_MEMORY_RECLAIM))
 		return -EINVAL;
 
 	if (!mem_cgroup_disabled()) {
@@ -8643,7 +8643,7 @@ static ssize_t reclaim_store(struct device *dev,
 {
 	int ret, nid = dev->id;
 
-	if (node_state(nid, N_MEMORY_PRIVATE))
+	if (node_state(nid, N_MEMORY) && !node_state(nid, N_MEMORY_RECLAIM))
 		return -EOPNOTSUPP;
 
 	ret = user_proactive_reclaim((char *)buf, NULL, NODE_DATA(nid));

-- 
2.56.1


