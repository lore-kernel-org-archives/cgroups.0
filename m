Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816660;
	b=Av/X63l+KFXkPgaSAC9X7y0UixMOf8o1WK9QrubtkTIuEqS/2ZzXbKu/p4o9stgIWFow
	 2XnzFVBJ88sBcqZmI7yi3LXOVxV3rK9fB+69b6WJrrl9VP9sYq7uMAioturzV9TSXFcFu
	 H4qSJuzbXw/N8Z2A2helW8tpAPXXvOEqCm5bY0dD1hi5l/ZuxgLwLd0T/j7tldnq/Iy6k
	 fHHPm9mgdXR+p5BGTUEDBkv3jMrEodtv6v8p0cUlCHfEbIFCCerP29vY3Nfq6zmRU14k5
	 pSk6VYypPd/WOFSZIDCJRatP45sPfogKrY7yxBG+lpBGdR/aNUv1PjsMvDxR14kUSTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816660;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=RqHnvGu1Xiwv9avqqEeGCTboMFJmgDxGqnHqp3zlrhs=;
	b=tfnPJ46H6Ug6MTQ49uqPWTCsT0yUy03V1sjNzknHSBcBrTdTJ2gP2zZ0Ef/E2RqaQIqt
	 MHNFdR5cCYdhu0+nPGmtqpMPPAhH4owYqZqGXu9tefsru+BALzyASWJfATmaumjpZglYD
	 4XYdpRF9z5hqY6pscYoe0QFX6Ym/g3k9VspvvJuRnlQHlDG4EDVESF3JJjEfcydOURpm7
	 ZeHpNqB7vXiszpzIxBTQ4JZgP0QcB7uSnHFvj+MbVeBXczPsUALKIWVI/QPHA7qNW2sC/
	 gYBWZF6Q6f6KVJCMxBQT1SN3e03OgSiVKGFbZvyNwSiZNUWKw9toXSZ+KzBPWPTVOTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=c6gAWvVl;
	arc=none smtp.remote-ip=95.215.58.48
Received: from mta1.migadu.com (out-48.mta1.migadu.com [95.215.58.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16903606A31D
	for <cgroups@vger.kernel.org>; Wed,  9 Dec 2026 11:44:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16903606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=c6gAWvVl
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=YJFmSZTjCniaYJWjez090HM5s7EOrYSIQ9vUglv5ggE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796816658; v=1; x=1797421458;
 b=c6gAWvVlaerDAmBc/dxoO8iH3bV2bBm0aZRqiEneEfh9TVhVwOxm0/M3/xouFVJd4w1ouIMx
 mtazJsMyMUboY7zB+OK8fcuTgMiDYiIzl79rIJ9Q7D/kdH0jGAa+mKMr+LlW2rFnaQvu5uA5A5b
 RrTnxnpqkgQccmw5V8Hov+Ak=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id da972c7da74f397e;
	Wed, 09 Dec 2026 11:44:17 +0000
X-Mizu-Trace-ID: da972c7da74f397e
X-Migadu-Flow: FLOW_OUT
From: Lance Yang <lance.yang@linux.dev>
To: daejun7.park@samsung.com
Cc: akpm@linux-foundation.org,
	david@kernel.org,
	willy@infradead.org,
	ziy@nvidia.com,
	kas@kernel.org,
	hannes@cmpxchg.org,
	mhocko@kernel.org,
	roman.gushchin@linux.dev,
	shakeel.butt@linux.dev,
	muchun.song@linux.dev,
	harry@kernel.org,
	liam@infradead.org,
	vbabka@kernel.org,
	rppt@kernel.org,
	baolin.wang@linux.alibaba.com,
	nico.pache@linux.dev,
	ryan.roberts@arm.com,
	dev.jain@arm.com,
	baohua@kernel.org,
	lance.yang@linux.dev,
	usama.arif@linux.dev,
	surenb@google.com,
	brendan.jackman@linux.dev,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	sashiko-bot@kernel.org
Subject: Re: [PATCH v3] mm: fix /proc/kpagecgroup oops during large folio allocation
Date: Wed,  9 Dec 2026 19:44:09 +0800
Message-ID: <20261209114409.17166-1-lance.yang@linux.dev>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261209-kpagecgroup-alloc-v3-1-980183a117c8@samsung.com>
References: <20261209-kpagecgroup-alloc-v3-1-980183a117c8@samsung.com>
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


On Wed, Dec 09, 2026 at 11:08:23AM +0900, Daejun Park wrote:
[...]
>+static inline struct obj_cgroup *
>+memcg_data_lockless_objcg(unsigned long memcg_data)
>+{
>+	if (memcg_data & MEMCG_DATA_OBJEXTS)
>+		return NULL;
>+
>+	if (is_power_of_2(memcg_data) &&

Could we start the range at

memcg_data >= (2UL << MEMCG_DATA_NR_PAGES_SHIFT) &&

The smallest large folio has two pages.

>+	    memcg_data <= MAX_FOLIO_NR_PAGES << MEMCG_DATA_NR_PAGES_SHIFT)
>+		return NULL;
>+
>+	return (struct obj_cgroup *)(memcg_data & ~OBJEXTS_FLAGS_MASK);
>+}
>+
[...]
