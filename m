Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796735520;
	b=i433vnWvWyO7UXrAh4G2Z/xU2T2TCT+LUTI2UX2FkwK4erDmTX4oK/U8cDMzsqn15l/N
	 ApDoWPIORFpNJeKL3Q5ulYJNoNF0Gf1n7mi035ArPFbww4e/lopz8Phw/Arl2UWrAAwD7
	 epvFaQa+Pgzm4VU2+kUi/7hva7qLmrfvEKMbe44gACupUSklP45/l5/STokmVE3NxtCdl
	 AKbRSG2VN8G8oKfTWVPyHGw5U5rEnfxtavz5JLS5hqQASoP9QdF4OIQaNeYRRZ6OooZX/
	 KSFtASUv71xmE0TWzqRIorxFmNmjn6VEHYi3S4SL/a+NCh4WWgTzEtpYmnZSbIh776Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796735520;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=rnVq55QmWppCTbtqO2pKYU6CBU1/Iwj+EW98jcNcM+o=;
	b=OfzyxxXVyDDTIKsvyHKQoKHUD9ZPmXWV7VpbII9x8V4xfohLBdooD65rKj8msDmsXROy
	 qzotHHE/QGsF0N4gwzQLaMLNVwRNn3ApcdkzDBU2FW+yTRFIMQs6MQekcZI7c9/DmJEUz
	 EWp//lg8wUGn1fFMYs/dqeKx4Tlu5808Q4nBwt9eoKKrn6IbBvFf0RVmlAuWVSMQwbBSP
	 /VNWP8c6HDZswOKZO33bxSbOfH8jaFqEADQNdQkfbsX2aFR1ZIMMWqjGrLaQVOj7ryAeC
	 ExycjkEPhcP54lxZp3koRw40JHvG28T4rKqWLj/5JRSSIjGvDawqVbVtGFj36OblJmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YyRSXjn3;
	arc=none smtp.remote-ip=209.85.161.41
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com [209.85.161.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB40D606A33B
	for <cgroups@vger.kernel.org>; Tue,  8 Dec 2026 13:11:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB40D606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YyRSXjn3
Received: by mail-oo1-f41.google.com with SMTP id 006d021491bc7-71b30ed75a1so2505015eaf.0
        for <cgroups@vger.kernel.org>; Tue, 08 Dec 2026 05:11:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796735518; x=1797340318; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rnVq55QmWppCTbtqO2pKYU6CBU1/Iwj+EW98jcNcM+o=;
        b=YyRSXjn3P/A0o71LLYNbUklLveXWKHbNbu0bIuOenPEghnyrMLLg+kbJdbTK+D4dlb
         zTu4I9210ttH8uD6242nmia8IlgtXmcOM4Lc9dYeURpwJY1PF1+WL2DhvRbtjw5nFhzW
         yWwIA81IP1yKRXAOcvg4GkbuxwTGniKqOHfPHzXfWO7DrFL7uHycNzFLS2Eud3lKK/wq
         3AwtQjjgI6DIcHMAiuRBkpxYUu+ZP+DClz3J00buAMekDU2r44oSJdqTX5gljSuWL3re
         dAl1mmsfnyR23AJCV+CrUG07cRja6Ide1NUkXDiLBGIjN7mnpdO7uZx3uIoIM0h4ZYZj
         KUbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796735518; x=1797340318;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rnVq55QmWppCTbtqO2pKYU6CBU1/Iwj+EW98jcNcM+o=;
        b=HJDDTE6NvNqGC8T+Lm4+jDEwXT+Vrj3xvxmimdemVkZ4Ma7qNWQcYjGZCXYMF2IPb/
         75BHKNYf3uX6tYEk6l5PiVs2zXeFeJWHjYaK9Rv2BbA6ioNxDYqvhyUwQnS4DUcIzhCl
         u963WfZhL6jwxvPmojM+DzILokf5hREC1qnRkXyZfnpMsfcre95Rai+oPHm2gC6SCzZS
         NoKuHpmkMmZSUm7tWNBbk9b/OpKgDcXp2q/+tNpTz4uAv40pSwVag0hxqU0gwsaTF9Is
         ucqPVvdolW+xqXlqU33XbPXF+PoKM+hOEAGEUre9CqJwBOaQEayg+tEzX4JGK62yNeLV
         VPJQ==
X-Forwarded-Encrypted: i=1; AL+hErHesHivDHat3+Gs3RZb/fc+IBaVeeKtU7IxtGejSngZbW7xPHew4xg1U+iHX0xBTbHOEHCUhcC8@vger.kernel.org
X-Gm-Message-State: APuU4Z8oCtbtgVd3Xb12C6ONfDNqs+8ZT1UOgGkyur1OKmDQoaHe5Jg9
	796kOQXjZ9qQt0GB61sqLga5z+QHNA37ost81LCinpENC5g4dxJrt/rDZs8nhBD4
X-Gm-Gg: AZFdTZeZyu0LwCXMYAxy1NHkDOzmH/Y6Uqa3e6HCtLdlO/KweqewLS7kuhqQCFY2+uU
	gRpABtCvviWJ0te/rcrX2afMzq7adiJh5MOT7AjwNR1nR15kZJ6I1wPb+CFDook0PpsBsgxbTBp
	9Id8+e5cYe4LVW8FVyWwXLUZ99g0d+vI/H/si0K8wSlt+bqV26GySmEsnGhMl9v55VH70HSKOnH
	t1OQi9UWpF/7CusWfmif1A8C+dy23P8PPfE8+H+uvDOtQcu09t59dHWPE6sWUhqODv6Nc4ApruG
	FatfoCQvglR7REZBulryfKAy+qVTp+b2e9It2QICAk1Bkn7mLWdZDPSwkSxi8VkHBUYZRHAyTzD
	+8nH0WE0G+l81Osu8TYn3mVfYBfiQrERPwZvS4L7x/gmCUS5D0ge6GA8b05oekkpW9figUDYIpZ
	SCaNHfLg01g41AsNO0IEvG9YpjZP+fKOVItI1eS4w9IH9FYBbJ9ojvI1/3o6kxrGwcvAhNKpOmk
	CjtpepzLyao0YiNjEIuxl62U9Mh4JDn3VT/AsXd4KNxhGlE2k06UNjLv6qm3iMoFvYZZlWpy2wM
	MOZZA4h8Zto3xRxmt4pztcY19OXZU7ucO00l0E0xcBMYDXzKkdoo7VDw93J7nl0sjJWptWSXyFd
	e+Hz9
X-Received: by 2002:a05:6820:7098:20b0:71a:e798:d31a with SMTP id 006d021491bc7-71bf2071c40mr7475401eaf.18.1796735518528;
        Tue, 08 Dec 2026 05:11:58 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:2c::])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4e3a6e3dff4sm9627020fac.2.2026.12.08.05.11.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:11:58 -0800 (PST)
