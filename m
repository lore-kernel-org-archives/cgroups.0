Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.86
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796865970;
	b=0A/Z8bhC4255sYqif+aP6GKmP83j0BEeu+ev2W7xr+SRNPF8QJeoKipBBuifSMDLct5S
	 MYkIRo9BAUWBUoPhivRKDoWxOPfAP+9XfOx78yUYfv+BDlw0BZ4VaRLPJD/CwHsockM51
	 u6zrVPumMQdrAu5m+6J79gm2eAwffRr4k0sKB19wXUcTTqgEh81XlrXCZ9GtPQlYQjejz
	 WWizys6M+mn1nyMcNATlXYEhIQT8o+Zys03kRbPO9dbcdYqHMOPZESvFYQ6D4vaKTBHrz
	 Igzrkk0aMAcphEJ3R14108oF/Piu6gg+vDm8sQDBP22F12QoedbF/CWXRPaUCf6lVPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796865970;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=dyXL49KQ6y8Cww374mEIiYhN6Ev4iMH5Oj6NVdgrWdg=;
	b=fQsJCyO5bCEWF21vDQq5DyqcuqGpkhoqIlUyI8sQuthk6fwt339JVA/QsG1/kCYbcCN+
	 2uGQk0HsNeVdeHrjp4U+OxBQysQXGtLJwn3AWs4hUBoM65bWuIOIpsSRtLZ6jhGw0w181
	 gj6I+vpyFqp5xpIIU/6OJogWMIFiEBYs4Hpaz3XVT+mablwGmS08KHHfrROoRERgVfJMp
	 I/VBxUlTiEy+GRwatykjLzb/i4YIP2bMxBTVvpUgsDh3mK8kjGu0a8p98NWXi9fuD6b3p
	 VBLYFU+HBG+4Y27yZg6KY2/CHKS4MUw1ATEeQ7t6ets0cqeS3TCH322lf/JwxZx5Asw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=jwuSwSpi;
	arc=none smtp.remote-ip=91.218.175.86
Received: from mta0.migadu.com (out-86.mta0.migadu.com [91.218.175.86])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3921606A323
	for <cgroups@vger.kernel.org>; Thu, 10 Dec 2026 01:26:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3921606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=jwuSwSpi
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=CzKDPoJcCzjDtIazVrMPm8RQU5voE1MyADhrnvBOB7s=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796865967; v=1; x=1797470767;
 b=jwuSwSpiZ1hSCNvkzRtxN2JAMdZnBKGVTDRInL5niGunsaUjE0g+z503tC5ZoLzHNSOoQyZF
 0pDRai/e878OKoJMOTZZI0xMpHTw9aao3Dr7/DX/iU6UewEFDYS4UvHaj/H/g4HZ/AWYwrVOHXA
 lSWWFghCn8Ts4BlshXre7Abg=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id c3b5b5dbf7c1ace4;
	Thu, 10 Dec 2026 01:26:07 +0000
X-Mizu-Trace-ID: c3b5b5dbf7c1ace4
X-Migadu-Flow: FLOW_OUT
From: Hongfu Li <hongfu.li@linux.dev>
Date: Thu, 10 Dec 2026 09:25:34 +0800
Subject: [PATCH 3/4] selftests: cgroup: check the initial memory.current
 read in tcp_client()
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
Message-Id: <20261210-for-selftests-cgroup-v1-3-b433dc24dcbe@kylinos.cn>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796865939; l=1235;
 i=lihongfu@kylinos.cn; s=20260915; h=from:subject:message-id;
 bh=2NMzHB5/eRrKyyAZRSxEAIY3trbnGKfBJrEBEsDgpss=;
 b=1pUyAIq+CoJWCE5uvSgVZvU+zp9Cn8HEJfPbGeRMyo0a9a8bVXtE68KptyvU1Ubdm2WfQE/wF
 CSMb00vKbGjCb44uaBr7S4FP172eW+dQ0rh5qwQ3+1GOiJ1shiAIb8r
X-Developer-Key: i=lihongfu@kylinos.cn; a=ed25519;
 pk=rUpDSpB3neoNZRlGG6dHlFb3RepiJakcev+ucyqaZzw=

From: Hongfu Li <lihongfu@kylinos.cn>

tcp_client() stores the result of cg_read_long(cgroup,
"memory.current") in the local variable allocated without checking
it. cg_read_long() returns -1 on a failed read, and that value is
then used as the baseline in "current - allocated", which becomes
current + 1 and shifts the socket accounting comparison by one byte.

Bail out with KSFT_FAIL if the baseline could not be read.

Fixes: 3360cd30a4c5 ("selftests: cgroup: fix unexpected failure on test_memcg_sock")
Signed-off-by: Hongfu Li <lihongfu@kylinos.cn>
---
 tools/testing/selftests/cgroup/test_memcontrol.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/tools/testing/selftests/cgroup/test_memcontrol.c b/tools/testing/selftests/cgroup/test_memcontrol.c
index d1619b25c116..a0339d4d8d99 100644
--- a/tools/testing/selftests/cgroup/test_memcontrol.c
+++ b/tools/testing/selftests/cgroup/test_memcontrol.c
@@ -1342,6 +1342,9 @@ static int tcp_client(const char *cgroup, unsigned short port)
 	long allocated;
 
 	allocated = cg_read_long(cgroup, "memory.current");
+	if (allocated < 0)
+		return KSFT_FAIL;
+
 	snprintf(servport, sizeof(servport), "%hd", port);
 	ret = getaddrinfo(server, servport, NULL, &ai);
 	if (ret)

-- 
2.54.0

