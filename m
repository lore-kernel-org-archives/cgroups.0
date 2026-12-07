Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670310;
	b=UJt/Ogg795Ap6BSzpkl6dICQdIiWqAX75qPCln0Zdp+VMhBf642Nku2Bu1R3hDt5a/Jr
	 01Zm2qK6bLJL4ODqotRcGyD98ly2TtT5SRVgys5Y7vOrg3ShrJqmLCuWXRON4Ek4878kO
	 yDIyrm8LnppFKXJl9falkouFng30vV0ljJ7Nbnxj9mez/JTpWIw2EYKWfN8ejHntTzFau
	 DO0LWtin9MgHJ8ez0RxZ3wq/VAoVld1/7Dc/5sclAQBgxmvB2DSKvMpHkiKo/CI0Kb1jV
	 Zoi9//GiFk2OhLYfps475f1R8MzUUwAgaZ4d5J4ZRxBktW287+RNzbrOJGlRAm/pgvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670310;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=gh+dabmQZkv2Vcl9XciIXaskXZ6nC7lSOhqZaUJq5sY=;
	b=FSkUJexU2OSRPSSoNnyjxYk++FM6KD53VoQIapUOJmDrLyhZWTA6ApgL4ojnqsct+YGA
	 qDv78cVzU4aBjriboXZauwsUpQKiVhAZKzK4AG+lBfAxR9f8JdP36A0rjPNSFC8pPwbXv
	 roxrUmJjMsiEzTMQdM1muRTPRzXvCSEK35fbtQXA+yis0BxkeKdhkoNU4+HPxjSYifkbz
	 /BTMdXlMDx4ZVAeWvNZeSPEv4Am5AmvnpP9GC61lPQk6d16/z82epaD1ITe+SXc9OuGKA
	 NqL1sGMx3zEBDzLQ0nBWH2+iqWxJrOdL9ptrF757kxLXImxif/cU58QKUCGR6Lc/HFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=G2MmUOQd;
	arc=none smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1D83606A687
	for <cgroups@vger.kernel.org>; Mon,  7 Dec 2026 19:05:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1D83606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=G2MmUOQd
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b724a664ebso2040817b3.2
        for <cgroups@vger.kernel.org>; Mon, 07 Dec 2026 11:05:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796670309; x=1797275109; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gh+dabmQZkv2Vcl9XciIXaskXZ6nC7lSOhqZaUJq5sY=;
        b=G2MmUOQdn2Y7VYN4UiFN3VPBVeG/GwSbvhlVa5alFaD1w4oZ1CojHdgt/cUlfSyZl2
         Fm2lIQeZmsrUNHM5qjDQ6FckIPSq9HzYg1NV0xKMXjZxjp5PrKX/fXYOyq9lW+0gTNAy
         j7nYh9qxtNZsQI1Yxy608QWflJkI3KwVk/LmE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796670309; x=1797275109;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gh+dabmQZkv2Vcl9XciIXaskXZ6nC7lSOhqZaUJq5sY=;
        b=A2Xs72YEdMcm7z+Uj+qrdfZOFHnAnCxaAQJcZQk1lv1IkPQBmAx2kf6Z+WJz+J0y5R
         PLwMebccXj5E8n5cjczkmLNCDKtY+iYSXw1K3uIy/3K41bXMFgIaB1eWgw0aBjM/87s/
         RP1RvXnXCsbut9ZKwQjjnZNux2mQoSKZ0zXxsxJbN9k/K+Y1IT+MzT1DO6onLmb4dwvn
         qD4iHP4zEqgo1XJj0zyZWeJWoFSSE3o+dEQn3wN8hWvIPrimQuqtEiHyE7QPEMR5tlgY
         SQ4gNb5i8HjWdxPRbdHGDn14dvw6G5F7hSDb8V4SnKGg82IGODXIGWi4mb7SGcn+rW8C
         sAGg==
X-Forwarded-Encrypted: i=1; AL+hErFtwYSsaddcz/0d/EG2BkvI+erxYVr8XYHwhf/O7lGoeEY8z7HbKM/F2LYvCEww75bqjJo79Oxo@vger.kernel.org
X-Gm-Message-State: AB4q+uGu4j991gXxGW0xraFgAKxwp+wvxJYrHdtLROr25k27RTjCEXLr
	7Xw7xa6AzbVfdfdjRTKskFZYcFff8ft2hXt9OX+rxu/lC6WI+dTyhqLhKRQvXivlSCA=
