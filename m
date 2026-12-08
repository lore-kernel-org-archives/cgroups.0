Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.187
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796729401;
	b=rXrFcNYPs87tw3xBobFeA7iKyPF0qi0n3eGx/vw4pdXFCsd44XZ+ckggzN+uFnnhX/ex
	 MEyc6VNNBy89vfUCbgjxq5SWkDf/DdbprGuouaVnnzBAxM/Xh5QpKaPB1w47Bh6QJdKqD
	 0zRjPHsULbuJFTO2ViL57e11u7mmpWoaC3Mh/Xt+oH2PDj3LJMjEmyssgSto1kE3e0jlR
	 0RTWjO4zAhses9/l5S3dm2PntXMLFKudRcmx4TeMox2CQ2k92u4YQhip4XmE+whoWTZqG
	 z0AtA4dpBS+xBN1y+nTluFs+VDlmTHg0wPA7xko3/8XOyfVJKj+3FdmvVCaV9/UpaeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796729401;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Y2jrofP/Od63uA14Cj/8j66EI0j3kwojTjmzYgqwSRg=;
	b=I0L/szaBHXBV86mcZ2vQqPrx6MicaEnhieDikOu26bC2shT25Ao9hu5EK5nZl5WGA1n3
	 7yso2vUicNPsGSeF4d3EzD9tAmbYzc2OxI5l+ZZnrjPe35B680qFp3qYpqk3CvaDGWvUG
	 RdZmAdwnUcBeVZrzp/mtJdzXsrHk0f1gzmOxtqkMCGhy1qiiSmrX+BxpiUnZIM6EVZALM
	 vujHh6yQIsZYVMNB8U47mf6/GG7KeeNsalo1/3WvH+5V9DVuaNivuQvdDYYzH74SpbrZ3
	 XlZGngyINkTI5lORvFerrX7A94xOualCoOri8m0MI+BDQ+a6CVqjwRwrmMqJRGRrEuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=j9snDhVu;
	arc=none smtp.remote-ip=95.215.58.187
Received: from mta1.migadu.com (out-187.mta1.migadu.com [95.215.58.187])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 999F7606A681
	for <cgroups@vger.kernel.org>; Tue,  8 Dec 2026 11:30:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 999F7606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=j9snDhVu
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=WqEPq2QJ+MdxxlLs2B6zlEolFiQM/x0sHrxaRNr/Z0o=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796729398; v=1; x=1797334198;
 b=j9snDhVu4F5PH/I4Gx10ODrpmi5H3jr3Z22Tsu2b2QCH52cXmIZ5f+uHyHnTFO3TRBfrRyUg
 jNPMsRg62UKsI7WYsRj6KtU24qWKaxWHW55RYh71cviRWbfqHvdLgp9JfdXeTbvjn9G83iYSKYh
 yWXqANejve691DRsdZHsBjB0=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e7ffcc7b3a110f06;
	Tue, 08 Dec 2026 11:29:58 +0000
X-Mizu-Trace-ID: e7ffcc7b3a110f06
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
Subject: [PATCH v8 03/14] cpuset: introduce partition_update()
Date: Tue,  8 Dec 2026 19:29:17 +0800
Message-Id: <20261208112928.753766-4-ridong.chen@linux.dev>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208112928.753766-1-ridong.chen@linux.dev>
References: <20261208112928.753766-1-ridong.chen@linux.dev>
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
 kernel/cgroup/cpuset.c | 56 ++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 56 insertions(+)

diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
index c217520c0a90..37b04299a3c3 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -1840,6 +1840,62 @@ static void __maybe_unused partition_disable(struct cpuset *cs, int new_prs,
 	notify_partition_change(cs, old_prs);
 }
 
+/**
+ * partition_update - Update an existing partition configuration
+ * @cs: The cpuset to update
+ * @prs: Partition root state (must be positive)
+ * @xcpus: New exclusive CPUs mask for the partition (NULL to keep current)
+ * @excpus: New effective exclusive CPUs mask
+ * @tmp: Temporary masks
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
+	bool changed;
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
+	changed = !cpumask_empty(tmp->addmask) || !cpumask_empty(tmp->delmask);
+	if (!changed && cpumask_equal(cs->effective_xcpus, excpus))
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
+	return changed;
+}
+
 /*
  * remote_partition_enable - Enable current cpuset as a remote partition root
  * @cs: the cpuset to update
-- 
2.34.1

