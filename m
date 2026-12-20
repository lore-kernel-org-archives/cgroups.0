Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.244
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797732184;
	b=hyjuAqu2VTeiI/IXc5FSZDjV/8IHHyrovd3BadLpwWRJG13GD7GsToIdFZMHilXSi6j9
	 6zdpbuYoOijOzWIoT/2XTm9Z6yaERZ9EsLQkA+29gWcZu6bUdYKMTKlKi1GBgkkdfRaXG
	 abGsy8WhMK7ONK1CvmR+ZjZKLXCPADP9M8Vbn5T+9epd8LY00zhEkMYYbpRD5qH50dhkN
	 ZjGBO8cYCZXgeG14zTFI3qaoQ0Gi9JU3bX9SAhTcyUAiZQgsnWfI6k5VshFp/OLx+7nFg
	 +XGE9V8p/G9IAXTGI9lNpVVdDOkch6nhMKFM6fwbu05eSw37mnrhBDDiBu4i/Ms6Tgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797732184;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oCOMiZC7hPS2ZnBkNI0acsKE43EEVRMKNfjAV9oGgI4=;
	b=ZWWrwl6x0GYZqW43eltsADBBrsZrouVuPSdb8lEY3L/GAYZirp9Wwu1DLF3RyUPk7Bc8
	 028vRdS0cqQ9cFW+T2ovPXfmNa8O1owULoc87OvAJlGU2YTAA14YYk19+CVVUL1DpQ6TZ
	 7Dh/4LHkfSh2PAbmBV8deLdva6F9xots+mW6MzK4zS++KGaimMULY8MBwW4aQIlEOGunc
	 e3GfAF5z/GIavoimV+ODKPZVgnAFjZ9ND9NDCFLAegoH+/BYaskWp8klggZjzeyB+NcDF
	 jhPXZRKEEc3z7Ci4cz3CmE23gc7pdQft0mI8vuQv1cDDFKvV52lS8e7GA2VLgchngww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=feYNVKXC;
	arc=none smtp.remote-ip=91.218.175.244
Received: from mta0.migadu.com (out-244.mta0.migadu.com [91.218.175.244])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7507B606A333
	for <cgroups@vger.kernel.org>; Sun, 20 Dec 2026 02:03:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7507B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=feYNVKXC
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=3JucCelhbjA/ItKVrZP7iiuTNl7XAEUWBOYo8VlRKds=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797732181; v=1; x=1798336981;
 b=feYNVKXCtWxcLpnN/UuGLDMpG7CZ02QuvN10tjgXPIQATFo5iRvsn2eLbFsHso+8X6YxoUhJ
 5dsxSCXQqym+MpTiqO6diPnZKbBQv+orOYXaASF58lqILN/RRo9GiOhLpLJ9uZ+XhkIuJtjnWgf
 w+U0SNrDQZfxT6s/v+/xkQXk=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 3cb835b2e510cea6;
	Sun, 20 Dec 2026 02:03:00 +0000
X-Mizu-Trace-ID: 3cb835b2e510cea6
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
	stable@vger.kernel.org,
	Chris Down <chris@chrisdown.name>
Subject: [PATCH v5 2/8] cgroup: refuse cgroup.kill in invalid domain cgroups
Date: Sat, 19 Dec 2026 18:02:34 -0800
Message-ID: <20261220020240.1706607-3-shakeel.butt@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261220020240.1706607-1-shakeel.butt@linux.dev>
References: <20261220020240.1706607-1-shakeel.butt@linux.dev>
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
Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>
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
index a5b2e418663b..3a5a7b8c4631 100644
--- a/kernel/cgroup/cgroup.c
+++ b/kernel/cgroup/cgroup.c
@@ -4571,10 +4571,12 @@ static ssize_t cgroup_kill_write(struct kernfs_open_file *of, char *buf,
 
 	/*
 	 * Killing is a process directed operation, i.e. the whole thread-group
-	 * is taken down so act like we do for cgroup.procs and only make this
-	 * writable in non-threaded cgroups.
+	 * is taken down. Only a valid domain (cgroup.type "domain" or "domain
+	 * threaded") contains whole processes. The subtree of a threaded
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

