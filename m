Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796912554;
	b=PwWY0DyMIyVgjJ6PxQpQ20Sy4KZnvewNweZF56gsUfW9TD8S3q257siynuqaSDkaV0/S
	 8UF13C3u9aDISqSwQh6KTd/dEhzsucjOXE9USo5I2k2pFrOu1AEuuCeVHqTsuXxEcerLX
	 uuyZJyHfm+9+V0Hc469pPreDlfospT7xAive7+Tz+CWMntXu+vC7fw47FfvJobpKjkJu0
	 hmVeTacCBhNHm1bl3NLqTf2zo83DVb3zOf+fIr85StIuBx4A6qUs/QHyi+Qdx1xrPjnBz
	 HWMfI7aIQrdGV9JImtXBLIVef7NiJwX5edEqMXgFXFPuPuPpLS46NxkTX2t1othr5BQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912554;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=5bta2uNcoH1qS0Q7T1pI8otFcNlvkIx1CCV5Qvl/Ugc=;
	b=1XCVKnUAmnbLsE25B0VNfJyUQpajzkdwAWpnkzyTzdFE5LRfKqqN1f9jZ9KVl8WhS+Z5
	 4e9kXxXJq9Rey+czdUMjL+ImZBzlheJ3K8rl42V+bmiytROQxHVfPhi6B9mMlWn3ktcQb
	 YAVULD6GjBfs6GDIjnQcFUnnin/E3DebCOF/BKe0h93IuokRksmIyoIKlDVtDlvIPZBRF
	 8ITeeQ2eCR5moggp7VTNRZXH1Y/zCkI10rs4rcoP+Np4NzwMbIhttkM8ioHmgxcshKptj
	 2pU5m9XrXNZFoY+zHHq0ayUXEU34txD7QunzochqZ7aSV3U0/O+R+VjjtpCqCAG5UCA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J3FlfLZx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 484C2606A31A
	for <cgroups@vger.kernel.org>; Thu, 10 Dec 2026 14:22:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 484C2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J3FlfLZx
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a9be758734so1808067f8f.1
        for <cgroups@vger.kernel.org>; Thu, 10 Dec 2026 06:22:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796912553; cv=none;
        d=google.com; s=arc-20260327;
        b=sdzrcJZF6NZKHYcRW+jdpb/henTayFRAHQI6MKRHPlZRWlbhluGV5r3fCWX/gmjvp4
         olyOXw8eEU4Aox5TI+PuLNDkI8xzCapUbI8wgXOg7WuHCYqFyaXT87yhKK5rPvPBGYqL
         cD/2QM+yg6vN5BZRw9v+NWF1nv6mDpnUO8sMPd+rYq/7sJF4r441VsHUoWCP8clQeiPl
         hw3f7bLwBDXDwZDKs+aa9G1ABb4FHwgyZCVnF7GyUa3Q1p/0Poxb5Vtcsy4lePDLk9EM
         TBcfdVpjh0jvgreGCkAW+GrE6MXEyno2LPNeIJOkhXi38eF1jYqHgk/59gJtl3fTyEhN
         fKWw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5bta2uNcoH1qS0Q7T1pI8otFcNlvkIx1CCV5Qvl/Ugc=;
        fh=oqYzRYHeqSWFTnwE8P7lcNFlkhnj/xQOmGTiepbFwTA=;
        b=BkcXvKrpcA7YlG8zVRMSORU14N8j5MdZmx+O9MuW1GzxTwiCKWpcoCWbJNqM5g9/+X
         lo8iKnXVygF1zw9wlrT+/i7e/iVFQ+4V3f8L+UPBEtId6GC5BAdIMeuQTnQogAgsCxFf
         5LnHxEUOeXaTLPLdnyTzbr7LFfezJPBZwunOi+gFVgqy9EackFA84TCD+8ZoonoiQxsc
         RAT5EPR7eVrXnAoiMUDBtk7/5dXBZbC5Fda6wKqo00K6m6UER01lT7srY/f1Th8KpuN5
         fEWx7h2n9BGotYLtXcGfx2Opbs2Kq27F0Z9uw1eLebnuTbz7EJbiEYcqtXVKhHe8VIU5
         H6Yg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796912553; x=1797517353; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5bta2uNcoH1qS0Q7T1pI8otFcNlvkIx1CCV5Qvl/Ugc=;
        b=J3FlfLZxLxNIJefWKWvldLfmnHdBX8/0xooj1pnAFkyHnzDC6Cj2vO1AvQIS8c6k2Q
         UyiIqb/Xk8DA4TSvNIuLphS8fyK58pDtvW4f1B4rIItMc90kc4gWsq0xYKC80wlwXD9G
         QlxbsWEffFpAM0JWL76k03oBCkCJ6i4inJjE7scVDw7fBhw0B0mFbjkmkznuybRgrFLS
         dFgyK9vny4k73pY+6G9z7Lor2nBQpZ8HycYwmbW62cxI1PKfwdH+oSgUroMZrqRlbj9z
         9LacpOd8jBaX+yRq/gm3ve+egbOTvtrZtndy5OYzqUGNZpT8SSUveCND7H4GyW9IHjzF
         rgRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912553; x=1797517353;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5bta2uNcoH1qS0Q7T1pI8otFcNlvkIx1CCV5Qvl/Ugc=;
        b=Z9+lsbh7Z8b0wAzK/0vsmuKHwDsU05aG06M8vV0NGcXFqzB/A2O+InHXV6ZXNe91hH
         FRuvLG3AIddcg2LSgiaXSb4kz8+AMu487TTPrZsyBkc/S9P97AhDaXKEjsBQB7rGWaUG
         tu+oXx0n+tp18rNKBg3MD+Cb85zGhWYWcY9pxhI4ZS4mCaZI/TMnXthlxQZe0AOXWlbW
         gaRjT4RmQl12KQeIeL0yvmpASFi9691vb4y6zJraYnUXwHigqFph3xiZ2nb+Us7KY1uv
         zZV16wsE3IWUelS9DR1dcl3D2F3oIoTiGCYfsZSzNJps9cwOC63UvXHS2lIaXUiuP6z0
         oqGw==
