Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797670836;
	b=Xpa4kcVYzwaHlWZ1hD6WuIdTIP9jsG0Mpm2cPWi3dE6OVPGqA0D+4inMJbmsjlGm7WcM
	 bUMw/L1L3wHAOdlif5sr7Rp0lDuUIeeUSqVLFmkZ6yNrKpCr9+e6tDgk8VLPh+UMa9bjB
	 2Ue5ZcYbg5cXVZJyqBFVP9sYiTUYI6FcMG0WN4yzMctZMKqSmGCdIbSn+gvfBgs01TJve
	 eoemh5rjWBbc7LuerW17fGOeF/Fudg0frdHLZTgGG76B5jCIYB1ItDJyhKBa1ulX7ROrh
	 k/dcZlCKjq6ucn/VttQtNtJa1HE1Bs0vVn687PVWUufmOBxbUUpwUVybPpA/fHocAUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797670836;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/vk117B/ZVvVQsZ0SD8R6HZOVziGxjo1niu4pKvq9Ms=;
	b=LxKcjkObv8vBj8eGAbwtqfP9RF3Oc27EYbvKkYtvP2aRKEZm3vIeBKEwBjPH/JpT7az4
	 5PJD/rDq/CvymlbOkahlUZqo9KycIl3/ZSweS+N8HxZGAVGUIsc9wMizBnfBnTDa2sMOP
	 SCAj4/7C7ohI1eC8buLCMSiZCru6CYYbhir8NzPVMG8swW0d7HWv4T0PqaXfsi0CaCpKT
	 cyX8ZNjZHQWX2m13O5XPluZj+N09HrbD0ePStNlbnCJbu/Er775AWEt7DgELrRbzaTjxP
	 +fwRHR7zPDK/UGJPdMLqm7RXU+Wad9ZaF5n2LfelKrr6OPWC+LhQMWU2vsGgBZDtXQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Q5zL0nyE;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53A44606A32F
	for <cgroups@vger.kernel.org>; Sat, 19 Dec 2026 09:00:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53A44606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Q5zL0nyE
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8dfd7870927so1530783b3a.1
        for <cgroups@vger.kernel.org>; Sat, 19 Dec 2026 01:00:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797670835; x=1798275635; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/vk117B/ZVvVQsZ0SD8R6HZOVziGxjo1niu4pKvq9Ms=;
        b=Q5zL0nyEnTsCOiL0eiyE8wp2DBU5pUwqR+Y1zl9tdlcLtj2D/902N7T2EwdBiX/3mr
         MIgiYFQQ39WkKeMKzcXBT5/YvdDlrIx3SHjqemlBwfBmrwYahOZBsxR+Cs4/b381yHGw
         R8A0mGpmV+tViMXiWAZUxXMDAWIykF+zHRCp9B5w9p4KsQ9/JG7NPcEToSn8KS4eATjP
         +IaWOi6kPNJBPbiMQxPGdigMLUMikg1ERHYBnpl/0UH/4ydjcg7U1hBJmPgm8nFbAsX8
         XVdqvU5QNiqgw1i5dxw9PrO1nILQ/OSrnlq7FuxOWQhXrZlx1k0wa5ijiSwEv2G1354W
         NGKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797670835; x=1798275635;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/vk117B/ZVvVQsZ0SD8R6HZOVziGxjo1niu4pKvq9Ms=;
        b=GczhHBVy/rkvf+Ku+EWTjlaXxQSFFkGRd9l9gr6YJKdBbuubhRHry9d9ZP+DN/JIfB
         pcDZBU9bCq7y12Mf6HXHhLzdWlh6j+tE7mhowdAKqPe7qDVyxq/MZnYwTNGpDb6tQQ4k
         0thdkr+HJGQdCvcpbzIQ/zTnkNFPRP9FNJAUPbamPk2AucmQ0EGZxSeUo5vTobt5vK73
         nB1TTMosDyiU9AWTKCo/c8bHUnEMghZ4vZrMGLUuCP4rAwPd9J++/LiB08lnPG/6KKNz
         j2QWWSVMWokgwGhJZBmnUJbeys0sXqBLFwRwAAAPvq4J1f/0eFw3feh8Bf4phMqitwv2
         FunA==
