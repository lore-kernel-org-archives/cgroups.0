Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797190017;
	b=kCxjX/JEEjwwn6Lar4f9xT+H7g1ISqxO9NNfy5vlgStmY2T02x3Abq99bBoFgKkog4vf
	 7GB7DUNsm9sP/xpBSF5fT3qpJQHRUgzPwAK2k/RKcNjwUNSzl8bereabyz1us83US5feb
	 45/PRlCwBX0lKFOOLhJBjfGg2ZZAVdxE9Ed1WzSddOUwZXV2vj3lyMBarCe8X7ibVuCx5
	 bgeLLVV3mKzL0PW0EDcAc/K+cGVRB5P/9BvVD8UJS70txPFqlCszlFr02EngcDc/MD3dw
	 nnKtjfDpcIZ8LDH+InERQX9yP2mtla6C4Q83Il8gHGIRjTBfh1W/ZusNQtPiZtZCetg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797190017;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=q5RNeSlOfp4XEBGontPr+zZBRPt436jvN9WOnyMcPpw=;
	b=Nl3nC8zKpc8AG5hqPyYt7NUJuYVcr15yL4fBtoyMY5WpkFelasSyJii1aBBte/UnFCtu
	 JNBTaZL1+D2RsmYGGRbbdHoPqiGeO7S1hALcdvZVmYqsFi8O2YImvhKobV8gkZxvPnnMk
	 eKTEtw+aofG4fiBijsXt/YsGXQsjJLcOItGogsqIcoObQn/jiEpHnj9f25N8EBYv50eXJ
	 lmd8LaWnaVxS3Fn5UjINOMLS48SwAbT7aupsNZkBD+6ANJnNU6OMvsbcuufH50eLvHvE4
	 Jx3Py0X77SGUOl2DMyYoiEQ0w7/ZwAE3DKAl3kscZj+gQbMTevqFgSOgTABwPdPDhCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=GjE658Ho;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 94220606A327
	for <cgroups@vger.kernel.org>; Sun, 13 Dec 2026 19:26:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94220606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=GjE658Ho
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so22435215e9.2
        for <cgroups@vger.kernel.org>; Sun, 13 Dec 2026 11:26:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797190015; x=1797794815; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=q5RNeSlOfp4XEBGontPr+zZBRPt436jvN9WOnyMcPpw=;
        b=GjE658HoliQaO7nWCButrzHFMOKrYhlYPOHXKAkXC0/lD3Eb+1f+X9cPWKFZt9JzZk
         V9qMzM2W4XfVLciRsA3A3W0pRMgeMjGlx0PHRZIu7QnTpCI09a3gyrcSeWyzuNBSTpnM
         8Xe8IYuPAO5c1hVW2zHTsPSbKIVlXFoCe7z7g=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797190015; x=1797794815;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=q5RNeSlOfp4XEBGontPr+zZBRPt436jvN9WOnyMcPpw=;
        b=W5Zsti389nVTkbkY5+TkjxQ5LEQ3rE34kSJekFBHGWmIcf0HVdgbfQzpVVGU9Eo5dn
         /rd93XqGkdcVrcM/mEejkKqX4dmzLZ8hQZ9UfURwWh25ra4wboJrA0P/sJq9b/QcCgum
         OgCtY6gFJ0RNTMIAY5RE1n4Yhvscf/Oh2qtV6MfEN/QWioLNq36NCJt5fEy5d0xCozeE
         27fYZ0x8tNv3UJSNV1MTGLv/CAjvTc+ryJaK97G/3HZcOrIbzKhdn/TGuwXCPOJNV4lk
         ycRqTWtAzzygkx3LGvP5iAnXqoA1j8HsE4RH6gmpUOCx3cQjlibnW2WVhPSTRsDuOSxb
         UBTA==
X-Forwarded-Encrypted: i=1; AL+hErFy4fGYl8dDaXMnoT0NbGZHpw9/AmkllBat6pP/aW4Xb6YczEW3Te3yKxTvaNEfrRxO09NadgOA@vger.kernel.org
X-Gm-Message-State: APuU4Z88GW5qZerEEuKkEl+J6/C6Gt4vWYjzKWo6Npo3+nyM8na/LSIp
	AUwlYxzAk8GWCadXroqpbQBBMy3tqCInwadUODNgRdXZcHV2xtCFOjS+XvrE/Ui+58CdOkWEVSQ
	XquBwAIRtYoCbXjc=
