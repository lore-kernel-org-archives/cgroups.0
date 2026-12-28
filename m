Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798501886;
	b=3JV8xK4s1qrOEgtQj266Smkb0S5zy7YxLc2hVHO9D4UM5MgksYzucjS4WIMulcD2oRbB
	 t85OZkY2Mxv/jWwZPNpm6x0xxzNMH0lfzA/dEE089MDDVuW0XeO/8N/+n/uzGFgMMdZiR
	 vfy6032e4Ihm6yGjcBZwLvBUWKI7ejEkmHvBX/8v3QtI04Mllfkc07QotUwq+B+AmTNoe
	 +Kc619uENx1Htt5TUmYI3W7TycII7HUHpxZEXMORWO16Jq0kDvgH9WvXWzhk7yZk58FFi
	 6mjUuVxT+Y9NkansRkDEFEuItr8tGzU1XLw0JGsqAj1FyxUbB3+dIg4g5cVBRxqiAJA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798501886;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=yKN2+A6wtDjkpmr1dCrgHiddGzJCe3lCbuo0M/aasaY=;
	b=js0epvD0NH1gYzyJ6pR5RE0/d3ZEOQJlioMHe0Pv7lPYVOueITmvwQ+5J4wsOj+51Nik
	 JrzcCxOSqb4f9KCCMV060Ni2YaokrcQYIXDite7Sra9/mwfuukt46QSU0e4qNvCR5c8Ql
	 yzkqtQaqcwHPSsY8u8WO9BRs8MQqRVOOJMJQcjsoBLTkGg7CSSJ5RU3AFGX4sioHTXIVS
	 nzfqzADEibB5yAtXCQDGWDunVIoR5HabWoBO2aZ2I4yZ8+GTerb6nvitpOazZ24M7FbMD
	 yxTbkvyY6RHDHVqOrc5V4IYKyUqrUnNfDOFhj3AFpAIhebBzjDeDcwbxuLbRlmMWxIw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Nfpy8Rs4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE4FC606A31F
	for <cgroups@vger.kernel.org>; Mon, 28 Dec 2026 23:51:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE4FC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Nfpy8Rs4
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd82ab7a80so277655e9.1
        for <cgroups@vger.kernel.org>; Mon, 28 Dec 2026 15:51:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798501884; cv=none;
        d=google.com; s=arc-20260327;
        b=Ne7v8zM4HZQCPAnMfrQRdrbirSIxtaoMGGPviYrNi1J5CYjc4LA3jYJw0DsjETEZjZ
         fmft2DsNPwkQ0gl/vakku9XOC+gZzUmg0s2gWK/fM2+oHD4miu3Iz2gPkmtI84C54ivF
         2Qduo6tgbcsFtfoaaV75nTPw9KQo+FCp43MOqXGYj4KxDwZLj910B8gRNBTVlLj0BFa7
         yiZUb5zrYKXFCkLOSxIVbOqY2oH7vzWguMygzmv1gMG71+4uof7ijMtoxDIZOjAMj3VW
         JAiB3qkqWPaZlZ00cpx08roT/NakXIta2cxG3phuGx68OnZl6IV7eZQBddBbzOw4GH15
         2TTw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=yKN2+A6wtDjkpmr1dCrgHiddGzJCe3lCbuo0M/aasaY=;
        fh=OH3sBrFp1AmCyL8GXAvIMlzoquXnM/C4wKPPbwcUHFg=;
        b=RRoJcsIp52mSlES5r9ijkrp5WxrSISjaNxCOInIBl8oZa+gw6xYt5PJ+vxqVstDGZN
         +ShqEgU9JarHuNd3mhkwPizGACIjR4z2imv2VSxKc7hOSwzgl7qvsn9fSyaTIxg/LMn0
         AmO8d9r1Z3WbHIhXkjfgSxl5Aj8oU9nCFn5yCTeKcp1/Qbdzblzrf7WmwxqbDKxbxa+G
         2OfpzFru7UtumxjiTBtVUuu6pCB/+P2cycVumFt2+2yvLGE0W4QsxVTCwnos2P2JrkyX
         qsmuJlZhrBWtdsYU7HCgwrB/OEsCDwbGrgqZtqaH0ijhsdm51duSwXtR2kmOWnA4N2GH
         oxjA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798501884; x=1799106684; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yKN2+A6wtDjkpmr1dCrgHiddGzJCe3lCbuo0M/aasaY=;
        b=Nfpy8Rs4E57ZgkknTTLCfX3gUAwCCevt2BUhkXCIudU2WTNwSHaVkIcXheEx3TrBag
         iRNEoVOujAmVKhdZBAznBsWP9TpL1xHp1xoQ8EqzFP3XPD+CmFe3vBMDoCyeyuhqn4l/
         j5mO/lP01GgLqsVplYsDb4kisEJIkVpOoYs8Ez0zQt27HkIUb7owSqJqNQhUvVABC8xC
         o0inELYhIZSTBstU5+/wFN2ZsBQ2BWJRFB7hzFj288pNcMJGx52AC3Xd/e31EbOaKvIr
         6D+BOQxjfcytwtBdQZBVN5tE5Vvv0jIoONm5Sl3cFpqiPBkVtHkCj4Z+uRSZrqsvsULQ
         uGng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798501884; x=1799106684;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yKN2+A6wtDjkpmr1dCrgHiddGzJCe3lCbuo0M/aasaY=;
        b=bzk9FQOxO1lFDTzNNh2mT0E9RdhHhN7aSytGfFLETBgS2iiX5KaYsQ/VuUAsWZwJjQ
         duC9qAP1skL3em4l6Wwo6oH+u5Ygfa2kAiaGxJPBWJS+XN6ae8r4C/Wc1QQg/EqRdy4E
         7c+My1fJmlNJSgaZcWBDWSLWNrbILL/U8SlfmrT/fYH7ajLDsJjsD8U9Vn9EWViNbiO1
         PC+2NhuHK8MQHtEL1mCUW3ftk9BhPNinlkYDfhpHA6hai9A8tjtzq06oJEvo0MsXO3MB
         JP18+qer061LISsVXb9K4xESaNyRphPQ1/zPeP0TR8SKSVqXjdrhEK0EOena8+4dCk9K
         Hxfw==