X-Forwarded-Encrypted: i=1; AL+hErEL+cPEoV7dQO+RE9MoY+a8K/Tzy5WBlMMq0qjxWPCAFV4vZegs1EoKJyPN/LNV42pqCFT3XSQG@vger.kernel.org
X-Gm-Message-State: AB4q+uGb2xjdXdmIbaB+/IHAv64C6gF+W0Re2eES7GzBXNJOFfeA3a9e
	rzM6sc5HtOhuUJkreBaZZ/IG/h1mLE4Bxh657u7zrS99vf7PnZMjWpDH3ceVEg6aSyvadSvMvH5
	ZlXNp7KY=
X-Gm-Gg: AZFdTZcCb8Ljrc9aPQr6TeCeO2/PQtxgXdgbn0wQlzd77RjgSDmeFZu3vjSeCWyb0CS
	ntviqJ0sfL84rvQIWw0PaFAZf6DYgAb3lAcCntD4pzNIIkmqt+I6tN78ICvHkhIguKyL2qyDCTX
	qJJgs4isiAjfxAaHa33d4rEhg0XWQpx9jUOB2EWjRYGZQEglqsAFwZPMgpgRMt35gXUJThdT4XE
	Yl4455+Dj21zuIZnASRzcYtk/0NGeCIkIOAlBo7Tr1g20NeQ+nm8tFOrLlS2R0te5HXhLa+Pv3M
	QRzcm7F3M5kuvuKRKIal4yIZRwC+Sg4HpdsYWr4Fz/sGyqnYtM8wTtmeF9IGIUOyA7VznM/K4Nb
	WvG2PXWvTX+cIcvVnJc6FJgEBQeKXQH676q/7EP3f8CBZz3szmHnBlqSpW2MKAJJrFW7lqILHDy
	vj9exW3d8H9d0xGefDW/u4iWZdGJ39ex+kJmRSn1hlL8Mj+pyIcU7XFewpJToFT5BmsbchCb+XD
	SeeZC/siHFPrJBaaZtbobKLy1qs+pfw+OJHgrElIbKYVJSJbb2jIpS1KjR/XWORnMRFsh63loS0
	O/mvCSpIVZ5O0CcByd5Tv57IEe6UgD4I2H87vtxEsREgTBEf0KLFoGs=
X-Received: by 2002:a05:6a00:348d:b0:8e3:beab:f56d with SMTP id d2e1a72fcca58-8f2460c9e97mr968700b3a.41.1797670835400;
        Sat, 19 Dec 2026 01:00:35 -0800 (PST)
Received: from localhost ([116.132.239.39])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626cf3csm821630b3a.39.2026.12.19.01.00.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 01:00:35 -0800 (PST)
From: Julian Sun <sunjunchao@bytedance.com>
To: linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	cgroups@vger.kernel.org
Cc: jack@suse.cz,
	tj@kernel.org,
	akpm@linux-foundation.org,
	viro@zeniv.linux.org.uk,
	brauner@kernel.org
Subject: [PATCH] backing-dev: convert cgwb_release_mutex to rw_semaphore
Date: Sat, 19 Dec 2026 17:00:29 +0800
Message-Id: <20261219090029.757805-1-sunjunchao@bytedance.com>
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

From: Kernel Developer <dev@example.com>

Commit 3ee7e8697d58 ("bdi: Fix another oops in wb_workfn()") introduced
bdi->cgwb_release_mutex to synchronize cgwb_bdi_unregister() with
concurrent cgwb_release_workfn() executions.

Because cgwb_release_wq is a WQ_PERCPU workqueue (max_active = 1 per
CPU), multiple cgwb_release_workfn() workers for distinct dying cgroup
writeback structures on the same bdi can execute concurrently across
CPUs.  Using a mutex serializes all of them: if one worker stalls in
wb_shutdown() -> flush_delayed_work(&wb->dwork), all other
cgwb_release_workfn() workers on that bdi block behind it, delaying
memcg/blkcg teardown across the host.

All operations performed by cgwb_release_workfn() under the lock act on
per-wb state or are already synchronized internally (wb->work_lock is
per-wb, cgwb_remove_from_bdi_list() acquires cgwb_lock, and css_put()
and blkcg_unpin_online() are atomic).  Only cgwb_bdi_unregister() needs
exclusive synchronization against in-flight cgwb_release_workfn()
workers.

Convert cgwb_release_mutex to a rw_semaphore (cgwb_release_rwsem): take
the read lock in cgwb_release_workfn() and the write lock in
cgwb_bdi_unregister().

This could fix some of the hung tasks we've observed in production.

Signed-off-by: Julian Sun <sunjunchao@bytedance.com>
---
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

