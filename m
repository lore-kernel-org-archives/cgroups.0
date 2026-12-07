Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796668626;
	b=BtocBSQ/ryh+6muTB3840yosQBAfYTlY0dEI43EPtvQHPW0TsXr5OtWr31Q1Cm5/g86O
	 LHm+aeTnugSZXYt0wYO7DkJBqktkT4Zki8Rqm+ialpTu0miRP6k4fmC5quDasv3FPwFKh
	 ETT9BK3b1TAdePV+UNNNDKzm2Za14OQtv5+4/GKDAUWpqXG38KgPh0UNlKXT3uoFpKiCP
	 7+TiKjW43Vj9NJNrFPr+HK1Gly4vW6C9+TcUKIiRrQysg1bZckLin/aIdrJsg4c6sWkEB
	 RfFk7P2gXhliUtNwvEALBMIig13rUQOpJncfpn5sWVoxXHyFCP9ZRQW0liHk1j94txQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668626;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=GiSy/vZExnZnluY5WZOAZn23bEulpPdVpjV2K8jYqPY=;
	b=0SHQSHR63nKNhHauEwuysVh9bTI0HgGxawMdi7ulGhm6ftKGzE4iGyJyg5u76QoG1e4O
	 +YQc7Q1v5z9zkmqcg1HIS6IOA1ln+Zn+EJKclWoAAR4DXVhP53bbGOiAVvhXDX9lUNT4F
	 RZ0sdry0YfojGv6uazXsqaIM41qMypK4gHfwtxwfag+icv38NmN7z7+G7KbwcvTSLtRU1
	 YaLSR0ViZs6nYDGhHgKbsXXYh7OiNSEC2ddk3Kl7KL80Yy4+XiPUgTcer2xKdoOCaoJRm
	 Xm50CHGEZh0TIUC2mVR2P8RarM3vi2u0dKn1RveEODF9PrSLbc4ig4CPU2HSExx7U0w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="p7/GXqPZ";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E747606A330
	for <cgroups@vger.kernel.org>; Mon,  7 Dec 2026 18:37:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E747606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=p7/GXqPZ
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so3080068f8f.0
        for <cgroups@vger.kernel.org>; Mon, 07 Dec 2026 10:37:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796668625; cv=none;
        d=google.com; s=arc-20260327;
        b=SDV/3Rh6Vtdbyv7yArXjSsAmq/jsdnzNuAb5hyagS/4nEN4W/3Ar6nYOyvTczCyLNg
         t669RilPZ+w3ySvM2WsPpEujxfraWCkJWjqL4eKQfUuhi/rTnzMCewhibpqdHtXdV323
         /625Yqvc4f/7apwVZ3cN+Fsrv7cXMMKFUZnDC3Ghmo8IjnXJ+83CphwNW9nDpUOMQ076
         ZU7tdEz0S9efBg452EVdj0G0Ot9kZw2SYKrF9/jUTBFAz92HhDbLTvn9YZPZy6If907z
         Fa8Ar35lBXQcvzWmu94xnybjrJQ5l9GZc4DEnPwn7bjvfu4MLYo4YKDVpvXF8/BCH85L
         DRFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=GiSy/vZExnZnluY5WZOAZn23bEulpPdVpjV2K8jYqPY=;
        fh=/+nNw0onuYq/0IZNKhZ0Vpym9xsFRf0CwVvKSuAdTU4=;
        b=gVMa5PQrkQwxYeoqVLlOUR+DcpjnD1pPNDn0f8Wx4FBl5GUXcWkCfXS3I7ZHv/4teU
         febcHwyXcqLCWV/UPgIpessrdjmudY4yBKdzq2mXQYzvvXhZcREUvbVVo29s0MVDnOm5
         sRIPxjAcU8Z8JYV9+N+m5le9wOm+F7XzrF7iNgar7wcqbTvr6YUShf1izxrWuewK3T8E
         yHfifPRC0FA+75IyEoh+BtfwA1IWnzFplKnxCEZi6b6i7ha7LbB/IEzEgBDg90eXLi6z
         fIigu88SRrktHEC+AB5wZn4GjbtpbqOcjp/J1Bq6FUHm/8MpZYrX4tEWk4+UVqGgQx06
         ENZw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796668625; x=1797273425; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GiSy/vZExnZnluY5WZOAZn23bEulpPdVpjV2K8jYqPY=;
        b=p7/GXqPZdIvvle41gmRUVuIXTAN/TwWrRfVVqpYLLPIIqQxjhemqbLCO8GyqVKCeDY
         ieoa6BD1FjIjDInzwhvZnzSyef94e3ZsSu6vu8ni3Ff18cLqUPe2rd4Lb59cCtNcUPXr
         EfgHBwEMMMM5+KZoedxf0AwQ/YnT6NPKZ1vqgKTabMgMJjmP8ekcwepD2bQ7xDWV5q57
         6Ew6YXYtvXQJG0imo7pD2eXQ1oETTGgaB99qztFA/Hf4yFYwbdKry2Eh7ERu0zslgPVs
         7km0nU3/yE6jwyEmc1dPPVdjWObdEaGeOCWzMzc/Y8lwZodFuzgYO42zbUWTWNKKTDH4
         uSnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796668625; x=1797273425;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GiSy/vZExnZnluY5WZOAZn23bEulpPdVpjV2K8jYqPY=;
        b=bDaobBCACGe/N28HX3+vqYLPVzlgild5s1KplQRqaycSf8Ml2sZ3H4iWmD2CJTWlz8
         zNRM3d49NRZg3UnXdXhKmmsKDrb3U/NY5f5I9rfYbPZJKGKw+Cjpiu+UPx4cP/+vTKbw
         O3Nj7F9pLiD0dxStmpjJI6FJgI1oL/7qM7Xod4T5yxiFdYVk3Y24nfjrJYjcOEqd8p0s
         aNc3yrwwrfuXh0HstMabPHETTlm1Bht8HGR4gnRYDWeKWf0z8EV1tYARFRDOeMQd2Oe1
         QuZCNcExhQYSzR9tF9zh24wUm0OHD2uJ7dr68pjpddZW35Jfa4UqD1aypPvee/oraJj8
         tDwQ==