X-Forwarded-Encrypted: i=1; AL+hErGSNRw6CGB8T3/d0wb0rT27HJ6LMAZcMfmr9Pu0SlAcxiQoGzOY5IUbwKHoCt2cpjBSUyd1TMM0@vger.kernel.org
X-Gm-Message-State: AB4q+uFeCFETbom+klrtXzoAcRM+WooN62Ua7cJHCAmfJaRZBtI4cBoi
	raUVJe5Q78upzFnllgmi9raM4plLKhbBN9t8H6vXp75+wtKRcoVTigqqJjr1Vcrc93NGUGX+OaX
	EYdnLNzDu/amURuXYU9O/dFJiCI51e2vlI2RhR1zA
X-Gm-Gg: AZFdTZcBdR7dH3ZfoNaHn0VGsq1whmrh/G5yBZQsF1D8n6x55oqT6DXQ2nAnaq9gdW+
	TFnkSGaTTFeJPJdmDZ1o9y3tp87lKY09mnT/ydlh3EBkYwFOCC5u1a9WJzIcgjySr5c13QE0LpY
	vKxUgCuNxgjaSfTDpmRIjhLyTmEhr8iIdd2htISsaOvxwSaLq82yL1BgdAbL9XXP5ySr1XMlMmv
	L9t6pwnn6te7q1Yi6tzsHFS6DIGxKCZGGnsImMzarzMkb647u9YP6P2a9mxcwnzk9tnO1ah1VuJ
	x6cXUqxqeQrruBYropUNj/prkJosk7j0ilZIRj6l3tPDgCtwY2iN0cEd7+mRzgCN0BB4umorVaw
	nDZleFd2zPw9GMfGyFg+8pNiTS35VSphucrM/tW76MXcZceJhULIOBnbCAqremELN3GcJgnDiTt
	1BeJQYs63QoH9z2uE=
X-Received: by 2002:a05:600c:c116:b0:4bd:8de7:210d with SMTP id
 5b1f17b1804b1-4bdcdf5a5d2mr2601815e9.9.1798501883749; Mon, 28 Dec 2026
 15:51:23 -0800 (PST)
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261220020240.1706607-1-shakeel.butt@linux.dev>
 <50e92efa2fbec41802a865ceec2c0a61@kernel.org> <ayrrKHpU4Ujs0zcN@linux.dev>
In-Reply-To: <ayrrKHpU4Ujs0zcN@linux.dev>
From: "T.J. Mercier" <tjmercier@google.com>
Date: Mon, 28 Dec 2026 15:51:11 -0800
X-Gm-Features: Aa3M54rMFDWm7Vk3qpHrBsLHarfvUYqYwaZtHjcOs9-c9qRHjAuj6VT-e-JUacg
Message-ID: <CABdmKX3jJ95bnEN3Bj-Wy-1P32rPow71bZGWBoGntXgfzA60NQ@mail.gmail.com>
Subject: Re: [PATCH v5 0/8] cgroup: don't hold cgroup_mutex for cgroup.kill
 and cgroup.freeze
To: Shakeel Butt <shakeel.butt@linux.dev>, Tejun Heo <tj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Koutny <mkoutny@suse.com>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Christian Brauner <brauner@kernel.org>, 
	Oleg Nesterov <oleg@redhat.com>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Suren Baghdasaryan <surenb@google.com>, Usama Arif <usama.arif@linux.dev>, 
	Meta kernel team <kernel-team@meta.com>, cgroups@vger.kernel.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, sashiko-bot@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 22, 2026 at 1:29=E2=80=AFPM Shakeel Butt <shakeel.butt@linux.de=
