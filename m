Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798871059;
	b=VYmjmTuSQqaGFgAwwezNLV1Y2KUsan/CSpSVkg1nSei4elkTQxB7g+NzoIcipxb4ho9Y
	 LLjkRwnCVeXPvsXRhK+z96gBY8BQ3p0T/ik1HxgwfTml+BGBFSpVHF+f02Yf26buT6nYq
	 daEsV2M2BRpKyEtQ+a5ODphj626Ow2PW7F9mvzqAuin6oPUmMKQkcCZWz6TZGf6aDX4Ks
	 G8yyN9hHc5Ms2f8p5H4ku3cCsjWvIxyB1GE/1W5YMCszO8ByGYRb9IWGQDAbFO/Ku23Ev
	 nvORmyGtwXekQfZodOX3n20CbDmdEVX2OUt27OZkpY6NFNAE3F2DPlF8HN2DnBPB1Jw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798871059;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vkG4je51HnmfprXDKqULGeK3v773zIop1Yco3HO6sAU=;
	b=zVdupJdFwLmMgQRSg/917uiuZdDQXJ0BTMO4U4MLcpgAEMCLUUd+y2/CorDmjpVVx6ep
	 3QMTo4LzI28g3I/qKb85CX7TfpO9IZCSjUsy8m4OG4bVUmB4pUAnHVCz+9P6UGya6/PaP
	 OeWikIkcNg032rB7EEpZyHsy8vpi0yJDdiVsgP2sSzVRz7RfGTVNoFaErgDkr7OXykthE
	 VdaWWjFTWiBEyQHmPbtbhzDBi2St5DRmyHxH6REMm4dmmDbnJqmZQTOemaBIw+WzxolbI
	 fopvRp0UVkHTUVuuNr3aNLer4QeaXe35Au6lOibekkVhWFvK0r0ydfFJp/lYm4D3MYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OJX6WQa+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 660DF606A68D;
	Sat,  2 Jan 2027 06:24:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OJX6WQa+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798871059;
	b=K9ywFyPtwp9HLaERiSunApaTY535eenw+5T4OZmLO5Z7Vn2MkVszTwXg/d/jfOnyO6GM
	 XUGX7SvKG+zA2gpzzZBYJ8vWqX8Am1WquXn3JGizuPe96gKeVUYEQDleLBoL4ZURuOke9
	 ABL9wZoJ4lkkaSRIRLsh4QhNjMTISI67Aq1wgDS7kyl9RW1POCJcgs7pWPXqsmRB7c3bQ
	 abL4ZbVVx8ocBEKFWbzPdEISAb2wmmmO65+Ix2rOXhxSq1PfftKIVRHZXol5+SONq6fMl
	 er0FVpYnr5cHhwuiQD+PPx6/l8Xtnr2WT1A+ejq7uUm1pXV5TnnhSygkrvVlKxr7+WQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798871059;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vkG4je51HnmfprXDKqULGeK3v773zIop1Yco3HO6sAU=;
	b=2mEwDYej+zAcJ/RAWHH8NuMeBDTNHadxnYGJ/F8oOO6H+D+CRiLPmCkhviQqtViofkV3
	 rNWxLY0jX6r2Z1zY0YM/ITkWrK41QycUciQIXRf4H+1Te56Ng0laj1dMauiDFisygxF5Z
	 fCWLRrfh/C4KDsgMQUQVhYTP6vA1kKBdw9PV3sPA8bPnNmale2nkrlZo5BMU6PXt+Ulx3
	 HWPlN73yu3X6FtwM5zBafXzVN7Je/Mb7pMRSuExrMTqYnPwYYSW7jJKoyzEETyQvHW3U6
	 ksH3AWnzRvguo/dI2XCvKJ+2Tp0kSBDql+alf8iOB0jtkTxpMqnMs/MjhTx04rR5BcQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8212B1F000D1;
	Sat,  2 Jan 2027 06:24:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798871058;
	bh=vkG4je51HnmfprXDKqULGeK3v773zIop1Yco3HO6sAU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=OJX6WQa+hOWNuq+BdXtaorqgYXK2hRQHh05HJGzX0POjw+zsfkXb0sJXiZdIhXxst
	 5pvPCX0oEb7Le2uCp1XZ8pAnoYLdLg3/KLsJ8QrT7GRjIxUO9X14CCKJWtstYAYhzE
	 LJjOP9FxZpT42dL1pMTp53r5ACYLUyBWwsm80HcpnkZ0E9t0cTUxA7kQUPef33iz4E
	 T3l1vKptSTKt0b0sneZ/7N5xOaifOiLdQwPW+VgM9d/qRR2S6tqz93CGBUky6cTMQk
	 kN9F0phKTUbqhRKq9KSg5VCYJBphoKRA+Dgn+xlYnA9gQOWz6UYvywqb6mau9uNQAF
	 9ifCls4GBaLAQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0D22E594A7;
	Sat,  2 Jan 2027 06:24:18 +0000 (UTC)
