Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.148.122
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797631749;
	b=4r0o5WbcoC655XGkKankWxT/iX/hPMV9I3SG9oKNzSONskdsM3gv+15FtQm/joSkMelw
	 YUAr7uhEaH63WJhTYArxOiiS/RDj2XEluP/1TTJeXiCX7vKt6fAb9RpAayguwfU3+YlfJ
	 LIZkWTuk+RjG6AtuMmNH7YtqxLInqHq1I7rtQbW2o/jJa1D2Hm/C3oDy2ENgIZm/uHab0
	 jSJI40XHft3lgLJRYnO/dTAVnTvoSmfFum7D98ORRYR192bYJ9XV+mZu7FUnB2xzo0b+u
	 H72Qx7X9RUM5tMFo5W7oq0GuSiu4mVw63CzoxgBioGel95Do3qjFBNIj9VmOWgHMSDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797631749;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version;
	bh=UWaLr5drneSoUu69lTJXWUz3p6BS/Nppmz7rjOFP+9k=;
	b=Nw8u1AKbuZ2Z3FULlxAEBb91/zbGx+E7qnFDxsfkA7YIwLpyp7TVQ6ssYPV2de7nqGaB
	 UUZNawgANhJmpc1QIpBt+2mHuUWmsFLC2XXhRXAj6w8qek7jRiJ+w/skV4ZsI8+OJkhPd
	 Xmta4FjpQramaeV9V4wzMc90JJB72V4V+Ox7pjAdN9ipLZQW+efsRoGDsEe2LKqGzvRHD
	 bPv9/1MAboLlTJZq+eJnXhlPma7Jq9BhmvwwhiSXRo0eAiK9yFInEXjk1h0A3ABdXTwYI
	 ahyVzvrLzSmQn+Bv6vpzlmqdbaVW2pwLesFOvltmTkTxsOPe60utYQRfsjtaGsXmzLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=coreweave.com;
	spf=pass smtp.mailfrom=coreweave.com;
	dkim=pass header.d=coreweave.com header.i=@coreweave.com header.a=rsa-sha256 header.s=pps05102023 header.b="O2EH9ZO/";
	dkim=pass header.d=coreweave.com header.i=@coreweave.com header.a=rsa-sha256 header.s=google header.b=S6l33mCv;
	arc=none smtp.remote-ip=148.163.148.122
