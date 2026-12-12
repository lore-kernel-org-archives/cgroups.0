Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797039033;
	b=O2dXmfvKv7ZmiU8/oRu/KOsdvU4Ys8XB+NgCS6NiLSxlx/lOIcolXHa2RlqOtMLt9rVG
	 85pEz4LEKQgq5ON1a5eu2V7dPm6q79jNIAuhgNh5kH62SAm00K1pi6hC76WLm1z7wtnD4
	 tiJSUYDrYR0TVTapayy1kSjmWYFSVrq8P9S97rsaNYOpPfzynNmKDg1fqgGxKFgHXMtst
	 S/8RAwQ+4+jUd3LuV1+MFkCgELTfOgAvwT80JxkIW/PS/KcuG521b4YJevCk1NvOT18za
	 bLLfuKV9ptbUzJEc0tOTFWwIH6zPy2mm1dW4tVjQAoONWrbgNigPZ9BHgDUiucIMZzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797039033;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=KnKfAH6NXS2a6D9B5QYCo1MNhee0dx88apUO/O7c7cQ=;
	b=kkJFK5y1sJ0zWy2QzxaFh03CjxNDBt0mUrWoMihCLb5QJTtAtgoeMKd8YwgcHNhu85AI
	 Xp5YhWAHTdWHrjSplcJih5ztlIPJVaks4dsgd5qz5yC/dPpBc04ZLex2zG++BcomQjbKK
	 iSZDZY9e4L9BagnbFByrt+7FBezV1ywRnlWcfrJMIWQfLmiNhvBIMMiYDvC8U+H0hjm6m
	 BU+WN5dkaEDXAtnArqkRoSVgQ7UBlj92lruoZnoP3HBo6lZtIBtOb3Ak4c+kLroh+2pBb
	 QlpCm7IwCr+b+lI5gCPVWxJA3Ga6W3FCuH3BGEMXOuNTbmM4IqH6CwrAffZbXi05M6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S1K96Cbw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD50F606A691;
	Sat, 12 Dec 2026 01:30:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S1K96Cbw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F8831F01573;
	Sat, 12 Dec 2026 01:30:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797039033;
	bh=KnKfAH6NXS2a6D9B5QYCo1MNhee0dx88apUO/O7c7cQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=S1K96CbwYaVmE2+MXnh0SmHIdrASVPvPYr5p2ifaOLS7EMH+gBD06+EDIpRpu1orC
	 E4y+gd4atO4mclodMUhigIFumTIJvz1oOxz37XNjqQROIo6PVOrOEGPQRy1A+bdGU/
	 whOQgW8bcZnHh7kzY9mCJC1zeKIOQvu6E3MClvp/dXfXs8t2Jvm3FR8w6/U4mwP35S
	 pes7E7OztanG7wAehH1dE4LGTcmladkfc1tLhAlhPCOktfzNvDNkkGCYSAdsmmlUOO
	 a5IHwzv91g6mKef78pY9dPAlQi2yHgB32OZhgPo270ZPSLB1freM010re0CZDlg+rC
	 r0bZjvJ3YW6aA==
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
	Tejun Heo <tj@kernel.org>
Subject: [PATCH 04/13] cgroup: Add css_task_iter_clear_cur_cset()
Date: Fri, 11 Dec 2026 15:30:19 -1000
Message-ID: <20261212013028.2105011-5-tj@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212013028.2105011-1-tj@kernel.org>
References: <20261212013028.2105011-1-tj@kernel.org>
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

