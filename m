Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796258872;
	b=IURhY4dS6sJcVSSCDZ6UDvcGw9f3iSZCNCp21HVfvh+A1UShp9Xx0ntoSCiKx1pQX9dW
	 qf13AFEscb/MwCijrl+XBnOjKzkNxVuC294v3wfVBBKpKfPBuy4EzLZwZ3xbj1F273491
	 Ss95C5MMldc22hqCYT0z6tCCdkglcvy2uSgePNuW4htKIx9VFytN/syQ6HxgLNSgqBwNf
	 fmEfkm/KrKdNzRizZx9UKtQyec28f6gveSoDNfbRt76GM70BRxqwA3mHXdeSHmqz4LQdm
	 wJcQX3wJwGh9ZHg8BflWVNuVn3BSNhIwVq4emZ0Cqwc2hHxu9GCgsiizxyTzEvpnO6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796258872;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9F0Sq1/XYfmu4cC4/+gUMQoDxsR8o/OquWeTwFxeYoE=;
	b=lnPqkrYn7IDlf9NZWDjX7txp3aAlqy86YkmxbeYIyAfw5J8Q1IgbGd8eM7mXsuUHmAeN
	 gu4gq41z6sbvCxORD1hc98B84tDWqFFkoxApniUFcIz3K5wjXOXdr5G6ChkViVg2kYHbC
	 fmLgpIDCL1I35QnE03/Ep+tThb0TZK+KMbyESNmVlyo+yaVR4okyd7OZPyCkaXzu3nBVN
	 f++JAqwIlVmCfkrbjQ+tlYs6fyKAFjxwEHyZkPzjP5MkKCO+dOYeufuW4QU20RicsEQvT
	 tb5QI9Kyo5QMtUsf8bdG97mDeQ7PpGQ0HC4P8fmZZxhb2pD/aL/5JL5ooBiCCIOdhLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nmOmd9Ql;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5037606A32D
	for <cgroups@vger.kernel.org>; Thu,  3 Dec 2026 00:47:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nmOmd9Ql
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BFF171F00898
	for <cgroups@vger.kernel.org>; Thu,  3 Dec 2026 00:47:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796258871;
	bh=9F0Sq1/XYfmu4cC4/+gUMQoDxsR8o/OquWeTwFxeYoE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=nmOmd9Ql0GhFuakRiwW/A/95Is8RwMUOasRPWtnP/eBmQupUgbcnJn6q6zPPTsK2o
	 iGJFrPXnSgNCn83e/TwPnXTHM1ZcDwAVHyr+E1Q46U8dvlIykgHZVKRxg0LDQOw2PP
	 3e2Fjje+57/Jed72IkJF8lg2+8ffhkwng6GvMcRqBAyaE3o2sE0aN24efrPSNs+bWX
	 MbLu9HoTC7SvdNz5ZB7xGEwFpU6w7AsxMlAcKyJ3GM7NOM63xdSJeGldzSbR4apPLV
	 C2xs/ymY+y/lJan2eek/oN31OlbGjSHJox7/595KZsVdBGe6STx33Zs4FqjsP9hQig
	 kePphrzaqPmMA==
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c4d28f75d62so2349552066b.0
        for <cgroups@vger.kernel.org>; Wed, 02 Dec 2026 16:47:51 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE3Xmer3Zi+8fjCYgQ87xcv244e+WRAxNoVm/SH8qQFErVZmiNkLHqktuI3uXzUlOh5DWnBo0mZ@vger.kernel.org
X-Gm-Message-State: APuU4Z914DDuGEh1mSCOXbLlgQb0a7DfjNVZOlUb+T84vXb4pgIxPxaE
	f4RamZkC0YRFzpYC/wGy6bTBR73+Ncg11VZU0rXV0FnHAVljHc7oay4GbVp7uLS6tyjjmBD2ASI
	ZLlKMmTvCA3eXMVis14Rtcgm+du1xzPxM9ZRewcft+w==
