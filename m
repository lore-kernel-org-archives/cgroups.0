Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797039037;
	b=XBxkszvt5eBcnB2549L8E2WotTY5L1PxwCu2iuhafo/aD0nKD/k+xurRL+/XYI99y6gQ
	 NIk+Mpy1I8CkSRO2ACCCmOPy9qTaFXhwkiuyWRESxS3lzwN8DDKE7XeFGdAVF74Etxcyo
	 9M7fMZxEgfICdrw3VQgAQRSpsCM8L1xBlPWoL5b82VhcR7OZGR7ES8H/aPadbKkRszmFG
	 CVZrWwenGnzTEhbIRLJC5NozwhyihSfUI1C3NVZGJQViwrWybggylasM1QZQmQeIs7wOn
	 Ieq96OsPtMy2BoWMQZCa/ZFeuDky+gbtqfgr6dRocUNyqkR4WL6LJRl4Uz+vdsBJAnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797039037;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=lZEVeRMY53egdTIc4vd/FmKqjhqr2uE/w2Q1RiLwiSo=;
	b=zdsQVV62PqbVpOZLfb8ZpdmFmBuBAzYAzhXUEDMD3rtFHV73077rVqqX3I1RaQP7tlHq
	 BElPoCZf0rQeP+46zGgfrMHzV7ztj72YCCJL6ynhbNkT/hebCCLY6vGw535CknDHIOGyT
	 cu3UFXznVNYwZKVxv91W2eoJBeP3DtwEmxPDiea6aLedhoCfIAJqV/iInsVys5H7GWaC3
	 UoQq2D1oIOo7+bYC/F1kF2tIy92/nfAYly6Ly2h1FUpFrr9lY5Ryg6zTVq0VYcQjJ1Ebi
	 4IH6ksWMfnhTjlwanCuXeO/nbP7jb9n5dTG82tIMDuaHjmTRBMW5qLLULtLwLRQdjkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hyaR0NuT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06E26606A680;
	Sat, 12 Dec 2026 01:30:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hyaR0NuT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7EF671F01566;
	Sat, 12 Dec 2026 01:30:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797039036;
	bh=lZEVeRMY53egdTIc4vd/FmKqjhqr2uE/w2Q1RiLwiSo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hyaR0NuTzH0n5siouUZeO1QzalwYCOJX5aQBbmchWcvz6GQ90RWy5tf8Z+J8GFAhD
	 NsTBt6Eamcg7CmvinxNo3oMzcTfmtBgWfJ4HYzAK6AG39fys7nBu7v5fueA21ArR5H
	 hWrfda5fScaNGLDT0Ouijn1gfMAJspbm6Lf0yHjsu+DWLKQxGqM9mQdqND8FxjQ+qp
	 JjZel9DoWyIVyP20Agf8yelrfnJoDinmCbPO9bQFVbW96WaKCvgVOaIACk2w3bCn5B
	 JPRxqpeNPRFQIxLJF5nWEUwo4SxQy/uaBcgTs0ntiOY3BHmoG/UxvPqWqO7QCAzAz/
	 DAvMus1rvYxFg==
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
Subject: [PATCH 07/13] cgroup: Rename the task walking seq_file handlers to cgroup_threads_*()
Date: Fri, 11 Dec 2026 15:30:22 -1000
Message-ID: <20261212013028.2105011-8-tj@kernel.org>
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

cgroup.procs and cgroup.threads share the seq_file handlers which walk
tasks, and they are named after cgroup.procs. Rename them to
cgroup_threads_*() to prepare for cgroup.procs getting handlers of its own.
No functional change.

Signed-off-by: Tejun Heo <tj@kernel.org>
---
 kernel/cgroup/cgroup.c | 28 +++++++++++++---------------
 1 file changed, 13 insertions(+), 15 deletions(-)

diff --git a/kernel/cgroup/cgroup.c b/kernel/cgroup/cgroup.c
index d5618f6c5552..a6816c01550c 100644
--- a/kernel/cgroup/cgroup.c
+++ b/kernel/cgroup/cgroup.c
@@ -5635,7 +5635,7 @@ void css_task_iter_end(struct css_task_iter *it)
 		put_task_struct(it->cur_task);
 }
 
