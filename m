Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796931563;
	b=AYW65bZ1m/55yLEavnh77n6i2RJM+ePiAU1MSYFANt42m0bU25Vy7+0kmjRMef0BBdVA
	 xiougniu5IonqglQeFftbVkkJqIcSmtsflot1zNGkrGAYgcDyeP/G+haoGfoj/SS13o++
	 sM7SoF74pHKvYsjhFJy/zZDu0bjh0WVao3OP+vAmeRw3uQ+I69YlO0JIPTP/C0rvXEuHP
	 HnSKOnbtoWYjqL7o/9XPv0KK6s6Jmbna5/Dx944EPt9fN3DX1LkonlaMN6IT9mWPmuk6C
	 hARjn0YHLk2kLNqqJDV9WI0uKjAy9ZhobQox1iMbmpZ+8h98Ny9SIlnj+sxdgP/WWUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796931563;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Yu7+ao+q89Hb0aNO9+BbJZYBbWYEQnYb/6ZYaEqJO/w=;
	b=NIpvgbAtK0ZgpqLU2XukYD6K36UcfHFVlAaGrevFT/ejaOktnpbCLXrEsc4wh3i9G2LV
	 yDAN60y9e4UXF/qMOpj7jBwy0C+xjqnKfElj3c6+hmN/okrnKMBJwHTrE84mEt09JH1Jf
	 Ljwcx6vaTKP6i6pTUsuKuBGXCWup1ymHER4Wn1fTJk99L0mjNBlf+K+N4ppyTMpYExgyF
	 v4GhkETRm2ocC2sGMtwNJDDUGCNYnJk/+/ht/wAauVWgDlEoFugXx1o7pE0MCXWyJfpAz
	 KQXQ7FjhIISquHlE4m9am8Zi4/EGne4JuxIoyYMFGtm26imwHDxx2WXk2zDMRF590LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IWF4TFRo;
	arc=none smtp.remote-ip=74.125.227.136