v> wrote:
>
> On Tue, Dec 22, 2026 at 08:48:31AM -1000, Tejun Heo wrote:
> > Hello, Shakeel.
> >
> > On Sat, Dec 19, 2026 at 06:02:32PM -0800, Shakeel Butt wrote:
> > > cgroup.freeze (patch 7) doesn't serialize its writers. New cgroups
> > > inherit the freeze state under css_set_lock. For each cgroup, the wal=
k
> > > sets the freeze state from the cgroup's own cgroup.freeze and its
> > > parent's current state, and updates the frozen state, in one css_set_=
lock
> > > section, then sets each of its tasks to the state of the cgroup the t=
ask
> > > is in at that moment, and wakes the task up after dropping css_set_lo=
ck.
> >
> > Two problems show up without cgroup_freeze_mutex. Both reproduce with a
> > sleep added before the walk:
> >
> > - 7/8: A second write of the same value returns while the first writer =
is
> >   still walking. A second "echo 0 > A/cgroup.freeze" comes back right a=
way
> >   with A/B still frozen and its tasks stopped.
> >
> > - 8/8: P has no tasks of its own and its child C has cgroup.freeze set
> >   with a frozen task. On "echo 1 > P/cgroup.freeze", P reports frozen 1=
 at
> >   once. If "echo 0 > C/cgroup.freeze" comes in before P's walk reaches =
C,
> >   C's CGRP_FREEZING_PARENT isn't set yet, so C thaws, P goes back to
> >   frozen 0 and the task runs until P's walk gets to C. This doesn't hap=
pen
> >   at 7/8, which reads the parent's state under css_set_lock.
>
> Yeah, I missed these. I will fix in next version.
>
> >
> > So, the mutex is needed after all. Can you bring it back with a comment
> > which explains why it's needed? The above should make that more obvious=
.
> >
> > >  - Moves inside the tree: a migration, or a CLONE_INTO_CGROUP fork, b=
umps
> > >    a counter in every cgroup whose subtree holds both its source and =
its
> > >    destination. The kill walks again if its cgroup's counter changed
> > >    during a walk, until the writer has a fatal signal pending.
> >
> > A writer inside the tree gets SIGKILL from its own first walk and doesn=
't
> > walk again, so a task which moves inside the tree during that walk
> > survives. With a sleep added after each cgroup's task walk, a task move=
d
> > from a cgroup which hasn't been walked yet to one which has is killed w=
hen
> > the writer is outside the tree and survives when the writer is inside.
> >
> > Patching this up in the loop becomes nasty. Kill and freeze are doing t=
he
> > same thing here: push a state down the subtree, apply it to the tasks a=
nd
> > catch the tasks which get in while it's in effect. How about unifying t=
he
> > two instead of having kill piggyback on the freezer? ie. the cgroups ge=
t
> > marked as being killed the same way they get marked as freezing, a task
> > which gets into a cgroup which is being killed is killed on the spot, a=
nd
> > both go through the same walk under the same mutex. Then,
> > subtree_migrate_seq, the re-walk and the fatal signal test can go away.
> >
>
> Makes sense. Will follow this in next version.

Hi Tejun and Shakeel,

I like the idea of killing migrators on the spot and dropping
subtree_migrate_seq, the re-walk, and the fatal_signal_pending()
check.

But putting cgroup.kill under the same cgroup_freeze_mutex brings back
cross cgroup serialization and priority inversion for OOM killers.
Getting rid of that is the main motivation in the cover letter. This
is similar to a problem we already see where LMKD (cgroup.kill) and
CachedAppOptimizer (cgroup.freeze) stall for seconds on cgroup_mutex
under memory pressure and / or CPU contention. Moving them to
cgroup_freeze_mutex avoids stalls from mkdir / migrations, but still
leaves them exposed to priority inversion / preemption.

The freeze and kill walks are preemptible and explicitly call
cond_resched(), so a low priority background freezer thread holding
the mutex can easily get preempted and stall a high priority
cgroup.kill. Both of the races identified here are freeze vs freeze
races, so cgroup_freeze_mutex is really only needed for cgroup.freeze.
Could we keep cgroup_freeze_mutex for freeze only, and have
cgroup.kill track active kills on the target cgroup rather than
pushing a bit down the subtree under a global mutex?

For example, we can keep a per cgroup active_kills list on the target
cgroup and a global cgroup_active_kills counter for a fast path when
no kill is running, both protected by css_set_lock. Each cgroup_kill()
adds a stack-allocated entry holding task_pid(current) onto
cgrp->active_kills before its walk and removes it afterwards. In
cgroup_migrate_execute() and CLONE_INTO_CGROUP forks in
cgroup_post_fork(), when cgroup_active_kills > 0 we check the
destination and its ancestors under css_set_lock for
!list_empty(&anc->active_kills) to decide on immediate kills (using
each entry's struct pid to check the writer's pid namespace for
SIGNAL_UNKILLABLE pid-ns inits). In cgroup_migrate_execute(), we can
send SIGKILL inside the same css_set_lock section so it is already
pending by the time cgroup.kill returns. kill_seq and the per-cgroup
kill_mutex stay as in v5 to cover a full kill starting and finishing
between fatal_signal_pending() and cgroup_post_fork().

That keeps cgroup.kill off any global mutex while still dropping the
re-walk and subtree_migrate_seq. What do you think?

Thanks,
T.J.
