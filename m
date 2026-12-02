Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.206.16.166
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796182238;
	b=o1Vfx8q1gwIkWL1BEiIbaVQvtiPY7StraVjVvaQ8nmaSci5SJk2Xmg9SZMDSTAxQUq+l
	 sBaQC7Y+VkBa2WCNFpTLzaMvcF2EBBWwnSSLqpmjOD6HFXNAS5uIvcJdFSa82q3zy05ud
	 lDbGZWJR4dFgly23lnNVnKPkZsk0fnAXLcFl31Nu9N6Po1teZCzGHpFCf5P9YO3A9CeqP
	 zC15JTj0yioDpUV9YOZS4ZRdujFiOkszwJo25Y4r6hoxuPgekQCB7XyfKB+TNG1IvI2aH
	 M88X8fXnowfIsNLhauvp2n7ah0sr2tVHugTe8VCSMsmyjBXIDV2cO9jP2bvo9CTN+Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796182238;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:
	 X-QQ-RECHKSPAM;
	bh=iI8CKT0LmvG8lxM/5dSq2hGpx1TL+YafNiQA55zgpJg=;
	b=JSGiS2tiVisUg65RwOebwGfXb/NQ9yOrbeC3aR6OzsxdyO9v0Kv95ExkM6yebgxW36bI
	 3sOFRVwY3magNphu+kCzMr28CynP57eh6ZElt9xuP9XBtCe7OVPO+qLE5pbx9kUjqDYxF
	 MH99P6Nt14Uv9ZSCc7lNu0zQ9P+V3xG8/kSp6HYR/yYaT/54NCTvNvO9jxpEeTkQ0VklY
	 4Drxx8Eod3kW2eFZ5dQa+0zK4tiWPkPKughoEPEYe3boo0KI4K2xZOjFgdsSCQKWpYpQV
	 QPUUqGnbNc/t58KlvI33iLooorEQs9eQiO2O2CeCzyOxltz81ZKM5joy2tApnW6CmmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinsec.com.cn;
	spf=pass smtp.mailfrom=kylinsec.com.cn;
	arc=none smtp.remote-ip=54.206.16.166
Received: from smtpbgau1.qq.com (smtpbgau1.qq.com [54.206.16.166])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76722606A327;
	Wed,  2 Dec 2026 03:30:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76722606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinsec.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinsec.com.cn
X-QQ-mid: esmtpgz13t1796182205t9efd9816
X-QQ-Originating-IP: SpsqXahaMo5/a7tLMY/b8O2lhx1rM1o2rVOUrkLosVM=
Received: from kylinsec-189.localdomain ( [175.0.188.152])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Wed, 02 Dec 2026 11:30:03 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 536882613541498387
EX-QQ-RecipientCnt: 6
From: Hu Xinyao <huxinyao@kylinsec.com.cn>
To: Tejun Heo <tj@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Koutny <mkoutny@suse.com>
Cc: cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Hu Xinyao <huxinyao@kylinsec.com.cn>
Subject: [PATCH v2] cgroup: Honor css refcnt on online_css() failure in
 css_create()
