Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797732193;
	b=LlMVWLfrMEHvto1A+A5+8lJosfZ0+cVtg5xXykctmSKSDw2bjzdnlQFwdFRnUWXurM6r
	 yJTa5bLUfjJSuFCJpFxzUEtwTQdgas2S7zSNqy4Fm75pIfc1DKCCaF6ijvrl46u9OLkqR
	 Op+NXR2QodFHPOkJQJgCN13BVX1Z4A26/6B16QjpfLccSsFbu8hUP/6a/F7xAnTf3U0xF
	 8k9bknI3Oq2ROVUXxI7hH4kpbliEKoF+Q0eoY7K0Wa0qeTp5H79MjceffOLPAvBrXOoQ3
	 EqWsE6jEPchW+vifQRlM6oQONfPnZV5G7hKNEHxzkVGpUo4B7PRvXITcXi6UVPzWugA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797732193;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QsLOSfSON8izL+YEb17DPtpMXcLmRY5TNqKvJfMepsk=;
	b=YnU9t6Xd7otk1jh4qeG5jP9JZAOGgcXCO7UJyyo8pOBCLAuiXBOZNZo1PphkJwVdCo4b
	 xFq04YUnPOlEzyrc20lyOmlCa3WQ4kdGsDTHYuxln5s8JmWDVk36gE2HVtY7XIzlIUi4w
	 X1THSUcsydgV9xvSnKuqsi3oyJfAUTC+jP7i7ecHyKp1sGlGI4W6a1cpoyW+DCoT7s4z/
	 VutEjKMR2UDeSUJ/07CHT0/7OzJdLcx3/Mdut2W+w7OskTjMbPpKGGlIirrifMhpat2LX
	 C6gkWkCsjekfd67x4YaurupOoelCSap4Rrt1k9oWJ6qmG+V0XRxHAZUEJPkNmF1GqYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=c8ByO+vZ;
	arc=none smtp.remote-ip=95.215.58.200
