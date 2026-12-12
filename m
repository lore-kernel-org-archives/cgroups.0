Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797071101;
	b=TMLqBqi/bH908F99llR5mfDy/HNBkEhx9FKBs4pM14xcOCiytQbiEqxYk+GaC28S6/gv
	 OMdeKMEr1G6CwhtFVYnl0tL4OLxQ2j8RGPPSRD1zA2IRNCtg0y/oF+lSrFW8dms3xCXv4
	 W+dyZ6DM1CHwq5XkZzCT1aHc3rqdIpxrLtu9eewsw7TYg9Hwwc2ZUXvF5lHlDGpKiqKeF
	 9kYqRtYqE4Kwo0u9iOYV9GJLoyrL7/Pz017qZ4pcRCR69TwqfBa3DzrVdL8zG0G5wIy8G
	 7rCYlhDsevpOmXE7JalFWTLWoMIAaBunETDl0OZI9m68CGu7hShxGhW45fcedVMU9hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797071101;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GN+5SEBOSTy+hpVV1oJZ89RVG6dskKui0+qCrbkQg1s=;
	b=KwNVxbifRhvHDUzD4FA0YLEbalZtdAYYq/yPm1vlvVkFVWPhvhc+m95B+LUx3R60HgE5
	 PwwtZO+Ev7ihRiRq4PGpd8OvSgVNBPSQhzPtejCPqfnEFE3xrCHe0beJO97dw5AZFUpqz
	 9OCf3nltHtuv0lwOHslBF8lci9JQue7absnbaABPewcB9cKBTBymLcWYvlLenYZ6RIfPs
	 pvUG3vvXrmiTSl1NqMxzu7aV3L3ICGVMugBivC71aIeN8sIWKOGho4+L9nFfa1nYlXpM3
	 Yz3998LVwRM0/QOfXOgmjQaPc+sftHMQCEk/Lddv1N/07K0k/rZtsW464GfmIWOporA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JNXOOYmI;
	arc=none smtp.remote-ip=95.215.58.45
Received: from mta1.migadu.com (out-45.mta1.migadu.com [95.215.58.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE9A4606A31D
	for <cgroups@vger.kernel.org>; Sat, 12 Dec 2026 10:25:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE9A4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JNXOOYmI
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=VqpdkGHXtZPwVcfdXSWLRbwG/CNCMOkpvO9aQ4BxM0I=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797071098; v=1; x=1797675898;
 b=JNXOOYmIcE9yaOgVNyl/RrHqKpCMo5CMAHOIjx9v/+kAETW3UWNXFYAT5+j0wZWkFoo9vL7B
 w/pdB/xvVF7gT1d7OqrzZNX6zXsaLz+AXzF9tPcMPJtzBy6D5UPgjY58ABZ/wV3s4cbitu3fCSZ
 oFFy8nqjaJwjEzVfDVnzeRa4=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 27d11a82cf58b26a;
	Sat, 12 Dec 2026 10:24:58 +0000
X-Mizu-Trace-ID: 27d11a82cf58b26a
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
Subject: [PATCH v10 09/14] cpuset: use partition_disable() for local partition disablement
Date: Sat, 12 Dec 2026 18:23:36 +0800
Message-Id: <20261212102341.44275-10-ridong.chen@linux.dev>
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

Replace the partcmd_disable handling of update_parent_effective_cpumask()
with partition_disable(), the same as for remote partition disablement.
partition_disable() gives the CPUs of a valid partition back to its
parent and propagates the change of the parent's effective_cpus to
the tasks and the other children of the parent.

An invalid partition has already given back its CPUs, so
update_prstate() only calls partition_disable() for a valid partition
and keeps setting the state of an invalid one itself.

Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
Reviewed-by: Guopeng Zhang <zhangguopeng@kylinos.cn>
---
 kernel/cgroup/cpuset.c | 19 ++-----------------
 1 file changed, 2 insertions(+), 17 deletions(-)

diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
index 54d5df1cef16..0a33aef5ccbe 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -2191,18 +2191,7 @@ static int update_parent_effective_cpumask(struct cpuset *cs, int cmd,
 		nocpu = tasks_nocpu_error(parent, cs, tmp->delmask);
 	}
 
-	if (cmd == partcmd_disable) {
-		/*
-		 * May need to add cpus back to parent's effective_cpus
-		 * (and maybe removed from subpartitions_cpus/isolated_cpus)
-		 * for valid partition root.
-		 */
-		if (is_partition_valid(cs)) {
-			cpumask_copy(tmp->addmask, cs->effective_xcpus);
-			adding = true;
-		}
-		new_prs = PRS_MEMBER;
-	} else if (newmask) {
+	if (newmask) {
 		/*
 		 * Empty cpumask is not allowed
 		 */
@@ -3223,13 +3212,9 @@ static int update_prstate(struct cpuset *cs, int new_prs)
 	}
 
 	if (disable_partition) {
-		if (is_remote_partition(cs))
+		if (is_partition_valid(cs))
 			partition_disable(cs, err ? -new_prs : new_prs, err,
 					  &tmpmask);
-		else
-			update_parent_effective_cpumask(cs, partcmd_disable,
-							NULL, &tmpmask);
-
 		/*
 		 * Invalidation of child partitions will be done in
 		 * update_cpumasks_hier() below.
-- 
2.34.1