Date: Wed, 02 Dec 2026 12:30:03 +0900
Message-ID: <C3CCEE8A9F4802A9+1796182203.53583-1-huxinyao@kylinsec.com.cn>
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailer: git-send-email-compatible/1.0
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpgz:kylinsec.com.cn:qybglogicsvrgz:qybglogicsvrgz5b-2
X-QQ-XMAILINFO: Mom5ezI3X1cDQpTR7vfQq++MyRPb1mk7G2MipgLiYRnDG/X9fFWmdkQP
	3eYZOUTqJC2llLfHJBHttnbeF95wh9GK6s72ey97JOhzinaVx33U7q9Pka+D+1c3N5vIMqA
	BUOjJPiTU/MTihRXNq/sI1BWV4C51/4qaCOHUzP9gT8U26wLJhpUaf1i5SQ7deXQzMnahUZ
	YHs9ptNI+rJZHga1wtL4whsa72r8f1ZAH+Ez6jTK1bl+I9YgryWQPS1RU7HNyUlkpH46JMm
	tY+5s8c2T+dcvy8bn42nIpBEALaTpshHJHaZAon08qefe1dW6N7rUQG4NUVomb90qLmutko
	csAcpbYt3u0VWkvQF/O2wWAWQJUlPHJtxtlfHpzeXkJ927yzpfbR2yMmaSFXX+8sdcUEmO9
	gPTwl9y9rrrHWEEfaiOjrPJ/k28Jc61ZEdgLx9QgFF5LDkD+pfpL/WD3M7qUos1MVhz+N6J
	JP0xRBW9tOfP5NMuaM8aPPi5eWr0+XTXSRAWZ8paZYToRymWOTV/haUXxOO1cAZ7SOMmemU
	/BSgFxh4WW4ayN4pXNA6UJYNNxydqoCiYIpcb8OFod5ofQqx6MwWk1PQqeql+FyKhTLLnqg
	D6xvqL/JoOhWi0auvE5q1ldK62b1IR4NlKa1lH7B2sWXACo8YtZMTVuqVjQWKPrDxXxtWSt
	feR8yjrjikrba6RjOXjzSLgu+qsXf8s9PUNHii+NB0VbrwzcYy8idvfPIRsWV3GYCucra7B
	2NWBrbA2Fg64cHUok92RUYTJImPU6FcVPkS6TpsyO75VOe7+uRdfDKTvvA9/AQhQmlilqAg
	8oD1Xmyrq01R8xbes36DWDMmdnFXbd2RPgs7r8i0U1yF1sRGGmbYBxzK7pGjRA//r6oPNXP
	RmfUJUthwhWykz7hWZkvW0owkFdHAGYrF0uqVAXfiXcdMXuiCR8uSxyB5NfyfuqsG+k0UJf
	x2tysYW/a6+qU9ZTvO7NJj7u/XZ8rQ8OzfcniToMSB0bbjB4woyaCfU33tnsOjGXfpgHiW4
	znPe5xgr0eKemlUywBxNjmRRpwI0r8v/4hXqcz1m3pGByxYQJq6WaMUxOy5sg=
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
X-QQ-RECHKSPAM: 0

css_create() intentionally links css into parent_css->children and
publishes it in ss->css_idr before invoking online_css(css), so a css
is visible to iteration and ID lookups before and while coming online.

Commit b00c52dae6d9 ("cgroup: remove redundant cleanup in css_create")
removed percpu_ref_exit() and cgroup_idr_remove() from err_list_del,
leaving online_css() failure to unlink css->sibling and schedule
css_free_rwork_fn() directly without killing css->refcnt or clearing
ss->css_idr. Concurrent RCU readers using css_from_id() or child
iteration followed by css_tryget() can acquire a reference on the
failed css while css_free_rwork_fn() calls percpu_ref_exit() and frees
css via ss->css_free().

Kill css->refcnt with percpu_ref_kill() when online_css() fails so
teardown proceeds through css_release_work_fn() and css_free_rwork_fn()
only after all active references drop, clearing ss->css_idr and
unlinking css->sibling with CSS_RELEASED set. Because a failed css
from css_create() was never online and did not pass through kill_css(),
guard css_rstat_flush(), ss->css_released(), and nr_dying_subsys
decrements in css_release_work_fn() with (css->flags & CSS_DYING).

Tested in QEMU with CONFIG_KASAN=y, CONFIG_PROVE_LOCKING=y,
CONFIG_DEBUG_LIST=y, and CONFIG_FAILSLAB=y injecting -ENOMEM into
mem_cgroup_css_online() during cgroup mkdir and subtree_control updates
under concurrent cgroup.stat reads, with nr_dying_subsys counters
remaining at 0 and no kernel warnings.

