Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796322942;
	b=WeIakwnFJ+rgQPKkhvU/SJAaJHxwq3boYo2Metl/K9zFE0YmNcataF1MCRXi4uanCGA+
	 yu++l+GDkA8iDtcANu2dg+3NgMK3VdevWxE6+9Lkxlvl29DYl6OAo1006TBjsQyafH7P0
	 oug9AC9UPU3SGUMa60utx8FJvIJxMpMfeKKxdANWqXIHvHKuh6l9ov0Fwt3g0VArB2jSw
	 UMOdUM9DlGkc15dKOovX1H8itIE3PWdZVwLf7MCjHaEIhm+GrH6cZAOFyZPuc4vxIYYdG
	 NB1ZYyMVLoNmWP1adWqMx+IQ25utPJLPDkfvPEyoNteFQZKQx8sV3E/ZQuRw3+TZIZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796322942;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=GazE/r10Lr9gC7u7VAmMXF4QJiqVyn8nML+Q30N3VqY=;
	b=VihtGB1/fMWk++5fteY8fgTOlX5qvSQc4ixp6QfiEt29neC/K0gTO4SQwoIlYy7j+DHy
	 N+gKVP/HCb+TnGckXRepBAxYGh+zQW2Q5RkpTeqtka5VwjfpHMZLLIC1S3FbnoWEESBDI
	 q7oFalbW+UAzE44/g/H4pEzpVkpwlYMyGIPUiy8ZHI6S6QFTWd8mvNKObEXRLIKgK01CX
	 MeNyZev2qmNXawH3Z6+hRsRvRa/t6YHRs4vcyktHeN78IiS86NTv/fmao0nFOEc8nOe4d
	 Qru87ZhFpHb8Ho0UnoZCI9Y53Y2AN3qzxKI52u1GHh5ZJZkjv94JUC+AfFg6FeC20Dw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JhYq47ze;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDF64606A32D
	for <cgroups@vger.kernel.org>; Thu,  3 Dec 2026 18:35:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDF64606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JhYq47ze
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso792525e9.3
        for <cgroups@vger.kernel.org>; Thu, 03 Dec 2026 10:35:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796322940; cv=none;
        d=google.com; s=arc-20260327;
        b=VVI4GLX+iZOTFB7CYfPeMFNzelg4EMOuZPZE4zmuyH36XTPaF+bRTv81skhvj3l+Uu
         QjyyDBMh92hXLrO7xkhIZXglrcvxJCXAZkKVU9uV/btjD6xHOTI7dhti8NBdrrHJ7pwg
         coBCLz/PbD6cNp2MAMJ7N6FEh0k24Yoefh3rd41F1B4ToQ/MLrahhM9+Gnp/RcbH9uJj
         je0RBz7NyDkoESf4ZhXuoVzJJWNTilbYeNgrxnY7BI55jVNaOaNNE3FZTcyGZ8LM7FQx
         5E9BToiSW09flMNMUFWedxd1UK2IvvAKXIg0Qatwii5dOAxSw8Jf7xukffZ681ADBB/d
         tl9w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=GazE/r10Lr9gC7u7VAmMXF4QJiqVyn8nML+Q30N3VqY=;
        fh=c0MlU5jAPWv4ITo65ckM1Tt0dgoIxkZrzm3B9Ao5s4g=;
        b=nH8wTozHqp8TGbtLhy+wK8CdmPTsSMU2YXNlhv2HZJBw2Ld6/ZRYQCa/Ic5shKmBpi
         A/uxNmOMBDLQ+nkpUY02wIsdafDmaojZHlThZFkzuPWNYpcjlLwlwxl3Z/OyH5HVF9Dp
         6tcBBT2fpBWcrJXvB1QETIEARQupJmB9bFhk9GjxnXFy4VuXuSQfrhqhhuy7hSITrd0d
         fy3FDe+O0u4DORKmbmj70jMtLhtyHkxif018CzvgWejUHZzriRVdF/9YgC+1B5Tw24r3
         5PRW4hP6MYQbBozKMqh9P1SWnKClJZezGd45CxtJ9xAda0a9gnlkqenVAhp02EIpquls
         qFDw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796322940; x=1796927740; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GazE/r10Lr9gC7u7VAmMXF4QJiqVyn8nML+Q30N3VqY=;
        b=JhYq47zeLzFG5qSJvh22TUeuTr40105pP2avaJPZpN6QKrn4qp5YWd7EpT+3HyaKGi
         hnhdEjWWcqS0Ko6b97QOjNtFJSQcZ6ENZnfABr4CgyvKmqcsjrBVwU+sOsbGY5XqnkHi
         48T9Um61yc5c05LLwRRDJ97X8h+F9NwimbKJfSGb6D6YHBNR3+KnBBZcw6v3YhL2h452
         Anzm7fx5tgFvmEsm1txxISBe53aT7g2d131NkymE/oFP9B1QwKujKOaOe34H27g9Rd/6
         MF2ZwfDTDBM9+Ov0VusFAgxZFfw0BpWGPpcI1Y5vMqpqGO3ItuXzgm00orlR8/7vRLpm
         tgcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796322940; x=1796927740;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GazE/r10Lr9gC7u7VAmMXF4QJiqVyn8nML+Q30N3VqY=;
        b=sWqkxfHZx+avzhtSDDBM7D36TCdTeWerK+0CU23xhMMEcR+vUgL+iMYI59+vXYM2yt
         lMBGFGkBUBGTGaVVjq6h5N1bUuHWOxx4uUlAZ2Am98/r9DR3H8snDxJIGaIBijPHEUxW
         X6pcfokTsQcNMCuU8D7desEBOBpu3ek6KCY7n8cg0iY0n0LiKAKeQJGuSVL+z7UYlRI0
         pg1uKye+ym1BWzTQp2S+T9YH4VI7EPP+8J2wwE/uVTFE15II/jEUkHMTrnI0h9Q5xZME
         2DAv+a9EAjAKNbFxGvcpfy+oNSTj2dm6dkgz3nysohdrf9RziABwn80eO+atfuLTRP2T
         GUUw==
