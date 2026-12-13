Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797121307;
	b=jXyBmwPeRq9a7nophVlECmIywqE8xnF7Sh4P0R52lool9eqWdi0wIXXWyVRBfGoUsljD
	 ZsW+syiZ7GIHdqEDq5pfDp578zyQ6bRnav0ukDqXZ1cubpOPjEds7VgsWA488PxBAgD57
	 YgH4PlBOBsu2jQDTQPlvIoMBRCd8wRBCOq58h7fcHcgG84IYxUjRI+xIn3MG+GgFQujPy
	 lleBSUGpvP72uPZCDLqA/Yc7wEGI0DA/9BpSenj76oswEOGuPCaIzgZv8Jj3Os1pjt9Bk
	 ZLlSOhnYMqrvJf4zOkdBnQZLaFhAnpuW7GZYBVva5fvF/CU4txKoBhT5QdupPOFfohA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797121307;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MTdepLd/wJ9EsdjmWnVHRFG1Dc+SgwFWFLh9/EKoU2g=;
	b=gMeiXxeQ2dPo5bwqjPQ834TfsBWkveBuNP2NhLbkweNJyY5LdTq0rssBLIMvZ4hmncAJ
	 CKxZ0qotQXtDKnR6lSDYoVJSiljZAiT0CJ4cGwb2AMnOkVFZmLrdnfTdmavoykxdaXD4/
	 7ggAFseDIc6v/SgdNllx7HlcM6SK0X8qxCVs02RP0PGeIzxErGuRbay2wNLg0p8bzH6wF
	 ResZxBGZLxjCUBSBEJvkfd8DcqJh6zxfFIswz0e8YDUi0EC2v/qUpO8JUF/G0N3jKdwdN
	 2irmuONCLQ1CSh+g1Z+TOuwEH+LqmyV7+lY7Pe8JacNg+yNbwl/jbEcOkk4Za97sRLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VlalPJ2j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C224606A330;
	Sun, 13 Dec 2026 00:21:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VlalPJ2j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 146171F01562;
	Sun, 13 Dec 2026 00:21:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797121306;
	bh=MTdepLd/wJ9EsdjmWnVHRFG1Dc+SgwFWFLh9/EKoU2g=;
	h=From:To:Cc:Subject:Date;
	b=VlalPJ2jTnvFtV0nKibWQZQ8m/gl8bOemlcZAqZyEiNHzjCsQr/hptt9Sx8LRrVOf
	 guzKkdU2YSOJZFl/9CMPFs8V0d+Ryvxy8VEoVQPD/PgqIP17ceCGyhPXZFhIxfm9EG
	 AUfdVdV0G90/Bvh0ONNKagYJdWj8kbdQVNamutYaVYl3HWEzlQxsczLpxhgWKNPePq
	 ZsTeWMAiRSXrXgrkjGYxGB+3HVNLJePTdvjOUTw8kAulXpBNlTX01RHaDfM0pWAHlO
	 p03wmhjRfz/oTgcQQVe6Le3mOfATopklYmhpOUpGthYs/ue5ndjWbnxSsx75Kf80fg
	 F/70rSWD0S0mQ==
From: "Barry Song (Xiaomi)" <baohua@kernel.org>
To: akpm@linux-foundation.org,
	kasong@tencent.com,
	david@kernel.org,
	hannes@cmpxchg.org,
	roman.gushchin@linux.dev
Cc: mason@kernel.org,
	qi.zheng@linux.dev,
	shakeel.butt@linux.dev,
	axelrasmussen@google.com,
	yuanchu@google.com,
	weixugc@google.com,
	baoquan.he@linux.dev,
	baolin.wang@linux.alibaba.com,
	liam@infradead.org,
	vbabka@kernel.org,
	rppt@kernel.org,
	mhocko@suse.com,
	muchun.song@linux.dev,
	harry@kernel.org,
	linux-mm@kvack.org,
	cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Barry Song <baohua@kernel.org>
Subject: [PATCH] mm/mglru: reparent without aging the parent memcg
Date: Sun, 13 Dec 2026 08:21:33 +0800
Message-Id: <20261213002133.71858-1-baohua@kernel.org>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Chris Mason <mason@kernel.org>

With MGLRU, steady reclaim from a parent memcg can livelock the
offlining of a child and stall other cgroup operations behind
cgroup_mutex.

