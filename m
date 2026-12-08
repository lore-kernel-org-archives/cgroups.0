Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796757938;
	b=I+efaR571uaNUEk1dGmkpl0yB49SiJt5oDiElcNnyBHQHsJ3CYiRamUFdVb+XSNhrTMT
	 Auu+n6JMxM5cOrC+YjVxHZXRFeyFiQXkRsvdkFEyXcP0h47c2kWx3nImtHUdtRNCaDFGA
	 9zKXg2okBsUtP3oE1jo41wFHB7YYr1zbdCHTKbrTWtsRn+yznF0xqfh0pdbSZ06/p/BUk
	 6Wvtuha3kTyRPvgzEt7M3K3GrG0bDzf7nXNUy1e8b7XVhDDYW7QUPICu9ZsZ7o7DymX73
	 rnMx0VvMJoEnkGwAVWg/LkZdQFlyawXht0mPtOi4W0ELgGF+uOAyiWTDkL0jdIluQ9g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796757938;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6hX08rADMW0SNUC7z6SWjpoCz/4F6k02lnqj7lM1nmo=;
	b=vAJtUFHIThtkjnMyTqeYe2BYcqEg2JyV9I98bGdmv86dE04IAJdBI15+96N0yBKUVVOf
	 UpnXH7RH1NTMy3D8RC38Osyh5WXvO/qSPc2bQPg6V2+AaL4VjNQgCKzPutC/Sx8kcbr4z
	 swLMXXwn+bkAO3jwYjBpTh54qIR+pN31G5bDW0eBT3D+DvM3czWUBzyKyVgAf6z1jxgOu
	 TY9BbDNYS1wYP889K+6ofQwAyqPV0zrepgYYGF5eV1HFlGNJEpTqyuAt7YVX3U+gg67HL
	 8dAph2qDUfyDYzOmF/LakhMhMdOhy3/JdueyIYY8CNbyPNEtAunoFio42Y6asj474aw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F1WW6VG2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF173606A32D;
	Tue,  8 Dec 2026 19:25:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F1WW6VG2
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796757937;
	b=ZahYRTBQrpB5+KrOt9RoGYlZrskdMXVZnQ+XK1hgkBDdeWviD1KIabnToVlS1QB10bjD
	 V7FYolsKaq2oRQS0m3Y3ogWm7AUV7nUSdhytj7wx7qg21vGcbOvM/5VUodyQgYehfUxkB
	 i8MH0gGQAvx77Z0sGCjir7bYlqVTgReTFfNZZI065jGCf9JhumQO9LQ/1Z2DeIiQWMTGg
	 /JBQYgfpaVd8pGJRAXXsufNW0q203TTW+xVCXlEHJbOMYBokJeKtSU/mr1kkOAcuNCu/T
	 e+KWN5unmaFqu5MUn24Tywz0+DhJMtDaCBE2AEQFwwQ/+Ut9jP5ZwKKNQ8Ww1pYSIXw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796757937;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6hX08rADMW0SNUC7z6SWjpoCz/4F6k02lnqj7lM1nmo=;
	b=tqN+DJMO6o+GZfAQQYPMzdln8Jo35D+iLFuQkzNEC2wlgmm8ZSuIdBXELQWz5Uvj1juk
	 n7qsT4L33ftAI5OLfdiDZTtvoGfVW+bQmy/4EzfMGhTMUalio4YZWNEMcCkk6yYUhOg/G
	 vwM8NWkOYQ+EjFct5/38Kr2mYJw3a4YKlTuisvsEtlH7ouYRIYYf60eg/ZH3GqkDRsHr/
	 TabE53W5GufJBgzq05mFXGZGRVBz5ESoBbQgKuG0Q/LHBNTuwNNKzZQ61sHzlelguoOUz
	 H0Bn+e8lvrYfGpXyHfqHN3n9zkcS5y97kXQ2NUrTuyLD7x1R0spLt5O1CkbZlOOCpWg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 52A811F00A04;
	Tue,  8 Dec 2026 19:25:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796757937;
	bh=6hX08rADMW0SNUC7z6SWjpoCz/4F6k02lnqj7lM1nmo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=F1WW6VG2yXLRn13CL9+LklDi/Wc05A5w1Rk4BXnRlY0gAQmN2o6gWeAmljMbfC8Sn
	 15GU7TSwvklEc0V5UGd+9ND+VBKFVF4VtGaYbTI8y65/E5a3oMo9rq3FZwAsKeDvvP
	 S5M1F8XlauMRwLvI2jwmVL7p+V0kqtmybkUee7Fuk+1g/sM1XTMAADN+FBWOZ54ysO
	 G7c/MYsFADnO9tSO2/Ij+CE6/LLkLHg8Of6GCXFdwtMB5WkouMgkI7sNBmOmxwSBLC
	 otqgjbaaj9jSHgdw/a8aT1BdXvB1SD0hjf/TPK+46OqAwLqBaJwUtzzSWyWXuDg/WF
	 iaJrsbKhdv95Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D301C514FD;
	Tue,  8 Dec 2026 19:25:35 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Wed, 09 Dec 2026 03:25:19 +0800
