Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796291705;
	b=ciKEnTEc72JFkda1Mr7cQd+flhdD2+OlXZpp1CEm1chuFdmHgVOBfY6N1pCoWg7VEy3z
	 vPBHh311Gi836ZImT89Tr2qXTJ2qHIPD4Btaz2qSzrtA8s4TIUz+JQeSs22BTChHgOLtD
	 3kRSF9sjZ7dpcoMuNRjeJLY+WZjNb3XF/vCgYFoBtrFLumeAPRaN4X365wHMLPkd5wJHY
	 g2MjtT6FXPb8iPHypDnTNDZW6cGa0Y73J3PRZcGIGIiZoh8odXFbPlwM07KNPQ6gl3p20
	 oFs6WVsfD8/lulmbLofjG6Y/TSWSr9tLLZd9n2NZgg+g3o9xbAzdBXKYwmCufZ50Mug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796291705;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=DuJH8oNIFG77nFLDgeAcwshTnckCrnr1QIaHl68whUE=;
	b=JAluApyaZzm06zv+MwK6JecFmpXp/yAUwTskjKxf+FQehECXFzmXpab4OKYMwrdoF2Ik
	 Mu4jy3qAFBSB5DeCHixe998tRllUr4+IMyFSlxcp4pyh3nb/EYLOTsw0hUVvuB8DWXhgT
	 OBOCCyVAK7IA8VNYnSahMn7MUFm6ODok0uIXe2mzHnAdFPvFMf3aQK5Yw0493nTBY0QwX
	 AaZYpkwo81rfFpGfhUgYVlZMQaMUz9X1zeGQOr0zOwzzrb2MoketnJL3h2OEk8AhzKAjK
	 fbyRRxqzzCHoBHeAypYnLVRos7dqEVovvU7Dr+6GzRRErYMtSMNqerXYe1M3/NsPTCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x+Tklw1J;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97071606A338
	for <cgroups@vger.kernel.org>; Thu,  3 Dec 2026 09:55:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97071606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x+Tklw1J
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8a06e79e152so6858612b3a.0
        for <cgroups@vger.kernel.org>; Thu, 03 Dec 2026 01:55:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796291704; x=1796896504; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DuJH8oNIFG77nFLDgeAcwshTnckCrnr1QIaHl68whUE=;
        b=x+Tklw1JdYfSuALwkyfpAS1KFioJQ9v1r6ebxCw6JZFoO+v7DgS4NW2UHxwLzLcO77
         yiTpxiL4wJslafouYBg0ah+wQsJApw3yn7ltfitXq0TYsMtFd/Xj71RQjymaMgdFDXcd
         QLrVrSG0jIGMlhPX14mnd0tOpHVF1Mwy343Bglw3dbcVG4wFdGvhDQ5fNKtFHqUHBs9+
         lFpFjDjHQgLg+xhYKMBfT2O0dKac+JyWTUDljf6JudDLg79oEbNXGLGwptLnl+Bs/GtG
         bNG+XTeQCYvNpPGuBSpTo3r7X0JcLMq5XArK4SNWLCWIjH6j3dwcj0OqgSNAh0OUKRsi
         Re+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796291704; x=1796896504;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DuJH8oNIFG77nFLDgeAcwshTnckCrnr1QIaHl68whUE=;
        b=TCqYU0zZRPJH5O3y3zmEaMavlkQKaUd/Pw+9rAYY8SSzep3UbKJYY0qN5gz96AMd0s
         pj/EQfrZQ551L+7jPFwGU0Kc6913dA5d89o4lM1NVXM7NUbVaAYIIZzhbx5F/YYqmtYH
         inUEJvF6jViyuW/v46wS6w9DCU/8KACUVOKlIFUljhpxdDn9VbwY1+MrZa2Jr12qVv3h
         5ER5vi+Zax+dNpzCrRgJSkCvW7iTjxwv2yp35wc9rIftZzgt5EApOZttWcEOVJ95g2BS
         pXfxfEvU8uUlJ2coOpTt0gKOL4J2I5FPqkrVpHcphe1IUdGqk89cz2tmlw8xIE2TIiPS
         hzJQ==
X-Forwarded-Encrypted: i=1; AL+hErEalDn3xSxX0jbcX9Fwzkg6g5G2qJn+Oa7i0SXouablGRWkEak/YOkH9UxwW/lrnXxO/lx5gbaI@vger.kernel.org
X-Gm-Message-State: APuU4Z/F8xhHnXJ3JYEMiZSMh/P7BqNJzsjs8P4HqgC+peQ14obwUhrV
	LiL7llOyebnTjzPAIy9X8agt5UwrtR+MjRuJAPvqBYEAPefNvnQUiPgp
