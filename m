Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916496;
	b=EqdJ4Ypux0TLn45sHaOpozYCbpk0gJzVp4W/xLqJKJLe96tcXHPDidVD5eWHFCZffbxs
	 8s4L8ctj784y7qVJ7uVhkofa+UNqK200ebRVHt3pxuvVkDe5h/dP67NR3WsgZBuMh0aYz
	 Tnbk2XGimQ2P4BaYsEPCtcJRtWM+8XdkiGGEcuwsXDBK+7HPfEdY6HbUAwX3PBDSVzS2T
	 J+g6qGBwUU1s4Ne5XXyjsAo3g76gjRmGbl3HGdMQ0c2T3rEbsnKfOHClA53LseAAEB9ky
	 ME8buGJlWZhpgelFJmcd1hIZ7eiXRaBvjcyJlxcNO/7poKXl3htjxzi35lWrKJHgcdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916496;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cfBY1u2KhQviX6/BAymVQyfq66p3rPlcFU5qnkppCxE=;
	b=tqs3bvM3N6L4+8gZQA7s6Uc5V7V+MXmYf7KWYG9NGyKc4T8MZ4zRuA9bl/E2STEoXGQ/
	 wzx/OEKLvXSBs38SSuiNUEKBHoX7wi+wmTFDqWa7jEnOcQJOtRwCsIAKg2M14nY22UiCg
	 n9QjQQW+VqQw2lwnrZo5LgXQ2gRHHXpwWUI+WA9mpBXwJNGm/1yhrxxHMtBhi4KbxHTm7
	 vcBUeOVEfqm5gJXzyIw0cJ9Q1C5wQ41MlnoK/roZRdDOE/uQ+AkXZ8nBRlG4Nb2KeUKRq
	 AkOZ0VHhjkqYxYLtbUigKrWnXKCkdBM140JupLjMlfEz698kkdG1uFFdqPm6XLQk9vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="kY/jo6I6";
	arc=none smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0C93606A332
	for <cgroups@vger.kernel.org>; Sun, 29 Nov 2026 01:41:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0C93606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kY/jo6I6
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-55d2d380f6aso100068401cf.2
        for <cgroups@vger.kernel.org>; Sat, 28 Nov 2026 17:41:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916494; x=1796521294; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cfBY1u2KhQviX6/BAymVQyfq66p3rPlcFU5qnkppCxE=;
        b=kY/jo6I6f9pw0FpR3A37VBUoa5xVH2Q7KW6GF7U3qJU2pB2h/aN65cB3NLi/VbQGSs
         PLAjxH4Pjoql22VlFHE/cWXUPuImNc30LRCI4aeKlCgDK8FHqj7/0kQNBsJhQLo0/o4U
         SnFT0bHOebSeaEWBX2yVMt1pvTAFmL+w2rL5mHYmv1rnUg+L6SHg8vvS04RmLucpUP9x
         EKaKmvm6LfZBaL+3Sr6bakYPtXSmrjHJ0nMc8DDXgkgjGajSzBw4FpW/tZEpryxn47ID
         OHon1EUcPiHMKA1FzAlc2oTbYPgdawprpMIkeSPkN6fgDS3BWviTF6yGCOgxSpbIlhkC
         9tqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916494; x=1796521294;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cfBY1u2KhQviX6/BAymVQyfq66p3rPlcFU5qnkppCxE=;
        b=ILFnr+NDyezwjGAuqi9zQISf1AWgK4qyXAV99X8CNl0+kLEPDO1mXDflyMCL16+R0c
         5ieCQ8AgBYiMT1tQExFzulO9f5CGEeXH2+BlZSXU9jBoZM6fP2JxAIVxhYmsQbpYkEUu
         x2DMnlH22AhVl7CbhzPXHhZz0Z0qdvbglx6pz2AJhj4THpSQj1IjbmXjp/OQ1W6tnR6W
         rkWuoeJxe6DsQiiHHiPfTNIVqWihHcCgaZwLs3tAppRLIu+bW0R/M7RjanVBLJz6fwFn
         NuMQL6WrMdJXL2lLyjR+pxLFhRcSND3MSteYb6b1Shz0n+B638SZOziusWznQxX/2qIM
         U+eQ==