X-Forwarded-Encrypted: i=1; AL+hErHE3RDC6Y8bUYra5au+rkgzt3AOe7NBgT+NWOLeiMgPhWvJTPS85Ltxhoq/usjq1AhzbyJ3hiSP@vger.kernel.org
X-Gm-Message-State: AB4q+uG2hYCa9oIIB4jZnDQnROyDPBxhh/3uIJ6yNhVk9xj19xzTB1R3
	h6iPFKCbfVC0j68JfuHo9xzpzkWIjcGCNfcTnXTt3nRg4zH9DiA0chqbTBZbXDnlMHkvby4dGVs
	oA/E0P7BSA8/d2JuHMTDW7EFtj2K5hczioUFmW0bx
X-Gm-Gg: AZFdTZfneDVY8vafsZhLtJ/jur/tAWHAYOCO8B9YR5JcBTwMdm7SbWGjUvSKs0FCwuu
	ZmYfZkROqgjDYLhYFWByu55jS4cmZA9fxBN/WzXzkuehop5bVjZFPnrl/uUETKXHIOJnz7qNLVt
	wWJzn+drlX3BhFePfV9LK6R/zy4tazVaAhTlVegJx4W0xKEIq/WzPRAI4bzLsu1vFTWAmEs9d0s
	siwkHcOW5x3gKl0rf/hzER2UVM7kJCzq66++WXZsUUh+31cnWxteHTj4J81jUzs7mrRFeyhd7vI
	HSe2XV+tT+pSdIq2tt39ZaGaeFp/b3KYtVz6j1Ogdy8djM6EZ9Ws2MZcb5P2pGd9iOIJy2D7gTz
	qpbcF+tvE0DUSwyabaCCsTot9s+BqUB3D92UBXw==