X-Forwarded-Encrypted: i=1; AL+hErEMwkQfqgv0hBZNqXpAbfRlKF5COTe28gVLdBJMCppJ1sz1lMwAGX4Ymtnd/cIFYxeioVm87+u0@vger.kernel.org
X-Gm-Message-State: AB4q+uGVYOqQjBm4mKN4PKPUOYCEJ58gBr3iWe4qnw9I2OXJWR2bUGLQ
	JE31ADKV+fjuAhv978ykk4K+aOezIhdwLvhxdgd85eVxcQzrQgtiADosqt530SfX5hMclDAKyIA
	AZWLXwLNNPgUpnwMVMElizUtxltJxtVo=
X-Gm-Gg: AZFdTZeZDGkjiC5wcZx5TBOaujLT0QDavicIdLJ1aIY0D4lM4dH1fuGTIcdh3cP6jj9
	NeT2Sj/cPxqbdjSLqJn4d9pII8B8N+AAVn5h/yNxhiN+i722NOpdptQCHz4YC7ZkYLnrmwj1Ovg
	/NldoQQ3Lyd02I1TQXrNqDjCjqZhQgnmeejm3e2mGPgxEfZ20kFZGhU9YON+VvkjxoqQMqWGS2J
	ogK9q9OJ1ls7gn87SXjkYuwbSbkdHPuEqSgC3dhElaaEyxykEn3bGwULT1BOt45PawUfGNi6RTz
	iiR3iD5BF2ak5o2lUN4t4azZhVoY4grzVGCYv4ElWNARYmOTdMv2pgV+e1vgJxgg/k4m8aF+U0z
	Iygh/aGRmSgh+8MHV0aSN5R1t8Uwhw6PgQQ1FxTdUad3FNsHnqVr0nFAH6aE7MMydW7S1QgFSRX
	C3AtTR688QyKtbLrmNKWW/Ewm87Iub4MCPHB4dlfSLMWL54WzMvR24
X-Received: by 2002:a05:6000:29d0:b0:4d1:5412:fc56 with SMTP id
 ffacd0b85a97d-4e0453c7313mr7921509f8f.12.1796912552421; Thu, 10 Dec 2026
 06:22:32 -0800 (PST)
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
 <CAMgjq7AAQT25Xmdua_+HjgwsAOJifaZj4PmhMBeeRmqPF+ODtw@mail.gmail.com>
 <CACePvbUZ=FqqMaomj7LK-7SMtPQDTw7hVJg_prtcBi3X+QfK8A@mail.gmail.com>
 <CACePvbUtbMyqvVtTa4AdyiTqHfSUekv1FzHOAKPaEDh6v-B4Lw@mail.gmail.com>
 <CAKEwX=MK-YxFNhmTB2j=LtKq+DLyPiMpPvAjTD2YBAAnYsaw3w@mail.gmail.com> <axqHN68Kjq-KuSau@fedora>
In-Reply-To: <axqHN68Kjq-KuSau@fedora>
From: Nhat Pham <nphamcs@gmail.com>
Date: Thu, 10 Dec 2026 21:22:20 +0700
X-Gm-Features: Aa3M54rUscZ76rAHHBImIyuA45Rx9w7vDB2ZUMWV5isdQJFQpY0eEUnQX1vwy48
Message-ID: <CAKEwX=Mbx-cqvJjbDmFG9ZRUEfJ5NtfF2_FxxmRhUbK20K0uzQ@mail.gmail.com>
Subject: Re: Virtual Swap Sync
To: Baoquan He <baoquan.he@linux.dev>
Cc: Chris Li <chrisl@kernel.org>, Kairui Song <ryncsn@gmail.com>, Luka Bai <lukafocus@icloud.com>, 
	"David Hildenbrand (Arm)" <david@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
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