Received: from mx0a-0072dd01.pphosted.com (mx0a-0072dd01.pphosted.com [148.163.148.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 985D5606A680
	for <cgroups@vger.kernel.org>; Fri, 18 Dec 2026 22:09:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 985D5606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=coreweave.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=coreweave.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=coreweave.com header.i=@coreweave.com header.a=rsa-sha256 header.s=pps05102023 header.b=O2EH9ZO/;
	dkim=pass (2048-bit key) header.d=coreweave.com header.i=@coreweave.com header.a=rsa-sha256 header.s=google header.b=S6l33mCv
Received: from pps.filterd (m0355329.ppops.net [127.0.0.1])
	by mx0a-0072dd01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BILjNfH2589125
	for <cgroups@vger.kernel.org>; Fri, 18 Dec 2026 17:09:01 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=coreweave.com;
	 h=cc:content-transfer-encoding:date:from:message-id
	:mime-version:subject:to; s=pps05102023; bh=UWaLr5drneSoUu69lTJX
	WUz3p6BS/Nppmz7rjOFP+9k=; b=O2EH9ZO/kaZWwOElACUoHZYJv1fg4mqXPDWk
	RCnuVrRxEVMd9jVHTuTMhliT9hgQwyuipgHqt5hZMEWBzEmdpVsI/7ZlJWoA2ZWv
	9F/G6i8QOrs9JBp2CM+g2SuGH3nIolASVMS9dwTjw62D8xsjYQl2u5R2LPnrbNIx
	aw2Bi+xDE7gZx9lLWoRpqCvpRgRQfGieXYRApCubU+ZpFGCi6IKJP3UGYCpmkm81
	8PtHXUEyDd+iVqr0EubvXHTPmDq+N5tmB1mWjRoA0CoA0eoLQW8Lt8oSu9hsACa7
	SpQr0fo7yzKgjG6Y279pGOp7Qqlj1V+cD+WLovNG+s1bQbetBQ==
Received: from mail-yx1-f72.google.com (mail-yx1-f72.google.com [74.125.224.72])
	by mx0a-0072dd01.pphosted.com (PPS) with ESMTPS id 4jnah51881-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <cgroups@vger.kernel.org>; Fri, 18 Dec 2026 17:09:01 -0500 (EST)
Received: by mail-yx1-f72.google.com with SMTP id 956f58d0204a3-680aaef99e0so2190105d50.0
        for <cgroups@vger.kernel.org>; Fri, 18 Dec 2026 14:09:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=coreweave.com; s=google; t=1797631740; x=1798236540; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UWaLr5drneSoUu69lTJXWUz3p6BS/Nppmz7rjOFP+9k=;
        b=S6l33mCv7IPomnWTKyClnCTQ1+J2hWnu3AuNm516RzeQP5HWbADXkeahwI7H8GzGLw
         8ariE1k2/E3FhWZhN2OvxQOw7JS6/oMhFvjz68rVmxN+5/v9gHySVSQs1qUY+4SOVZ91
         YR3OxHaN3oLzQffzgtrPy9Lb0sIKN+YEx96jFebsJv56QMhx/5VfgfnF2IrG+/1XEXvn
         hfZh3JSXJ0vk6NQQw89hOo+CLn7bqrG67BTp1UWeUyiYjEPibFT0cBrrzhdeZur6JHGl
         VRIbUyei0K6SWT12leLqGmERZk/JPFY4H7wCYMVHFxi2nUfIv5aRbnxEwen7Fw2KaARR
         zUKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797631740; x=1798236540;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UWaLr5drneSoUu69lTJXWUz3p6BS/Nppmz7rjOFP+9k=;
        b=0MrY/vse1EtBFTpSAvu9UrVDQ0B/aDDQ9Pp7i99BRmr4OWmm/MiJj7WYeF/sMMH+gu
         n5PGKfXbCufgObJuV6tnaUueRzdB5HdeJvOpHmoYxYrarYl3M1st/SpXnJycFixhnVPV
         nu11oiG/6N01qQX48oijiqDzfMlp793xozGo32VnRz2yKFgqtVtMX8PUeDU3VqfHytAO
         G2bsYumnIxQz6Nu3P0G88EtVckK0QJ7+bw+ZoxbqsA9aVdUSkmbVY4yGoFYEZz5UDL8V
         saVc1XvsbgRigtgtwXX4WDNDXF35MTbcj8c2dKNm0heGCc9aGHdpTlo/Lw4pSniXgZ5m
         KaFQ==
X-Gm-Message-State: AB4q+uHNaCj6177FoZUr2EWoUAy9mBx1YcGa/dN1KtyTKhCLW0eB89lw
	bm2RzEgBvbmCB9MSwyKJvz7nSK/Ccj9kE32mOPpUqb//I7ndCnTkktYD/aCLEAjSWJtAcEBZYCV
	dw490w2Jees9plSNBIE6aPbRFqZ9f5gQ1qZUP0rk0vTan0L1CXd5I8b99nkUYoRsjpNc0gaA=
X-Gm-Gg: AZFdTZcMaA5hf37H6RpzTBp1VMysw4LDkiwIe44PrQf6qcTMbBNO97WsY7sar25C53N
	PuGdwp8HToN+sUIE5dW30eZVJvt6dCeCj8bPOpzwkXlYcbmjAXLJSIopMy0/tFnQD2BKX6AgVrL
	f8xnYdOuf8fKMZbb7woceE92SdtMlh88NpnWjqCw5Hbviv9MUSDDfg7kMwGFtHhq/hbKd7lhMM8
	efq6pd9HeCq7COEqWoh8wVVDz6h5akCgao6fNox48evK74m7JDqlolPrhE9MfCT3QPtm0XWt7RU
	7kzxW8DXRwb5JFGYu5JJvih69Rix3P4I56A5OoaTMAMEThBeZdrCp51zG7glLNl4XXMxl9rfDr/
	bYUwrhtnPH75NtWRD3l/0i0zCkS4d9Uzq3xwKI6U50HTPM7W2dKAGGTkh82Yx9flOKDkGEXFaod
	AIcJBwkiNJJDPiPvzL+yB6GO3G3fD6qEKQcBEm
X-Received: by 2002:a05:690e:812:10b0:680:3b00:ba99 with SMTP id 956f58d0204a3-681d2a4edafmr332451d50.48.1797631739996;
        Fri, 18 Dec 2026 14:08:59 -0800 (PST)
X-Received: by 2002:a05:690e:812:10b0:680:3b00:ba99 with SMTP id 956f58d0204a3-681d2a4edafmr332436d50.48.1797631739429;
        Fri, 18 Dec 2026 14:08:59 -0800 (PST)
Received: from CW-HWDT69VRF6-L.attlocal.net ([2600:1700:6476:1430:140f:67a3:2863:def3])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-680953823bfsm4959490d50.13.2026.12.18.14.08.57
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 18 Dec 2026 14:08:59 -0800 (PST)
From: Viacheslav Dubeyko <vdubeyko@coreweave.com>
To: cgroups@vger.kernel.org
Cc: linux-mm@kvack.org, linux-fsdevel@vger.kernel.org,
        linux-kernel@vger.kernel.org, slava@dubeyko.com,
        sdimitropoulos@coreweave.com, bly@coreweave.com,
        Viacheslav Dubeyko <vdubeyko@coreweave.com>,
        Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>,
        Roman Gushchin <roman.gushchin@linux.dev>,
        Shakeel Butt <shakeel.butt@linux.dev>,
        Muchun Song <muchun.song@linux.dev>,
        Andrew Morton <akpm@linux-foundation.org>,
        "Matthew Wilcox (Oracle)" <willy@infradead.org>,
        Jan Kara <jack@suse.cz>
Subject: [PATCH] mm/page-writeback: flush memcg stats before throttling on them
Date: Fri, 18 Dec 2026 14:08:42 -0800
Message-ID: <20261218220842.97513-1-vdubeyko@coreweave.com>
X-Mailer: git-send-email 2.55.0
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
X-Authority-Analysis: v=2.4 cv=Hp3jiETS c=1 sm=1 tr=0 ts=6b25aefd cx=c_pps
 a=VEzVgl358Dq0xwHDEbsOzA==:117 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=l-fz8MELSNkA:10 a=VkNPw1HP01LnGYTKEx00:22 a=ahbaqjHlhroLXWnmo6YI:22
 a=IaAOgUANRG-zq2CM20li:22 a=59x7OiLhAAAA:8 a=ufHFDILaAAAA:8 a=VwQbUJbxAAAA:8
 a=Z4Rwk6OoAAAA:8 a=JfrnYn6hAAAA:8 a=37rDS-QxAAAA:8 a=TY8PyRA50TKpnKXcblYA:9
 a=uujmmnXaIg8lM0-o0HFK:22 a=r0nIxo0k5eNsyZar2h_5:22 a=ZmIg1sZ3JBWsdXgziEIF:22
 a=HkZW87K1Qel5hWWM3VKY:22 a=1CNFftbPRP8L7MoqJWF3:22 a=k1Nq6YrhK2t884LQW06G:22
X-Proofpoint-GUID: 6NeaVJsK5lXBCBLBnxslrBlf4IxQ4Yx0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA4OCBTYWx0ZWRfX5/0LCVYh+iWK
 AiZZBFhg9+izsDRtnSMYHKSEKJouon123ao16Fb2kDlYHwUh46uJdwn/wzJe3TvL5f1Brsn/V2H
 LR59q1l5XVlBFaRkN1jVyb4hbW0mFicwYhPWN1+NDTsTjWxjxhwTAxqldwivTF1qM49Nw8FktKC
 jQ02oDgfXmshvrgdRLG/pGsAtXmy+IvV3xXSMwisnc4N58LVy2MGytjGhnkNEooExLS7vzMtM4x
 1Qwe8U6amKlpTwVbtLvjiV02r3+yQG00zxSQbfD102PKp2yXF5taJDubeSG1uC2cHEXjDfY7TGQ
 OqfSjfc66ERyHMrQgAwzMaA5MiYxsB8+QbMGKiOatOv/4ivrwrBG9DdpP7U7SX3p8DtGZctNEM4
 MnbpUT037NSb+kiqs0o03pX0FouTwz4SOSL1gBj8140GUmg/15Ms7CF+4b8quk/N/SoYim+FjuO
 IP0p21XmronPJexwg0A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA4OCBTYWx0ZWRfX1sB6o5vgMboH
 q9q8F30D0RWQYUw1Xplpa3o2ZwEWlEaohpYUlpMJtDEzhh4E+7Pt5nrPX4D8d3Hk5wTMQser5Xg
 yJZA8Ss3j3sXcYz0e5RqAki2aP17RgjbypUaVsOCxcpsl88jFAc5
X-Proofpoint-ORIG-GUID: 6NeaVJsK5lXBCBLBnxslrBlf4IxQ4Yx0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01

Since commit d9b3ce8769e3 ("mm: writeback: ratelimit stat flush from
mem_cgroup_wb_stats"), balance_dirty_pages() sees a memcg's dirty and
writeback counts as of the last periodic rstat flush:
mem_cgroup_flush_stats_ratelimited() flushes only when the flusher,
which runs every two seconds, is a full period late. That commit
accepted that "the dirty throttling might be decided on stale memcg
stats".

The stale stats can stall a writer for up to two seconds. A task
dirtying pages quickly in a memcg overshoots the memcg domain's limit,
because it runs free on the old counts. If the periodic flush lands at
that peak, the domain reads above its hard limit until the next flush,
even after writeback has cleaned the pages. task_ratelimit is then zero,
and the task sleeps max_pause at a time, making almost no progress.

Reproducer: an 8-CPU, 16 GiB VM, XFS on a brd RAM disk, and a 512 MiB
memcg (cgroup writeback in effect):

  systemd-run --wait -p MemoryMax=512M -p MemorySwapMax=0 \
    fio --name=w --filename=/mnt/xfs/f --size=2g --rw=write --bs=1m \
        --ioengine=psync --end_fsync=1

1 run in 20 drops from about 11 GB/s to 0.94 GB/s. During the stall the
balance_dirty_pages tracepoint shows the memcg domain (cgroup_ino set,
limit=25544 pages) with dirty frozen at 117956 pages for two seconds,
while wb_dirty is 0 to 37 pages. The task pauses about 230 times, with
task_ratelimit=0 and pause=4.

Before the first sleep on the memcg domain in a balance_dirty_pages()
call, flush the memcg's stats and evaluate the limits again. The free
run and the short-pause paths, which are what that commit made cheap,
keep the ratelimited read. mem_cgroup_flush_stats() also skips the
flush unless enough updates are pending, so a task that really is over
its memcg's limit pays at most one cheap flush per call before sleeping.

Results with the reproducer above. In 20 single-writer runs, before
the fix one run stalled for two seconds (0.94 GB/s); the others ran at
8.2-11.9 GB/s. After it, no run stalls. Three still pause once for
200 ms (5.1-5.5 GB/s), where the freshly flushed stats show the memcg
really over its limit; the others ran at 9.5-13.5 GB/s.

Eight writers doing 4 KiB random writes to the same 2 GiB file for 15
seconds (fio --rw=randwrite --bs=4k --numjobs=8 --end_fsync=1), 5 runs,
median [min-max]:

  before  237K [214K-284K] IOPS
  after   363K [350K-390K] IOPS

Flushing whenever the memcg domain was over its free run ceiling, before
deciding whether to sleep, also removed the stalls. But it cost about 4%
in the single-writer case, so the flush is limited to the sleeping path.

Fixes: d9b3ce8769e3 ("mm: writeback: ratelimit stat flush from mem_cgroup_wb_stats")
Signed-off-by: Viacheslav Dubeyko <vdubeyko@coreweave.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Roman Gushchin <roman.gushchin@linux.dev>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Muchun Song <muchun.song@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>
Cc: "Matthew Wilcox (Oracle)" <willy@infradead.org>
Cc: Jan Kara <jack@suse.cz>
Cc: cgroups@vger.kernel.org
Cc: linux-mm@kvack.org
Cc: linux-fsdevel@vger.kernel.org
---
 include/linux/memcontrol.h |  5 +++++
 mm/memcontrol.c            | 13 +++++++++++++
 mm/page-writeback.c        | 15 +++++++++++++++
 3 files changed, 33 insertions(+)

diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
index 69e1bcc67c58..6dc5177bfeba 100644
--- a/include/linux/memcontrol.h
+++ b/include/linux/memcontrol.h
@@ -1620,6 +1620,7 @@ struct wb_domain *mem_cgroup_wb_domain(struct bdi_writeback *wb);
 void mem_cgroup_wb_stats(struct bdi_writeback *wb, unsigned long *pfilepages,
 			 unsigned long *pheadroom, unsigned long *pdirty,
 			 unsigned long *pwriteback);
+void mem_cgroup_wb_flush_stats(struct bdi_writeback *wb);
 
 void mem_cgroup_track_foreign_dirty_slowpath(struct folio *folio,
 					     struct bdi_writeback *wb);
@@ -1659,6 +1660,10 @@ static inline void mem_cgroup_wb_stats(struct bdi_writeback *wb,
 {
 }
 
+static inline void mem_cgroup_wb_flush_stats(struct bdi_writeback *wb)
+{
+}
+
 static inline void mem_cgroup_track_foreign_dirty(struct folio *folio,
 						  struct bdi_writeback *wb)
 {
diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index ec5acc3f8303..b91ac32fafc9 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -3917,6 +3917,19 @@ void mem_cgroup_wb_stats(struct bdi_writeback *wb, unsigned long *pfilepages,
 	}
 }
 
+/**
+ * mem_cgroup_wb_flush_stats - bring @wb's memcg stats up to date
+ * @wb: bdi_writeback in question
+ *
+ * mem_cgroup_wb_stats() reads stats that only the periodic flusher keeps
+ * fresh, so they may lag by up to two flush periods. Flush them before a
+ * decision that should not rest on stale numbers.
+ */
+void mem_cgroup_wb_flush_stats(struct bdi_writeback *wb)
+{
+	mem_cgroup_flush_stats(mem_cgroup_from_css(wb->memcg_css));
+}
+
 /*
  * Foreign dirty flushing
  *
diff --git a/mm/page-writeback.c b/mm/page-writeback.c
index 0694ec4098f6..0b9fa2ed911c 100644
--- a/mm/page-writeback.c
+++ b/mm/page-writeback.c
@@ -1809,6 +1809,7 @@ static int balance_dirty_pages(struct bdi_writeback *wb,
 	unsigned long dirty_ratelimit;
 	struct backing_dev_info *bdi = wb->bdi;
 	bool strictlimit = bdi->capabilities & BDI_CAP_STRICTLIMIT;
+	bool memcg_flushed = false;
 	unsigned long start_time = jiffies;
 	int ret = 0;
 
@@ -1948,6 +1949,20 @@ static int balance_dirty_pages(struct bdi_writeback *wb,
 		}
 
 pause:
+		/*
+		 * The memcg stats come from a ratelimited flush and can be
+		 * two flush periods old. Pages that writeback cleaned long
+		 * ago may still count as dirty and pause the task at a zero
+		 * ratelimit until the next periodic flush. Before the first
+		 * sleep on the memcg domain, flush and look again; the task is
+		 * about to sleep anyway.
+		 */
+		if (sdtc == mdtc && !memcg_flushed) {
+			mem_cgroup_wb_flush_stats(wb);
+			memcg_flushed = true;
+			continue;
+		}
+
 		trace_balance_dirty_pages(wb,
 					  sdtc,
 					  dirty_ratelimit,
-- 
2.55.0

