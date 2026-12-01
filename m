Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796089981;
	b=ZFlfh82DIstxSx6XbYKorH2BeGLGhnZAfc6hQuWoSP7rbvicasrf6k7th5kFMkI/4pz1
	 lPXJodokB1wIkbyv3wed/0QB1SOhdCjFnRMNNTTXhrNrg/rNPTrQXwNUqz5zDYitl4ldB
	 f8tOeqws2Nh6qDPoIjUPmPerzkufMuL0y+U/RRmIQSoBR4iNu7qH6vxwGsZYFkqAQQjJg
	 Ss6xF3aOQ2r0X5239WnSxP2txKD9bAz4yqC1aoGCKj675xO4WlNh9N7Yu3pFGtNLal/bP
	 Z42ZV3ePbB8zsYqyeG5TnQBgU3YmubnAU7uwTZlC9R3dTDeYVdtTmgwOIC6hgSz/iVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796089981;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=K5DDe2Ym3FneKUKK95l8fmzCQU2LXMExFwsgm4E9XyM=;
	b=lVSTW4onPAMgoMRX7lAy1rZFkIyZ9WcHwgDfzt4K8zX8aOPFIcq9wFcxWdK/bwxFPR+A
	 Z8KBtu9FFgaUk7RJqxLRUfLAFdF49YnxECiM0+kBmkZLf4ceq+/X7fXugVnADkqSPUyh4
	 aPf4FiwPcQioMuzVYL8AmL2LA4Y+hKi5SAH9TyEqEaPKLgK8um+fEwU7FVepODmmJ1o10
	 XMrZgVTupbIP38+YRfwN122UUA2j1p0jxIz7Lhdxn4r4JzQgn7l8z05nmD0O1pEG5IP8T
	 pF9Xl6PikzGiMq3qR/f0DQ8vvwdi+X5XLeRjg7u7p1tEOuNWO3HghV6X6escZxlM6WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RpDFx7xz;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D10EE606A32F
	for <cgroups@vger.kernel.org>; Tue,  1 Dec 2026 01:53:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D10EE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RpDFx7xz
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4a2d6d01ecbso59147275e9.0
        for <cgroups@vger.kernel.org>; Mon, 30 Nov 2026 17:53:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796089979; x=1796694779; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K5DDe2Ym3FneKUKK95l8fmzCQU2LXMExFwsgm4E9XyM=;
        b=RpDFx7xz4i5GYEBRkbWjBmSEAulmRnb/KkPqq2BsSNzSy8gAJ6zyE/QgVjNXV0Nkm6
         HKqMlojU0vJB6nQNIASgSlIUspHkyw141kCxESbe9KVD12LQMJKtNuIf4SW7MWydnu1q
         jyUfsRMDRufJRqUjcGDAy15nvSxdpx4bTXEOtG88w+abHSEKXiCn4wDmNvYrWh58FLhN
         f3t9FaBZ9x+aT35bknRlnA/oEEdz82EshaPbAsOJQJzrsH33qvLLEuZKJqllv8Psz8XY
         DCgfxufnb/a9lWzw/OnshTG0Lt9WFFs/Kl+mUOvSLCRjoLCMCUhadKZStgJiuA0GQl0X
         R4Jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796089979; x=1796694779;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=K5DDe2Ym3FneKUKK95l8fmzCQU2LXMExFwsgm4E9XyM=;
        b=1E2VRyTh4VvW0rZBdpHJ4kKMM/oqaeETHx+DfO2Vwvi8SllLxyF5MsgdodTY/nyV7b
         /k4W9qS4OAk4sxef0tBNpbCD6ufRZSKXU0Tm4PqiTFV7WE8K0PNi1Fqfblxe4NxO/r9k
         Qn3lOsizgu2BWZGr9nBo7ckdXdtkG/wD3j05xtxJd5RAKIpeD2Cfx2gp9GGhf90dnCPo
         fv7tD1K6bsph2IIzg0zei+SIugyE3G/iKz+K3XVbVFoEPxfsEUK247PsM7G8rAW8PIzi
         lrYGdVHgYybJ0Xm1HIaigR0vJtyT94gK4H51yrVYmvVmnprlf9BH5+e4beRyEwGNx0lQ
         Zgsg==
X-Forwarded-Encrypted: i=1; AL+hErHFkmcSZwYrbOETlbSPbMpMRbIHPY7BgbaPoiRzVfkYT4I8Te5pQDgMrUACMxP2rG+LC3qM/2/x@vger.kernel.org
X-Gm-Message-State: APuU4Z+tn62IfPQ+bOStTZZcQ25DdWpWV0kA8c2GguojuzQ7roswjaVY
	VvIIXy66Y/Nnu5vb6obwqlUlArB8R5UufUlzqi9W4H0Au5juzLmsLWeD
