Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796865965;
	b=CatyD8bKpazDf03vNPkwnzeWNepMbTZQrQ3xXWoTgjAe+cXgX8RuP662GRX71eVK7Con
	 hslphS0sGO92jHgpW+wxghUUvGMwglm6CO6Nk3KPc6MRmtL8m80ngNCLM0PjHXumsfAFZ
	 1IpSbjDxNmGwxKK9F9RWwKUDsqVh9vfc3/0s0SApG81SDYeC5uMeAYwk1x0+tYJ128lwz
	 nIZLW6GXJLrmDoxheYxwVB5YmLZcMyTOtUoGKTgFYcWzSyGZa/1dERV2JadlOPy5iIuIr
	 UFKqZZXSbMg3fTFxn5mrHj++MVZtO8Hp4pQAna/FqvjtIatUssrJB7YzEjVTysRBClQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796865965;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Zf05W2w5097Ad9/nonoe1XWmaQUJCcXykxZhBUZuuIo=;
	b=yUe9WDEIT1B52VZ3eid8SPGuncKnzPVwfvG/EHZ8tOHhlG39YyQwcAB7JHgvCAqga9D7
	 ck7CmCoduqRUylVMltLb4GjDUx+M1OcRj3gS51zMbyaoZ84s1gVXyEKbazeFJQgpuwMV0
	 WfsrO2pCiORukrPYwYDHiC49wFwO8j3G4ohSXMFF1Q0m9zBfRPXcVx2i0ibwGd7YIDipp
	 9PcwN+8Y/jamt4f2J5bqFxsmBpkFE97h5gMOI0XfWdlx8n2Cq6KpFCPOOHCHxMXlCCXT6
	 0C5alPs99h4WmvbW2uQt3PB2VnVYl3E9DlcJXqteaAG3MDFjJLYKLnN3ounW88VzgSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hoCX4Tu+;
	arc=none smtp.remote-ip=91.218.175.83
Received: from mta0.migadu.com (out-83.mta0.migadu.com [91.218.175.83])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 616D2606A31D
	for <cgroups@vger.kernel.org>; Thu, 10 Dec 2026 01:26:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 616D2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hoCX4Tu+
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=98Hd2Spt/UDZhTBeSplpzfWDSc81NfjNFOzt9o6kA4c=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796865962; v=1; x=1797470762;
 b=hoCX4Tu+SQXtWDBXxa+VJ7+VaNqdywp1nSx2Y5fSPvXXkri+i40PO1tZuPd9BnHmigvmAUo+
 2lSYmFY/UTySZRIagnS2IQEnPRclhljeD0guxy0PxN4lhx0O/HHbeFba2fNUD403Usu+mbFzHmX
 AMGHHfWnXH9WmQNCOJzeqP64=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 4b78ecd814ec03ad;
	Thu, 10 Dec 2026 01:26:02 +0000
X-Mizu-Trace-ID: 4b78ecd814ec03ad
X-Migadu-Flow: FLOW_OUT
From: Hongfu Li <hongfu.li@linux.dev>
Date: Thu, 10 Dec 2026 09:25:33 +0800
Subject: [PATCH 2/4] selftests: cgroup: stop sending uninitialized stack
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
Message-Id: <20261210-for-selftests-cgroup-v1-2-b433dc24dcbe@kylinos.cn>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796865939; l=1275;
 i=lihongfu@kylinos.cn; s=20260915; h=from:subject:message-id;
 bh=M4qmlBGyOsl35L0pLCwIk0B9lBz90Qd5SeI4LulParA=;
 b=inIuUqBVPhkqA0KcG2tKL8P2GmzN3c12Cu9uwKUthzfyMsA00+RIJ+J0j4ImmGnsAvHE0e6an
 u7Yb1hPlYmPA3lWfFl+cbVDXN1zduCL+MvQn7Q2cNNJggCkeEUm1cke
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
index e91bd6f452a1..d1619b25c116 100644
--- a/tools/testing/selftests/cgroup/test_memcontrol.c
+++ b/tools/testing/selftests/cgroup/test_memcontrol.c
@@ -1315,7 +1315,7 @@ static int tcp_server(const char *cgroup, void *arg)
 
 	ret = -1;
 	for (;;) {
-		uint8_t buf[0x100000];
+		static const uint8_t buf[0x100000];
 
 		if (write(client_sk, buf, sizeof(buf)) <= 0) {
 			if (errno == ECONNRESET)

-- 
2.54.0

