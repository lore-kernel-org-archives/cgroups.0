Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798036616;
	b=r9V3vcmtrUEUVXMACr/O7uhkx3TmXX/CITsYjYJOTCWhcqcrb8gRfl6PBUrYdF+byIPl
	 8sGd2MYc7Z4WMsOcjs49dQgb3ZLPuE/g4k8oK6P3zA1cLa458ZochuVEvc3LWEzp4XNoz
	 9RlYOGqkev1wQ1MYIVsggpTrlcV2Gb8KiHspyzYUzero0NHZnSilVjQw1jFhisf3tc/Ap
	 lvJ9D5KxK8WimalIU2gBWcrVOzGFFlgMkBx7e4DItN1VVONMceBR24EeNcAtTgL37jsab
	 mFEoPtPiFH/f3vZz+xr4zpXwEgQVqjGWuY3+L98BGfrXD61F29LBu/LvjccpEUf/3XA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798036616;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=i4C0CuSLK/F41pe96hpbOWT/JDYzzG170+3qNReQ++Q=;
	b=bXR+LFUkRLFeqd7wJ3cj1qZyleiTEyT/tmXsHAT4J+hyr7mB/Jh6hhxfSNStA/u/1IDK
	 m4zcMgYGRfWjB/AhBd7Jfj8dMsU/efgrTXEPx+sF+WnkmEzVuOo3q8dJqOj4iqwSltIoa
	 YDDd/MgfLMQKPG076kVuVgjydwr5Vnj0RatJedC4dNEnjQ+o4JYn3bkbcLWZ1id6k02F9
	 U5i/cf1fjGGdPsxp7NPX/27oX6S51EP43Yb4fBXcIi42x64KWJNj54SzL3PC9LQT4jzcZ
	 VE7/Hg/t+WeMws90OxAgWtRaDsxmZJiFLRHkieMoAmvoXwV0TQzURt5gdXE3TNnMPag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H1tO5sv5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61A33606A68C;
	Wed, 23 Dec 2026 14:36:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H1tO5sv5
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798036616;
	b=J342d3UXK5ECRVi9CyaQJ8k97Lf/iMq8lxOrckaOG7ZGC4qQx9r80h1eZ9g34iNTObWO
	 Ocfa46aww2XAOc073mDWJf1Fl/N3mlbBpcRPlQtgeb5GQsiXUrnQtIjczzJim7NUvgpO4
	 w7q5jaHoadXysacMJWUt5XX4SFle+GpRNsatfKp20ee2oDJduQcHeuxp+DNIOVEJSH8ov
	 SozpKOFPRIeonyIMMX/qL6MWavNuv0rH8tblIbQwzVtXlRtA5lBrLpGMgjWCJJ/xWlAYT
	 gxpqV72sZlHqXo9cUfzErlKMlw83IYLrFc75nUA4lXydMc90ht4h/lS67YGeNCYwgXQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798036616;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=i4C0CuSLK/F41pe96hpbOWT/JDYzzG170+3qNReQ++Q=;
	b=K2QjnaiexATyJAvADeXk1bVT6ePxksuQ/A61zQU3EavN2xeElwx6af3CCQ7Y7LRjCmy+
	 FNxiP6IUzKrS5GP/bPB5zaNxsfTfiF0XUIV2IVqGvrMIY+Ml+XG7xh+Y5D+qOdLcF3F3E
	 YhzsaNzKUlxVCTOr9YyyB+bUhdmA7tuE5Akf/z0Z5EGyGnDP5tKuL5L6QdnIOV4IoR6UJ
	 6+Rn4xoB3a2zXbtvM7C6vWybvGOqFe8NLIWxeWsNoVvTZmkQ37kbIejvnkupi9bjs3c9/
	 WW/DtUvVi3n58ldRmru1+OK1SCJ66phLn2IUTi+MbfsHoJ9etfdWkwPCAqB+4uyoNYw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E4BD61F000DD;
	Wed, 23 Dec 2026 14:36:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798036615;
	bh=i4C0CuSLK/F41pe96hpbOWT/JDYzzG170+3qNReQ++Q=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=H1tO5sv59/riRNrdkHS2QSc2zYVjuC4FnxxaHY91BMZA+VgPnZy6Cbw/uLO3YMfr2
	 3KQRchCmvWTGawJ4PiSpNKeo2IJ2PW8Ek21fG/Yj+1t0ZPlxLuuu7XsA/bI8i/ckIh
	 tlsNDMaDmEQ45p3Tv90+AINIxryyiVFi5va/d3WKRKzrpw1PG7sc+E/BT94cmoh8rO
	 vsrBWZvwsjTUVkEXNzbDSZai8fEonYRHRKK6f2kJzJEjUj78o/HstxnuNMWHUX04ib
	 YvcokXahGlt7M89at2ft7782rlo58FmT7apHctdkZH7GUBhToPp/wlqobuFXZTplE1
	 /SOgBKJypt1dw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6F4975700A;
	Wed, 23 Dec 2026 14:36:54 +0000 (UTC)
