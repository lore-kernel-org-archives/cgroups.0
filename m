Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797614212;
	b=YjitRPSCFw9ek7th0I8rryAV5zHobSRBVNTVjwCN68OLAayyiamPWPo2ndfV6pulx1vK
	 ZGjvIttjqajl+pFS7ouOrymNKkxl2L9wCzK72Fir1NApejxuLOdglMvk0lbAJ4uMcjqxZ
	 9aP1QIlkPbQTHiolp0IU1uMbEsgihPBAczdImmc1QUdKqvDqYRGyW4spbk6qp0t9C1NXC
	 HNL1vUG7gnCqFcrV6WGTlu+YTko6cVejO08vSSxuQDSYIWDSASnIekmOJA+NVjDCPu4sE
	 b4Ps1YMw8dxBacIx3P3JdDD5OcThaXP+In4PIfYERtpHuu8qvbqPe1F5G1cUKocVspQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614212;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=w02ppwRy6O8RG+xpQg4MRLOmI1DObffk0Uz6qjU451A=;
	b=GAzTDjqW0azJgHmMNxkffkaGAGHnOg8wEDBxtFUMRYrqeh+1TOTdRL0lanU9/JiY9KzX
	 AwyDBfEl6eIEelKViJSyocQ455TYkgn7vAsDpD6ttC1dkQrvftNn2VvFKxY0DFImY6maS
	 qfe3V/QgMxAnjBRZ0CQU1jJ+YvAHnHWY6Gy2Dk9vn9GVEbw5BH1Dolu1M8gJZAeJuZROU
	 BM/Rj8j4KmxwVskZE6oF425wXX59L0Lkg2ZZ0KOTA8yFCAluf8wIYDQR6JLhtCLgsI1Yx
	 zN6ggDotbCK4HHX163D4hZ0gfSeW9Q65rf1f5r2S9zZYBZs0ONSuxCr84V8IGQMMSMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=GFB7md9I;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2975606A684;
	Fri, 18 Dec 2026 17:16:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2975606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=GFB7md9I
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797614209;
	bh=w02ppwRy6O8RG+xpQg4MRLOmI1DObffk0Uz6qjU451A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=GFB7md9Id2OplpiBZfIwY08NzmjI8fRu79aaOLF0xn04pIxthkY9m9vKDG93ZQOnm
	 P7KOnqx34qeIzKFVyy2Cpycr7qPNo77yNjVGxLC4hMsRdK+Zic0VstYe7PVfveRncA
	 YR3pSAWY2lg3xwNql6SN/oyyis3/M2lk5sA1qd+vKg3Grd2jO6yf07+xZwluB2RMCg
	 0DIsD2zhNhAxrJJJ2uA8RMIKQ4Gp4BKN5nSyzUd3tSYlVJ+9nWoWfAoj5prhKi4fp0
	 o5FHCC2jXKxwW2Y4MZ4GeWGMWMPhC+dtxZImUcwFoptNP3LAcTzq6b+xKXINdUXgjs
	 2F0+PzZeVlZcQ==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jrZ813nchzjFG;
	Fri, 18 Dec 2026 12:16:49 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: juri.lelli@redhat.com,
	peterz@infradead.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org,
	longman@redhat.com,
	ridong.chen@linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	cgroups@vger.kernel.org
Subject: [RFC PATCH v17 32/51] cgroup/cpuset: Refuse a partition change that moves a deadline task
Date: Fri, 18 Dec 2026 12:16:24 -0500
Message-ID: <ed3189752c1a8b63be0d82499ec16a59b4f4e568.1797611987.git.mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797611986.git.mathieu.desnoyers@efficios.com>
References: <cover.1797611986.git.mathieu.desnoyers@efficios.com>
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

