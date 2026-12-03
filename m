Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796335935;
	b=v/3xy4+TpKxbkxSEjD5n8wKB2lcAfZHtPAM/yaJ1VsoEk7ogGC+Vb1G6eMTnEwCmBpDt
	 DBcZo4czRBCBzRQPQbUKQL9HT4u1wRRMudxUXqS7ROkLw8/AufNJMLfR4xojHnF63stEr
	 2VfaAc068wkaH762IhmPpm1CdBze0OZIlZue1J6JsJk5e2aNmNqmfTNtJDhHZNC2q3yLM
	 LcROxaX22net6tuKQ+70BJpJxKy6rD084viLRGNGLALpFsn5LYkaMH0cn8wSYVOXm51hb
	 6G2WDySLd7TZPDkQIZ8FYegzLTMvTVw5Y0B5hQAozFUziTjNZJXCZPzUaj52Lqat10w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796335935;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type:Content-Transfer-Encoding;
	bh=tE0RnUyb/QEHWUhppcgB8qSF6CfVZWL78gbU9PCoGI4=;
	b=j5DsCSEz7Ku9zAGV3FMnPiHKUEzYOmedg8FN4RYtCdRLlrSPxjtN+Ku6WLL9+8WRNgJV
	 vRJRakWfUbZqQ97XrxNZHNzfOcIi5WiVxYn6RKd3FYH9H/XnALeKSBhtv0A/fNsPRwNYA
	 KExkNKYL6hUR2rvfrwpl8L5hobvM0fUtu7RUl4QrbKNZcvehceMBUKOv+29FxufBaGhPJ
	 TYeAMzRsH15XyEd8Q2e2GBXuSDRJ9ocMXG8dhNHNXGQLDla2t678etEbLtOMREJ9SY2JJ
	 2Qki3dR71qOo9RGuAAmv884ewg5mI56hcUzf45XZJTPCrrBgI62JMjK4nfeJFo3axcw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eziCpm9+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.181
