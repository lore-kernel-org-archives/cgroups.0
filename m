Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796865957;
	b=NSyRUT7R1Ru1IB83xRgMeQQo519dIgMXoU4RNYTMOiSHPYC3K6IrsKFnyebdYEm1IYJ5
	 HgVHDaLlEeBEal1IEReyzKCa8BG2EP5Yj8IJtLH1w2joPSvuafnrgWD8hEI45h7CWFLTT
	 yT3i7Vzon/mUMNj9iv0yf1O1X4ozdBS76OKKiD83bmaCcePuLeYCqAN8IPx4Z9DytUDxq
	 faIXbnD6VfyhCRY3GHGf0oTtG74HCt3sQjn/N/sSnFijPXYaDycRE0L0T6yrqgkDvrdm/
	 bA7mXdTnF6V6hHtyJ0RmVB3bofxOOBamfJew71UuZNS230vlftgKeQP4BYRYGdTM3QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796865957;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ZPN3mGg9gsVbD/k2kyFMEy1L1uT9tshayltfLeBER1E=;
	b=yDtjQqiVgL2+VeuGEhhXqnOsVYIGd4y7V5J7aSojxDh2mEQr/9bmCZ/gOL16RBLQC94L
	 HTzEfMX/Nq0e3RGD3i5dzEJmPj2C6tY78fXNkZMHkKSU4EWlb8TeVZtRbNcEYQP2hoXLY
	 85TONJAMYfuC2P4k2Jn2YMHJyo2ApUiOMlTzpMo9J1w/aFI3aukncnAtrxrcSRR7AUC5S
	 K1EvDHDtZIXlUEbGNw0t+LKAWgzEgFCZlUgx8JAUOc3Lb3hWu62WOkkWAYz2CjhujUAjf
	 cFGoVNhiNlmOGnjp+akziLhpqJQxt16iwW2YX4sXqkRXPzSBhsQrSZ/ckijt+Gjr+1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ePedanAP;
	arc=none smtp.remote-ip=91.218.175.80
Received: from mta0.migadu.com (out-80.mta0.migadu.com [91.218.175.80])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58CFE606A323
	for <cgroups@vger.kernel.org>; Thu, 10 Dec 2026 01:25:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58CFE606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ePedanAP
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=xBg93fNBUirQs2kxKzRr4ngS5PjlgchltR3yadN5o+U=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796865954; v=1; x=1797470754;
 b=ePedanAPg0lOQt+ZNRXvmu1RscgpOOSw3inl54fbx6bKmqoygzvftDcrQICvDDWSILYFoEAm
 +7loqlzZXtlys1LIjCaDYDEC0zMWChSB0IsT3Owt2ItyE7s5mJ36BQMUq3pZI+QQNUozI6wIpNV
 8q3+KIysTMHk/fFtYHDTRUtw=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 0239bba9a1685259;
	Thu, 10 Dec 2026 01:25:54 +0000
X-Mizu-Trace-ID: 0239bba9a1685259
X-Migadu-Flow: FLOW_OUT
From: Hongfu Li <hongfu.li@linux.dev>
Date: Thu, 10 Dec 2026 09:25:32 +0800
Subject: [PATCH 1/4] selftests: cgroup: fix unsigned comparison in the 50M
 charge checks
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-for-selftests-cgroup-v1-1-b433dc24dcbe@kylinos.cn>
References: <20261210-for-selftests-cgroup-v1-0-b433dc24dcbe@kylinos.cn>
In-Reply-To: <20261210-for-selftests-cgroup-v1-0-b433dc24dcbe@kylinos.cn>
To: Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
 Tejun Heo <tj@kernel.org>, 
 =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>, 
 Shuah Khan <shuah@kernel.org>, Mike Rapoport <rppt@linux.vnet.ibm.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Haifeng Xu <haifeng.xu@shopee.com>
Cc: hongfu.li@linux.dev, cgroups@vger.kernel.org, linux-mm@kvack.org, 
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Hongfu Li <lihongfu@kylinos.cn>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796865939; l=1592;
 i=lihongfu@kylinos.cn; s=20260915; h=from:subject:message-id;
 bh=ZjlPVBrVNXG3y4syKeioQMWIuizKlvWzZ2IbGejBMXE=;
 b=uK+W6ozkh6/MMgK40o4O0HJxRIWaIMcAk1lJ5429pyCLWYoLMbX5IqNUojae+q/NUCV4kVfl1
 u4tZr5ao14qDf78iPHqEmKv/Yu/p1zJDukKbzK9DQEL+uWF52oLPNfD
X-Developer-Key: i=lihongfu@kylinos.cn; a=ed25519;
 pk=rUpDSpB3neoNZRlGG6dHlFb3RepiJakcev+ucyqaZzw=

From: Hongfu Li <lihongfu@kylinos.cn>

alloc_anon_50M_check() and alloc_pagecache_50M_check() compare the
signed long value returned by cg_read_long() against size, which is a
size_t. The usual arithmetic conversions turn the comparison into an
unsigned one, so a failed read (cg_read_long() returns -1) is promoted
to ULONG_MAX and the "current < size" check is bypassed. The test then
compares the charge against an invalid value and fails for the wrong
reason.

Keep the comparison signed so a read error takes the cleanup path.

Fixes: 84092dbcf901 ("selftests: cgroup: add memory controller self-tests")
Signed-off-by: Hongfu Li <lihongfu@kylinos.cn>
---
 tools/testing/selftests/cgroup/test_memcontrol.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/cgroup/test_memcontrol.c b/tools/testing/selftests/cgroup/test_memcontrol.c
index bb673012dcf0..e91bd6f452a1 100644
--- a/tools/testing/selftests/cgroup/test_memcontrol.c
+++ b/tools/testing/selftests/cgroup/test_memcontrol.c
@@ -203,7 +203,7 @@ static int alloc_anon_50M_check(const char *cgroup, void *arg)
 		return -1;
 
 	current = cg_read_long(cgroup, "memory.current");
-	if (current < size)
+	if (current < (long)size)
 		goto cleanup;
 
 	if (!values_close(size, current, 3))
@@ -237,7 +237,7 @@ static int alloc_pagecache_50M_check(const char *cgroup, void *arg)
 		goto cleanup;
 
 	current = cg_read_long(cgroup, "memory.current");
-	if (current < size)
+	if (current < (long)size)
 		goto cleanup;
 
 	file = cg_read_key_long(cgroup, "memory.stat", "file ");

-- 
2.54.0

