Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796569350;
	b=vicOskFnDMsQ6q1WQTxlMdoY4yGnw+FxS+8OmvT81kI5kdvrv9gqbY1Tmv7AbIzHdLsB
	 7IS/GxWF4wv7N8cm9VIdNdG6my3ZOIJ9jqMXTfyGU4lihlflsbkdoWODi8sGDD5TR86Fi
	 m1ipa2ufkjZwv9a9fsOEXsE23ePH/yxnttOR2PC+CcmAEG5SdFR9edfMLpZPsiuMEi6vt
	 4P5j2Mee48+scpdAaD3AZkqUCcG234bjEOwYskQ3FJ3pihpY1dhAaYoSC18qKTJSNjYdt
	 DHB7FW6K/lmtHO/sL11rsSYyVJ5RMXGzzxcCSvPYGudUMeS29Zkj8N+Lw4jJ91IiofA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796569350;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uXKPO7HB5ARFCWoc8tSF7FZ2oG3qqWBj5cmPPfa99SE=;
	b=BKPMcT+06JUiUGRCYFURBzPRo8EnFGCB4hmvGHkc9WIAky8YzF9ugZu+xR6HkT67LLtz
	 DmOE+3+KpTIcX4kPBCZ4fiq1jhmBcw2P9gmSDJexWL7s31O+cOyvutvrP0j7oy0HFIJNN
	 7iVWRUtP/S00kQUVqezmR5a+UCvazah3kkyjnqKYQSeRnMOYvnsojLMeQAc6mppt0roBi
	 mYRAa0Xjv6IeA3OhWJz35xlfVOWoXMTptnT48uuYVbu6GnGvI6swjZobKTflpVp3Ll+6c
	 /7SZAlPkOubxGPF/yRQA1BfAgcrl9fOGYROYb16/1YcbkQjTG+Kn4cDa+8kt7VkgWVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yr5nAUtM;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 615B1606A326
	for <cgroups@vger.kernel.org>; Sun,  6 Dec 2026 15:02:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 615B1606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yr5nAUtM
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so4230769c88.1
        for <cgroups@vger.kernel.org>; Sun, 06 Dec 2026 07:02:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796569349; x=1797174149; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uXKPO7HB5ARFCWoc8tSF7FZ2oG3qqWBj5cmPPfa99SE=;
        b=yr5nAUtMbN3m9K7HJlfItOpaYEnntLF9BtcKe/Pj07VLgcm/UCoz0eNBosGV7hT5oC
         TXh0uyH6TANWcThY/UoKX9P8QTmjGsKMHLtuYT+IzCh8YtPQQoRRN7tlSOzWU0czVDPf
         dfvO+iup6QAGlnVDvVTmXWwTyDcWtOBQ29FSu9rk6k4lxo2OwFR4Gugnp072YSio0qAc
         k8PMIGOpuBi4ww+dYR+ORXqof0hzr59Ah2VpWYxZrYLIp3RcW9GPHVLDZ4CJOmgo9KuT
         hhYY04wKiH/yYSWv71Wfx9N/3xh/G5e9J0rKf+eSs5MIVHHu7QmFwGARe+a96EbmXNTv
         3jYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796569349; x=1797174149;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uXKPO7HB5ARFCWoc8tSF7FZ2oG3qqWBj5cmPPfa99SE=;
        b=JHpgC6Gv3WtbVIBU9ME0PaERgeYKF6EpdKcL8rpOkJOMp5LH++k3RDh32rxrbkvMyU
         UNvB+/8QBFw1lYUQOVfsMdSUoHUzqZPv0qDXxGPVRuE+x6Y9XzJNCP5bLvjt749u4aej
         IyJZHrrAifNqGYAUdoLUOjQZtPgCvixNpE3R+GxWQ4OqUL1iNtiQxQMozoruwh+ib4UG
         ae15q4lr1wd5YDt8Ot5ut+ru16fdaZvkh4HmN7MnB923qlBjOpS03nFb7YsXx5AVlx0t
         Gs8je8zhln5gTjXfFp7+YexhLNFAB24iN8FhMDVIR8YIxhK7Fzs1/e9tzNqQULQsDXtt
         mCnQ==
X-Forwarded-Encrypted: i=1; AL+hErGasX3sasTcIo5BgxnZGdnh/scLIe7+b+mnS33qEKzMUPPsVxmk4+DM21LJ1ah27BhHa8kMBv7N@vger.kernel.org
X-Gm-Message-State: APuU4Z8fitMhQBkeQH+PotvAWSU5l1hQPEuoJ3yny5rcZmQK6otqCQ9h
	PCbMVFn4gbGXWA0phEDTt3qVLXq/6d8jliw0zdr4jLZVJRw6f7uM1fQX