-static void cgroup_procs_release(struct kernfs_open_file *of)
+static void cgroup_threads_release(struct kernfs_open_file *of)
 {
 	struct cgroup_file_ctx *ctx = of->priv;
 
@@ -5643,7 +5643,7 @@ static void cgroup_procs_release(struct kernfs_open_file *of)
 		css_task_iter_end(&ctx->procs.iter);
 }
 
-static void *cgroup_procs_next(struct seq_file *s, void *v, loff_t *pos)
+static void *cgroup_threads_next(struct seq_file *s, void *v, loff_t *pos)
 {
 	struct kernfs_open_file *of = s->private;
 	struct cgroup_file_ctx *ctx = of->priv;
@@ -5654,8 +5654,7 @@ static void *cgroup_procs_next(struct seq_file *s, void *v, loff_t *pos)
 	return css_task_iter_next(&ctx->procs.iter);
 }
 
-static void *__cgroup_procs_start(struct seq_file *s, loff_t *pos,
-				  unsigned int iter_flags)
+static void *__cgroup_threads_start(struct seq_file *s, loff_t *pos, unsigned int iter_flags)
 {
 	struct kernfs_open_file *of = s->private;
 	struct cgroup *cgrp = seq_css(s)->cgroup;
@@ -5677,7 +5676,7 @@ static void *__cgroup_procs_start(struct seq_file *s, loff_t *pos,
 	} else
 		return it->cur_task;
 
-	return cgroup_procs_next(s, NULL, NULL);
+	return cgroup_threads_next(s, NULL, NULL);
 }
 
 static void *cgroup_procs_start(struct seq_file *s, loff_t *pos)
@@ -5693,11 +5692,10 @@ static void *cgroup_procs_start(struct seq_file *s, loff_t *pos)
 	if (cgroup_is_threaded(cgrp))
 		return ERR_PTR(-EOPNOTSUPP);
 
-	return __cgroup_procs_start(s, pos, CSS_TASK_ITER_PROCS |
-					    CSS_TASK_ITER_THREADED);
+	return __cgroup_threads_start(s, pos, CSS_TASK_ITER_PROCS | CSS_TASK_ITER_THREADED);
 }
 
-static int cgroup_procs_show(struct seq_file *s, void *v)
+static int cgroup_threads_show(struct seq_file *s, void *v)
 {
 	seq_printf(s, "%d\n", task_pid_vnr(v));
 	return 0;
@@ -5824,7 +5822,7 @@ static ssize_t cgroup_procs_write(struct kernfs_open_file *of,
 
 static void *cgroup_threads_start(struct seq_file *s, loff_t *pos)
 {
-	return __cgroup_procs_start(s, pos, 0);
+	return __cgroup_threads_start(s, pos, 0);
 }
 
 static ssize_t cgroup_threads_write(struct kernfs_open_file *of,
@@ -5845,19 +5843,19 @@ static struct cftype cgroup_base_files[] = {
 		.name = "cgroup.procs",
 		.flags = CFTYPE_NS_DELEGATABLE,
 		.file_offset = offsetof(struct cgroup, procs_file),
-		.release = cgroup_procs_release,
+		.release = cgroup_threads_release,
 		.seq_start = cgroup_procs_start,
-		.seq_next = cgroup_procs_next,
-		.seq_show = cgroup_procs_show,
+		.seq_next = cgroup_threads_next,
+		.seq_show = cgroup_threads_show,
 		.write = cgroup_procs_write,
 	},
 	{
 		.name = "cgroup.threads",
 		.flags = CFTYPE_NS_DELEGATABLE,
-		.release = cgroup_procs_release,
+		.release = cgroup_threads_release,
 		.seq_start = cgroup_threads_start,
-		.seq_next = cgroup_procs_next,
-		.seq_show = cgroup_procs_show,
+		.seq_next = cgroup_threads_next,
+		.seq_show = cgroup_threads_show,
 		.write = cgroup_threads_write,
 	},
 	{
-- 
2.56.1