Received: from mail-pj2-f8.google.com (mail-pj2-f8.google.com [74.125.227.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42D75606A31A
	for <cgroups@vger.kernel.org>; Thu, 10 Dec 2026 19:39:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42D75606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IWF4TFRo
Received: by mail-pj2-f8.google.com with SMTP id d9443c01a7336-2f47db694b9so5525ad.0
        for <cgroups@vger.kernel.org>; Thu, 10 Dec 2026 11:39:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796931562; x=1797536362; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Yu7+ao+q89Hb0aNO9+BbJZYBbWYEQnYb/6ZYaEqJO/w=;
        b=IWF4TFRoQX10avw5PQHerrE/BdD4qhCS5icUJ8Moi2Ya5CHGWDg83w0Oo0fyioAtfD
         e7+xzqbJ2rBpSS9NTFhdVLFKJAXm9/sAHG2kAuWjUZQOqSaRiXK+nq1EDV1cqNldeTUW
         jy4WA+f/zAc6SZ8K52dkKfrapPPz2RVsSxUcDHFzfXpKtX09gAplr7asQW4DPbUOXYuy
         GX18YSE5R/r8i+dKrcnGlj1F810YIJMxx1Va60pLYhh5y23C/y9Pcsyz/SN64ub2GYSo
         K0qCE5bp14O28iT766WQOVF50K6bsIQDWbShL3dPTmP7RPVE1bSW3weP5hivXzflxIda
         BNbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796931562; x=1797536362;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Yu7+ao+q89Hb0aNO9+BbJZYBbWYEQnYb/6ZYaEqJO/w=;
        b=rul60RzxgdT61XSZtJb4wcIk013AA89xSd43eL/+enWiiZ8Pyo87RAJio8R76fmDt8
         F8w87TVo3qw/Yf1KFULlq1sGJjvMOIWFspkOaAgBVgZ/efUIhpTogKMiicYoFXIBoM/K
         +ABM1uF3A7GYj54PvRuRDGOLmJRzO8SofrsLyvezThGMwH5GZ3N6BfUeOWb4IGXFf38P
         pF47lD6W6EuhzyOG7feAacQ35+oSLOvWttVzpiMZ53I8CEWcArmS9+AlhQp2CxhsWTYz
         E6Zv91P7hnEB9o35fUU8DfrzJ8CDw7G5PG7nffOQIYo+1cEYZ4Ma20vEgnyBkpnArKzb
         RVxg==
X-Forwarded-Encrypted: i=1; AL+hErEfKxS4PSrF89J81gr/1OgCy0EWslrfdK63R9PcK/dGBG1j9Pir0xdgBai+CZxw4w0oCeI99pr0@vger.kernel.org
X-Gm-Message-State: AB4q+uFCYCf8v4SJLVrdwrBlngODywFkgA/rJKQb/fQaZrpB2XuM36J9
	isHpcJ5hk5MdINm+Ka20vhv2I4JB0orXHZtDleTNHQb5IHa2bOA++BBZo9VhqIIjlrvpCdw0
X-Gm-Gg: AZFdTZfQWlAuXxfo8F4X9Lnm9ckualEOkaENYOBShmT+tGikZTHXz3q2FS18LEhLbGw
	qUzM1Ro9K5aG1rG22iqRrqAmUQ8ySfh5mvPFiixktpriNtNBP9cLHXoNjMpOTLKM5brLAOx/HPb
	AwsU8MvwhAJ8c6Tx2IkLC+6d564A1DpmNcEwMAaM4yOR7VoBNS8kj4T7vxuTmkMGVMxQ0uIm3Uu
	HwPo0mYlKzcnGETKM49OdlLmSD2Td3VJTTTYe62YKkbIr+qFU4oiqpwpB0aAPB1wwbUOgCMZI6k
	HtG5M2cCS7CiuYVVNuK0QiT1nSGikAkY7Sw0MYN5yK6m55zT3F+p7w3Uc/59HwO4QESb8EoWXqb
	0rTK3IQWWc/TwfQpXEPPjBWjDjS+anaVejDSS7hNqQwsAtZ2Vwd1PnnrXtVOlguMgHmNVSRrLQR
	ByAJTy2zDwQ8eFJijKvWoFc+ygr5Scsc6umTv51zHXu7KE2UnRjT66YxYz7Lpm/Fmy98Md6A1aA
	5dj+KuzAVJ3V3MkGx6aTk4te8m5ZAtKooLvdE3DzQNOHWu4+UgnyL8kAyTchBju8ut5pAUmUcoh
	4VYL77DsWAEdijMb8FLKZPLhpb+HG4Ptn42qfbrnQUXR18+kyZ0aAsQFM7Dpyud+
X-Received: by 2002:a17:903:fa3:b0:2f0:a814:80a2 with SMTP id d9443c01a7336-2f47ba084d2mr4198585ad.47.1796931562513;
        Thu, 10 Dec 2026 11:39:22 -0800 (PST)
Received: from mac ([117.185.177.57])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9910f5sm184665ad.37.2026.12.10.11.39.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 11:39:21 -0800 (PST)
From: mahuixin <enjoyyourlife615@gmail.com>
To: tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com
Cc: shuah@kernel.org,
	roman.gushchin@linux.dev,
	cgroups@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH v3] selftests/cgroup: wait for fresh freezer migration events
Date: Fri, 11 Dec 2026 03:39:07 +0800
Message-ID: <20261210193907.15902-1-enjoyyourlife615@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261210185848.12611-1-enjoyyourlife615@gmail.com>
References: <20261210185848.12611-1-enjoyyourlife615@gmail.com>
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

A populated notification can also still be pending when migration
finishes. If it wakes the following cg_freeze_wait() before the
freezer reaches the new state, that wait can fail early.

Share a wait between migration and explicit freeze or thaw. Consume
each notification before polling again and use one ten-second
monotonic deadline. After migration, accept a destination that is
already in the expected state. For explicit freeze or thaw, wait for
a notification before checking the state, since cgroup.freeze can
notify even when the cgroup is already in the requested state.
Return -ETIMEDOUT directly if poll() times out, so a final state
check cannot hide a missing notification. Retry an interrupted
wait without reading the state until there is another event.

On arm64 Linux 7.0.14, a focused cgroup v2 probe under CPU contention
saw 12 false failures in 12 trials with the original waits and none
with the new wait. The freezer selftest reported 17 passes and one
skip because the cgroup v1 freezer could not be mounted. In a
pipe-backed probe, the explicit wait handled a stale notification
followed by the expected state and notification. It timed out when
the expected state was reached without a notification, including
when a stale notification and signals interrupted the wait.

Codex helped identify the original issue, implement the change,
draft the changelog, and run the comparison tests. Sashiko identified
the missing notification coverage in v2.

Fixes: 5313bfe425c8 ("kselftests: cgroup: add freezer controller self-tests")
Signed-off-by: mahuixin <enjoyyourlife615@gmail.com>
---
Changes in v3:
- Require a notification for explicit freeze and thaw, even when the
  cgroup is already in the expected state.
- Return -ETIMEDOUT directly on poll timeout.
- Retry interrupted waits without rechecking the state until the next
  event has been read.
- Verify missing notifications with a pipe-backed probe and re-run the
  Linux freezer selftest and migration stress tests.

v2 Sashiko review:
https://sashiko.dev/#/patchset/20261210185848.12611-1-enjoyyourlife615@gmail.com?part=1

 tools/testing/selftests/cgroup/test_freezer.c | 110 ++++++++++++------
 1 file changed, 77 insertions(+), 33 deletions(-)

diff --git a/tools/testing/selftests/cgroup/test_freezer.c b/tools/testing/selftests/cgroup/test_freezer.c
index 92dd743ca..be5881d6e 100644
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
@@ -54,63 +56,105 @@ static int cg_freeze_nowait(const char *cgroup, bool freeze)
 }
 
 /*
- * Attach a task to the given cgroup and wait for a cgroup frozen event.
- * All transient events (e.g. populated) are ignored.
+ * Wait for the expected frozen state after an operation. Consume
+ * notifications so a change to populated cannot wake every poll.
+ * Explicit freeze and thaw also expect a notification when the cgroup
+ * is already in the requested state.
  */
