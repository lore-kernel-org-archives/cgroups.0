Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797039041;
	b=sEdhihkR7mE7SWRQpzbQJ2y+e/grrzQYOxQHT6qM0HLeCzupBr4ps9Y/itjV2im/ZLfE
	 Ox0qQkVdf3YluGLdE2MCyAYzM9Fw0gZ8tyPB8b1oHWSOXWt8dvcsA99lhhm9fG9apbm+T
	 Py/t99VC16camZbBc7agS4gU4jGTheN+mJWalNskYua7KuLJIQXpvnwiwFSd9mhkrCuCW
	 +VyTYnsyPtdD0ETqFoqiN9GHlrVIdlDcABfnFHt52T1uR1ceAWek1dspLUJpVsvFZ+W54
	 lDx81kogxSrXFI+IL1xEyS+NxM2tO5Mx6qqCCO/33os1LmcN8+/8upqebXkwNjeOhLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797039041;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ImDOmUXHi29scdmtVb9AqPoQXsanU3Cl6hDW2Yt4mXU=;
	b=5Hvus5pId/YM8Bh3lmRJDgYFoDbpORqPNenj4FFdTmL0QMl5hRINHfsotyULGt1XtGBG
	 Bdwv8hW51+S7jt/YoB8kFIjF8Id5c1kJjVxnTJmgo8pV1wUMiwxbxYsyWDgditDwEJbxH
	 +YwcqbRXQsCis+woMLhzWuXAB+LAOrfsGYwO2sTFGEBXXxPyQnveDU5DTZpn0habuuL/d
	 f5IndhM4Vk6qBuRvX9Z4OmtTf+EOJxKvIB3EHFQiwL7xdM8x+9rkF1AWlnmb6gmzFks/N
	 s7E/zdAkOsg6nOBywWCQ31kbHVdjHeQG/Vb3JFKv9bcRcsw9MnZPXhwVhKML7R+imSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z7LJaclp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BFF3606A690;
	Sat, 12 Dec 2026 01:30:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z7LJaclp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9054F1F01801;
	Sat, 12 Dec 2026 01:30:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797039040;
	bh=ImDOmUXHi29scdmtVb9AqPoQXsanU3Cl6hDW2Yt4mXU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Z7LJaclp7v6eFI2VV90XGLXEAfufPJzge2qCgBajcKAN+zkGxwRhIfbcOU3mH5mix
	 IfC8v94wxwJ2t3ivUVwlnf355gIu4RlL7KgfbMpRhYaODE+ih6SIvtSqDCC1WVT+Fn
	 sJow+Idm+LSSdSYWVixon/xT3guJjHVs3/e1+AbOKcbi7PC48A1d5BlvmcjK8Mq2IU
	 35Xhf5aWSB2cTxyfCDoE1xGLREpz2DnDP9G3mEozdAWREYwwvqlbckoEB1PG4gmYUZ
	 YoYC+Gm0N1noK2/miKCcsoyb98Ki/rfYxsQBEGguZxR+hGES0nykp7+v1hsrczimBC
	 xkls+tjbrYFvQ==
From: Tejun Heo <tj@kernel.org>
To: Johannes Weiner <hannes@cmpxchg.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>
Cc: cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	bpf@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	Oleg Nesterov <oleg@redhat.com>,
	Zhan Xusheng <zhanxusheng@xiaomi.com>,
	Tejun Heo <tj@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>
Subject: [PATCH 11/13] mm/memcontrol: Walk processes with css_proc_iter in OOM scans
Date: Fri, 11 Dec 2026 15:30:26 -1000
Message-ID: <20261212013028.2105011-12-tj@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212013028.2105011-1-tj@kernel.org>
References: <20261212013028.2105011-1-tj@kernel.org>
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

mem_cgroup_scan_tasks() walks the leaders in a memcg. A process whose leader
was left behind exiting by a migration is found in the memcg it left and not
in the one its threads are in. An OOM in the new memcg doesn't see it, and
one in the old memcg can pick it.

