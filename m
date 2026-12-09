Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841339;
	b=kSYxDuUF1OaXB1vjrjYNw4ABMjomMxSsvyV8THk7yZuf+TjSzAn1RfT8FVmlWGD6O4VX
	 R3ManLb8qrnWcupLqA4Tlua0RnGaBF1oiCjN3dxPGLB4tD/Ytu2sYV/bJUQMrG5WONELJ
	 Omp7bvSwBFDczxFrL4hIAPEVjEtIWdWGQqWQvWxJOKmPVa/m/HPJ2jm4V7Hg1JgpOuOcv
	 fTgBHzM7VmpBtWqvmpfkyN9pyj+ld3xf1v3k5s28qHvsIyTzQoY3gwfIgken66Yb913hD
	 XeImoJtuQvPeZipIQ8cw0WtOaDcNzJO6wXyMERBlrhWzPDVapv3SZMHmmKQq7sKje9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841339;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=h4mwVIBI15pnG/smOJaEdPkqmrrJM3Jpb4kDiGwjtqA=;
	b=KJmaSnYvDHR/upmTtaP7GexONAW6qDCxt2P0Rkj8mdnu2lWWvqtyyEIN0LW9K/Zae31y
	 btiFEBYQPYZ1mvcBMxlmNKf6prkOxDuO+D2+beXNInT1wyaREePRjRaKe/3h6TajsQ8IG
	 7CXDqYKQF9gVt6TJNIIE57VsQ5CNmnI+PBN5KRgh7FY6D79Qr/MIZjGo6UCI+lKanBirf
	 zNz4WItLlMewHNQkb8h193dt/w+wubRYEwnSvemlkw1VkipmpfW1yOlx+DdJhjOZLTx+Q
	 BzG7WTmqVUwJzeE5B9RIA5HxIterEMNeLmBvtWbcoZOfwN0chHg1EJgrcwFR/hh3G/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PYjwCmrN;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC6B2606A338
	for <cgroups@vger.kernel.org>; Wed,  9 Dec 2026 18:35:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC6B2606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PYjwCmrN
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-387486ad5abso2525728eec.0
        for <cgroups@vger.kernel.org>; Wed, 09 Dec 2026 10:35:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796841338; x=1797446138; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=h4mwVIBI15pnG/smOJaEdPkqmrrJM3Jpb4kDiGwjtqA=;
        b=PYjwCmrN6aC5RN++e6eG2u6zSomOH94Rwq37bdUBeJsakuZyNSRHQabx3pEB4GIoKs
         KH+H50S+CXITU2Fub3wLmLg6NKZxTvliNpN9tzoF0q6c/TEk0w2v+bEGU5PvBv78fqhh
         dDQ/wc5NE56nav/BSEGB+cRT4ss4eIRggEp2G+e0fNmPUrpyYpSYTBNPykzsgZLm9deG
         T8JmMKHi7De+geqeI78ZCsyRlQzPQF+0mVGJqscJ0H/w00Mb0gREdR/9EMt3CnBrILHs
         PeBS6t9C9uDUj+EJdfXCctDjExT2gqe23T4mnSRBY2XogXaOhmrHiDWsKFyBphLz0ui8
         yKGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841338; x=1797446138;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h4mwVIBI15pnG/smOJaEdPkqmrrJM3Jpb4kDiGwjtqA=;
        b=2R/uwEySDYXhXpgoJRUrY3tyjoECWCfy2Q2D3W9oFFrJXeyPBHKEqrRXcm7XIvv/nx
         7+E3XRFUgSjR4/PedtDRUnTgYuGaPz+4/Cnkmf2XqvQ3uJuF1L9QnST0wvntw658fkoj
         9DhFHEbzSXhOZHhEWuS+9luZPP0zPYnaXarPUQcFR3HyrOlrQgG9lag5gV1cDZ4GbnPu
         hxIgBDSIAbzKDScwT6Zbr+9hYkxWwFV06Q04lEYbjhR6k4hiHxtNBDUipflUrq6txV49
         yNDvCmU2/NaKSNZhJ97TMFG7LmNGfhyvp1xF1uzkQqtSWjpQsDWcXsvBe9Cy3pNkjHiP
         sWJQ==
X-Forwarded-Encrypted: i=1; AL+hErE71oItinW+1i3VffJKPbp+MzPcFfBVK0Anark3LOF1BnJneZWQM09/w5HvUZv6cA6R7FpGXoOn@vger.kernel.org
X-Gm-Message-State: AB4q+uHaZdA5FQs/UeaURVjsJQX+PWfjGbftyXcKU+yE3SSSHBVFmRvY
	qz0N/h7UyJ7QqA28q806jspIQhe5dfT0+nL02V63QHIwiBeQnzMsFk4sChMnMhBs
