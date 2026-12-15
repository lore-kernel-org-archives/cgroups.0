Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797368027;
	b=VDVHWOWsSuXEirNH2n9sauEctrN3wb1XE74idAXVwgM25hdY0p6uCnZfbZHgLWYkc2zs
	 9dWCmLWiaZEYajyTC3E9LQKHJ21mF4VdthgqzKi7le7UqcpyaE24qolKTvfRksHfqoRy9
	 S3XhZM7XtYI2Z3zu4YnjOTf48zBeKnssVoZf8p6QOgy0SzUtI3ZLwYHbZ4eXtbCzmMd9r
	 pOi3vXziiIXL6ldpQpPMNALRc2puau1knVMQyP/57KT/7eiueIe+OgDfMSUn+B5iZls0c
	 wwbEm7Dqj6az9Wj0Yq2vgzDDK5a9dD8bR90OXIIqwqXxB+QPbtTtxP2WCzybvW/marw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797368027;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=98qx5/J0yzYQyh3xYxDF1+rnDMwzFPiwVshw9EBE9sg=;
	b=kbkmqVOyHhMGF/8oQW/9baBX3ruWykp+ZpCdV/lZ9IfKLctJfEU58lJ5XCB76GFuUZFa
	 /fxlt9fdn4nlPPwqT3RdRMWqCcHkSg29KxQ8rUbWWDtNUTTL1FlaQPmYXQmWOYL28cAkR
	 N7FN6pP+nW3nqdYqtudZ5J23Lx3XXWe+MWwCmlyMA0QHiptdkyagFoO81//av6jW8nk1O
	 54NV7jn33ErC7ohEl2bV0ifpCGaezCrjmAH17RkjLAcDv1JU0GW3ASTTqU/gw6dLxSlCu
	 crnFQUFLyHs1xrMO08gR+5lKGKRdIZAB//nGBb7zMiEwLffAxNohj5q2SUqZBMZ447w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U9co2O0z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E006606A336;
	Tue, 15 Dec 2026 20:53:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U9co2O0z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 307D01F01569;
	Tue, 15 Dec 2026 20:53:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797368027;
	bh=98qx5/J0yzYQyh3xYxDF1+rnDMwzFPiwVshw9EBE9sg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=U9co2O0zHp6CtnM2EZx2zOb9hsSblrP5ORbKIwUvwnz3lJMDuhNF02+ZyV3N9zKaR
	 Yeh+0kmBX/djpwPHtFObw3RJdHtZTxvHVj6czHupTGFFD2KI/eKJ/4ae18JR8i05bj
	 nsgG3R1peJcYBJXybLy57rExpDkhcwbIncfChxBErzc+xdSQqF3kSg61sBgEThL6x6
	 LpXnkjgvS5wShhVVt1PWil8GSg4HBUEn7N2Wzqt4p3jkp0TjbQC/eceiLBacHvS1Nj
	 rA4BDcIN2k08KOjG90wA7dPVurYEyLStBLM38yMR8BqAJ58+aww//2dJoSYA6NO+WC
	 rC3ABaUQlinVg==
From: Tejun Heo <tj@kernel.org>
To: Johannes Weiner <hannes@cmpxchg.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>
Cc: cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	bpf@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	Oleg Nesterov <oleg@redhat.com>,
	Zhan Xusheng <zhanxusheng@xiaomi.com>,
	Zhan Xusheng <zhanxusheng1024@gmail.com>,
	Tejun Heo <tj@kernel.org>
Subject: [PATCH 04/13] cgroup: Add css_task_iter_clear_cur_cset()
Date: Tue, 15 Dec 2026 10:53:33 -1000
Message-ID: <20261215205342.1042564-5-tj@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215205342.1042564-1-tj@kernel.org>
References: <20261215205342.1042564-1-tj@kernel.org>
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

css_task_iter pins the css_set it is walking and links itself on the
css_set's ->task_iters so that a leaving task can be skipped. This is undone
in three places: where the iterator moves on to the next css_set, at the end
of the walk and in css_task_iter_end().

Gather them into css_task_iter_clear_cur_cset(), which also clears
->task_pos as it points into the css_set. This will make it easier to
separate the walking of css_sets from css_task_iter. No functional change.

Signed-off-by: Tejun Heo <tj@kernel.org>
Tested-by: Zhan Xusheng <zhanxusheng@xiaomi.com>
---
 kernel/cgroup/cgroup.c | 33 +++++++++++++++++++++------------
 1 file changed, 21 insertions(+), 12 deletions(-)

diff --git a/kernel/cgroup/cgroup.c b/kernel/cgroup/cgroup.c
index 7d2f08887118..5268f430bf37 100644
--- a/kernel/cgroup/cgroup.c
+++ b/kernel/cgroup/cgroup.c
@@ -5326,6 +5326,24 @@ bool css_has_online_children(struct cgroup_subsys_state *css)
 	return ret;
 }
 
+/**
+ * css_task_iter_clear_cur_cset - Drop the css_set a task iterator is walking
+ * @it: the iterator of interest
+ *
+ * Unregister @it from the css_set it is walking, if any, and unpin the css_set.
+ */
+static void css_task_iter_clear_cur_cset(struct css_task_iter *it)
+{
+	lockdep_assert_held(&css_set_lock);
+
+	if (it->cur_cset) {
+		list_del(&it->iters_node);
+		put_css_set_locked(it->cur_cset);
+		it->cur_cset = NULL;
+	}
+	it->task_pos = NULL;
+}
+
 static struct css_set *css_task_iter_next_css_set(struct css_task_iter *it)
 {
 	struct list_head *l;
@@ -5392,18 +5410,13 @@ static void css_task_iter_advance_css_set(struct css_task_iter *it)
 
 	cset = css_task_iter_next_css_set(it);
 	if (!cset) {
-		it->task_pos = NULL;
 		/*
 		 * The walk is over. Drop the css_sets now as the iterator may
 		 * stay around for long, e.g. in an open cgroup.procs file
 		 * which was read to the end, and would keep them from being
 		 * freed.
 		 */
-		if (it->cur_cset) {
-			list_del(&it->iters_node);
-			put_css_set_locked(it->cur_cset);
-			it->cur_cset = NULL;
-		}
+		css_task_iter_clear_cur_cset(it);
 		if (it->cur_dcset) {
 			put_css_set_locked(it->cur_dcset);
 			it->cur_dcset = NULL;
@@ -5426,10 +5439,7 @@ static void css_task_iter_advance_css_set(struct css_task_iter *it)
 	 * walked and making css_set_move_task() advance iterators whose
 	 * next task is leaving.
 	 */
-	if (it->cur_cset) {
-		list_del(&it->iters_node);
-		put_css_set_locked(it->cur_cset);
-	}
+	css_task_iter_clear_cur_cset(it);
 	get_css_set(cset);
 	it->cur_cset = cset;
 	list_add(&it->iters_node, &cset->task_iters);
@@ -5600,8 +5610,7 @@ void css_task_iter_end(struct css_task_iter *it)
 
 	if (it->cur_cset) {
 		spin_lock_irqsave(&css_set_lock, irqflags);
-		list_del(&it->iters_node);
-		put_css_set_locked(it->cur_cset);
+		css_task_iter_clear_cur_cset(it);
 		spin_unlock_irqrestore(&css_set_lock, irqflags);
 	}
 
-- 
2.56.1

