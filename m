Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.160
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796952302;
	b=TvSfMqcGi9FewUDOeo91GdUFtr4rTH5qwwpWt8Omy/htRic4zKKon26Kz2czCqpVXFed
	 DCf7JfLAcoIeYgQFFtbk2/vsVnwyPQpTkDpTXxGqbSSxybBDMxry+fmjQF+r9bbC4VADM
	 2uOjES4h/TQY7leAjzQEXVq233Bw7RAPdTgR/qEFRTrLv4uRiX5AppSfvKjp7JIkIwkIj
	 iBrBrf+xixX75U9HUKkni0kU3OAJzpJuINc8QpFCmhnaLOdZt140fkZoUum5rnvEChrNZ
	 1RvCuVl/kAlBoFP4v2AyBPLbn8nnd3Y+njm5eSIR1GFE2Mga8NqQPUBrITlx7+8jUVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796952302;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=yJvExbg5bFu5xQmOlkXPb0NuqpMQ95dd13zpUU6zaZk=;
	b=lii6MqLMR4Ka7Ogdy15gIedoTsGOUdPXDBrNqO07IUs4MkDC/xitxItXFQxyKMoDr/99
	 BJPLT6I4sjxWyUnK4pDZY27pJOpq+Pg20hg38s3R+A54gYT1mvhc3vM1CAVffGjT3lXFC
	 AShZUy4aq65uALGoCLW4UFonzWegBhrzvUPEHZnv9uJq+emXA5VCfIV3Mvqinnzi39uqi
	 ERIgd07DHBwb1YR2UM6n/Esm0T1XAHh2Pg7Ihrjiere+qzs6oLG4U1OrIoXq4+q8igWt7
	 jI2BxbOpSbhCLs1tV+jZas7+TVcc8syX0ptg41dNWC4kGWaoMKYupt8BT+wV7MD9lzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="JaXS/Rfn";
	arc=none smtp.remote-ip=91.218.175.160
Received: from mta0.migadu.com (out-160.mta0.migadu.com [91.218.175.160])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9EBD606A327
	for <cgroups@vger.kernel.org>; Fri, 11 Dec 2026 01:25:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9EBD606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JaXS/Rfn
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=OZegyzp6rLGKz1BDN7rQq28l89Ha1BEzjoGB0D+7Ofc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796952298; v=1; x=1797557098;
 b=JaXS/RfnM+YFe4g2lOmRKNZbsLtLsZZ2jxfbcIvfowhXa6ZrB7i8bQeUxI8xSVbnRPtBjhjO
 /Vg1Kv9ivlKTd2h5ylq+UWt/9AZesQdc8GjN1O0vYVL6J0jyNpapR9SRzH+OTF5Mo8hN78rVnPj
 ZG+ULEcDGcpNBNpuWyds68tc=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id f10f70d36846e010;
	Fri, 11 Dec 2026 01:24:58 +0000
X-Mizu-Trace-ID: f10f70d36846e010
X-Migadu-Flow: FLOW_OUT
From: Hongfu Li <hongfu.li@linux.dev>
Date: Fri, 11 Dec 2026 09:24:02 +0800
Subject: [PATCH v2 4/4] selftests: cgroup: don't report success when
 socket() fails in tcp_client()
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
Message-Id: <20261211-for-selftests-cgroup-v2-4-2b322c75c4d8@kylinos.cn>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796952262; l=1339;
 i=lihongfu@kylinos.cn; s=20260915; h=from:subject:message-id;
 bh=mgCffz17uDS8qixGN3m8EKn4FLoweQOu5cIhrjNnJP4=;
 b=RyMIuEFIW676u8S9CWsqSqmPW4jsT3D/m5ZNstXQnu5UfAhXVtwdfnOzXOVY2CJoRTntvSHbe
 NXk7W16OndKBj7CW3YoR/UUsFoL7TcTzkLAdPDoxVa3Rnm2I1Cvmoos
X-Developer-Key: i=lihongfu@kylinos.cn; a=ed25519;
 pk=rUpDSpB3neoNZRlGG6dHlFb3RepiJakcev+ucyqaZzw=

From: Hongfu Li <lihongfu@kylinos.cn>

getaddrinfo() returns 0 on success, so ret is still 0 (KSFT_PASS) when
tcp_client() continues with socket(). If socket() then fails, the
function jumps to free_ainfo and returns that value, so a failed
connection attempt is reported as KSFT_PASS. test_memcg_sock() then
trusts the result and calls waitpid() on a server that is still blocked
in accept(), which hangs the test indefinitely.

Reset ret to KSFT_FAIL right after getaddrinfo() returns 0, so a
socket() failure is no longer reported as success.

Fixes: 5f8f019380b8 ("selftests: cgroup/memcontrol: add basic test for socket accounting")
Signed-off-by: Hongfu Li <lihongfu@kylinos.cn>
Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
---
 tools/testing/selftests/cgroup/test_memcontrol.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/tools/testing/selftests/cgroup/test_memcontrol.c b/tools/testing/selftests/cgroup/test_memcontrol.c
index 4407610a002b..7aa87c6dfe50 100644
--- a/tools/testing/selftests/cgroup/test_memcontrol.c
+++ b/tools/testing/selftests/cgroup/test_memcontrol.c
@@ -1350,6 +1350,8 @@ static int tcp_client(const char *cgroup, unsigned short port)
 	if (ret)
 		return ret;
 
+	ret = KSFT_FAIL;
+
 	sk = socket(ai->ai_family, ai->ai_socktype, ai->ai_protocol);
 	if (sk < 0)
 		goto free_ainfo;

-- 
2.54.0

