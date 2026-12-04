Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796405977;
	b=bpPtpaUmn9U1dEqUYX/G0QJoPuT/65o6WD/rNwV3NyiomnsWHCPQo4kwVk/wbur0a15d
	 H8HXHTeJ4N0Ua7rqfod0YyQtie8iyFvfuf/9gzPGGvLlmPwQG5tFhUKEekjuc2dwN0V7Q
	 jn9d8fMpn/TZBJCeU2S0x/oplWpL4LVj9MKkRUVIjDiBnuegayiv6qRQX2mS/1IDY3bqF
	 VRQ59+cFpMagEggZxo5gOSCfyIoQ/aHam9/y+iHLixAYpxefLIm8PoqAxslwq29wz4N+L
	 uwoGamILwKUHLa4RzTfH3JTvHnmLfTK9hfBJIag4WjJY+9WWo2ZMW4TwbX4E/ManlIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796405977;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TlZWSjtcPH52jQ4z7m8jdDHOGZAMg6/H7YFuBE5Hk7M=;
	b=LXMG7kul4ane57kzeHmBBv0mgv4mEVP8NesHoiDkLvIXTJH/Nt3ltbyIchtz1/2LhG5g
	 L8l/KCoe1twtfA2tg1aFBX4Nnr4N/0jMS5BT/klJcS7ZIlfxrKk8rFxo6wzGYfNCy5OOk
	 kpBrx2CHxqbIQtqMmATLWZ5Tt5FJrAABZR76yV7Xh9v4HJTfV7fABq+q1ehKCJ3g3JtQk
	 LfuBISG2jumLCuAzyN63g68cvxndD7+2QcMT75LBawRz9E+eZ4osqmG//4O5ep/RHV4U9
	 fSq6wlpwdHW1Zwlm8x7yFcc9E2zVfnwBiCLuc2St6eUe2kXIA4pAT6uxrvBGr1jiaXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmpxchg.org;
	spf=pass smtp.mailfrom=cmpxchg.org;
	dkim=pass header.d=cmpxchg.org header.i=@cmpxchg.org header.a=rsa-sha256 header.s=google header.b=rsHkRPrx;
	arc=none smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4C14606A322
	for <cgroups@vger.kernel.org>; Fri,  4 Dec 2026 17:39:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4C14606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmpxchg.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmpxchg.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cmpxchg.org header.i=@cmpxchg.org header.a=rsa-sha256 header.s=google header.b=rsHkRPrx
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b503e2a87bso12277677b3.3
        for <cgroups@vger.kernel.org>; Fri, 04 Dec 2026 09:39:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cmpxchg.org; s=google; t=1796405974; x=1797010774; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TlZWSjtcPH52jQ4z7m8jdDHOGZAMg6/H7YFuBE5Hk7M=;
        b=rsHkRPrxyZMV7xWy4qJSfM+9OMXUxIlMlhgfXpAcpmFOGMUvZ8xsRarbtTO6GER7D6
         Wqg1LhMZ1QIa21BJPvDxy9LrSys8S1+qqRGRDEGoQUwGo5EAcjqxph9RaSko/uiae+oL
         k4l3iimivx5GtSEs07ciN8RCOBBcEFbDL2RqQSheof1Hk0ZAiceKbTsNYhJDMxEyStQo
         TuGBYPKzhrVBkNFAUUP/ZV0vgDkY0b5evsup2LKNJgpnejWF/PZO6b6MW54TkdarN5dx
         NoRy2oi1dcVKOxhmOqzYWjaWqEdDPqwHR0Iw7xu4V+E3sqTX02kPALdo+qRs7yHWLl6l
         7zgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796405974; x=1797010774;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TlZWSjtcPH52jQ4z7m8jdDHOGZAMg6/H7YFuBE5Hk7M=;
        b=hRhJGEBSIOBrf9WNiMeYh8DRPXeIqRaZsZb3JvY2P1JBRVfAWWny+MmXpbsfq3hSe3
         X6V5OJS3yxD8ydPDJFBUzhrpRpzcq+m9sgXxE6aSZ2TibzfCQyK5Iq1vqsrEHLBVsjqC
         7pJhrLqkWpKEzAnSdToSpLAdXCmPYSZ+1K3j5ebApm1N/DdyoWFAi/I1Wy137442f2X2
         HBdHFuMRfarXAWTiFNm0uqgz7nJyuETEw+7IvaJ8o7yBy1L4qDtMhJ/WCkXaYXnsi3QS
         N2qbZSFl6yg231z9jcxfZaKr16hGuhy8foTC+GK4lID3fvtvy23q/I4TUOVPQbpzsMVQ
         W3VA==
X-Forwarded-Encrypted: i=1; AL+hErF9HiQBhO/gofi7byW9Udx3zvokUwQ7Pv0IJJUCA/9qCFrQZhFo8jPNT1M896oLl6nUbd2iznzf@vger.kernel.org
X-Gm-Message-State: AB4q+uHt3/bpShZDDeB9Oc9hIR1RZY70HPp0ZCDprWmEQsCjOoCi6P1I
	IJWVPooDed2xdXC1ls6zoDaXQ3LtmNc5P49QBkn/BVrMW9xI2dbnd7GGWKsnjuhkA0o=
