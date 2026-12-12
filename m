Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797039039;
	b=Q9te+pLkwIUoeKGRlQK2zeZSaovQPOqYOpAjZNEi7arbOmPAWKojOdTvmnuqAxDW5cN+
	 egRghLt6WYPIjXXyTMD9o9QvllvklzxlfswwfgRohMEq5UJbxXWYsZHKKnP6R1Uc5rnL1
	 dDZEsTishA7ivk2Qb0EcY+/aNVumSgV9gmLNma7XSkaCIb2rwcLPtf7eZjFfVIV9e6guB
	 350VVTbEgYyOr1NFDGkaEIHj+tzMTIVCSz9zULC1Kp1h4MCoO99qc2IlBa5nvIHtZxYa4
	 KxgjvKpXzO5y/fv5dtHu5cRBnxyUDi/zN0fncohswT1gsia/ap+GrLue9ds46tIhdqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797039039;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=e2u/othkU1iyC1pN7OtnMjC6loT+334SedVsFWhc/I8=;
	b=tp1JQhHoWKkmCe2H+DKYZ+jcykh8cNX08z/rGmZBZGYfZ9ZVUOvRSW1MQKELPSQj8PxZ
	 kLT1WuU8pC+CtLABD2Osj21/E+x/BfcWwqFMhshhiAAqpFiq8Pv9+eOvOglGbPXo6prhi
	 E3C0qAARke0HRwPEJc07w81AR/6xWK26ux2PY7h3Kz57FUE2YYKugudNFAe+bGwU581Eo
	 8CPQ3e/Rbj1ReENdnEHBFRDzIMPKUJEOU8/eszHhjupGlXvUV2x7uKILUoku8LYt1al9d
	 +dH5jWdDZEX293+4KhKHV+fvMsQwlJHNsoi1stWLH7O8aQYWj0c+/+FPvaN+9ctkLYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="FJ/Qrc3Y";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D995B60A3814;
	Sat, 12 Dec 2026 01:30:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FJ/Qrc3Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 883C61F01805;
	Sat, 12 Dec 2026 01:30:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797039039;
	bh=e2u/othkU1iyC1pN7OtnMjC6loT+334SedVsFWhc/I8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FJ/Qrc3YM2Vpw3txYVoTrjT2cqvtjcBpsXrnfj4OyWcdELMf+qCrhNbG9Ic6QfkEe
	 6rZCN8DppPtQW4hScg0qPHknljGtCk747oBK3YE+P7kjg6eAsAz4xjRoebduP5zBFX
	 ay0an361kht/WIy2a6m4eIE2lON1q+xWSbl60rUIoCNTDRzG3FIq5Mi+T9dX1m+3cw
	 9qtjVZIwSIvfGrlhhOYAm7+DjunUAgks8jkkFjyTJcnFAHQqvaSmFWD7BP0c7ALTaz
	 DE8jx5T6+f3rKhN3zCXrIMRhTQN/8Y9J/tGihGcQHiouYbyQedZd/C5BquennBDit9
	 ukzKtpmoWL33w==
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
	Tejun Heo <tj@kernel.org>
Subject: [PATCH 10/13] cgroup: Show the cgroups of the process in /proc/PID/cgroup
Date: Fri, 11 Dec 2026 15:30:25 -1000
Message-ID: <20261212013028.2105011-11-tj@kernel.org>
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

/proc/PID/cgroup shows the cgroups of the thread group leader. On the
default hierarchy, that is not always the cgroup which the process is in and
cgroup.procs lists it in.

- When a process is migrated after its leader started exiting, the leader,
  exiting or already a zombie, stays in the old cgroup. cgroup.procs now
  lists the process in the cgroup it was migrated to while /proc/PID/cgroup
  keeps showing the one it left.

- In a threaded subtree, the process is in the thread root while the leader
  can be in any cgroup of the subtree.

Show the cgroups which the process belongs to. /proc/PID/task/TID/cgroup
keeps showing the cgroups of the task, the leader's included. Nothing
changes for a process with a live leader outside of threaded subtrees.
Document it.

The same applies on cgroup1 hierarchies, where it only matters for a process
whose threads were moved to different cgroups one by one.

Signed-off-by: Tejun Heo <tj@kernel.org>
---
 Documentation/admin-guide/cgroup-v2.rst |  4 +++
 fs/proc/base.c                          |  2 +-
 include/linux/cgroup.h                  |  2 ++
 kernel/cgroup/cgroup.c                  | 34 ++++++++++++++++++++-----
 4 files changed, 35 insertions(+), 7 deletions(-)

diff --git a/Documentation/admin-guide/cgroup-v2.rst b/Documentation/admin-guide/cgroup-v2.rst
index 0c4f50e19aed..58d5593329c7 100644
--- a/Documentation/admin-guide/cgroup-v2.rst
+++ b/Documentation/admin-guide/cgroup-v2.rst
@@ -401,6 +401,10 @@ and the writer needs write access to "cgroup.procs" of the threaded
 domain cgroup. Threads can be moved inside a delegated part of a
 threaded subtree through "cgroup.threads".
 
