Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797254724;
	b=nFmV+nplzZFV/eTO2rQkgLNCuER9lmxj21rpYRmoXJal9UU5iFk15dfD1DFS+V1kgJMf
	 U8TUmFuHaDJnVhchwy0bEbueaMVsNs9udNv6QZhBk//m18NjC21lg/lmYbyC+YCjnM7w8
	 7AoQNXqwrdie2d59yI2CYcXhvr9sbDbdJoZnneDz7V6xVO01kDRZcTql07ZPghT0K2Qfv
	 xn+xm+hVy5Ebl+TTxKcqD7u8Je0EsxaJMfKEM+tsrfNpBSm7Bs5KU9yOs+S8QguqMoCmc
	 SpnznwgOqp7eiDKKOx2nSgSmDij8uheO1fVbA4fB2Z1+cEqlNcLNqxo6+Ak3lBrHd8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254724;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CH9YSD0Udfk+bm9LEHs4donO0jtyRLoh024mU5pmrhI=;
	b=uZLPglVcFYilhqX0Ux1NnU7/M+eVDYynoyO2st0+Txvj66OZjnl35nQELh+r1tW4zkRf
	 9BcgPg2TY4cMriD/Z7/rCkKwzf21dD5MzkvV1fHlmH4mMVJVc29Q9SRg/YIKngvejdWgf
	 zEjUwjM/N8Npl0XYcEmOZNW9Z4elvZHxmGt+JkIopKzTnH1vTavxPdv2fA5MXDAvrDxyb
	 9b4M5HdK41vxnpxVBgsGjy8QW5P85FHCmZOd4DuSP5qIb0worcRRYMIqAEv5e7iBaCEFx
	 9Kayx14xLuzj0MPi5yTYHOkz8TmxoEY54syOglyIJdv6fxOF/WtufeL/x6ZFQrKc/Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=gBuwgjxf;
	arc=none smtp.remote-ip=192.134.164.104
Received: from mail3-relais-sop.national.inria.fr (mail3-relais-sop.national.inria.fr [192.134.164.104])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE289606A331;
	Mon, 14 Dec 2026 13:25:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE289606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=gBuwgjxf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=CH9YSD0Udfk+bm9LEHs4donO0jtyRLoh024mU5pmrhI=;
  b=gBuwgjxfsaezk6zcU9+q7rCTjXjpG1P41aiCWLjMkLKnbJuhdxSkEjcx
   Tb5IVM57pMZ7l/uNDV/T5EyqxZFYFs7IklqVrQAwa9SscKTZ0ZrkcEAYd
   E6p3O8VM2lNCbPI64h02SqzWAlh47WP5zKBFMIzmh9tVG7+aTPk55F0lu
   M=;
X-CSE-ConnectionGUID: lVaf+009ToGo1Q/qWdSATg==
X-CSE-MsgGUID: /ag7gCrfQPu3Rc5rLzStIA==
Authentication-Results: mail3-relais-sop.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=keisuke.nishimura@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,100,1794870000"; 
   d="scan'208";a="165617235"
Received: from nr-lil-536.grid5000.fr (HELO gros-106.nancy.grid5000.fr) ([194.254.60.35])
  by mail3-relais-sop.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 14:25:22 +0100
From: Keisuke Nishimura <keisuke.nishimura@inria.fr>
To: Waiman Long <longman@redhat.com>,
	Ridong Chen <ridong.chen@linux.dev>,
	Tejun Heo <tj@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>,
	cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Keisuke Nishimura <keisuke.nishimura@inria.fr>
Subject: [PATCH] cgroup/cpuset: Consider affinity of top cpuset when attaching
Date: Mon, 14 Dec 2026 14:22:13 +0100
Message-Id: <20261214132213.382602-1-keisuke.nishimura@inria.fr>
X-Mailer: git-send-email 2.34.1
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

Tasks attached to top_cpuset can get all possible CPUs, while tasks
attached to other cpusets only get active CPUs. On v2, cpuset_attach()
skips updating the tasks if the source and destination cpusets have the
same effective CPUs and memory nodes. This ignores the difference above
when some possible CPUs are not active. As a result, a task moved from
the root cgroup to a child cpuset keeps inactive CPUs in its affinity.
It may run on them once they become online, even if they have been
assigned to another partition.

Do not skip the task update if top_cpuset is the source or the
destination and not all possible CPUs are active. Enabling the cpuset
controller in the root cgroup moves tasks from top_cpuset to multiple
child cpusets at once, so the task iteration can now be done with
multiple destination cpusets. In this case, use the destination cpuset
of each task and set old_mems_allowed in all of them.

This issue was found with the help of random testing. I used coding
agents to help write this patch.

Fixes: 7fd4da9c1584 ("cgroup/cpuset: Optimize cpuset_attach() on v2")
Signed-off-by: Keisuke Nishimura <keisuke.nishimura@inria.fr>
---
This is based on cgroup/for-next.
---
 kernel/cgroup/cpuset.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
index 2a34edc4ae13..c960072dc54a 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -3414,19 +3414,26 @@ static void cpuset_attach(struct cgroup_taskset *tset)
 	 * and mems. In that case, we can optimize out by skipping the task
 	 * iteration and the destination cpuset list is iterated to set
 	 * old_mems_allowed.
+	 *
+	 * Tasks in top_cpuset get task_cpu_possible_mask() instead of active
+	 * CPUs, so don't skip if top_cpuset is the source or destination (it
+	 * is on an attach list only then) and not all possible CPUs are active.
 	 */
-	if (cpuset_v2() && !attach_ctx.cpus_updated && !attach_ctx.mems_updated) {
+	if (cpuset_v2() && !attach_ctx.cpus_updated && !attach_ctx.mems_updated &&
+	    (!llist_on_list(&top_cpuset.attach_node) ||
+	     cpumask_equal(cpu_possible_mask, cpu_active_mask))) {
 		llist_for_each_entry(cs, dst_cs_head.first, attach_node)
 			cs->old_mems_allowed = attach_ctx.nodemask_to;
 		goto out;
 	}
 
 	cgroup_taskset_for_each(task, css, tset)
-		cpuset_attach_task(cs, task);
+		cpuset_attach_task(css_cs(css), task);
 
 	if (attach_ctx.task_work_queued)
 		schedule_flush_migrate_mm();
-	cs->old_mems_allowed = attach_ctx.nodemask_to;
+	llist_for_each_entry(cs, dst_cs_head.first, attach_node)
+		cs->old_mems_allowed = attach_ctx.nodemask_to;
 out:
 	clear_attach_data(&src_cs_head, false);
 	clear_attach_data(&dst_cs_head, false);
-- 
2.34.1