Since commit ee8dde0cd2ce ("cpuset: Add new v2 cpuset.sched.partition
flag"), a partition change moves CPUs between root domains. It can take
a deadline task out of the root domain that counts its bandwidth. For
example, boot with isolcpus=domain,1. A deadline task sleeps on CPU 2
in cpuset B, of CPUs 1 and 2. The housekeeping root domain counts it.
The administrator makes Q, a sibling of B with CPU 2, a partition root.
B keeps only CPU 1, so the task runs in the default root domain. That
root domain did not admit it. It can count more than its capacity, and
its deadline tasks would miss deadlines.

"cgroup/cpuset: Refuse to take a deadline task out of its root domain"
skips valid partition roots. For them, only
commit f82f80426f7a ("sched/deadline: Ensure that updates to exclusive
cpusets don't break AC") checks a write. It was written for an
exclusive cpuset that shrinks. Its tasks stay in its root domain, so it
only tests the room. It also skips isolated partitions.

Fix this by checking a partition change before cpuset applies it.
cpuset already makes a partition root invalid when the tasks of its
parent would have no CPU left (PERR_NOCPUS). The check does the same
for a new or growing partition root. In the example, Q is invalid, and
cpuset.cpus.partition reads "root invalid (Deadline task would leave
its root domain)". In two cases, an invalid partition root would still
move the task. A write to cpuset.cpus or cpuset.cpus.exclusive then
fails with EBUSY:

 - A partition root gives CPUs back to its parent. Invalid, it would
   give them back all the same.
 - The write makes a partition root invalid, and the task is in it or
   below it. The administrator asked for new CPUs, not for the end of
   the partition.

A write to a cpuset above a remote partition gets these checks too. A
write to cpuset.cpus.exclusive of a member can make a remote partition
below it give CPUs back to the top cpuset, or make it invalid. The
check computes the new exclusive CPUs of each cpuset below the one
written, from the top down. So it also checks a partition two or more
levels below that cpuset, not only its children.

By reading, a CPU online that would make an invalid partition root
valid again runs the same check. The partition root can then stay
invalid, with the new reason. Nothing changes with admission control
off.

These cases stay open:

 - A write that splits a root domain moves its tasks with their CPUs.
   The rebuild counts them in the new root domain with no test for
   room, as before. In a test, it counted 125% of its capacity. A test
   for room would refuse partitions that every kernel accepts so far.
   The check skips a member that becomes a partition root with the
   same CPUs: its tasks move to the new root domain in this way.
 - A write of "member" to cpuset.cpus.partition is not checked:
   cpuset always allows it, and it is the way out of a refused change.
   Its tasks then count in the root domain of the parent, with no test
   for room.
 - By reading, a write that makes a partition root invalid does not
   check its siblings. A deadline task of a sibling that gets the CPUs
   back can then run in another root domain.
 - The check estimates the CPUs that a partition gets. By reading, a
   wrong estimate can let a write move a deadline task out of its root
   domain. These writes to a cpuset can do it:
   - a write that makes a root partition give back to its parent the
     CPUs of an isolated child partition;
   - a write to a remote partition that makes it invalid. The estimate
     takes the CPUs of the top cpuset, and ignores the cpusets in
     between.
 - By reading, a valid partition that takes more CPUs from its parent
   at a CPU online, or at an update of its parent, is not checked. A
   deadline task of the parent can then leave its root domain.
 - By reading, one write can make a root partition take CPUs from its
   parent and give it others. cpuset then changes the mask of a
   deadline task of the parent before the rebuild. The root domain of
   the task does not span the CPUs given back yet. So the move can put
   the task on a CPU that isolcpus=domain isolates. Its bandwidth
   follows it there with no test for room.

Four writes that move no deadline task still get a new outcome:

 - An isolated partition root gives housekeeping CPUs back to a parent
   that is not isolated. The write fails with EBUSY if a deadline task
   under the parent would keep only these CPUs. Making the partition
   root a member first works.
 - A write gives partition root P new CPUs, which would make an invalid
   child partition valid. When the child's task runs on these CPUs, the
   write succeeds and the child stays invalid. Two writes reach the
   state asked for: give P the CPUs, then make the child a partition
   root.
 - A write gives a partition root new CPUs that cpuset cannot give it,
   and drops others. cpuset makes the partition root invalid. The check
   still counts the new CPUs as taken from the parent. The write fails
   with EBUSY if a deadline task of the parent would then keep only the
   CPUs dropped.
 - A write to cpuset.cpus.exclusive of a member with an empty
   cpuset.cpus makes a partition below it invalid. That partition then
   gets the CPUs of the parent of the member, which can keep its
   deadline task in its root domain. The check takes these CPUs from
   the empty cpuset.cpus and sees none. The write fails with EBUSY.

13 cases of deadline_bw_test, added later in this series, fail without
this patch and pass with it. Two more fail with an earlier version of
this patch and pass with this one.

A backport needs "cgroup/cpuset: Refuse to take a deadline task out of
its root domain" and the earlier patches it needs. Before v7.4-rc3, it
also needs two cpuset commits:

 - commit e234ed1bb82c ("cpuset: generalize the validate_partition()
   interface");
 - commit 8b89d073a6d9 ("cgroup/cpuset: Do housekeeping check when
   isolated child with root parent may get more xcpus").

Fixes: ee8dde0cd2ce ("cpuset: Add new v2 cpuset.sched.partition flag")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: stable@vger.kernel.org
---
 kernel/cgroup/cpuset-internal.h |   9 +
 kernel/cgroup/cpuset.c          | 547 +++++++++++++++++++++++++++++++-
 2 files changed, 549 insertions(+), 7 deletions(-)

diff --git a/kernel/cgroup/cpuset-internal.h b/kernel/cgroup/cpuset-internal.h
index cb26b0966356..4b8f346b7c07 100644
--- a/kernel/cgroup/cpuset-internal.h
+++ b/kernel/cgroup/cpuset-internal.h
@@ -36,6 +36,7 @@ enum prs_errcode {
 	PERR_ACCESS,
 	PERR_REMOTE,
 	PERR_ISOPARENT,
+	PERR_DLTASK,
 };
 
 /* bits in struct cpuset flags field */
@@ -140,6 +141,14 @@ struct cpuset {
 	 */
 	cpumask_var_t dl_trial_cpus;
 
+	/*
+	 * Scratch mask of the deadline checks of a write: the exclusive CPUs
+	 * that this cpuset would get. dl_tasks_keep_parts_below() sets it
+	 * for the cpuset written from its new exclusive CPUs, and below it
+	 * from that of the parent. Protected by cpuset_mutex.
+	 */
+	cpumask_var_t dl_trial_xcpus;
+
 	/*
 	 * This is old Memory Nodes tasks took on.
 	 *
diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
index d0cea45b19c8..8532ef3ba74e 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -61,6 +61,7 @@ static const char * const perr_strings[] = {
 	[PERR_ACCESS]    = "Enable partition not permitted",
 	[PERR_REMOTE]    = "Have remote partition underneath",
 	[PERR_ISOPARENT] = "Root partition is not allowed with isolated parent",
+	[PERR_DLTASK]    = "Deadline task would leave its root domain",
 };
 
 /*
@@ -645,12 +646,13 @@ struct cpuset *dup_or_alloc_cpuset(struct cpuset *cs)
 	init_llist_node(&trial->attach_node);
 
 	/* Setup cpumask pointer array */
-	cpumask_var_t *pmask[5] = {
+	cpumask_var_t *pmask[6] = {
 		&trial->cpus_allowed,
 		&trial->effective_cpus,
 		&trial->effective_xcpus,
 		&trial->exclusive_cpus,
-		&trial->dl_trial_cpus
+		&trial->dl_trial_cpus,
+		&trial->dl_trial_xcpus
 	};
 
 	if (alloc_cpumasks(pmask, ARRAY_SIZE(pmask))) {
@@ -680,6 +682,7 @@ void free_cpuset(struct cpuset *cs)
 	free_cpumask_var(cs->effective_xcpus);
 	free_cpumask_var(cs->exclusive_cpus);
 	free_cpumask_var(cs->dl_trial_cpus);
+	free_cpumask_var(cs->dl_trial_xcpus);
 	kfree(cs);
 }
 
@@ -1236,6 +1239,147 @@ static struct cpumask *dl_trial_below(struct cpuset *cp)
 				 parent_cs(cp)->dl_trial_cpus);
 }
 
+/*
+ * Scratch masks for dl_tasks_keep_without() and dl_tasks_keep_invalid().
+ * Their callers still need each mask of their struct tmpmasks after the
+ * call. Protected by cpuset_mutex.
+ */
+static cpumask_var_t dl_pending_cpus, dl_leaving_cpus;
+
+/*
+ * Return false if a partition that takes the CPUs of @xcpus makes a
+ * deadline task leave the root domain that counts its bandwidth. See
+ * dl_tasks_keep_root_domain() for how a cpuset can hold CPUs of several
+ * root domains.
+ *
+ * @root is the partition root that gives the CPUs. @part is the cpuset
+ * that takes them. In the same change, @part can give the CPUs of @gives
+ * back to @root. @gives is NULL if it gives none back. @enable is true if
+ * the change makes @part a valid partition root.
+ *
+ * Work out the new CPUs of each cpuset of @root from the top down, as
+ * update_cpumasks_hier() does, down to the next partition roots. If
+ * @enable, do the same for the cpusets of @part, starting from the active
+ * CPUs of @xcpus. If the mask of a cpuset stays the same, skip it and the
+ * cpusets below it: their masks stay the same too. The walks treat an
+ * invalid partition root as a member. If the change makes it valid again,
+ * update_parent_effective_cpumask() checks it then.
+ */
+static bool dl_tasks_keep_without(struct cpuset *root, struct cpuset *part,
+				  const struct cpumask *xcpus,
+				  const struct cpumask *gives, bool enable)
+{
+	struct cpumask *new_cpus, *pending = NULL, *leaving = NULL;
+	struct cgroup_subsys_state *pos_css;
+	struct cpuset *cp;
+	bool keep = true;
+
+	lockdep_assert_cpuset_lock_held();
+	if (!dl_tasks_hold_bw())
+		return true;
+	/*
+	 * Count the CPUs of @root in @pending. After the rebuild of the
+	 * sched domains at the end of the change, they are all in the root
+	 * domain of a task of @root. That rebuild moves CPUs between root
+	 * domains. The CPUs of @root can have changed earlier in the same
+	 * change. The root domain of a task of @root does not span them yet.
+	 *
+	 * This matters for a write that makes @root grow and a child
+	 * partition valid. Without @pending, a deadline task of @root that
+	 * keeps only the new CPUs would keep the child invalid. cpuset would
+	 * not try again after the rebuild.
+	 *
+	 * Only a partition root gets @pending. The rebuild gives the CPUs of
+	 * a root partition to one root domain. It gives those of an isolated
+	 * partition, and of its valid children, to the default root domain.
+	 * The CPUs of the top cpuset that isolcpus="domain" isolates stay in
+	 * the default root domain too: leave them out.
+	 */
+	if (root->partition_root_state == PRS_ROOT ||
+	    root->partition_root_state == PRS_ISOLATED) {
+		pending = dl_pending_cpus;
+		cpumask_copy(pending, root->effective_cpus);
+		/*
+		 * The CPUs that @part gives back join the root domain of
+		 * @root too. If @part is isolated, leave them out of
+		 * @pending: they are in def_root_domain now, and leave it at
+		 * the rebuild. With them in @pending, a task counted in
+		 * def_root_domain would be kept by them.
+		 */
+		if (gives && part->partition_root_state != PRS_ISOLATED) {
+			cpumask_or(pending, pending, gives);
+			cpumask_and(pending, pending, cpu_active_mask);
+		}
+		if (root == &top_cpuset)
+			cpumask_and(pending, pending,
+				    housekeeping_cpumask(HK_TYPE_DOMAIN_BOOT));
+	}
+	/*
+	 * @leaving holds the CPUs that leave the default root domain at the
+	 * rebuild. An isolated @part that gives CPUs back to a parent that is
+	 * not isolated makes them leave. Those that isolcpus="domain" isolates
+	 * stay. A task counted in the default root domain must keep a CPU of
+	 * its new mask that stays there.
+	 */
+	if (gives && part->partition_root_state == PRS_ISOLATED &&
+	    root->partition_root_state != PRS_ISOLATED) {
+		leaving = dl_leaving_cpus;
+		cpumask_and(leaving, gives,
+			    housekeeping_cpumask(HK_TYPE_DOMAIN_BOOT));
+	}
+	rcu_read_lock();
+	cpuset_for_each_descendant_pre(cp, pos_css, root) {
+		if (cp == part || (cp != root && is_partition_valid(cp))) {
+			pos_css = css_rightmost_descendant(pos_css);
+			continue;
+		}
+		if (cp == root) {
+			/* The CPUs that @root has after the change. */
+			new_cpus = root->dl_trial_cpus;
+			cpumask_copy(new_cpus, root->effective_cpus);
+			if (gives) {
+				cpumask_or(new_cpus, new_cpus, gives);
+				cpumask_and(new_cpus, new_cpus, cpu_active_mask);
+			}
+			cpumask_andnot(new_cpus, new_cpus, xcpus);
+		} else {
+			new_cpus = dl_trial_below(cp);
+		}
+		if (cpumask_equal(cp->effective_cpus, new_cpus)) {
+			pos_css = css_rightmost_descendant(pos_css);
+			continue;
+		}
+		keep = dl_tasks_keep_cpus(cp, new_cpus, pending, leaving);
+		if (!keep)
+			break;
+	}
+	if (keep && enable) {
+		cpuset_for_each_descendant_pre(cp, pos_css, part) {
+			if (cp != part && is_partition_valid(cp)) {
+				pos_css = css_rightmost_descendant(pos_css);
+				continue;
+			}
+			if (cp == part) {
+				new_cpus = part->dl_trial_cpus;
+				cpumask_and(new_cpus, xcpus, cpu_active_mask);
+			} else {
+				new_cpus = dl_trial_below(cp);
+			}
+			if (cpumask_equal(cp->effective_cpus, new_cpus)) {
+				pos_css = css_rightmost_descendant(pos_css);
+				continue;
+			}
+			keep = dl_tasks_keep_cpus(cp, new_cpus,
+				root->partition_root_state == PRS_ISOLATED ?
+				pending : NULL, leaving);
+			if (!keep)
+				break;
+		}
+	}
+	rcu_read_unlock();
+	return keep;
+}
+
 /*
  * tasks_nocpu_error - Return true if tasks will have no effective_cpus
  */
@@ -1799,6 +1943,8 @@ static int remote_partition_enable(struct cpuset *cs, int new_prs,
 		return PERR_NOCPUS;
 	if (prstate_housekeeping_conflict(new_prs, PRS_ROOT, tmp->new_cpus, NULL))
 		return PERR_HKEEPING;
+	if (!dl_tasks_keep_without(&top_cpuset, cs, tmp->new_cpus, NULL, true))
+		return PERR_DLTASK;
 
 	spin_lock_irq(&callback_lock);
 	partition_xcpus_add(new_prs, NULL, tmp->new_cpus);
@@ -1901,6 +2047,10 @@ static void remote_cpus_update(struct cpuset *cs, struct cpumask *xcpus,
 		else if (prstate_housekeeping_conflict(prs, PRS_ROOT,
 						       excpus, tmp->delmask))
 			WRITE_ONCE(cs->prs_err, PERR_HKEEPING);
+		else if (!dl_tasks_keep_without(&top_cpuset, cs, tmp->addmask,
+						deleting ? tmp->delmask : NULL,
+						false))
+			WRITE_ONCE(cs->prs_err, PERR_DLTASK);
 		if (cs->prs_err)
 			goto invalidate;
 	}
@@ -2040,6 +2190,9 @@ static int update_parent_effective_cpumask(struct cpuset *cs, int cmd,
 		if (part_error)
 			return part_error;
 
+		if (!dl_tasks_keep_without(parent, cs, tmp->delmask, NULL, true))
+			return PERR_DLTASK;
+
 		/*
 		 * This function will only be called when all the preliminary
 		 * checks have passed. At this point, the following condition
@@ -2127,6 +2280,21 @@ static int update_parent_effective_cpumask(struct cpuset *cs, int cmd,
 			deleting = false;
 			adding = cpumask_and(tmp->addmask,
 					     cs->effective_xcpus, parent->effective_xcpus);
+		} else if (deleting &&
+			   !dl_tasks_keep_without(parent, cs, tmp->delmask,
+						  adding ? tmp->addmask : NULL,
+						  is_partition_invalid(cs))) {
+			/*
+			 * Make the partition invalid, as for PERR_NOCPUS above.
+			 * Only a valid partition holds CPUs of its parent to
+			 * give back.
+			 */
+			part_error = PERR_DLTASK;
+			deleting = false;
+			if (is_partition_valid(cs))
+				adding = cpumask_and(tmp->addmask,
+						     cs->effective_xcpus,
+						     parent->effective_xcpus);
 		}
 	} else {
 		/*
@@ -2208,10 +2376,13 @@ static int update_parent_effective_cpumask(struct cpuset *cs, int cmd,
 				}
 				rcu_read_unlock();
 			}
-			if (exclusive)
-				deleting = !cpumask_empty(tmp->delmask);
-			else
+			if (!exclusive)
 				part_error = PERR_NOTEXCL;
+			else if (!dl_tasks_keep_without(parent, cs, tmp->delmask,
+							NULL, true))
+				part_error = PERR_DLTASK;
+			else
+				deleting = !cpumask_empty(tmp->delmask);
 		}
 	}
 
@@ -2583,7 +2754,10 @@ static void partition_cpus_change(struct cpuset *cs, struct cpuset *trialcs,
  * asks that root domain for room.
  *
  * Valid partition roots and the cpusets below them are not checked here.
- * This includes @cs if it is one.
+ * This includes @cs if it is one. update_cpumask() checks the partition
+ * roots next, with dl_tasks_keep_given_back(), dl_tasks_keep_valid() and
+ * dl_tasks_keep_parts_below(). When a partition root takes CPUs from its
+ * parent, dl_tasks_keep_without() checks the tasks of the parent.
  */
 static bool dl_tasks_keep_root_domain(struct cpuset *cs, struct cpuset *trialcs)
 {
@@ -2629,6 +2803,352 @@ static bool dl_tasks_keep_root_domain(struct cpuset *cs, struct cpuset *trialcs)
 	return keep;
 }
 
+/*
+ * Return false if valid partition root @cs gives CPUs back to its parent,
+ * and a deadline task would then leave its root domain. The caller then
+ * refuses the write to cpuset.cpus or cpuset.cpus.exclusive. Making @cs
+ * invalid would not help: it would give these CPUs back all the same.
+ *
+ * A task can leave its root domain in two ways:
+ *  - The CPUs given back leave the default root domain. An isolated
+ *    partition root gives housekeeping CPUs back to a parent that is not
+ *    isolated. The rebuild takes them out of the default root domain. A
+ *    task under the parent, counted in the default root domain, can then
+ *    be left with no CPU there.
+ *  - The mask of the task shrinks to the CPUs given back. While @cs
+ *    holds them, another cpuset under the parent whose cpuset.cpus lists
+ *    only those CPUs gets all the CPUs of the parent. Once @cs gives them
+ *    back, that cpuset and its tasks get only those CPUs again. So does a
+ *    task whose user affinity holds only those CPUs. With
+ *    isolcpus="domain", those CPUs can be in a root domain other than the
+ *    one that counts the task.
+ *
+ * dl_tasks_keep_without() does the check. It also takes out of the parent
+ * the CPUs that @cs takes in the same write. For a remote partition, the
+ * parent here is the top cpuset.
+ */
+static bool dl_tasks_keep_given_back(struct cpuset *cs, struct cpuset *trialcs,
+				     struct tmpmasks *tmp)
+{
+	struct cpuset *parent = is_remote_partition(cs) ? &top_cpuset : parent_cs(cs);
+
+	if (!is_partition_valid(cs) ||
+	    !cpumask_andnot(tmp->delmask, cs->effective_xcpus, trialcs->effective_xcpus))
+		return true;
+	cpumask_andnot(tmp->addmask, trialcs->effective_xcpus, cs->effective_xcpus);
+	return dl_tasks_keep_without(parent, cs, tmp->addmask, tmp->delmask, false);
+}
+
+/*
+ * Return false if making valid partition root @cs invalid moves a
+ * deadline task out of the root domain that counts its bandwidth. The
+ * task can be in @cs or in a cpuset below it. @cs then gives all its CPUs
+ * back to its parent. Its child partitions become invalid too. @cs and
+ * each cpuset below it get CPUs of the parent. @parent_cpus holds the
+ * effective CPUs of the parent after the change. @cpus holds the
+ * cpuset.cpus of @cs.
+ *
+ * The root domain of a root partition goes away at the rebuild, so each
+ * deadline task that it counts would leave. The CPUs of an isolated
+ * partition join the root domain of its parent, unless that parent is
+ * isolated too, or isolcpus="domain" isolates them. A task counted in the
+ * default root domain must keep a CPU that stays there.
+ */
+static bool dl_tasks_keep_invalid(struct cpuset *cs, const struct cpumask *cpus,
+				  const struct cpumask *parent_cpus)
+{
+	struct cpuset *parent = is_remote_partition(cs) ? &top_cpuset : parent_cs(cs);
+	struct cpumask *new_cpus, *leaving = dl_leaving_cpus;
+	struct cgroup_subsys_state *pos_css;
+	struct cpuset *cp;
+	bool keep = true;
+
+	lockdep_assert_cpuset_lock_held();
+	if (!is_partition_valid(cs) || !dl_tasks_hold_bw())
+		return true;
+	if (cs->partition_root_state != PRS_ISOLATED)
+		cpumask_copy(leaving, cs->effective_xcpus);
+	else if (parent->partition_root_state != PRS_ISOLATED)
+		cpumask_and(leaving, cs->effective_xcpus,
+			    housekeeping_cpumask(HK_TYPE_DOMAIN_BOOT));
+	else
+		leaving = NULL;
+	rcu_read_lock();
+	cpuset_for_each_descendant_pre(cp, pos_css, cs) {
+		if (cp == cs)
+			new_cpus = dl_set_trial_cpus(cs, cpus, parent_cpus);
+		else
+			new_cpus = dl_trial_below(cp);
+		keep = dl_tasks_keep_cpus(cp, new_cpus, NULL, leaving);
+		if (!keep)
+			break;
+	}
+	rcu_read_unlock();
+	return keep;
+}
+
+/*
+ * Return true if remote_cpus_update() makes remote partition @cs invalid
+ * when @cs gets the exclusive CPUs @excpus. Repeat its checks. Set
+ * tmp->addmask to the CPUs that @cs would take from the top cpuset, and
+ * tmp->delmask to those that it would give back.
+ */
+static bool dl_remote_update_invalidates(struct cpuset *cs,
+					 struct cpumask *excpus,
+					 struct tmpmasks *tmp)
+{
+	bool adding, deleting;
+
+	adding = cpumask_andnot(tmp->addmask, excpus, cs->effective_xcpus);
+	deleting = cpumask_andnot(tmp->delmask, cs->effective_xcpus, excpus);
+	if (cpumask_empty(excpus))
+		return true;
+	return adding &&
+	       (!capable(CAP_SYS_ADMIN) ||
+		cpumask_intersects(tmp->addmask, subpartitions_cpus) ||
+		cpumask_subset(top_cpuset.effective_cpus, tmp->addmask) ||
+		prstate_housekeeping_conflict(cs->partition_root_state, PRS_ROOT,
+					      excpus, tmp->delmask) ||
+		!dl_tasks_keep_without(&top_cpuset, cs, tmp->addmask,
+				       deleting ? tmp->delmask : NULL, false));
+}
+
+/*
+ * Return true if the write of @trialcs makes valid partition root @cs
+ * invalid. Repeat the checks of partition_cpus_change(), in its order:
+ *  - those of validate_partition();
+ *  - those of remote_cpus_update() for a remote partition, else those
+ *    of update_parent_effective_cpumask() for partcmd_update.
+ * This overwrites tmp->addmask and tmp->delmask.
+ */
+static bool dl_partition_write_invalidates(struct cpuset *cs, struct cpuset *trialcs,
+					   struct tmpmasks *tmp)
+{
+	struct cpumask *excpus = trialcs->effective_xcpus;
+	struct cpuset *parent = parent_cs(cs);
+	bool adding, deleting;
+
+	cpumask_andnot(tmp->delmask, cs->effective_xcpus, excpus);
+	if (validate_partition(cs, is_remote_partition(cs) ? NULL : parent,
+			       trialcs->partition_root_state, excpus, tmp->delmask))
+		return true;
+	if (is_remote_partition(cs))
+		return dl_remote_update_invalidates(cs, excpus, tmp);
+	cpumask_andnot(tmp->addmask, cs->effective_xcpus, excpus);
+	adding = cpumask_and(tmp->addmask, tmp->addmask, parent->effective_xcpus);
+	cpumask_andnot(tmp->delmask, excpus, cs->effective_xcpus);
+	deleting = cpumask_and(tmp->delmask, tmp->delmask, parent->effective_xcpus);
+	if (tasks_nocpu_error(parent, cs, excpus) &&
+	    (!adding || !cpumask_intersects(tmp->addmask, cpu_active_mask)))
+		return true;
+	return deleting &&
+	       !dl_tasks_keep_without(parent, cs, tmp->delmask,
+				      adding ? tmp->addmask : NULL, false);
+}
+
+/*
+ * Return false if a write of @trialcs to valid partition root @cs makes
+ * @cs invalid, and a deadline task would then leave its root domain. The
+ * caller refuses such a write to cpuset.cpus or cpuset.cpus.exclusive
+ * with EBUSY. The administrator asked for new CPUs, not for the end of
+ * the partition. A write of "member" to cpuset.cpus.partition is not
+ * checked. dl_bw_deactivate() checks a CPU offline.
+ */
+static bool dl_tasks_keep_valid(struct cpuset *cs, struct cpuset *trialcs,
+				struct tmpmasks *tmp)
+{
+	struct cpuset *parent = is_remote_partition(cs) ? &top_cpuset : parent_cs(cs);
+
+	if (!is_partition_valid(cs) || !dl_tasks_hold_bw() ||
+	    !dl_partition_write_invalidates(cs, trialcs, tmp))
+		return true;
+	cpumask_or(tmp->new_cpus, parent->effective_cpus, cs->effective_xcpus);
+	cpumask_and(tmp->new_cpus, tmp->new_cpus, cpu_active_mask);
+	return dl_tasks_keep_invalid(cs, trialcs->cpus_allowed, tmp->new_cpus);
+}
+
+/*
+ * Return true if a write that gives @cs the exclusive CPUs @offer makes
+ * isolated partition @cp, a child of @cs, invalid. This happens with
+ * nohz_full, if @cp would take all the housekeeping CPUs left. It repeats
+ * the PERR_HKEEPING check of update_parent_effective_cpumask(), for an
+ * isolated partition whose CPUs change under a root partition. This
+ * overwrites tmp->addmask and tmp->delmask.
+ */
+static bool dl_part_hk_conflict(struct cpuset *cs, struct cpuset *cp,
+				const struct cpumask *offer, struct tmpmasks *tmp)
+{
+	if (cs->partition_root_state != PRS_ROOT ||
+	    cp->partition_root_state != PRS_ISOLATED)
+		return false;
+	cpumask_and(tmp->delmask, user_xcpus(cp), offer);
+	if (cpumask_equal(tmp->delmask, cp->effective_xcpus))
+		return false;
+	cpumask_andnot(tmp->addmask, cp->effective_xcpus, tmp->delmask);
+	return prstate_housekeeping_conflict(PRS_ISOLATED, PRS_ROOT,
+					     tmp->delmask, tmp->addmask);
+}
+
+/*
+ * Return true if valid partition root @cs has tasks, and its child
+ * partitions would take all the active CPUs of @xcpus. cpuset then makes
+ * them invalid: see compute_partition_effective_cpumask(). This
+ * overwrites tmp->new_cpus and tmp->delmask. The caller holds
+ * rcu_read_lock().
+ */
+static bool dl_children_take_all(struct cpuset *cs, const struct cpumask *xcpus,
+				 struct tmpmasks *tmp)
+{
+	struct cgroup_subsys_state *pos_css;
+	struct cpuset *child;
+
+	if (!partition_is_populated(cs, NULL))
+		return false;
+	cpumask_clear(tmp->delmask);
+	cpuset_for_each_child(child, pos_css, cs) {
+		if (is_partition_valid(child))
+			cpumask_or(tmp->delmask, tmp->delmask, user_xcpus(child));
+	}
+	cpumask_and(tmp->new_cpus, xcpus, cpu_active_mask);
+	return cpumask_subset(tmp->new_cpus, tmp->delmask);
+}
+
+/*
+ * Return false if the write that dl_tasks_keep_parts_below() checks would
+ * make valid partition root @cp invalid, and move a deadline task in or
+ * below @cp out of its root domain. Also return false if @cp is a remote
+ * partition that gives back CPUs, and a deadline task under the top cpuset
+ * would then leave its root domain. @cp is below the cpuset written, @cs.
+ * @cp would get the exclusive CPUs @xcpus, and @cs the CPUs @gets. Set
+ * @invalid if the write makes @cp invalid. This can sleep: the caller
+ * pins @cp.
+ */
+static bool dl_part_below_keeps(struct cpuset *cs, struct cpuset *cp,
+				struct cpumask *xcpus, const struct cpumask *gets,
+				struct tmpmasks *tmp, bool *invalid)
+{
+	struct cpuset *parent = parent_cs(cp);
+
+	if (!cpumask_intersects(xcpus, cpu_active_mask))
+		*invalid = true;
+	else if (is_remote_partition(cp))
+		*invalid = dl_remote_update_invalidates(cp, xcpus, tmp);
+	else
+		*invalid = dl_part_hk_conflict(parent, cp, parent->dl_trial_xcpus,
+					       tmp);
+	if (*invalid) {
+		cpumask_and(tmp->new_cpus, gets, cpu_active_mask);
+		if (parent != cs)
+			cpumask_and(tmp->new_cpus, tmp->new_cpus,
+				    parent->effective_cpus);
+		return dl_tasks_keep_invalid(cp, cp->cpus_allowed, tmp->new_cpus);
+	}
+	/*
+	 * A remote partition that stays valid gives back to the top cpuset
+	 * the CPUs it loses. If it also takes CPUs, the test above checked
+	 * this.
+	 */
+	if (is_remote_partition(cp) && cpumask_empty(tmp->addmask) &&
+	    !cpumask_empty(tmp->delmask))
+		return dl_tasks_keep_without(&top_cpuset, cp, tmp->addmask,
+					     tmp->delmask, false);
+	return true;
+}
+
+/*
+ * Return false if a write of @trialcs to @cs would move a deadline task
+ * out of its root domain. The write does that if it makes a valid
+ * partition root below @cs invalid, and the task is in that partition or
+ * below it. It also does that if a remote partition below @cs keeps some
+ * CPUs and gives the others back to the top cpuset: see
+ * dl_tasks_keep_given_back().
+ *
+ * Work out the new exclusive CPUs of each cpuset below @cs, from the top
+ * down, as compute_excpus() does. @cs offers its new exclusive CPUs, also
+ * when @cs is not a partition root. The remote partitions below such a
+ * cpuset take their CPUs from these. If the exclusive CPUs of a cpuset
+ * stay the same, skip it and the cpusets below it: nothing changes there.
+ *
+ * The write makes these partitions invalid:
+ *  - a partition that has no active CPU left;
+ *  - the child partitions of a valid partition root that has tasks, if
+ *    together they would take all its active CPUs. The walk then clears
+ *    the trial mask of that root, so each of these children has no CPU
+ *    left;
+ *  - an isolated child partition of a root partition, if it would take
+ *    all the housekeeping CPUs left: see dl_part_hk_conflict();
+ *  - a remote partition that remote_cpus_update() makes invalid: see
+ *    dl_remote_update_invalidates().
+ * update_cpumasks_hier() makes such a partition invalid, and it gets CPUs
+ * of its parent: see dl_tasks_keep_invalid().
+ *
+ * Two masks are estimates:
+ *  - the exclusive CPUs that a cpuset then gets. Those of its siblings
+ *    are taken as they are now;
+ *  - the CPUs that an invalid partition then gets from its parent. For a
+ *    child of @cs, these are the active CPUs that @cs then holds. A
+ *    partition root holds its new exclusive CPUs, another cpuset its new
+ *    cpuset.cpus. Further down, they are also within the current
+ *    effective CPUs of the parent.
+ * If an estimate is wrong, the check can refuse a write that keeps the
+ * task in its root domain, or accept one that does not.
+ *
+ * A write that makes @cs itself invalid is checked by
+ * dl_tasks_keep_valid(), with the cpusets below @cs: skip it here.
+ */
+static bool dl_tasks_keep_parts_below(struct cpuset *cs, struct cpuset *trialcs,
+				      struct tmpmasks *tmp)
+{
+	const struct cpumask *gets = is_partition_valid(cs) ?
+				     trialcs->effective_xcpus : trialcs->cpus_allowed;
+	struct cgroup_subsys_state *pos_css;
+	bool keep = true, invalid;
+	struct cpuset *cp;
+
+	if (!dl_tasks_hold_bw() ||
+	    (is_partition_valid(cs) && dl_partition_write_invalidates(cs, trialcs, tmp)))
+		return true;
+	rcu_read_lock();
+	cpuset_for_each_descendant_pre(cp, pos_css, cs) {
+		struct cpuset *parent = parent_cs(cp);
+		struct cpumask *xcpus = cp->dl_trial_xcpus;
+
+		if (cp == cs) {
+			cpumask_copy(xcpus, trialcs->effective_xcpus);
+		} else if (is_partition_valid(cp) ||
+			   !cpumask_empty(cp->exclusive_cpus)) {
+			cpumask_and(xcpus, user_xcpus(cp), parent->dl_trial_xcpus);
+			if (cpumask_empty(cp->exclusive_cpus))
+				rm_siblings_excl_cpus(parent, cp, xcpus);
+		} else {
+			cpumask_clear(xcpus);
+		}
+		if (cpumask_equal(xcpus, cp->effective_xcpus)) {
+			pos_css = css_rightmost_descendant(pos_css);
+			continue;
+		}
+		if (cp != cs && is_partition_valid(cp)) {
+			if (!css_tryget_online(&cp->css))
+				continue;
+			rcu_read_unlock();
+			keep = dl_part_below_keeps(cs, cp, xcpus, gets, tmp, &invalid);
+			rcu_read_lock();
+			/* dl_tasks_keep_invalid() checked the cpusets below. */
+			if (invalid)
+				pos_css = css_rightmost_descendant(pos_css);
+			css_put(&cp->css);
+			if (!keep)
+				break;
+			if (invalid)
+				continue;
+		}
+		if (is_partition_valid(cp) && dl_children_take_all(cp, xcpus, tmp))
+			cpumask_clear(xcpus);
+	}
+	rcu_read_unlock();
+	return keep;
+}
+
 /**
  * update_cpumask - update the cpus_allowed mask of a cpuset and all tasks in it
  * @cs: the cpuset to consider
@@ -2661,7 +3181,10 @@ static int update_cpumask(struct cpuset *cs, struct cpuset *trialcs,
 	if (alloc_tmpmasks(&tmp))
 		return -ENOMEM;
 
-	if (!dl_tasks_keep_root_domain(cs, trialcs)) {
+	if (!dl_tasks_keep_root_domain(cs, trialcs) ||
+	    !dl_tasks_keep_given_back(cs, trialcs, &tmp) ||
+	    !dl_tasks_keep_valid(cs, trialcs, &tmp) ||
+	    !dl_tasks_keep_parts_below(cs, trialcs, &tmp)) {
 		free_tmpmasks(&tmp);
 		return -EBUSY;
 	}
@@ -2740,6 +3263,13 @@ static int update_exclusive_cpumask(struct cpuset *cs, struct cpuset *trialcs,
 		return -ENOMEM;
 
 	trialcs->prs_err = PERR_NONE;
+	if (!dl_tasks_keep_given_back(cs, trialcs, &tmp) ||
+	    !dl_tasks_keep_valid(cs, trialcs, &tmp) ||
+	    !dl_tasks_keep_parts_below(cs, trialcs, &tmp)) {
+		free_tmpmasks(&tmp);
+		return -EBUSY;
+	}
+
 	partition_cpus_change(cs, trialcs, &tmp);
 
 	spin_lock_irq(&callback_lock);
@@ -4115,6 +4645,7 @@ int __init cpuset_init(void)
 	BUG_ON(!alloc_cpumask_var(&top_cpuset.effective_xcpus, GFP_KERNEL));
 	BUG_ON(!alloc_cpumask_var(&top_cpuset.exclusive_cpus, GFP_KERNEL));
 	BUG_ON(!alloc_cpumask_var(&top_cpuset.dl_trial_cpus, GFP_KERNEL));
+	BUG_ON(!alloc_cpumask_var(&top_cpuset.dl_trial_xcpus, GFP_KERNEL));
 	BUG_ON(!zalloc_cpumask_var(&subpartitions_cpus, GFP_KERNEL));
 	BUG_ON(!zalloc_cpumask_var(&isolated_cpus, GFP_KERNEL));
 	BUG_ON(!zalloc_cpumask_var(&isolated_hk_cpus, GFP_KERNEL));
@@ -4131,6 +4662,8 @@ int __init cpuset_init(void)
 
 	BUG_ON(!alloc_cpumask_var(&cpus_attach, GFP_KERNEL));
 	BUG_ON(!zalloc_cpumask_var(&dl_attach_cpus, GFP_KERNEL));
+	BUG_ON(!alloc_cpumask_var(&dl_pending_cpus, GFP_KERNEL));
+	BUG_ON(!alloc_cpumask_var(&dl_leaving_cpus, GFP_KERNEL));
 
 	if (housekeeping_enabled(HK_TYPE_DOMAIN_BOOT))
 		cpumask_andnot(isolated_cpus, cpu_possible_mask,
-- 
2.47.3

