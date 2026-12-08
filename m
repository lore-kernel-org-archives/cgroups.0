Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796698101;
	b=5KVZ7+LUWAV5BKRV5jjlByfvJ+LYR7MB3IQ5HJIX7RQQrxmpbWLw+Tk9d+Hzt9IAnMzR
	 6CGgPpVNSYiU5Pbenom6rXZ9R9H2MDFnXUzs2w/cHisqYXgYGWeVqSXIm9i5s5ZM3m70K
	 uCAbBAujzcOjxoXi5zdOHnKiBMk+VKdpM6dJ2mEZRP34gquC4qMlQAAjTJTqtTme/Lbk1
	 z/5xcAhAdvUwmP1CQAgo3Qv3hSPWCpRhtPHJoGO00jZC24RbUSV1NNmHAw/3qi4Zbdx0U
	 9NTrIru5sgsy1VYwItWf/jFrCTqFn3Q2WOuqKJ+ohItJVPlYi4VDbfVzkLUDL7l14Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698101;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Content-Transfer-Encoding:
	 Mime-Version:Subject:From:In-Reply-To:Date:Cc:Message-Id:References:
	 To:X-Mailer;
	bh=OgzA+Wzg8hxSU1nkM8j2RAm0IhJJY67CCmW7Wu3wGeQ=;
	b=QYR8wf4ZOIHjC6MYTky6KIKXPOqK9U+tdDxqKZ90TuikMwgVz7XlxJv7+ZuzrVdDojxH
	 /TTZpNh3+DGBFh3rTPHlsq9ZdNUfJGCM3PgiRymtKhfnxkYwaoCCpcrB7W7u2B5ahCR35
	 1RqnJqZFMablj7hSWFz0XWWDrpApnDhk//Jdk9sl9C7ahhvjRosJtzrL0ivX8udUWNqgo
	 GQjoIYcSDaAkoX9ooKXxf7vc1EJt0alEn475mgupTdaaUh4deDGIu2skv90FmimkbI40d
	 aOS/E2PfyEj7OveTEhnU2IOQ8j2dwFbrecvB3qO4byJ9fMQD/iHXfV1QNr+mbwP96Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=bLXczadk;
	arc=none smtp.remote-ip=91.218.175.138