From: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Date: Wed, 23 Dec 2026 23:36:55 +0900
Subject: [PATCH 2/2] selftests/cgroup: test memory.zswap.max with THP
 swapout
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
Message-Id: <20261223-zswap-max-recheck-v1-2-4303ee403756@samsung.com>
References: <20261223-zswap-max-recheck-v1-0-4303ee403756@samsung.com>
In-Reply-To: <20261223-zswap-max-recheck-v1-0-4303ee403756@samsung.com>
To: Johannes Weiner <hannes@cmpxchg.org>, Yosry Ahmed <yosry@kernel.org>, 
 Nhat Pham <nphamcs@gmail.com>, Andrew Morton <akpm@linux-foundation.org>, 
 Tejun Heo <tj@kernel.org>, 
 =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-mm@kvack.org, cgroups@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Shakeel Butt <shakeel.butt@linux.dev>, 
 Joanne Koong <joannelkoong@gmail.com>, 
 =?utf-8?q?Tom=C3=A1s_Senart?= <ts@perfloop.ai>, 
 Hao Jia <jiahao.kernel@gmail.com>, 
 "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>, pdaejun@gmail.com, 
 Daejun Park <daejun7.park@samsung.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798036613; l=5776;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=UV7MpowtjapVhuQRMSYQuvBXVOCiUtFcTVHdAasJ+Ms=;
 b=ptrxGQ1oyaTXUn1YCcwpLW5gZ2RtM+c/dZ26pRMVVtFOqmZ9QSknm95K0NNPI+pP9PMavSZTk
 qbFHyyzq0piDjuZfdM8/gd3YVpNVl5dAdXqx8apnBhXBGRICfGB42XZ
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
Reply-To: daejun7.park@samsung.com
Content-Transfer-Encoding: 7bit

From: Daejun Park <daejun7.park@samsung.com>

Swap out 64 THPs from a cgroup with memory.zswap.max set to 1M. Fail if
memory.zswap.current ends more than four THPs above the limit. One is
for a store that starts below the limit, the others are for concurrent
reclaimers such as kswapd.

Without "mm: zswap: check memory.zswap.max again after writeback", usage
reaches 17.3M with 2M THPs.

Signed-off-by: Daejun Park <daejun7.park@samsung.com>
---
 tools/testing/selftests/cgroup/test_zswap.c | 134 ++++++++++++++++++++++++++++
 1 file changed, 134 insertions(+)

diff --git a/tools/testing/selftests/cgroup/test_zswap.c b/tools/testing/selftests/cgroup/test_zswap.c
index 751cb2286610..b123928ae0a7 100644
--- a/tools/testing/selftests/cgroup/test_zswap.c
+++ b/tools/testing/selftests/cgroup/test_zswap.c
@@ -22,6 +22,7 @@ static int page_size;
 #define PATH_ZSWAP_ENABLED "/sys/module/zswap/parameters/enabled"
 #define PATH_ZSWAP_SHRINKER_ENABLED "/sys/module/zswap/parameters/shrinker_enabled"
 #define PATH_ZSWAP_STORED_PAGES "/sys/kernel/debug/zswap/stored_pages"
+#define PATH_THP_PMD_SIZE "/sys/kernel/mm/transparent_hugepage/hpage_pmd_size"
 
 static int read_int(const char *path, size_t *value)
 {
@@ -559,6 +560,138 @@ static int test_no_invasive_cgroup_shrink(const char *root)
 	return ret;
 }
 