Subject: [PATCH RFC 2/9] mm/memcontrol: record the NUMA node of each
 obj_cgroup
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
Message-Id: <20261209-b4-objcg-map-v1-2-a896dc7ca970@tencent.com>
References: <20261209-b4-objcg-map-v1-0-a896dc7ca970@tencent.com>
In-Reply-To: <20261209-b4-objcg-map-v1-0-a896dc7ca970@tencent.com>
To: Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
 Harry Yoo <harry@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
 Matthew Wilcox <willy@infradead.org>, Chris Li <chrisl@kernel.org>, 
 Kairui Song <kasong@tencent.com>, Kemeng Shi <shikemeng@huaweicloud.com>, 
 Nhat Pham <nphamcs@gmail.com>, Baoquan He <baoquan.he@linux.dev>, 
 Barry Song <baohua@kernel.org>, Youngjun Park <youngjun.park@lge.com>, 
 Jan Kara <jack@suse.cz>, David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Wei Xu <weixugc@google.com>, Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: linux-kernel@vger.kernel.org, cgroups@vger.kernel.org, 
 linux-mm@kvack.org, linux-fsdevel@vger.kernel.org, 
 Michal Hocko <mhocko@suse.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796757933; l=2719;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=k7qmOJKpy1GKa55Y/dGGez/BPoF8h6O8ZibuzvPgk90=;
 b=KlCIecOGF7Lj/ZxxxKQ+0zDXbhiduWtk/AnBpwBbVstMa+gQdXU8xjrNajqeHjqAcP+5xHPct
 ZClkgtY1LjqADHJriLCorMQu3fzWoyA6kO5tpocrSQ/PvN7YhFHUXzu
X-Developer-Key: i=kasong@tencent.com; a=ed25519;
 pk=kCdoBuwrYph+KrkJnrr7Sm1pwwhGDdZKcKrqiK8Y1mI=
X-Endpoint-Received: by B4 Relay for kasong@tencent.com/kasong-sign-tencent
 with auth_id=562
X-Original-From: Kairui Song <kasong@tencent.com>
Reply-To: kasong@tencent.com
Content-Transfer-Encoding: 7bit

From: Kairui Song <kasong@tencent.com>

Each obj_cgroup is allocated per (memcg, node), so it can identify both
the memcg and its lruvec directly without a NODE_DATA() lookup.

In preparation for tracking shadow ownership with obj_cgroup instead of
packing memcg and node IDs into shadow entries, store nid alongside
is_root in struct obj_cgroup and add a helper to resolve an objcg straight
to its lruvec.

No behaviour change.

Signed-off-by: Kairui Song <kasong@tencent.com>
---
 include/linux/memcontrol.h | 28 +++++++++++++++++++++++++++-
 mm/memcontrol.c            |  2 ++
 2 files changed, 29 insertions(+), 1 deletion(-)

diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
index 506a8b0174f9..7b5a336f536e 100644
--- a/include/linux/memcontrol.h
+++ b/include/linux/memcontrol.h
@@ -188,11 +188,12 @@ struct obj_cgroup {
 	struct mem_cgroup *memcg;
 	atomic_t nr_charged_bytes;
 	refcount_t private_id_ref;
+	s16 nid;
+	bool is_root;
 	union {
 		struct list_head list; /* protected by objcg_lock */
 		struct rcu_head rcu;
 	};
-	bool is_root;
 };
 
 /*
@@ -410,6 +411,26 @@ static inline struct mem_cgroup *obj_cgroup_memcg(const struct obj_cgroup *objcg
 	return objcg ? READ_ONCE(objcg->memcg) : NULL;
 }
 
+/*
+ * Return the lruvec of @objcg if it is still the active objcg of its memcg
+ * on its node (not reparented to an ancestor after offlining), or NULL.
+ * Caller must hold rcu_read_lock().
+ */
+static inline struct lruvec *obj_cgroup_lruvec(const struct obj_cgroup *objcg)
+{
+	struct mem_cgroup *memcg = obj_cgroup_memcg(objcg);
+	struct mem_cgroup_per_node *pn;
+
+	if (!memcg)
+		return NULL;
+
+	pn = memcg->nodeinfo[objcg->nid];
+	if (rcu_dereference(pn->objcg) != objcg)
+		return NULL;
+
+	return &pn->lruvec;
+}
+
 /*
  * folio_objcg - get the object cgroup associated with a folio.
  * @folio: Pointer to the folio.
@@ -1131,6 +1152,11 @@ static inline bool obj_cgroup_is_root(const struct obj_cgroup *objcg)
 	return true;
 }
 
+static inline struct lruvec *obj_cgroup_lruvec(const struct obj_cgroup *objcg)
+{
+	return NULL;
+}
+
 static inline bool mem_cgroup_disabled(void)
 {
 	return true;
diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index 3d040fea074a..b1fe07513e5e 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -4460,7 +4460,9 @@ static int mem_cgroup_css_online(struct cgroup_subsys_state *css)
 		if (unlikely(mem_cgroup_is_root(memcg)))
 			objcg->is_root = true;
 
+		BUILD_BUG_ON(MAX_NUMNODES > S16_MAX);
 		objcg->memcg = memcg;
+		objcg->nid = nid;
 		rcu_assign_pointer(memcg->nodeinfo[nid]->objcg, objcg);
 		obj_cgroup_get(objcg);
 		memcg->nodeinfo[nid]->orig_objcg = objcg;

-- 
2.56.1


