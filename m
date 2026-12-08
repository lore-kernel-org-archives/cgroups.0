Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.204
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796729420;
	b=RoP+zoojt6m00+xDmZcW/PsMrynvjl3DmBmKfCwt30yLL9Zh5Io8r2hk4i/3255rphYR
	 rPPcnH9IEKy3jB0Ekp3uJ27CNV+UkJkPOdQRKT5TFRq+qhAZ9VHb4tezxZPKGW7UlsGsc
	 tZ2LdYeSrmOcajRfL9a+VVzvJzqHtWE6dfw9FfSovV/fETUKo/OY3SFAhlTYWR7NPCT4E
	 gT6BF3PQ5tjuXC/uHEhwSqKMMH7C4BMwKWKIydAQk63GXdnSthn8XbAOVUa8Nme8Xoj7e
	 lJmqBJufxUlesA8ErROiBuV9edDtIB7GK5CTnaNcyqnIvPR2EK1cVx1MdHgUjqtrrwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796729420;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DRb4S26ISIE8bAiKPyNzCHoibadJ7oT5L710/g2qsG0=;
	b=OYAoODjn6jGZpeUG+Wr4WBBGQlHvvZlk6PHkoC/NRIIUrAqCDilkJwot7+5Zvlh4/OeY
	 y1vdh1DVLM5PGG41pCb2R0HpslvcJNgmccCcsQvDNaLV1XJ4818cmKg8WRJGxRRCH2atA
	 pNADlQz4qzON9zoXVYOYsG5Fzr2dTWV79JzjfJrisbRol4qILoNpdf80FUtGJi4fUMgA3
	 R0ChvudNAP3RztpcF8MCjBxtBFDLXilBQ/3SPcp/tekZ5vOUjeFmRUF8WW30wpF3hNfp3
	 +K8su2RqxSStIvlI0yne5azeCqfQ43qF/LMs5KdK7mt+KAtsgzRbhWtUFn3HajAvfgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=cNgXaZq8;
	arc=none smtp.remote-ip=95.215.58.204
Received: from mta1.migadu.com (out-204.mta1.migadu.com [95.215.58.204])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DDB7606A32D
	for <cgroups@vger.kernel.org>; Tue,  8 Dec 2026 11:30:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DDB7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=cNgXaZq8
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=m80BcvXu6ilzJ5/dC41RBgazDCjwtlDA61t4kawVEuQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796729417; v=1; x=1797334217;
 b=cNgXaZq8XHyl64RPn1DH9vLU2iA27KebjNPp5hKIYd2DDhAyqunn+2F01cG0DSLiyrwiD+yj
 Hz15fsRNEZ7Gx9nwbk78ZUgDWJnV0/4rGhqB2ZL75MmbvnPJ7Wc3JtMPShjlqc8nmblIySZj1I6
 xaTjSdaXRW9S4BN0qcr1kQgg=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 3321dd3a3fd4bedc;
	Tue, 08 Dec 2026 11:30:16 +0000
X-Mizu-Trace-ID: 3321dd3a3fd4bedc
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
Subject: [PATCH v8 07/14] cpuset: introduce validate_local_partition()
Date: Tue,  8 Dec 2026 19:29:21 +0800
Message-Id: <20261208112928.753766-8-ridong.chen@linux.dev>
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

Add validate_local_partition() to check the requirements of a local
partition in one place, so that local partition enablement and update
can share it:

1. The parent must be a valid partition root, otherwise PERR_INVPARENT
   or PERR_NOTPART is returned.
2. If the effective exclusive CPUs are empty, return PERR_CPUSEMPTY
   if both cpuset.cpus and cpuset.cpus.exclusive are empty, or
   PERR_NOCPUS as the parent has no CPU to give, rather than reporting
   an invalid cpu list. The update path without a new cpumask already
   reported PERR_NOCPUS for this case. The enable path reported
   PERR_INVCPUS, though the cpu list written by the user is not
   invalid.
3. A root partition is not allowed under an isolated parent.
4. validate_partition() for the common checks, including the
   housekeeping conflict and tasks_nocpu_error() checks.

It is marked __maybe_unused until local_partition_enable() starts to
use it in the next patch.

Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
---
 kernel/cgroup/cpuset.c | 35 +++++++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
index 91e09df4adbb..78f2dc58d3b8 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -2007,6 +2007,41 @@ static void remote_cpus_update(struct cpuset *cs, struct cpumask *xcpus,
 	partition_disable(cs, -prs, cs->prs_err, tmp);
 }
 
+/**
+ * validate_local_partition - Validate for local partition
+ * @cs: Target cpuset to validate
+ * @new_prs: New partition root state to validate
+ * @excpus: New effective exclusive CPUs mask to validate
+ * @delmask: CPUs to be removed from @cs, can be NULL
+ *
+ * Return: PERR_NONE if validation passes, appropriate error code otherwise
+ */
+static enum prs_errcode __maybe_unused
+validate_local_partition(struct cpuset *cs, int new_prs,
+			 struct cpumask *excpus, struct cpumask *delmask)
+{
+	struct cpuset *parent = parent_cs(cs);
+
+	/* The parent must be a partition root */
+	if (!is_partition_valid(parent)) {
+		return is_partition_invalid(parent)
+			? PERR_INVPARENT : PERR_NOTPART;
+	}
+
+	/*
+	 * Report the empty user cpumasks instead of an invalid cpu list,
+	 * otherwise the parent has no CPU to give.
+	 */
+	if (cpumask_empty(excpus))
+		return xcpus_empty(cs) ? PERR_CPUSEMPTY : PERR_NOCPUS;
+
+	/* A root partition is not allowed under an isolated parent */
+	if (new_prs == PRS_ROOT && parent->partition_root_state == PRS_ISOLATED)
+		return PERR_ISOPARENT;
+
+	return validate_partition(cs, parent, new_prs, excpus, delmask);
+}
+
 /**
  * update_parent_effective_cpumask - update effective_cpus mask of parent cpuset
  * @cs:      The cpuset that requests change in partition root state
-- 
2.34.1

