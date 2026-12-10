Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796929143;
	b=TwiKZSyWgdB8wurYNx6tSi41i8jFNeQ1kYbt/JjHWP/2JSrxiOgJiKRZyiyXdgQY1mLH
	 xXZOPYgSWoKR7EzuUqX1BF+wqjjrhRI7qbjUYpL+kb9RU85WqyuC1NI6npTG+QTtdxxQF
	 KSUnwF5oG0BU8zWKYCdttGsZslmu4it650czbO8cJQDgQakNxGSdNCdniVmv0KJznOlut
	 YsB6jCdbUzIaVxlYGLIoB8qfC23vTR1Ifqbk7iIGdP0kxvFVoQQfm4EPQP2kpZ5Iwt7aT
	 HXUI4x0NdqWmcX0oUI9XwNgL7dVzxH2sUvjKhNkSzjazhSss8/DTiSIn+SnUhH5TKGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796929143;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=49GkdNmzryjSr/e2F4/vImW6QTXVqy47BRvAUPohtSU=;
	b=DXvbxihBM24EhqDX1lgWsJaCQJtaU+9zzQPs/8EGiqqSDl1YIRu+fHOtikMn/tLPfGCs
	 gsuNOIdkHvBaMqXqm6ZIGPnM0HDVq5TbSUbJZ2XmUjTsGDYLgjDZga6M4owLZdabZALdX
	 msgsi0Nhmp63rkbvL3lxaaWMUFP5DgZEi/BpPs9xkaHK5fdc1+kxod0JyC3kifsFb8Wtv
	 e/+OAqNuOunaaCU8Tf7Wn9RE07wTyd5fcVSitIdW0BdYees0b9iP0B9i2ZTZwV4vwvel2
	 z0uB70R1QMO37faaNT3YrCyk/csta77cReE5WTRr2uQu9yLZFolMr0Judai5BRETqpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NHquYusa;
	arc=none smtp.remote-ip=74.125.227.131
