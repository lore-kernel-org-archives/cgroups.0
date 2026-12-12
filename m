Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797047752;
	b=Abh1UOwrjvDzKBhfeUdgTwGsELn7TkCsboMpc9YlsMyYfgPbWxqsSwV0AShxm5PIjx2q
	 gbYLnJVvLFCnxLuLZjPwMD6Eak0tGZVKAXlny21BOG9mazj+UKmbppi3EdEDQq2ERvtgX
	 uY3HBdGw0p4EDmkjUw/Ee946Wian6qLqXbONqOvsV7/Yeacnnd+hgZILvw8tRMr7W4wb0
	 PbYcDt4weq+kCG7gL5NCw+xNCmSa3nTL7uhfdNXXlNCSRXu2FpZ+P0zFv68txw5dh021P
	 L9wJw76mj64trf+TvG1Siyc3g4209PERHJmeH0tePdW8fxRdm7H29ZLQVt2Rfo5vHUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797047752;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Gemh1VIPN08HdNDYB3bXkXyfT983dMfKIEF8dT9RjjM=;
	b=22g/M24OflifxSX4nXYKBPJmh9SIyfhDtFiRNzguEedZNZzotbrZdzlUq9s04YviXnAs
	 qnbIni5fHbwlkNnW/zVJJGPaDRoWri/4LfpFiTCT6gxjcQ2P+nav00a2UmI41AAYaburx
	 76MJQPXGIpN4RHWNxsx40uiG2YjIG59NbHgUoJxb3b3LKf0NbkybP0oasqNvWZYlerfEn
	 ibWlmYOR5aIxgVXa2QCUZ4FkVyloPXieROC1I4qszgnv0jiMEOsYsBl6tia4Djt47y23+
	 /SiJDCG8KPaUjB4u8vDsjOerdGNgujJa4JasR1Y2dPrcUGsCVbQGULBsnCs9FRcyf8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WcUaIx7p;
	arc=none smtp.remote-ip=95.215.58.220
Received: from mta1.migadu.com (out-220.mta1.migadu.com [95.215.58.220])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED7C9606A31D
	for <cgroups@vger.kernel.org>; Sat, 12 Dec 2026 03:55:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED7C9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WcUaIx7p
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=pnt6DVzX6HicKgvC0yPwOT2ao+rDpOFlbqwbt3awEjo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797047750; v=1; x=1797652550;
 b=WcUaIx7pGWXWEWoh1oR0uvOeykoYPiljSzugAvCHvmn+epGzgLbuI0gB+Ozal856oX+l0wWV
 srHrTMiRQ0+LYk2xGQVMMv6BmFBmDYMGE85jJtsCT5QXVfVRYuHXzzAawlwgqkokcyXnyxx+7Ce
 RyY4epZnVgpx987YcikGz7Lc=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 14c9df2b4df1694f;
	Sat, 12 Dec 2026 03:55:50 +0000
X-Mizu-Trace-ID: 14c9df2b4df1694f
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
Subject: [PATCH v9 11/13] cpuset: introduce local_partition_update()
Date: Sat, 12 Dec 2026 11:54:33 +0800
Message-Id: <20261212035435.3880502-12-ridong.chen@linux.dev>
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

Introduce local_partition_update() to replace the partcmd_update
handling of update_parent_effective_cpumask(). It is used in the next
patch.

local_partition_update() validates the new effective exclusive CPUs,
computed by the caller, with validate_local_partition(), the same
checks as for a new partition, then:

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

Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
---
 kernel/cgroup/cpuset.c | 61 ++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 61 insertions(+)

diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
index a31997700236..543a8d696f05 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -2093,6 +2093,67 @@ static int local_partition_enable(struct cpuset *cs,
 	return 0;
 }
 
+/**
+ * local_partition_update - Update local partition configuration
+ * @cs: Target cpuset to update
+ * @xcpus: New exclusive CPUs mask for the partition (NULL to keep current)
+ * @excpus: New effective exclusive CPU mask
+ * @tmp: Temporary mask storage for intermediate calculations
+ *
+ * Validate the new CPUs, then invalidate, revive or update the partition.
+ *
+ * Return: Partition error code (PERR_NONE indicates success)
+ */
+static int __maybe_unused
+local_partition_update(struct cpuset *cs, struct cpumask *xcpus,
+		       struct cpumask *excpus, struct tmpmasks *tmp)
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
+	part_error = validate_local_partition(cs, new_prs, excpus, tmp->delmask);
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
 /**
  * update_parent_effective_cpumask - update effective_cpus mask of parent cpuset
  * @cs:      The cpuset that requests change in partition root state
-- 
2.34.1

