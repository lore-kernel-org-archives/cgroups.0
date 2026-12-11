Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796952292;
	b=q2QYhCwOKaI31fYeDUyhxmg3y1ImLMf+OwkTK2Ub87Jze9RCaRQz4E78NJBSMEW89L9L
	 1JzUWZsyjH6Gu7027jG9P3K2HDeEmIOpE7ZM+GRHNYOsth5jGXKwVwhT18ERooWAjfiOK
	 RpoovDe6ZewI/Qrn2y+VSwvWbDcG3s002jbsnA/MXym+ZXaHHYLUqfJ9hcwqiCINvBmQk
	 dyqPERT65WJgHA4u0taEdxszV7ohus9iObDGss8AHW+kVjIr3Biug2nfn3dGZUXWWtl6a
	 ws5o/cggitpBr3As+G0ZcWOYBMATU7o4mOzKJ+TrPc9UAQeWUxpIOiTmrpDGcPKI6pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796952292;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=hOz1MIPva5ZJ8KjpERj4Js64oZiAGcMx/RcScJ0deVE=;
	b=aaeIZn4Lmb3cz5h/N3nlSGvFjb1dUROWvNOm63Q7Nu8aysaU0wu/UtfiBs+2g6JHFFBp
	 TJuv1atz72gVrlHJjNbwOFoKLABrN5/GbvEtSd81ugd5DJiItPgYe74EsVLjKfwhddNxm
	 o1hUsERQ8BMoUmkQp2M9sed7kEZEWRNWs+dKGoqZpfIF9BD+pvnODaxwhHHUZrZmbJrBX
	 +zMIHIabHbsitviSPJP0HoWMWUliqaTlE87QU5XYZqIma7fvF+7YKhPUqZx3h2kJY9OW8
	 Edea8VMF06e829LIEhNpDLPJXZFRaXPqEbq15jzrd9U9JsPZOOU+knf0B30QDkBZD4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=v4UUen7P;
	arc=none smtp.remote-ip=91.218.175.155
Received: from mta0.migadu.com (out-155.mta0.migadu.com [91.218.175.155])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8860E606A329
	for <cgroups@vger.kernel.org>; Fri, 11 Dec 2026 01:24:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8860E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=v4UUen7P
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=yzgJRn7ql8hrVXoGETBfeOuVklw7a2ULxfZmAQnhZWI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796952289; v=1; x=1797557089;
 b=v4UUen7PTOQRLLUxwAy1dz8gcbN8zodZedUP5YLfcrj2P0olBT3KAika6YV6RNFhn4qnoYu/
 ppDSjPz+XoCzQYZsxbAOYZ3/1JqPGcCj4nFXie50FjlaYelVuPdZ1GrraIwNWnmjVzy4187i3ay
 EJtJXqs3QLrs9fcGbfy402OQ=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b49c681cd6f64c47;
	Fri, 11 Dec 2026 01:24:49 +0000
X-Mizu-Trace-ID: b49c681cd6f64c47
X-Migadu-Flow: FLOW_OUT
From: Hongfu Li <hongfu.li@linux.dev>
Date: Fri, 11 Dec 2026 09:24:01 +0800
Subject: [PATCH v2 3/4] selftests: cgroup: check the initial memory.current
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
Message-Id: <20261211-for-selftests-cgroup-v2-3-2b322c75c4d8@kylinos.cn>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796952262; l=1294;
 i=lihongfu@kylinos.cn; s=20260915; h=from:subject:message-id;
 bh=hfw/UnjLPGl7HbxpJCKdOsdcPX0xJq+bP6jn1RcP7xM=;
 b=uuv8HJ020peumla4IhSuFT0gT2Vi1m1dGfbQcHeFPC+PckePcwjsu8u05gY3SO+vtGKhCj10D
 iImLTxCERkDAxvr4iaOkbx14rI7dWV0HPeldRpbG4bC6BEoVXS5JlnU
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
Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
---
 tools/testing/selftests/cgroup/test_memcontrol.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/tools/testing/selftests/cgroup/test_memcontrol.c b/tools/testing/selftests/cgroup/test_memcontrol.c
index 639aaac03948..4407610a002b 100644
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

