Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795920300;
	b=OoANWE/14ZibYjfn5jeGFkKRODvX6tRN9sSylQ5V1tVRI/P7V9s/TaeBlDF7A7S9wn1V
	 EdUfJXm4UOofk/cKIM2NMXpBw6MEx4EmgW5YJ0GNVN/vM5UkGQ1Bo4M6R6WFrJV2XAv2H
	 c4ksOMMggBL/DM6jkz608ZKbcS7Uu6SZy0+903zFlW85KtlOM/IOdltmC1TByxIVf48M5
	 AhbDLd8eaZbINxJyVsT+vnGfwCeyfnkktTNX+Fq8udZ1DW42nSfdMCh3Z7++II0a5gkay
	 Ij2hHkhxHP7XiUd7kMCKP7LO8qCjiK7jRi/f73lTjvYsARgEniipzIgTVGNdMB8cM3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795920300;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Fl3pr0n9IfTek33bjX9IQS6mIcDZI03XWrohrTpvVIM=;
	b=df0Bn7O2ZawKfQ5XTvzeAL/OEmtDo3a7uChrd3dcuHBKxFVhx9eL1KKgE+G7n1HsHpwf
	 6xMV7U0btLJqIxytlm1KFlqEyJD/D++3u8kq2qApxQ2yNLgLeNLYluT/zvUHmHhw7Up7q
	 QQIqKdFHfJqL/GudZpEz0sglQrb4mzMzcmmveZsG2dAtm+5aUhJdw6D0SB1UoYcMAV6YC
	 aHvcnDhysPceO3swntBSgj+0oiGoB10g0fjN97ExevYS4gnwHvohRVuMiObgBxBxlQhMI
	 c/TLVUR0/FSzoUEht821CfxA1uReT653PNytq60BjdiPKP5McAUWB093CF5vAQCsYuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=K25tVbX2;
	arc=none smtp.remote-ip=95.215.58.197
Received: from mta1.migadu.com (out-197.mta1.migadu.com [95.215.58.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74F52606A33C
	for <cgroups@vger.kernel.org>; Sun, 29 Nov 2026 02:44:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74F52606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=K25tVbX2
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=N5hlCn4l1H+aPIaIHoe8Bc4/7JQkZ0HnPmzBlWw3NOg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1795920297; v=1; x=1796525097;
 b=K25tVbX2mrAFRJByay+iRSOToXA+kgrnNprk3FzQSgHN4OUbcvlKTgM+aV4bgiFkQlljN+SN
 GumasD6wCclecLjpVH8wQskGJBaKlCOuJDFn6bD0W/1ZNPdb7VXjGPFB2izDOBmJzYeEV7UdPZ6
 J/O8iInOFvC++gZpmLcnKCsc=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id c60ceaeeeaafcf58;
	Sun, 29 Nov 2026 02:44:57 +0000
X-Mizu-Trace-ID: c60ceaeeeaafcf58
X-Migadu-Flow: FLOW_OUT
From: Ridong Chen <ridong.chen@linux.dev>
To: Waiman Long <longman@redhat.com>,
	Tejun Heo <tj@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>
Cc: Ridong Chen <ridong.chen@linux.dev>,
	cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ridong Chen <chenridong@xiaomi.com>
Subject: [PATCH v6 04/12] cpuset: use partition_enable() for remote partition enablement
Date: Sun, 29 Nov 2026 10:44:23 +0800
Message-Id: <20261129024431.2485721-5-ridong.chen@linux.dev>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261129024431.2485721-1-ridong.chen@linux.dev>
References: <20261129024431.2485721-1-ridong.chen@linux.dev>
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

Now that the partition_enable() helper is available, replace the
existing implementation for remote partition enablement with this
centralized function to unify the enablement logic.

As partition_enable() also sends the partition change notification,
update_prstate() may notify again at its end. cgroup_file_notify()
rate-limits the notifications, and the one in update_prstate() will be
removed later.

Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
---
 kernel/cgroup/cpuset.c | 13 +++----------
 1 file changed, 3 insertions(+), 10 deletions(-)

diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
index 7efec768f212..895e8aa455c1 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -1731,8 +1731,8 @@ static void partition_state_update(struct cpuset *cs, int new_prs,
  * Transitions a cpuset to a partition root, only for v2.
  * It also supports the transition between root and isolated partition.
  */
-static void __maybe_unused partition_enable(struct cpuset *cs, struct cpuset *parent,
-					    int new_prs, struct cpumask *new_excpus)
+static void partition_enable(struct cpuset *cs, struct cpuset *parent,
+			     int new_prs, struct cpumask *new_excpus)
 {
 	int old_prs = cs->partition_root_state;
 
@@ -1919,14 +1919,7 @@ static int remote_partition_enable(struct cpuset *cs, int new_prs,
 	if (err)
 		return err;
 
-	spin_lock_irq(&callback_lock);
-	partition_xcpus_add(new_prs, NULL, tmp->new_cpus);
-	cs->remote_partition = true;
-	cpumask_copy(cs->effective_xcpus, tmp->new_cpus);
-	spin_unlock_irq(&callback_lock);
-	cpuset_force_rebuild();
-	WRITE_ONCE(cs->prs_err, 0);
-
+	partition_enable(cs, NULL, new_prs, tmp->new_cpus);
 	/*
 	 * Propagate changes in top_cpuset's effective_cpus down the hierarchy.
 	 */
-- 
2.34.1

