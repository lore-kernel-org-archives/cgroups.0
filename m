Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259518;
	b=jrUrWwQ51gPubkJP+ThhE5lr2CNA1IKUJy1yucqqOigdmycJhqGD8MRcOHQpu5FkVHmm
	 YhGr6iufoTFbpkUE4XiDX9cfxzvokI9LPJIrriJzGWid5nIT0NhLCQqUKt7mo8/yag4VI
	 O7QxRd/cxkukuMfsHraOQ/irCaxcvZRto6dDdORvxs6Gn31CDdziktX5YdMIR6IbxEQbo
	 1FM6Tu+X2vekUIm1oC0ytyDVUj2SMPb3IanL14ptULnfPHeErWXt6tvDIi08TSvQNl04V
	 b7VAFxS5yMVZ4HjJbS/tGMH7kHvensk66JsMByqeTK8QVNvdmprmtRY9QdoVCfdNuqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259518;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZtXDSU4ubYEkLdCsMcxARh6gSF3WsRvruFiC/8MEJds=;
	b=1UaEWMmh7FZrQ/QD5Rs9o0YHFoHLGyrnKSO4TBFePw+w7j5T7Ho6cuULge6FMV6+Rs+0
	 avVyno6Iw9sa49y3FBkTxECIVxjO9CD6o7fKIOlOR4vKcDr7m/f9fHca0o9ziH6GLAk/p
	 kFgOsfsdIyWmlRtF+4wR4P137MhVogFkf/e/uRaAq0yY7kH2qMkDM+VvS9BxSJpNiD9Nf
	 wmrZoogq24fbO0gyB1CcDjWvbCBPZyCUleHFNe0tqK5q5rrrWfYizkAXb0V7lQ8woyQ0E
	 hjEWlOqOhSkOdUjud1u0PcSjKA6W+NVkMw0XlFsmpPokqIR9fu6C39OYnvJ/v4JVvIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=cscsqERt;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E96A060A6F66;
	Mon, 14 Dec 2026 14:45:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E96A060A6F66
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=cscsqERt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797259514;
	bh=ZtXDSU4ubYEkLdCsMcxARh6gSF3WsRvruFiC/8MEJds=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=cscsqERtGKSa1aBOuxV/DSlBqHZMqkWAlwFveMRzdPSQYphrrerIMlYXEy1vEj63b
	 e26Jd+kIlzYwMzc4ZKeXCIP66mp2g1XYI7Yn5AD5XWzvnfRs/k8YzLkMzsr3nDMkk9
	 UxoTvVhngl9ga7IplV90qkNUVqc4DOi+zVL6jGIIhoVqftw/XQPCXiBsBj2QjtOiJj
	 PtdyJ0uFnYviXNTBLn+2I2Tfgso61AAQZMrwscf+1QlZrBUT/XIEBb44KptGrn1AIz
	 MBR3oBy6L5I7TMJ3nOeTiVH4F2snfdM5ILcaRlPn2j7U8VEEKtEUD4JDhesS9E3Gn1
	 1dnS0Ut0YdgAw==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jp2yy2r50zgR4;
	Mon, 14 Dec 2026 09:45:14 -0500 (EST)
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
Subject: [PATCH v16 19/58] selftests/sched: Skip the hotplug cases of deadline_bw_test under sched_ext
Date: Mon, 14 Dec 2026 09:44:30 -0500
Message-ID: <4b0096f4c65da1ed509bdaf0b617a50952f79ab4.1797258820.git.mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
References: <cover.1797258819.git.mathieu.desnoyers@efficios.com>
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