Received: from mail-lj1-f181.google.com (mail-lj1-f181.google.com [209.85.208.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F14C606A32C
	for <cgroups@vger.kernel.org>; Thu,  3 Dec 2026 22:12:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F14C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eziCpm9+
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3ae22dcfdc3so2198351fa.1
        for <cgroups@vger.kernel.org>; Thu, 03 Dec 2026 14:12:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796335934; cv=none;
        d=google.com; s=arc-20260327;
        b=btB7NnA/c34tFQQ8DySkbP6SbFgFhWiyRsYzAsslCq/IuPJZ5KvVcU9d2ESX2+tnCg
         loGlE2d/ARZI0kf7Pv9xlp+NSDrcL4eBrK428WjjMTsiD7nN3ZR+95v3sYu8uF8h1b8B
         xqi5MPRUGeYFYWYam/Yfeh3wSrDtYIuB733TQa8rdrUsq6NW9RdNNQW2SFrywQH8WuoC
         fojIOQ+4vV1mE5NDz45kLTK6V+4wwgEDOpc+VJxkh10o6gwZ+i6o/kWaZXnZgr67VMcZ
         MokIvs3X91mMWnv0JU7fny18AM4UoOvD2cB5EO7V7whq2gCggrB7AQITafDg+96HZUvW
         PAKA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tE0RnUyb/QEHWUhppcgB8qSF6CfVZWL78gbU9PCoGI4=;
        fh=89+++ipqbTts2/FwSQwRP8+jRj3jJCz/MeXFg8mZfwQ=;
        b=lt25k4pYPahCluyI3/41gg5ARuBAbpAZuzze/yrAO2QIQ0FAfc91OyowoKWbRDLa5C
         kGOaQsv2uXFn9rYVILn693zvmYuPjtPxkVf5DUCT1qh66EgBw2h6idzfr9tbgSRlgrbw
         r2Y/lwrNS8ZYwfneG3+hfgW0tFhP32zyMXQAXG0CXM3+ext30U3lSYW0R3pbtjy/Izbk
         1wW2JUM6JJYCkDCf9hapk/odEz3wHK5wEd6bgPa+Rh/M5xMlnCCWIhcm9qFl1a6hzINW
         52xsPAoP5krCZ0l1SZQ1iC7a5CZbfVPukshGcFoKVBcP5rtv93wKCuYx/jeFL3KzaFgA
         rE2w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796335934; x=1796940734; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:in-reply-to:references:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tE0RnUyb/QEHWUhppcgB8qSF6CfVZWL78gbU9PCoGI4=;
        b=eziCpm9+C5SSh6mDbwTEWRgP/A1uFwpjJVtT35EmYLiWQ5/nBSBoeToDqt3rRpUpAe
         irFCPiPQUEylJIU1DMexbrWybsmzGWvsgRgZNAJQNueyum8rq06vfKUo7V2xITLzI+xL
         7/sAwdVeQqKR9t2/wp0JYX/bkL8WuLtjYVfN4xka6bdvRLnBVMNXcsIPPV3fklq1ZXzB
         reYyyHWmtyHslcehMPcHhXNxMEglyr7fXzzWk/9lEgc8rLsboMUmJgWFM9BArDSSaktB
         LJK7GEWvIGuQUfCMlytdZp6KDIGQksC7JlhghJuCt6YD8Krbh1NfAgccooQdKj2EhE7O
         wsOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796335934; x=1796940734;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tE0RnUyb/QEHWUhppcgB8qSF6CfVZWL78gbU9PCoGI4=;
        b=DT5Eu3ZpYpOJwN/NOgponvRHmE55LE3THp1cD2IDCFbXKjof3VUvue68I87CFBAdUH
         2yiw8b6yUIoiIcp/Knp9RtVqY6JBIm1duyMa3mFr8vGUzt/eOX97ATCh3fJ7BTiWhR7o
         YdQzyV1N/ApJckkN0MSUJ5DAeSTlfWmNbhB4hO7KBJajr/ISYMce3fXH0e+U9gDQOhky
         ZCYi1/qgWzWNMtUroWsOhLNeDY5mlr/9HWd60OcoY2TeskAMNs22K5ZPKF+WXdDgSSTh
         kPRsmho2EsiEoESpjM1fAOyOG+Ss6G2GiUkQKdGMbB+uJ3wXVjmUNBMXrs2rCP81nc6r
         3QFA==
X-Forwarded-Encrypted: i=1; AL+hErFYxn+SlfM4va3fIhzQAhGiEHanJE+Hsn4CPpVUwfQfy4ynNG8CRWRi3hVzeKQc6WApBoPDsiwI@vger.kernel.org
X-Gm-Message-State: APuU4Z87Rb9yIRaPZQyrBC25u+sYiYE0qozKt8g6QezBy1wmuD7VE2br
	3nBLowxBhIG9hAuWUB52pC19KBJUFKROyjhjkjdKZGNvB6zlMx4Dao3sByuEG0yFg0QNnDNwJlu
	+pR6z0c0WIJ4F3H0E7K/J2JezPcwGs4E=
X-Gm-Gg: AZFdTZcXS3Bofql1jIUyJxsQyFuHD0j4Z5g9dhqPk7xiqxMcGcZSamQqgPffmcdn0ND
	ujTn6ZW/JwlUrzmQJyvjILXWYyFb6QjIBtO4GJt7DdxTYNOSLVuz12pSrpO6mYukC71mw6M2GHh
	pbMiHoBW8e2zj28WIPaE/ZJsnP+QXJYK7vNCTNGp54D+TR6Y6ngVipjCcdDBWeqx/WUvivRNjBe
	Mj7W0bLGdvgp2mvtH1xQtPvCPw13gUqDVXmBIGtK1aU7JBmFHbd9OlsjcPKl65mkJHQD0MPBaEj
	Xt1qZ3qGA2rhH5ePjIR3fZG3UGVxK8RTBi0BUZGUcY/9mCwcP45eYGDpYXWZhg9YG4FwgpAUYHe
	1pl3SuKq5hBlNhx6x9su3LWan8vKcXk+Rmtut+zqZiQwuikiH46EKRwXDaIv796Sumt2zrzdP9z
	mPf+4fY+YAeZ31VQbTxVMMBT7NIWRIEMxTJw1lqcAfTxnCvH7YCcCl
X-Received: by 2002:a05:651c:1b97:b0:3ac:e24f:aa11 with SMTP id
 38308e7fff4ca-3b0043bd7bemr512961fa.7.1796335933411; Thu, 03 Dec 2026
 14:12:13 -0800 (PST)
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAKEwX=NXSwSiuY65EV5nqFocMLd6-afsiJfgy_ahB2v_MDmcng@mail.gmail.com>
 <CAKEwX=O2McF-gyqJT2a8R5q79+QABCPjULrcjC2CC0v8TnXxJw@mail.gmail.com>
In-Reply-To: <CAKEwX=O2McF-gyqJT2a8R5q79+QABCPjULrcjC2CC0v8TnXxJw@mail.gmail.com>
From: Nhat Pham <nphamcs@gmail.com>
Date: Thu, 3 Dec 2026 15:12:00 -0700
X-Gm-Features: Aa3M54rA7buOoyOSs-DLcdVneYkzDYdzlsc2s2aVWKimHxbMbByAQ1MPXluKu0Q
Message-ID: <CAKEwX=Phs=ymb2pEyTfKUUZWPaS-nH59ba1CDm7Hsxf+cHPXww@mail.gmail.com>
Subject: Re: Virtual Swap Sync
To: "David Hildenbrand (Arm)" <david@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, Chris Li <chrisl@kernel.org>, 
	Baoquan He <baoquan.he@linux.dev>, Kairui Song <ryncsn@gmail.com>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, Barry Song <baohua@kernel.org>, 
	YoungJun Park <youngjun.park@lge.com>, Chengming Zhou <chengming.zhou@linux.dev>, 
	"Lorenzo Stoakes (Oracle)" <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	"Vlastimil Babka (SUSE)" <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	=?UTF-8?Q?Suren_Baghdasaryan=EF=BF=BC?= <surenb@google.com>, 
	Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Gregory Price <gourry@gourry.net>, 
	Wenchao Hao <haowenchao22@gmail.com>, Jonathan Corbet <corbet@lwn.net>, Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Tejun Heo <tj@kernel.org>, 
	=?UTF-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, Kunwu Chan <kunwu.chan@linux.dev>, 
	Meta kernel team <kernel-team@meta.com>, Linux Memory Management List <linux-mm@kvack.org>, 
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, 
	"open list:CONTROL GROUP - MEMORY RESOURCE CONTROLLER (MEMCG)" <cgroups@vger.kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Rik van Riel <riel@surriel.com>, Wei Xu <weixugc@google.com>, 
	Yosry Ahmed <yosry@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 22, 2026 at 8:31=E2=80=AFAM Nhat Pham <nphamcs@gmail.com> wrote=
:
>
> On Thu, Nov 5, 2026 at 2:06=E2=80=AFPM Nhat Pham <nphamcs@gmail.com> wrot=
e:
> >
> > Hi folks,
> >
>
> Hi folks - thanks everyone for attending. :)
>
> I summarized the points we discussed below - please let me know if I
> missed anything or misunderstood a point.
>
> * Control interface: Google is interested in a knob to cease zswapping
> (which already exists and will still work in vswap world). Kairui has
> a use case for remapping all swapped-out pages.
>
> Vswap currently bypassed when zswap is off; per-cgroup selection could
> be added as concrete use case arises (for e.g migration/compaction).
>
> David objected that a virtual swap abstraction should not carry a
> swapoff interface per se. Folks also asked whether making vswap a
> mandatory layer would make the implementation cleaner (Nhat will
> explore this direction and follow up on this).

As promised, I gave this a shot: I took my vswap patch series, and
build on top of it a couple more patches to make vswap mandatory and
rip out all the shared path. It massively cut down on the amount of
vswap checks (the only ones remained are allocator path, for the most
part), and has a -500 delta LoC overall"

https://lore.kernel.org/all/20261203220010.1302207-1-nphamcs@gmail.com/

I then run 4 benchmarks x 4 different kinds of swap backend (zswap,
zswap shrinker, SSD swap, zram). Numbers are in the cover letter.
