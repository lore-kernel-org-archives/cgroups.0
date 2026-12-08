Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.31
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796697338;
	b=zAWpN/7g+aTTgPj5v0Y2H3AOV/67if4/0ULOBd4ZZg0XI1VgufbYhb3Eic9kiEL0NtCH
	 6o8+6Nz8FrRtjKRBcWkDgj+56XUUUgcNhXcxLdLV14rmQS/lMpd/hwirdBKDikDZgrjYd
	 LHL9fKXfnLKBsphy8as476eTrY0yJcJuABO/pcPiv3mQqKVjQDpl6vBuBNbDf9sPxZeNd
	 3KD0PySHHESFB+pC6QPZtd/Il0CNtCjNhOch4pIr4GS3NRLIU507bk9KYM2zvK1oQ+5Up
	 6dPTcGparKwBBxnrIeDoROYGb1Vm3mWvynx+7pmGoqqUhq4PsOy67/Y6ycVaYtjfv6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796697338;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=tbDdJ3CAcVBeqktBYgAWVyI2S8Ys9PI5wXqEPXCQESE=;
	b=L3MKAU3cfYEI7RfBnBQTOKVLkArzE2zY23HcR/Nvtt04jmygJ/lDUQM4ohpC+OMs3IY+
	 GU9+qLFAJEp0CkP1HNAD+/IREZcgut3ONNRLxbb2Yd/UMnJAEOSFgXm26C8U+/T+7o4GX
	 ga8QqkscApvsrA4k3HmKlT9NuzXlg6Sza0OlS66yTl8JHyX38pvSK08JRkoOSn1ceFqS3
	 DIH5OzpoiKIYjTVdZkWldi0W563ACWwvb6vF1T44L4+Q0V+Ac/+P0GeTKtpTMCqF0G53b
	 7LwcPmdUYAoQL7ZMWDyL4lN3/x7I7UpufRZ0bD6AR+UiP73enwXJnaX25ge2SuQPw6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=kY6339Ts;
	arc=none smtp.remote-ip=91.218.175.31
Received: from mta0.migadu.com (out-31.mta0.migadu.com [91.218.175.31])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3281606A31D
	for <cgroups@vger.kernel.org>; Tue,  8 Dec 2026 02:35:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3281606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=kY6339Ts
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=vnRs9grqSJ2GpPujbmv7Be0gngqB140yuUu8b90jJhM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796697336; v=1; x=1797302136;
 b=kY6339TsboxvOBdjcfTTIVvbnaiccU3BiGKf/zZfmJzwgYFEfjdVxVy6N4lSYnM/111DK5BM
 +ZQxwymhdVxaOtmahndbBdxKiS0evcG1xXyWr1aW37urych7uY7u5HWva5hymwnieRq221uhYnm
 T0H9Fm/vYcS7hbq9frqp6BX8=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e1b6060bfc3b4a1d;
	Tue, 08 Dec 2026 02:35:28 +0000
X-Mizu-Trace-ID: e1b6060bfc3b4a1d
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
Subject: Re: [PATCH mm-hotfixes v2] mm: memcg: always move nr_pages on
 reparenting for all zones
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <axdh31IhAVHrPvkS@fedora>
Date: Tue, 8 Dec 2026 10:35:09 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Harry Yoo <harry@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Kairui Song <kasong@tencent.com>,
 Barry Song <baohua@kernel.org>,
 Qi Zheng <qi.zheng@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Axel Rasmussen <axelrasmussen@google.com>,
 Yuanchu Xie <yuanchu@google.com>,
 Wei Xu <weixugc@google.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 David Hildenbrand <david@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>,
 Johannes Weiner <hannes@cmpxchg.org>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 kernel-team@meta.com,
 linux-mm@kvack.org,
 cgroups@vger.kernel.org,
 stable@vger.kernel.org,
 Chris Down <chris@chrisdown.name>
Content-Transfer-Encoding: quoted-printable
Message-Id: <7F23A447-9C76-496C-8982-E14AB2A6F3CB@linux.dev>
References: <20261207-mglru-reparent-fix-v2-1-a8bf706f8b62@kernel.org>
 <axctWWujs0DKWQF4@thinkstation> <axdh31IhAVHrPvkS@fedora>
