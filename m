Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.61
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797047703;
	b=QiigkMzjSUpHqC7q6hxzf+ONwDjTpv8Qgog15HXGLv8HwsHU+X0OJ9nBtVNLKdGsvXoz
	 pDOyvShrlGYkmQKRg+YIrzAXpqivSw2kNpn7+JV47HhxOQd96qAfZE7+0KhQUk1F+3MqN
	 qjVeYSrWBijM8Y748PRsZI9+SLO+Rsr3RUrcKCWrlH3JeUyP0qt72hOACgAv5x/puac18
	 UwLZCotNC9ylHDXsABDLsdMol6jJcv8SPH2Q1PXxKCSwcL8z+mZHDa5k1h73WF+7pYYhV
	 V9GZRP8hG/L/lmhfgWT6Y/fnJyGR++34bSYg3/B8A8xW0pq41xeAyOcLaumQdSeHDGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797047703;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/nC4/e/MxCX/0NvEofr/yK0Rm7EhzPpDfRMx1kuUQnc=;
	b=d781/QSwgPp/2rAcSHwQSRQ9aVlfr7C1CnkUbBG5P/GfzUgx+G7bJraKmIYM5ckvWpCO
	 RIyHC6rXUDO337FyiZ+HO9LWmrZ5+ZYTfP+jfulhDnlRggxfVXyaTrVdyebcgUMmjcvTF
	 UX3DQv4H5IuAmT9lHGosB1wClS+SK9w04g8iwQlLxrFFXGTV+DGG9w1PL1NKgBGecrU+6
	 aMy2jOEBeMt4sLtW/N7kV/9l+Nl3Hs7c4TwtrdpCGJVZ1WIxtFwLV+WayRSdtZ1Rgztn+
	 Mnh81QRwWsP0Ixh+ck9/LgpGz22ERDuKoPYnjphv3EZYQEg8C4KFlkCM9qtzUKiDxcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Bgtgk1Ax;
	arc=none smtp.remote-ip=91.218.175.61
Received: from mta0.migadu.com (out-61.mta0.migadu.com [91.218.175.61])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCA6A606A331
	for <cgroups@vger.kernel.org>; Sat, 12 Dec 2026 03:55:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCA6A606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Bgtgk1Ax
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=x7oGI7t3ZsKzTMq+g4KZHgQx8G6BBk7Y/40nVxup+FA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797047699; v=1; x=1797652499;
 b=Bgtgk1AxK/t8RA9JgXEF0vvnS7VVFYqdOHNdtGSefH6f0XXGul/WuXhSfMxgOUy7chUqcXju
 6hetwyCGY6EEjeXlv5de0ZoWOo75+gmvv6kYuk8ZOysvwPcCGBI9y9UrHvDNlc88CcIs25QIIfe
 hQrD0uH2IB8ycwemMEonhohs=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b6f6301949dfe8e7;
	Sat, 12 Dec 2026 03:54:59 +0000
X-Mizu-Trace-ID: b6f6301949dfe8e7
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
Subject: [PATCH v9 03/13] cpuset: introduce partition_update()
Date: Sat, 12 Dec 2026 11:54:25 +0800
Message-Id: <20261212035435.3880502-4-ridong.chen@linux.dev>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261212035435.3880502-1-ridong.chen@linux.dev>
References: <20261212035435.3880502-1-ridong.chen@linux.dev>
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