Walk the processes that belong to the memcg with css_proc_iter, and hand
each one's leader to the callback as before. The memcg an OOM victim's
process belongs to can differ from the victim's own if the victim is an
exited leader, so look up memory.oom.group and report task_memcg through the
process's css.

On cgroup1, the threads of a process can be moved to different memcgs one by
one. The scans found such a process in its leader's memcg and now find it in
the memcg of the thread which was moved last. Neither is right for a process
which is spread over memcgs, and the memory is charged to the memcg of
mm->owner either way.

Signed-off-by: Tejun Heo <tj@kernel.org>
Cc: Oleg Nesterov <oleg@redhat.com>
Cc: Zhan Xusheng <zhanxusheng@xiaomi.com>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Roman Gushchin <roman.gushchin@linux.dev>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Muchun Song <muchun.song@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>
---
 mm/memcontrol.c | 32 ++++++++++++++++++++------------
 1 file changed, 20 insertions(+), 12 deletions(-)

diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index a05d9a8baa1b..f510c8b0b97a 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -1429,13 +1429,13 @@ static void invalidate_reclaim_iterators(struct mem_cgroup *dead_memcg)
 /**
  * mem_cgroup_scan_tasks - iterate over tasks of a memory cgroup hierarchy
  * @memcg: hierarchy root
- * @fn: function to call for each task
+ * @fn: function to call for the leader of each process
  * @arg: argument passed to @fn
  *
- * This function iterates over tasks attached to @memcg or to any of its
- * descendants and calls @fn for each task. If @fn returns a non-zero
- * value, the function breaks the iteration loop. Otherwise, it will iterate
- * over all tasks and return 0.
+ * This function iterates over the processes which belong to @memcg or to any of
+ * its descendants and calls @fn for the leader of each. If @fn returns a
+ * non-zero value, the function breaks the iteration loop. Otherwise, it will
+ * iterate over all processes and return 0.
  *
  * This function must not be called for the root memory cgroup.
  */
@@ -1448,16 +1448,21 @@ void mem_cgroup_scan_tasks(struct mem_cgroup *memcg,
 	BUG_ON(mem_cgroup_is_root(memcg));
 
 	for_each_mem_cgroup_tree(iter, memcg) {
-		struct css_task_iter it;
+		struct css_proc_iter it;
+		struct signal_struct *sig;
 		struct task_struct *task;
 
-		css_task_iter_start(&iter->css, CSS_TASK_ITER_PROCS, &it);
-		while (!ret && (task = css_task_iter_next(&it))) {
-			ret = fn(task, arg);
+		css_proc_iter_start(&iter->css, 0, &it);
+		while (!ret && (sig = css_proc_iter_next(&it))) {
+			task = signal_get_leader(sig);
+			if (task) {
+				ret = fn(task, arg);
+				put_task_struct(task);
+			}
 			/* Avoid potential softlockup warning */
 			cond_resched();
 		}
-		css_task_iter_end(&it);
+		css_proc_iter_end(&it);
 		if (ret) {
 			mem_cgroup_iter_break(memcg, iter);
 			break;
@@ -1842,8 +1847,10 @@ void mem_cgroup_print_oom_context(const struct mem_cgroup *memcg,
 	} else
 		pr_cont(",global_oom");
 	if (p) {
+		struct css_set *cset = signal_css_set(p->signal);
+
 		pr_cont(",task_memcg=");
-		pr_cont_cgroup_path(task_cgroup(p, memory_cgrp_id));
+		pr_cont_cgroup_path(cset->subsys[memory_cgrp_id]->cgroup);
 	}
 	rcu_read_unlock();
 }
@@ -2023,7 +2030,8 @@ struct mem_cgroup *mem_cgroup_get_oom_group(struct task_struct *victim,
 
 	rcu_read_lock();
 
-	memcg = mem_cgroup_from_task(victim);
+	/* @victim's own cgroup is not its process's if it's an exited leader */
+	memcg = mem_cgroup_from_css(signal_css_set(victim->signal)->subsys[memory_cgrp_id]);
 	if (mem_cgroup_is_root(memcg))
 		goto out;
 
-- 
2.56.1