X-Gm-Gg: AZFdTZdK4HondbpWbT2xuN5cMpFaRsDpdBO9e03ujGRUwFOBsZoAmexE7zmZTh+j30c
	vymb6wVFVaIHZayQZIraWnr0RdODqLuDSR8RxDIAwAe+Ogk5YKk2QW3+EMs8nULV5xKE5bPdvje
	lH00Hdw5Lyumylm6kzfULNjFmP3D1ed6jMpR16Bx28JFPsPQCChJYB6uenyiCI3RERy0inCmtSY
	pAvd6SDk4nVdtRWq5qS7crTo2lMSS9MFQPGYXekY+j7l0CVYrBv0WlSfSnUZiGkZXApVg5H9WeI
	V8ailli2xFIxvghrgHkCkqbTHcP73YMWMDDhcKzMtthEA8ipc00cHQssB/WY+HCq0QhSwFaw/je
	DWENyhO3LEuch/G0SovW5Z8ZMx8QDEVXUtwyUpaBP5gdrH4qZCaTpFOjTvzkbA8U01F9GzdGJUo
	ilCuvg5V/HUdcScImgGKfj972WVVEYeSxnzTku7uGleqdrWHNDARw2JQg84fPfDrL5f5Q7XaLHz
	kbVWfwdv0vz0/bnca09tESEric5+cv+/z9ag7bnT1fnypI/VJYaHiHKbbGQI6Xqe1EM2D4NkNSj
	j+BxdCS49NTpczzS7k+oWVsVHgUBc6AKavV/elBG//xw4Dnt
X-Received: by 2002:a05:690c:586:b0:8b1:88ad:1fce with SMTP id 00721157ae682-8b660d93039mr16786237b3.42.1796405974628;
        Fri, 04 Dec 2026 09:39:34 -0800 (PST)
Received: from localhost ([2605:8600:200:dc6:365a:60ff:fe62:ff29])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b6604050d7sm12609547b3.5.2026.12.04.09.39.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 09:39:34 -0800 (PST)
From: Johannes Weiner <hannes@cmpxchg.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Chris Mason <mason@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	linux-mm@kvack.org,
	cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Dave Chinner <david@fromorbit.com>,
	Kairui Song <kasong@tencent.com>,
	Muchun Song <muchun.song@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>
Subject: [PATCH 1/2] mm: list_lru: fix XArray node leak at destroy
Date: Fri,  4 Dec 2026 12:39:28 -0500
Message-ID: <20261204173929.2355221-1-hannes@cmpxchg.org>
X-Mailer: git-send-email 2.56.1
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

From: Chris Mason <mason@kernel.org>

memcg_destroy_list_lru() tears down lru->xa by erasing its entries,
and relies on the XArray to free each node once its last entry is
gone. That is not how an XArray is torn down. A node can exist
without entries, and nothing frees that one; it also keeps the count
of its parent up, so the parent and everything above it stay
allocated as well. The API has xa_destroy() for this: free the
entries, then call it to free the nodes.

Empty nodes come from a store that gave up partway. xas_create()
builds the path to a new index one level at a time, and links each
node into the tree before it allocates the next. If that allocation
fails, the linked node stays. This is by design: once xas_nomem()
has refilled the cache, the retry descends into the node and
completes the path, and later stores reuse it too. But if the retry
cannot allocate either, the store returns -ENOMEM and the node stays
empty. __memcg_list_lru_alloc() gets there with GFP_NOWAIT when the
page cache allocates a node under memory pressure.

The leak is small, a few nodes per list_lru, and shows at umount.

Fix it by calling xa_destroy() once the entries are freed.

Fixes: bbca91cca9a9 ("mm: list_lru: replace linear array with xarray")
Cc: Dave Chinner <david@fromorbit.com>
Cc: Kairui Song <kasong@tencent.com>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Muchun Song <muchun.song@linux.dev>
Cc: Qi Zheng <qi.zheng@linux.dev>
Cc: Roman Gushchin <roman.gushchin@linux.dev>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Johannes Weiner <hannes@cmpxchg.org>
---
 mm/list_lru.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/mm/list_lru.c b/mm/list_lru.c
index 651983d0bf8b..5d4b660f9fe4 100644
--- a/mm/list_lru.c
+++ b/mm/list_lru.c
@@ -499,6 +499,9 @@ static void memcg_destroy_list_lru(struct list_lru *lru)
 		xas_store(&xas, NULL);
 	}
 	xas_unlock_irq(&xas);
+
+	/* Erasing the entries leaves nodes that never held one; free those too. */
+	xa_destroy(&lru->xa);
 }
 
 static void memcg_reparent_list_lru_one(struct list_lru *lru, int nid,
-- 
2.56.1

