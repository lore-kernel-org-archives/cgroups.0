Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797071049;
	b=hOCBEEAsfiMvW1OFX6gzL0c6SMDcAmvvcOuMD/6n/qP+Ml1/K7GiMWBKm1aUxh/irNuD
	 8Efa2BFCRgmeDSFm+mN/+yw6r1bvU8OBCMRvDOsH6QUwuzQDvE2xJfXRrHymLxoYGHHBM
	 Nu6UWSR0v8ZwvVQ3VTuxV0CmkdWN+JEg8sFLw3/RyeaA1tWU74n2h8L7blOKaFI7kCwH2
	 rfZ9K9fiRhKqlp/iTu9ctSSITrx9Ib3Dz7ajXePJeJXyjFG8yRBFa3WCpug2Umj3JSjWn
	 dMgyRd2HITvBh5gWv4hd9n2p0bNeGZ7l1XaSLxrCClRmSZkxxANJNdBvp1oUEFG20gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797071049;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UGX6ykLC8akzu+kx58QD9bUnaHEbhsRl3H/3lSd9zNI=;
	b=cEzpTmZIgkzhMXFwiI1AvsmDtApemN5DlzAQAjr/ffnaDZhXGsqzj718oVk+8MP+y1gY
	 XRGupBZCom8eMMqUFcAPAUMhoAyFf42g8tKpldNeVirZLtsvDsfWj0AwKdYvTSakHlkWp
	 kLaDbLwI9RQMAL04/7psQfvcxJOYhSnIp0BCKYUv+PYCx+HZC9MYYlyj/QGgFXNZ1Q2ca
	 WlQGvadJA8VRh4FCPtftL6tFy4mv/p+HbCtuN7JbG0BUUfsKu25bOeicSCVG6rO8kUEFv
	 WmNmTOcAMgjjIu1y3pCGs/gb9oBqjNAFCIQxt6GZMqKubE/DufxH/f8YYKhByOiqeHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=GMDaZB0J;
	arc=none smtp.remote-ip=95.215.58.16
Received: from mta1.migadu.com (out-16.mta1.migadu.com [95.215.58.16])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C970606A327
	for <cgroups@vger.kernel.org>; Sat, 12 Dec 2026 10:24:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C970606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=GMDaZB0J
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=jjpIU2AL4Kaqw9RM/EZW5yLad807Qu7znm6hBb6e3iA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797071047; v=1; x=1797675847;
 b=GMDaZB0Jz/QNRZMIFd/VVsb/grpUGDhjiNMUBFti0O8yWEc3cnf/z0aYNLCGtS1aNz2MxHim
 5A3RXOjpVlT0KRfrYnZp6ayI8YE1WunMuktjelOhttdBwy3Zjmm9xPYcSZTUzk6zjy6TXC3Ivqc
 LQzjEi1MWFvoHNZEFjwwRzpU=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 20673b9a2d639060;
	Sat, 12 Dec 2026 10:24:07 +0000
X-Mizu-Trace-ID: 20673b9a2d639060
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
Subject: [PATCH v10 01/14] cpuset: introduce partition_enable()
Date: Sat, 12 Dec 2026 18:23:28 +0800
Message-Id: <20261212102341.44275-2-ridong.chen@linux.dev>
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

Add partition_enable() to consolidate updates to key cpuset structures
during partition enablement, including:
1. remote_partition
2. effective_xcpus
3. partition_root_state
4. prs_err

Key operations performed:
1. Invokes partition_xcpus_add() to assign exclusive CPUs
2. Maintains remote partition flag
3. Syncs the effective_xcpus mask
4. Updates partition_root_state and prs_err
5. Triggers scheduler domain rebuilds
6. Sends partition change notifications

This helper also handles the transition between root and isolated
states of a valid partition. In that case the cpumasks are unchanged
and only the isolation state of the CPUs in @new_excpus is updated. The
caller passes the CPUs used by the partition itself, as the CPUs of its
valid child partitions keep their own state.

A partition_state_update() helper is added to set partition_root_state
and prs_err, and to reset the partition data when the new state is not
a valid partition.

Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
Reviewed-by: Guopeng Zhang <zhangguopeng@kylinos.cn>
---
 kernel/cgroup/cpuset.c | 56 ++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 56 insertions(+)

diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
index 2a34edc4ae13..55d797d8977b 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -1727,6 +1727,62 @@ static void compute_effective_nodemask(nodemask_t *new_mems,
 		nodes_copy(*new_mems, parent->effective_mems);
 }
 
+static void partition_state_update(struct cpuset *cs, int new_prs,
+				   enum prs_errcode prs_err)
+{
+	lockdep_assert_held(&callback_lock);
+
+	WRITE_ONCE(cs->prs_err, prs_err);
+	cs->partition_root_state = new_prs;
+	if (!is_partition_valid(cs))
+		reset_partition_data(cs);
+}
+
+/**
+ * partition_enable - Transitions a cpuset to a partition root
+ * @cs: The cpuset to enable partition for
+ * @parent: Parent cpuset of @cs, NULL for remote parent
+ * @new_prs: New partition state to set
+ * @new_excpus: New effective exclusive CPUs mask for the partition, or the
+ *              CPUs whose isolation state changes when switching between
+ *              root and isolated
+ *
+ * Transitions a cpuset to a partition root, only for v2.
+ * It also supports the transition between root and isolated partition.
+ */
+static void __maybe_unused partition_enable(struct cpuset *cs, struct cpuset *parent,
+					    int new_prs, struct cpumask *new_excpus)
+{
+	int old_prs = cs->partition_root_state;
+
+	lockdep_assert_cpuset_lock_held();
+	WARN_ON_ONCE(new_prs <= 0);
+	WARN_ON_ONCE(!cpuset_v2());
+
+	if (old_prs == new_prs)
+		return;
+
+	spin_lock_irq(&callback_lock);
+	if (old_prs > 0) {
+		/*
+		 * Switch between root and isolated, cpumasks are unchanged.
+		 * @new_excpus holds the CPUs whose isolation state changes.
+		 */
+		isolated_cpus_update(new_prs, new_excpus);
+	} else {
+		/* enable partition should only add exclusive cpus */
+		partition_xcpus_add(new_prs, parent, new_excpus);
+		/* enable remote partition */
+		if (!parent)
+			cs->remote_partition = true;
+		cpumask_copy(cs->effective_xcpus, new_excpus);
+	}
+	partition_state_update(cs, new_prs, PERR_NONE);
+	spin_unlock_irq(&callback_lock);
+	cpuset_force_rebuild();
+	notify_partition_change(cs, old_prs);
+}
+
 /*
  * remote_partition_enable - Enable current cpuset as a remote partition root
  * @cs: the cpuset to update
-- 
2.34.1

