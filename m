Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797767330;
	b=wEelhMHyBR+xt6FuAW8xAjr5UZV+Z/Vgf21gg1vpoeQfmNxc0i4RZcQoz9W7pgws04k2
	 WLOTviDWBqCM6Dv8bvTCwn60UK5sDVrF9fwfVqV/5+2dO5wjnB3bZdCCh59YUatMLr+mG
	 zEXDljIAZczujmcTlhhGz/iPbRjKBWdawKBklEOuIpTjwULovPLbiIhOdm9AbSDWxTGjW
	 mG3/8gfSPdvnIMmjub60C3Z4Tof6kT+VkoNqSbFK75cv5o1FzJTGoa1zLTFoqebuILLcX
	 qY34dQt0tKQp9CKq0evzNPEC0cZ9IvFFegE0HZmsLhlYxipn5aHF3Tm3AjRN77NAtDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797767330;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZTXYyEIXMaNkraeiX/FOG4Q+VpnusvdMC1opNbFy5yE=;
	b=g9TQv5ZCCLWiYuv1soSiF5G46Jo3iW/unhN0iMi85sDmWINHWsThMuoQFvawr7mgV+E+
	 Mx4TBgd+fezI3t0lE0uWbsNFW7zhskOenvlnH0ubu3ld3VN1MfcXEFWuhZ9qU8L7SHI/T
	 uXN5SyEmytxWWfVjVgI1jfqczCZ7G0gOwygJ2gy/5bp7REeqB7xQtuzlJTnXMDJZd+Gfa
	 XJ712TPe6abYmvSRpC519Ip09kRoYgzJoKxbMapYT5SFtWi89BY1PLo13JlOl40iohRcI
	 U/cCN1Z6VY4eQQi05Zscl2XQYvpgDLipL3x9PcYLlGXYPoRCqEXu9OFMfsxOmXEJcnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=CsU6dkgE;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CADEE606A325
	for <cgroups@vger.kernel.org>; Sun, 20 Dec 2026 11:48:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CADEE606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=CsU6dkgE
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f557f9bbceso22077345ad.2
        for <cgroups@vger.kernel.org>; Sun, 20 Dec 2026 03:48:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797767329; x=1798372129; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZTXYyEIXMaNkraeiX/FOG4Q+VpnusvdMC1opNbFy5yE=;
        b=CsU6dkgE8Dy/5h/EPNIhau3eOZGCAIaufCK2uq1ndlOP+5uW+enbtMzQexckhg+MnI
         wDJWPLJnIoPQQkYwUgLW0iLyAbjYlFWRR52ofGhk06rLwurypkszsViQ+x0AlnGOWUvj
         77bu9MHM10O/pHkbF3EN3Zt5Jw97+sxdIqGNVnTiJryQd6mKfFpe/cYgp3r5nq6L/VzH
         Jleu3N1O2kOrHlKvP7R4EtQvUn0d/OPmYj/34tc9j+UfPKy+4igAEH4Ub4PEqU4YXINW
         3IR4mzx7T8SL7zJeVJ9MPRU6SKrXMQOq3cE0t3HlVex0+kWSjQBnd0PYWGH8y5jWSfak
         8sUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797767329; x=1798372129;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZTXYyEIXMaNkraeiX/FOG4Q+VpnusvdMC1opNbFy5yE=;
        b=AlZoCbdKCvbj/nfqkw5mD9L0ud4oaG7yYSNq0g29hz6FJdm1BH9Qa2qAKOsYReNrrZ
         QxB77TuZQdln09oh0dwE0l7NvTY5JWmO/rw78pU251HX595xMdUDx1dPE5dWTExYLTOU
         IHHfj9M+Yb4EaxEpIQ/0Nh1a6l/5HMbQpe2Sb3Km04/QquoHR0sF+qu6z/YAaAKLUbC/
         7+BGxePQlTlGacNx2i+j83a8rIcXgJ9bkEQrRgPvMCgzczEP8G1CQ7GSCIxFd1kq5we/
         CVNUm/aQLChaF0eFMmLIrq+4KAjWAeFOVWWrYpD1I6dcAJkH66lAEprSJD0zbSfd0g6t
         sXGA==