Fixes: b00c52dae6d9 ("cgroup: remove redundant cleanup in css_create")
Suggested-by: Tejun Heo <tj@kernel.org>
Cc: stable@vger.kernel.org
Signed-off-by: Hu Xinyao <huxinyao@kylinsec.com.cn>
---
v2:
  - Keep cgroup_idr_replace() before online_css() and instead kill
    css->refcnt on online_css() failure so teardown honors active
    references via css_release_work_fn(), guarding online/dying-only
    cleanup with CSS_DYING (Tejun Heo).
  - Link to v1: https://lore.kernel.org/r/25ABE1D5225B64B1+1796116222.35099.6566-huxinyao@kylinsec.com.cn
 kernel/cgroup/cgroup.c | 47 ++++++++++++++++++++++--------------------
 1 file changed, 25 insertions(+), 22 deletions(-)

diff --git a/kernel/cgroup/cgroup.c b/kernel/cgroup/cgroup.c
index f6df192..2982eb8 100644
--- a/kernel/cgroup/cgroup.c
+++ b/kernel/cgroup/cgroup.c
@@ -5772,27 +5772,30 @@ static void css_release_work_fn(struct work_struct *work)
 	list_del_rcu(&css->sibling);
 
 	if (!css_is_self(css)) {
-		struct cgroup *parent_cgrp;
+		cgroup_idr_replace(&ss->css_idr, NULL, css->id);
 
-		css_rstat_flush(css);
+		if (css->flags & CSS_DYING) {
+			struct cgroup *parent_cgrp;
 
-		cgroup_idr_replace(&ss->css_idr, NULL, css->id);
-		if (ss->css_released)
-			ss->css_released(css);
+			css_rstat_flush(css);
+			if (ss->css_released)
+				ss->css_released(css);
 
-		cgrp->nr_dying_subsys[ss->id]--;
-		/*
-		 * When a css is released and ready to be freed, its
-		 * nr_descendants must be zero. However, the corresponding
-		 * cgrp->nr_dying_subsys[ss->id] may not be 0 if a subsystem
-		 * is activated and deactivated multiple times with one or
-		 * more of its previous activation leaving behind dying csses.
-		 */
-		WARN_ON_ONCE(css->nr_descendants);
-		parent_cgrp = cgroup_parent(cgrp);
-		while (parent_cgrp) {
-			parent_cgrp->nr_dying_subsys[ss->id]--;
-			parent_cgrp = cgroup_parent(parent_cgrp);
+			cgrp->nr_dying_subsys[ss->id]--;
+			/*
+			 * When a css is released and ready to be freed, its
+			 * nr_descendants must be zero. However, the
+			 * corresponding cgrp->nr_dying_subsys[ss->id] may not
+			 * be 0 if a subsystem is activated and deactivated
+			 * multiple times with one or more of its previous
+			 * activation leaving behind dying csses.
+			 */
+			WARN_ON_ONCE(css->nr_descendants);
+			parent_cgrp = cgroup_parent(cgrp);
+			while (parent_cgrp) {
+				parent_cgrp->nr_dying_subsys[ss->id]--;
+				parent_cgrp = cgroup_parent(parent_cgrp);
+			}
 		}
 	} else {
 		struct cgroup *tcgrp;
@@ -5982,13 +5985,13 @@ static struct cgroup_subsys_state *css_create(struct cgroup *cgrp,
 	cgroup_idr_replace(&ss->css_idr, css, css->id);
 
 	err = online_css(css);
-	if (err)
-		goto err_list_del;
+	if (err) {
+		percpu_ref_kill(&css->refcnt);
+		return ERR_PTR(err);
+	}
 
 	return css;
 
-err_list_del:
-	list_del_rcu(&css->sibling);
 err_free_css:
 	INIT_RCU_WORK(&css->destroy_rwork, css_free_rwork_fn);
 	queue_rcu_work(cgroup_free_wq, &css->destroy_rwork);
-- 
2.43.0