X-Gm-Gg: AZFdTZcq7/RhnQvn85+UKOylbMB99Ogn4Uf/oIPY/Ob9pOvX6Ls/plL3CAh7dBbKpWc
	pHklKZz/O+oWaCkDX37o8hAyHazZVSLRsA6h91kxWMJkbEk+VBI5bU9S4tdQ15ofM9zjTfbGZEm
	ldH7+nhiahbGKkC2ePGzFWh48QKlJkhaW0x4ldHXLaKCm9RvM+0eRsbjeiME2D2g/mYT/DuXWgn
	6H6cmz1MU/Z9ervUGZ0pVf+rskLZ3X+b7BCUbz+FqAXmoSUpAllvKi2rexRDnL/QA4eOb3Xf6ov
	ABIijNLPzH3Ye6xibMl+hJZy/E5ziPww4eH5UVxN7yfDzBlxTmqciVWrGDp6wiIYnXxxlKYRpSA
	YiEMGDKqzY2dfOrCorsh39XE+PQ1uEg8Y+jnpZPUib46STpR5Zqm3IR6/+VlsRfHjtvmGseomv0
	ztT6VQhEj9+Fwi+WM+/eypVIxy/sr3DX96hkwdwJrZuWBMFTNKFDFwTnwRv7IKL6ujr+t4WPO8i
	IqvaPlFiy6ZcGpdmG226arzb3UJdt73BSwsnFdwR/jW+aSCschYtuN9YOjxEsvUBRwGgCWEg3LH
	7jmdbyHUmnBCUdRV6/e2SK87v4jgIjAsHcDdGZRXlQTGI2wlOUcuIUHlWRF46PJM9WUeA/DFbUq
	1m6whhaEMzBjk/YO2tHKDRaCVoAwiahuotxjO/yOuko0KwoIYB2/EIk/8
X-Received: by 2002:a05:701a:c9c1:10b0:183:3c2a:ae8 with SMTP id a92af1059eb24-1b5d711f40fmr7497762c88.41.1796569349034;
        Sun, 06 Dec 2026 07:02:29 -0800 (PST)
Received: from bass-virtual-machine.. ([23.154.84.147])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6451976sm24651879c88.10.2026.12.06.07.02.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 07:02:28 -0800 (PST)
From: Gui-Dong Han <hanguidong02@gmail.com>
To: Tejun Heo <tj@kernel.org>,
	Josef Bacik <josef@toxicpanda.com>,
	Jens Axboe <axboe@kernel.dk>
Cc: Gui-Dong Han <hanguidong02@gmail.com>,
	cgroups@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jia-Ju Bai <baijiaju1990@gmail.com>
Subject: [PATCH v2] blk-cgroup: document benign race between use_delay and delay_nsec
Date: Sun,  6 Dec 2026 23:02:22 +0800
Message-Id: <20261206150222.1382977-1-hanguidong02@gmail.com>
X-Mailer: git-send-email 2.34.1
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

blkcg_set_delay() sets use_delay before updating delay_nsec and without
memory barriers against blkcg_maybe_throttle_blkg(). Document that
observing the two fields out of sync is harmless because throttling is
approximate.

Link: https://lore.kernel.org/442deed128ab064df56fd74a4100b8f5@kernel.org
Suggested-by: Tejun Heo <tj@kernel.org>
Signed-off-by: Gui-Dong Han <hanguidong02@gmail.com>
---
v2:
- Document the benign race in a comment instead of reordering and adding
  barriers, as suggested by Tejun Heo.

v1: https://lore.kernel.org/20261130133403.3789095-1-hanguidong02@gmail.com

 block/blk-cgroup.h | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/block/blk-cgroup.h b/block/blk-cgroup.h
index 1fd60cb4157c..d01c460d439c 100644
--- a/block/blk-cgroup.h
+++ b/block/blk-cgroup.h
@@ -441,6 +441,10 @@ static inline void blkcg_set_delay(struct blkcg_gq *blkg, u64 delay)
 	if (!old && atomic_try_cmpxchg(&blkg->use_delay, &old, -1))
 		blkcg_inc_congestion_count(blkg->blkcg);
 
+	/*
+	 * Readers can see use_delay and delay_nsec out of sync, which is
+	 * harmless as throttling is approximate.
+	 */
 	atomic64_set(&blkg->delay_nsec, delay);
 }
 

base-commit: 28a23309c8e40d651faf4cc3cc9b71458a11b987
-- 
2.34.1