X-Forwarded-Encrypted: i=1; AL+hErGI0v+iiOUlFPZIzSSekIJgHkacVZ+zAuigMgFfD2WOB5j+94GaRFY8PRlgb6maP2nB+ziYZ3iX@vger.kernel.org
X-Gm-Message-State: APuU4Z/nHjBmRZ0+SpzwXu2ZTu/tR2HJV40WcAuMCamNXiMCT2ofKg7q
	2LZRlW02UyMR97BSOw0hUwr3VnKeTULlVUwVgxP1eksxzp4HE4fnd4/e
X-Gm-Gg: AZFdTZfAUMcWw/uWMVfAe2OhIlZc0lyMBBhEc8ysHwd+1PsoliNPPeTQajfJIeajZFj
	yCEK9HdrsDRHnqn+WmXaJnRPUkh4doq5KECRmpZ+eXXtJANp+tDUjMj3LHI7zF/24qxnBTuDBwi
	qw7XA5bMPMzIC7cB53Bi5J4FRmpytf2gxRn3QDFImcELACkku7A7j/A8bIfo03jHigac2YHr/0I
	0p0RhL9qxmJfsdKuLLRGpEm/BzXCCf4k9AA36ofacjzw0F+PSqhq/lcnMKaXBfk4ZLQmr+L4fr+
	s46ffCMTEnTIMS0gSV57oJYhES4lnnjFUCpZyzfLljWydas8eym7EwbJS7CAXRcbNrokWdD/McG
	RcvJlD3+9LmLM/CLrGB7XJI2EHiXsMfGFsFZVuIma0P8EgiFzklpM99RgHHQzU3PVqZXK1uHs3z
	T8fUB5zrUXNqBq9AbCmxWYh9hQ9XzXq8MNF63+VTCp564wMwatg2rnMuW/o6YCKCxohBnpObpXl
	+4WysVNdi0b6UzKLK3DScfA9m3hUhI+5oYSUg0B9zHXnREwOouxGE+fUtXQI2NKSkf/YF38MDMG
	Qhh1ftTJav5oh6taSVeYWK3/OAHJfwhPpC8nRpRtVGyNOdql1x4dvz05qGBBVhzOkugNvu8eAgK
	oYHGe
X-Received: by 2002:a05:620a:450e:b0:949:73f3:840 with SMTP id af79cd13be357-949ba965baamr5791244485a.27.1795916494602;
        Sat, 28 Nov 2026 17:41:34 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9213514d20esm255951876d6.23.2026.11.28.17.41.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:41:34 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Tejun Heo <tj@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>
Cc: =?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>,
	cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: [PATCH] cgroup: fix the css parameter names in the descendant iterator docs
Date: Sun, 29 Nov 2026 04:41:32 +0300
Message-ID: <20261129014132.57404-1-ndokutovich@gmail.com>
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

css_for_each_descendant_pre() and css_for_each_descendant_post() take
the css to walk as their second parameter, named css, but their
kernel-doc tags and prose call it root. Rename it to css throughout;
kernel-doc flags the tags as excess parameters otherwise.

Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 include/linux/cgroup.h | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/include/linux/cgroup.h b/include/linux/cgroup.h
index 2afb4cb2bb4f..f3c65991acac 100644
--- a/include/linux/cgroup.h
+++ b/include/linux/cgroup.h
@@ -235,9 +235,9 @@ void css_task_iter_end(struct css_task_iter *it);
 /**
  * css_for_each_descendant_pre - pre-order walk of a css's descendants
  * @pos: the css * to use as the loop cursor
- * @root: css whose descendants to walk
+ * @css: css whose descendants to walk
  *
- * Walk @root's descendants.  @root is included in the iteration and the
+ * Walk @css's descendants.  @css is included in the iteration and the
  * first node to be visited.  Must be called under rcu_read_lock().
  *
  * If a subsystem synchronizes ->css_online() and the start of iteration, a
@@ -298,7 +298,7 @@ void css_task_iter_end(struct css_task_iter *it);
  * @css: css whose descendants to walk
  *
  * Similar to css_for_each_descendant_pre() but performs post-order
- * traversal instead.  @root is included in the iteration and the last
+ * traversal instead.  @css is included in the iteration and the last
  * node to be visited.
  *
  * If a subsystem synchronizes ->css_online() and the start of iteration, a
-- 
2.43.0

