Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797368030;
	b=p/Ax1JVcjgMmZZkyuB5LeOR0i6UkE9jcDFR9C4osTOETs+nJprEHsDJp3Wqjiy5ap/Pi
	 1n6gObRPWZ8HVD/P8SQcbmG1nkatrVPzGyST0Fkmv2vpO6Ydsco13M2rCebUG0TMlPQjf
	 svuH6tC/FbT4ZLfJuW8Sv0IHI/Qzlxxsmy6RkXeauk81jw68/euDtu1xxwMEsOz4Cys4p
	 QcBV7gZ/AcPummjdObRS+h515AZXQ8pxmGL0h1vZuU0e2mZNUmAV5MrVcaHc0RVHU704m
	 Jcv/iyo4pRunxo/T5OPgVKnIwAthec7dkvLOFprks6ONK5mPGM9PmbbAmwcnM3GGB6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797368030;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Mnc7+8rHPjqXif7HhOGzkaAxvpnmf1YOFPrpZGPyxw8=;
	b=1/Xry0ZXka+fVM/8/BI1nSRAKvyDlWtIYQh6pswjUgkE8Q0rdRLpijiZYqdYiW6DB8QH
	 ojOEeUFeo0fXqQK3zl3OZ9TB1zAZL5m1UFFGlG3c544vLgEzPXKz2eOf+Ef/kNofXZSBv
	 Pi3pDiCqACO1Yqzd9pOd2p21irlHq0qj2zrctcTo/2RGfa7X2/HhHIlL/MYxY0e28iEtC
	 Wa1Nv2HEKBIJKLNNxAXQr4DKGrnUh2c/KY5nUbjqA3n9iXaCLj1d9MBF/6QiRpAn8Okws
	 n8bwi1OoF5Ec65WSTmB5jK+nUpY24vmewNuGe3PVjpPXA44G8u3IAvMpivwpqjA44Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AyegddXq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B568D606A69F;
	Tue, 15 Dec 2026 20:53:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AyegddXq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D4B01F01808;
	Tue, 15 Dec 2026 20:53:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797368030;
	bh=Mnc7+8rHPjqXif7HhOGzkaAxvpnmf1YOFPrpZGPyxw8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AyegddXqqRgBUVDF3iHzZnPMcgsign3/2iWWkZiARohuOYrk+goLi+35n0i/Q2BB/
	 o2t67NhpQ9ZSuRe6xYBP3d0IZgx6t0z6uHBldbyc/6vyYTbGO74yMRUDDyGCxzDFWL
	 H5S8qsz1r3LvvAUT3XaNSXJ02Vvc4ytTFlUxYwo4HdHvU3JVLckH7lWex9dTESMvAV
	 zw6AF4LI8ffI3I54iiGqadY00XfS2Q6u3OnLwMAXDkr1XL+/YcpcxyY2S+9OjsQNH7
	 5ClDaitBAEt9Xt7L2JOZE3kXauTiUBkxh9KW34dhQD/XgNScOZnO6EcWGY/WEvjdcL
	 A1L3733EAzyQQ==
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
Subject: [PATCH 07/13] cgroup: Rename the task walking seq_file handlers to cgroup_threads_*()
Date: Tue, 15 Dec 2026 10:53:36 -1000
Message-ID: <20261215205342.1042564-8-tj@kernel.org>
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

cgroup.procs and cgroup.threads share the seq_file handlers which walk
tasks, and they are named after cgroup.procs. Rename them to
cgroup_threads_*() to prepare for cgroup.procs getting handlers of its own.
No functional change.

Signed-off-by: Tejun Heo <tj@kernel.org>
Tested-by: Zhan Xusheng <zhanxusheng@xiaomi.com>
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