X-Gm-Gg: AZFdTZdinbWymWrDN5DWDizR+JDZxwu5dZGOIYuNk6ahJDLCIze9k0knPqcvWj/iIxo
	6KS6ctiODMV23D8q7ciXAMVjFYyndA6BMf0Q6jX5J5RVEbaBUiA9Waj1V8amXnKxAaNwosD/Pl0
	djGRFucOEvaG8sQm1tSOYKZwwD+v4HMyN1BWq8Bhss02TBC227rrPki3Mrinp5U2QIvdpaQPipi
	qUdp04DozQgC5EG8rge0uAdiszVzFOEciuCctSfmPMlhFOT0++3FiP0YmU1Y6h96ZXjXlN/Znn1
	cga/wwQodvaeiNzNRUL8kkORukjf2PxxEk7XA4Tcw94vUVzaavWFMsuz8PO37wN80X56piYdiHr
	5oyleDq/JL5CAzjfI+i7Zxkn9sLiCoGPnfHh2mHssIfpCXlCE3VWcQ70HZ2Pg6G5i+oxqBh955l
	va1AFMyG3Kb3F4+DM6ybh1ogfwNMcM2TlWLmYTnhT2DMVxj30SFA/xUYS/BJTd1P4yFCJtN9Khu
	BjW8YEOsg92PUZeAmro9lcO9BjF4ajIgoDNl6iPwq/E6SF/1N/F5HYL/spfIgDFdqtAb+UbAEGW
	9nzaabomS/E3DQD9r0auAc1NB3IjlwQwMnmfqP/Y+O4J
X-Received: by 2002:a05:7301:fa18:b0:389:cbf4:eb31 with SMTP id 5a478bee46e88-389cbf4f57dmr694077eec.8.1796841337794;
        Wed, 09 Dec 2026 10:35:37 -0800 (PST)
Received: from jin-INTEL.cs.utah.edu ([155.98.68.8])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6b06bsm11302471eec.12.2026.12.09.10.35.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:35:37 -0800 (PST)
From: Jin Huang <studyjinhuang@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Harry Yoo <harry@kernel.org>,
	Dmitry Rokosov <ddrokosov@salutedevices.com>,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	Jin Huang <studyjinhuang@gmail.com>,
	Sashiko <sashiko-bot@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH] samples/cgroup: fix iterating over inotify events
Date: Wed,  9 Dec 2026 11:35:08 -0700
Message-ID: <20261209183508.704693-1-studyjinhuang@gmail.com>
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

monitor_events() walks the events returned by read() on the inotify file
descriptor with:

	event = INOTIFY_EVENT_NEXT(event, length);

INOTIFY_EVENT_NEXT() decrements length by the size of the current event,
but evaluates to (event)++, i.e., to the address of the current event,
which is then assigned back to event. So event never advances: the first
event is processed once for every event in the buffer, and the other
events are never processed. Moreover, incrementing the pointer skips the
struct inotify_event, but not the name that follows it, if any.

The listener watches a single file for IN_MODIFY, and inotify merges an
event with the last queued event if they are identical, so read() only
returns several events if an IN_MODIFY is followed by IN_IGNORED,
IN_UNMOUNT or IN_Q_OVERFLOW. For example, if memory.events gets modified
and then the cgroup gets removed before the listener reads the events,
it reads IN_MODIFY and IN_IGNORED, but it processes IN_MODIFY twice
(failing to open memory.events of the removed cgroup each time) and
never reports the IN_IGNORED event.

Make INOTIFY_EVENT_NEXT() evaluate to the address of the next event,
which follows the name of the current event.

Fixes: becf65296035 ("samples/cgroup: introduce memcg memory.events listener")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-931fcb88-b5ed-442e-a32b-f2bdfd007822
Cc: stable@vger.kernel.org
Signed-off-by: Jin Huang <studyjinhuang@gmail.com>
---
Tested on x86_64 (virtme-ng guest running mm-hotfixes-unstable): the
listener is stopped while an OOM kill in the watched cgroup modifies
memory.events, and the cgroup gets removed, so that after SIGCONT it
reads IN_MODIFY and IN_IGNORED at once. Without this patch, it processes
IN_MODIFY twice; with it, it processes IN_MODIFY once and then reports
the IN_IGNORED event ("No IN_MODIFY event, skip it"). Likewise, with
fs.inotify.max_queued_events=1 and two OOM kills, it reads IN_MODIFY and
IN_Q_OVERFLOW: without this patch, it processes IN_MODIFY twice; with
it, it reports the changed counters once and then the overflow event
("Unknown inotify event -1, should be 1"). A user space test that walks
a buffer of events with and without names using the macros from this
file visits each event once with this patch, and the first one eight
times without it. The patch applies to mainline as well.

This patch was prepared with the help of an AI coding assistant (Claude
Code), which also wrote the reproducer and the test.

 samples/cgroup/memcg_event_listener.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/samples/cgroup/memcg_event_listener.c b/samples/cgroup/memcg_event_listener.c
index 41425edbd88a..a74ad2d1f549 100644
--- a/samples/cgroup/memcg_event_listener.c
+++ b/samples/cgroup/memcg_event_listener.c
@@ -23,7 +23,7 @@
 
 #define INOTIFY_EVENT_NEXT(event, length) ({         \
 	(length) -= sizeof(*(event)) + (event)->len; \
-	(event)++;                                   \
+	(void *)((event) + 1) + (event)->len;        \
 })
 
 #define INOTIFY_EVENT_OK(event, length) ((length) >= (ssize_t)sizeof(*(event)))

base-commit: e5c9999bfe5331f468ac88b01dc7519575b46d05
-- 
2.43.0