X-Gm-Gg: AZFdTZe5iD/TuasZoQGTPr2ng+EhgBqyKh3G0NwX+SeysVekDpEpE01slc48Y27/fvC
	oCegOGsSpTMv1gHhM+YcR31LiJJEpaOzqzjoGXekvo+HnA8C0TimhDOMdhbEsDM3rRSlRbhSntn
	cOLcBm+6hgm8MV8PRDKDDsnUrEflJqRg1jH8WdIvsxE+IAOO/je7pwQq78j7hs4jnnRpicCMfrX
	Rgy3F5uVm92vxWlarBDefT4P2wtWulH8LnNPGQAlUpyFh3AxwlY7CWdffvuyQrLcGkPR5yAZf25
	xlxcdwTPa3CdXIGbPM2hHF3gE/ynTDo4BIBQjtNeJKxUgzL/lNRdWQC4VsPjKungh/xeyi/s8bG
	BkhMzzJOXJ0DbON3iy9RDFiE0Z+ZsRkpeR1eQ0navvcW3mLHt8Dz0GDuOjmwv2z8GvFFv3Xz7dc
	0nANb7yUyZNabNQf3vn1MdF0r+U0yRB5cZRwtgtbNziwB3HvdApxgsSjcM+yqMuXMv/ultGXNcA
	clad0jSg514TkrhuqnZhWvD08W+Ke4lnMCyWqkGmtMYGz3or2WU4CiBH4E+uMKWA/Kh0F97uugh
	WyfiSRRiDk1DmgvkvXE8aKS7DbpTkih5F6JXtSYst1cG102j9KNXxnuvpbhRYaTusq0qmKpMHQY
	5qdSzacI2xq0UV6rKe2MnTRC2njdEvFrEY8XNxO7/DIvY1S2LedSgTgi70aD5j9mtPferfNIO8Y
	zyse0ZRYNUzpXsYWYZM3VvG74xJOeMgnJ1F0YE1PKtPTzzyx4XewpxxjukfOCfRb4B68QhwSwUK
	RJ2uOLKrrY0R96eJNj/lRI=
X-Received: by 2002:a05:690c:6813:b0:8b4:fae5:191 with SMTP id 00721157ae682-8b660d9e0c5mr37692047b3.56.1796670308616;
        Mon, 07 Dec 2026 11:05:08 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b66086858dsm49855357b3.7.2026.12.07.11.05.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:05:07 -0800 (PST)
Date: Mon, 07 Dec 2026 11:05:06 -0800
Message-ID: <aae18b9d1db0033d109b0290386c8d36f18a7e68.1796670031.git.chris@chrisdown.name>
In-Reply-To: <cover.1796670031.git.chris@chrisdown.name>
References: <cover.1796670031.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH 1/4] selftests/cgroup: wait for removed cgroups in
 test_kmem_memcg_deletion
To: Johannes Weiner <hannes@cmpxchg.org>,
    Michal Hocko <mhocko@kernel.org>,
    Roman Gushchin <roman.gushchin@linux.dev>,
    Shakeel Butt <shakeel.butt@linux.dev>,
    Andrew Morton <akpm@linux-foundation.org>
Cc: Tejun Heo <tj@kernel.org>,
    =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>,
    Muchun Song <muchun.song@linux.dev>,
    Harry Yoo <harry@kernel.org>,
    Shuah Khan <shuah@kernel.org>,
    Shuah Khan <skhan@linuxfoundation.org>,
    cgroups@vger.kernel.org,
    linux-mm@kvack.org,
    linux-kselftest@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    Joshua Hahn <joshua.hahnjy@gmail.com>,
    Vlastimil Babka <vbabka@kernel.org>,
    kernel-team@meta.com
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