-static int cg_enter_and_wait_for_frozen(const char *cgroup, int pid,
-					bool frozen)
+static int cg_wait_for_frozen(const char *cgroup, int fd, bool frozen,
+			      bool require_event)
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
+	bool check_state = !require_event;
+	char events[4096];
+	long remaining;
+	s64 state;
+	int ret;
+
+	ret = clock_gettime(CLOCK_MONOTONIC, &start);
 	if (ret)
-		goto out;
+		return ret;
+
+	for (;;) {
+		if (check_state) {
+			state = cg_read_key_s64(cgroup, "cgroup.events", "frozen ");
+			if (state < 0 || state == frozen) {
+				ret = state < 0 ? state : 0;
+				break;
+			}
+			check_state = false;
+		}
 
-	for (attempts = 0; attempts < 10; attempts++) {
-		ret = cg_wait_for(fd);
+		ret = clock_gettime(CLOCK_MONOTONIC, &now);
 		if (ret)
 			break;
+		remaining = 10000 - (now.tv_sec - start.tv_sec) * 1000 -
+			    (now.tv_nsec - start.tv_nsec) / 1000000;
+		if (remaining <= 0) {
+			ret = -ETIMEDOUT;
+			break;
+		}
 
-		ret = cg_check_frozen(cgroup, frozen);
-		if (ret)
+		ret = poll(&pfd, 1, remaining);
+		if (!ret) {
+			ret = -ETIMEDOUT;
+			break;
+		}
+		if (ret < 0 && errno == EINTR)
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
+
+		check_state = true;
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
+		ret = cg_wait_for_frozen(cgroup, fd, frozen, false);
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
+		ret = cg_wait_for_frozen(cgroup, fd, freeze, true);
 
-	ret = cg_check_frozen(cgroup, freeze);
-out:
 	close(fd);
 	return ret;
 }

base-commit: bdf68bbd018fd8d9ca507a412ab0a20508eace9a
-- 
2.50.1 (Apple Git-155)