+#define ZSWAP_MAX_NR_THPS 64
+#define ZSWAP_MAX_LIMIT MB(1)
+
+static int zswap_max_thp_child(const char *cgroup, void *arg)
+{
+	size_t pmd_size = *(size_t *)arg;
+	size_t size = pmd_size * ZSWAP_MAX_NR_THPS;
+	s64 usage, zswpout, swapped, split, limit = ZSWAP_MAX_LIMIT;
+	char buf[BUF_SIZE], *map, *mem, *p;
+	size_t thp = 0;
+
+	map = mmap(NULL, size + pmd_size, PROT_READ | PROT_WRITE,
+		   MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
+	if (map == MAP_FAILED)
+		return KSFT_FAIL;
+	mem = (char *)(((uintptr_t)map + pmd_size - 1) & ~(pmd_size - 1));
+	if (madvise(mem, size, MADV_HUGEPAGE)) {
+		ksft_print_msg("MADV_HUGEPAGE failed\n");
+		return KSFT_SKIP;
+	}
+
+	/* Half of each page is random, so that it takes space in zswap */
+	for (size_t off = 0; off < size; off += page_size)
+		for (int i = 0; i < page_size / 2; i += 256)
+			if (getrandom(&mem[off + i], 256, 0) != 256)
+				return KSFT_FAIL;
+
+	/*
+	 * Small pages can write back the whole excess, so all of the memory has
+	 * to be THPs. Read smaps_rollup, because memory.stat can lag behind.
+	 */
+	if (proc_read_text(0, false, "smaps_rollup", buf, sizeof(buf)) < 0) {
+		ksft_print_msg("cannot read smaps_rollup\n");
+		return KSFT_SKIP;
+	}
+	p = strstr(buf, "AnonHugePages:");
+	if (p)
+		thp = strtoul(p + strlen("AnonHugePages:"), NULL, 10) * 1024;
+	if (thp < size) {
+		ksft_print_msg("not all of the memory is in THPs\n");
+		return KSFT_SKIP;
+	}
+
+	/* Reclaim may stop early while writeback is in flight, so try again */
+	for (int i = 0; i < 10; i++)
+		if (cg_write_numeric(cgroup, "memory.reclaim", size) != -EAGAIN)
+			break;
+
+	zswpout = get_zswpout(cgroup);
+	if (zswpout < 0)
+		return KSFT_FAIL;
+	if (!zswpout) {
+		ksft_print_msg("nothing was stored in zswap, is there free swap?\n");
+		return KSFT_SKIP;
+	}
+
+	/*
+	 * A store that starts below the limit can exceed it by one THP. Allow
+	 * three more for concurrent reclaimers such as kswapd.
+	 */
+	usage = cg_read_s64(cgroup, "memory.zswap.current");
+	if (usage < 0 || usage > limit + 4 * (s64)pmd_size) {
+		ksft_print_msg("zswap usage is %" PRId64 " with a limit of %" PRId64 "\n",
+			       usage, limit);
+		return KSFT_FAIL;
+	}
+
+	/* The excess adds up over many THPs, so a few of them prove nothing */
+	swapped = cg_read_s64(cgroup, "memory.swap.current");
+	if (swapped < 0)
+		return KSFT_FAIL;
+	if (swapped < (s64)size / 2) {
+		ksft_print_msg("not enough memory was swapped out\n");
+		return KSFT_SKIP;
+	}
+
+	/*
+	 * The pages of even one split THP can write back the whole excess,
+	 * so a pass proves nothing.
+	 */
+	split = cg_read_key_s64(cgroup, "memory.stat", "thp_swpout_fallback");
+	if (split < 0)
+		return KSFT_FAIL;
+	if (split) {
+		ksft_print_msg("THPs were split on swapout\n");
+		return KSFT_SKIP;
+	}
+	if (zswap_shrinker_enabled()) {
+		ksft_print_msg("the zswap shrinker can hide a limit overrun\n");
+		return KSFT_SKIP;
+	}
+	return KSFT_PASS;
+}
+
+/*
+ * Check that zswap usage stays near memory.zswap.max when THPs are swapped out.
+ * Each THP adds more entries than one round of writeback can remove, which is
+ * SWAP_CLUSTER_MAX (32) per node.
+ */
+static int test_zswap_max_thp(const char *root)
+{
+	int ret = KSFT_FAIL;
+	char *test_group;
+	size_t pmd_size;
+
+	/* Larger THPs would need gigabytes of memory and swap */
+	if (read_int(PATH_THP_PMD_SIZE, &pmd_size) || pmd_size > MB(2) ||
+	    pmd_size / page_size <= 32) {
+		ksft_print_msg("no THPs of a suitable size\n");
+		return KSFT_SKIP;
+	}
+	if (cg_read_strcmp(root, "memory.zswap.writeback", "1")) {
+		ksft_print_msg("zswap writeback is disabled\n");
+		return KSFT_SKIP;
+	}
+
+	test_group = cg_name(root, "zswap_max_thp_test");
+	if (!test_group)
+		return KSFT_FAIL;
+	if (cg_create(test_group))
+		goto out;
+	/* Reclaim can start while the child fills its memory */
+	if (cg_write_numeric(test_group, "memory.zswap.max", ZSWAP_MAX_LIMIT))
+		goto out;
+
+	ret = cg_run(test_group, zswap_max_thp_child, &pmd_size);
+out:
+	cg_destroy(test_group);
+	free(test_group);
+	return ret;
+}
+
 struct no_kmem_bypass_child_args {
 	size_t target_alloc_bytes;
 	size_t child_allocated;
@@ -837,6 +970,7 @@ struct zswap_test {
 	T(test_no_kmem_bypass),
 	T(test_no_invasive_cgroup_shrink),
 	T(test_zswap_incompressible),
+	T(test_zswap_max_thp),
 };
 #undef T
 

-- 
2.43.0