On Thu, Dec 10, 2026 at 6:04=E2=80=AFPM Baoquan He <baoquan.he@linux.dev> w=
rote:
>
> Hi Nhat,
>
> On 12/04/26 at 11:58am, Nhat Pham wrote:
> > On Wed, Dec 2, 2026 at 5:47=E2=80=AFPM Chris Li <chrisl@kernel.org> wro=
te:
> > >
> > >
> > > First of all, I want to apologize for the spamming created by the
> > > repeated event invite. Bad idea. Never again.
> > >
> > > For tomorrow's discussion agenda:
> > >
> > > Chris & Kairui: SEE principle:
> > > 1) Simple: Keep things as simple as possible
> > > 2) Enablement: Enable and serve more real-world use cases.
> > > 3) Efficient: If everything else is equal, faster execution and lower
> > > memory usage are better.
> >
> > Hi folks, thanks for showing up yesterday, and thanks Chris for hosting=
.
> >
> > Regarding our resolution yesterday to come up with a list of core
> > usecases and feature - I'll reach out to Baoquan to see if we can
> > build a consensus on the core set of features first, or at least the
> > non-controversial ones :)
>
>
> I am glad you say so and agree to collaborate. I am waiting for your
> message on the proposal this week, hope you didn't go off on vacation
> for Christmas.

Not yet - I'm indeed travelling right now, but I'm still working :)
Just a change of environment (and time zone).

I prepared some generic list of features to send over to you. I was
polishing it still, but for the past week or so I had a deluge of
incoming patches to review (with LLM, everyday is a chance to look at
new issues :)) I decided to spend a bit of time to clear my review
backlog before it got overflow and things fell off my (mental) plate,
or at least triage these issues by priority. Vacation season is coming
so getting reviews on urgent stuff will be trickier...

There are still 1-2 more patch series I need to take a look at, but
I'll send you something soon-ish, definitely before vacation.

>
> (TL,DR)
>
> While waiting, I spent half day to adjust the xswap interface as vswap,
> retesting the whole series. Because you said that's very important to you=
.
> As I's said always, adjusting interface is quite easy, now xswap is
> created at boot and kept always, and it's 8PB big.

Thanks!

(Btw, I'm not sure if you saw my earlier messages, but I think we need
to cap it at 8TB until we fixed swap memcg refcnt - seems like Kairui
is working on it).

>
> As David suggested, we two will work together, so I reset some patches
> credit to you as author including foundation (phase I), writeback (phase =
II).
> I believe nobody knows xswap/vswap better than we do currently. Any issue
> reported to you or me later via patch contact, we can take care of it. By
> the way, I set all charging patches author to you, and I own zswap removi=
ng
> xarray part (phase IV), you can also take phase IV over since you are
> zswap maintainer, I believe you can handle it better.

Thanks for crediting me. I took back what I said earlier - this was
very gracious.

>
> About size tuning interface, I own it now, we can discuss later. For

Acked. We can always add this one later tbh.

> turning xswap/vswap on/off, I still suggest adding one knob for now.
> Because it's new feature and not so stable, porting it to distros or
> production environment may risk. With a knob to turn it off when serious
> issue emerged and change to take the normal swap device, that will be
> more helpful. And back porting it to my company's distros is my plan.
> But w/o a knob, either I have to stop until one year or two years later
> xswap/vswap become stable enough, or I need add distros ONLY patches to
> add the knob.

Ymmm.

Let me think about this a bit more. I started with a runtime knob too,
then switched to boottime. But Gregory said something got me thinking:
adding a knob means we have to think about the default value: when we
can default this, when/if we can deprecate that knob, how should we
communicate it with users, distros, etc.

>
> In last meeting, you asked me in what condition you can win. In fact, wha=
t
> I want to say is that I've never thought of a total win. Community collab=
oration

I think you misheard something or misunderstood something that I said :)

What I asked you in that meeting was what condition can VM_SPARSE
array win over xarray. That's not a trap question btw - I was
genuinely curious about the technical nuance here.

> isn't a zero-sum game, where someone wins everything or loses everything.
> It can be a double win. The approach I've always offered is win-win: I pr=
ovide
> the foundation which is the phase I, and you do the writeback afterward, =
phase II
> and III. As for removing xarray from zswap, we can discuss who does it. R=
ight
> now what I have in mind is that we can work on each stage together. The
> foundation can be changed to your interface, name can be discussed. I am
> totally open minded. I never want you to lose, whenever you contact me to
> talk about collaboration, this is my plan. I don't want to own this
> alone, we can work together to make it, it belongs to community. There
> are a lot of tasks in front of us, swap tier, swap ops adding, etc, etc.

Sure, thanks for the olive branch! Let's see if we can come up with somethi=
ng...

>
> Please feel free to send me message privately or publicly, I will be on
> standby. If you agree with my proposal, we can start now. You choose to
> take over which stage of patches to post. I have no other plan in kernel
> for now, if you do go off on vacation, please let me know.
>
> Below is the patch list you and me own just for your and your team's
> reference, the v9 code can be found at below. As you can see, except of
> three VM_SPARSE related patches, I leave some trivial patches and phase
> IV to myself.

I'll take a look at this first! Thanks for sending me this Baoquan.
