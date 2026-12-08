Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.242
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796729465;
	b=P8gOi0CYtleuDX5s98U2fk9k1rT6oDINr9XCz1jJrVzWn2c5CaGG2efCgWcyz6UFVW0W
	 U/9NZeTTZVzdCbSEfGZMqSiPwph+7AKY1wGUrXok0Suctq7J5HZ/l3gqEmWbtuemUIyMn
	 A/gu5qz5UHt1ORkSA3rq3eKnUhfTnCWhCilFNk53+8XCQlYFEVR1rDum72nDmDSfs3EqQ
	 e9SQvkUsWWRqgWyqRGO6qjpxDxaUcBIWJ+kvS2os2PqWs4G8ETviPe1ZB2f72gaJFuFS3
	 m3wc5TmntPyjjA0NWITq1vF86DarcuCGlvNRGzXOl9yKLywOxqWlc8V7u5kPaQu7ktw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796729465;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Jq2ANukPi2/slJFqWMh/enuBM4+umofwmE1AtMxDllM=;
	b=ojIbggz4xQRQg6AvV91Y5t7zGVv8B+AQPEzDFRRs6HYgb/sA41P1oE3seNxBoAY+oZ4n
	 a2rdmin8VIWuylCMpy6DYJT+jPqHJin3pKObG9ZgA/1C7UKySICzqXJaHy8gbEc3EJAKL
	 GvyTURKENlfn86EtVpcogm4flyxNg3YbVEq2MamuoxmVszUU31Y1ciOHSqKPbSOsPrDDd
	 K/aX1eNRAFNTgXz0AzRzZBWc57V7N2F9FauMUjFvMc7Zf6uYUIJhOeWU/nzicXEPw5IFp
	 fez63Viy3dVS4AX6b1CsrP8W2eJ0btubLUQgYhadTOGwPo2ITQ5rEO0dML8QI4cDNcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=d9CcAIIx;
	arc=none smtp.remote-ip=95.215.58.242
Received: from mta1.migadu.com (out-242.mta1.migadu.com [95.215.58.242])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DB7E606A31D
	for <cgroups@vger.kernel.org>; Tue,  8 Dec 2026 11:31:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DB7E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=d9CcAIIx
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=IbHQLKTxhXE3nsBeHenZb6+x6O5h+Jq5MgtbgLdGPXI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796729462; v=1; x=1797334262;
 b=d9CcAIIxFMFRXz7msrWbfNeX/dEJ/DNyM0Uq8owc3CZhgsGXs28vtbl+gLS9Pwqc1gkhDZXr
 XAVckXsNByOiNmwrYDNuYTGbPUBqn9lVc9q8RzfI/4H3VtBIMBjwRXQtNl1gh2Q2iElpELV+a9J
 IWFLcFVCMx8p1xwKHwyFSXMI=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id d5dbcee076b1beb8;
	Tue, 08 Dec 2026 11:31:02 +0000
X-Mizu-Trace-ID: d5dbcee076b1beb8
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
Subject: [PATCH v8 14/14] cpuset: revive invalid local partitions like new ones
Date: Tue,  8 Dec 2026 19:29:28 +0800
Message-Id: <20261208112928.753766-15-ridong.chen@linux.dev>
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

An invalid local partition with an empty cpuset.cpus.exclusive has to
pass an exclusivity check to become valid again: its cpuset.cpus must
not overlap with the cpuset.cpus or cpuset.cpus.exclusive of any
sibling. Creating a new local partition has no such check.
local_partition_enable() just takes the CPUs not used exclusively by
its siblings, as computed by compute_excpus(), and fails only if none
is left.