X-Forwarded-Encrypted: i=1; AL+hErE9AE9/15drdJPQW1cE0iWdCu4n9ooz118L9H96C7XcUoeWiB3FMtSPg2o3AimmuQJ34wjjBpsu@vger.kernel.org
X-Gm-Message-State: APuU4Z+ruXfUJvW5QKrz/jm6NXqHVNc7ihhnCgz9yadndqVaYa5TbfK+
	ZtqIbyUM47GBW2Wi49ICP763Tw8w1/EU7NehhyLyqyfkZi3LzSEzUhYK5dCyRPgpC8hLYc6P+Ld
	74hF2oIfChBXN9g+2oaf0lJNaVoF68Ns7RXfLhg8Y
X-Gm-Gg: AZFdTZev/MrG8tSvyv9lYiCGFHASVU18CcBdgnlsib/cZD82IrZBnfXcv7J2jbe8hMT
	U0COrfKf37dw8xQdNGJXLFPMdjFWpTY3LsEiEC/iW02FbKNWVtk8xldNj/Ej40VWBoryH5IfZhx
	0sZ6wNMVdh/yW4rtu0+h6b31rNW4QBfcDBleCAnZzPBwwFXGlgqqOzeIifKQQ8nmrZDW0SGQuNz
	GEOuAPuNSt+qx+ktmhH91A7Gxs9fpDhjyAJrQJ937KBuwkLkOqzIfNUejQT7tdn5aSABfAWBYa+
	8lAw1lMbc/lB9c3MAPtxeDDP+CzvpoHAv7HBBp/bXFTM5sZcMssXUkLFjiKCC8t42VCHhlPmXu6
	PJlDsCYziIE9fNyD0yqXuM2zxBjnpE0w337cf
X-Received: by 2002:a05:600c:3b88:b0:4a1:e672:5721 with SMTP id
 5b1f17b1804b1-4bb8880789dmr1003372725e9.13.1796322939830; Thu, 03 Dec 2026
 10:35:39 -0800 (PST)
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202210415.517651-1-bgardon@google.com> <20261202210415.517651-13-bgardon@google.com>
 <DNAPAX5LYJWA.5SAT1FYRW4NI@gmail.com>
In-Reply-To: <DNAPAX5LYJWA.5SAT1FYRW4NI@gmail.com>
From: Ben Gardon <bgardon@google.com>
Date: Thu, 3 Dec 2026 10:35:28 -0800
X-Gm-Features: Aa3M54prl7gy-5AUuWa8vZm52pDabTViuJpRd65mQsI_1RLV6_mTlUvk1bJ3aOQ
Message-ID: <CANgfPd_NkJDvbFj-3cjcj1xSoeO8wQuVkcs6GEtxXN9yt171SQ@mail.gmail.com>
Subject: Re: [PATCH bpf-next v4 12/17] mm, bpf: introduce bpf_oom_proactive_kill()
 for proactive OOM prevention
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Hocko <mhocko@kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Tejun Heo <tj@kernel.org>, 
	JP Kobryn <jp.kobryn@linux.dev>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	David Rientjes <rientjes@google.com>, Suren Baghdasaryan <surenb@google.com>, Josh Don <joshdon@google.com>, 
	Sweet Tea Dorminy <sweettea-kernel@dorminy.me>, Chuyi Zhou <zhouchuyi@bytedance.com>, 
	Yafang Shao <laoar.shao@gmail.com>, benbwgardon@gmail.com, bpf@vger.kernel.org, 
	linux-mm@kvack.org, cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Michal Hocko <mhocko@suse.com>, Christian Brauner <brauner@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 5:19=E2=80=AFPM Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> On Wed, Dec 02, 2026 at 01:04 PM Ben Gardon <bgardon@google.com> wrote:
> > It cannot directly terminate a specific task chosen by a proactive
> > userspace/BPF policy.
>
> It can with patches 2-4:
>
>   proactive prog            bpf_oom_ops handler
>   store pid in a map
>   bpf_out_of_memory(memcg)
>                             oc->bpf_declared is set
>                             bpf_task_from_pid(pid)
>                             bpf_oom_kill_process(oc, task, msg)
>                             return 1
> Drop this patch ?

Ah, your suggestion is to have a second bpf_oom_ops program, or second
hook point in the same program, which handles OOM selection by pulling
the first PID from a map.
Then the proactive logic populates the map and declares an OOM on the memcg=
.
Certainly that would work. It's a little less direct, but probably
more composable / BPF-y.
Good suggestion! I will drop this patch and include such an OOM
handler that is auto-loadable in the next version.

My main worry with that approach is that other BPF OOM handlers loaded
on the system might be invoked instead and terminate a different
process.
I'm not sure we have an easy mechanism to prevent that / ensure the
intended process is selected.
That would be up to the system administrator to prevent.
