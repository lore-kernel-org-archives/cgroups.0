Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796927190;
	b=HSCcG+4vcVMRg2kSJtLAvUO0deodM6t9tV2m8KF2hMZuuN38G7MkqVnzcDc9BgH03QgP
	 /IsSaY+vAWK+83djRVcsVS3Pp660om/Cl8NP8ksoRE6Mmondbo6YDM2YVJ+1lLspWwAeg
	 A+2Z3lhaFoBHd/hEzmsjzp54Zmy2VT/Am1Oiz9MZJwQl9CHpSzu3SsutmgqQ21SMaiFXZ
	 JSYYQ8UxdcrZpBo3gYhGaR0P948GiaKWe8MfgmkrCFw2jN8R64Y0lKg6cnmlbbqNeERTh
	 I6gCw0PgCEg4z8+IcT+usrZt8qgEMUhDIDqoMvJT0i3ViPzAOlY1tz0/3EeRE2voyGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796927190;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NQ5Ojt3aSbF4vzgZdQjkHklqEjRqRUx/A0KcvEmlPC4=;
	b=b+JbAZELuG+nk/YGXI9fnjDHRUVAtv5RPC5VeTOA8fa/jE0rbQ81EpSAnM63Ye1bWQn6
	 NJ0oecExrmM35k6SWRVrZRxjSU3j/HlUUPpeZzNbH2Pj7/TUMBcF+JkTspYtJfGaFk8lZ
	 EMIrzLZXotNCZvxkMukejrMTnKkiFIIYVmaU5ypaG2Eyik2TPZ1IJ3u3V6qyHwD/3wfrN
	 5kFq5OAXkqIotBs0Slb60fjCkxG6aq6pWVgW9USVKSe9ThZfa3NFQ5kUbAkG9w2SEp+4H
	 JTUvkyl1V45zbSLKLnGQfSxyTxRgYZN2EG0oEQhNx+/iHIs7+evjyYoGkpH6M4j31Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aM2i5U2U;
	arc=none smtp.remote-ip=74.125.227.201
