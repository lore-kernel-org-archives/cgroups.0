Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=130.117.225.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798518468;
	b=SZxpEQUVlEeW6vXL4pPmpv3YgYVL6rLE0OYDbuW/jwXtGOJXido/GP3qx6Unv6myMY/0
	 0KL0U579neKCVgrAMBvJj35QmHt5Q8SlERI6x0p9X17oeKEWrpIgeDBw8x7Su7G1e7eT3
	 tiZe74hmh1mQJYGEhwkPe50EEhBLYOKRIKhIIG/nsvJcTjItFm+wArrP3cSzTT6LJ8IlN
	 uOpr0lZQkrlNn0fW2b9FBb4XtxeSWk1KBNds0mErPHtfolQ7hVCzmR/zEvoM6KGUpk8fd
	 K9OgxRr0ZHxoVsX25AdWxYlBwNGWp2gLLDFrz9YYpEA5gmdbeARs4yA6MBcZ2YuDNQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798518468;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=MozgqJKJZMgaN5Lp6NoHUKYVnQ3AOgC5g4EM0d6smL8=;
	b=NLkNBQGtlq8yBxWmCotEEOeUQNeOnGtyi/pWtooGLoZHnX9nF6RDiFr73U6/j6JDH0uD
	 LcOxZMwcHjnfhES8rcVn64JqLCx/tbxOqLvuznl3KFaoXVQCbY2N0UyrSl77fghzYKvbX
	 BmAe0sGTSSFQXk2WU7+MJqU7q5nI8zUazRpuu4Q6rvw9kKKzsRFMkaq+xkuWqCL1GaDLi
	 41h7ZNJIl1HL9n+8mlmHupvzU2abo8hmdbdBzgK4QhIdHeRd+wMfFc6yMi7xQK4ypo9pp
	 QXjhQZPRoD41fPOZMeEcxwQ0Ff9L0dWxjZ+liARZitzKOUOJXcUWJVc2TKM/DHhmAcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=virtuozzo.com;
	spf=pass smtp.mailfrom=virtuozzo.com;
	dkim=pass header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=relay header.b=oDr6TWDQ;
	arc=none smtp.remote-ip=130.117.225.111