The check came with the CS_CPU_EXCLUSIVE flag, which used to be set on
a partition root and required its cpuset.cpus not to overlap with any
sibling, both when it was created and when it was revived. The flag was
removed from v2 by commit 85ad3963de96 ("cgroup/cpuset: Remove
CS_CPU_EXCLUSIVE handling code from v2"), so a new partition no longer
has the check, but the revival path kept it.

So a partition invalidated by CPU hotplug can stay invalid after its
CPUs come back, while the same configuration could be created anew.
For example, A1 and A2 are siblings under the root cgroup. A1 is a
root partition with cpuset.cpus 4-5, an empty cpuset.cpus.exclusive
and a task in it, and A2 is a member with cpuset.cpus 6:

  # echo 0 > /sys/devices/system/cpu/cpu4/online
  # echo 0 > /sys/devices/system/cpu/cpu5/online
  A1: root invalid, cpuset.cpus.exclusive.effective is empty
  # echo 4 > A2/cpuset.cpus.exclusive
  # echo 1 > /sys/devices/system/cpu/cpu4/online
  # echo 1 > /sys/devices/system/cpu/cpu5/online
  A1: root invalid (Cpu list in cpuset.cpus not exclusive)

A1 can't be revived, as its cpuset.cpus overlaps with the
cpuset.cpus.exclusive of A2, though a new partition with the same
cpuset.cpus would be created with CPU 5.

The check is also done before the other checks, so it may report
PERR_NOTEXCL while the partition can't be revived for another reason,
e.g. PERR_NOCPUS.

Drop the exclusivity check, so that an invalid partition is revived
with the same rule as a new one, with the CPUs not used exclusively by
its siblings. In the example, A1 becomes a valid partition of CPU 5
when the CPUs come back, and A2 keeps CPU 4.

With no check left, remove is_user_xcpus_exclusive() and
cpusets_are_exclusive(). PERR_NOTEXCL is no longer reported, but is
kept as its string is part of the user interface.

Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
---
 kernel/cgroup/cpuset.c | 45 ------------------------------------------
 1 file changed, 45 deletions(-)

diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
index 0fb08ad3eb9b..92eb276c8e32 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -690,21 +690,6 @@ static inline bool xcpus_empty(struct cpuset *cs)
 	       cpumask_empty(cs->exclusive_cpus);
 }
 
-/*
- * cpusets_are_exclusive() - check if two cpusets are exclusive
- *
- * Return true if exclusive, false if not
- */
-static inline bool cpusets_are_exclusive(struct cpuset *cs1, struct cpuset *cs2)
-{
-	struct cpumask *xcpus1 = user_xcpus(cs1);
-	struct cpumask *xcpus2 = user_xcpus(cs2);
-
-	if (cpumask_intersects(xcpus1, xcpus2))
-		return false;
-	return true;
-}
-
 /**
  * cpus_excl_conflict - Check if two cpusets have exclusive CPU conflicts
  * @trial:	the trial cpuset to be checked
@@ -2132,38 +2117,8 @@ static int __local_partition_update(struct cpuset *cs, struct cpumask *xcpus,
 	return PERR_NONE;
 }
 
-static bool is_user_xcpus_exclusive(struct cpuset *cs)
-{
-	struct cpuset *parent = parent_cs(cs);
-	struct cgroup_subsys_state *css;
-	struct cpuset *child;
-	bool exclusive = true;
-
-	rcu_read_lock();
-	cpuset_for_each_child(child, css, parent) {
-		if (child == cs)
-			continue;
-		if (!cpusets_are_exclusive(cs, child)) {
-			exclusive = false;
-			break;
-		}
-	}
-	rcu_read_unlock();
-	return exclusive;
-}
-
 static int local_partition_update(struct cpuset *cs, struct tmpmasks *tmp)
 {
-	/*
-	 * Reviving an invalid partition without cpuset.cpus.exclusive also
-	 * requires its cpuset.cpus not to overlap with any sibling.
-	 */
-	if (is_partition_invalid(cs) && cpumask_empty(cs->exclusive_cpus) &&
-	    is_partition_valid(parent_cs(cs)) && !is_user_xcpus_exclusive(cs)) {
-		WRITE_ONCE(cs->prs_err, PERR_NOTEXCL);
-		return PERR_NOTEXCL;
-	}
-
 	compute_excpus(cs, tmp->new_cpus);
 	return __local_partition_update(cs, NULL, tmp->new_cpus, tmp);
 }
-- 
2.34.1

