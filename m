Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.141
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612790;
	b=2alTURklSDji71ZliuXVCHNq7I0Zi8en1jo840Kw4QYUEKAQ/TrOjD7zDcYZ4BL1kpQd
	 M7/lPnbCYue+rjwJOUxY/6QO2HEwd4qJC/GfZSB5aBFLdeBWRxundBqD7xvnffzgPS6kc
	 XnVNdTkRqSHyZUneN6G+xW+aSGTaSZfFfam5oGLx8x6zdqlWuDcDs9m+vAeYE9zJbjXyN
	 od1NeUGCRzSqCIENXgmeC5yu9bkyXvSRLqJGHEYQgAcHANeqYudstAdKfrafow/6/qcy+
	 S9XE7FVbGFpEmAc95xADyxuAAtDz3H1ixIBlK5QzFuwTrbQkzw4HGpK6Ia4OIvK3k1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612790;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lErBOtS61R+Nq536qNZxqHpV1TCQuvBEfP+HKKkY9Qw=;
	b=L/dOfV06ecD/r8TQS7nQMsa/Mkc8h5DleIQTEtivj1wvvGp72FnTvWoCxVMNcAZQipda
	 C8bW+E3OYQvSkpgD9fHZMK6WL1QMfssP/CrjT5c/+TDfPFmCdgwu5Xu8386wExmrurMeL
	 Scf/zupwhT5hAEyB3FQSyFbbolpynWxwir7HflqD7DDhDE/m1y41lYTqWjD0DjrIiV8AX
	 ttROaZhFeetj6MsX4rn38Buokh+ws2gGaHXW+hLjNP4EMaSMkFKiGXTZVOzIpVg/zSsJc
	 SqL3s+T3y/q/7KDsl0nPLMoxouRVwfoSFS8tSHEFy0wuWZT76k/YyJ832U51HMT/c8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=EvEtqyBY;
	arc=none smtp.remote-ip=91.218.175.141
Received: from mta0.migadu.com (out-141.mta0.migadu.com [91.218.175.141])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 997DE606A334
	for <cgroups@vger.kernel.org>; Mon,  7 Dec 2026 03:06:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 997DE606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=EvEtqyBY
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=2XODd0IhIZAi/R9SNjNxNxwO8PrA3GkbqF1KHtM7CBw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796612787; v=1; x=1797217587;
 b=EvEtqyBYk+IulVF1SIHMl5GwOmImEr3Ljj/fGxRGEmOhBbr07VhbRh4U2ZORNHFWkzfa1Ln9
 8RlHTzgAqKKUNje65vURIEP/wpPgob1chalxP5G/DQs5Jd6EGWVavprahsA9DxoRhx9zmNBY2IP
 8zN1ep7Vw29qPqgcF4M5U+zA=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id dc635f36ff9dbfdd;
	Mon, 07 Dec 2026 03:06:27 +0000
X-Mizu-Trace-ID: dc635f36ff9dbfdd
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
Subject: [PATCH v7 11/13] cpuset: introduce local_partition_update()
Date: Mon,  7 Dec 2026 11:05:07 +0800
Message-Id: <20261207030509.3673785-12-ridong.chen@linux.dev>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207030509.3673785-1-ridong.chen@linux.dev>
References: <20261207030509.3673785-1-ridong.chen@linux.dev>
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

Introduce local_partition_update() and __local_partition_update() to
replace the partcmd_update handling of update_parent_effective_cpumask()
without and with a new cpumask respectively. They are used in the next
patch.

__local_partition_update() validates the new effective exclusive CPUs
with validate_local_partition(), the same checks as for a new
partition, then:

 - if the validation fails, a valid partition is invalidated with
   partition_disable() and its load balance flag is updated, while an
   invalid partition only has its error code updated. The error code
   is kept if the parent is not a valid partition root, e.g. for a
   remote partition invalidated by hotplug, as the cpuset can't become
   a valid local partition anyway.
 - if the validation passes, an invalid partition becomes valid again
   with partition_enable(), and a valid partition has its CPUs updated
   with partition_update(). The tasks and siblings are only updated
   if the effective_cpus of the parent is changed.

An invalid partition owns no CPU, so tmp->delmask is cleared for it.
Otherwise the housekeeping check would count its CPUs as released and
skip the check for the remaining housekeeping CPUs, as the old
partcmd_update path did not pass a delmask for an invalid partition
either.

