Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.94
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835349;
	b=toO9OxHDodXEVhkGN18iurRErhaNCf6BXQLjjCrPZL5U3sUDdQCcvjDrZ2/loMvZ3if3
	 iNKrZ44U4vywp6N85UTNb6d+wGzqyaomGPg8qoTnwHL9RIpKAf8T4NjsOU7bdB2C5KTZW
	 D7wNKGXzy7YBAuo/XzqvE6Ml1MFAbHlZ3j1wxFXZcjkGjBwP+1AmTwmdgADMpdAcXfl4Q
	 G1xskmH3pKY/+gum0ydnQzZYgCGDkgQar3+nOLRnKVCwlA9ThNyYwufV/OB69aNeSqnM7
	 DBaT9WbITqH41JqlY/dSjHl53oQ8UwtYJc7608UsoVu3YXcvQ17oon/IKMo0PtJnLqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835349;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5BPdv6sNeqtxWSVwNN4nZFLsYUgZwh7Xr+Fb/8qVLII=;
	b=Kq6ILPqtonA0d8uHdaLWe7ujHMu9dh7i/puaeN/FWfhlxzRGqEs9nQFtTHgR3i2zUriW
	 VIzzr5UfIYCWCD6UPIt8ivgVEEuaBRucvzsw81V8MEQC1TITm/UmY6XJ1ugQEzKQE0cp5
	 HjUV4nHlBBUTnneOjsTJ36go6v52sWbi3VUBBCtHUZp70HXOy9+skXQnHoh6NTJjKk+q+
	 UAU+bL6a1GZ64difa80rVKyg/YvjST+3Qh2Kf7bH6suoK4KZwuZftrwh7fKaF78YuWu21
	 Gzli3yo2msM+9TZ0lO+1B4dbpqEf+SU4Qe7OQT0UZPQCljdc8pZIgDO7Wh2O9UZCu2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=CI7iT5iH;
	arc=none smtp.remote-ip=95.215.58.94
Received: from mta1.migadu.com (out-94.mta1.migadu.com [95.215.58.94])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA09E606A681
	for <cgroups@vger.kernel.org>; Wed,  9 Dec 2026 16:55:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA09E606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=CI7iT5iH
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=b8+QXSgKoGjIhHLwI3gt4z1quKHkuAM0EUu3TTZ4Irc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796835346; v=1; x=1797440146;
 b=CI7iT5iHRZ3kppYhpDF0KBKIeD/WDa2CsblfmgjB0olXZp0suki40NhHu2tUnVtJuGUXhO1P
 /YYGOzHykQle/d+ofrw9hlCG4RIPDN93YgSxYxUNUDatwvDkYCd30miGZ7RQYdaa6hpzpTXE28X
 oU/AIbx20+F+AaZNkeK8srrs=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b6c3d19fc0526de4;
	Wed, 09 Dec 2026 16:55:46 +0000
X-Mizu-Trace-ID: b6c3d19fc0526de4
X-Migadu-Flow: FLOW_OUT
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Tejun Heo <tj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Koutny <mkoutny@suse.com>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Christian Brauner <brauner@kernel.org>,
	Oleg Nesterov <oleg@redhat.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Suren Baghdasaryan <surenb@google.com>,
	"T . J . Mercier" <tjmercier@google.com>,
	Usama Arif <usama.arif@linux.dev>,
	Meta kernel team <kernel-team@meta.com>,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Sashiko <sashiko-bot@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH v4 2/8] cgroup: refuse cgroup.kill in invalid domain cgroups
Date: Wed,  9 Dec 2026 08:55:19 -0800
Message-ID: <20261209165525.3433580-3-shakeel.butt@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261209165525.3433580-1-shakeel.butt@linux.dev>
References: <20261209165525.3433580-1-shakeel.butt@linux.dev>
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

cgroup.kill refuses threaded cgroups, because killing is a process
directed operation: killing one thread takes down its whole process.
But it accepts an invalid domain below a threaded cgroup, which can hold
threads of processes that live outside of it:

  mkdir -p A/B/C
  echo threaded > A/B/C/cgroup.type    B becomes a thread root
  echo threaded > A/cgroup.type        C joins the root's domain, and B
                                       becomes "domain invalid"
  echo <tid> > A/B/C/cgroup.threads    a thread of a process in the root
  echo 1 > A/B/cgroup.kill             succeeds and kills that process

When a cgroup turns threaded, the threaded cgroups below it join its new
domain, also those below a thread root such as B. Only a valid domain,
whose cgroup.type is "domain" or "domain threaded", contains whole
processes. Allow cgroup.kill only there, with the same test that
cgroup.type uses. This also refuses the domains below a thread root,
which can't have tasks, so they had nothing to kill.

Reproduced in a VM. A selftest follows later in this series.

Fixes: 661ee6280931 ("cgroup: introduce cgroup.kill")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-241838@kernel.org
Cc: stable@vger.kernel.org # v5.14+
Signed-off-by: Shakeel Butt <shakeel.butt@linux.dev>
---
 Documentation/admin-guide/cgroup-v2.rst | 6 +++---
 kernel/cgroup/cgroup.c                  | 8 +++++---
 2 files changed, 8 insertions(+), 6 deletions(-)

diff --git a/Documentation/admin-guide/cgroup-v2.rst b/Documentation/admin-guide/cgroup-v2.rst
index 2f792ff29425..0a2b6459c184 100644
--- a/Documentation/admin-guide/cgroup-v2.rst
+++ b/Documentation/admin-guide/cgroup-v2.rst
@@ -1059,9 +1059,9 @@ All cgroup core files are prefixed with "cgroup."
 	Killing a cgroup tree will deal with concurrent forks appropriately and
 	is protected against migrations.
 
-	In a threaded cgroup, writing this file fails with EOPNOTSUPP as
-	killing cgroups is a process directed operation, i.e. it affects
-	the whole thread-group.
+	Writing this file fails with EOPNOTSUPP unless cgroup.type is
+	"domain" or "domain threaded", as killing cgroups is a process
+	directed operation, i.e. it affects the whole thread-group.
 
   cgroup.pressure
 	A read-write single value file that allowed values are "0" and "1".
diff --git a/kernel/cgroup/cgroup.c b/kernel/cgroup/cgroup.c
index 02f4f57b41f7..7dc1a51fc45c 100644
--- a/kernel/cgroup/cgroup.c
+++ b/kernel/cgroup/cgroup.c
@@ -4390,10 +4390,12 @@ static ssize_t cgroup_kill_write(struct kernfs_open_file *of, char *buf,
 
 	/*
 	 * Killing is a process directed operation, i.e. the whole thread-group
-	 * is taken down so act like we do for cgroup.procs and only make this
-	 * writable in non-threaded cgroups.
+	 * is taken down.  Only a valid domain (cgroup.type "domain" or "domain
+	 * threaded") contains whole processes.  The subtree of a threaded
+	 * cgroup or of an invalid domain can hold threads of processes outside
+	 * of it, so refuse those.
 	 */
-	if (cgroup_is_threaded(cgrp))
+	if (!cgroup_is_valid_domain(cgrp))
 		ret = -EOPNOTSUPP;
 	else
 		cgroup_kill(cgrp);
-- 
2.53.1-Meta