+Likewise, "/proc/$PID/cgroup" shows the threaded domain cgroup for a
+process in a threaded subtree. "/proc/$PID/task/$TID/cgroup" shows the
+cgroup which each of its threads is in.
+
 Only threaded controllers can be enabled in a threaded subtree.  When
 a threaded controller is enabled inside a threaded subtree, it only
 accounts for and controls resource consumptions associated with the
diff --git a/fs/proc/base.c b/fs/proc/base.c
index c9aebee0a338..4eb5c703a667 100644
--- a/fs/proc/base.c
+++ b/fs/proc/base.c
@@ -3705,7 +3705,7 @@ static const struct pid_entry tid_base_stuff[] = {
 	ONE("cpuset",    S_IRUGO, proc_cpuset_show),
 #endif
 #ifdef CONFIG_CGROUPS
-	ONE("cgroup",  S_IRUGO, proc_cgroup_show),
+	ONE("cgroup",  S_IRUGO, proc_task_cgroup_show),
 #endif
 #ifdef CONFIG_PROC_CPU_RESCTRL
 	ONE("cpu_resctrl_groups", S_IRUGO, proc_resctrl_show),
diff --git a/include/linux/cgroup.h b/include/linux/cgroup.h
index 9ee92daf6c9f..e6c15e904bd9 100644
--- a/include/linux/cgroup.h
+++ b/include/linux/cgroup.h
@@ -200,6 +200,8 @@ void cgroup_file_show(struct cgroup_file *cfile, bool show);
 int cgroupstats_build(struct cgroupstats *stats, struct dentry *dentry);
 int proc_cgroup_show(struct seq_file *m, struct pid_namespace *ns,
 		     struct pid *pid, struct task_struct *tsk);
+int proc_task_cgroup_show(struct seq_file *m, struct pid_namespace *ns, struct pid *pid,
+			  struct task_struct *tsk);
 
 void cgroup_fork(struct task_struct *p);
 extern int cgroup_can_fork(struct task_struct *p,
diff --git a/kernel/cgroup/cgroup.c b/kernel/cgroup/cgroup.c
index b17fd0dd13dd..c288d68ae941 100644
--- a/kernel/cgroup/cgroup.c
+++ b/kernel/cgroup/cgroup.c
@@ -7188,16 +7188,16 @@ struct cgroup *cgroup_get_from_id(u64 id)
 EXPORT_SYMBOL_GPL(cgroup_get_from_id);
 
 /*
- * proc_cgroup_show()
- *  - Print task's cgroup paths into seq_file, one line for each hierarchy
- *  - Used for /proc/<pid>/cgroup.
+ * Print the cgroup paths of @tsk into @m, one line for each hierarchy. If
+ * @proc, show the cgroups which the process of @tsk belongs to instead of
+ * @tsk's own.
  */
-int proc_cgroup_show(struct seq_file *m, struct pid_namespace *ns,
-		     struct pid *pid, struct task_struct *tsk)
+static int __proc_cgroup_show(struct seq_file *m, struct task_struct *tsk, bool proc)
 {
 	char *buf;
 	int retval;
 	struct cgroup_root *root;
+	struct css_set *cset;
 
 	retval = -ENOMEM;
 	buf = kmalloc(PATH_MAX, GFP_KERNEL);
@@ -7207,6 +7207,8 @@ int proc_cgroup_show(struct seq_file *m, struct pid_namespace *ns,
 	rcu_read_lock();
 	spin_lock_irq(&css_set_lock);
 
+	cset = proc ? signal_css_set(tsk->signal) : task_css_set(tsk);
+
 	for_each_root(root) {
 		struct cgroup_subsys *ss;
 		struct cgroup *cgrp;
@@ -7215,7 +7217,7 @@ int proc_cgroup_show(struct seq_file *m, struct pid_namespace *ns,
 		if (root == &cgrp_dfl_root && !READ_ONCE(cgrp_dfl_visible))
 			continue;
 
-		cgrp = task_cgroup_from_root(tsk, root);
+		cgrp = cset_cgroup_from_root(cset, root);
 		/* The root has already been unmounted. */
 		if (!cgrp)
 			continue;
@@ -7267,6 +7269,26 @@ int proc_cgroup_show(struct seq_file *m, struct pid_namespace *ns,
 	return retval;
 }
 
+/*
+ * /proc/PID/cgroup shows the cgroups which the process belongs to, see
+ * signal_css_set(). On the default hierarchy, that is the cgroup whose
+ * "cgroup.procs" lists it. It differs from the leader's own cgroup in a
+ * threaded subtree, where the process is in the thread root, and when the
+ * leader, exiting or already a zombie, was left behind by a migration.
+ */
+int proc_cgroup_show(struct seq_file *m, struct pid_namespace *ns, struct pid *pid,
+		     struct task_struct *tsk)
+{
+	return __proc_cgroup_show(m, tsk, true);
+}
+
+/* /proc/PID/task/TID/cgroup shows the cgroups of the task */
+int proc_task_cgroup_show(struct seq_file *m, struct pid_namespace *ns, struct pid *pid,
+			  struct task_struct *tsk)
+{
+	return __proc_cgroup_show(m, tsk, false);
+}
+
 /**
  * cgroup_fork - initialize cgroup related fields during copy_process()
  * @child: pointer to task_struct of forking parent process.
-- 
2.56.1