X-Forwarded-Encrypted: i=1; AL+hErHk0wCmzzrgW8HnPSIqC2x1TwhaAMALSvq1qkh/oownsVAKJwhDKmOLXvSZlXe4w4mtZDlBxh49@vger.kernel.org
X-Gm-Message-State: AB4q+uHrGPlz9bak+Ul7BkzG+uydpeFqT8exu10g606MK+h+ZSvmc86s
	yNB+NVVIwujUtLesCZrO2MgCUK9ClCMm7dlmm9KiEjqdgFih5fR+ZfkWee8TLVoMBwU=
X-Gm-Gg: AZFdTZfNzxnJKfT+M/xAuWMF2RX8oPUDzNhxmATutHsIZHTkgvZ6m9WnpGZajBqYYEX
	BwX1OatZjVrZgLEa7LHTq4gONcSW6ognI7IkuXNpqPZFo13ctvxzC8oBM7ti7BiaW74hqBFwYQn
	OKSR9fbJLairJn3GSzA9ENagJ/8zy3zd0P53aVnvUbBkOmFEvYIpMun5cYyaVfgTdoupXAY42TN
	dP0X6KnRM09Q/Qzf4plSM9zgkV8nDMo5y0Ha1FummN26buHHAQCHQyPG1Wsmob7aTLGaixRFMGb
	9FZznj4XYcAfYFk9MJFm4fREMpxwy8Gb2daugCelwSA1hviJjmVrSHqEJ/1GUqS41xeGNTNuHSV
	kETSupz/af9utCIQUZFTjtM99lnFeqyswcJu1eP8oeKPZPIU9s8pxI3cXSfU/uzvQHiClAsMqK1
	IPFjqQKF1uexMjTYp318ByNLe+d0CQJd6+wvWcno5qw+iu2PfHaq8IDckIDjNx+vv947GwxWuLP
	yXh35HCoPQUah4abFUw57XaLChCLPcb6PrzbobQzFjfu2sGbeKc9R8JzuIfwdtNiR2NnJcmRwgM
	srnKv2XuKM2JZE3DZznBS/4/ATtjjOB+w5Rh1sEbGXoilkt+wqyaYXiFM+V7EYPTYxMyAw9HW/H
	/
X-Received: by 2002:a17:902:fc4f:b0:2f0:2547:a302 with SMTP id d9443c01a7336-2f590d50c16mr34509735ad.28.1797767328907;
        Sun, 20 Dec 2026 03:48:48 -0800 (PST)
Received: from localhost ([116.132.239.98])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f72a544826sm2677455ad.29.2026.12.20.03.48.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 03:48:48 -0800 (PST)
From: Julian Sun <sunjunchao@bytedance.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>
Cc: Tejun Heo <tj@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Jens Axboe <axboe@kernel.dk>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	"Liam R . Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	linux-mm@kvack.org,
	linux-fsdevel@vger.kernel.org,
	cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] backing-dev: convert cgwb_release_mutex to rw_semaphore
Date: Sun, 20 Dec 2026 19:48:42 +0800
Message-Id: <20261220114842.3175722-1-sunjunchao@bytedance.com>
X-Mailer: git-send-email 2.39.5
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

Commit 3ee7e8697d58 ("bdi: Fix another oops in wb_workfn()") introduced
bdi->cgwb_release_mutex to synchronize cgwb_bdi_unregister() with
concurrent cgwb_release_workfn() executions.

Because cgwb_release_wq is a WQ_PERCPU workqueue (max_active = 1 per
CPU), multiple cgwb_release_workfn() workers for distinct dying cgroup
writeback structures on the same bdi can execute concurrently across
CPUs.  Using a mutex serializes all of them: if one worker stalls in
wb_shutdown() -> flush_delayed_work(&wb->dwork), all other
cgwb_release_workfn() workers on that bdi block behind it, delaying
memcg/blkcg teardown across the host.  We have observed this in
production, with multiple cgwb_release_workfn() workers blocked in
D state waiting on cgwb_release_mutex behind a stalled wb_shutdown().