Received: from relay.virtuozzo.com (relay.virtuozzo.com [130.117.225.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 163C9606A330;
	Tue, 29 Dec 2026 04:27:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 163C9606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=virtuozzo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=virtuozzo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=relay header.b=oDr6TWDQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=virtuozzo.com; s=relay; h=MIME-Version:Message-ID:Date:Subject:From:
	Content-Type; bh=MozgqJKJZMgaN5Lp6NoHUKYVnQ3AOgC5g4EM0d6smL8=; b=oDr6TWDQb/bT
	rlL+bL+IQ2XuSYkdlMA34zcytQc+BbGbGBfqAXZIF/U+Lt9zOwtRUbIM6Zu+f6j72nbqp47Y0YuD4
	X7EeT5o+I1FhF7y34Ze7qYCAu0dypxtuuRiB/MyOECFq/vUbO69u4dLZ9aLHRdz/mIIJIPtL1xzpn
	8ugpMu6afDKBUzH/OAE//VGeIdvdFJiGjItS0BjpCyZLmeYxlixAYT+S3cS07VHo3Rxhq9GgsbKFm
	tql7Z+BdnHvFJU2h/HPAxPewcbRuyB8jCUXiI9ALBJQIYplHfVyF6xZeJ31epFZarTgAx6pz+e5Pj
	HmlCCoFnWkqjW/GbZcm+2A==;
Received: from ch-vpn.virtuozzo.com ([130.117.225.6] helo=LekKit-T14)
	by relay.virtuozzo.com with esmtp (Exim 4.96)
	(envelope-from <eva.kurchatova@virtuozzo.com>)
	id 1xiOo0-00FSCi-2P;
	Tue, 29 Dec 2026 05:27:35 +0100
From: Eva Kurchatova <eva.kurchatova@virtuozzo.com>
To: Tejun Heo <tj@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>,
	Shuah Khan <shuah@kernel.org>,
	David Vernet <void@manifault.com>
Cc: linux-kernel@vger.kernel.org,
	Eva Kurchatova <eva.kurchatova@virtuozzo.com>,
	cgroups@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH] selftests/cgroup: Pin the hogs of test_cpucg_weight_overprovisioned
Date: Tue, 29 Dec 2026 06:27:18 +0200
Message-ID: <20261229042737.4185443-1-eva.kurchatova@virtuozzo.com>
X-Mailer: git-send-email 2.98.0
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

The test runs one hog thread per CPU in each of three cgroups weighted
1:2:3 and expects their CPU time in the same ratio. That holds when
each CPU runs one hog of every cgroup. On a NUMA machine the load
balancer leaves them less evenly spread, and the heaviest cgroup can
fall short of the tolerance.

Pin the hogs of each cgroup one per CPU: the test checks the weights,
not the load balancer.

Fixes: 6376b22cd0a3 ("cgroup: Add test_cpucg_weight_overprovisioned() testcase")
Signed-off-by: Eva Kurchatova <eva.kurchatova@virtuozzo.com>
---
 tools/testing/selftests/cgroup/test_cpu.c | 31 +++++++++++++++++++----
 1 file changed, 26 insertions(+), 5 deletions(-)

diff --git a/tools/testing/selftests/cgroup/test_cpu.c b/tools/testing/selftests/cgroup/test_cpu.c
index 3456e3e988c6..7f8367baf02b 100644
--- a/tools/testing/selftests/cgroup/test_cpu.c
+++ b/tools/testing/selftests/cgroup/test_cpu.c
@@ -7,6 +7,7 @@
 #include <sys/wait.h>
 #include <errno.h>
 #include <pthread.h>
+#include <sched.h>
 #include <stdio.h>
 #include <time.h>
 #include <unistd.h>
@@ -31,6 +32,7 @@ struct cpu_hog_func_param {
 	int nprocs;
 	struct timespec ts;
 	enum hog_clock_type clock_type;
+	bool pin;
 };
 
 /*
@@ -137,7 +139,13 @@ static int hog_cpus_timed(const char *cgroup, void *arg)
 	struct timespec ts_run = param->ts;
 	struct timespec ts_remaining = ts_run;
 	struct timespec ts_start;
-	int i, ret;
+	pthread_attr_t attr;
+	cpu_set_t cpus, one;
+	int i, ret, cpu = -1;
+	/* Unpinned, as before, where the mask does not fit in a cpu_set_t */
+	bool pin = param->pin && !sched_getaffinity(0, sizeof(cpus), &cpus);
+
+	pthread_attr_init(&attr);
 
 	ret = clock_gettime(CLOCK_MONOTONIC, &ts_start);
 	if (ret != 0)
@@ -146,7 +154,18 @@ static int hog_cpus_timed(const char *cgroup, void *arg)
 	for (i = 0; i < param->nprocs; i++) {
 		pthread_t tid;
 
-		ret = pthread_create(&tid, NULL, &hog_cpu_thread_func, NULL);
+		/* One hog per allowed CPU, in turn */
+		if (pin) {
+			do
+				cpu = (cpu + 1) % CPU_SETSIZE;
+			while (!CPU_ISSET(cpu, &cpus));
+			CPU_ZERO(&one);
+			CPU_SET(cpu, &one);
+			ret = pthread_attr_setaffinity_np(&attr, sizeof(one), &one);
+			if (ret != 0)
+				return ret;
+		}
+		ret = pthread_create(&tid, &attr, &hog_cpu_thread_func, NULL);
 		if (ret != 0)
 			return ret;
 	}
@@ -375,7 +394,8 @@ run_cpucg_weight_test(
 	return ret;
 }
 
-static pid_t weight_hog_ncpus(const struct cpu_hogger *child, int ncpus)
+static pid_t weight_hog_ncpus(const struct cpu_hogger *child, int ncpus,
+			      bool pin)
 {
 	long usage_seconds = 10;
 	struct cpu_hog_func_param param = {
@@ -385,13 +405,14 @@ static pid_t weight_hog_ncpus(const struct cpu_hogger *child, int ncpus)
 			.tv_nsec = 0,
 		},
 		.clock_type = CPU_HOG_CLOCK_WALL,
+		.pin = pin,
 	};
 	return cg_run_nowait(child->cgroup, hog_cpus_timed, (void *)&param);
 }
 
 static pid_t weight_hog_all_cpus(const struct cpu_hogger *child)
 {
-	return weight_hog_ncpus(child, get_nprocs());
+	return weight_hog_ncpus(child, get_nprocs(), true);
 }
 
 static int
@@ -437,7 +458,7 @@ static int test_cpucg_weight_overprovisioned(const char *root)
 
 static pid_t weight_hog_one_cpu(const struct cpu_hogger *child)
 {
-	return weight_hog_ncpus(child, 1);
+	return weight_hog_ncpus(child, 1, false);
 }
 
 static int
-- 
2.56.1