X-Received: by 2002:a17:907:1b09:b0:c51:e1d8:5748 with SMTP id
 a640c23a62f3a-c51e1d858b0mr1597251366b.3.1796258869991; Wed, 02 Dec 2026
 16:47:49 -0800 (PST)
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
 <awfLp4H_pyefSM5v@fedora> <CAKEwX=O2d4KKzvmReuv3x4TPX+NGSN4WUmuWY-OtANse+=sNVg@mail.gmail.com>
 <CAMgjq7AAQT25Xmdua_+HjgwsAOJifaZj4PmhMBeeRmqPF+ODtw@mail.gmail.com> <CACePvbUZ=FqqMaomj7LK-7SMtPQDTw7hVJg_prtcBi3X+QfK8A@mail.gmail.com>
In-Reply-To: <CACePvbUZ=FqqMaomj7LK-7SMtPQDTw7hVJg_prtcBi3X+QfK8A@mail.gmail.com>
From: Chris Li <chrisl@kernel.org>
Date: Wed, 2 Dec 2026 16:47:37 -0800
X-Gmail-Original-Message-ID: <CACePvbUtbMyqvVtTa4AdyiTqHfSUekv1FzHOAKPaEDh6v-B4Lw@mail.gmail.com>
X-Gm-Features: Aa3M54rR03bTedOCcLj0Q5FAw2hqERLY3HTuFMwvpGFe_ACXt9_yc1FktOVN76s
Message-ID: <CACePvbUtbMyqvVtTa4AdyiTqHfSUekv1FzHOAKPaEDh6v-B4Lw@mail.gmail.com>
Subject: Re: Virtual Swap Sync
To: Kairui Song <ryncsn@gmail.com>
Cc: Nhat Pham <nphamcs@gmail.com>, Luka Bai <lukafocus@icloud.com>, 
	Baoquan He <baoquan.he@linux.dev>, "David Hildenbrand (Arm)" <david@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, Barry Song <baohua@kernel.org>, 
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

On Sun, Nov 29, 2026 at 2:12=E2=80=AFPM Chris Li <chrisl@kernel.org> wrote:
>
> On Sun, Nov 29, 2026 at 9:25=E2=80=AFAM Kairui Song <ryncsn@gmail.com> wr=
ote:
> >
> > On Fri, Nov 27, 2026 at 1:30=E2=80=AFAM Nhat Pham <nphamcs@gmail.com> w=
rote:
> > > Hmm maybe I missed that notifications? Apologies if that's the case -
> > > I do remember letting you in but I wasn't sure at which time. But you
> > > were eventually in right? I remember you commenting on some
> > > overcommiting stuff.
>
> He was admitted to the meeting late, and the same thing happened with
> his rejoining attempt from the waiting room.
>
> > TBH It's unfortunate that Baoquan missed about half of the meeting :(
> > , a lot of shared context was lost there. We can have another sync to
> > get everyone back on the same page.
>
> I took the liberty of sending an invite for this coming Thursday
> Pacific time. Let's put some discussion there. I would also like to
> discuss some other swap-related topics there as well. Sorry for the
> repeated event spam. I will set an end date properly next time.

First of all, I want to apologize for the spamming created by the
repeated event invite. Bad idea. Never again.

For tomorrow's discussion agenda:

Chris & Kairui: SEE principle:
1) Simple: Keep things as simple as possible
2) Enablement: Enable and serve more real-world use cases.
3) Efficient: If everything else is equal, faster execution and lower
memory usage are better.

Baoquan: Brief update on XSwap Series

Nhat: VSwap alignment items. (Please fill in the meeting notes, you
have edit access).

Other swap related topics are welcome; please let me know.

If anyone else is interested in joining the Swap Meet meeting, please
let me know off the list. The invite works best with a Google account,
as that enables sharing meeting notes.

Chris
