Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798280772;
	b=t+m1dYeRuOlNO53kLBMpXrRdNQH0E3+zPJykslwaKwbDDO5dzpRS6D/b8igA+T1/1Utp
	 sRn1lfTz+RzwrnJPMEMmWHaKlbg9JJ0rE/NL5mrJFmsOjOUJpEKvit0pSkmJtg0fX+Bmk
	 2GU7OC58OGyxmvW2iBzW6L+wv0em92L3eGx7x0bx2CjDDpy3Utkbqj2LIKx7IxzxPmQXR
	 3PNQmscYivOhGN4ru6Ar6KB0uUcaok3UUocgvuO1nA0XtrLE6pf8/UHRgTVzxWiIncg8c
	 XOZPMGMgdEfwQyrgrnR9yzTCW9lOy0tpW21aSdS91ZiHz4H9DT7ZxsvfcqSh18X6GCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798280772;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kWTX9VreT2eer0dAvU5kFviGt2ekrWlbsRTEV2LwOls=;
	b=3jUm0UcuyO9N6gv87kGz7imIYo8gItsWiVbTzWGX1kgAuUUT8QdIFSg8kDIc3KQpHRAT
	 6an9k/IPNBr68ItQhiMMKSjIjWfzRfLWEpjZGNF6XV5cqG8jSwGV7I1AONJmdlaZBfyhT
	 EsvK/8Ty9uWBzJo2nsr8FbNR4bupcvZDq6k5QOqzYkffb2p/381bdNixO/cvPY/gvK+NH
	 5murXcnsvW1jBShsn/Qy6kCn+gPwb9XZzJ2/KXtCC64m/5BYsxJBoeEHTofK81XsgP0f+
	 MlvvoJx+fiHGxxUp5rqtatNTmT5GwHv5+dQYGd3EU280UTRcPV/0VZOw94DkUCsLg5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=eIs9xKC6;
	arc=none smtp.remote-ip=91.218.175.8
Received: from out-8.mta0.migadu.com (out-8.mta0.migadu.com [91.218.175.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 692C1606A31A
	for <cgroups@vger.kernel.org>; Sat, 26 Dec 2026 10:26:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 692C1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=eIs9xKC6
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=MwwNrMI9DtP9jnfZTt/dUnWoRDSnNw3hlFwNFlgNQZ8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798280769; v=1; x=1798885569;
 b=eIs9xKC6iAUf+RV+fwokhtbt6RikmkeY9sEaAsQKxPMBk9Nfg1GEELXdH274UWNCn8qC6BFq
 JZOnUqUbIJkT6+D4hcGgUz0guMJQqUkCWup3+R2CU4pTWH+6tp6NpaPBiO6slJhxamFsK6HUneQ
 u8OowvLw3VoLO5/nBVeEDwJ4=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 1d257d4ddbaf4ba3;
	Sat, 26 Dec 2026 10:26:09 +0000
X-Mizu-Trace-ID: 1d257d4ddbaf4ba3
X-Migadu-Flow: FLOW_OUT
From: Ridong Chen <ridong.chen@linux.dev>
To: Waiman Long <longman@redhat.com>,
	Tejun Heo <tj@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>
Cc: Ridong Chen <ridong.chen@linux.dev>,
	Guopeng Zhang <zhangguopeng@kylinos.cn>,
	cgroups@vger.kernel.org,
	Ridong Chen <chenridong@xiaomi.com>
Subject: [PATCH 1/6] cgroup/cpuset: add get_partition_tmpmasks() helper
Date: Sat, 26 Dec 2026 18:25:39 +0800
Message-Id: <20261226102544.2971509-2-ridong.chen@linux.dev>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261226102544.2971509-1-ridong.chen@linux.dev>
References: <20261226102544.2971509-1-ridong.chen@linux.dev>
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

Factor the clearing of the static partition tmpmasks and the
cpuset_mutex lockdep assertion into a helper so that other cpuset
operation paths can reuse the shared scratch masks.

Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
---
 kernel/cgroup/cpuset.c | 21 ++++++++++++++-------
 1 file changed, 14 insertions(+), 7 deletions(-)

diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
index 99c607898abc..e32f4bee62b0 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -232,7 +232,7 @@ struct tmpmasks {
 	cpumask_var_t new_cpus;		/* For update_cpumasks_hier() */
 };
 
-/* Scratch masks for update_prstate(), protected by cpuset_mutex. */
+/* Scratch masks for partition operations, protected by cpuset_mutex. */
 static struct tmpmasks partition_tmpmasks;
 
 void inc_dl_tasks_cs(struct task_struct *p)
@@ -620,6 +620,17 @@ static inline void free_tmpmasks(struct tmpmasks *tmp)
 	free_cpumask_var(tmp->delmask);
 }
 
+static struct tmpmasks *get_partition_tmpmasks(void)
+{
+	struct tmpmasks *tmp = &partition_tmpmasks;
+
+	lockdep_assert_cpuset_lock_held();
+	cpumask_clear(tmp->new_cpus);
+	cpumask_clear(tmp->addmask);
+	cpumask_clear(tmp->delmask);
+	return tmp;
+}
+
 /**
  * dup_or_alloc_cpuset - Duplicate or allocate a new cpuset
  * @cs: Source cpuset to duplicate (NULL for a fresh allocation)
@@ -2938,15 +2949,13 @@ bool current_cpuset_is_being_rebound(void)
  */
 static void update_prstate(struct cpuset *cs, int new_prs)
 {
-	struct tmpmasks *tmp = &partition_tmpmasks;
+	struct tmpmasks *tmp;
 	int err = PERR_NONE, old_prs = cs->partition_root_state;
 	struct cpuset *parent = parent_cs(cs);
 	int parent_prs = parent->partition_root_state;
 	bool isolcpus_updated = false;
 	bool disable_partition = false;
 
-	lockdep_assert_cpuset_lock_held();
-
 	if (old_prs == new_prs)
 		return;
 
@@ -2956,9 +2965,7 @@ static void update_prstate(struct cpuset *cs, int new_prs)
 	if (new_prs && is_partition_invalid(cs))
 		old_prs = PRS_MEMBER;
 
-	cpumask_clear(tmp->new_cpus);
-	cpumask_clear(tmp->addmask);
-	cpumask_clear(tmp->delmask);
+	tmp = get_partition_tmpmasks();
 
 	if (!old_prs) {
 		/*
-- 
2.34.1

