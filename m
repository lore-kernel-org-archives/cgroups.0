Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=141.105.120.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834363;
	b=AWETue0v15i8xGQTFPKYAiip/QB13gQCs4U78zroxVi1u2Qb0UBkuWYKiH3qOHeE3Q9r
	 WisN7L/yrMfIliAdVEekGK4xmmj9oB4TEb6cgz3Hjmw+oGL3WZiZTTIDUn6z9botMu5Lo
	 kR1+vYL6DVpXyexUP+ZZJu6qe6M9K0VkgzeLRcYM8ZFrwEDEwrsl8VrzaURCjie+ayorr
	 7uvoZdUFfRam0kOYJHC6tMu1QFo/u3u5Gi3FlRmJnu8wFYINkHv2Rqn3zD1+t2QgxYAak
	 zopP+ckUlgXlPukuiLn5DMo9x1W5OlSeGvyFnjd0h4zI9HM3X/i9nwptEoosJuimwwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834363;
	h=DMARC-Filter:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=RlM/vYebWNrrW6xBSDKdL6tssyfUBDFRSK+s5nE0LZE=;
	b=22xv5rNCfDiU7M7dWJfQraGIJSsuwKooUgYMq32FJnd26lN/iRqK7YT4HFw0ournFxxu
	 k3tamjzzv0Th1RXo84O2xIEs0SBhqvnwhLhqY9ijNwpSj7AXsoF4WtlMWgPHOyo1jC4iG
	 HDdtDS7hHd3u657Go2Tab3txEK7icrFJhOH/Zkc2EdLbgIahX+BzvxzdTz+8zRkzCp18C
	 TvnpxOzNtvJYnUUb5q+SgxA7gNYP8XXj0sbBY0792veNZ9n5YOEcmHdIycg2/uIgUeUv2
	 gtCz8DIbboWxWFThLjKL7dm80hanbfrRrB/n2xukwRG0cK9SKXdYfPk6cYW4tWa3SKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lankhorst.se;
	spf=pass smtp.mailfrom=lankhorst.se;
	dkim=pass header.d=lankhorst.se header.i=@lankhorst.se header.a=rsa-sha256 header.s=default header.b=AY8E6wFJ;
	arc=none smtp.remote-ip=141.105.120.124
Received: from lankhorst.se (unknown [141.105.120.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A044E606A6A6
	for <cgroups@vger.kernel.org>; Wed,  9 Dec 2026 16:39:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A044E606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lankhorst.se
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lankhorst.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lankhorst.se header.i=@lankhorst.se header.a=rsa-sha256 header.s=default header.b=AY8E6wFJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=lankhorst.se;
	s=default; t=1796834352;
	bh=AGMeyl+2/fRIRJjr41LrR7JX5J3FNMaEiCLRVZVys0M=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=AY8E6wFJm+NIaR3LrseN4usimGtudIt3OBTlhACOROZrFQk3Xef7E85U5mzZfYSjI
	 iTb+V6ftZbAXtGBLc02nA1ZkkTh3sjfslwW9uTJwmpaZq10uezjLNhYzgsO9PDZXVo
	 3dx1Q5ZOlrM/X+tmDlyScceFFnH8L2M2o8CLfaFWV7q49He9Zpqwi3RxB+rrSi/908
	 Y2qoz528b/PbTcgxFE918o2P4r0h1603ZV7gud6YYHwqKa6Yw44DtKAMOsi/JyGIx9
	 1dbGlj4aOPVL8W3TOFZlKksLLdVN3kd/zcqNIvSvuw/BQoglJ0OONcQEJqVtlSzL0J
	 wCAn7gqeNZgjg==
Message-ID: <e7e61306-f83a-40d2-9e5b-fbb66d8c6748@lankhorst.se>
Date: Wed, 9 Dec 2026 17:40:55 +0100
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC] cgroup/dmem: which cgroup should a buffer moved back by
 another task be charged to?
To: Brian Witte <brianwitte@mailfence.com>, Maxime Ripard
 <mripard@kernel.org>, Natalie Vock <nat@pixelcluster.dev>
Cc: Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
 =?UTF-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 David Airlie <airlied@gmail.com>, dri-devel@lists.freedesktop.org,
 cgroups@vger.kernel.org
References: <20261209034500.665907-1-brianwitte@mailfence.com>
Content-Language: en-US
From: Maarten Lankhorst <dev@lankhorst.se>
In-Reply-To: <20261209034500.665907-1-brianwitte@mailfence.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hey,

On 12/9/26 04:45, Brian Witte wrote:
> Hi all,
> 
> Today TTM charges each VRAM allocation to the dmem cgroup of the task
> that makes it, and eviction to GTT frees the allocation and its charge.
> So whoever moves a buffer back into VRAM pays for it, not the buffer's
> owner. For amdkfd:
> 
>   owner allocates the buffer        -> charged to the owner's cgroup
>   buffer is evicted to GTT          -> charge dropped
>   restore_process_worker, a kworker
>   in the root cgroup, moves it back -> charged to the root
> 
> That is wrong because, for the owner's cgroup:
>  - dmem.min and dmem.low no longer protect the buffer:
>    a 4 GiB buffer under a 5 GiB dmem.min was evicted again in 5/5 runs.
>  - dmem.max no longer limits it:
>    a 2 GiB buffer stayed in VRAM under a 1 GiB dmem.max.
>  - dmem.current no longer counts it:
>    it read 140 MiB with the 4 GiB buffer resident.
> 
> Measured on an AMD R9700 GPU on drm-misc-next, with one eviction and
> restore before each test.
> 
> I have a local fix that records the creating task's dmem cgroup on the
> buffer and charges every VRAM placement to it, as memcg does for a page
> swapped back in. Attribution then looks right. What I am unsure about
> is the limit. When a task other than the owner moves the buffer back
> and the owner is at its dmem.max, should the charge:
>  - a) fail, so TTM evicts the owner's other buffers or falls back to
>    GTT (the memcg swap-in behaviour), or
>  - b) always succeed, leaving the owner over its limit until its own
>    next allocation?
> 
> With a) the owner's dmem.max holds, but the owner's limit can now
> affect other tasks. In my tests a KFD process whose dmem.max was
> lowered below its page tables stayed stopped until the limit was
> raised, because page tables have no GTT fallback, and a task using a
> buffer shared by an over-limit creator ran from GTT.
> 
> With b) no task is affected by another cgroup's limit, but dmem.max
> does not bound buffers that other tasks move back.
> 
> Cgroup limits and shared buffers seem to be a reliable way to start a
> long thread, so I would rather ask before posting than after. I can
> see good arguments for both, which usually means I am missing
> something. Which would you take? I can post whichever seems best.
It's a good question and I don't have the right answer to it.

In particular a good way to illustrate the concern is when a client
shares a buffer to the compositor that is paged out,
and the compositor wants to present it and move it into VRAM again, but the
original client would go over limit.

Failing would mean glitching. Charging it only to the compositor would mean that process can go over limit.

Maybe double charging shared buffers would solve this, so that all clients would have their own counters?
I don't think this would be a great solution either.

Kind regards,
~Maarten Lankhorst
