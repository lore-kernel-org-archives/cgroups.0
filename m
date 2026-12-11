Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008632;
	b=Sz8uRya5jEx3zASRwZYeaX1WYri6iAfHkeKhKOPX0H46hLp49qhiSqRe4g9kTEJ0SaZw
	 tfkHTtDJf2vgP8gtR2mmJrForK6e/5E6ole2JO5kN7d5MmPGHYLRhtj+VU4MU0VRxFe8N
	 OVfpincml3Waq0421uygnmLV59Qd7/bi+tcgdrH4kJ/fnVNFtNdcEcxqP8KPwNF/HPAkP
	 Gas0jC27DwxVR/wPnYub/8IwCKqAzPpyQwcbbkK0+zFllCJTxKHOmdtD/IuThMngH5Y/1
	 3e/zpe828XoRLuiwzX0OQlvD/Mx7fAk1MvyUF1aKUI7yyFr6HVWhmCRkBjQ49yEpCxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008632;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XPNlDROTtQVfPKGSD5ch3DeAKYc499mUWMwNjtsKSS8=;
	b=Ghgmb/5QsS6HkVpUPUCqAZ1N3ujtzyMNgaHuAcuJY+vN+0yXhDlHJ12fXoobDZqlNZOR
	 FV0AmI3lEiPNHLRb/CmoWH6W8pyRgH55LI73hPJAMPn8IOwYvx5pShL2FaN+G+bmFIhAS
	 nOaVHOz1Obql9SnoydjfsWPCEhe1pJaQnoA/IwsyFax0Rc0bLh0EDLtCbBvlM6QAj/Wva
	 BLsgwf0J4AZIRL4lXBa1BeaV+Hl+mZEt0nHliy17Bo/8txxoOTKEj58cSZsGgPf6GrJ2O
	 YsesV5bNPFQE2e+AII3wP0iyjbIW5lcstPz+Q7dalJB9dq0XGGMEZ/ZKUAw7+th3eFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=DkfIzyKt;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 290D1606C4DD;
	Fri, 11 Dec 2026 17:03:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 290D1606C4DD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=DkfIzyKt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797008623;
	bh=XPNlDROTtQVfPKGSD5ch3DeAKYc499mUWMwNjtsKSS8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=DkfIzyKtXWL9nQ5UEFP72z9iEaDF1BLNOR6oqrNeU6Cf7/68/DMjo6V/SqdO8eLdv
	 9CdS+y+3njobfp8XeJ2xmZ+kqi/UPYhvR85rb4TDX7pmRuE7d7IFJARveBLxCMUa0D
	 fl0DzLIeWLWFX4Zp7aP2MJJGw90D8ZcbNtgi31ckmNB2Doz9cQpH429wTJMYehKl8C
	 izmMJjNVpAxpbeyb5hnqyGuL+S7zMtWDrX6OTHypzwsHWplJBvBSdJSWQh3w73yYoq
	 7wgB64dUC56EbEBa3lDuAeRTOL3JPCdGH8LinheCB8nWvwfVT3pQ8qz17B4uqWTMHx
	 joIHXro+j+ydA==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jmGB73pVWzdvF;
	Fri, 11 Dec 2026 12:03:43 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: juri.lelli@redhat.com,
	peterz@infradead.org,
	mingo@redhat.com,
	vincent.guittot@linaro.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	tglx@kernel.org,
	anna-maria@linutronix.de,
	frederic@kernel.org,
	will@kernel.org,
	boqun@kernel.org,
	dietmar.eggemann@arm.com,
	rostedt@goodmis.org,
	bsegall@google.com,
	mgorman@suse.de,
	vschneid@redhat.com,
	kprateek.nayak@amd.com,
	luca.abeni@santannapisa.it,
	tommaso.cucinotta@gmail.com,
	mathieu.poirier@linaro.org,
	longman@redhat.com,
	ridong.chen@linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	shuah@kernel.org,
	bigeasy@linutronix.de,
	clrkwllms@kernel.org,
	parri.andrea@gmail.com,
	m.szyprowski@samsung.com,
	kayracizmeci@gmail.com,
	weihengqiuu@gmail.com,
	linux-kernel@vger.kernel.org,
	cgroups@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	oleg@redhat.com,
	brauner@kernel.org