X-Gm-Gg: AZFdTZcBf42YoHlCUFhUDBSoZsnTUDvEWMpPQfqORbEKnvg14fOyQkxcLKv4drsiQ80
	iSmKCEgCKr5i01d+M9BGJQcvcGw+FY2gNw8lFTeDLlht9r4F+bztymptFqczhVUew8KeTYmCITj
	qL4sEQjKQ93h4zEY/9KNZsbJoLG2ofdYsT9Nr20eAynnLhheJPiGqnGVlvS3P9mFeGVyVVSpma2
	x6JOP+02VROnJx9rYBIauz/5p+8ilmjSPjbo56tPqcs4fLMg8ZkDgKEmSuHm3uVYKrqVnsoZXSh
	AND37okAkcFpTvw+iPM5huSAT8VpZ0J/OwGmvlfD4vNKYH5dL08OJaFRFj8FsUlP0mT76smFPk2
	XQR8MsGQMOIFm07B9RMGYYfk3TU1i2oOrA4szHg1edZ7nVE5220ocgnWU23UZqnjXkD+LkEXa8i
	3gCgJDGlTc3wdKGAWyM+fN6LML98JJTXpCL/v1HiJFd6UOXU57g3kQUY9HrB2p0+ohV4DzutQhL
	O40JvEb3vD+B0WGJcgFz+EkrCw/w2AGJF28mLifiAjEnuQxRuFKZl4dU/ONwB1MMkryu/Xq2ABU
	u+SRRHc9rMOWV7VC2lHRdfVR3vQoA6ks5C7k5RclU5hYJL4L2VTXmCtU3g3UXm8nJG2lzHpnQpL
	3WSu0p5rhGDS+j7pr7N0u29R69Boru0Iv8MGZAkgZJJRXTd9oz6kWo2e3hDwkwdPdH/jJdTIyKS
	mdx2yvL7WY91kH45scQOylwCMYftbYtSPKBbS7JhZxQeRuUbObB4lya5w=
X-Received: by 2002:a05:600c:4e45:b0:4bc:1355:47d9 with SMTP id 5b1f17b1804b1-4bc3689f47dmr76036305e9.26.1797190014858;
        Sun, 13 Dec 2026 11:26:54 -0800 (PST)
Received: from localhost ([169.150.197.53])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a4960absm291227205e9.8.2026.12.13.11.26.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 11:26:54 -0800 (PST)
Date: Sun, 13 Dec 2026 20:26:52 +0100
Message-ID: <801e4a5faf956d31f851f91f11804f0f85534c93.1797189982.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH] memcg: mark the CSS_DYING read in memcg_is_dying() as a data
 race
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>,
    Michal Hocko <mhocko@kernel.org>,
    Roman Gushchin <roman.gushchin@linux.dev>,
    Shakeel Butt <shakeel.butt@linux.dev>,
    Muchun Song <muchun.song@linux.dev>,
    "Harry Yoo (Meta)" <harry@kernel.org>,
    cgroups@vger.kernel.org,
    linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    Tejun Heo <tj@kernel.org>,
    Michal Koutný <mkoutny@suse.com>,
    Hui Zhu <hui.zhu@linux.dev>,
    kernel-team@meta.com
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

While working on another patch series I found that freeing memory
charged to a memcg while it goes offline can

    BUG: KCSAN: data-race in css_killed_work_fn / mod_memcg_state.part.0

    write to 0xffff8ab1c029df4c of 4 bytes by task 87 on cpu 0:
     css_killed_work_fn+0x76/0x320
     process_one_work+0x59c/0xc50

    read to 0xffff8ab1c029df4c of 4 bytes by task 161 on cpu 1:
     mod_memcg_state.part.0+0x66/0x460
     uncharge_batch+0x17d/0x2d0
     __mem_cgroup_uncharge+0x64/0x90
     __folio_put+0x12f/0x220
     anon_pipe_put_page+0x15e/0x170
     anon_pipe_read+0x2b6/0x6c0

    value changed: 0x00000012 -> 0x00000014

get_non_dying_memcg_start() and __lruvec_get_live() check it under
rcu_read_lock(), and CSS_DYING is set at least a grace period before the
memcg is reparented, so that doesn't matter.

Other callers only use it to stop retrying a limit write, reclaim, etc
once the cgroup is being removed so it doesn't matter.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 include/linux/memcontrol.h | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
index 968789451035..e58506977552 100644
--- a/include/linux/memcontrol.h
+++ b/include/linux/memcontrol.h
@@ -571,7 +571,8 @@ static inline bool mem_cgroup_disabled(void)
 
 static inline bool memcg_is_dying(struct mem_cgroup *memcg)
 {
-	return memcg ? css_is_dying(&memcg->css) : false;
+	/* lockless, callers must be able to cope with seeing CSS_DYING late */
+	return memcg ? data_race(css_is_dying(&memcg->css)) : false;
 }
 
 static inline void mem_cgroup_protection(const struct mem_cgroup *root,

base-commit: 91c799b464eac06d46db68f7c03fa1d05ee49e72
-- 
2.56.1