From: Fedor Truntsev via B4 Relay <devnull+ftruncev.gmail.com@kernel.org>
Date: Sat, 02 Jan 2027 00:24:18 -0600
Subject: [PATCH 2/2] sched/fair: fast-path calc_concur_shares() for
 single-task groups
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20270102-sched-cpuset-concur-shares-v1-2-efd55f4441c5@gmail.com>
References: <20270102-sched-cpuset-concur-shares-v1-0-efd55f4441c5@gmail.com>
In-Reply-To: <20270102-sched-cpuset-concur-shares-v1-0-efd55f4441c5@gmail.com>
To: tj@kernel.org, peterz@infradead.org, longman@redhat.com, 
 mingo@redhat.com
Cc: hannes@cmpxchg.org, mkoutny@suse.com, vincent.guittot@linaro.org, 
 juri.lelli@redhat.com, linux-kernel@vger.kernel.org, kprateek.nayak@amd.com, 
 cgroups@vger.kernel.org, Ridong Chen <ridong.chen@linux.dev>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798871056; l=1667;
 i=ftruncev@gmail.com; s=20270101; h=from:subject:message-id;
 bh=GP52Zf/tNFHMAp7Lf7uT+PTqQh2Pt2zintNjoRaTb0c=;
 b=jIe4R/u3Oi1c6iswfIv++DnyMCGMpdznIw3DnqbXfg92N3su4AZ3DQAFiTtNt/RVPZ+WzJHp6
 uGc5rMhDa1OAq+mi9MzU0EJpv316cRgwznavYeZhD6yIIcZZsm2xklr
X-Developer-Key: i=ftruncev@gmail.com; a=ed25519;
 pk=gOiF6ZDBg7UvEnd2gP8u7/MWbBAQrRWPdd7GOrA51t4=
X-Endpoint-Received: by B4 Relay for ftruncev@gmail.com/20270101 with
 auth_id=2089
X-Original-From: Fedor Truntsev <ftruncev@gmail.com>
Reply-To: ftruncev@gmail.com
Content-Transfer-Encoding: 7bit

From: Fedor Truntsev <ftruncev@gmail.com>

calc_concur_shares() (the default calc_group_shares implementation) runs
under rq->lock with IRQs disabled on every enqueue, dequeue, and tick
for every ancestor task group in the hierarchy. Currently it computes
min(tg_tasks(tg), tg_cpus(tg)) unconditionally, even though both
tg_tasks() and tg_cpus() floor at 1 so min(1, tg_cpus(tg)) is always 1.

Skip tg_cpus(tg) whenever tg_tasks(tg) <= 1, and move num_online_cpus()
in tg_cpus() to the fallback branch when cpusets are disabled or the
cgroup pointer is NULL.

Signed-off-by: Fedor Truntsev <ftruncev@gmail.com>
---
 kernel/sched/fair.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 580df9545..9b381077b 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -5119,12 +5119,17 @@ static long __calc_smp_shares(struct cfs_rq *cfs_rq, long tg_shares, long shares
 
 static int tg_cpus(struct task_group *tg)
 {
-	int nr = num_online_cpus();
+	int nr;
 
 	if (cpusets_enabled()) {
 		struct cgroup *cgrp = tg->css.cgroup;
+
 		if (cgrp)
 			nr = cpuset_num_cpus(cgrp);
+		else
+			nr = num_online_cpus();
+	} else {
+		nr = num_online_cpus();
 	}
 
 	/*
@@ -5178,8 +5183,12 @@ static long calc_max_shares(struct cfs_rq *cfs_rq)
 static long calc_concur_shares(struct cfs_rq *cfs_rq)
 {
 	struct task_group *tg = cfs_rq->tg;
-	int nr = min(tg_tasks(tg), tg_cpus(tg));
+	int nr = tg_tasks(tg);
 	long tg_shares = READ_ONCE(tg->shares);
+
+	if (nr > 1)
+		nr = min(nr, tg_cpus(tg));
+
 	return __calc_smp_shares(cfs_rq, nr * tg_shares, nr * tg_shares);
 }
 

-- 
2.43.0


