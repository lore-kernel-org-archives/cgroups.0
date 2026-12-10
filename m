Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796864519;
	b=H2+XRt5l1vFfvLb88KI58nHwdJYk/GY5ZAQr4z40hOgAZ6XpegZjLshP1fickzIUUD40
	 F6sWze0l5d2Y3HZvGpU13VjCdy6KJ9LydUVTffiTlmXTWBnAEsNBgY4exmRklPU5/MG3A
	 HD5iXh0fnmrX5pbD/Mt151ZCeQxZuGs487jK9rg5IASPWKW8uTzl+foxMMtxal7nkMRh5
	 Pa6bS+grhb6A8zN1z94HDeLPzpvF7eWc9c2ukd+Y6teMvdXu/B2RGEfHW8RqWOFUMvazi
	 VTSVE6vgM4SryfLvpGxCh0NuzZmGzceq2gYXdWZQG1T2jPB9JcC005fiaeww+hToINA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796864519;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6BlWQlrExd2OhH+F1qYk7ivALHZ6TpKhE79ha+QyKLY=;
	b=dqzge1hzmT8r5Tgqrzf+L5WP1O7gn2dZE7HiWtBmMej3UjhJEk2T76k0Hk/jZcTdC7qh
	 PfmcF4Imxdq7ZLZlazYUxaos15g1Y+6dyhxuYI9r85h3YnI//IHU3jRZDI9RYqkRNJKFE
	 /sl4ssSo400tZTrSYJM/UGOlMqQYokFLgI+1oLapQ47AQOajcnCN+unOyuNbd9e5Fxirx
	 1iwpmP/uLpb8P7N9Id5UDjhOfz5FwfloJV4JozSg+TxR+8migtJeLtyqkjdiQ+6/sr0nQ
	 ypKMZElz4O9kQ9YI+aX2acvqHQkHTqJwGelrQov300L3Q768S+o+Yzvzg9AUcL+vfBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IpEM8GBB;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BF70606A325
	for <cgroups@vger.kernel.org>; Thu, 10 Dec 2026 01:01:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BF70606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IpEM8GBB
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-386d1859e1cso378657eec.0
        for <cgroups@vger.kernel.org>; Wed, 09 Dec 2026 17:01:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796864518; x=1797469318; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6BlWQlrExd2OhH+F1qYk7ivALHZ6TpKhE79ha+QyKLY=;
        b=IpEM8GBBIbphrkQKPJhf2nX/lUbuDFqxIsV7Abaj1/bXOHwGlWEpeqYCv9eQXDXZff
         3XDMViRpPkpilx596PbTufr7yBzvzzDAJLqZcWNvoYhmfSvShaVpgH8l1pYHpjejPN/v
         WxjIpw9XFA+BDOT69t6DjWWlq5e7sjrUQ/BzaYMQFGChVaQBczW1NZL9qlKcaciuV63T
         ouFu/4MrDd7WRtceqoOjN1wZ2/sHemm1a44T8fSA4AQWq0EebMXyvCYAA+ZAbDf/VBBb
         8T1oCyZsnKXi1pDUeY1oI4L7QsDCiz+jvhK1ofesXnZwCpsmTxOwUaF5LD62wwo8uwcb
         wDPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796864518; x=1797469318;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6BlWQlrExd2OhH+F1qYk7ivALHZ6TpKhE79ha+QyKLY=;
        b=RFrXKSxX8219d5sRxpt5GsVPFnXbAEaXiKhA/WhhGgOuY8xiNUgIZagRk2a5kBPHt3
         MYyuZ2UjiAc+bSB8rBmZ65QzKZnfbcQHBigjDHGC7iZqPZJMTtlVjgVJSekjYrhRy0nj
         EZWWFQgwr/XfGP7xSNGCvJ8jdhlofhLSHaN0lFrJjbgeZdtK8REk7m0SwFqncDuVBSGc
         9bi+s9HEC/VafP5vK5YrQVGRnDI5DDAaWXofKDrUd77JLRFzs8FgfCqtFEyMOnZBnb/R
         a+tDsFyc1gn0CBHAWN6u7U3pM2yK2qih6f6+L+1mWhUfuDvyl5+rgszd3mWZ5+SraGM8
         e2UQ==
X-Forwarded-Encrypted: i=1; AL+hErGhp1BEJGeLTP0qWqERd924bgkqUrtlO1dOXSPGbM9ZXT8mU+FEv8kUvEZXZInu98ib0r59RMh5@vger.kernel.org
X-Gm-Message-State: AB4q+uHunlvj+UCXpBTSPxxdSruBGDJ0MGl+pmT0XbN2mm/SpL9xka0L
	3R1znF/HJ1vM2e1mrHDs7goPcAS11pKya8yzmBS5hrDX6+4uNpRau9h1