local_partition_update() computes the new effective exclusive CPUs
with compute_excpus() as before. As in the old partcmd_update path, the
sibling exclusivity check is only done for an invalid partition with an
empty cpuset.cpus.exclusive, as a valid partition has passed it
already.

Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
---
 kernel/cgroup/cpuset.c | 80 ++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 80 insertions(+)

diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
index a9a8a953172b..0c18e5cab813 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -2106,6 +2106,86 @@ static int local_partition_enable(struct cpuset *cs,
 	return 0;
 }
 
+/**
+ * __local_partition_update - Update local partition configuration
+ * @cs: Target cpuset to update
+ * @xcpus: New exclusive CPU mask
+ * @excpus: New effective exclusive CPU mask
+ * @tmp: Temporary mask storage for intermediate calculations
+ * @excl_check: Check exclusivity with siblings
+ *
+ * Validate the new CPUs, then invalidate, revive or update the partition.
+ * excl_check must be false when called for a cpus_allowed or exclusive_cpus
+ * change, as validate_change() has done the check.
+ *
+ * Return: Partition error code (PERR_NONE indicates success)
+ */
+static int __local_partition_update(struct cpuset *cs, struct cpumask *xcpus,
+				    struct cpumask *excpus, struct tmpmasks *tmp,
+				    bool excl_check)
+{
+	struct cpuset *parent = parent_cs(cs);
+	int part_error = PERR_NONE;	/* Partition error? */
+	int old_prs, new_prs;
+
+	lockdep_assert_cpuset_lock_held();
+	/* For local partition only */
+	if (WARN_ON_ONCE(is_remote_partition(cs) || cs_is_member(cs)))
+		return PERR_NONE;
+
+	old_prs = cs->partition_root_state;
+	/* An invalid partition is validated with its valid state */
+	new_prs = old_prs < 0 ? -old_prs : old_prs;
+	cpumask_andnot(tmp->addmask, excpus, cs->effective_xcpus);
+	/* An invalid partition owns no CPU to give back */
+	if (is_partition_valid(cs))
+		cpumask_andnot(tmp->delmask, cs->effective_xcpus, excpus);
+	else
+		cpumask_clear(tmp->delmask);
+	part_error = validate_local_partition(cs, new_prs, excpus,
+					      excl_check, tmp->delmask);
+	if (part_error) {
+		/*
+		 * An invalid partition only updates its error code, and
+		 * keeps it if the parent is not a valid partition root.
+		 */
+		if (is_partition_valid(cs)) {
+			partition_disable(cs, -new_prs, part_error, tmp);
+			update_partition_sd_lb(cs, old_prs);
+		} else if (is_partition_valid(parent)) {
+			WRITE_ONCE(cs->prs_err, part_error);
+		}
+		return part_error;
+	}
+
+	if (new_prs == old_prs &&
+	    (cpumask_empty(tmp->addmask) && cpumask_empty(tmp->delmask)))
+		return PERR_NONE;
+
+	/* Revive an invalid partition, or update the CPUs of a valid one */
+	if (is_partition_invalid(cs)) {
+		partition_enable(cs, parent, new_prs, excpus);
+		update_partition_sd_lb(cs, old_prs);
+	} else if (!partition_update(cs, new_prs, xcpus, excpus, tmp)) {
+		return PERR_NONE;
+	}
+
+	cpuset_update_tasks_cpumask(parent, tmp->addmask);
+	update_sibling_cpumasks(parent, cs, tmp);
+	return PERR_NONE;
+}
+
+static int __maybe_unused local_partition_update(struct cpuset *cs, struct tmpmasks *tmp)
+{
+	/* Only an invalid partition without exclusive_cpus needs the check */
+	bool excl_check = is_partition_invalid(cs) &&
+			  cpumask_empty(cs->exclusive_cpus);
+
+	compute_excpus(cs, tmp->new_cpus);
+	return __local_partition_update(cs, NULL, tmp->new_cpus, tmp,
+					excl_check);
+}
+
 /**
  * update_parent_effective_cpumask - update effective_cpus mask of parent cpuset
  * @cs:      The cpuset that requests change in partition root state
-- 
2.34.1