Received: from mail-pi2-f9.google.com (mail-pi2-f9.google.com [74.125.227.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6642F606A31D
	for <cgroups@vger.kernel.org>; Thu, 10 Dec 2026 18:26:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6642F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aM2i5U2U
Received: by mail-pi2-f9.google.com with SMTP id 41be03b00d2f7-cdd9779aac8so41873a12.0
        for <cgroups@vger.kernel.org>; Thu, 10 Dec 2026 10:26:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796927190; x=1797531990; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NQ5Ojt3aSbF4vzgZdQjkHklqEjRqRUx/A0KcvEmlPC4=;
        b=aM2i5U2UiTVGT7R2oAtx+nRFz/Mg2O5Zv6sr+VV2TNtJad+i24OlNSTSJveqp41fV7
         NqG3c1CkdK5a+Rcvsp5JGOcjiyyA2/UcTlJcq4qv+diB6fIEQofmqvJKDBAfoKDEgIT6
         AnI37gfSJoLVXHCqF+qNk/FYq/8dbJYJu6IOE7nCEF8E5rLX0AoDBSZrjmVTYJ10TEJP
         6U3iuHYxRIYyW/z+QWPS3EV2fzlY69E42Y4pbx2/lSyfUsh9rnc1Ocd7s0lsXTyRL+aS
         hIpJYEFKgRcbNxjdjnTH9LRr++Z4autP8byuCz6fb6OYbPtvcnALs4gygbV0X8qN6W8F
         YrYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796927190; x=1797531990;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NQ5Ojt3aSbF4vzgZdQjkHklqEjRqRUx/A0KcvEmlPC4=;
        b=zEDFypwKAZoGcZOlkRZ6aytkIv7TyZt7FVobNGMwksKgP2DeIAZ23ltPWc3cN1ADv2
         SQLOS2VF6az01A0/7QUmW1ioDFg4ELRtRePD7PBq4DihrxKp/5jWM6YgvVM9A+IBRRF2
         gONLSorxx99OoEVN4JqHHVqOFkS0YPuOulitAG80u1cYRQfF2UllFRapEw7e11mOiCRA
         8O8YoRZpsPmp3Bt8ttf6wuvMFujg0vyZ5lIYZOJOLZ9aI9HiojyhU0jWIemPXkKVYEh4
         /Li9QoNBXoGoKvCBFpyBPJRjfuvx3gZTz96daRBCvimeATnv+eAx8fobuQwTu3efZc+N
         jurg==
X-Forwarded-Encrypted: i=1; AL+hErEuCOroZ6uu3bWOPcWYbVG6X0yaacKvGaoZBbC7YaSNzeD0JA/rJLuf+hCW2MzDmht61LE7JRL7@vger.kernel.org
X-Gm-Message-State: APuU4Z+XDj21iQFXVIHWe9P25fafkBU38IiD+clAdE3TBDc9z53YzO9c
	HFrSAATuVc81jb7tJa04/i1u54MYViPRiN+mrxDldgGshLuorDoClLa4
X-Gm-Gg: AZFdTZekTGJW163MpqOdZFJaDkXux15QEPBaaN49P4Ka7ARgoj8JfHRxnBz+bWdZzIK
	86jPc69I9egPu1Y5KnGrbeeKEGngWdZmVuQKTI6kraTVlqedMCq/7k2kMJT9xbhDc1wtEeLTEay
	ej27+9In297Src2tyDVwNguDY7bsmE43ApH87RJYcghfjZlOGXWMm+e0zlk7/fgs9I73CBN/GfE
	1Bweu/AmbYvuPuECkWHewQjZVHvRBzIS2OcWzdQZaFiffqdC0oj/44qKzXZo+yvZyTVPcXfog+6
	uobN85ADNwb5gfXPNDv26PHZjfwGO5LMHWwjqAXBv+cxCaRjDw0dBQvm1CtDK/MF/xri5tdsGAc
	zW9mqFmrb4viaucBnJ4J8OlY0yB81dZXRWLYQDQ+Jfj0deDRWK1BZdfIkTtrwCtxIXT+ffG3VlT
	ysDaz4gsi9MPCt6o+WnYWSMZ9oGMsBlA1BlpgQZ/E+yV8vrGClqkR7MjjlDmL9EmPobLz0fEoT1
	uDNxQyO532WcIf+MFmuuYcSynz1ptN4o/FNTFEdyMlDpXTFXdYBphn8Ya9pruKGJ/7MCtu7dzNi
	sFKNIMgOB6OUtbCGLqdoO4kMtdeVdIk6Uw4IRwN/2FM=
X-Received: by 2002:a05:6a21:4eaf:b0:3eb:a7ca:4d71 with SMTP id adf61e73a8af0-41f334c2897mr68080637.43.1796927189552;
        Thu, 10 Dec 2026 10:26:29 -0800 (PST)
Received: from mac ([117.185.177.57])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce17475cfd8sm4054232a12.29.2026.12.10.10.26.27
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 10:26:29 -0800 (PST)
From: mahuixin <enjoyyourlife615@gmail.com>
To: tj@kernel.org,
	hannes@cmpxchg.org,
	mkoutny@suse.com
Cc: shuah@kernel.org,
	roman.gushchin@linux.dev,
	cgroups@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH] selftests/cgroup: wait for fresh freezer migration events
Date: Fri, 11 Dec 2026 02:25:36 +0800
Message-ID: <20261210182536.9044-1-enjoyyourlife615@gmail.com>
X-Mailer: git-send-email 2.50.1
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

Moving a task into a frozen cgroup can change populated before
the freezer reaches the requested state. cg_wait_for() only polls
the inotify fd, so the first unread notification can wake all ten
iterations without any change to frozen. This can make the
migration selftest fail even though the task freezes successfully.

Check the frozen state after migration and consume notifications
before waiting again. Use a single ten-second deadline so unrelated
notifications and interrupted polls do not extend the wait.

On arm64 Linux 7.0.14, a focused cgroup v2 test under CPU contention
saw 12 false failures in 12 trials with the old wait and none with
the revised wait. The revised wait also returns -ETIMEDOUT when
the expected state is never reached.

Codex helped identify the issue, draft the change, and implement
and run the focused before-and-after test.

Fixes: 5313bfe425c8 ("kselftests: cgroup: add freezer controller self-tests")
Signed-off-by: mahuixin <enjoyyourlife615@gmail.com>
---
 tools/testing/selftests/cgroup/test_freezer.c | 58 +++++++++++++++----
 1 file changed, 46 insertions(+), 12 deletions(-)

diff --git a/tools/testing/selftests/cgroup/test_freezer.c b/tools/testing/selftests/cgroup/test_freezer.c
index 92dd743ca..7598c554c 100644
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
@@ -54,35 +56,67 @@ static int cg_freeze_nowait(const char *cgroup, bool freeze)
 }
 
 /*
- * Attach a task to the given cgroup and wait for a cgroup frozen event.
- * All transient events (e.g. populated) are ignored.
+ * Attach a task to the given cgroup and wait for the expected frozen state.
+ * Consume notifications so a change to populated cannot wake every poll.
  */
 static int cg_enter_and_wait_for_frozen(const char *cgroup, int pid,
 					bool frozen)
 {
-	int fd, ret = -1;
-	int attempts;
+	struct pollfd pfd = { .events = POLLIN };
+	struct timespec start, now;
+	char events[4096];
+	long remaining;
+	s64 state;
+	int ret;
 
-	fd = cg_prepare_for_wait(cgroup);
-	if (fd < 0)
-		return fd;
+	pfd.fd = cg_prepare_for_wait(cgroup);
+	if (pfd.fd < 0)
+		return pfd.fd;
 
 	ret = cg_enter(cgroup, pid);
+	if (ret)
+		goto out;
+	ret = clock_gettime(CLOCK_MONOTONIC, &start);
 	if (ret)
 		goto out;
 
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
 
 out:
-	close(fd);
+	close(pfd.fd);
 	return ret;
 }
 

base-commit: bdf68bbd018fd8d9ca507a412ab0a20508eace9a
-- 
2.50.1 (Apple Git-155)