X-Gm-Gg: AZFdTZdAKnvJ11JZN6cnGHhhjUXP3emt6KodxLQJlHkkStSFhPuhGWUHjOji5+X1SLT
	6m1HHPufOgfDiiL7TWaCrj+YuRJ9cKzUczXizi1blWuO5Mbe8V7BJ8x6ZL08ALK247T+a1V0H6v
	v1uNmB9wF7BFL0B9pxlLgJaAZZfmkj7H5avN+FvkqrRziRuYvUR6sf5tUuYDXjRjN9n9yet0ezF
	lpJIPJN6QeAgZrajBdqv/5DfUHC7UYqj5EnbVhdFFq2SkeT8nuIqe0MFTyvXmWC0qYu7HJePg68
	9uFanMORPBTh4ThwiRGFXofMyFRqHNTnChMz+948PkFeGiOYGKHk34e/sl6JuiO7y1sggjPUVCX
	1Jgsh0P3wUPVwl69B/3+b52POLonUcntxbfAwqPbEeiPsntm9kGQ25zSolbC3V1+RdvfcvWqB9n
	8qdIfwY8/r6MfWGSINRsDh3PqCNsNYXR7XDB9KJPA9QL8JTl0RDjr6fI76y49814PFtYP1FG4pQ
	QswhzPSQjDlIlMhgWi8HOIENMC12BUzRmBmIxRWGjTFLxs6/FEDTcwWx4h3xyPwHwUiXQO7LYKb
	YHu4ye/NjKTL2OB4scrmR5rczUAHgdLfUabFF3HP+BhTtBPO2kYXHMIbk7N0Rac+pBU=
X-Received: by 2002:a05:7300:7fa6:b0:387:632e:ab64 with SMTP id 5a478bee46e88-389ccb3fcdbmr1825476eec.13.1796864518073;
        Wed, 09 Dec 2026 17:01:58 -0800 (PST)
Received: from jin-INTEL.cs.utah.edu ([155.98.68.8])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becacae2sm26748796eec.3.2026.12.09.17.01.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 17:01:57 -0800 (PST)
From: Jin Huang <studyjinhuang@gmail.com>
To: Tejun Heo <tj@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>,
	Shuah Khan <shuah@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	Jin Huang <studyjinhuang@gmail.com>,
	Sashiko <sashiko-bot@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH] selftests: cgroup: fix pipe fd leak in test_memcg_sock()
Date: Wed,  9 Dec 2026 18:01:25 -0700
Message-ID: <20261210010125.723547-1-studyjinhuang@gmail.com>
X-Mailer: git-send-email 2.43.0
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

test_memcg_sock() creates a pipe for each tcp_server child it starts,
through which the child reports whether it could set up its listening
socket. Two error paths jump to cleanup without closing that pipe:

- if cg_run_nowait() fails, both ends of the pipe are leaked;
- if the report cannot be read, e.g. because the child exited or was
  killed before writing it, the read end is leaked.

The leaked fds stay open until test_memcontrol exits.

Close the remaining pipe ends on both error paths.

Fixes: 5f8f019380b8 ("selftests: cgroup/memcontrol: add basic test for socket accounting")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-fe34da2e-65ed-4efa-8c39-30afefad3e4b
Cc: stable@vger.kernel.org
Signed-off-by: Jin Huang <studyjinhuang@gmail.com>
---

Tested on x86_64 (7.0.0-43-generic host kernel) by running
test_memcg_sock() from the unmodified test_memcontrol.c with a non-root
cgroup as its root and comparing /proc/self/fd before and after it:

- with pids.max=0 on that cgroup, clone3() fails with EAGAIN: both ends
  of the pipe were left open without this patch, none with it;
- with a 512 KiB stack limit, tcp_server() segfaults on its 1 MiB stack
  buffer before reporting: the read end was left open without this
  patch, none with it.

An LD_PRELOAD fault injector forcing every other exit of the bind()
retry loop showed no leaked fds and unchanged PASS/FAIL/SKIP results,
and test_memcontrol tests 1-14 pass (the inotify tests after them block
on this host kernel independently of this change).

This is independent of "selftests: cgroup: fix unreaped tcp_server
child in test_memcg_sock()" [1], which touches the same function; the
two patches apply in either order with the same result.

[1] https://lore.kernel.org/20261209225026.714127-1-studyjinhuang@gmail.com

Tool use: the analysis of the report, the fix, this changelog and the
tests above were done with an AI coding assistant (Claude Opus 5.5 in
Claude Code).

 tools/testing/selftests/cgroup/test_memcontrol.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/cgroup/test_memcontrol.c b/tools/testing/selftests/cgroup/test_memcontrol.c
index bb673012dcf0..c0dc41cb8cdf 100644
--- a/tools/testing/selftests/cgroup/test_memcontrol.c
+++ b/tools/testing/selftests/cgroup/test_memcontrol.c
@@ -1444,12 +1444,17 @@ static int test_memcg_sock(const char *root)
 		port = args.port = 1000 + rand() % 60000;
 
 		pid = cg_run_nowait(memcg, tcp_server, &args);
-		if (pid < 0)
+		if (pid < 0) {
+			close(args.ctl[0]);
+			close(args.ctl[1]);
 			goto cleanup;
+		}
 
 		close(args.ctl[1]);
-		if (read(args.ctl[0], &err, sizeof(err)) != sizeof(err))
+		if (read(args.ctl[0], &err, sizeof(err)) != sizeof(err)) {
+			close(args.ctl[0]);
 			goto cleanup;
+		}
 		close(args.ctl[0]);
 
 		/* Skip if address family not supported by protocol */

base-commit: b83b037f934ea2bca81cc159e11e6814bb435ac7
-- 
2.43.0

