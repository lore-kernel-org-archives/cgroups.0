Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797071061;
	b=h7xCh/h7aoG9C44w/f31TtYW3Jxi2NB9yYGs9v6lLyywAUOdAxqGbB8mazd7Vud+iEB6
	 1TBGcy39ITbZTTncPUXXi0dVIeHVDT5bQD89ZjYKNuDytyNV4ZDZSrixNocxbJ9+dEP1u
	 67j20UVSM7KVvQARJTsbM9uOoUnrBdh5ZSZSU5ZzHj8Auk8tCXbn6jJ2JUddxn1nXftFU
	 eISSPUPg8ovMwRaxarHYnGNkxFqEeDo9cHfJ4fOlNqIXcv+KXHykAP+YUztVjnSeUv2dx
	 PXMxBO+JuIlSoXPhXDKnpDXENel5dnu9C9CLS1tmEHv3jhmQ5CTyI5qAqZ5VvBnD9pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797071061;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/nC4/e/MxCX/0NvEofr/yK0Rm7EhzPpDfRMx1kuUQnc=;
	b=Cp5HBpZs7OvabVv+Ny+6QpTtqu174YDhptGsiu2KLUwG0/mTulqT8Yk26OTB3wDF725K
	 nW3QvD9QpaRLkI38YTxVcuBpqPYzSQEABZtfeNhR53EXnbHsgq4bqCE2ql14u6vGRO+ZT
	 efGeXq1ivTB123g+Bc/0JsEFjYMI3BOXHUX7uPqSy69VkNMTFK9GtDiw1N205Ys/VuSR+
	 4ZAiywXmegtBt2uZ96FI4QNW7EPW5BCkGdPovwyUjQSaP0yR2oDG6s7c4p/7uCA+10+ez
	 000HDHj5ZOt7EhtopaMJ5pqLIa0OuX0nlsdZeMHGcOB7IdePDrdXOijrJjBrNk9FCSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Kk+3FmBe;
	arc=none smtp.remote-ip=91.218.175.27
Received: from mta0.migadu.com (out-27.mta0.migadu.com [91.218.175.27])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DFC7606A335
	for <cgroups@vger.kernel.org>; Sat, 12 Dec 2026 10:24:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DFC7606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Kk+3FmBe
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=x7oGI7t3ZsKzTMq+g4KZHgQx8G6BBk7Y/40nVxup+FA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797071058; v=1; x=1797675858;
 b=Kk+3FmBe341wQiPSKkJPu9qUhumyU44L2+jgr7pGtCY0MUAepT6nFznuY5nzARpSVq9RsOEj
 RMc5+SK/UaOYAzhFt5yB+7FDsek4y1Wz/Lxw2FgxpoV4mSDcfA8mOb9l/8PIA0i8bfO3tjfjEaw
 NtYgpEQcArDYXGFc77TVDeQ8=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 41599023a7c9a3df;
	Sat, 12 Dec 2026 10:24:18 +0000
X-Mizu-Trace-ID: 41599023a7c9a3df
X-Migadu-Flow: FLOW_OUT
From: Ridong Chen <ridong.chen@linux.dev>
To: Waiman Long <longman@redhat.com>,
	Tejun Heo <tj@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>
Cc: Ridong Chen <ridong.chen@linux.dev>,
	cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Guopeng Zhang <zhangguopeng@kylinos.cn>,
	Ridong Chen <chenridong@xiaomi.com>
Subject: [PATCH v10 03/14] cpuset: introduce partition_update()
Date: Sat, 12 Dec 2026 18:23:30 +0800
Message-Id: <20261212102341.44275-4-ridong.chen@linux.dev>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261212102341.44275-1-ridong.chen@linux.dev>
References: <20261212102341.44275-1-ridong.chen@linux.dev>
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

From: Ridong Chen <chenridong@xiaomi.com>