Received: from mta1.migadu.com (out-200.mta1.migadu.com [95.215.58.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7BE8606A32F
	for <cgroups@vger.kernel.org>; Sun, 20 Dec 2026 02:03:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7BE8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=c8ByO+vZ
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=xdJ7dPFSMAnEooEhw1ePEYgI24JvCZITGK6D4zfZA48=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797732190; v=1; x=1798336990;
 b=c8ByO+vZxrjAkC5BRlbqHWezAMbQhmwNoPDHnYty/8DM9CAkvktSnF/ma/lS9ryOEGUW7w9l
 zjUTUo2U4VbjLKonfvbjzpGdsbExzBrm1zddgaLrYReE0iUMBVPRgCmzdMx/FvF2WyOzrzXm39K
 UwvcEJY03vuvda7NJ7P+31ds=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id c8935f1279685523;
	Sun, 20 Dec 2026 02:03:10 +0000
X-Mizu-Trace-ID: c8935f1279685523
X-Migadu-Flow: FLOW_OUT
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Tejun Heo <tj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Koutny <mkoutny@suse.com>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Christian Brauner <brauner@kernel.org>,
	Oleg Nesterov <oleg@redhat.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Suren Baghdasaryan <surenb@google.com>,
	"T . J . Mercier" <tjmercier@google.com>,
	Usama Arif <usama.arif@linux.dev>,
	Meta kernel team <kernel-team@meta.com>,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Chris Down <chris@chrisdown.name>
Subject: [PATCH v5 4/8] selftests/cgroup: test cgroup.kill in and below a threaded cgroup
Date: Sat, 19 Dec 2026 18:02:36 -0800
Message-ID: <20261220020240.1706607-5-shakeel.butt@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261220020240.1706607-1-shakeel.butt@linux.dev>
References: <20261220020240.1706607-1-shakeel.butt@linux.dev>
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

Check that writing cgroup.kill in a threaded cgroup fails with EOPNOTSUPP
and kills nothing, and that the thread root can still kill a process whose
thread was moved into the threaded cgroup.

This is existing behavior. The next patches change how cgroup.kill checks
for threaded cgroups, and this test shows that the behavior stays the
same.

Also check that cgroup.kill fails with EOPNOTSUPP in invalid domains: a
thread root that became an invalid domain when its parent turned
threaded, with a thread from outside in its threaded child, and an empty
domain below a thread root. This test fails without "cgroup: refuse
cgroup.kill in invalid domain cgroups".

Both tests build their cgroups under a parent cgroup of their own and
wait for the child process to show up in it. So they also work when the
cgroup2 root isn't the real root, for example in a cgroup namespace, and
when cg_run_nowait() falls back to fork().

Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>
Signed-off-by: Shakeel Butt <shakeel.butt@linux.dev>
---
 tools/testing/selftests/cgroup/test_kill.c | 142 +++++++++++++++++++++
 1 file changed, 142 insertions(+)

diff --git a/tools/testing/selftests/cgroup/test_kill.c b/tools/testing/selftests/cgroup/test_kill.c
index 756bc7193d4b..87b50dbeb4ec 100644
--- a/tools/testing/selftests/cgroup/test_kill.c
+++ b/tools/testing/selftests/cgroup/test_kill.c
@@ -471,6 +471,146 @@ static int test_cgkill_exited_leader_migrated(const char *root)
 	return ret;
 }
 
+/*
+ * cgroup.kill is refused in a threaded cgroup, as killing is directed at
+ * whole processes. The thread root can still kill a process whose thread
+ * was moved into the threaded cgroup.
+ */
+static int test_cgkill_threaded(const char *root)
+{
+	char *parent = NULL, *threaded = NULL;
+	int ret = KSFT_FAIL;
+	pid_t pid = -ESRCH;
+
+	parent = cg_name(root, "cg_test_kill_thread_root");
+	if (!parent)
+		goto cleanup;
+
+	threaded = cg_name(parent, "threaded");
+	if (!threaded)
+		goto cleanup;
+
+	if (cg_create(parent) || cg_create(threaded))
+		goto cleanup;
+
+	if (cg_write(threaded, "cgroup.type", "threaded"))
+		goto cleanup;
+
+	pid = cg_run_nowait(parent, child_fn, NULL);
+	if (pid < 0 || cg_wait_for_proc_count(parent, 1))
+		goto cleanup;
+
+	if (cg_write_numeric(threaded, "cgroup.threads", pid))
+		goto cleanup;
+
+	if (cg_write(threaded, "cgroup.kill", "1") != -EOPNOTSUPP)
+		goto cleanup;
+
+	/*
+	 * The refused write must not kill the child. A SIGKILL from it would
+	 * end the child well within this delay.
+	 */
+	usleep(100000);
+	if (waitpid(pid, NULL, WNOHANG)) {
+		pid = -ESRCH;
+		goto cleanup;
+	}
+
+	if (cg_kill_wait(parent))
+		goto cleanup;
+
+	if (cg_read_strcmp_wait(parent, "cgroup.events", "populated 0\n"))
+		goto cleanup;
+
+	ret = KSFT_PASS;
+
+cleanup:
+	if (pid > 0) {
+		kill(pid, SIGKILL);
+		wait_for_pid(pid);
+	}
+	if (threaded)
+		cg_destroy(threaded);
+	if (parent)
+		cg_destroy(parent);
+	free(threaded);
+	free(parent);
+	return ret;
+}
+
+/*
+ * cgroup.kill also fails in an invalid domain. Once a turns threaded, its
+ * child b, a thread root, becomes an invalid domain, and b's threaded child c
+ * joins the domain of a's parent. A thread of a process outside of a can then
+ * join c, and killing b would kill that whole process. A domain below a thread
+ * root, such as x, is an invalid domain too.
+ */
+static int test_cgkill_below_threaded(const char *root)
+{
+	char *parent = NULL, *a = NULL, *b = NULL, *c = NULL, *x = NULL;
+	int ret = KSFT_FAIL;
+	pid_t pid = -ESRCH;
+
+	parent = cg_name(root, "cg_test_kill_below_threaded");
+	if (!parent)
+		goto cleanup;
+
+	a = cg_name(parent, "a");
+	b = cg_name(parent, "a/b");
+	c = cg_name(parent, "a/b/c");
+	x = cg_name(parent, "x");
+	if (!a || !b || !c || !x)
+		goto cleanup;
+
+	if (cg_create(parent) || cg_create(a) || cg_create(b) ||
+	    cg_create(c) || cg_create(x))
+		goto cleanup;
+
+	if (cg_write(c, "cgroup.type", "threaded") ||
+	    cg_write(a, "cgroup.type", "threaded"))
+		goto cleanup;
+
+	pid = cg_run_nowait(parent, child_fn, NULL);
+	if (pid < 0 || cg_wait_for_proc_count(parent, 1))
+		goto cleanup;
+
+	if (cg_write_numeric(c, "cgroup.threads", pid))
+		goto cleanup;
+
+	if (cg_write(b, "cgroup.kill", "1") != -EOPNOTSUPP)
+		goto cleanup;
+
+	if (cg_read_strcmp(x, "cgroup.type", "domain invalid\n") ||
+	    cg_write(x, "cgroup.kill", "1") != -EOPNOTSUPP)
+		goto cleanup;
+
+	/* As in test_cgkill_threaded(), the refused writes must not kill. */
+	usleep(100000);
+	if (waitpid(pid, NULL, WNOHANG)) {
+		pid = -ESRCH;
+		goto cleanup;
+	}
+
+	ret = KSFT_PASS;
+
+cleanup:
+	if (pid > 0) {
+		kill(pid, SIGKILL);
+		wait_for_pid(pid);
+	}
+	cg_destroy(x);
+	cg_destroy(c);
+	cg_destroy(b);
+	cg_destroy(a);
+	cg_destroy(parent);
+	free(x);
+	free(c);
+	free(b);
+	free(a);
+	free(parent);
+	return ret;
+}
+
 #define T(x) { x, #x }
 struct cgkill_test {
 	int (*fn)(const char *root);
@@ -482,6 +622,8 @@ struct cgkill_test {
 	T(test_cgkill_clone_into_killed),
 	T(test_cgkill_exited_leader),
 	T(test_cgkill_exited_leader_migrated),
+	T(test_cgkill_threaded),
+	T(test_cgkill_below_threaded),
 };
 #undef T
 
-- 
2.53.1-Meta