Received: from mail-pj2-f3.google.com (mail-pj2-f3.google.com [74.125.227.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1E37606A31A
	for <cgroups@vger.kernel.org>; Thu, 10 Dec 2026 18:59:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1E37606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NHquYusa
Received: by mail-pj2-f3.google.com with SMTP id 98e67ed59e1d1-3b509dc9d79so20658a91.1
        for <cgroups@vger.kernel.org>; Thu, 10 Dec 2026 10:59:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796929142; x=1797533942; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=49GkdNmzryjSr/e2F4/vImW6QTXVqy47BRvAUPohtSU=;
        b=NHquYusayLWrEELzN8JgASJWsR2B85hD9AAm2DMM3oXwzPMiVXYkcwlbDRGpLVcaGA
         O0z9RMHapNElxHM/fvCeg87CoGPViAflCwZVCWLtCd3j+YIC9IAbHaRkrFQDFQwNsJa8
         Klwt1evHhG3vE0ILy/hORQlEurVWJe3zxJvhhR/LKy2rqQ7I3XC+IUeVHDZahxisds3N
         uNU966gXcTG9a9i0mmrwPEjRF8k0kl87HUrokc2uD4XoS6SDL4j4kcfxGT16BncZXJDy
         uc5gJBGAPWurGY24yvvYn8pi727f39T4jkdxRPO+li15sRGOteIDvV0CNcd+p7PCNEMR
         +zEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796929142; x=1797533942;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=49GkdNmzryjSr/e2F4/vImW6QTXVqy47BRvAUPohtSU=;
        b=fvm6qOtixRuVHLmzRYF2XVG2ZLqNtfegdC4uLn2WFlT/2bymX6VSQ7ZosSmjQvlRKi
         kk2ZWcW+8NWKTJ46/31ES0X4i2lKR+XcuSkQ5zso1wTLzoAlD1EpOlh5Aomchtbp3lUT
         Bsjj6zx7pSqFE62VeaYbInPkkb6wth5oePDrzwmgd4fX0ojVqXiSiHHmBV0MZDp3/2el
         GB28/Hpl7/IlwHmOEZRZeT8XSCHe35AxekUhNuQIjMBbjY6D74qiJvnytOS2+AUptPXH
         zhHF9LDfxqPhSk3wWWWuVc6pgXrCltPP8a/G4AW1JqXPCd+R5qcetMdXjqXrTl/RxPk6
         i+MQ==
X-Forwarded-Encrypted: i=1; AL+hErGIna39Ix+dyWwjhnpgKEnqf+OKc4fV05y7p/1aWRQHGrDeenhoOshUI1VH96pDBuO7uEwWIBJD@vger.kernel.org
X-Gm-Message-State: AB4q+uEGc1XyL0aKsDyMF0Xqhr5bVYv8grl/I54P5hx2EgBfCdOmGuAZ
	Zk4XvUPebw4YmLfcGxROl4BpLTwfgQqsbVZsOH5r2AvBpmrcSRh8i7Xp/lGRn0xKcfvdKfQRcS8
	=
X-Gm-Gg: AZFdTZemenTnEUBUl9oy07F/q62OCx1YAk2VI4rGWLAcHuBaFO7s/f3ULEWCXF4l9ZQ
	dLZcc8I3r9Jo9QhdGi9bb2NI0MVu8RFVCZfrvHlzGIIQb+b8ThfyU1mcGCmdOnW6nVzWyl/qFgf
	4WKKXDudfCO+/Bth8zj4/t0RFZ/k4N9ybGUvR8QGAMiAf206EuTPgOgMJO3gfjZqvIi2slQEdHc
	fHRAR/skgKV3jm0/PmBIjq1XIAdvYhMFdOwXLJ5Nx7w+0qaCixsiWaZ7WSbCdyHL2B9SVztc7nw
	ltGuJ0JyvyQeoKjz+esCAzSgbbDH7usMdwSGNReSOSnUqj2UbRVy2cWpsRaYdiOYwNBYRiIJ3/3
	eH7EOCNpZ4HIenajB4JogaOMWZfTLS31/ydwRRTZkey113eZGSzLivZmROS8coDYTUvt93mLmye
	QboJaqIFgQcMzJBfRqYjscCr5l6+qX3JekEMh2TYAfFuYDTILRSfPi3TvLGG1m4pK7VPqrBCBk1
	3PWPqDB0ngURqM5xaCg6gaLNRoUbYfKCsJQ0KRhvH+Mb7zWnywwX2EGa2tmq7i8syZz6xIwKKkU
	2NeNqAVX58sMAQ6RjxFWVdTIteeclqjiirVC9A==
X-Received: by 2002:a17:90b:53c7:b0:3ac:7c52:faeb with SMTP id 98e67ed59e1d1-3b8ba8255e5mr11204a91.41.1796929141860;
        Thu, 10 Dec 2026 10:59:01 -0800 (PST)
Received: from mac ([117.185.177.57])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b926ca34sm154524a91.1.2026.12.10.10.58.58
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 10:59:01 -0800 (PST)
From: mahuixin <enjoyyourlife615@gmail.com>
To: tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com
Cc: shuah@kernel.org,
	roman.gushchin@linux.dev,
	cgroups@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH v2] selftests/cgroup: wait for fresh freezer migration events
Date: Fri, 11 Dec 2026 02:58:48 +0800
Message-ID: <20261210185848.12611-1-enjoyyourlife615@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261210182536.9044-1-enjoyyourlife615@gmail.com>
References: <20261210182536.9044-1-enjoyyourlife615@gmail.com>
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

Moving a task into a frozen cgroup can change populated before the
freezer reaches the requested state. cg_wait_for() only polls the
inotify fd, so an unread notification can wake all ten iterations
without any change to frozen. The migration selftest can then fail
even though the task freezes successfully.

A populated notification can also still be pending when the
migration finishes. If it wakes the following cg_freeze_wait()
before the freezer reaches the new state, that helper can report a
false failure as well.

Share a state-based wait between migration and explicit freeze or
thaw. Check the frozen state after each operation, consume inotify
notifications, and use one ten-second monotonic deadline for the
whole wait.

On arm64 Linux 7.0.14, a focused cgroup v2 probe under CPU contention
saw 12 false failures in 12 trials with the original waits and none
with the new wait. A separate probe fed the freeze wait a stale
notification followed by the expected state and notification. The
v1 freeze wait failed early and the shared wait succeeded.

Codex helped identify the issue, draft the change, and implement
and run the focused before-and-after tests.

Fixes: 5313bfe425c8 ("kselftests: cgroup: add freezer controller self-tests")
Signed-off-by: mahuixin <enjoyyourlife615@gmail.com>
---
Changes in v2:
- Share the freezer state wait between migration and freeze/thaw.
- Verify that a pending populated notification cannot fail the wait.
- Keep cg_wait_for() semantics for the kill and memory-event tests, which
  each wait for a single notification before continuing.

v1: https://lore.kernel.org/r/20261210182536.9044-1-enjoyyourlife615@gmail.com

 tools/testing/selftests/cgroup/test_freezer.c | 97 ++++++++++++-------
 1 file changed, 64 insertions(+), 33 deletions(-)

diff --git a/tools/testing/selftests/cgroup/test_freezer.c b/tools/testing/selftests/cgroup/test_freezer.c
index 92dd743ca..be6cf1f35 100644
--- a/tools/testing/selftests/cgroup/test_freezer.c
+++ b/tools/testing/selftests/cgroup/test_freezer.c
@@ -8,8 +8,10 @@
 #include <unistd.h>
 #include <stdio.h>
 #include <errno.h>
+#include <poll.h>
 #include <stdlib.h>
 #include <string.h>
+#include <time.h>
 #include <sys/wait.h>
 
 #include "kselftest.h"
@@ -54,63 +56,92 @@ static int cg_freeze_nowait(const char *cgroup, bool freeze)
 }
 
 /*
- * Attach a task to the given cgroup and wait for a cgroup frozen event.
- * All transient events (e.g. populated) are ignored.
+ * Wait for the expected frozen state after an operation. Consume
+ * notifications so a change to populated cannot wake every poll.
  */
