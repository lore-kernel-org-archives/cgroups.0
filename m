Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247980;
	b=eG/s7PAyqLViu6HJiGgpmMwOyp/mtViByAJ7RekRYCd9G+fzd498GlDew150rHPhkS2f
	 xqzwEowHus6okDtE0CNVOntTM+mYGE01uZGoGOa347r8Awv3Q3LgQNj82qduXTkTLO2FW
	 V3zAhH39vKkMvIZhbjdeC4oIOPI66KTEj4X7LuF09+BLJzFLu228OCku4v+EjVjGyE59d
	 A9UHqkHHaVNQmpY9zEDr6ZZ/K4R7UOy0kH7K7CxPkrYBuiro8fKA6oakR6/DbYe5UU9Sg
	 VmxaWcunNOaGp/Sbgy6PuLOBwiLFic84QUuMOmYcD14TraSTcAcafMN4ZUfnGSU6F+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247980;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=T6yQVevPpAvg+/Z/2rJ2OPGwk8QbnKrQEssrNmUASsk=;
	b=kgrfK/toO6u/ialRpORlyoPxljpsPsc6zJXFpoc6R0NhjKbgxjHe+rRRtpqY8GwKKXD1
	 oWcPJE4tDoJI12pqPyAwffeAfslpQ66vCEUjG+kV8990QAWaGuK9lcbi/ip0AdybcxKlr
	 EVbjHjblanQlASObQaL1t4+5x+/PrFwh1dfaZO+7HmZUVKUhraDUNJ6MpCU6N6FJ6IpZu
	 gEFWZYd8xhgFleZKgaqkNZswSiQqz0g/vT9+JRgCkmm5zV4eGZK5fCjn6UfXU6q9Wt8My
	 sa8Sx2DxZNTwcMGHxpyyK4vV4V7I7adlJ+KIPJi+9IcjTTzilcykd+B47jLEVTFvrKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=OK5pXsIa;
	arc=none smtp.remote-ip=91.218.175.148
Received: from mta0.migadu.com (out-148.mta0.migadu.com [91.218.175.148])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20405606A31D
	for <cgroups@vger.kernel.org>; Mon, 14 Dec 2026 11:32:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20405606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=OK5pXsIa
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=6zNEQ5gVpB/Xni+wYt8auh5+/TxN3kL1IdiY+mSoXQI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797247973; v=1; x=1797852773;
 b=OK5pXsIaVSLWhnwbiAb9tQ7KqbaBeCAhAOWzVXSCHGwvPqJ/t26R9W5k0eZnrvj1OqJzXUGY
 zlgWfT1vnwRuNyuwa55OkH6I3DZq6faK1zue18CU3PVwvIShUMnPasNLWvV0PoKo6KbKzR0RkWv
 HBFUC8OVejLk20e2tVo/mBtw=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 198ec249696e5e7c;
	Mon, 14 Dec 2026 11:32:52 +0000
X-Mizu-Trace-ID: 198ec249696e5e7c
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
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH] memcg: mark the CSS_DYING read in memcg_is_dying() as a
 data race
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <801e4a5faf956d31f851f91f11804f0f85534c93.1797189982.git.chris@chrisdown.name>
Date: Mon, 14 Dec 2026 19:32:36 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>,
 Johannes Weiner <hannes@cmpxchg.org>,
 Michal Hocko <mhocko@kernel.org>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 "Harry Yoo (Meta)" <harry@kernel.org>,
 cgroups@vger.kernel.org,
 linux-mm@kvack.org,
 linux-kernel@vger.kernel.org,
 Tejun Heo <tj@kernel.org>,
 =?utf-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>,
 Hui Zhu <hui.zhu@linux.dev>,
 kernel-team@meta.com
Content-Transfer-Encoding: 7bit
Message-Id: <1F3CA818-1503-41CC-A85F-61298CAA0AA8@linux.dev>
References: <801e4a5faf956d31f851f91f11804f0f85534c93.1797189982.git.chris@chrisdown.name>
To: Chris Down <chris@chrisdown.name>
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Dec 14, 2026, at 03:26, Chris Down <chris@chrisdown.name> wrote:
> 
> While working on another patch series I found that freeing memory
> charged to a memcg while it goes offline can
> 
>    BUG: KCSAN: data-race in css_killed_work_fn / mod_memcg_state.part.0
> 
>    write to 0xffff8ab1c029df4c of 4 bytes by task 87 on cpu 0:
>     css_killed_work_fn+0x76/0x320
>     process_one_work+0x59c/0xc50
> 
>    read to 0xffff8ab1c029df4c of 4 bytes by task 161 on cpu 1:
>     mod_memcg_state.part.0+0x66/0x460
>     uncharge_batch+0x17d/0x2d0
>     __mem_cgroup_uncharge+0x64/0x90
>     __folio_put+0x12f/0x220
>     anon_pipe_put_page+0x15e/0x170
>     anon_pipe_read+0x2b6/0x6c0
> 
>    value changed: 0x00000012 -> 0x00000014
> 
> get_non_dying_memcg_start() and __lruvec_get_live() check it under
> rcu_read_lock(), and CSS_DYING is set at least a grace period before the
> memcg is reparented, so that doesn't matter.
> 
> Other callers only use it to stop retrying a limit write, reclaim, etc
> once the cgroup is being removed so it doesn't matter.
> 
> Signed-off-by: Chris Down <chris@chrisdown.name>

Reviewed-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.