Reparenting splices each list of the child onto the same gen of the
parent, so the parent needs MAX_NR_GENS generations.
memcg_reparent_objcgs() runs under cgroup_mutex, ages the parent before
it takes the lru_locks, and starts over if the parent has fewer
generations once they are held. Nothing bounds that, and the aging
itself lets evict_folios() drop empty old generations again:

    memcg_reparent_objcgs()             evict_folios()
    =======================             ==============
    retry:
    max_lru_gen_memcg(parent)
      nr_gens == MAX_NR_GENS
                                        lruvec_lock_irq(parent)
                                        try_to_inc_min_seq()
                                          nr_gens < MAX_NR_GENS
                                        lruvec_unlock_irq(parent)
    reparent_locks()
    recheck_lru_gen_max_memcg(parent)
      fails
    reparent_unlocks()
    goto retry

With commit 9436a736a148 ("mm: mglru: splice all generations when
reparenting a memcg"), all generations are spliced regardless of
min_seq and max_seq. In addition, lruvec_evictable_size() now accounts
for all generations [1].

There is therefore no need to force the parent to have MAX_NR_GENS
generations before reparenting.

Although some reparented folios may initially reside outside the
parent's [min_seq, max_seq] range, they are still accounted for as
evictable pages and will become eligible for reclaim as subsequent
aging advances max_seq.

Remove the forced aging and the associated retry loop.

With the help of ChatGPT, Barry developed a stress test [2] that
creates a three-level memcg hierarchy (a -> b -> c). Each memcg
is populated with both anonymous and file-backed folios and is
subject to a memory limit.

~/reparent # ./reparent 10000
MGLRU memcg reparent stress test
Root: /sys/fs/cgroup/mglru-reparent-76
Loops: 10000
Anon per worker: 8 MB
File per worker: 8 MB
Memory limit per memcg: 10 MB

Iteration 1:
  a: current=10004 KB, swap=23744 KB, anon=832 KB, file=8208 KB
  b: current=9640 KB, swap=15620 KB, anon=764 KB, file=8196 KB
  c: current=9084 KB, swap=7700 KB, anon=492 KB, file=8192 KB
  Reparenting c -> b ...
  Reparenting b -> a ...
  c -> b: 13.608 ms, b -> a: 4.758 ms, a -> root: 4.564 ms
  pgscan_anon:  7059
  pgscan_file:  8431
  pgsteal_anon: 6052
  pgsteal_file: 4475
  Max latency: 13.608 / 4.758 / 4.564 ms
...

The test repeatedly exercises multi-level memcg reparenting under
concurrent reclaim. No issues have been observed after running
many iterations.

[1] https://lore.kernel.org/linux-mm/20261129143759.96221-2-baohua@kernel.org/
[2] https://github.com/21cnbao/mglru_testcases/blob/main/reparent.c

Fixes: f1cf8d2f36dc ("mm: memcontrol: eliminate the problem of dying memory cgroup for LRU folios")
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
Co-developed-by: Barry Song (Xiaomi) <baohua@kernel.org>
Signed-off-by: Barry Song (Xiaomi) <baohua@kernel.org>
---
The patch was originally proposed by Chris and passed on to Kairui
and Barry by David. Barry then reworked the patch based on recent
MGLRU changes in mm-new:
- Drop the requirement for the parent to have MAX_NR_GENS generations
  instead of moving min_seq backwards as in Chris's original patch.
- Update the commit message accordingly.
- Develop a stress test with the help of ChatGPT to exercise
  repeated multi-level memcg reparenting under concurrent reclaim.
  The test creates a three-level memcg hierarchy (a -> b -> c),
  with both anonymous and file-backed folios in each memcg and
  memory limits imposed at all three levels.

 include/linux/mmzone.h | 11 --------
 mm/memcontrol.c        |  9 ------
 mm/vmscan.c            | 62 ------------------------------------------
 3 files changed, 82 deletions(-)

diff --git a/include/linux/mmzone.h b/include/linux/mmzone.h
index 3ce98bb398da..e78a95096e1d 100644
--- a/include/linux/mmzone.h
+++ b/include/linux/mmzone.h
@@ -733,8 +733,6 @@ void lru_gen_init_memcg(struct mem_cgroup *memcg);
 void lru_gen_exit_memcg(struct mem_cgroup *memcg);
 void lru_gen_online_memcg(struct mem_cgroup *memcg);
 void lru_gen_release_memcg(struct mem_cgroup *memcg);
-void max_lru_gen_memcg(struct mem_cgroup *memcg, int nid);
-bool recheck_lru_gen_max_memcg(struct mem_cgroup *memcg, int nid);
 void lru_gen_reparent_memcg(struct mem_cgroup *memcg, struct mem_cgroup *parent, int nid);
 
 #else /* !CONFIG_LRU_GEN */
@@ -769,15 +767,6 @@ static inline void lru_gen_release_memcg(struct mem_cgroup *memcg)
 {
 }
 
-static inline void max_lru_gen_memcg(struct mem_cgroup *memcg, int nid)
-{
-}
-
-static inline bool recheck_lru_gen_max_memcg(struct mem_cgroup *memcg, int nid)
-{
-	return true;
-}
-
 static inline
 void lru_gen_reparent_memcg(struct mem_cgroup *memcg, struct mem_cgroup *parent, int nid)
 {
diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index 3db9a0084198..1b740f7c7b89 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -297,18 +297,9 @@ static void memcg_reparent_objcgs(struct mem_cgroup *memcg)
 	int nid;
 
 	for_each_node(nid) {
-retry:
-		if (lru_gen_enabled())
-			max_lru_gen_memcg(parent, nid);
-
 		reparent_locks(memcg, parent, nid);
 
 		if (lru_gen_enabled()) {
-			if (!recheck_lru_gen_max_memcg(parent, nid)) {
-				reparent_unlocks(memcg, parent, nid);
-				cond_resched();
-				goto retry;
-			}
 			lru_gen_reparent_memcg(memcg, parent, nid);
 		} else {
 			lru_reparent_memcg(memcg, parent, nid);
diff --git a/mm/vmscan.c b/mm/vmscan.c
index 73ec56bdc4eb..41777583a353 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -4862,68 +4862,6 @@ void lru_gen_release_memcg(struct mem_cgroup *memcg)
 	}
 }
 
-bool recheck_lru_gen_max_memcg(struct mem_cgroup *memcg, int nid)
-{
-	struct lruvec *lruvec = mem_cgroup_lruvec(memcg, NODE_DATA(nid));
-	int type;
-
-	for (type = 0; type < ANON_AND_FILE; type++) {
-		if (get_nr_gens(lruvec, type) != MAX_NR_GENS)
-			return false;
-	}
-
-	return true;
-}
-
-static void try_to_inc_max_seq_nowalk(struct mem_cgroup *memcg,
-				      struct lruvec *lruvec)
-{
-	struct lru_gen_mm_list *mm_list = get_mm_list(memcg);
-	struct lru_gen_mm_state *mm_state = get_mm_state(lruvec);
-	int swappiness = mem_cgroup_swappiness(memcg);
-	DEFINE_MAX_SEQ(lruvec);
-	bool success = false;
-
-	/*
-	 * We are not iterating the mm_list here, updating mm_state->seq is just
-	 * to make mm walkers work properly.
-	 */
-	if (mm_state) {
-		spin_lock(&mm_list->lock);
-		VM_WARN_ON_ONCE(mm_state->seq + 1 < max_seq);
-		if (max_seq > mm_state->seq) {
-			mm_state->head = NULL;
-			mm_state->tail = NULL;
-			WRITE_ONCE(mm_state->seq, mm_state->seq + 1);
-			success = true;
-		}
-		spin_unlock(&mm_list->lock);
-	} else {
-		success = true;
-	}
-
-	if (success)
-		inc_max_seq(lruvec, max_seq, swappiness);
-}
-
-/*
- * We need to ensure that the folios of child memcg can be reparented to the
- * same gen of the parent memcg, so the gens of the parent memcg needed be
- * incremented to the MAX_NR_GENS before reparenting.
- */
-void max_lru_gen_memcg(struct mem_cgroup *memcg, int nid)
-{
-	struct lruvec *lruvec = mem_cgroup_lruvec(memcg, NODE_DATA(nid));
-	int type;
-
-	for (type = 0; type < ANON_AND_FILE; type++) {
-		while (get_nr_gens(lruvec, type) < MAX_NR_GENS) {
-			try_to_inc_max_seq_nowalk(memcg, lruvec);
-			cond_resched();
-		}
-	}
-}
-
 /*
  * Compared to traditional LRU, MGLRU faces the following challenges:
  *
-- 
2.39.3 (Apple Git-146)

