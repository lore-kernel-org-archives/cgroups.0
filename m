Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796729397;
	b=VXTl58NnGx21mvyj/pO3Dx7VIG60polZjBc1+YrasV/YQeRbQA4+UeLaz6KsmELmLNBv
	 dWDI+GhMOY8smINA5r2ag01+lja87X3Hps3U6ZI+EkJAlDvUL0NrS1Ly2imUD8uIbvbTA
	 n80eGyl72Pgh2DTV4zuoWCD2i+AyIaYBMqnAQSDq18rxp62m081ZGuOx9pSRsWcCqwJU2
	 3q2M2+v4MWbQwK7hD5HbXOhoSgppTxjhH/zkmfER7lzXcQPE9DaHr7q4LOR4qriBj4wkI
	 HWtg9Ny0BLZe92hfLBC1urQdb8GYnD5XiIdF4Xeo2oUrAmnkCJNa7vzaBqdnlc+h+7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796729397;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TR28xI17B+afelrU/0FPijzo5WM7IG33+z1Fe6s5g90=;
	b=HcRRV2IiI5TCphTYJFMvnjrqDrq4H7iTmMKcFQySGZYnXi4PHP47TgNn/Bp5L5vc4nBV
	 R+ER0wq0S0avELVFHeKkhr0+4qghPj3RvZPpxfo/mE5b1eUmt54WaxlfJqueS0AvJTzcr
	 HMVdeCAxu6BkUKQ+q2JvXE/8ljg+JRzzzQEpEy1aK2gvkarzXvN5Y8cfRQWIf9BgLGMPL
	 VeQ6ZzWOOuxIa2ZlWqGRI8l99uM/eeoZ0q4zvMJ1GszKiqc10eN8O0uqUIUu/UTnJskzu
	 l0BbyYoB8O0+Es6IUbcFHkYBwu7avpaTwSYxVaJhQCXx1xzZ8oCGKoQ3J9vhvRZfk0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=UqVedTVW;
	arc=none smtp.remote-ip=95.215.58.182