test_kmem_memcg_deletion removes 100 child cgroups and then expects
memory.current of their parent to be within 64 pages per CPU of what
memory.stat adds up to. That allows for the charge that each CPU caches
for one cgroup. But rmdir() doesn't wait for a cgroup to go offline,
which is when the charge cached for it is given back, and the last
children go offline after the test has looked. In a guest with 2 CPUs I
saw this leave more than 128 pages in multiple runs:

    not ok 2 test_kmem_memcg_deletion

With the rest of this series kmem pages no longer use up the charge that
the charge stock holds for a cgroup, so even more of it is still there
when the cgroup is removed. Then it failed quite regularly.

To fix this let's look again for up to 3 seconds before failing.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 tools/testing/selftests/cgroup/test_kmem.c | 44 +++++++++++++---------
 1 file changed, 27 insertions(+), 17 deletions(-)

diff --git a/tools/testing/selftests/cgroup/test_kmem.c b/tools/testing/selftests/cgroup/test_kmem.c
index 30af47ad6979..52ffc617a5a1 100644
--- a/tools/testing/selftests/cgroup/test_kmem.c
+++ b/tools/testing/selftests/cgroup/test_kmem.c
@@ -26,6 +26,8 @@
  */
 #define MAX_VMSTAT_ERROR (sysconf(_SC_PAGESIZE) * MEMCG_CHARGE_BATCH * get_nprocs())
 
+#define OFFLINE_WAIT_RETRIES 30
+
 #define KMEM_DEAD_WAIT_RETRIES        80
 
 static int alloc_dcache(const char *cgroup, void *arg)
@@ -170,6 +172,7 @@ static int test_kmem_memcg_deletion(const char *root)
 	long current, anon, file, kernel, sock, sum;
 	int ret = KSFT_FAIL;
 	char *parent;
+	int i;
 
 	parent = cg_name(root, "kmem_memcg_deletion_test");
 	if (!parent)
@@ -184,26 +187,33 @@ static int test_kmem_memcg_deletion(const char *root)
 	if (cg_run_in_subcgroups(parent, alloc_kmem_smp, NULL, 100))
 		goto cleanup;
 
-	current = cg_read_long(parent, "memory.current");
-	anon = cg_read_key_long(parent, "memory.stat", "anon ");
-	file = cg_read_key_long(parent, "memory.stat", "file ");
-	kernel = cg_read_key_long(parent, "memory.stat", "kernel ");
-	sock = cg_read_key_long(parent, "memory.stat", "sock ");
-	if (current < 0 || anon < 0 || file < 0 || kernel < 0 || sock < 0)
-		goto cleanup;
+	/* rmdir() doesn't immediately put it offline, so retry a bit */
+	for (i = 0; i < OFFLINE_WAIT_RETRIES; i++) {
+		current = cg_read_long(parent, "memory.current");
+		anon = cg_read_key_long(parent, "memory.stat", "anon ");
+		file = cg_read_key_long(parent, "memory.stat", "file ");
+		kernel = cg_read_key_long(parent, "memory.stat", "kernel ");
+		sock = cg_read_key_long(parent, "memory.stat", "sock ");
+		if (current < 0 || anon < 0 || file < 0 || kernel < 0 ||
+		    sock < 0)
+			goto cleanup;
+
+		sum = anon + file + kernel + sock;
+		if (labs(sum - current) < MAX_VMSTAT_ERROR) {
+			ret = KSFT_PASS;
+			goto cleanup;
+		}
 
-	sum = anon + file + kernel + sock;
-	if (labs(sum - current) < MAX_VMSTAT_ERROR) {
-		ret = KSFT_PASS;
-	} else {
-		printf("memory.current = %ld\n", current);
-		printf("anon + file + kernel + sock = %ld\n", sum);
-		printf("anon = %ld\n", anon);
-		printf("file = %ld\n", file);
-		printf("kernel = %ld\n", kernel);
-		printf("sock = %ld\n", sock);
+		usleep(DEFAULT_WAIT_INTERVAL_US);
 	}
 
+	printf("memory.current = %ld\n", current);
+	printf("anon + file + kernel + sock = %ld\n", sum);
+	printf("anon = %ld\n", anon);
+	printf("file = %ld\n", file);
+	printf("kernel = %ld\n", kernel);
+	printf("sock = %ld\n", sock);
+
 cleanup:
 	cg_destroy(parent);
 	free(parent);
-- 
2.56.1