Subject: [PATCH v15 38/58] cgroup/cpuset: Refuse a partition change that moves a deadline task
Date: Fri, 11 Dec 2026 12:03:13 -0500
Message-ID: <3780fc85db5f7de134271a458c5d5cea71c80964.1797008330.git.mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797008330.git.mathieu.desnoyers@efficios.com>
References: <cover.1797008330.git.mathieu.desnoyers@efficios.com>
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

By reading, a CPU online that would make an invalid partition root
valid again runs the same check. The partition root can then stay
invalid, with the new reason. Nothing changes with admission control
off.

These cases stay open:

 - A write that splits a root domain moves its tasks with their CPUs.
   The rebuild counts them in the new root domain with no test for
   room, as before. In a test, it counted 125% of its capacity. A test
   for room would refuse partitions that every kernel accepts so far.
 - A write of "member" to cpuset.cpus.partition is not checked:
   cpuset always allows it, and it is the way out of a refused change.
   Its tasks then count in the root domain of the parent, with no test
   for room.
 - By reading, a write that makes a partition root invalid does not
   check its siblings. A deadline task of a sibling that gets the CPUs
   back can then run in another root domain.
 - The check estimates the CPUs that a partition gets. By reading, a
   wrong estimate can let a write move a deadline task out of its root
   domain. No such write is known.
 - By reading, a valid partition that takes more CPUs from its parent
   at a CPU online, or at an update of its parent, is not checked. A
   deadline task of the parent can then leave its root domain.

Two writes that move no deadline task still get a new outcome:

 - An isolated partition root that gives housekeeping CPUs back to a
   parent that is not isolated gets EBUSY. Making it a member first
   works.
 - A write gives partition root P new CPUs, which would make an invalid
   child partition valid. When the child's task runs on these CPUs, the
   write succeeds and the child stays invalid. Two writes reach the
   state asked for: give P the CPUs, then make the child a partition
   root.

13 cases of deadline_bw_test, added later in this series, fail without
this patch and pass with it.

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
 kernel/cgroup/cpuset-internal.h |   1 +
 kernel/cgroup/cpuset.c          | 431 +++++++++++++++++++++++++++++++-
 2 files changed, 427 insertions(+), 5 deletions(-)

diff --git a/kernel/cgroup/cpuset-internal.h b/kernel/cgroup/cpuset-internal.h
index a83443dfb788..8fe0225704eb 100644
--- a/kernel/cgroup/cpuset-internal.h
+++ b/kernel/cgroup/cpuset-internal.h
@@ -36,6 +36,7 @@ enum prs_errcode {
 	PERR_ACCESS,
 	PERR_REMOTE,
 	PERR_ISOPARENT,
+	PERR_DLTASK,
 };
 
 /* bits in struct cpuset flags field */
diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
index 1a19b39530f2..7cc857717995 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -61,6 +61,7 @@ static const char * const perr_strings[] = {
 	[PERR_ACCESS]    = "Enable partition not permitted",
 	[PERR_REMOTE]    = "Have remote partition underneath",
 	[PERR_ISOPARENT] = "Root partition is not allowed with isolated parent",
+	[PERR_DLTASK]    = "Deadline task would leave its root domain",
 };
 
 /*
@@ -1199,6 +1200,128 @@ static void effective_cpus_below(struct cpuset *cp, struct cpuset *from,
 	}
 }
 
+/*
+ * Scratch masks for dl_tasks_keep_without() and dl_tasks_keep_invalid().
+ * Their callers still need each mask of their struct tmpmasks after the
+ * call. Protected by cpuset_mutex.
+ */
+static cpumask_var_t dl_keep_cpus, dl_pending_cpus, dl_leaving_cpus;
+
+/*
+ * Return false if a partition that takes the CPUs of @xcpus makes a
+ * deadline task leave the root domain that counts its bandwidth. See
+ * dl_tasks_keep_root_domain() for how a cpuset can hold CPUs of several
+ * root domains.
+ *
+ * @root is the partition root that gives the CPUs. @part is the cpuset
+ * that takes them. In the same change, @part can give the CPUs of @gives
+ * back to @root. @gives is NULL if it gives none back.
+ *
+ * Work out the new CPUs of each cpuset of @root from the top down, as
+ * update_cpumasks_hier() does, down to the next partition roots. If
+ * @enable, the change makes @part a valid partition root. Then do the
+ * same for the cpusets of @part, starting from the active CPUs of @xcpus.
+ */
+static bool dl_tasks_keep_without(struct cpuset *root, struct cpuset *part,
+				  const struct cpumask *xcpus,
+				  const struct cpumask *gives, bool enable)
+{
+	struct cpumask *new_cpus = dl_keep_cpus, *pending = NULL, *leaving = NULL;
+	struct cgroup_subsys_state *pos_css;
+	struct cpuset *cp;
+	bool keep = true;
+
+	lockdep_assert_cpuset_lock_held();
+	/*
+	 * The rebuild of the sched domains at the end of the change moves
+	 * CPUs between root domains. The CPUs of @root can have changed
+	 * earlier in the same change. The root domain of a task of @root
+	 * does not span them yet. So count the CPUs of @root in @pending:
+	 * they are all in that root domain after the rebuild. This matters
+	 * for a write that makes @root grow and a child partition valid.
+	 * Without @pending, a deadline task of @root that keeps only the
+	 * new CPUs would keep the child invalid. cpuset would not try
+	 * again after the rebuild.
+	 *
+	 * The rebuild gives the CPUs of a root partition to one root
+	 * domain. It gives those of an isolated partition, and of its valid
+	 * children, to the default root domain. The CPUs of the top cpuset
+	 * that isolcpus="domain" isolates stay in the default root domain
+	 * too: leave them out.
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
+	 * An isolated partition can give CPUs back to a parent that is not
+	 * isolated. The rebuild then takes them out of the default root
+	 * domain, except those that isolcpus="domain" isolates. A task
+	 * counted in the default root domain must keep a CPU of its new
+	 * mask that stays there.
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
+		/* The CPUs that @root has after the change. */
+		cpumask_copy(new_cpus, root->effective_cpus);
+		if (gives) {
+			cpumask_or(new_cpus, new_cpus, gives);
+			cpumask_and(new_cpus, new_cpus, cpu_active_mask);
+		}
+		cpumask_andnot(new_cpus, new_cpus, xcpus);
+		effective_cpus_below(cp, root, new_cpus);
+		if (cpumask_equal(cp->effective_cpus, new_cpus))
+			continue;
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
+			cpumask_and(new_cpus, xcpus, cpu_active_mask);
+			effective_cpus_below(cp, part, new_cpus);
+			if (cpumask_equal(cp->effective_cpus, new_cpus))
+				continue;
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
@@ -1762,6 +1885,8 @@ static int remote_partition_enable(struct cpuset *cs, int new_prs,
 		return PERR_NOCPUS;
 	if (prstate_housekeeping_conflict(new_prs, PRS_ROOT, tmp->new_cpus, NULL))
 		return PERR_HKEEPING;
+	if (!dl_tasks_keep_without(&top_cpuset, cs, tmp->new_cpus, NULL, true))
+		return PERR_DLTASK;
 
 	spin_lock_irq(&callback_lock);
 	partition_xcpus_add(new_prs, NULL, tmp->new_cpus);
@@ -1864,6 +1989,10 @@ static void remote_cpus_update(struct cpuset *cs, struct cpumask *xcpus,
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
@@ -2003,6 +2132,9 @@ static int update_parent_effective_cpumask(struct cpuset *cs, int cmd,
 		if (part_error)
 			return part_error;
 
+		if (!dl_tasks_keep_without(parent, cs, tmp->delmask, NULL, true))
+			return PERR_DLTASK;
+
 		/*
 		 * This function will only be called when all the preliminary
 		 * checks have passed. At this point, the following condition
@@ -2090,6 +2222,21 @@ static int update_parent_effective_cpumask(struct cpuset *cs, int cmd,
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
@@ -2171,10 +2318,13 @@ static int update_parent_effective_cpumask(struct cpuset *cs, int cmd,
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
 
@@ -2561,7 +2711,10 @@ static void trial_effective_cpus(struct cpuset *cp, struct cpuset *cs,
  * asks that root domain for room.
  *
  * Valid partition roots and the cpusets below them are not checked here.
- * This includes @cs if it is one.
+ * This includes @cs if it is one. update_cpumask() checks the partition
+ * roots next, with dl_tasks_keep_given_back(), dl_tasks_keep_valid() and
+ * dl_tasks_keep_parts_below(). When a partition root takes CPUs from its
+ * parent, dl_tasks_keep_without() checks the tasks of the parent.
  */
 static bool dl_tasks_keep_root_domain(struct cpuset *cs, struct cpuset *trialcs,
 				      struct cpumask *new_cpus)
@@ -2594,6 +2747,261 @@ static bool dl_tasks_keep_root_domain(struct cpuset *cs, struct cpuset *trialcs,
 	return keep;
 }
 
+/*
+ * Return false if valid partition root @cs gives CPUs back to its parent,
+ * and a deadline task would then leave its root domain. For a remote
+ * partition, the parent here is the top cpuset. dl_tasks_keep_without()
+ * does the check. It also takes out of the parent the CPUs that @cs takes
+ * in the same write. Making @cs invalid would not help: it would give
+ * these CPUs back all the same. So the caller refuses the write to
+ * cpuset.cpus or cpuset.cpus.exclusive.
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
+	struct cpumask *new_cpus = dl_keep_cpus, *leaving = dl_leaving_cpus;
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
+		/*
+		 * As compute_effective_cpumask() does for a cpuset that is
+		 * not a partition.
+		 */
+		if (!cpumask_and(new_cpus, parent_cpus, cpus) && is_in_v2_mode())
+			cpumask_copy(new_cpus, parent_cpus);
+		effective_cpus_below(cp, cs, new_cpus);
+		keep = dl_tasks_keep_cpus(cp, new_cpus, NULL, leaving);
+		if (!keep)
+			break;
+	}
+	rcu_read_unlock();
+	return keep;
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
+	if (is_remote_partition(cs)) {
+		adding = cpumask_andnot(tmp->addmask, excpus, cs->effective_xcpus);
+		deleting = !cpumask_empty(tmp->delmask);
+		return adding &&
+		       (!capable(CAP_SYS_ADMIN) ||
+			cpumask_intersects(tmp->addmask, subpartitions_cpus) ||
+			cpumask_subset(top_cpuset.effective_cpus, tmp->addmask) ||
+			!dl_tasks_keep_without(&top_cpuset, cs, tmp->addmask,
+					       deleting ? tmp->delmask : NULL, false));
+	}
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
+ * Return false if a write of @trialcs to @cs would move a deadline task
+ * out of its root domain. The write does that if it makes a valid
+ * partition root below @cs invalid, and the task is in that partition or
+ * below it. The write makes these partitions invalid:
+ *  - a partition that has no CPU left;
+ *  - a child partition of @cs, if @cs has tasks and its child partitions
+ *    would take all its CPUs;
+ *  - an isolated child partition of root partition @cs, if it would take
+ *    all the housekeeping CPUs left: see dl_part_hk_conflict().
+ * update_cpumasks_hier() makes such a partition invalid, and it gets CPUs
+ * of its parent: see dl_tasks_keep_invalid().
+ *
+ * The CPUs that @cs offers below are its new exclusive CPUs if it is a
+ * partition root, else its new cpuset.cpus. The CPUs of a partition are
+ * within those of the partitions above it. So a partition keeps a CPU if
+ * it holds one of the CPUs offered. Two masks are estimates:
+ *  - the CPUs that a child partition then gets: the CPUs offered, within
+ *    its user_xcpus();
+ *  - the CPUs that an invalid partition then gets from its parent. For a
+ *    child of @cs, these are the active CPUs offered. Further down, they
+ *    are also within the current effective CPUs of the parent.
+ * If an estimate is wrong, the check can refuse a write that keeps the
+ * task in its root domain, or accept one that does not.
+ */
+static bool dl_tasks_keep_parts_below(struct cpuset *cs, struct cpuset *trialcs,
+				      struct tmpmasks *tmp)
+{
+	const struct cpumask *offer = is_partition_valid(cs) ?
+				      trialcs->effective_xcpus : trialcs->cpus_allowed;
+	struct cgroup_subsys_state *pos_css;
+	bool keep = true, nocpu = false;
+	struct cpuset *cp;
+
+	if (!dl_tasks_hold_bw())
+		return true;
+	/* Would the child partitions of @cs take all its CPUs? */
+	if (is_partition_valid(cs) && partition_is_populated(cs, NULL)) {
+		cpumask_clear(tmp->delmask);
+		rcu_read_lock();
+		cpuset_for_each_child(cp, pos_css, cs) {
+			if (is_partition_valid(cp))
+				cpumask_or(tmp->delmask, tmp->delmask, user_xcpus(cp));
+		}
+		rcu_read_unlock();
+		cpumask_and(tmp->new_cpus, offer, cpu_active_mask);
+		nocpu = cpumask_subset(tmp->new_cpus, tmp->delmask);
+	}
+	rcu_read_lock();
+	cpuset_for_each_descendant_pre(cp, pos_css, cs) {
+		bool gone, child = parent_cs(cp) == cs;
+
+		if (cp == cs || !is_partition_valid(cp))
+			continue;
+		gone = !cpumask_intersects(cp->effective_xcpus, offer);
+		if (!gone && !child)
+			continue;
+		cpumask_and(tmp->new_cpus, offer, cpu_active_mask);
+		if (!child)
+			cpumask_and(tmp->new_cpus, tmp->new_cpus,
+				    parent_cs(cp)->effective_cpus);
+		/*
+		 * dl_tasks_keep_invalid() and dl_part_hk_conflict() can
+		 * sleep: pin @cp.
+		 */
+		if (!css_tryget_online(&cp->css))
+			continue;
+		rcu_read_unlock();
+		if (!gone && !nocpu && !dl_part_hk_conflict(cs, cp, offer, tmp)) {
+			rcu_read_lock();
+			css_put(&cp->css);
+			continue;
+		}
+		keep = dl_tasks_keep_invalid(cp, cp->cpus_allowed, tmp->new_cpus);
+		rcu_read_lock();
+		/* dl_tasks_keep_invalid() checked the cpusets below @cp. */
+		pos_css = css_rightmost_descendant(pos_css);
+		css_put(&cp->css);
+		if (!keep)
+			break;
+	}
+	rcu_read_unlock();
+	return keep;
+}
+
 /**
  * update_cpumask - update the cpus_allowed mask of a cpuset and all tasks in it
  * @cs: the cpuset to consider
@@ -2626,7 +3034,10 @@ static int update_cpumask(struct cpuset *cs, struct cpuset *trialcs,
 	if (alloc_tmpmasks(&tmp))
 		return -ENOMEM;
 
-	if (!dl_tasks_keep_root_domain(cs, trialcs, tmp.new_cpus)) {
+	if (!dl_tasks_keep_root_domain(cs, trialcs, tmp.new_cpus) ||
+	    !dl_tasks_keep_given_back(cs, trialcs, &tmp) ||
+	    !dl_tasks_keep_valid(cs, trialcs, &tmp) ||
+	    !dl_tasks_keep_parts_below(cs, trialcs, &tmp)) {
 		free_tmpmasks(&tmp);
 		return -EBUSY;
 	}
@@ -2705,6 +3116,13 @@ static int update_exclusive_cpumask(struct cpuset *cs, struct cpuset *trialcs,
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
@@ -4089,6 +4507,9 @@ int __init cpuset_init(void)
 
 	BUG_ON(!alloc_cpumask_var(&cpus_attach, GFP_KERNEL));
 	BUG_ON(!zalloc_cpumask_var(&dl_attach_cpus, GFP_KERNEL));
+	BUG_ON(!alloc_cpumask_var(&dl_keep_cpus, GFP_KERNEL));
+	BUG_ON(!alloc_cpumask_var(&dl_pending_cpus, GFP_KERNEL));
+	BUG_ON(!alloc_cpumask_var(&dl_leaving_cpus, GFP_KERNEL));
 
 	if (housekeeping_enabled(HK_TYPE_DOMAIN_BOOT))
 		cpumask_andnot(isolated_cpus, cpu_possible_mask,
-- 
2.47.3

