Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796859842;
	b=M9E5BKMZwdjiDkDEzw6o/dgn5NcxptXGmLyM7xLjhtdO/lmxaeZ144jf697pitzl+WJC
	 LoU9mo5GI5iMqVg6LuUO1yMPxibwCoAJVFtsTZRFyuikzIgPBKhSQOkpG64w6yRMABo9I
	 aV0nEO0Z87knwf9EqpXhywVxjpgdGlL69MBbUZ/8mcXfVD6ciJaDlFFuB5+GhVW4wXK61
	 N/adJkETm3zAcwNY/EwYKQAB1p7TVoPwT+qwlV+HnK0u9zCfxF0msAIRXJmwUc1LT4sYZ
	 bME0qVRH7q7mhLjwvmtLVFp7YumSfDDhFM3VpGJqOz8eqOxtA0t3I4zZRsqfWKchc9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796859842;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=M7dnrj2lnfk6rIFFmtvRjEVusHkZo2l9ZWLejuenhbI=;
	b=ayalQmMNZpfqist/ECWWVkCSpQ8H6//9C6qOG8S7yRgs9cGrwEFu1Kc9KwRG5+9Z/m54
	 55sddhveyVsd4FOcKSVlHAeY2XiK5AmHCFJ2FeeKVfijZZuGtxXMtMCklz8Yx/fnaXwxM
	 2MJiTi8wFr/lH7oqGGisLCGZbZJUBgkJXJPalaEU0dMiGNY6MTmOHEMF9Tfh8xQJcZkNH
	 cE2roGeSiu4cZT127hhRsPjhVbGe+avgVuBFewue1LgHTshuJlAmxEurZTjJapFFmDjQM
	 VMxkhvHMZwLJoZloJ89zHrxXr2MW7aRTkE2I15RxieRYbz+xg76i8PFFCe5viR5SCqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EY+DP1JD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD8AC606A330;
	Wed,  9 Dec 2026 23:44:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EY+DP1JD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8CFB61F00A07;
	Wed,  9 Dec 2026 23:44:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796859842;
	bh=M7dnrj2lnfk6rIFFmtvRjEVusHkZo2l9ZWLejuenhbI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EY+DP1JDjB1yyNfKGkh0/sfxf5wOqYBMbjigTa79MUjufEGAUunIZLim8YxFjyLBq
	 82pSDNkF1nLbw5qy8EomPXip0WnbWM8U/dP/XWUrOYacTyM641V+zrgTgbgk0aEU0M
	 Iqf+AXlkItbHZPYjSIwHGJ4/VWpIOmI2JcD5EBlgtmt8W3KVRR0Dn0G8bYAzsY5fG6
	 BbBEix7JOUwLJinvCFHB+UwXVK2/J5PkZiCZEkBiRvsdyoQfEmbiFv3v+ps9Deok3E
	 LhKxWIq3Rv+beZU0sFrWrA8O//l6EnKWqP4XJJC4KSsd+/c3cCUK7je5bAPS02Xu7d
	 WKT++EabQH9Gg==
From: Tejun Heo <tj@kernel.org>
To: Johannes Weiner <hannes@cmpxchg.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>
Cc: cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Tejun Heo <tj@kernel.org>,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH 4/2] cgroup: Drop the task iterator's css_sets at the end of the walk
Date: Wed,  9 Dec 2026 13:44:00 -1000
Message-ID: <20261209234400.2077422-2-tj@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209221939.1602535-1-tj@kernel.org>
References: <20261209221939.1602535-1-tj@kernel.org>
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

A css_task_iter holds a reference on the css_set it is walking, and on the
domain css_set for a threaded walk, until css_task_iter_end(). For
cgroup.procs and cgroup.threads that is when the file is closed, so a file
which was read to the end keeps the last css_set of the walk for as long as
it stays open.

That didn't matter while a cgroup had one css_set. Now that a migration
moves tasks only to css_sets created for it, a css_set which all tasks have
left can stay behind, empty, because of an open file, and every later walk
of the cgroup has to skip it under css_set_lock.

Drop both css_sets when the walk reaches the end. Nothing uses them past
that point, and css_task_iter_end() already handles an iterator which holds
none.

This covers most of the cases. Readers of these files read them to the end,
and in-kernel users end the iterator right after the walk. A css_set stays
held only by a file which is left open in the middle of a walk, which takes
a reader that stopped after a partial read of a cgroup with more tasks than
fit in its buffer.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Signed-off-by: Tejun Heo <tj@kernel.org>
---
 kernel/cgroup/cgroup.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/kernel/cgroup/cgroup.c b/kernel/cgroup/cgroup.c
index 6b8bbac081d2..5a6074448926 100644
--- a/kernel/cgroup/cgroup.c
+++ b/kernel/cgroup/cgroup.c
@@ -5373,6 +5373,21 @@ static void css_task_iter_advance_css_set(struct css_task_iter *it)
 	}
 	if (!cset) {
 		it->task_pos = NULL;
+		/*
+		 * The walk is over. Drop the css_sets now as the iterator may
+		 * stay around for long, e.g. in an open cgroup.procs file
+		 * which was read to the end, and would keep them from being
+		 * freed.
+		 */
+		if (it->cur_cset) {
+			list_del(&it->iters_node);
+			put_css_set_locked(it->cur_cset);
+			it->cur_cset = NULL;
+		}
+		if (it->cur_dcset) {
+			put_css_set_locked(it->cur_dcset);
+			it->cur_dcset = NULL;
+		}
 		return;
 	}
 	it->task_pos = it->cur_tasks_head->next;
-- 
2.56.1

