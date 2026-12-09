Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.127
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796814694;
	b=s1MtCBzuNV26T7n4EneNTooJClI+n9XmUkHmwoVEIHaGNe+mOQvSLiw1WXpL4cHWivQE
	 X/usUq3A0PpX64QMiPUWPApJz+Ch5pbxnDlAOydSx3qpQSTkJ6Xy40ljj14nOm+yn2cw1
	 G0w3u2KuvNCH4hjJYbAuw6Z+YcJ++ET+jjMmgYku/Db1/18cbwaRPqZAOYePZpxjBsgw2
	 qxSBloZ5lWvaZRuTcpIV1Rbj7dsWzTdnzwqBe2PoMvstxyrCxPiIOKyDR/c+h0/a0jGUd
	 e02dChlJ7yAD2d/S0QMCt4CPuowNejdnqg2pzlxBv4wfdbLrsXd5bLkO7gv492KhArA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796814694;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=OWQlgspHQmHZH9znI0VBdW8Np6LFJImYQEM6z4QOoyo=;
	b=sGTdOHxa2sD02onTecpduuEHuwoKb86Z/WQetSVx8blL96+D23tLrwN1sCjJc31sXxOG
	 8FTCB80kHCW95PUwQyGf+Q2RA0st07ETbwO+IUUv1G8U0cGNV9vAdeUn4mjDRLh+QI6pg
	 fAqYaZA1qtQ27jc9DRRI/ngnazjoWiiY+g2vq5AQU+47ZZIGLAVEdfAUWpm8xhr8Vq0JB
	 u8vroMqHkfFQEt7zwSmifRBw7kq7ORYaalf5Y4ycJxslOuoB4kK50eNAC8pqIhAHgoB1Q
	 DOs41qeYtRn7ojGftqcA5BWm8Lsy2bH2nazL+JUTTkM5AaY3LEQkWsXVFszxAa7TDXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rUU6CrEi;
	arc=none smtp.remote-ip=91.218.175.127
Received: from mta0.migadu.com (out-127.mta0.migadu.com [91.218.175.127])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37B66606A31D
	for <cgroups@vger.kernel.org>; Wed,  9 Dec 2026 11:11:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37B66606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rUU6CrEi
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=NoxknSrSrVslFQrjuieiXLflzk2m+TtDxGYnfV6JjPo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796814692; v=1; x=1797419492;
 b=rUU6CrEi1m3Mo37r+wTdn7cl9hZqlqwdKilUHDKqv6UiTrKySSvdDaYkPRxbYjPc4A8BZyo4
 yPjB5sUvDQ6+w0S2QGQyzPECuU6d8JmmxFlNH796NjVUMfExdwtBznxo76R2NrqJdLhvBgFQWRt
 1AaR0iUHUkbabgrbEwfcPbZA=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 847ff68eff2e35a6;
	Wed, 09 Dec 2026 11:11:31 +0000
X-Mizu-Trace-ID: 847ff68eff2e35a6
X-Migadu-Flow: FLOW_OUT
From: Lance Yang <lance.yang@linux.dev>
To: david@kernel.org
Cc: daejun7.park@samsung.com,
	akpm@linux-foundation.org,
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
Date: Wed,  9 Dec 2026 19:11:23 +0800
Message-ID: <20261209111123.4932-1-lance.yang@linux.dev>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <1d6f8913-7f64-4f42-9d44-53089164d259@kernel.org>
References: <1d6f8913-7f64-4f42-9d44-53089164d259@kernel.org>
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


On Wed, Dec 09, 2026 at 10:29:16AM +0100, David Hildenbrand (Arm) wrote:
>On 12/9/26 03:08, Daejun Park via B4 Relay wrote:
>> From: Daejun Park <daejun7.park@samsung.com>
>> 
>> Reading /proc/kpagecgroup can oops when a large folio is allocated at
>> the same time. Reading the page_owner debugfs file can oops in the
>> same way. Both need root.
>> 
>> page_cgroup_ino() can see a free page as a folio and then load its
>> memcg_data after prep_compound_page() made it a first tail page. There
>> memcg_data holds _nr_pages, which folio_memcg_check() decodes as an
>> objcg pointer.
>> 
>> A PageTail() recheck after the load misses a page that becomes a tail
>> and stops being one in between. Instead, decode the loaded value in both
>> readers with memcg_data_lockless_objcg(). It returns NULL for every
>> value _nr_pages can take. On 64-bit big endian it also returns NULL for
>> an objcg at a power of two up to MAX_FOLIO_NR_PAGES << 32. Non-kmem
>> folios charged to that objcg then read as uncharged.
>
>Why not simply trylock the folio and avoid all that?

Wouldn't we need to get a reference on the folio first, though?
page_cgroup_ino() can be called without one.

And folio_try_get() would miss charged large kmalloc pages since their
refcount is zero ...
