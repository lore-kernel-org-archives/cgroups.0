Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008626;
	b=wSE/6oyqa3L53EOoo5ko55u+hPPxBf5K8Bvw8dK3SesybNAT7GtArjt4PDqD+0CU8tIf
	 bQXS79W///qIC+O56ytPs+CWoa4V1Q/lVtxa3nFRBPxV9L0/zMkkzaSwOu22d36Xjr8gJ
	 ffcS5tjHNWt1rcrTpmrEuy+Bo8hR6SagTeIpDnHxASCxdsQEo7Ck8uz+KvUQlsbEAJ2zE
	 5bVZFlOcCQ9taNmPd3xmrnE31D7Xrv1WH5NvmdnyFZ1T4uJNyYJe3MOmXj9dde+ZRk6ai
	 KDthW5FprimJ+9LlH6YJueem65cNidCGk46KrgaKyHNuWEOrhUzJS11qikn93bmCc7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008626;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZtXDSU4ubYEkLdCsMcxARh6gSF3WsRvruFiC/8MEJds=;
	b=Syh3GnFn1gniUQpEAX4N6qbqBbHPTCcuaVfxaJpFyxNQxZmKtXm+aNQGOnZV8P20L553
	 DRGoU+oEONhYefiP/x+3SQSeTgpCVjQVxN9iZYWmRGUnNPVDxWWeh4MZ5gHvpbfzH3vbj
	 TSr8BaqD++w1w3JFiqFn39cPovz5px6cqx9JW7HGwefLpjJKG3iH7HXFBwgLjua4Mzv23
	 Lj5uZWitAMdEsdeSkBFkZKIkU1roE1FqfUs8/kql4QyagXWbRPob+y712Pip8ewwaotML
	 AiQQI7L6kJJ64iyTdrDJiDnEXsTO0xZ2gYSnyMD/cZR8URfBFzvs/yu0bzZv8R4+IDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=DL0lMCMG;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D73A660A262D;
	Fri, 11 Dec 2026 17:03:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D73A660A262D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=DL0lMCMG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797008619;
	bh=ZtXDSU4ubYEkLdCsMcxARh6gSF3WsRvruFiC/8MEJds=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=DL0lMCMGVg2kOlFpnjkwIYrvhLU+GqnSafGFR3R0tdHTvc6keaerX+gfWuAK/Be69
	 HYddfKpSsVpoIX0JtnX/znc/p4uEVY8YEfffySVWOqS3/e+HvxatANirAVukR7e0CM
	 lK2fA/XhO2sZcHjkQ0owbWjbzmpvcegplC6by8mjrAaDAlbxoGrDYQqntnxnirs+j/
	 KMsCVsIg50Z6HOde1Lp89yLCoZ1EDMUr/T+hT4AlTUhkpzkRMlkzhAL0mzf/Fcq787
	 r9RznSJCsk/dP3UDbHR8d3bA2UzYGjWoMqcDzxKtzExZvkWYpdBiBm0Bmt+SCJgOGS
	 570D5XrEmJjAA==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jmGB35mk2zddM;
	Fri, 11 Dec 2026 12:03:39 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: juri.lelli@redhat.com,
	peterz@infradead.org,
	mingo@redhat.com,
	vincent.guittot@linaro.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	tglx@kernel.org,
	anna-maria@linutronix.de,
	frederic@kernel.org,
	will@kernel.org,
	boqun@kernel.org,
	dietmar.eggemann@arm.com,
	rostedt@goodmis.org,
	bsegall@google.com,
	mgorman@suse.de,
	vschneid@redhat.com,
	kprateek.nayak@amd.com,
	luca.abeni@santannapisa.it,
	tommaso.cucinotta@gmail.com,
	mathieu.poirier@linaro.org,
	longman@redhat.com,
	ridong.chen@linux.dev,
	tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com,
	shuah@kernel.org,
	bigeasy@linutronix.de,
	clrkwllms@kernel.org,
	parri.andrea@gmail.com,
	m.szyprowski@samsung.com,
	kayracizmeci@gmail.com,
	weihengqiuu@gmail.com,
	linux-kernel@vger.kernel.org,
	cgroups@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	oleg@redhat.com,
	brauner@kernel.org
Subject: [PATCH v15 19/58] selftests/sched: Skip the hotplug cases of deadline_bw_test under sched_ext
Date: Fri, 11 Dec 2026 12:02:54 -0500
Message-ID: <891f80dba1913f668895b4a2523f45f8c30b0d36.1797008330.git.mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797008330.git.mathieu.desnoyers@efficios.com>
References: <cover.1797008330.git.mathieu.desnoyers@efficios.com>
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