Received: from mta0.migadu.com (out-138.mta0.migadu.com [91.218.175.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31738606A31D
	for <cgroups@vger.kernel.org>; Tue,  8 Dec 2026 02:48:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31738606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=bLXczadk
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=ZkFme9MZMXcQ/t1jQ74lMcaemqTSZBwklM2ePyA4A8s=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796698099; v=1; x=1797302899;
 b=bLXczadkEPJQbJTvJMpPtymWN+9cDgR+CWSq3Mb0Ih3f1Zko6FfB2LtOtJhy9AEfdLNbEU4m
 jRoAu7S1jSl4LlROVAGVqE5GxV6hW24tXD/1/4pffOp3G+ljB9y+wsTvXA6V+s5hAryjQTrwUoN
 hyhMn4hSo+FmoF1Re8yy+GDw=
X-Envelope-To: cgroups@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id 4e8af013cb31896c;
	Tue, 08 Dec 2026 02:48:19 +0000
X-Mizu-Trace-ID: 4e8af013cb31896c
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (1.0)
Subject: Re: [PATCH mm-hotfixes v2] mm: memcg: always move nr_pages on reparenting for all zones
From: Roman Gushchin <roman.gushchin@linux.dev>
In-Reply-To: <axdh31IhAVHrPvkS@fedora>
Date: Mon, 7 Dec 2026 18:48:01 -0800
Cc: Harry Yoo <harry@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>,
 Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>,
 Axel Rasmussen <axelrasmussen@google.com>,
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 David Hildenbrand <david@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, Johannes Weiner <hannes@cmpxchg.org>,
 Muchun Song <muchun.song@linux.dev>, kernel-team@meta.com,
 linux-mm@kvack.org, cgroups@vger.kernel.org, stable@vger.kernel.org,
 Chris Down <chris@chrisdown.name>
Message-Id: <94305B24-3670-4AA0-868E-6124A27B9B75@linux.dev>
References: <axdh31IhAVHrPvkS@fedora>
To: Baoquan He <baoquan.he@linux.dev>
X-Mailer: iPad Mail (24B156)


> On Dec 7, 2026, at 5:48=E2=80=AFPM, Baoquan He <baoquan.he@linux.dev> wrot=
e:
>=20
> =EF=BB=BFOn 12/07/26 at 10:12pm, Harry Yoo wrote:
>>> On Mon, Dec 07, 2026 at 09:07:25PM +0000, Harry Yoo (Meta) wrote:
>>> When a memcg is dying, commit de4660898b7a ("mm: mglru: fix stale batch
>>> updates after memcg reparenting") made the MGLRU page table walker apply=

>>> its deltas to the first non-dying memcg to make sure they are not lost
>>> on a child memcg whose memory might have been reparented already.
>>>=20
>>> This implies that the parent of a dying memcg may have inconsistent
>>> lrugen->nr_pages[] until the child is reparented. The deltas are applied=

>>> to the parent first, and then the child's folios and nr_pages[] are
>>> moved to the parent at memcg offlining, so the stats become consistent
>>> again.
>>>=20
>>> However, if either 1) MGLRU is turned off or 2) all memory of a zone is
>>> offlined while the child memcg waits for offlining with its deltas
>>> already applied to the parent, nr_pages[] stay inconsistent and will
>>> never recover. This also leads to inconsistent Active/Inactive LRU stats=
.
>>>=20
>>> This shows up as a warning in lru_gen_exit_memcg() when freeing the
>>> child (it triggers even when MGLRU is off) due to a non-zero value
>>> in lrugen->nr_pages[]:
>>>=20
>>>  WARNING: mm/vmscan.c:6223 at lru_gen_exit_memcg+0x2e3/0x3c0, CPU#2: kwo=
rker/2:0/32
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
>>> Split __lru_gen_reparent_memcg() into __lru_gen_reparent_folios() and
>>> __lru_gen_reparent_size(), and add lru_gen_reparent_size() to move only
>>> the sizes. Move nr_pages[] during reparenting even when MGLRU is turned
>>> off at runtime.
>>>=20
>>> As pointed out by Sashiko [1], walk all zones (not just managed ones)
>>> during reparenting. This means __lru_gen_reparent_folios() will now go
>>> through all zones, but the reparenting path should not be frequent
>>> enough for that to matter in practice.
>>>=20
>>> Fixes: de4660898b7a ("mm: mglru: fix stale batch updates after memcg rep=
arenting")
>>> Cc: stable@vger.kernel.org
>>> Link: https://lore.kernel.org/linux-mm/sashiko-outbox-253315@kernel.org [=
1]
>>> Reviewed-by: Chris Down <chris@chrisdown.name>
>>> Tested-by: Chris Down <chris@chrisdown.name>
>>> Acked-by: Kairui Song <kasong@tencent.com>
>>> Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
>>> ---
>>> This was found while testing Kairui's MGLRU-FG v8 series. The series did=

>>> not introduce the problem but patch 7 made it much easier to reproduce
>>> the problem as it exposes a new path (folio_mark_accessed()) to the race=
.
>>> ---
>>>=20
>>> Changes in v2:
>>> - Skip gens with zero nr_pages in __lru_gen_reparent_size() (Qi Zheng)
>>> - Walk all zones instead of managed ones only when moving nr_pages[] (Sa=
shiko)
>>>  - I was able to reproduce the issue (quite artificially by inserting
>>>    delays) without disabling MGLRU and confirmed it's fixed by this patc=
h.
>>> - Collect tags (Chris Down, Kairui Song)
>>> - Link to v1: https://patch.msgid.link/20261207-mglru-reparent-fix-v1-1-=
b089a00a960b@kernel.org
>>=20
>> Now Sashiko looks happy, good.
>>=20
>> I'm bit less happy because I feel like I'm overcomplicating the fix to
>> optimize things prematurely.
>=20
> After fighting with Sashiko for a while, I personally feel that we should
> not follow Sashiko's threats and suggestions completely. We need to find a=

> balance between maintainability, readability, and closing every gap to mak=
e
> the code bulletproof in theory. Sometimes, when a scenario is very unlikel=
y
> to happen in practice but closing it would greatly increase code complexit=
y,
> we should have the courage to say no to Sashiko. Personal opinion.

Absolutely agree!

Also I periodically tune sashiko on feedback from maintainers. If nobody obj=
ecting,
there is no signal to improve on. Obviously there is no way *everybody* will=
 be ever
happy with sashiko, because humans disagree on so many things.

I generally think that critical/high deserve at least a comment, while low c=
an be ignored
if irrelevant/low value/not a priority.

Thanks

>=20
>>=20
>> This should do the job.
>> Or did I finally lose my mind?
>>=20
>> diff --git a/mm/memcontrol.c b/mm/memcontrol.c
>> index ec5acc3f8303..5f067a8e7e42 100644
>> --- a/mm/memcontrol.c
>> +++ b/mm/memcontrol.c
>> @@ -313,6 +313,8 @@ static void memcg_reparent_objcgs(struct mem_cgroup *=
memcg)
>>            lru_gen_reparent_memcg(memcg, parent, nid);
>>        } else {
>>            lru_reparent_memcg(memcg, parent, nid);
>> +            /* MGLRU may have left nr_pages[] behind */
>> +            lru_gen_reparent_memcg(memcg, parent, nid);
>>        }
>>=20
>>        objcg =3D __memcg_reparent_objcgs(memcg, parent, nid);
>> diff --git a/mm/vmscan.c b/mm/vmscan.c
>> index a44cdbb30569..26f05db685c9 100644
>> --- a/mm/vmscan.c
>> +++ b/mm/vmscan.c
>> @@ -4772,13 +4772,18 @@ static void __lru_gen_reparent_memcg(struct lruve=
c *child_lruvec, struct lruvec
>>=20
>>    for (gen =3D 0; gen < MAX_NR_GENS; gen++) {
>>        long nr_pages =3D child_lrugen->nr_pages[gen][type][zone];
>> -        int child_lru_active =3D lru_gen_is_active(child_lruvec, gen) ? L=
RU_ACTIVE : 0;
>> -        int parent_lru_active =3D lru_gen_is_active(parent_lruvec, gen) ?=
 LRU_ACTIVE : 0;
>> +        int child_lru_active, parent_lru_active;
>>=20
>>        /* Assuming that child pages are colder than parent pages */
>>        list_splice_tail_init(&child_lrugen->folios[gen][type][zone],
>>                      &parent_lrugen->folios[gen][type][zone]);
>>=20
>> +        if (!nr_pages)
>> +            continue;
>> +
>> +        child_lru_active =3D lru_gen_is_active(child_lruvec, gen) ? LRU_=
ACTIVE : 0;
>> +        parent_lru_active =3D lru_gen_is_active(parent_lruvec, gen) ? LR=
U_ACTIVE : 0;
>> +
>>        WRITE_ONCE(child_lrugen->nr_pages[gen][type][zone], 0);
>>        WRITE_ONCE(parent_lrugen->nr_pages[gen][type][zone],
>>               parent_lrugen->nr_pages[gen][type][zone] + nr_pages);
>> @@ -4800,7 +4805,7 @@ void lru_gen_reparent_memcg(struct mem_cgroup *memc=
g, struct mem_cgroup *parent,
>>    child_lruvec =3D get_lruvec(memcg, nid);
>>    parent_lruvec =3D get_lruvec(parent, nid);
>>=20
>> -    for_each_managed_zone_pgdat(zone, NODE_DATA(nid), zid, MAX_NR_ZONES -=
 1)
>> +    for (zid =3D 0; zid < MAX_NR_ZONES; zid++)
>>        for (type =3D 0; type < ANON_AND_FILE; type++)
>>            __lru_gen_reparent_memcg(child_lruvec, parent_lruvec, zid, typ=
e);
>>=20
>>=20
>> --
>> Cheers,
>> Harry / Hyeonggon