All operations performed by cgwb_release_workfn() under the lock act on
per-wb state or are already synchronized internally (wb->work_lock is
per-wb, cgwb_remove_from_bdi_list() acquires cgwb_lock, and css_put()
and blkcg_unpin_online() are atomic).  Only cgwb_bdi_unregister() needs
exclusive synchronization against in-flight cgwb_release_workfn()
workers.

Convert cgwb_release_mutex to a rw_semaphore (cgwb_release_rwsem): take
the read lock in cgwb_release_workfn() and the write lock in
cgwb_bdi_unregister().

Signed-off-by: Julian Sun <sunjunchao@bytedance.com>
---
Changes in v2:
- Fix bogus From: header left over from a temporary git repo.

 include/linux/backing-dev-defs.h |  2 +-
 mm/backing-dev.c                 | 10 +++++-----
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/include/linux/backing-dev-defs.h b/include/linux/backing-dev-defs.h
index 4f1084937315..0fc4f15a3e14 100644
--- a/include/linux/backing-dev-defs.h
+++ b/include/linux/backing-dev-defs.h
@@ -197,7 +197,7 @@ struct backing_dev_info {
 	struct list_head wb_list; /* list of all wbs */
 #ifdef CONFIG_CGROUP_WRITEBACK
 	struct radix_tree_root cgwb_tree; /* radix tree of active cgroup wbs */
-	struct mutex cgwb_release_mutex;  /* protect shutdown of wb structs */
+	struct rw_semaphore cgwb_release_rwsem; /* protect shutdown of wb structs */
 	struct rw_semaphore wb_switch_rwsem; /* no cgwb switch while syncing */
 #endif
 	wait_queue_head_t wb_waitq;
diff --git a/mm/backing-dev.c b/mm/backing-dev.c
index fad1495d3b20..7e413483ff7c 100644
--- a/mm/backing-dev.c
+++ b/mm/backing-dev.c
@@ -614,7 +614,7 @@ static void cgwb_release_workfn(struct work_struct *work)
 						release_work);
 	struct backing_dev_info *bdi = wb->bdi;
 
-	mutex_lock(&wb->bdi->cgwb_release_mutex);
+	down_read(&wb->bdi->cgwb_release_rwsem);
 	wb_shutdown(wb);
 
 	css_put(wb->memcg_css);
@@ -623,7 +623,7 @@ static void cgwb_release_workfn(struct work_struct *work)
 	blkcg_unpin_online(wb->blkcg_css);
 
 	css_put(wb->blkcg_css);
-	mutex_unlock(&wb->bdi->cgwb_release_mutex);
+	up_read(&wb->bdi->cgwb_release_rwsem);
 
 	fprop_local_destroy_percpu(&wb->memcg_completions);
 
@@ -836,7 +836,7 @@ static int cgwb_bdi_init(struct backing_dev_info *bdi)
 	int ret;
 
 	INIT_RADIX_TREE(&bdi->cgwb_tree, GFP_ATOMIC);
-	mutex_init(&bdi->cgwb_release_mutex);
+	init_rwsem(&bdi->cgwb_release_rwsem);
 	init_rwsem(&bdi->wb_switch_rwsem);
 
 	ret = wb_init(&bdi->wb, bdi, GFP_KERNEL);
@@ -862,7 +862,7 @@ static void cgwb_bdi_unregister(struct backing_dev_info *bdi)
 		cgwb_kill(*slot);
 	spin_unlock_irq(&cgwb_lock);
 
-	mutex_lock(&bdi->cgwb_release_mutex);
+	down_write(&bdi->cgwb_release_rwsem);
 	spin_lock_irq(&cgwb_lock);
 	while (!list_empty(&bdi->wb_list)) {
 		wb = list_first_entry(&bdi->wb_list, struct bdi_writeback,
@@ -872,7 +872,7 @@ static void cgwb_bdi_unregister(struct backing_dev_info *bdi)
 		spin_lock_irq(&cgwb_lock);
 	}
 	spin_unlock_irq(&cgwb_lock);
-	mutex_unlock(&bdi->cgwb_release_mutex);
+	up_write(&bdi->cgwb_release_rwsem);
 }
 
 /*
-- 
2.39.5