The hotplug cases of deadline_bw_test take a CPU offline, or try to.
A CPU offline ends a sched_ext scheduler that has no
ops.cpu_offline(). hotplug_server skips under sched_ext, so that the
test does not end the user's scheduler. But it only checks for a
scheduler that runs all fair tasks. Its CPU offline would still end a
scheduler that runs only some of them. This was found by reading.

The patch "selftests/sched: Test the root domain rebuild in
deadline_bw_test" adds more hotplug cases later in this series. A
scheduler which is loaded again after the offline still skews their
counts. scx_simple is one: the kernel ends it at the offline, and the
scx_simple loader loads it again. While a sched_ext scheduler is being
enabled or disabled, each CPU counts the bandwidth of both its fair
server and its ext server. So fewer deadline tasks fit. That patch was
run with scx_simple loaded, but without this one. Two of its cases
then measured the free bandwidth in such a window, and failed.

Fix this by skipping all the hotplug cases while any sched_ext
scheduler is loaded. The test cannot tell which callbacks the
scheduler has. hotplug_server then no longer needs its own check.

With the series, every case passed or skipped with scx_simple loaded,
and scx_simple was still enabled at the end. scx_simple runs all fair
tasks, so this run does not test a scheduler that runs only some.

Fixes: 1b3e8ffb2f84 ("selftests/sched: Add a test of SCHED_DEADLINE bandwidth accounting")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
---
 .../sched/deadline/deadline_bw_test.c         | 29 ++++++++++++++-----
 1 file changed, 21 insertions(+), 8 deletions(-)

diff --git a/tools/testing/selftests/sched/deadline/deadline_bw_test.c b/tools/testing/selftests/sched/deadline/deadline_bw_test.c
index 6ff9da964403..3463364e9b46 100644
--- a/tools/testing/selftests/sched/deadline/deadline_bw_test.c
+++ b/tools/testing/selftests/sched/deadline/deadline_bw_test.c
@@ -32,7 +32,8 @@
  * accounting, which clears what an earlier case left.
  *
  * The cases of hp_cases[] run after them, without P. They take CPUs
- * offline. The test skips them if no CPU can go offline.
+ * offline. The test skips them if no CPU can go offline, or while a
+ * sched_ext scheduler is loaded.
  *
  * The server cases change the fair server of a CPU through debugfs, and
  * the test then puts it back.
@@ -3842,6 +3843,15 @@ static int reclaim_switched(void)
 static const char *server_dir = "/sys/kernel/debug/sched/fair_server";
 static uint64_t *server_found;	/* each server's runtime and period */
 
+/* Return 1 if a sched_ext scheduler is loaded, or 0. */
+static int ext_loaded(void)
+{
+	char buf[16];
+
+	return !read_file("/sys/kernel/sched_ext/state", buf, sizeof(buf)) &&
+	       strncmp(buf, "disabled", 8);
+}
+
 /* Return 1 if a sched_ext scheduler runs all fair tasks, or 0. */
 static int ext_switched_all(void)
 {
@@ -4655,10 +4665,6 @@ static int hotplug_server(void)
 {
 	int base, off10, off30;
 
-	if (ext_switched_all()) {
-		ksft_print_msg("a hotplug can end the sched_ext scheduler\n");
-		return KSFT_SKIP;
-	}
 	if (server_set(hp_cpu, SERVER_RUNTIME, SERVER_PERIOD)) {
 		ksft_print_msg("the fair server of CPU %d cannot be set\n", hp_cpu);
 		return KSFT_SKIP;
@@ -4905,7 +4911,7 @@ int main(void)
 {
 	char buf[64];
 	cpu_set_t set;
-	int i;
+	int i, ext;
 
 	ksft_print_header();
 	if (geteuid())
@@ -4942,11 +4948,18 @@ int main(void)
 	server_init();
 	run_p_cases();
 
-	for (i = 1; i < ncpus && hp_cpu < 0; i++) {
+	/*
+	 * A CPU offline can end a sched_ext scheduler, whether it runs all
+	 * fair tasks or not. Leave the user's scheduler running.
+	 */
+	ext = ext_loaded();
+	for (i = 1; i < ncpus && hp_cpu < 0 && !ext; i++) {
 		if (cpu_hotpluggable(top_cpu(i)))
 			hp_cpu = top_cpu(i);
 	}
-	if (hp_cpu < 0)
+	if (ext)
+		ksft_print_msg("a hotplug can end sched_ext: hotplug cases skipped\n");
+	else if (hp_cpu < 0)
 		ksft_print_msg("no CPU hotplug: hotplug cases skipped\n");
 	for (i = 0; i < N_HP_CASES; i++) {
 		if (hp_cpu < 0) {
-- 
2.47.3