Date: Tue, 8 Dec 2026 05:11:57 -0800
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: Chris Down <chris@chrisdown.name>
Cc: Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Andrew Morton <akpm@linux-foundation.org>, Tejun Heo <tj@kernel.org>, 
	Michal =?utf-8?Q?Koutn=C3=BD?= <mkoutny@suse.com>, Muchun Song <muchun.song@linux.dev>, 
	Harry Yoo <harry@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, cgroups@vger.kernel.org, linux-mm@kvack.org, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Vlastimil Babka <vbabka@kernel.org>, kernel-team@meta.com
Subject: Re: [PATCH 2/4] memcg: uncharge kmem folios with
 __memcg_kmem_uncharge_page()
Message-ID: <20261208125840.3155944-5-joshua.hahnjy@gmail.com>
References: <cover.1796670031.git.chris@chrisdown.name>
 <0e52b84e08a4691c9512e09cc0cede1b06484731.1796670031.git.chris@chrisdown.name>
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <0e52b84e08a4691c9512e09cc0cede1b06484731.1796670031.git.chris@chrisdown.name>

On Mon, Dec 07, 2026 at 11:05:08AM -0800, Chris Down wrote:
> A kmem page that is freed with put_page(), such as a pipe buffer, is
> uncharged by mem_cgroup_uncharge() in __folio_put().
> 
> uncharge_folio() has a branch of its own for such pages, and
> uncharge_batch() then uncharges the page counters directly from the
> current point to the root of the hierarchy, whereas other kmem pages are
> uncharged through the (much more efficient) per-CPU charge stock. By
> comparison in our case put_page() uncharges one folio at a time (so
> there's nothing to batch), and tasks in the same cgroup unhelpfully
> contend counters on each page being freed.
> 
> Let's improve this by handing kmem folios to
> __memcg_kmem_uncharge_page() instead, as free_pages_prepare() does.

Hi Chris,

I hope you are doing well, really cool series! I spent a lot of time in
the past few months looking at this path, and it never crossed my mind
that there were two ways to do the kmem uncharge. While I was reading
through the cover letter, I was thinking to myself "wouldn't this all
get batched with the gather struct anyways?" and then realized that they
would all just be batches of size 1 if going through the put_page()
path :p

I also took a look at the history to see why we even had nr_kmem in the
first place then. It seems like it comes from 5e8d35f849b1 ("mm:
memcontrol: teach uncharge_list to deal with kmem pages"), and at that
point page tables were batch-freed throgh release_pages() and could be
batch uncharged.

Page table freeing doesn't go thorugh release_pages() now, so I don't
think we're losing much here.

> A couple of things worth noting:
> 
> 1. These pages no longer count as cgroup v1 page events or call
>    memcg1_oom_recover() when they are uncharged. But that said, no other
>    kmem or slab uncharge does that anyway, so...

I guess this is user-visible, but I think the change is not so big and
seems to make it consistent with the other kmem / slab uncharges. IMHO
this is fine.

> 2. The root's counters are also no longer uncharged for a page whose
>    objcg was reparented to the root, which is how every other kmem
>    uncharge behaved previously anyway.

I left a comment on the Sashiko review, I think this is fine too.

> Here are numbers with gcc 16.2.1 on an i9-14900HX. In my tests I fill a
> pipe with write() and emptying it with read() in a four level deep
> cgroup (numbers in MiB/s):
> 
>                               before  after  root cgroup
>     64K pipe, 1 task            8800   9526        11011
>     1M pipe, 1 task             7052   7758         8527
>     64K pipe, 4 tasks           5999   9597
>     1M pipe, 4 tasks            4822   7426
> 
> Signed-off-by: Chris Down <chris@chrisdown.name>

Thanks for the patch!! Have a great day Chris, feel free to add:
Reviewed-by: Joshua Hahn <joshua.hahnjy@gmail.com>

> ---
>  mm/memcontrol.c | 26 +++++++++++---------------
>  1 file changed, 11 insertions(+), 15 deletions(-)
> 
> diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> index 3d040fea074a..b2bbc1c0fef8 100644
> --- a/mm/memcontrol.c
> +++ b/mm/memcontrol.c
> @@ -5529,7 +5529,6 @@ struct uncharge_gather {
>  	struct obj_cgroup *objcg;
>  	unsigned long nr_memory;
>  	unsigned long pgpgout;
> -	unsigned long nr_kmem;

So awesome