X-Received: by 2002:adf:e185:0:b0:48c:4a62:9af7 with SMTP id
 ffacd0b85a97d-4d1e974dfa8mr24598632f8f.28.1796668624165; Mon, 07 Dec 2026
 10:37:04 -0800 (PST)
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202210415.517651-1-bgardon@google.com> <axXpDb8UmPWEXZAm@linux.dev>
In-Reply-To: <axXpDb8UmPWEXZAm@linux.dev>
From: Ben Gardon <bgardon@google.com>
Date: Mon, 7 Dec 2026 10:36:53 -0800
X-Gm-Features: Aa3M54rRGTSnjRSr_ScHrjXtZMwTO6pB5Z1ge9yfE5hLX6lBK9X51FhfhEDPJbQ
Message-ID: <CANgfPd9unRjJ1et84_rr_W_ELVh1DJhfETBROwV43chTPfjTPQ@mail.gmail.com>
Subject: Re: [PATCH bpf-next v4 00/17] mm: BPF OOM
To: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Tejun Heo <tj@kernel.org>, 
	JP Kobryn <jp.kobryn@linux.dev>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	David Rientjes <rientjes@google.com>, Suren Baghdasaryan <surenb@google.com>, Josh Don <joshdon@google.com>, 
	Sweet Tea Dorminy <sweettea-kernel@dorminy.me>, Chuyi Zhou <zhouchuyi@bytedance.com>, 
	Yafang Shao <laoar.shao@gmail.com>, benbwgardon@gmail.com, bpf@vger.kernel.org, 
	linux-mm@kvack.org, cgroups@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 6, 2026 at 3:37=E2=80=AFPM Shakeel Butt <shakeel.butt@linux.dev=
> wrote:
>
> With the push for aggressive overcommit, they are reaching a breaking
> point. At Meta, we see oomd stuck in memory reclaim in syscalls and heap
> allocations, and stuck behind global locks like cgroup_mutex and
> kernfs_rwsem. It gets stuck exactly when it is needed. Today we need a
> reliable OOM killer with the same flexibility and high-level knowledge as
> userspace OOM killers.

Certainly.

>
> More specifically, a reliable OOM killer needs a CPU guarantee and a memo=
ry
> guarantee, and it must never block on sleeping locks or other shared
> resources. Only the kernel can give this; giving it to a userspace daemon
> would be hard and messy. So we think we need to go back to an in-kernel O=
OM
> killer, but a new one:
>
> 1. A dedicated context. Today's OOM killer runs in whatever task hit
>    the OOM, which may be a low-priority or CPU-throttled task. The new
>    killer should have its own context, a kernel thread or maybe a
>    workqueue, with high priority and access to the memory reserves,
>    and it should never block while it decides and kills. Today's OOM
>    killer stays as the last resort.
>
> 2. BPF for the decisions, to keep the flexibility of the userspace
>    killers:
>    - when to act: how aggressive the trigger to kill or release memory
>      should be;
>    - whom to act on: BPF describes the workloads on the system and
>      picks the victim.
>
> 3. Workload-defined actions. A picked workload can say what should
>    happen: a cache can shrink itself, a build or test workload can kill
>    some of its jobs. Killing a process is not the only answer.

This is an interesting idea. Are you suggesting the workload just be
notified and given a grace period to free some memory, or a way for
non-root tasks to register a less privileged BPF policy or some other
mechanism? Or maybe just giving workloads better sysfs controls to
inform OOM decisions would be enough.

>
> This series moves the policy into BPF, but it still runs in the old
> contexts: handle_out_of_memory() runs under oom_lock in the task that
> hit the OOM, and the proactive path runs from PSI's averaging work,
> then from a bpf_wq or task_work callback, and then has to take
> oom_lock. Under heavy pressure these are exactly the contexts that get
> delayed. The watermark policy you mentioned is the kind of policy that
> should run in the dedicated context.
>
> I am working on a prototype of this. The BPF side will most probably rema=
in
> same as this work. I would like us to build this together rather than in
> parallel. Would you be interested?

Absolutely, your motivation is very well put and matches ours exactly.
(Though my cover letter did not convey that as well as you just did.)
I would be happy to work together on this.

>
> thanks,
> Shakeel