X-Gm-Gg: AZFdTZefmK8jkd7ZuJq3fDKnwrhl75BMmJHMRpO0uLI7vbMCBY7vGoCOiXe5RTEGhvU
	84reNG+IqtiW8oEeb77jp97vbY82l5ziswSZza5B7pMo2wS9dL+U2rioJjCg7Br0M5u78oaQ+tL
	7GOtHT74CAyhCCUUNqLowbZMdyFdl6oEJntxxw936EVszbJ7iRiV/QVllY+nLjrBWoRAaJ20xsh
	JWoBAPELOmcSsjdGmI3LOhFlQx8QXh3P/RoybymB1loj5y6Obk5pBo14qBngaqIcEoi4NuysE6A
	hnjoPVcR3WxEQGIVPr1zpwRp+QJqP3gIML7LTDDfboNqCeh5+w3qWPZSRm7vA7YidjjCLOzTG7W
	ydlIK/39u6gnSnHk69eYdDnkVmofr82b57rmxbxVzDFH3lSCvWLQbTcIsclJcr23oKZ2Kp4qUvT
	Xf/0dkfLmzGlTz0+zbPkglLgpST/WQ3oUF5YVrtzd8Pb4Ji6S1csafiRWen0k9R4B2vtQhMimZX
	3D7DUJGG/UrJpeo8c51aLJjySf3wML1PucpjPlvH6vmht6JRAe6aUBbVzBk2whXSytuoajwTxfk
	EkZci/nKm8nultDi83o9woRg2t+5JIKR8TTDFonN4lbZkjiIg2v5uqWaTA6UGw==
X-Received: by 2002:a05:6a20:244b:b0:3ed:bbab:9386 with SMTP id adf61e73a8af0-4014d35ab9cmr43413275637.42.1796291703712;
        Thu, 03 Dec 2026 01:55:03 -0800 (PST)
Received: from HFGF46V04Q.bytedance.net ([203.208.189.13])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cdebb45c972sm14888567a12.20.2026.12.03.01.54.47
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 01:55:03 -0800 (PST)
From: Lian Wang <lianux.mm@gmail.com>
To: Kairui Song <kasong@tencent.com>
Cc: linux-mm@kvack.org,
	Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Muchun Song <muchun.song@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	Ying Huang <ying.huang@linux.alibaba.com>,
	Chris Li <chrisl@kernel.org>,
	Baoquan He <baoquan.he@linux.dev>,
	Nico Pache <nico.pache@linux.dev>,
	Usama Arif <usama.arif@linux.dev>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Barry Song <baohua@kernel.org>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>,
	Wei Xu <weixugc@google.com>,
	Vlastimil Babka <vbabka@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Nhat Pham <nphamcs@gmail.com>,
	Youngjun Park <youngjun.park@lge.com>,
	Zi Yan <ziy@nvidia.com>,
	Gregory Price <gourry@gourry.net>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Dev Jain <dev.jain@arm.com>,
	Lance Yang <lance.yang@linux.dev>,
	Hugh Dickins <hughd@google.com>,
	SJ Park <sj@kernel.org>,
	David Rientjes <rientjes@google.com>,
	Yu Zhao <yuzhao@google.com>,
	Vernon Yang <vernon2gm@gmail.com>,
	Zicheng Wang <wangzicheng@honor.com>,
	Tal Zussman <tz2294@columbia.edu>,
	Kairui Song <ryncsn@gmail.com>,
	Xiang Liu <liuxiang.277@bytedance.com>,
	Ehab Ababneh <ehab.ababneh@intel.com>,
	Zhao Zhenzhuo <zhaozhengzhuo@uniontech.com>,
	Joanne Koong <joannelkoong@gmail.com>,
	Kunwu Chan <kunwu.chan@gmail.com>,
	Hui Zhu <hui.zhu@linux.dev>,
	Maxim Muzafarov <maxmuzaf@gmail.com>,
	Tianyi Chen <hi@tychen.cc>,
	linux-kernel@vger.kernel.org,
	cgroups@vger.kernel.org,
	damon@lists.linux.dev,
	linux-doc@vger.kernel.org,
	Ridong Chen <ridong.chen@linux.dev>
Subject: Re: [PATCH v7 12/19] mm/damon: convert to LRU refs based operations for MGLRU
Date: Thu,  3 Dec 2026 17:54:22 +0800
Message-ID: <20261203095442.49295-1-lianux.mm@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261202-mglru-fg-v7-12-5965a96d86d0@tencent.com>
References: <20261202-mglru-fg-v7-0-5965a96d86d0@tencent.com> <20261202-mglru-fg-v7-12-5965a96d86d0@tencent.com>
Content-Type: text/plain; charset="us-ascii"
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

Hi Kairui,

> Reset the count instead under MGLRU, with folio_clear_lru_refs(), which
> also clears PG_young.

Makes sense. Clearing only PG_referenced can leave a nonzero refs count
under MGLRU. Using folio_clear_lru_refs() resets the full count and keeps
the PG_young clearing. LGTM.

Reviewed-by: Lian Wang <lianux.mm@gmail.com>

Thanks,
Lian