X-Gm-Gg: AZFdTZdkagGk28YT4usJY8jEbTT4ueDLT+4S5l2hYabsEKXu6e9ERu9Nt10+pxLVueV
	o8vNehSf9ZZWN0wcQ/W3ZqBJKxqCvJqADOX75LbHGU0Xr1ZIwmQyDdjMzY4kkXKrf/gSowNSyUi
	F9K+8Tabd2ffwy/gr8OCLR62f+7nBUsy8/QgKu5fDnsGpUU2rAXTvLwY9MuI3dc3qE6sVnYas39
	1ejziXrPT/hEYvn3yL2NrN8/Rfg7f5MN8PLokn06To4RKURZVWvqgH06S490nXbpTo/pmTb0GsN
	VunKM4DPXhTq3XwrrYbu8jiOC1ny9XWY+GvpCQEysX2W+zv0/Cn+/DP8ynb4ymuHUPhaFwuvJhS
	FuFDZIzS0632oW8MS86ySkl9/VWhIaNAjh/OIfS8ysk8cm2/h+37JVxn69tRztufVyWrd8+bPLb
	wdpiN8q2zSHv7FgNZRfJfiSAbCLlFnWdrFPrsy9JyW7tgdYIKcSM/aD4JXOrrot9WUlLh9dTXeR
	JEnLV5UXmLUUJ6yYihtu2Gv514yoX9v1rcpXyAvbH0NGMray+qPg3LPR9FtQTj3Da0e69G5cklS
	WFKFUhq6JS+Totab9e18V2nJj00O0pBDIuxrxXE=
X-Received: by 2002:a05:600c:4e0b:b0:49f:e772:6ddf with SMTP id 5b1f17b1804b1-4bb8881ae90mr727629845e9.32.1796089979107;
        Mon, 30 Nov 2026 17:52:59 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1199037055e9.6.2026.11.30.17.52.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:52:58 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-arm-kernel@lists.infradead.org
Cc: Ryan Roberts <ryan.roberts@arm.com>,
	Tejun Heo <tj@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>,
	cgroups@vger.kernel.org
Subject: [RFC PATCH v2 08/43] cgroup: Use DEFINE_GLOBAL_PAGE_SIZE_VAR for the kernfs_ops tables
Date: Tue,  1 Dec 2026 01:51:40 +0000
Message-ID: <20261201015240.1017259-9-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201015240.1017259-1-ericcurtin17@gmail.com>
References: <20261201015240.1017259-1-ericcurtin17@gmail.com>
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

From: Ryan Roberts <ryan.roberts@arm.com>

cgroup_kf_single_ops and cgroup_kf_ops initialise .atomic_write_len with
PAGE_SIZE. With boot-time page size selection that is not a compile-time
constant, so it cannot be used in a static initialiser.

Define both tables with DEFINE_GLOBAL_PAGE_SIZE_VAR() so that, for
boot-time page size builds, they are filled in at boot once the page
size is known.

No functional change for compile-time page sizes.

Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
Signed-off-by: Eric Curtin <eric.curtin@docker.com>
(cherry picked from commit 565a75cff5df277dedade0680ed7a3810a4d7d44)
---
 kernel/cgroup/cgroup.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/kernel/cgroup/cgroup.c b/kernel/cgroup/cgroup.c
index b3657e72db99..0421e88179b7 100644
--- a/kernel/cgroup/cgroup.c
+++ b/kernel/cgroup/cgroup.c
@@ -4495,16 +4495,16 @@ static int cgroup_seqfile_show(struct seq_file *m, void *arg)
 	return 0;
 }
 
-static struct kernfs_ops cgroup_kf_single_ops = {
+static DEFINE_GLOBAL_PAGE_SIZE_VAR(struct kernfs_ops, cgroup_kf_single_ops, {
 	.atomic_write_len	= PAGE_SIZE,
 	.open			= cgroup_file_open,
 	.release		= cgroup_file_release,
 	.write			= cgroup_file_write,
 	.poll			= cgroup_file_poll,
 	.seq_show		= cgroup_seqfile_show,
-};
+});
 
-static struct kernfs_ops cgroup_kf_ops = {
+static DEFINE_GLOBAL_PAGE_SIZE_VAR(struct kernfs_ops, cgroup_kf_ops, {
 	.atomic_write_len	= PAGE_SIZE,
 	.open			= cgroup_file_open,
 	.release		= cgroup_file_release,
@@ -4514,7 +4514,7 @@ static struct kernfs_ops cgroup_kf_ops = {
 	.seq_next		= cgroup_seqfile_next,
 	.seq_stop		= cgroup_seqfile_stop,
 	.seq_show		= cgroup_seqfile_show,
-};
+});
 
 static void cgroup_file_notify_timer(struct timer_list *timer)
 {