To: Baoquan He <baoquan.he@linux.dev>
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Dec 8, 2026, at 09:48, Baoquan He <baoquan.he@linux.dev> wrote:
>=20
> On 12/07/26 at 10:12pm, Harry Yoo wrote:
>> On Mon, Dec 07, 2026 at 09:07:25PM +0000, Harry Yoo (Meta) wrote:
>>> When a memcg is dying, commit de4660898b7a ("mm: mglru: fix stale =
batch
>>> updates after memcg reparenting") made the MGLRU page table walker =
apply
>>> its deltas to the first non-dying memcg to make sure they are not =
lost
>>> on a child memcg whose memory might have been reparented already.
>>>=20
>>> This implies that the parent of a dying memcg may have inconsistent
>>> lrugen->nr_pages[] until the child is reparented. The deltas are =
applied
>>> to the parent first, and then the child's folios and nr_pages[] are
>>> moved to the parent at memcg offlining, so the stats become =
consistent
>>> again.
>>>=20
>>> However, if either 1) MGLRU is turned off or 2) all memory of a zone =
is
>>> offlined while the child memcg waits for offlining with its deltas
>>> already applied to the parent, nr_pages[] stay inconsistent and will
>>> never recover. This also leads to inconsistent Active/Inactive LRU =
stats.
>>>=20
>>> This shows up as a warning in lru_gen_exit_memcg() when freeing the
>>> child (it triggers even when MGLRU is off) due to a non-zero value
>>> in lrugen->nr_pages[]:
>>>=20
>>>  WARNING: mm/vmscan.c:6223 at lru_gen_exit_memcg+0x2e3/0x3c0, CPU#2: =
kworker/2:0/32
>>>  Workqueue: cgroup_free css_free_rwork_fn
>>>  RIP: 0010:lru_gen_exit_memcg+0x2e3/0x3c0
>>>  Call Trace:
>>>   <TASK>
>>>   mem_cgroup_css_free+0xc0/0x190
>>>   css_free_rwork_fn+0x121/0xfa0
>>>   process_one_work+0x98b/0x18b0
>>>   worker_thread+0x4e6/0xdb0
>>>   kthread+0x314/0x3f0
>>>   ret_from_fork+0x5dc/0x770
>>>=20
>>> Split __lru_gen_reparent_memcg() into __lru_gen_reparent_folios() =
and
>>> __lru_gen_reparent_size(), and add lru_gen_reparent_size() to move =
only
>>> the sizes. Move nr_pages[] during reparenting even when MGLRU is =
turned
>>> off at runtime.
>>>=20
>>> As pointed out by Sashiko [1], walk all zones (not just managed =
ones)
>>> during reparenting. This means __lru_gen_reparent_folios() will now =
go
>>> through all zones, but the reparenting path should not be frequent
>>> enough for that to matter in practice.
>>>=20
>>> Fixes: de4660898b7a ("mm: mglru: fix stale batch updates after memcg =
reparenting")
>>> Cc: stable@vger.kernel.org
>>> Link: =
https://lore.kernel.org/linux-mm/sashiko-outbox-253315@kernel.org [1]
>>> Reviewed-by: Chris Down <chris@chrisdown.name>
>>> Tested-by: Chris Down <chris@chrisdown.name>
>>> Acked-by: Kairui Song <kasong@tencent.com>
>>> Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
>>> ---
>>> This was found while testing Kairui's MGLRU-FG v8 series. The series =
did
>>> not introduce the problem but patch 7 made it much easier to =
reproduce
>>> the problem as it exposes a new path (folio_mark_accessed()) to the =
race.
>>> ---
>>>=20
>>> Changes in v2:
>>> - Skip gens with zero nr_pages in __lru_gen_reparent_size() (Qi =
Zheng)
>>> - Walk all zones instead of managed ones only when moving nr_pages[] =
(Sashiko)
>>>  - I was able to reproduce the issue (quite artificially by =
inserting
>>>    delays) without disabling MGLRU and confirmed it's fixed by this =
patch.
>>> - Collect tags (Chris Down, Kairui Song)
>>> - Link to v1: =
https://patch.msgid.link/20261207-mglru-reparent-fix-v1-1-b089a00a960b@ker=
nel.org
>>=20
>> Now Sashiko looks happy, good.
>>=20
>> I'm bit less happy because I feel like I'm overcomplicating the fix =
to
>> optimize things prematurely.
>=20
> After fighting with Sashiko for a while, I personally feel that we =
should
> not follow Sashiko's threats and suggestions completely. We need to =
find a
> balance between maintainability, readability, and closing every gap to =
make
> the code bulletproof in theory. Sometimes, when a scenario is very =
unlikely
> to happen in practice but closing it would greatly increase code =
complexity,
> we should have the courage to say no to Sashiko. Personal opinion.

My personal view is that if this is a frequent path, we should do =
everything
we can to resolve all the race. If it is an uncommon path, I think we =
can loosen
the rules.

Thanks.=
