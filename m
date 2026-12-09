Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796778608;
	b=soC6UH4cI/m0mS35TaKI8Poyw59ehl62p8NTAC6Kw2K9nw96OyN+OXShPfeS+I6jq+JA
	 JleL4eCsYRzOGBJgKoC3JoG7jmkPv/c3NutBFofPs36rnjjYVqqx4gUvxGWCTD8PfpH25
	 73Yu+t2Zr0rkkWSUVLdai2H0Kh4nNvICDhyu01Gm0iPvGZ+IwEdp7LEHF6r0YPJ2Uy/6j
	 LdSVudtddWXVEDLcR3u8zkXwx9xCTxSI+k0Xp1qwfVKUBxl1hshUIyRnHBUGGGSeRX5jl
	 16h+q9v/EOtwWFaGDBE+0h9RMyWLb+1pfiIUTFudZPrbpNghNp8zD7vppXmXDsEUUOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796778608;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=gh+dabmQZkv2Vcl9XciIXaskXZ6nC7lSOhqZaUJq5sY=;
	b=4OTZ7+zrD/PtI3yEo/KDA7aFmT/K5kbZiiUUHrU4fEbaivx0cPBMTdguoejwKquTGjZm
	 Tj3VLvQrp6n6sEdZr3Xgo0uueZV2oE1e1UCCSaiNMwxdyG+zjOjTelR1P4NR4ZewIw8MS
	 jZlH1EWWaGQ6pNacNOPheYfb/r8Jzobb541h6Wzao86nAZOeWeXIfrmrF+TTnZaKkcfhk
	 ntkmLDWSPBoVj5fNlMOPyB0c+/FbdB4qxh+5dHCEmf4Q1y+JG9SKXL0ypup4VcwZr+Muh
	 CMzvJMd/a29FMbL74EPlCtmm0dDSxxWc057ynjZFhVVwfLV9j7hLhKl+wYB2AYjtfwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=bKzyLZB8;
	arc=none smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFD48606A32F
	for <cgroups@vger.kernel.org>; Wed,  9 Dec 2026 01:10:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFD48606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=bKzyLZB8
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b6fc6923f7so6131417b3.3
        for <cgroups@vger.kernel.org>; Tue, 08 Dec 2026 17:10:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796778607; x=1797383407; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gh+dabmQZkv2Vcl9XciIXaskXZ6nC7lSOhqZaUJq5sY=;
        b=bKzyLZB8j7BRrJothn7NWPpZtfzvjtS3sjDdD5AcVTotvAHhJNvzpZtk90/TAIU7vT
         NZiFr9/co1TDHBGBqg6hkYlo/J8vBFHU/n789+bX7+DGit0dq1XbxtDGu97oOJ185Dm/
         XNpzT+EnicP7+r+epPZJ95D8tsHYafSFGCvzg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796778607; x=1797383407;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gh+dabmQZkv2Vcl9XciIXaskXZ6nC7lSOhqZaUJq5sY=;
        b=WM2sfWmejhJFDZxgATthcZqMPaw47aXT2QLbCD/PYxeL9N+Yw85kJwa/3lhfgDAVgn
         zeb7ydTgXDz3hCFxmySrWgMCa4S/ERw5+WEOdy6jzz4DuLAEpZxy8L/uHNs5uSkzdi9s
         N6ggLva+d70wvYA27QJ4IZKkcc+JFK309z9BV7IXf5uEODTKSdzhj9kvtK9pGbTzEvLo
         fxUOPF3KLcjFVHf1+wMmmyk2cOMwgFWg4ba5LiGF5LYENkOXY+oi5wSOkJQxokYq1ewT
         oK6d5fYU+pP2w+uLmCjEcBlAhM8oiqV0tpqXlR/YcOcPAcUpwqL9ylAP6UNWbAIU/b9r
         yVxw==
X-Forwarded-Encrypted: i=1; AL+hErEiRBhP6LHtYr9Oc7eSCyvi8F7jsgEjkjv3EjIwj8pbGO+++yp8Va29hWSKHAbFpaQNovBGlWz2@vger.kernel.org
X-Gm-Message-State: AB4q+uG/iK5Y1qVxatcg6xV+aF3JwpoP6bPF6Cj09+7sCrTHmCLTRXcz
	SLD1dcNuS+UzwBz/qlTrI+7poYiVfGW6kLLb8n09zRZUhO/S9903x3PvPeDSkBfaBhA=
X-Gm-Gg: AZFdTZdoG5pQ6Grj800tGMonBxQNhz9L8V5zqxTRvhECEzqLoWI9UUEH5+qk5T4D8Zc
	/nc6eOp+kXg+UTnY0aT5DOHGEjUxsLuM5WbaWweBfw+duWeNIDFGYXuhKvdykxWSydEpWe+n2JS
	p7+IsPIVP0bLYJ3qaxtsIbjML/pkcVYMZOLWMq9Vklrell4TGqJx/RrBcL+jaqRAttkA69vjjg2
	qOv5sKTyVfe/hrNQwAg3qaDqOBSx9Mn1ghWfwNDKJzQUkOpAcU9qQ1MKNtIWeMfIHw/HmJ+b9/v
	Y9tWyte17uh2qlPbE6fZ4+hEuIGlC4F7Y6zSqWMtr9ag/Pto0tQV9KxKydsRVEq88ma0PW/kvFz
	jTXE/lFyVO4ND85TJdltPTioIKisqK7HFvKsc0GVgcYCer0gMT3FWGM3HNmkZSbDt9t9vtbqY2b
	70q2qe8kiJQCCABmFDCIdckaCAo7eiejTuUqDnI0Of36VlI902fNBby7hhw++4KodED7qKGLUYa
	5e5I44KfvwLYlPPEy+l67AeY30J3fY8GaOrCWvRx7Lh3CldYncTWLZDbDZN6rAy6HbeQeaZp1D5
	geztZhhTcQ3y5mAg4EVy3f/bHQRCKkRKTonznc2OVtpMw4RZdGv5ByHcs7vRRFkjMF6Z0jW6w7V
	1sfN6VFTEJGrJfOruzXdiiw/LWaQx0eav9e8bj0SBHESAXdOqV4rZ4nBpEORl2oTcnLisz1n8bb
	Y3hqApY30wbz1yCQWjD/bUnT6dUGvRIstJNJipxnDY2TqL7LRaeeNYDJ3agMgB32zWREp/nsV84
	dUC/YbwlgleN7yxYc4=
X-Received: by 2002:a05:690c:6101:b0:8b1:2b0b:eae2 with SMTP id 00721157ae682-8b735b4694cmr4784187b3.43.1796778606905;
        Tue, 08 Dec 2026 17:10:06 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b73670192asm3508277b3.42.2026.12.08.17.10.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 17:10:06 -0800 (PST)
Date: Tue, 08 Dec 2026 20:10:04 -0500
Message-ID: <1472e6e838629cf2cb1241095d895e772c01fe54.1796765403.git.chris@chrisdown.name>
In-Reply-To: <cover.1796765403.git.chris@chrisdown.name>
References: <cover.1796765403.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 1/4] selftests/cgroup: wait for removed cgroups in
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
    kernel-team@meta.com,
    sashiko-bot@kernel.org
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