Received: from mta1.migadu.com (out-182.mta1.migadu.com [95.215.58.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31D9F606A338
	for <cgroups@vger.kernel.org>; Tue,  8 Dec 2026 11:29:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31D9F606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=UqVedTVW
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=e0d27PK/VNtAHWnTq5MvwiGIBEJE9DkW/uELETPdsWs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796729395; v=1; x=1797334195;
 b=UqVedTVWgUuClTPtaQm/ulq12RdfYhzUaklgghV5d55+9gNq2hbBSHOr4Zgwsqknw0IMtlGD
 /V02y+d5CI/Nb5aI1Elsu3ffhNEVnkdC1c5gR0KCp7Vvt3Xr0Qsp7TIZ7v4LO6sJWj2SYJfegpU
 3vJwoEFIIFJBBld9O//tdkwg=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id df90823f7e07acce;
	Tue, 08 Dec 2026 11:29:55 +0000
X-Mizu-Trace-ID: df90823f7e07acce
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
Subject: [PATCH v8 02/14] cpuset: introduce partition_disable()
Date: Tue,  8 Dec 2026 19:29:16 +0800
Message-Id: <20261208112928.753766-3-ridong.chen@linux.dev>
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

Add partition_disable() to consolidate updates to key cpuset structures
during partition disablement, including:
1. remote_partition
2. effective_xcpus
3. partition_root_state
4. prs_err

Key operations performed:
1. Cleaning up remote_partition
2. Removing exclusive CPUs via partition_xcpus_del()
3. Recomputing effective exclusive CPUs mask
4. Updating partition state and error status
5. Triggering scheduler domain rebuilds for a valid partition
6. Sending partition change notifications
7. Propagating the change of the parent's effective_cpus

Only the CPUs actually granted by the parent are given back, as the
parent may have shrunk. An invalid partition, or a partition under an
invalid parent, has already given back its exclusive CPUs, so there is
nothing to delete. A remote partition gets its CPUs from top_cpuset,
which owns all the CPUs.

effective_xcpus is only recomputed when exclusive_cpus is set. With an
empty exclusive_cpus, it is cleared by reset_partition_data() right
after, so the sibling scan in compute_excpus() would be wasted work
under callback_lock.

The parent is derived from @cs, top_cpuset for a remote partition.
When CPUs are given back, the change of the parent's effective_cpus is
propagated to the tasks of the parent and to its other children. A
member or an invalid partition only has its state updated, so that all
the callers can call partition_disable() directly.

The walk from top_cpuset may reach a remote partition being disabled
and reset its prs_err, so prs_err is set again after the propagation,
and the change is notified at the end with the final state.

Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
---
 kernel/cgroup/cpuset.c | 65 ++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 65 insertions(+)

diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
index 503a8fdb32f5..c217520c0a90 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -1775,6 +1775,71 @@ static void __maybe_unused partition_enable(struct cpuset *cs, struct cpuset *pa
 	notify_partition_change(cs, old_prs);
 }
 
+/**
+ * partition_disable - Disable partition root state for a cpuset
+ * @cs: The cpuset to disable partition for
+ * @new_prs: New partition root state (should be non-positive)
+ * @prs_err: Error code to set if disabling due to validation failure
+ * @tmp: Temporary masks
+ *
+ * A valid partition gives its CPUs back to its parent (top_cpuset for a
+ * remote partition), and the change is propagated down the hierarchy.
+ */
+static void __maybe_unused partition_disable(struct cpuset *cs, int new_prs,
+					     enum prs_errcode prs_err,
+					     struct tmpmasks *tmp)
+{
+	struct cpuset *parent = is_remote_partition(cs) ? NULL : parent_cs(cs);
+	int old_prs = cs->partition_root_state;
+	bool changed = false;
+
+	lockdep_assert_cpuset_lock_held();
+	WARN_ON_ONCE(new_prs > 0);
+	WARN_ON_ONCE(!cpuset_v2());
+	/*
+	 * When a CPU is offlined, top_cpuset may end up with no available CPUs,
+	 * which should clear subpartitions_cpus. We should not emit a warning for this
+	 * scenario: the hierarchy is updated from top to bottom, so subpartitions_cpus
+	 * may already be cleared when disabling a remote partition.
+	 */
+	if (!parent)
+		WARN_ON_ONCE(!cpumask_subset(cs->effective_xcpus, subpartitions_cpus) &&
+			     !cpumask_empty(subpartitions_cpus));
+
+	spin_lock_irq(&callback_lock);
+	cs->remote_partition = false;
+	/* Only give back the CPUs granted by a valid parent, it may have shrunk */
+	if (is_partition_valid(cs) && (!parent || is_partition_valid(parent))) {
+		if (parent)
+			cpumask_and(cs->effective_xcpus, cs->effective_xcpus,
+				    parent->effective_xcpus);
+		changed = !cpumask_empty(cs->effective_xcpus);
+		partition_xcpus_del(old_prs, parent, cs->effective_xcpus);
+	}
+	/*
+	 * effective_xcpus may need to be changed. Skip it if exclusive_cpus is
+	 * empty, as reset_partition_data() clears it below.
+	 */
+	if (!cpumask_empty(cs->exclusive_cpus))
+		compute_excpus(cs, cs->effective_xcpus);
+	partition_state_update(cs, new_prs, prs_err);
+	spin_unlock_irq(&callback_lock);
+	/* Only a valid partition has a sched domain to remove */
+	if (old_prs > 0)
+		cpuset_force_rebuild();
+
+	/* Propagate changes in the parent's effective_cpus down the hierarchy */
+	if (changed) {
+		if (!parent)
+			parent = &top_cpuset;
+		cpuset_update_tasks_cpumask(parent, tmp->new_cpus);
+		update_sibling_cpumasks(parent, cs, tmp);
+		/* The walk from top_cpuset may reach a remote cs and reset prs_err */
+		WRITE_ONCE(cs->prs_err, prs_err);
+	}
+	notify_partition_change(cs, old_prs);
+}
+
 /*
  * remote_partition_enable - Enable current cpuset as a remote partition root
  * @cs: the cpuset to update
-- 
2.34.1

