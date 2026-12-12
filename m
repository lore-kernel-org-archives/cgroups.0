Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797075447;
	b=Kf1ihsFuPeZGfegfb76kpOR7JCYN3Nq4kkk7dS1uFeZQPy2OPPfIYx6OpEQqrpny9lj2
	 UB4lEJqN3EGwUb51lRzFIJlOu0NCssOs+ABc9QadqnJpUvWf6qdg6cjjKWoDdx/32COER
	 QNE8nOZCIh+mUcY4yiJxFkqy98UGxyDg10Hhf3RXldZVj2J2114h5A7wwM8pnIQGyNKcO
	 bGhvcE3wW63WxAppxMUe9n+1plb1NZ6LC9vzP26R3P7FywX3OV9ry++1mg9eUN9b5aDOE
	 I9KWuGyyo2d9MbXrOYZtv4HoxZ5FSfYJcsC0SRPm8Tip+SAy6dY1LsXKJNRkunxnNJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797075447;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=bOwHQUX2Em+ruafxEoywNvWC0ITwz8Rdvfe4mxxcoVg=;
	b=S/tQev9+1b0eZ/aTzUA31PnhGb3AdJUNPPYoSWC3MSvS8sKVGJbWT6c+eq9Q9ddvqKeA
	 x5dr85uOz1WQuPk7HxLD0ZOn+EqADteLYa469CYqYPwZYtms0yPplStIQQLtLapX8SxYB
	 68qGfIMuGd+b2lfitXLGiEzJeW6eo7XDSczyBskKjEkerAJmW2Xruw7MdLILY6/sdqNMB
	 /PNFFzOiOX7NfnTN3SrPWV/uLIxNL12VVbybVE3XrvuKcI5KO5UCrczV3JWT2z2RgNgck
	 VDuPBU5vHUYz1niSLHu4WED7aNarprmX4VKFJTOSgDCmqZwLpDQWAlQ5h2sbQJOLy+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F4jrpAeK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0338606A31A;
	Sat, 12 Dec 2026 11:37:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F4jrpAeK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 306961F00936;
	Sat, 12 Dec 2026 11:37:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797075447;
	bh=bOwHQUX2Em+ruafxEoywNvWC0ITwz8Rdvfe4mxxcoVg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=F4jrpAeK0gsTTmiozSXZZLGPv2/kegpqZkjjPUf9O9zF/0RezTBSBP+4OF9VVlniL
	 DVCsa2wXqF6T3U3TOORV4aOV8rDVNCZy+CZU2nqParvUoDdmAXx7socnliIvdklokw
	 nj7hxk+qOTarybwuW4VagcBAm5bspa27NBry+9YXEgdj9KrT8Y9Gqhk1aD+iOS9ot8
	 0nAI+C3LcvO8n7UmcSjlIIEs9Sz4qHomAWiMzk1nlAZW3jMiYaqlzuRH6JANJGUbP0
	 Y0qGCdFtkhkMgpRNNMyRbw29eu+8kEa4EbNg3TG/B9hPtswiQm97sb8fNgZjIZ37f/
	 XHdsqthYxGEaw==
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
Subject: [PATCH v2 10/13] cgroup: Show the cgroups of the process in /proc/PID/cgroup
Date: Sat, 12 Dec 2026 01:37:26 -1000
Message-ID: <20261212113726.2771882-1-tj@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212013028.2105011-11-tj@kernel.org>
References: <20261212013028.2105011-11-tj@kernel.org>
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

/proc/TID/cgroup of a thread which isn't the leader keeps showing the
cgroups of that thread.

v2: Show the cgroups of the thread for /proc/TID/cgroup of a non-leader.

Signed-off-by: Tejun Heo <tj@kernel.org>
---
 Documentation/admin-guide/cgroup-v2.rst |  4 +++
 fs/proc/base.c                          |  2 +-
 include/linux/cgroup.h                  |  2 ++
 kernel/cgroup/cgroup.c                  | 37 +++++++++++++++++++++----
 4 files changed, 38 insertions(+), 7 deletions(-)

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
index b17fd0dd13dd..2ff432cf4e4a 100644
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
@@ -7267,6 +7269,29 @@ int proc_cgroup_show(struct seq_file *m, struct pid_namespace *ns,
 	return retval;
 }
 
+/*
+ * /proc/PID/cgroup shows the cgroups which the process belongs to, see
+ * signal_css_set(). On the default hierarchy, that is the cgroup whose
+ * "cgroup.procs" lists it. It differs from the leader's own cgroup in a
+ * threaded subtree, where the process is in the thread root, and when the
+ * leader, exiting or already a zombie, was left behind by a migration.
+ *
+ * The file can also be opened with the ID of a thread which isn't the leader,
+ * and then shows the cgroups of that thread.
+ */
+int proc_cgroup_show(struct seq_file *m, struct pid_namespace *ns, struct pid *pid,
+		     struct task_struct *tsk)
+{
+	return __proc_cgroup_show(m, tsk, thread_group_leader(tsk));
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