Introduce partition_update() to centralize updates to key cpuset structures
during a partition update, including:
1. effective_xcpus
2. exclusive_cpus

Key operations performed:
1. Adding and removing exclusive CPUs via partition_xcpus_add()/del()
2. Synchronizing the effective exclusive CPUs mask
3. Updating the exclusive CPUs mask when modification is required
4. Triggering scheduler domain rebuilds

For a local partition, the CPUs to be added or deleted are restricted to
those in the parent's effective_xcpus, as the parent may have shrunk.
The function returns early if nothing is to be changed, and returns
whether the effective_cpus of the parent is changed, so that the caller
can skip propagating the change to the tasks and the siblings.

The partition root state is unchanged by this function, so no partition
change notification is sent.

Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
Reviewed-by: Guopeng Zhang <zhangguopeng@kylinos.cn>
---
 kernel/cgroup/cpuset.c | 58 ++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 58 insertions(+)

diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
index cee437506e5c..dc4a273d4850 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -1848,6 +1848,64 @@ static void __maybe_unused partition_disable(struct cpuset *cs, int new_prs,
 	notify_partition_change(cs, old_prs);
 }
 
+/**
+ * partition_update - Update an existing partition configuration
+ * @cs: The cpuset to update
+ * @prs: Partition root state (must be positive)
+ * @xcpus: New exclusive CPUs mask for the partition (NULL to keep current)
+ * @excpus: New effective exclusive CPUs mask
+ * @tmp: tmp->addmask and tmp->delmask hold the CPUs to be added and
+ *       deleted, set by the caller
+ *
+ * Updates partition-related fields. The CPUs in tmp->addmask are taken
+ * from the effective_cpus of the parent, or of top_cpuset for a remote
+ * partition, and the CPUs in tmp->delmask are given back to it. If that
+ * parent is top_cpuset, subpartitions_cpus is updated accordingly.
+ *
+ * Return: true if the effective_cpus of the parent is changed
+ */
+static bool __maybe_unused partition_update(struct cpuset *cs, int prs, struct cpumask *xcpus,
+					    struct cpumask *excpus, struct tmpmasks *tmp)
+{
+	bool parent_changed;
+	struct cpuset *parent;
+
+	lockdep_assert_cpuset_lock_held();
+	WARN_ON_ONCE(!cpuset_v2());
+	WARN_ON_ONCE(prs <= 0);
+
+	parent = is_remote_partition(cs) ? NULL : parent_cs(cs);
+
+	/*
+	 * Only CPUs owned by the parent can be taken from or given back to
+	 * it, the parent may have shrunk. A remote partition gets its CPUs
+	 * from top_cpuset which owns all the CPUs.
+	 */
+	if (parent) {
+		cpumask_and(tmp->addmask, tmp->addmask, parent->effective_xcpus);
+		cpumask_and(tmp->delmask, tmp->delmask, parent->effective_xcpus);
+	}
+	parent_changed = !cpumask_empty(tmp->addmask) ||
+			 !cpumask_empty(tmp->delmask);
+	if (!parent_changed && cpumask_equal(cs->effective_xcpus, excpus))
+		return false;
+
+	spin_lock_irq(&callback_lock);
+	partition_xcpus_add(prs, parent, tmp->addmask);
+	partition_xcpus_del(prs, parent, tmp->delmask);
+	/*
+	 * Need to update effective_xcpus and exclusive_cpus now as
+	 * update_sibling_cpumasks() called by the callers afterwards may
+	 * iterate back to the same cs.
+	 */
+	cpumask_copy(cs->effective_xcpus, excpus);
+	if (xcpus)
+		cpumask_copy(cs->exclusive_cpus, xcpus);
+	spin_unlock_irq(&callback_lock);
+	cpuset_force_rebuild();
+	return parent_changed;
+}
+
 /*
  * remote_partition_enable - Enable current cpuset as a remote partition root
  * @cs: the cpuset to update
-- 
2.34.1

