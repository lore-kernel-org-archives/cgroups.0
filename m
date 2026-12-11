Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796952285;
	b=owFY7uVwxuy87T3rgTzpCj4Yk2Bk8+H8eFVNkBf5Z//l3iq//THjT/JD1vKTd0iAmm+F
	 41y3Bigskynx7h1v8X0t3YEBGVjv75mllHZcwWhiK55mQwW2u8Uee4o3h5IB6H2vnTfTW
	 BgB2qdHJ5cUKC2+mdsqCV0/ZMipjpzLoSdO8eFYbQVcZO7tARGMXwO86KDP6jBbAlO9CS
	 NB57rLyf4cqrk5QvWPRAUQZlMtQh5zN9dwBTmEHl72ew0DKbKHMAgFg4qYAC53Z5oqKaU
	 7qaP0GuFLqcjidFMlYsL4G05Mg6LwMV/R2uzVN46ct+A4nNWDU0DtsbUrjT7fqmu/9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796952285;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=9CmWi+6rHkRlDwzaTGpF9DF7c8lqXtFFR3pFpB3xhuo=;
	b=k7l3zbmfPPSWjTomFxqiVdcpEnekkUM4ur1C3OJiXzK9lGL0Z4mx+wQfOoE48ZiNSBEQ
	 UlzEPh2tq+S01sAqMaxjRR+St4lzLk1pus1LNwaUsWNQo0JDSTsAvqjw/KWbuB70MqHFn
	 pWTCJlCknxnDYCRBpUh5AgIKQt4bh9uq8m7EOk9vBvVmNbylOx5rudvzkcxRiw4vUSLB7
	 AikfGMRwOyN+njWb6ICV0b5C9lEH3XCSCNtmuLb+yMmVqHVJVHs8L9v5kRVINKEP+eZsp
	 +JiYYe0ISka/VvBVX++ppy0lBRRzSuiiPNXh30GZLwaw6Z6yW8ARC/dFNfareXtjADA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=nNFJutgw;
	arc=none smtp.remote-ip=91.218.175.148
Received: from mta0.migadu.com (out-148.mta0.migadu.com [91.218.175.148])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 367F5606A31A
	for <cgroups@vger.kernel.org>; Fri, 11 Dec 2026 01:24:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 367F5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=nNFJutgw
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=qI7jieoYqrwYIl/s3i+4UpSKcS+g8SQs3Lh/CRek8NM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796952283; v=1; x=1797557083;
 b=nNFJutgwGwksjKgC39MfxYljFwyW6WHux+zZlT6gLAuF8t7390Y+qIqhC51SfMTJ07WjDtC5
 PT8Q3ltwZ8a/ibu9Tl6VthVtNH3baw+ArAo+EChxDZNNVMimLOYhjpJQ/Qdww2yyn1OfYS0Uy5F
 kw6PSYucwtzBOCSDBNUgscHc=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 9ef78f410c20fa8f;
	Fri, 11 Dec 2026 01:24:43 +0000
X-Mizu-Trace-ID: 9ef78f410c20fa8f
X-Migadu-Flow: FLOW_OUT
From: Hongfu Li <hongfu.li@linux.dev>
Date: Fri, 11 Dec 2026 09:24:00 +0800
Subject: [PATCH v2 2/4] selftests: cgroup: stop sending uninitialized stack
 memory in tcp_server()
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
Message-Id: <20261211-for-selftests-cgroup-v2-2-2b322c75c4d8@kylinos.cn>
References: <20261211-for-selftests-cgroup-v2-0-2b322c75c4d8@kylinos.cn>
In-Reply-To: <20261211-for-selftests-cgroup-v2-0-2b322c75c4d8@kylinos.cn>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796952262; l=1269;
 i=lihongfu@kylinos.cn; s=20260915; h=from:subject:message-id;
 bh=ceucLRLCz1ATRnTdnYiQs9V5Im6aUBzKZEcUstNPXV8=;
 b=PIezs58+OIPcJOa7EXYNlO6iLdUi6gm+Sfqqj0EUxNGADFOqzKc934uPDSPsNLeodip2WEH/a
 VjExTQjCcr4Bm4t0ZkhMK+kNa8D7ZX2IZH6oCPi6j+R8sJUBoF8ui8V
X-Developer-Key: i=lihongfu@kylinos.cn; a=ed25519;
 pk=rUpDSpB3neoNZRlGG6dHlFb3RepiJakcev+ucyqaZzw=

From: Hongfu Li <lihongfu@kylinos.cn>

tcp_server() declares a 1 MiB stack buffer inside its write loop and
hands it to write() without initializing it. tcp_client() throws the
received data away, but write() still copies the whole buffer to the
socket, so whatever the process left on its stack is sent to the peer,
and Valgrind reports the write() as using uninitialized memory.

The payload is irrelevant; use a zero filled buffer instead, which also
moves the 1 MiB buffer out of the function's stack frame.

Fixes: 5f8f019380b8 ("selftests: cgroup/memcontrol: add basic test for socket accounting")
Signed-off-by: Hongfu Li <lihongfu@kylinos.cn>
---
 tools/testing/selftests/cgroup/test_memcontrol.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/testing/selftests/cgroup/test_memcontrol.c b/tools/testing/selftests/cgroup/test_memcontrol.c
index e91bd6f452a1..639aaac03948 100644
--- a/tools/testing/selftests/cgroup/test_memcontrol.c
+++ b/tools/testing/selftests/cgroup/test_memcontrol.c
@@ -1315,7 +1315,7 @@ static int tcp_server(const char *cgroup, void *arg)
 
 	ret = -1;
 	for (;;) {
-		uint8_t buf[0x100000];
+		static uint8_t buf[0x100000];
 
 		if (write(client_sk, buf, sizeof(buf)) <= 0) {
 			if (errno == ECONNRESET)

-- 
2.54.0