-static int cg_enter_and_wait_for_frozen(const char *cgroup, int pid,
-					bool frozen)
+static int cg_wait_for_frozen(const char *cgroup, int fd, bool frozen)
 {
-	int fd, ret = -1;
-	int attempts;
-
-	fd = cg_prepare_for_wait(cgroup);
-	if (fd < 0)
-		return fd;
-
-	ret = cg_enter(cgroup, pid);
+	struct pollfd pfd = { .fd = fd, .events = POLLIN };
+	struct timespec start, now;
+	char events[4096];
+	long remaining;
+	s64 state;
+	int ret;
+
+	ret = clock_gettime(CLOCK_MONOTONIC, &start);
 	if (ret)
-		goto out;
+		return ret;
 
-	for (attempts = 0; attempts < 10; attempts++) {
-		ret = cg_wait_for(fd);
-		if (ret)
+	for (;;) {
+		state = cg_read_key_s64(cgroup, "cgroup.events", "frozen ");
+		if (state < 0 || state == frozen) {
+			ret = state < 0 ? state : 0;
 			break;
+		}
 
-		ret = cg_check_frozen(cgroup, frozen);
+		ret = clock_gettime(CLOCK_MONOTONIC, &now);
 		if (ret)
+			break;
+		remaining = 10000 - (now.tv_sec - start.tv_sec) * 1000 -
+			    (now.tv_nsec - start.tv_nsec) / 1000000;
+		if (remaining <= 0) {
+			ret = -ETIMEDOUT;
+			break;
+		}
+
+		ret = poll(&pfd, 1, remaining);
+		if (!ret || (ret < 0 && errno == EINTR))
 			continue;
+		if (ret < 0)
+			break;
+		if (!(pfd.revents & POLLIN)) {
+			ret = -EIO;
+			break;
+		}
+		ret = read(pfd.fd, events, sizeof(events));
+		if (ret < 0 && errno == EINTR)
+			continue;
+		if (ret <= 0) {
+			ret = -EIO;
+			break;
+		}
 	}
 
-out:
+	return ret;
+}
+
+/* Attach a task to the given cgroup and wait for the expected frozen state. */
+static int cg_enter_and_wait_for_frozen(const char *cgroup, int pid, bool frozen)
+{
+	int fd, ret;
+
+	fd = cg_prepare_for_wait(cgroup);
+	if (fd < 0)
+		return fd;
+
+	ret = cg_enter(cgroup, pid);
+	if (!ret)
+		ret = cg_wait_for_frozen(cgroup, fd, frozen);
+
 	close(fd);
 	return ret;
 }
 
-/*
- * Freeze the given cgroup and wait for the inotify signal.
- * If there are no events in 10 seconds, treat this as an error.
- * Then check that the cgroup is in the desired state.
- */
+/* Freeze or thaw the given cgroup and wait for the expected frozen state. */
 static int cg_freeze_wait(const char *cgroup, bool freeze)
 {
-	int fd, ret = -1;
+	int fd, ret;
 
 	fd = cg_prepare_for_wait(cgroup);
 	if (fd < 0)
 		return fd;
 
 	ret = cg_freeze_nowait(cgroup, freeze);
-	if (ret) {
-		debug("Error: cg_freeze_nowait() failed\n");
-		goto out;
-	}
-
-	ret = cg_wait_for(fd);
 	if (ret)
-		goto out;
+		debug("Error: cg_freeze_nowait() failed\n");
+	else
+		ret = cg_wait_for_frozen(cgroup, fd, freeze);
 
-	ret = cg_check_frozen(cgroup, freeze);
-out:
 	close(fd);
 	return ret;
 }

base-commit: bdf68bbd018fd8d9ca507a412ab0a20508eace9a
-- 
2.50.1 (Apple Git-155)

