Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798551746;
	b=oH7Su2oGVW1yhNP5oYjj3JdwlUf+oRMVRNkNmv4FlFI1353w8NqVNGlsf8yVfPkblQ2L
	 ymxPzQbrw5rEvGGUbAx/7BbE5oQoYED+lx0MpDgj3m3DE+xowH2rYH4HS5zu/LntC5AVy
	 0DXvtmRXB31/Nw9vgbycbFnJnTL6/3Vm+cwFOSzBIgoymErN0WLIEAiYLqEhENoZk9Vzt
	 o3aOnu5+tLDwuXRxU8sXT9X7wtyGXhCHOeK55y/wGPadaQPP1842RB7xSxZzink6oZNMu
	 1wJ8VMpa97iHeYknyK8LJ3dscuszHBIUw7DydeUBd7s0Y/G18bwLKWLoZmJvVIyVtBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798551746;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=jVAAd7crwwqwTwGvRsHdlLzGLCR2ZlCSv8e1SeQwp54=;
	b=dys9gP9Ua0Mw2jKgyoAxLLpvYvgikaVy5b0PKZff/mC+T6UpF7ned7vtlWCjW6ilMxEq
	 G6Bj012u5KBohYnkmfEI4jL61oHO2QNe/BTHr4x3dKJdV8QPHMa73fMv5HbEfhOE2H8m2
	 vejlJAagkyKWD3uvn5ig9bqyHl+0Mn/R5BLSeDxWt/FrfFJy86zf77M/RfY/wNsSFjju7
	 HVM4Ttfwt/tlLywTtupgJOPQDByci8+pAaFC5BdGeSwvRuAcGfp5AWHnXr6Wrz6mOkBtU
	 L91NtSZDYEidvEan/kBF0T7axybGMbtRQNS9fJUHs77aIW6dYYmRVsGD1QlY+1z0f4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WC7jSQsE;
	arc=none smtp.remote-ip=95.215.58.178
Received: from out-178.mta1.migadu.com (out-178.mta1.migadu.com [95.215.58.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE48C606A31F
	for <cgroups@vger.kernel.org>; Tue, 29 Dec 2026 13:42:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE48C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WC7jSQsE
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=V7+1e403zMpFKwwA0DshEufTpo49eWBw44jrHWQV3hw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798551743; v=1; x=1799156543;
 b=WC7jSQsEN9fd+wROKhJSWOmBL5YWSYw6tHs8tI56v9QHdPRspDqbIROHAAIy+1V0P4iFEFIp
 x4CYKYh7agVBoTKHivzaKktOHqRswPALBIYt3G/4LM6Nu22ph1suyU4V36aWG5ra2iSfwcNpj/S
 19SeGNuWcoRBsiQBH4aVlxD0=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a679b8043629320a;
	Tue, 29 Dec 2026 13:42:22 +0000
X-Mizu-Trace-ID: a679b8043629320a
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.300.60.1.1\))
Subject: Re: [PATCH] mm/memcontrol: cap mem_cgroup_get_max() and fix v1
 underflow
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261228233155.4193992-1-roman@kernel.org>
Date: Tue, 29 Dec 2026 21:42:06 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>,
 Michal Hocko <mhocko@kernel.org>,
 Johannes Weiner <hannes@cmpxchg.org>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 David Hildenbrand <david@kernel.org>,
 David Rientjes <rientjes@google.com>,
 cgroups@vger.kernel.org,
 linux-mm@kvack.org,
 linux-kernel@vger.kernel.org,
 Sashiko <sashiko-bot@kernel.org>
Content-Transfer-Encoding: 7bit
Message-Id: <38F64304-A0BF-4E04-8884-B66B83C6BA6F@linux.dev>
References: <20261228233155.4193992-1-roman@kernel.org>
To: Roman Gushchin <roman@kernel.org>
X-Mailer: Apple Mail (2.3901.300.60.1.1)



> On Dec 29, 2026, at 07:31, Roman Gushchin <roman@kernel.org> wrote:
> 
> A concurrent memory_max_write() setting memory.max to "max" without
> oom_lock lets mem_cgroup_get_max() return PAGE_COUNTER_MAX plus swap.
> On 32-bit, PAGE_COUNTER_MAX is LONG_MAX, so totalpages exceeds
> LONG_MAX and oom_badness() can overflow signed long or wrap negative.
> On cgroup v1, READ_ONCE(memcg->memsw.max) - max can also underflow if
> memory.max and memsw.max are concurrently lowered.
> 
> Clamp memory.max to totalram_pages() upfront and use
> min(memsw.max, max + total_swap_pages) for memsw accounting, matching
> constrained_alloc() without counting unusable host swap.
> 
> Fixes: 8d387a5f172f ("mm/memcg: simplify mem_cgroup_get_max()")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://lore.kernel.org/r/sashiko-outbox-290723@kernel.org
> Signed-off-by: Roman Gushchin <roman@kernel.org>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.

